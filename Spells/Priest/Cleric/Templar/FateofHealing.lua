--[[
    Script Name    : Spells/Priest/Cleric/Templar/FateofHealing.lua
    Script Purpose : Fate of Healing (5862, 5863)
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- Heals the templar's group (AE) for Heal.
function cast(Caster, Target, Heal)
    SpellHeal("Heal", Heal, Heal)
end
