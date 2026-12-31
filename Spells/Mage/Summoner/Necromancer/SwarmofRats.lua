--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/SwarmofRats.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:47
    Script Purpose : 
                   : 
--]]

-- Summons Count limited pets PetID (plague rats) on the target.
function cast(Caster, Target, Count, PetID)
    local X = GetX(Caster)
    local Y = GetY(Caster)
    local Z = GetZ(Caster)
    for i = 1, Count do
        SummonDumbFirePet(Caster, Target, PetID, X, Y, Z)
    end
end
