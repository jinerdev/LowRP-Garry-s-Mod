util.AddNetworkString("SHOP_PURCHASE")

net.Receive("SHOP_PURCHASE", function(len, ply)
    local id = net.ReadInt( 16 )
    local item = SHOP.Items[id]
    if not IsValid(ply) then return end
    if not item then return end

-- 	if ply:GetNWInt("BoughtCount") >= 10 then
--     return
-- end

-- ply:SetNWInt("BoughtCount", ply:GetNWInt("BoughtCount") + 1)

    if not ply:canAfford(item.price) then
        ply:ChatPrint("У Тебя Денег Нету")
        return
    end


    ply:addMoney(-item.price)
    ply:Give(item.classname)
end)

-- нетки юхууу
