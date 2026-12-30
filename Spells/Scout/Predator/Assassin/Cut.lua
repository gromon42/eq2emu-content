--[[
    Script Name    : Spells/Scout/Predator/Assassin/Cut.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 07:11:44
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 56 - 93 melee damage on target
*Inflicts 11 slashing damage on target every 4 seconds

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTDmg)
    -- Inflicts 56 - 93 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTDmg)
    -- Inflicts 11 slashing damage on target every 4 seconds
    SpellDamage(Target, DoTType, DoTDmg)
end
