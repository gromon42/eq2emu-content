--[[
    Script Name    : Spells/Mage/Sorcerer/Wizard/HeatStroke.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.06 12:11:17
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 18 - 29 heat damage on target instantly and every 2 seconds

--]]


function cast(Caster, Target, DoTType, MinVal, MaxVal)
    SpellDamage(Target, DoTType, MinVal, MaxVal)
end

function tick(Caster, Target, DoTType, MinVal, MaxVal)
    SpellDamage(Target, DoTType, MinVal, MaxVal)
end
