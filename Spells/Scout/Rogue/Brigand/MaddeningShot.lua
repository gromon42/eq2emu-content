--[[
    Script Name    : Spells/Scout/Rogue/Brigand/MaddeningShot.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.04 03:12:36
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Knockdown on termination.  Lasts for 2.5 seconds.
	*Throws target back
	*Blurs vision of target
	*Stuns target
	*Does not affect Epic targets
*Inflicts 63 - 105 ranged damage on target
*Inflicts 63 - 105 ranged damage on target
*If weapon equipped in Ranged

--]]


function precast(Caster, Target)
    -- Requires a ranged weapon
    local item = GetEquippedItemBySlot(Caster, 16)
    if not item or GetItemType(item) ~= 2 then
        return false, 68
    end
    return true
end

function cast(Caster, Target, MinVal, MaxVal, MinVal2, MaxVal2)
    -- Inflicts 63 - 105 ranged damage on target, twice
    SpellDamage(Target, 2, MinVal, MaxVal)
    SpellDamage(Target, 2, MinVal2, MaxVal2)
    -- Applies Knockdown on termination. Lasts for 2.5 seconds. Does not affect Epic targets
    if not IsEpic(Target) and LastSpellAttackHit() then
        Knockback(Caster, Target, 2500)
        ApplyKnockdown(Caster, Target, 25)
    end
end

-- Knockdown 5001 (stun and blur, not on epic targets) cast with this length in tenths of a second
function ApplyKnockdown(Caster, Target, Tenths)
    if Caster == nil or Target == nil or not IsAlive(Target) or IsEpic(Target) then
        return
    end
    local Spell = GetSpell(5001, 1)
    if Spell ~= nil then
        SetSpellData(Spell, "duration1", Tenths)
        SetSpellData(Spell, "duration2", Tenths)
        CastCustomSpell(Spell, Caster, Target)
    end
end
