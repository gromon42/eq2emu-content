--[[
    Script Name    : Spells/Priest/Shaman/Defiler/Degeneration.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.19 07:11:09
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Decreases Haste of target by 11.2
*Decreases DPS of target by 6.7

--]]


function cast(Caster, Target, Haste, Dps)
    AddSpellBonus(Target, 617, Haste)
    AddSpellBonus(Target, 629, Dps)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
