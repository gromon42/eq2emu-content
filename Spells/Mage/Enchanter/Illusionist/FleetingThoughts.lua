--[[
    Script Name    : Spells/Mage/Enchanter/Illusionist/FleetingThoughts.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.12 11:11:05
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases INT and WIS of group members (AE) by 18.2
*Increases Mitigation of group members (AE) vs elemental, noxious and arcane damage by 129

--]]


function cast(Caster, Target, Stat, Mit)
    AddSpellBonus(Target, 4, Stat)
    AddSpellBonus(Target, 3, Stat)
    AddSpellBonus(Target, 201, Mit)
    AddSpellBonus(Target, 202, Mit)
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
