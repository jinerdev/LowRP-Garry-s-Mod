local Config = NyxDailyRewards.Config


local ui = libNyx.ui
local components = ui.components
local style = ui.style
local frame
local menuHeader
local menuScroll

local function formatDuration(seconds)
    seconds = math.max(0, math.floor(tonumber(seconds) or 0))
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local remainingSeconds = seconds % 60

    if hours > 0 then
        return ("%d ч. %02d мин."):format(hours, minutes)
    end

    return ("%d мин. %02d сек."):format(minutes, remainingSeconds)
end

local function requestState(forceOpen)
    net.Start("nyx_daily_rewards_state_request")
    net.WriteBool(forceOpen == true)
    net.SendToServer()
end

local function createRewardCard(parent, key, rewardState, stats)
    local padding = style.padding
    local isHourReward = key == "hour"
    local card = vgui.Create("DPanel")
    card:SetTall(ui.scale(isHourReward and 230 or 176))
    card.Paint = function(_, width, height)
        ui.draw.panel(0, 0, width, height, {
            radius = style.radius,
            color = style.cardColor,
            stroke = true,
            strokeColor = style.glassStroke
        })

        draw.SimpleText(
            rewardState.title or "",
            ui.font(ui.scale(22)),
            padding,
            ui.scale(13),
            style.textColor,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_TOP
        )

        draw.DrawText(
            rewardState.subtitle or "",
            ui.font(ui.scale(20)),
            padding,
            ui.scale(43),
            Color(205, 210, 225),
            TEXT_ALIGN_LEFT
        )

        local rewardY = ui.scale(76)
        for _, reward in ipairs(rewardState.rewards or {}) do
            local minimum = tonumber(reward.min or reward.amount) or 1
            local maximum = tonumber(reward.max or reward.amount) or minimum
            local amount = minimum == maximum and tostring(minimum) or ("%d-%d"):format(minimum, maximum)
            draw.SimpleText(
                ("%s    $%s"):format(reward.label or "Деньги", amount),
                ui.font(ui.scale(20)),
                padding,
                rewardY,
                style.accentColor,
                TEXT_ALIGN_LEFT,
                TEXT_ALIGN_TOP
            )
            rewardY = rewardY + ui.scale(23)
        end

        


        if isHourReward then
            local played = stats.todaySeconds
            local remaining = rewardState.remaining or 0
            if not rewardState.available then
                played = played + math.max(0, CurTime() - stats.receivedAt)
                remaining = math.max(stats.thresholdSeconds - played, 0)
            end

            local barY = ui.scale(128)
            local barHeight = ui.scale(8)
            local progress = math.Clamp(played / math.max(stats.thresholdSeconds, 1), 0, 1)
            ui.draw.panel(padding, barY, width - padding * 2, barHeight, {
                radius = barHeight / 2,
                color = style.panelColor
            })
            if progress > 0 then
                ui.draw.panel(padding, barY, math.max(barHeight, (width - padding * 2) * progress), barHeight, {
                    radius = barHeight / 2,
                    color = style.accentColor
                })
            end

            draw.SimpleText(
                rewardState.available and "Награда разблокирована" or ("Осталось: " .. formatDuration(remaining)),
                ui.font(ui.scale(20)),
                padding,
                barY + barHeight + ui.scale(5),
                style.textColor,
                TEXT_ALIGN_LEFT,
                TEXT_ALIGN_TOP
            )
        end
    end





    local buttonText = rewardState.claimed and "Получено"
        or rewardState.available and "Забрать награду"
        or "Пока недоступно"
    local button = components.createButton(card, buttonText, {
        variant = rewardState.available and not rewardState.claimed and "gradient" or "soft",
        align = "center",
        tint = style.accentColor,
        h = ui.scale(38)
    })
    button:Dock(BOTTOM)
    button:DockMargin(padding, 0, padding, padding)
    button:SetEnabled(rewardState.available and not rewardState.claimed)
    button.onClick = function()
        button:SetEnabled(false)
        if IsValid(frame) then
            frame:Close()
        end

        net.Start("nyx_daily_rewards_claim")
        net.WriteString(key)
        net.SendToServer()
    end

    parent:AddItem(card)
    card:Dock(TOP)
    card:DockMargin(0, 0, 0, ui.scale(12))
end

