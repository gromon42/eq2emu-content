--[[
    Script Name    : Spells/Mage/Sorcerer/Wizard/PlasmaticPulse.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.05 11:11:51
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 57 - 106 heat damage on target
*Inflicts 21 - 40 heat damage on target every 2 seconds

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax)
    SpellDamage(Target, DoTType, DoTMin, DoTMax)
end
