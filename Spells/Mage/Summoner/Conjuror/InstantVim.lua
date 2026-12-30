--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/InstantVim.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:45
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 241 magic damage on target
*Increases power of caster by 64

--]]


function cast(Caster, Target, DmgType, Dmg, Power)
    SpellDamage(Target, DmgType, Dmg)
    ModifyPower(Caster, Power)
end
