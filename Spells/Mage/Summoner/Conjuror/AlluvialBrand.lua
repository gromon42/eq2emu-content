--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/AlluvialBrand.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:35
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Increases Defense of group members' pets (AE) by 4.4
*Increases Mitigation of group members (AE) vs all damage by 70

--]]


function cast(Caster, Target, PetDefense, Mit)
    AddSpellBonus(Target, 200, Mit)
    AddSpellBonus(Target, 201, Mit)
    AddSpellBonus(Target, 202, Mit)
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
