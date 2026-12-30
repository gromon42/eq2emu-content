--[[
    Script Name    : Spells/Scout/Predator/Ranger/FocusAim.lua
    Script Author  : neatz09
    Script Date    : 2019.10.17 11:10:31
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Applies Nature's Focus.  Lasts for 10.0 seconds.
--     Group members (AE) will have their chance to hit with a weapon increased by 13.5%
--     Increases Crushing of group members (AE) by 23.8
--     Increases Piercing of group members (AE) by 23.8
--         If profession other than Ranger
--     Increases Slashing of group members (AE) by 23.8
--         If profession other than Ranger
-- Caster will have their chance to hit with a weapon increased by 4.5%
-- Increases Haste of caster by 29.7
-- Increases Multi Attack of caster by 34.1
-- Decreases Slashing and Piercing of caster by 66.0
-- Increases Ranged of caster by 23.8

-- Nature's Focus on the group, and the ranger's own stance. ("chance to hit with a weapon" is accuracy, not a 2006
-- stat: left out)
function cast(Caster, Target, GroupSkill, Haste, Multi, MeleeSkill, Ranged)
    if GroupSkill == nil then
        return
    end
    -- Increases Crushing of group members (AE)
    AddSkillBonus(Target, GetSkillIDByName("Crushing"), GroupSkill)
    -- Increases Piercing and Slashing of group members (AE), if profession other than Ranger
    if GetClass(Target) ~= 39 then
        AddSkillBonus(Target, GetSkillIDByName("Piercing"), GroupSkill)
        AddSkillBonus(Target, GetSkillIDByName("Slashing"), GroupSkill)
    end
    if GetID(Target) == GetID(Caster) then
        -- Increases Haste and Multi Attack of caster
        AddSpellBonus(Target, 617, Haste)
        AddSpellBonus(Target, 641, Multi)
        -- Decreases Slashing and Piercing of caster, increases Ranged of caster
        AddSkillBonus(Target, GetSkillIDByName("Slashing"), MeleeSkill)
        AddSkillBonus(Target, GetSkillIDByName("Piercing"), MeleeSkill)
        AddSkillBonus(Target, GetSkillIDByName("Ranged"), Ranged)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
end
