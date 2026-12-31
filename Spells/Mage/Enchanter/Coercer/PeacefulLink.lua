--[[
    Script Name    : Spells/Mage/Enchanter/Coercer/PeacefulLink.lua
    Script Author  : neatz09
    Script Date    : 2019.10.22 05:10:31
    Script Purpose : 
                   : 
--]]

-- When damaged with a melee weapon this spell has a 33% chance to cast Linked Pain on target's attacker.  
--     Decreases threat priority of target by 1 position
-- Decreases Hate Gain of target by 10.7%

function cast(Caster, Target, Chance, Hate)
    -- Decreases Hate Gain of target
    AddSpellBonus(Target, 624, Hate)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
