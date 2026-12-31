--[[
    Script Name    : Spells/Scout/Predator/Ranger/LeapingCut.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 09:11:36
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 13 - 23 melee damage on target
*Inflicts 37 piercing damage on target instantly and every 2.6 seconds

--]]


function cast(Caster, Target, DoTType, DoTDmg, DmgType, MinVal, MaxVal)
    -- Inflicts 13 - 23 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Inflicts 37 piercing damage on target instantly and every 2.6 seconds
    SpellDamage(Target, DoTType, DoTDmg)
end

function tick(Caster, Target, DoTType, DoTDmg, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DoTType, DoTDmg)
end
