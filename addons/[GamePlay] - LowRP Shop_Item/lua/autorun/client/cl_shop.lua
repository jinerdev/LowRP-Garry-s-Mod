include("autorun/sh_shop.lua")




local ui = libNyx.ui
local components = ui.components
local style = ui.style
local shopFrame -- ну переписал немного код что тут такого 

local function createItemCard(parent, item, id, cardWidth, cardHeight)
    local padding = style.padding
    local card = vgui.Create("DPanel", parent)
    card:SetSize(cardWidth, cardHeight)
    card.Paint = function(_, width, height)
        ui.draw.panel(0, 0, width, height, {
            radius = style.radius,
            color = style.cardColor,
            stroke = true,
            strokeColor = style.glassStroke
        })

        draw.SimpleText(
            tostring(item.name or "Предмет"),
            ui.font(ui.scale(20)),
            padding,
            ui.scale(12),
            style.textColor,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_TOP                      
        )

        draw.DrawText(
            tostring(item.desc or ""),
            ui.font(ui.scale(20)),
            padding,
            ui.scale(42),
            style.textColor,
            TEXT_ALIGN_LEFT
        )

        draw.SimpleText(
            "Цена: " .. tostring(item.price or 0),
            ui.font(ui.scale(20)),
            padding,
            height - ui.scale(100),
            style.accentColor,
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_TOP
        )


    end




    local purchase = components.createButton(card, "Купить", {
        variant = "gradient",
        align = "center",
        tint = style.accentColor,
        h = ui.scale(38)
    })
    

    purchase:Dock(BOTTOM)
    purchase:DockMargin(padding, 0, padding, padding)
    purchase.onClick = function()
        net.Start("SHOP_PURCHASE")
        net.WriteInt( id, 16 )
        net.SendToServer()
    end

    return card
end





local function openShop()
    if IsValid(shopFrame) then  
        shopFrame:Close()
    end

    local width = math.min(ScrW() - ui.scale(32), ui.scale(820))
    local height = math.min(ScrH() - ui.scale(32), ui.scale(650))
    shopFrame = ui.createFrame({
        w = width,
        h = height,
        title = "Магазин",
        blur = true,
        so = nil -- sooooooo
    })

    local developed = vgui.Create("DPanel", shopFrame)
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

    local scroll = vgui.Create("DScrollPanel", shopFrame)
    if ui.smoothScroll and ui.smoothScroll.applyToScrollPanel then -- ебать дохуя плавности надо 
        ui.smoothScroll.applyToScrollPanel(scroll)
    end

    scroll:GetVBar().Paint = function() end -- а то суко заебало стандарт от гмода хуйня белая какаято ахах
    scroll:Dock(FILL)
    scroll:DockMargin(style.headerIndentX / 2 , ui.scale(64) , style.headerIndentX, style.headerIndentY) 
    
    local grid = vgui.Create("DIconLayout", scroll)
    grid:Dock(FILL)
    grid:SetSpaceX(ui.scale(12))
    grid:SetSpaceY(ui.scale(12))

    for id, item in ipairs(SHOP.Items) do
        createItemCard(grid, item, id, ui.scale(240), ui.scale(190))
    end

end


concommand.Add("shop", function()
    openShop() -- а можно не открывать
end)




-- для коогто это легкая система а для меня 1 что я написал почти сам ) 
-- удачи вам :)


