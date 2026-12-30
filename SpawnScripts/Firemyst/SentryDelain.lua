--[[
    Script Name    : SpawnScripts/Firemyst/SentryDelain.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : Sentry Delain (The Firemyst Gully)
                   : Same patrol as SpawnScripts/Firemyst1/SentryDelain.lua (zone 14), with its coordinates read
                   : correctly: that file writes -1,088.97 (a thousands comma, so x became -1) and puts the heading
                   : before the speed. No NPCModule: he is not attackable. Points checked against the zone map.
--]]

function spawn(NPC)
    AddTimer(NPC, 6000, "waypoints")
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end

function waypoints(NPC)
    MovementLoopAddLocation(NPC, -1088.97, -20.34, 744.10, 2, MakeRandomInt(10, 24))
    MovementLoopAddLocation(NPC, -1083.25, -19.47, 744.76, 2, MakeRandomInt(10, 24))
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
