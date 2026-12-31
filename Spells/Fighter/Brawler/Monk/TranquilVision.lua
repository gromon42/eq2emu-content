--[[
    Script Name    : Spells/Fighter/Brawler/Monk/TranquilVision.lua
    Script Author  : neatz09
    Script Date    : 2019.10.11 09:10:04
    Script Purpose : 
                   : 
--]]

local STAT = 107 -- Deflection of caster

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
