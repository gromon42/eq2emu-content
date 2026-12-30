--[[
    Script Name    : Spells/Mage/Sorcerer/Wizard/DazzlingSeal.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.05 11:11:36
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases STR and INT of group members (AE) by 18.2

--]]


function cast(Caster, Target, Stat)
    AddSpellBonus(Target, 0, Stat)
    AddSpellBonus(Target, 4, Stat)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
