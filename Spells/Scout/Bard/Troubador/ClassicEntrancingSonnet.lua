--[[
    Script Name    : Spells/Scout/Bard/Troubador/ClassicEntrancingSonnet.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.21 05:11:50
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Charms target
*Certain enemies cannot be charmed
*Does not affect Epic targets
*Does not affect Epic targets

--]]


function cast(Caster, Target)
    -- Charms target; does not affect Epic targets
    if not IsEpic(Target) then
        Charm(Caster, Target)
    end
end

function remove(Caster, Target)
    local pet = GetCharmedPet(Caster)
    if pet ~= nil then
        DismissPet(pet)
    end
end
