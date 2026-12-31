--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/UndyingAdherent.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:28
    Script Purpose : 
                   : 
--]]

-- Summons the undead knight PetID (8350103..8350106 by tier).
function cast(Caster, Target, PetID)
    SummonPet(Caster, PetID)
end

function remove(Caster, Target)
    local Pet = GetPet(Caster)
    if Pet ~= nil then
        DismissPet(Pet)
    end
end
