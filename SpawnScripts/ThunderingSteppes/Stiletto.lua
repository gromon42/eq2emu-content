--[[
    Script Name    : SpawnScripts/ThunderingSteppes/Stiletto.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Stiletto, ratonga named (level 25 ^^^ heroic) roaming among the Skindancer gnolls between
                   : Deadview Pass and the Gnoll Cave. Drops Stiletto's Orders (loottable 90200), which starts
                   : "Stiletto's Orders Intercepted" (9006).
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
	Named(NPC, Spawn)
	RandomMovement(NPC, Spawn, 25, -25, 2, 8, 15)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
end

function aggro(NPC, Spawn)
	Say(NPC, "You didn't see me. Nobody ever sees me.")
end
