--[[
    Script Name    : Spells/Scout/Bard/Troubadour/GracefulAvoidance.lua
    Script Author  : Zcoretri
    Script Date    : 4.April.2014
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, Defense)
    AddSkillBonus(Target, GetSkillIDByName("Defense"), Defense)
end

function remove(Caster, Target)
    RemoveSkillBonus(Target)
end
