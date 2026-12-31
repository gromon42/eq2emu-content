--[[
    Script Name    : Spells/Priest/Shaman/Defiler/Foreboding.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:00
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases STA of target by 23.4
*Increases Max Power of target by 121.5

--]]


function cast(Caster, Target, Sta, Power)
    AddSpellBonus(Target, 1, Sta)
    AddSpellBonus(Target, 501, Power)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
