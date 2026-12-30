--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/SuffocatingBreath.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 05:11:50
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 36 - 66 disease damage on target
*Inflicts 21 - 40 disease damage on target every 2 seconds

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax)
    SpellDamage(Target, DoTType, DoTMin, DoTMax)
end
