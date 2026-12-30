--[[
    Script Name    : Spells/Fighter/Crusader/Shadowknight/DeviousEvasion.lua
    Script Author  : neatz09
    Script Date    : 2019.10.18 08:10:08
    Script Purpose : 
                   : 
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
