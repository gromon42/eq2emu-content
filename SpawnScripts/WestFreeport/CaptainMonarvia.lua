--[[
    Script Name    : SpawnScripts/WestFreeport/CaptainMonarvia.lua
    Script Purpose : Captain Monarvia, Freeport Militia House, West Freeport. Gives the level 19 subclass quests (SpawnScripts/Generic/SubclassGiver.lua).
--]]
require "SpawnScripts/Generic/SubclassGiver"

function spawn(NPC)
    SubclassGiverSpawn(NPC, "monarvia")
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    SubclassGiverHail(NPC, Spawn, "monarvia")
end
