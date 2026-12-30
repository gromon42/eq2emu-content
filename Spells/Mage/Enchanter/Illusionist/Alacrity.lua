--[[
    Script Name    : Spells/Mage/Enchanter/Illusionist/Alacrity.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.12 11:11:03
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases Haste of target by 23.0

--]]


function cast(Caster, Target, Haste)
    AddSpellBonus(Target, 617, Haste)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
