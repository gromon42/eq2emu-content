--[[
    Script Name    : Spells/Scout/Rogue/Brigand/Knockaround.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.03 11:12:37
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases AGI of target by 15.7
*Decreases Defense of target by 5.9

--]]


function cast(Caster, Target, Def, Agi)
    -- Decreases AGI of target by 15.7
    AddSpellBonus(Target, 2, Agi)
    -- Decreases Defense of target by 5.9
    AddSkillBonus(Target, GetSkillIDByName("Defense"), Def)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
end
