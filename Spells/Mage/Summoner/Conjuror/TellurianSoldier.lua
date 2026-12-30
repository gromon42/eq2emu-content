--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/TellurianSoldier.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.13 10:11:16
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Summons a pet earthen avatar

--]]


function cast(Caster, Target, PetID)
    SummonPet(Caster, PetID)
end

function remove(Caster, Target)
    local Pet = GetPet(Caster)
    if Pet ~= nil then
        DismissPet(Pet)
    end
end
