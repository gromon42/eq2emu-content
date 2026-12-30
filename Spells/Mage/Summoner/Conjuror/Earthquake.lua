--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/Earthquake.lua
    Script Author  : Jabantiz
    Script Date    : 2014.03.12 06:03:26
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    if MaxVal ~= nil and MinVal < MaxVal then
        SpellDamage(Target, DmgType, math.random(MinVal, MaxVal))
    else
        SpellDamage(Target, DmgType, MinVal)
    end
    Interrupt(Caster, Target)
    if not IsEpic(Target) then
        Knockback(Caster, Target, 1500)
        ApplyKnockdown(Caster, Target, 15)
    end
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
