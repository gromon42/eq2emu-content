--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/BoonoftheLifeless.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:28
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Howl of the Damned to qualifying pets.
	*Increases Haste of target by 20.7
	*Decreases Defense and Parry of target by 11.3
	*Increases Disruption, Subjugation and Focus of target by 10.1
	*On any combat or spell hit this spell may cast Clawing of the Soul on target of attack.  Triggers about 2.0 times per minute. 
		*Inflicts 64 disease damage on target
		*Heals caster for 21
	*Increases Subjugation and Disruption of target by 10.1

--]]


function cast(Caster, Target, Haste, DefPenalty, CastSkills, ProcDmgType, ProcDmg, ProcHeal)
    AddSpellBonus(Target, 617, Haste)
    AddSkillBonus(Target, GetSkillIDByName("Defense"), DefPenalty)
    AddSkillBonus(Target, GetSkillIDByName("Parry"), DefPenalty)
    AddSkillBonus(Target, GetSkillIDByName("Disruption"), CastSkills)
    AddSkillBonus(Target, GetSkillIDByName("Subjugation"), CastSkills)
    AddSkillBonus(Target, GetSkillIDByName("Focus"), CastSkills)
    AddProc(Target, 1, 10)
end

function proc(Owner, Other, Type, Haste, DefPenalty, CastSkills, ProcDmgType, ProcDmg, ProcHeal)
    if Type == 1 and Other ~= nil and IsAlive(Other) then
        ProcDamage(Owner, Other, "Clawing of the Soul", ProcDmgType, ProcDmg)
        SpellHeal("Heal", ProcHeal, 0, Owner)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
    RemoveProc(Target)
end
