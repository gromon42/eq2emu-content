--[[
    Script Name    : Spells/Scout/Rogue/Brigand/DoubleBlast.lua
    Script Author  : Zcoretri
    Script Date    : 17.March.2014
    Script Purpose : 
                   : 
--]]

function precast(Caster, Target)
    -- If weapon equipped in Ranged
    local item = GetEquippedItemBySlot(Caster, 16)
    if not item or GetItemType(item) ~= 2 then
        -- no item or item is not a ranged item (no way to determine different range items currently)
        return false, 68
    end
    
    return true
end

function cast(Caster, Target, MinDmg, MaxDmg, MinDmg2, MaxDmg2)
    -- Inflicts ranged damage on target x2 if first one hits
    SpellDamage(Target, 2, MinDmg, MaxDmg)
    if LastSpellAttackHit() then
        SpellDamage(Target, 2, MinDmg2, MaxDmg2)
    end
    -- Applies Knockdown on termination.  Lasts for 2.5 seconds.
    -- Throws target back
    -- Blurs vision of target
    -- Stuns target
    -- Does not affect Epic targets
    if not IsEpic(Target) then
        Knockback(Caster, Target, 2500)
    end
    ApplyKnockdown(Caster, Target, 25)
end

-- Knockdown 5001 (stun and blur, not on epic targets) cast with this art's duration in tenths of a second:
-- the art itself has no duration, so an effect put on the target in cast() would end at once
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
