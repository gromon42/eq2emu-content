--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/DarkDistortion.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 05:11:26
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 216 - 400 poison damage on target
*Increases power of caster by 21

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, Power)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    ModifyPower(Caster, Power)
end
