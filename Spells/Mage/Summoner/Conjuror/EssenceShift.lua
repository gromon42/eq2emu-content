--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/EssenceShift.lua
    Script Author  : Jabantiz
    Script Date    : 2014.03.12 06:03:02
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, DmgType, Dmg, Power)
    SpellDamage(Target, DmgType, Dmg, Dmg, 2, 1)
    if Power ~= nil then
        SpellHeal("Power", Power, Power, Caster, 2, 1)
    end
end
