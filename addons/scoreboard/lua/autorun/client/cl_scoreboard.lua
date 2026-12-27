include("autorun/sh_scoreboard.lua")



local ui = libNyx.ui
local style = ui.style
local scoreboard


local function createPlayerRow(parent, ply)
    local row = vgui.Create("DPanel", parent)
    row:Dock(TOP)
    row:SetTall(ui.scale(48))
    row:SetMouseInputEnabled(true)
    row:DockMargin(0, 0, 0, ui.scale(8))

    row.OnMousePressed = function(_, mouseCode)
        if mouseCode ~= MOUSE_RIGHT or not IsValid(ply) then return end

        local menu = DermaMenu(nil, scoreboard)
        menu:AddOption("Скопировать ник", function()
            if IsValid(ply) then
                SetClipboardText(ply:Nick())
                if ui.playClick then ui.playClick() end
            end
        end)
        menu:Open()
    end

    

    row.Paint = function(_, width, height)
        ui.draw.panel(0, 0, width, height, {
            radius = style.radius,
            color = style.cardColor,    
            stroke = true,
            strokeColor = style.glassStroke
        })

        if not IsValid(ply) then return end

        draw.SimpleText(
            ply:Nick(),
            ui.font(ui.scale(20)),
            style.padding,
            height / 2,
            style.textColor,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )
        draw.SimpleText(
            tostring(ply:Ping()),
            ui.font(ui.scale(20)),
            width - style.padding - 20,
            height / 2,
            style.accentColor,
            TEXT_ALIGN_RIGHT,
            TEXT_ALIGN_CENTER
        )
    end
end






local function toggleScoreboard(show)
    if not show then
        if IsValid(scoreboard) then
            scoreboard:Close()
        end
        return
    end

    if IsValid(scoreboard) then return end


    local width = math.min(ScrW() - ui.scale(32), ui.scale(760))
    local height = math.min(ScrH() - ui.scale(32), ui.scale(680))
    scoreboard = ui.createFrame({
        w = width,
        h = height,
        title = "Игроки",
        blur = true
    })
    scoreboard.OnRemove = function()
        scoreboard = nil
    end


    local developed = vgui.Create("DPanel", scoreboard)
    developed:Dock(BOTTOM)
    developed:SetTall(ui.scale(24))
    developed:DockMargin(style.headerIndentX, 0, style.headerIndentX, style.headerIndentY)
    developed.Paint = function(_, panelWidth, panelHeight)
        surface.SetFont(ui.font(ui.scale(20)))
        local x = (panelWidth - ui.scale(24) - surface.GetTextSize("Developed By Jiner")) / 2

        surface.SetMaterial(Material("icon16/heart.png"))
        surface.SetDrawColor(style.accentColor)
        surface.DrawTexturedRect(x, (panelHeight - ui.scale(18)) / 2, ui.scale(18), ui.scale(18))

        draw.SimpleText(
            "Developed By Jiner",
            ui.font(ui.scale(20)),
            x + ui.scale(24),
            panelHeight / 2,
            style.textColor,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )
    end

    local list = vgui.Create("DScrollPanel", scoreboard)
    list:Dock(FILL)
    list:DockMargin(style.headerIndentX, ui.scale(64), style.headerIndentX, style.headerIndentY)

    local heading = vgui.Create("DPanel", list)
    heading:Dock(TOP)
    heading:SetTall(ui.scale(30))
    heading:DockMargin(0, 0, 0, ui.scale(8))
    heading.Paint = function(_, rowWidth, rowHeight)
        draw.SimpleText(
            ("Онлайн: %d"):format(#player.GetAll()),
            ui.font(ui.scale(20)),
            style.padding - 10,
            rowHeight / 2,
            style.textColor,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )
        draw.SimpleText(
            "Пинг",
            ui.font(ui.scale(20)),
            rowWidth - style.padding - 5,
            rowHeight / 2,
            style.textColor,
            TEXT_ALIGN_RIGHT,
            TEXT_ALIGN_CENTER
        )
    end

    for _, ply in ipairs(player.GetAll()) do
        createPlayerRow(list, ply) 
    end

    if ui.smoothScroll and ui.smoothScroll.applyToScrollPanel then -- МЯУ
        ui.smoothScroll.applyToScrollPanel(list)
    end
end

hook.Add("ScoreboardShow", "scoreboard", function()
    toggleScoreboard(true)
    return false
end)

hook.Add("ScoreboardHide", "scoreboardshow", function()
    toggleScoreboard(false)
end)

