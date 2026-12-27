local Config = NyxDailyRewards.Config 
local sessions = {}
local tableName = Config.Database.Table or {}

if not string.match(tableName, "^[%w_]+$") then
    error("[Nyx Daily Rewards] Invalid SQLite table name in configuration.")
end

local function dateKey()
    local format = Config.Reset.UseUTC and "!%Y-%m-%d" or "%Y-%m-%d"
    return os.date(format)
end

local function query(statement)
    local result = sql.Query(statement)
    if result == false then
        ErrorNoHalt(("[Nyx Daily Rewards] SQLite error: %s\n"):format(sql.LastError() or "unknown error"))
        return false
    end

    return result
end

local function playerKey(ply)
    local steamID64 = ply:SteamID64()
    if steamID64 and steamID64 ~= "" and steamID64 ~= "0" then
        return steamID64
    end

    return ply:SteamID()
end

local function loadRow(key)
    local rows = query(("SELECT * FROM %s WHERE steamid = %s LIMIT 1"):format(tableName, sql.SQLStr(key)))
    if rows == false then return nil end

    if not rows or not rows[1] then
        local inserted = query(("INSERT INTO %s (steamid, play_date) VALUES (%s, %s)"):format(
            tableName,
            sql.SQLStr(key),
            sql.SQLStr(dateKey())
        ))
        if inserted == false then return nil end

        rows = query(("SELECT * FROM %s WHERE steamid = %s LIMIT 1"):format(tableName, sql.SQLStr(key)))
        if rows == false or not rows or not rows[1] then return nil end
    end

    local row = rows[1]
    if row.play_date ~= dateKey() then
        local reset = query(("UPDATE %s SET today_seconds = 0, play_date = %s WHERE steamid = %s"):format(
            tableName,
            sql.SQLStr(dateKey()),
            sql.SQLStr(key)
        ))
        if reset == false then return nil end

        row.today_seconds = "0"
        row.play_date = dateKey()
    end

    return row
end

local function sessionElapsed(key)
    local session = sessions[key]
    if not session then return 0 end

    return math.max(0, os.time() - session.lastSavedAt)
end

local function getState(ply)
    local key = playerKey(ply)
    local row = loadRow(key)
    if not row then return nil end

    local today = dateKey()
    local elapsed = sessionElapsed(key)
    local todaySeconds = (tonumber(row.today_seconds) or 0) + elapsed
    local totalSeconds = (tonumber(row.total_seconds) or 0) + elapsed
    local loginClaimed = row.last_login_reward == today
    local hourClaimed = row.last_hour_reward == today
    local remaining = math.max(Config.Playtime.HourRewardSeconds - todaySeconds, 0)

    return {
        login = {
            title = Config.RewardGroups.login.title,
            subtitle = Config.RewardGroups.login.subtitle,
            available = not loginClaimed,
            claimed = loginClaimed,
            rewards = Config.RewardGroups.login.rewards
        },
        hour = {
            title = Config.RewardGroups.hour.title,
            subtitle = Config.RewardGroups.hour.subtitle,
            available = todaySeconds >= Config.Playtime.HourRewardSeconds and not hourClaimed,
            claimed = hourClaimed,
            remaining = remaining,
            rewards = Config.RewardGroups.hour.rewards
        },
        stats = {
            totalSeconds = totalSeconds,
            todaySeconds = todaySeconds,
            thresholdSeconds = Config.Playtime.HourRewardSeconds
        }
    }
end

local function sendState(ply, forceOpen)
    if not IsValid(ply) then return end

    local state = getState(ply)
    if not state then return end

    local open = forceOpen or state.login.available or state.hour.available
    net.Start("nyx_daily_rewards_state")
    net.WriteBool(open)
    net.WriteTable(state)
    net.Send(ply)
end

local function scheduleHourNotification(ply, key)
    local session = sessions[key]
    if not session then return end

    local row = loadRow(key)
    if not row or row.last_hour_reward == dateKey() then return end

    local elapsed = sessionElapsed(key)
    local todaySeconds = (tonumber(row.today_seconds) or 0) + elapsed
    local remaining = math.max(Config.Playtime.HourRewardSeconds - todaySeconds, 0)
    local timerName = "NyxDailyRewards.Hour." .. key

    timer.Remove(timerName)
    if remaining <= 0 then return end

    timer.Create(timerName, remaining, 1, function()
        if not IsValid(ply) or sessions[key] == nil then return end

        local state = getState(ply)
        if state and state.hour.available then
            net.Start("nyx_daily_rewards_hour_ready")
            net.Send(ply)
        end
    end)
end

local function saveSession(key, session)
    if sessions[key] ~= session then return end

    local row = loadRow(key)
    if not row then return end

    local elapsed = sessionElapsed(key)
    if elapsed <= 0 then return end

    local today = dateKey()
    local dateChanged = session.playDate ~= today
    local todaySeconds = tonumber(row.today_seconds) or 0
    if dateChanged then
        todaySeconds = 0
    end

    local totalSeconds = (tonumber(row.total_seconds) or 0) + elapsed
    todaySeconds = todaySeconds + elapsed
    local result = query(("UPDATE %s SET total_seconds = %d, today_seconds = %d, play_date = %s WHERE steamid = %s")
    :format(
        tableName,
        totalSeconds,
        todaySeconds,
        sql.SQLStr(today),
        sql.SQLStr(key)
    ))
    if result == false then return end

    session.lastSavedAt = os.time()
    session.playDate = today
    if dateChanged then
        scheduleHourNotification(session.player, key)
    end
