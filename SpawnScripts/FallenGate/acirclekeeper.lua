--[[
    Script Name    : SpawnScripts/FallenGate/acirclekeeper.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a circle keeper (L25 ^^^, Fallen Gate, the Bull's Pit)
                   : Paths around its spot as in 2006 ("pathing around The Bull's Pit"). The loop points were
                   : checked against the zone collision map (same floor, nothing in the way).
--]]

function spawn(NPC)
    waypoints(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end

function waypoints(NPC)
    MovementLoopAddLocation(NPC, -16.30, -24.68, -205.50, 2, MakeRandomInt(5, 10))
    MovementLoopAddLocation(NPC, -12.06, -24.68, -209.74, 2, 0)
    MovementLoopAddLocation(NPC, -16.30, -24.68, -211.50, 2, 0)
    MovementLoopAddLocation(NPC, -20.54, -24.68, -209.74, 2, 0)
    MovementLoopAddLocation(NPC, -20.54, -24.68, -201.26, 2, 0)
    MovementLoopAddLocation(NPC, -16.30, -24.68, -199.50, 2, 0)
end
