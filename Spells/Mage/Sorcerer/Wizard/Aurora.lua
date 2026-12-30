--[[
    Script Name    : Spells/Mage/Sorcerer/Wizard/Aurora.lua
    Script Author  : neatz09
    Script Date    : 2019.10.15 01:10:51
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Mesmerizes target
-- Prevents AOE (except when direct) 
-- Roots caster
-- Dispelled when target takes damage
-- Does not affect Epic targets
-- Resistibility increases against targets higher than level 29.

function precast(Caster, Target)
    if IsEpic(Target) then
        return false, 43
    end
    return true
end

function cast(Caster, Target)
    AddControlEffect(Target, 1, 1)
    AddControlEffect(Caster, 5, 1)
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 1, 1)
    RemoveControlEffect(Caster, 5, 1)
end
