--[[
    Script Name    : SpawnScripts/NorthQeynos/DelacarMithanson.lua
    Script Purpose : Delacar Mithanson, palace steps, North Qeynos. Gives the level 19 subclass quests (SpawnScripts/Generic/SubclassGiver.lua).
--]]
require "SpawnScripts/Generic/SubclassGiver"

function spawn(NPC)
    SubclassGiverSpawn(NPC, "delacar")
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    SubclassGiverHail(NPC, Spawn, "delacar")
end
