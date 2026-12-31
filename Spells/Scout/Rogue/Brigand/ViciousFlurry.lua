--[[
    Script Name    : Spells/Scout/Rogue/Brigand/ViciousFlurry.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.03 11:12:40
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 60 - 100 melee damage on target
*Inflicts 60 - 100 melee damage on target

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, DmgType2, MinVal2, MaxVal2)
    -- Inflicts 60 - 100 melee damage on target, twice
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType2, MinVal2, MaxVal2)
end
