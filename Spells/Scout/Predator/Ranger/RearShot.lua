--[[
    Script Name    : Spells/Scout/Predator/Ranger/RearShot.lua
    Script Author  : Jabantiz
    Script Date    : 2014.03.09 08:03:08
    Script Purpose : 
                   : 
--]]

function precast(Caster, Target)
    -- Must be flanking or behind
    if not IsFlanking(Caster, Target) then
        SendMessage(Caster, "Must be flanking or behind.", "yellow")
        return false
    end

    -- Requires bow
    local item = GetEquippedItemBySlot(Caster, 16)
    if not item or GetItemType(item) ~= 2 then
        -- no item or item is not a ranged item (no way to determine different range items currently)
        return false, 68
    end

    return true
end

function cast(Caster, Target, Snare, MinVal, MaxVal)
    -- Inflicts 22 - 38 ranged damage on target
    if MaxVal ~= nil and MinVal < MaxVal then
        SpellDamage(Target, 0, math.random(MinVal, MaxVal))
    else
        SpellDamage(Target, 0, MinVal)
    end

    -- Applies Snare on termination.  Lasts for 24.0 seconds.
    --     Slows target by 27.4%
    --     5% chance to dispel when target receives hostile action
    --     5% chance to dispel when target takes damage
    ApplyTerminationSnare(Caster, Target, Snare)
end

-- "Applies Snare on termination. Lasts for 24.0 seconds.": the proc snare Ensnare (5501, tier 1) with this
-- tier's slow and a 24 s duration
function ApplyTerminationSnare(Caster, Target, Snare)
    if Caster == nil or Target == nil or not IsAlive(Target) then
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

