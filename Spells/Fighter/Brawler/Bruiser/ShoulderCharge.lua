--[[
    Script Name    : Spells/Fighter/Brawler/Bruiser/ShoulderCharge.lua
    Script Author  : Jabantiz
    Script Date    : 2014.03.11 05:03:52
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    if MaxVal ~= nil and MinVal < MaxVal then
        SpellDamage(Target, DmgType, math.random(MinVal, MaxVal))
    else
        SpellDamage(Target, DmgType, MinVal)
    end
    if not IsEpic(Target) and LastSpellAttackHit() then
        Knockback(Caster, Target, 2500)
        ApplyKnockdown(Caster, Target, 25)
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
