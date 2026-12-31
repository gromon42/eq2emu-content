--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/HowloftheDamned.lua
    Script Author  : Jabantiz
    Script Date    : 2013.12.07 11:12:43
    Script Purpose : Updated 10-19-19 Neatz09
                   : 
--]]

function cast(Caster, Target, AtkSpeed, DefPenalty, CastSkills, ProcDmgType, ProcDmg, ProcHeal, Focus)
    -- Increases Haste of target
    AddSpellBonus(Target, 617, AtkSpeed)
    -- Decreases Defense and Parry of target
    AddSkillBonus(Target, GetSkillIDByName("Defense"), DefPenalty)
    AddSkillBonus(Target, GetSkillIDByName("Parry"), DefPenalty)
    -- Increases Disruption, Subjugation and Focus of target
    AddSkillBonus(Target, GetSkillIDByName("Focus"), Focus)
    AddSkillBonus(Target, GetSkillIDByName("Subjugation"), CastSkills)
    AddSkillBonus(Target, GetSkillIDByName("Disruption"), CastSkills)
    -- On any combat or spell hit this spell may cast Clawing of the Soul on target of attack (about 2 times a minute)
    AddProc(Target, 1, 8)
end

function proc(Caster, Target, Type, AtkSpeed, DefPenalty, CastSkills, ProcDmgType, ProcDmg, ProcHeal, Focus)
    if Type ~= 1 or Target == nil or ProcDmg == nil then
        return
    end
    -- Inflicts disease damage on target
    ProcDamage(Caster, Target, "Clawing of the Soul", ProcDmgType, ProcDmg, ProcDmg)
    -- Heals caster
    local Necro = GetSpellCaster()
    if Necro ~= nil and ProcHeal ~= nil and IsAlive(Necro) then
        SpellHeal("Heal", ProcHeal, ProcHeal, Necro)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
    RemoveProc(Target)
end
