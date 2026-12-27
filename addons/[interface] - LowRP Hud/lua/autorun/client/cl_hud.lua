local ui = libNyx.ui
local style = ui.style

local shift = 0
local width = 50 * 5
local height = ScrH() / 5


hook.Add("HUDPaint", "lowrphud", function()
	local ply = LocalPlayer()
	if not IsValid(ply) or not ply:Alive() then return end

	local health = math.max(0, ply:Health())
	local hunger = ply:getDarkRPVar("Energy") or 0
	local money = ply:getDarkRPVar("money") or 0
	local armor = math.max(0, ply:Armor())


    local x = (ScrW() - width) / 2
    local y = (ScrH() - height) - 20 

    ui.draw.panel(x, y, width, height, { -- бля ебать в столбик удобно пиздец писать хаха
        radius = style.radius,
        color = style.cardColor,
        stroke = true,
        strokeColor = style.glassStroke
    })


if money ~= 0 then -- ыы меньше или равно ыыыы
    surface.SetTextColor(255, 255, 255, 255)
    surface.SetFont(ui.font(ui.scale(22)))
    surface.SetTextPos(ScrW() - 1015, ScrH() - 90) -- потихоньку залупу переписываю xd
    surface.DrawText("Money: " .. money .. " $")
end




	if health  then
		surface.SetTextColor(255,255,255,255)
		surface.SetFont(ui.font(ui.scale(22)))
		surface.SetTextPos(ScrW() -975 - surface.GetTextSize("Health: " .. health) / 2, ScrH() - 186)
		surface.DrawText("Health: " .. health)

		-- icon
    ui.draw.panel(x + 15 , y+40, width / 5, height / 5, {
        radius = style.radius,
        color = style.cardColor,
        stroke = true,
        strokeColor = style.glassStroke
    })

		surface.SetMaterial(Material("lowrp_hud/icons/Health.png", nil))
		surface.SetDrawColor(255, 255, 255, 255)
		surface.DrawTexturedRect(x + 22,y+45,width / 6.6,height /5.9)
	end

	if armor <= 0 then
		shift = 52
	end

    if hunger < 100 then
		surface.SetTextColor(255, 255, 255, 255)
		surface.SetFont(ui.font(ui.scale(22)))
		surface.SetTextPos(ScrW() -975 - surface.GetTextSize("Hunger: " .. hunger) / 2, ScrH() - 85 - shift) -- бля такой  я конченный получает нахуй АХАХАХАХ сука размер текста и делит на 2 пиздец 
		surface.DrawText("Hunger: " .. hunger)

		-- icon
    ui.draw.panel(x + 15 , y+142 - shift, width / 5, height / 5, { 
        radius = style.radius,
        color = style.cardColor,
        stroke = true,
        strokeColor = style.glassStroke
    })

		surface.SetMaterial(Material("lowrp_hud/icons/Hunger.png", nil))
		surface.SetDrawColor(255, 255, 255, 255)
		surface.DrawTexturedRect(x + 22,y+145 - shift,width / 6.6,height /5.9) 
	end

	if armor > 0 then
    	surface.SetTextColor(255, 255, 255, 255)
		surface.SetFont(ui.font(ui.scale(22)))
		surface.SetTextPos(ScrW() -975 - surface.GetTextSize("Health: " .. health) / 2, ScrH() - 136)
		surface.DrawText("Armor: " .. armor)

		-- icon 
		ui.draw.panel(x + 15 , y+90, width / 5, height / 5, {
        radius = style.radius,
        color = style.cardColor,
        stroke = true, -- действительно строке
        strokeColor = style.glassStroke
    })
	

	surface.SetMaterial(Material("lowrp_hud/icons/Armor.png", nil))
	surface.SetDrawColor(255, 255, 255, 255)
	surface.DrawTexturedRect(x + 20,y+93,width / 6,height /6)	
	end
end)


local hide = {
	["CHudHealth"] = true,
	["CHudBattery"] = true
}     

hook.Add( "HUDShouldDraw", "HideHUD", function( name )
	if ( hide[ name ] ) then
		return false
	end
end )


-- код ебанная параша я знаю xd)
-- брат я надеюсь ты выйдешь здоровым из больницы )