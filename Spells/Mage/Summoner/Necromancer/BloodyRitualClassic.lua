--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/BloodyRitualClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:25
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 41 magic damage on target instantly and every 4 seconds
*Increases power of caster by 13 instantly and every 4 seconds

--]]


function cast(Caster, Target, DmgType, Dmg, Power)
    SpellDamage(Target, DmgType, Dmg)
    ModifyPower(Caster, Power)
end

function tick(Caster, Target, DmgType, Dmg, Power)
    SpellDamage(Target, DmgType, Dmg)
    ModifyPower(Caster, Power)
end
