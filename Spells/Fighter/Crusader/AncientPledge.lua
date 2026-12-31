--[[
    Script Name    : Spells/Fighter/Crusader/AncientPledge.lua
    Script Purpose : Ancient Pledge (Crusader 18)
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

local STAT = 119 -- Parry of caster

function cast(Caster, Target, Chance, Bonus)
    -- Grants target a X% chance of making an additional attempt to avoid being hit by a melee attack using
    -- the caster's avoidance: needs the server, not in the script
    if Bonus == nil then
        return
    end
    local Amount = math.floor(Bonus + 0.5)
    if Amount ~= 0 then
        AddSpawnSpellBonus(Caster, STAT, Amount)
    end
end

function remove(Caster, Target)
    RemoveSpawnSpellBonus(Caster)
end
