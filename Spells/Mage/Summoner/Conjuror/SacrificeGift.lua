--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/SacrificeGift.lua
    Script Purpose : Sacrifice (5865), cast by Sacrifice on the group
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- Group (AE, 50 m): Pwr power and Heal health.
function cast(Caster, Target, Pwr, Heal)
    SpellHeal("Heal", Heal, Heal)
    SpellHeal("Power", Pwr, Pwr)
end
