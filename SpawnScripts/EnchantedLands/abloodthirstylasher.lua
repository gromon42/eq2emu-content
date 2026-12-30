--[[
    Script Name    : SpawnScripts/EnchantedLands/abloodthirstylasher.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a bloodthirsty lasher (L34-35, Enchanted Lands)
                   : Wildlife: wanders a 4 m loop around its spawn point (PigsRoam.lua), only at placements
                   : checked against the zone geometry and not in a camp (spawn group); otherwise it stays put.
                   : Level, faction, combat and loot come from the database. No 2006 script survives for it.
--]]

require "SpawnScripts/EnchantedLands/PigsRoam"

function spawn(NPC)
    PigsRoam(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
