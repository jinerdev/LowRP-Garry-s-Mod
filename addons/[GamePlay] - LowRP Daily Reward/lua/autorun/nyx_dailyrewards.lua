if SERVER then
    AddCSLuaFile("nyx_dailyrewards/sh_config.lua")
    AddCSLuaFile("nyx_dailyrewards/cl_rewards.lua")
end

include("nyx_dailyrewards/sh_config.lua")

if SERVER then
    include("nyx_dailyrewards/sv_rewards.lua")
    return
end

hook.Add("InitPostEntity", "NyxDailyRewards.LoadClient", function()
    hook.Remove("InitPostEntity", "NyxDailyRewards.LoadClient")
    include("nyx_dailyrewards/cl_rewards.lua")
end)
