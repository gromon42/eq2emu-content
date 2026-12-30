--[[
    Script Name    : Spells/Priest/Shaman/Mystic/KeeningHaze.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:19
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases Haste of target by 11.2
*Decreases Crushing, Slashing and Piercing of target by 3.2

--]]


function cast(Caster, Target, Haste, Skills)
    AddSpellBonus(Target, 617, Haste)
    AddSkillBonus(Target, GetSkillIDByName("Slashing"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Piercing"), Skills)
    AddSkillBonus(Target, GetSkillIDByName("Crushing"), Skills)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
end
