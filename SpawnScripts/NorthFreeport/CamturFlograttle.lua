--[[
    Script Name    : SpawnScripts/NorthFreeport/CamturFlograttle.lua
    Script Purpose : Camtur Flograttle, Academy of Arcane Science, North Freeport. Gives the level 19 subclass quests (SpawnScripts/Generic/SubclassGiver.lua).
--]]
require "SpawnScripts/Generic/SubclassGiver"

function spawn(NPC)
    SubclassGiverSpawn(NPC, "camtur")
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    SubclassGiverHail(NPC, Spawn, "camtur")
end
