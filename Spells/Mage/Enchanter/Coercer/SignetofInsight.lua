--[[
    Script Name    : Spells/Mage/Enchanter/Coercer/SignetofInsight.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 10:11:09
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases INT and AGI of group members (AE) by 18.2
*Adds 1.4% to base avoidance.

--]]


function cast(Caster, Target, Stat, Avoid)
    AddSpellBonus(Target, 4, Stat)
    AddSpellBonus(Target, 2, Stat)
    AddSpellBonus(Target, 696, Avoid)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
