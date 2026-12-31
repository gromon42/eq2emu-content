--[[
    Script Name    : SpawnScripts/EastFreeport/EmissaryMitsya.lua
    Script Purpose : Emissary Mitsya, upstairs in the Seafarer's Roost, East Freeport. Gives the level 19 subclass quests (SpawnScripts/Generic/SubclassGiver.lua).
--]]
require "SpawnScripts/Generic/SubclassGiver"

function spawn(NPC)
    SubclassGiverSpawn(NPC, "mitsya")
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    SubclassGiverHail(NPC, Spawn, "mitsya")
end
