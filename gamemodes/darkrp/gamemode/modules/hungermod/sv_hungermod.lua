local function getConfigValue(name, fallback)
	local config = GAMEMODE and GAMEMODE.Config
	local value = config and tonumber(config[name])
	if not value or value <= 0 then return fallback end

	return value
end

local function initializeHunger(ply)
	timer.Simple(0, function()
		if IsValid(ply) then
			ply:setDarkRPVar("Energy", 100)
		end
	end)
end

hook.Add("PlayerInitialSpawn", "DarkRP.Hunger.Initialize", initializeHunger)
hook.Add("PlayerSpawn", "DarkRP.Hunger.Respawn", initializeHunger)

timer.Create("DarkRP.Hunger.Drain", 10, 0, function()
	local amount = getConfigValue("hungerspeed", 2)

	for _, ply in ipairs(player.GetAll()) do
		if not IsValid(ply) or not ply:Alive() then continue end

		local energy = math.Clamp(tonumber(ply:getDarkRPVar("Energy")) or 100, 0, 100)
		ply:setDarkRPVar("Energy", math.max(0, energy - amount))
	end
end)

timer.Create("DarkRP.Hunger.Starvation", 1, 0, function()
	local damage = getConfigValue("starverate", 3)

	for _, ply in ipairs(player.GetAll()) do
		if not IsValid(ply) or not ply:Alive() then continue end

		local energy = tonumber(ply:getDarkRPVar("Energy"))
		if energy and energy <= 0 then
			ply:TakeDamage(damage, game.GetWorld(), game.GetWorld())
		end
	end
end)
