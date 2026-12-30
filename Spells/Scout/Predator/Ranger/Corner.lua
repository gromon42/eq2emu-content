--[[
    Script Name    : Spells/Scout/Predator/Ranger/Corner.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 09:11:17
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases Defense of target by 8.9

--]]


function cast(Caster, Target, Def)
    -- Decreases Defense of target by 8.9
    AddSkillBonus(Target, GetSkillIDByName("Defense"), Def)
end

function remove(Caster, Target)
    RemoveSkillBonus(Target)
end
