--[[
    Script Name    : SpawnScripts/ThunderingSteppes/CelegIxuri.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : Celeg Ixuri (L25 ^^^, Thundering Steppes)
                   : Stands at his placement. InvisCubeCelegThunderingSteppes.lua spawns him for Gildas' Requests
                   : Part VI step 4, sets his target and shouts his line; nothing else needed here.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
