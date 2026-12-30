--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/DarkPactClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 05:11:06
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases Disruption, Subjugation, Ordination, Ministration and Aggression of group members (AE) by 7.0

--]]


function cast(Caster, Target, Skills)
    AddSkillBonus(Target, GetSkillIDByName("Disruption"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Subjugation"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Ordination"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Ministration"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Aggression"), Skills)
end

function remove(Caster, Target)
    RemoveSkillBonus(Target)
end
