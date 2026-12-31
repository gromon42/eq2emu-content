--[[
    Script Name    : Spells/Priest/Shaman/Mystic/ColdFire.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:05
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 34 - 42 cold damage on target instantly and every 3 seconds

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, Bonus)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    
end

function tick(Caster, Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end
