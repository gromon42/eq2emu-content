--[[
    Script Name    : Spells/Scout/Predator/Ranger/SnipingShot.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.02 08:12:21
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Snare on termination.  Lasts for 24.0 seconds.
	*Slows target by 32.2%
	*5% chance to dispel when target receives hostile action
	*5% chance to dispel when target takes damage
*Inflicts 196 - 327 ranged damage on target
*Must be flanking or behind
*Requires bow or aim

--]]


function precast(Caster, Target)
    -- Must be flanking or behind
    if not IsFlanking(Caster, Target) then
        SendMessage(Caster, "Must be flanking or behind", "yellow")
        return false
    end
    -- Requires a ranged weapon
    local item = GetEquippedItemBySlot(Caster, 16)
    if not item or GetItemType(item) ~= 2 then
        return false, 68
    end
    return true
end

function cast(Caster, Target, Snare, MinVal, MaxVal)
    -- Inflicts 196 - 327 ranged damage on target
    SpellDamage(Target, 2, MinVal, MaxVal)
    -- Applies Snare on termination. Lasts for 24.0 seconds. Slows target by 32.2%
    ApplyTerminationSnare(Caster, Target, Snare)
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
