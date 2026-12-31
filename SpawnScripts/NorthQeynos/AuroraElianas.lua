--[[
    Script Name    : SpawnScripts/NorthQeynos/AuroraElianas.lua
    Script Purpose : Aurora Elianas, Temple of Life, North Qeynos. Gives the level 19 subclass quests (SpawnScripts/Generic/SubclassGiver.lua).
--]]
require "SpawnScripts/Generic/SubclassGiver"

function spawn(NPC)
    SubclassGiverSpawn(NPC, "aurora")
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    SubclassGiverHail(NPC, Spawn, "aurora")
end
