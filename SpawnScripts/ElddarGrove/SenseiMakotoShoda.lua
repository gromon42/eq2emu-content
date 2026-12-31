--[[
    Script Name    : SpawnScripts/ElddarGrove/SenseiMakotoShoda.lua
    Script Purpose : Sensei Makoto Shoda, dojo in the Elddar Grove. Gives the level 19 subclass quests (SpawnScripts/Generic/SubclassGiver.lua).
--]]
require "SpawnScripts/Generic/SubclassGiver"

function spawn(NPC)
    SubclassGiverSpawn(NPC, "makoto")
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    SubclassGiverHail(NPC, Spawn, "makoto")
end
