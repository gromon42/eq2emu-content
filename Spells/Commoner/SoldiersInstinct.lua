--[[
    Script Name    : Spells/Commoner/SoldiersInstinct.lua
    Script Author  : neatz09
    Script Date    : 2020.04.10 12:04:51
    Script Purpose : Soldier's Instinct heroic opportunity (2004 version)
--]]

-- Increases attack speed of the caster by 20% for 90 seconds.

function cast(Caster, Target)
    AddSpellBonus(Target, 617, 20)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
