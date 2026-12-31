--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/NullmailArmor.lua
    Script Purpose : Nullmail Armor (5866), cast by Nullmail
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- 12 s: +Dodge % base avoidance, +Mit mitigation vs physical, elemental, noxious and arcane, immune to AE spells
-- (immunity type 7; a spell aimed directly at the warlock still lands).
function cast(Caster, Target, Dodge, Mit)
    AddImmunitySpell(7, Target)
    AddSpellBonus(Target, 696, Dodge)
    AddSpellBonus(Target, 200, Mit)
    AddSpellBonus(Target, 201, Mit)
    AddSpellBonus(Target, 202, Mit)
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveImmunitySpell(7, Target)
    RemoveSpellBonus(Target)
end
