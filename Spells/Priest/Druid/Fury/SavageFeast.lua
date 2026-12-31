--[[
    Script Name    : Spells/Priest/Druid/Fury/SavageFeast.lua
    Script Purpose : Savage Feast (5864), cast by Savage Feast's trigger
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- Group (AE), 18 s: heal at once and every 3 s, STR/AGI/WIS/INT, STA, base avoidance %, elemental/noxious/arcane
-- mitigation, spell power cost reduction %.
function cast(Caster, Target, Low, High, Stats, Sta, Avoid, Mit, Cost)
    SpellHeal("Heal", Low, High)
    AddSpellBonus(Target, 0, Stats)
    AddSpellBonus(Target, 2, Stats)
    AddSpellBonus(Target, 3, Stats)
    AddSpellBonus(Target, 4, Stats)
    AddSpellBonus(Target, 1, Sta)
    AddSpellBonus(Target, 696, Avoid)
    AddSpellBonus(Target, 201, Mit)
    AddSpellBonus(Target, 202, Mit)
    AddSpellBonus(Target, 203, Mit)
    AddSpellBonus(Target, 133, Cost)
end

function tick(Caster, Target, Low, High)
    SpellHeal("Heal", Low, High)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
