--[[
    Script Name    : Spells/Scout/Predator/Assassin/InsidiousCut.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 07:11:18
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 42 - 71 piercing damage on target
*Inflicts 12 - 19 piercing damage on target instantly and every 4 seconds

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax)
    -- Inflicts 42 - 71 piercing damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Inflicts 12 - 19 piercing damage on target instantly and every 4 seconds
    SpellDamage(Target, DoTType, DoTMin, DoTMax)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax)
    SpellDamage(Target, DoTType, DoTMin, DoTMax)
end
