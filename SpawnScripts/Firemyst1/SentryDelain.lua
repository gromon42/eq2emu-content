--[[
    Script Name    : SpawnScripts/Firemyst1/SentryDelain.lua
    Script Author  : Premierio015
    Script Date    : 2023.04.15 10:04:59
    Script Purpose : Sentry Delain (zone 14). 30/12/2026, Eternal Pigs: patrol x read as -1 (thousands comma
                   : in -1,088.97) and heading passed as speed; fixed like SpawnScripts/Firemyst/SentryDelain.lua.
                   : 
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
    NPCModule(NPC, Spawn)
    AddTimer(NPC, 6000, "waypoints")
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	
end

function respawn(NPC)
	spawn(NPC)
end

function waypoints(NPC, Spawn)
    MovementLoopAddLocation(NPC, -1088.97, -20.34, 744.10, 2,  MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1083.25, -19.47, 744.76, 2,  MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1085.06, -19.43, 747.45, 2, MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1097.65, -21.34, 748.57, 2, MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1098.46, -21.67, 746.02, 2, MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1097.30, -21.66, 743.78, 2, MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1091.18, -20.63, 744.73, 2, MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1086.03, -19.81, 744.93, 2, MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1083.46, -19.32, 745.92, 2, MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1095.30, -21.18, 745.68, 2, MakeRandomInt(10, 24))
	MovementLoopAddLocation(NPC, -1098.28, -22.15, 740.17, 2, MakeRandomInt(10, 24))
end