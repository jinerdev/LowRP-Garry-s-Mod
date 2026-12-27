if IsMounted("cstrike") and util.IsValidModel("models/props/cs_assault/money.mdl") then return end

local texts = {
    "Counter Strike Source не установлен!",
    "Без него некоторые функции будут плохо работать",
    "Пожалуйста, зайтимесь этим",
    "Гайды на ютубе есть!"
}

hook.Add("PlayerInitialSpawn", "CSSCheck", function(ply)
    timer.Simple(5, function()
        if not IsValid(ply) then return end
        
        for _, text in pairs(texts) do
            DarkRP.talkToPerson(ply, Color(152, 30, 30), text)
        end
    end)
end)
