--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/DarkHeart.lua
    Script Author  : Neatz09
    Script Date    : 10/16/19
    Script Purpose : 
                   : 
--]]
function cast(Caster, Target, ItemID)
    if ItemID == nil then
        return
    end
    -- Summon 1 Dark Heart (Apprentice)
    if IsPlayer(Target) and HasItem(Target, ItemID) then 
RemoveItem(Target, ItemID)
end
SummonItem(Target, ItemID, 1)
end

