--[[
    Script Name    : Spells/Fighter/Warrior/Berserker/BloodRage.lua
    Script Author  : neatz09
    Script Date    : 2019.10.14 08:10:40
    Script Purpose : 
                   : 
--]]

-- When damaged with a melee weapon this spell has a 33% chance to cast Adrenal Flow on caster.  
--     Heals caster for 1.3 - 1.9% of max health
--         This effect cannot be critically applied.
--     This effect can only trigger once every 0.2 seconds.

function cast(Caster, Target, HealMin, HealMax, Chance)
    -- "when damaged with a melee weapon": 16 fires only for player attackers until the server fix, so 15 (damaged)
    AddProc(Caster, 15, Chance or 33)
end

function proc(Caster, Target, Type, HealMin, HealMax, Chance)
    if Type == 15 then
        SpellHeal("Heal", HealMin, HealMax, Caster, 0, 0, "Adrenal Flow")
    end
end

function remove(Caster, Target)
    RemoveProc(Caster)
end
