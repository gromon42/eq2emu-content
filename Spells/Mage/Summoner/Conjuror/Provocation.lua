--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/Provocation.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:20
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Antagonize to qualifying pets.
	*Increases Potency of target by 2.1%
	*Increases Haste of target by 20.7
	*Decreases Defense and Parry of target by 11.3
	*Increases Slashing, Piercing and Crushing of target by 6.7

--]]


function cast(Caster, Target, Pot, Atk, DefSkills, OffSkills)
    AddSpellBonus(Target, 659, Pot)
    AddSpellBonus(Target, 617, Atk)
    AddSkillBonus(Target, GetSkillIDByName("Defense"), DefSkills)
    AddSkillBonus(Target, GetSkillIDByName("Parry"), DefSkills)
    AddSkillBonus(Target, GetSkillIDByName("Piercing"), OffSkills)
    AddSkillBonus(Target, GetSkillIDByName("Slashing"), OffSkills)
    AddSkillBonus(Target, GetSkillIDByName("Crushing"), OffSkills)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
end