end

local function startSession(ply)
    if not IsValid(ply) then return end

    local key = playerKey(ply)
    if not key or key == "" or sessions[key] then return end
    if not loadRow(key) then return end

    sessions[key] = {
        player = ply,
        lastSavedAt = os.time(),
        playDate = dateKey()
    }
    scheduleHourNotification(ply, key)

    timer.Simple(3, function()
        if IsValid(ply) and sessions[key] then
            sendState(ply, false)
        end
    end)
end

local function finishSession(ply)
    if not IsValid(ply) then return end

    local key = playerKey(ply)
    local session = sessions[key]
    if not session then return end

    saveSession(key, session)
    sessions[key] = nil
    timer.Remove("NyxDailyRewards.Hour." .. key)
end

local function randomAmount(reward)
    local minimum = tonumber(reward.min or reward.amount) or 1
    local maximum = tonumber(reward.max or reward.amount) or minimum
    minimum = math.floor(math.max(minimum, 0))
    maximum = math.floor(math.max(maximum, minimum))

    return math.random(minimum, maximum)
end

local function claimReward(ply, rewardType)
    if rewardType ~= "login" and rewardType ~= "hour" then
        return false, Config.Notify.NotReady
    end

    if not IsValid(ply) or not isfunction(ply.addMoney) then
        return false, Config.Notify.DarkRPRequired
    end

    local key = playerKey(ply)
    local row = loadRow(key)
    if not row then return false, "Не удалось загрузить данные наград." end

    local today = dateKey()
    local column = rewardType == "login" and "last_login_reward" or "last_hour_reward"
    if row[column] == today then
        return false, Config.Notify.AlreadyClaimed
    end

    if rewardType == "hour" then
        local played = (tonumber(row.today_seconds) or 0) + sessionElapsed(key)
        print("Played time: " .. played)

        if played < Config.Playtime.HourRewardSeconds then
            return false, Config.Notify.NotReady
        end
    end

    local group = Config.RewardGroups[rewardType]
    local total = 0
    for _, reward in ipairs(group.rewards) do
        if reward.type ~= "money" then
            return false, "В конфигурации Garry's Mod поддерживаются только денежные награды."
        end
        total = total + randomAmount(reward)
    end

    if total <= 0 then
        return false, "Сумма награды должна быть больше нуля."
    end

    local updated = query(("UPDATE %s SET %s = %s WHERE steamid = %s"):format(
        tableName,
        column,
        sql.SQLStr(today),
        sql.SQLStr(key)
    ))
    if updated == false then return false, "Не удалось сохранить получение награды." end

    ply:addMoney(total)
    return true, Config.Notify.Claimed
end

local createTable = query(("CREATE TABLE IF NOT EXISTS %s (steamid TEXT PRIMARY KEY, total_seconds INTEGER NOT NULL DEFAULT 0, today_seconds INTEGER NOT NULL DEFAULT 0, play_date TEXT, last_login_reward TEXT, last_hour_reward TEXT)")
:format(tableName))
if createTable == false then
    error("[Nyx Daily Rewards] Could not create the SQLite table.")
end

util.AddNetworkString("nyx_daily_rewards_state_request")
util.AddNetworkString("nyx_daily_rewards_state")
util.AddNetworkString("nyx_daily_rewards_claim")
util.AddNetworkString("nyx_daily_rewards_claim_result")
util.AddNetworkString("nyx_daily_rewards_hour_ready")

net.Receive("nyx_daily_rewards_state_request", function(_, ply)
    sendState(ply, net.ReadBool())
end)

net.Receive("nyx_daily_rewards_claim", function(_, ply)
    local rewardType = net.ReadString()
    local success, message = claimReward(ply, rewardType)

    net.Start("nyx_daily_rewards_claim_result")
    net.WriteBool(success)
    net.WriteString(message or "")
    net.Send(ply)
end)

hook.Add("PlayerInitialSpawn", "NyxDailyRewards.StartSession", function(ply)
    timer.Simple(1, function()
        if IsValid(ply) then startSession(ply) end
    end)
end)

hook.Add("PlayerAuthed", "NyxDailyRewards.StartAuthedSession", function(ply)
    startSession(ply)
end)

hook.Add("PlayerDisconnected", "NyxDailyRewards.FinishSession", finishSession)

hook.Add("PlayerSay", "NyxDailyRewards.ChatCommand", function(ply, text)
    local command = string.lower(string.Trim(text))
    if command == "/" .. string.lower(Config.Commands.Open)
        or command == "!" .. string.lower(Config.Commands.Open) then
        sendState(ply, true)
        return ""
    end
end)

timer.Create("NyxDailyRewards.SaveSessions", math.max(Config.Playtime.SaveInterval, 10), 0, function()
    for key, session in pairs(sessions) do
        saveSession(key, session)
    end
end)

hook.Add("ShutDown", "NyxDailyRewards.SaveOnShutdown", function()
    for key, session in pairs(sessions) do
        saveSession(key, session)
    end
end)

concommand.Add(Config.Commands.TestNotify, function(ply)
    if not IsValid(ply) then return end
    net.Start("nyx_daily_rewards_hour_ready")
    net.Send(ply)
end)
