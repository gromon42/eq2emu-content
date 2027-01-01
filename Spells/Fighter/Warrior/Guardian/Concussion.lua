--[[
    Script Name    : Spells/Fighter/Warrior/Guardian/Concussion.lua
    Script Author  : Dello
    Script Date    : 2013.08.11 02:08:51
    Script Purpose : Batter, Vindication: damage and lower casting skills on the target
    Script Notes   : classspells (Eternal Pigs) 2027.01.01: damage first; the skill debuff only when the hit landed.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal, SkillAmt)
    if MaxVal ~= nil and MinVal < MaxVal then
        SpellDamage(Target, DmgType, math.random(MinVal, MaxVal))
    else
        SpellDamage(Target, DmgType, MinVal)
    end

    if LastSpellAttackHit() then
        AddSkillBonus(Target, GetSkillIDByName("Ordination"), SkillAmt)
        AddSkillBonus(Target, GetSkillIDByName("Ministration"), SkillAmt)
        AddSkillBonus(Target, GetSkillIDByName("Disruption"), SkillAmt)
        AddSkillBonus(Target, GetSkillIDByName("Subjugation"), SkillAmt)
    end
end

function remove(Caster, Target)
    RemoveSkillBonus(Target)
end
