--[[
    Script Name    : Spells/Priest/Cleric/Templar/InvoluntaryCure.lua
    Script Purpose : Involuntary Cure (5858, 5859)
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- Cures one physical (trauma) detriment up to Levels on the one hit, heals their group within 10 m.
function cast(Caster, Target, Levels, Low, High)
    CureByType(1, 1, "", Levels, Caster)
    SpellHeal("Heal", Low, High)
end
