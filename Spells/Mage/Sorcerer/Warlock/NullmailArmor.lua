--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/NullmailArmor.lua
    Script Purpose : Nullmail Armor (5866), cast by Nullmail
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- 12 s: +Dodge % base avoidance, +Mit mitigation vs physical, elemental, noxious and arcane.
function cast(Caster, Target, Dodge, Mit)
    AddSpellBonus(Target, 696, Dodge)
    AddSpellBonus(Target, 200, Mit)
    AddSpellBonus(Target, 201, Mit)
    AddSpellBonus(Target, 202, Mit)
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
