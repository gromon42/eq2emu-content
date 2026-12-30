--[[
    Script Name    : SpawnScripts/QueensColony/Goblintent11.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : Goblin_tent11 (Queen's Colony goblin camp prop)
                   : Same empty behaviour as its siblings goblintent01.lua and Goblintent13.lua.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
