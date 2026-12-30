--[[
    Script Name    : Spells/Scout/Rogue/Brigand/Entangle.lua
    Script Author  : neatz09
    Script Date    : 2020.10.25 05:10:24
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Applies Snare on termination.  Lasts for 24.0 seconds.
--     Slows target by 32.0%
--     5% chance to dispel when target receives hostile action
--     5% chance to dispel when target takes damage
-- Slows target encounter by 38.4%
-- 5% chance to dispel when target takes damage

function cast(Caster, Target, EncounterSlow, Slow, Chance)
    if EncounterSlow == nil then
        return
    end
    -- Slows target encounter; 5% chance to dispel when target takes damage
    SetSpellSnareValue(EncounterSlow, Target)
    AddControlEffect(Target, 11)
    AddProc(Target, 15, Chance or 5)
end

function proc(Self, Attacker, Type)
    if Type == 15 then
        CancelSpell()
    end
end

function remove(Caster, Target, Reason, EncounterSlow, Slow, Chance)
    RemoveControlEffect(Target, 11)
    RemoveProc(Target)
    -- Applies Snare on termination. Lasts for 24.0 seconds.
    local Initial = GetSpellInitialTarget()
    if Initial ~= nil and GetID(Target) == GetID(Initial) then
        ApplyTerminationSnare(Caster, Target, Slow)
    end
end

-- "Applies Snare on termination. Lasts for 24.0 seconds.": the proc snare Ensnare (5501, tier 1) with this
-- tier's slow and a 24 s duration
function ApplyTerminationSnare(Caster, Target, Snare)
    if Caster == nil or Target == nil or Snare == nil or not IsAlive(Target) then
        return
    end
    local Spell = GetSpell(5501, 1)
    if Spell ~= nil then
        SetSpellDataIndex(Spell, 0, Snare)
        SetSpellData(Spell, "duration1", 240)
        SetSpellData(Spell, "duration2", 240)
        CastCustomSpell(Spell, Caster, Target)
    end
end
