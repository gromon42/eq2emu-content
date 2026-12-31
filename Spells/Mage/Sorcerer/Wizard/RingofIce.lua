--[[
    Script Name    : Spells/Mage/Sorcerer/Wizard/RingofIce.lua
    Script Author  : neatz09
    Script Date    : 2020.09.26 04:09:17
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Applies Icy Grasp on termination.  Lasts for 12.0 seconds.
--     Slows target by 37.7%
--     5% chance to dispel when target receives hostile action
--     5% chance to dispel when target takes damage
-- Roots target encounter
-- 20% chance to dispel when target takes damage
-- Does not affect Epic targets
-- Resistibility increases against targets higher than level 29.

function cast(Caster, Target, Snare)
    if not IsEpic(Target) then
        AddControlEffect(Target, 5, 1)
    end
end

function remove(Caster, Target, Reason, Snare)
    RemoveControlEffect(Target, 5, 1)
    if Snare ~= nil and not IsEpic(Target) then
        ApplyTerminationSnare(Caster, Target, Snare)
    end
end

function ApplyTerminationSnare(Caster, Target, Snare)
    if Caster == nil or Target == nil or not IsAlive(Target) then
        return
    end
    local Spell = GetSpell(5501, 1)
    if Spell ~= nil then
        SetSpellDataIndex(Spell, 0, Snare)
        SetSpellData(Spell, "duration1", 120)
        SetSpellData(Spell, "duration2", 120)
        CastCustomSpell(Spell, Caster, Target)
    end
end