local function openMenu(state)
    if not IsValid(frame) or frame.phase == "closing" then
        local width = math.min(ScrW() - ui.scale(48), ui.scale(760))
        local height = math.min(ScrH() - ui.scale(48), ui.scale(650))
        frame = ui.createFrame({
        	w = width,
        	h = height,
        	title = Config.Ui.Title,
        	blur = true
        })
    end

    if IsValid(menuHeader) then
        menuHeader:Remove()
    end
    if IsValid(menuScroll) then
        menuScroll:Remove()
    end

    menuHeader = vgui.Create("DPanel", frame)
    menuHeader:Dock(TOP)
    menuHeader:SetTall(ui.scale(46))
    menuHeader:DockMargin(style.headerIndentX, ui.scale(58), style.headerIndentX, ui.scale(8))
    menuHeader.Paint = function(_, w, h)
        if Config.Ui.ShowHeaderLabel and Config.Ui.HeaderLabel ~= "" then
            local ply = LocalPlayer()
            draw.SimpleText(
                ply:Nick(),
                ui.font(ui.scale(22)),
                w / 2,
                ui.scale(11),
                color_white,
                TEXT_ALIGN_CENTER,
                TEXT_ALIGN_CENTER
            )
        end

        local elapsed = math.max(0, CurTime() - state.stats.receivedAt)
        draw.SimpleText(
            ("Сегодня: %s    Всего: %s"):format(
                formatDuration(state.stats.todaySeconds + elapsed),
                formatDuration(state.stats.totalSeconds + elapsed)
            ),
            ui.font(ui.scale(20)),
            0,
            h - ui.scale(4),
            style.textColor,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_BOTTOM
        )
    end



    local developed = vgui.Create("DPanel", frame)
    developed:Dock(BOTTOM)
    developed:SetTall(ui.scale(24))
    developed:DockMargin(style.headerIndentX, 0, style.headerIndentX, style.headerIndentY)
    developed.Paint = function(_, panelWidth, panelHeight)
        local font = ui.font(ui.scale(20))
        surface.SetFont(font)
        local text = "Developed By Jiner"
        local textWidth = surface.GetTextSize(text)
        local iconSize = ui.scale(18)
        local gap = ui.scale(6)
        local totalWidth = iconSize + gap + textWidth
        local x = (panelWidth - totalWidth) / 2

        surface.SetMaterial(Material("icon16/heart.png"))
        surface.SetDrawColor(style.accentColor)
        surface.DrawTexturedRect(x, (panelHeight - iconSize) / 2, iconSize, iconSize)

        draw.SimpleText(
            text,
            font,
            x + iconSize + gap,
            panelHeight / 2,
            style.textColor,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )
    end

    menuScroll = vgui.Create("DScrollPanel", frame)
    menuScroll:Dock(FILL)
    menuScroll:DockMargin(style.headerIndentX, 0, style.headerIndentX, style.headerIndentY)

    local scrollbar = menuScroll:GetVBar()
    scrollbar:SetWide(ui.scale(8))
    scrollbar.btnUp:SetVisible(false)
    scrollbar.btnDown:SetVisible(false)
    scrollbar.btnGrip.Paint = function(_, w, h)
        ui.draw.panel(0, 0, w, h, {
            radius = w / 2,
            color = style.accentColor
        })
    end
    scrollbar.Paint = function(_, w, h)
        ui.draw.panel(0, 0, w, h, {
            radius = w / 2,
            color = style.panelColor
        })
    end

    state.stats.receivedAt = CurTime()
    createRewardCard(menuScroll, "login", state.login, state.stats)
    createRewardCard(menuScroll, "hour", state.hour, state.stats)
end

net.Receive("nyx_daily_rewards_state", function()
    local shouldOpen = net.ReadBool()
    local state = net.ReadTable()
    if shouldOpen and istable(state) and state.login and state.hour and state.stats then
        openMenu(state)
    elseif IsValid(frame) then
        frame:Close()
    end
end)



net.Receive("nyx_daily_rewards_claim_result", function()
    local success = net.ReadBool()
    local message = net.ReadString()
    notification.AddLegacy(message, success and NOTIFY_GENERIC or NOTIFY_ERROR, 4)
end)

net.Receive("nyx_daily_rewards_hour_ready", function()
    notification.AddLegacy(Config.Notify.HourReady, NOTIFY_GENERIC, 6)
    surface.PlaySound("buttons/button15.wav")
    if IsValid(frame) then
        requestState(true)
    end
end)

concommand.Add(Config.Commands.Open, function()
    requestState(true)
end)

concommand.Add("nyx_daily_rewards", function()
    requestState(true)
end)

