--[[
    Script Name    : Spells/Scout/Predator/Assassin/Vex.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 08:11:17
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases Defense of target by 5.9
*Decreases Mitigation of target vs physical damage by 99

--]]


function cast(Caster, Target, Def, Mit)
    -- Decreases Defense of target by 5.9
    AddSkillBonus(Target, GetSkillIDByName("Defense"), Def)
    -- Decreases Mitigation of target vs physical damage by 99
    AddSpellBonus(Target, 200, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
end
