--[[
    Script Name    : SpawnScripts/Lavastorm/alivingblaze.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a living blaze (L10, Lavastorm)
                   : Stands at its placement. Target of the Frostfell quest A Deepice Mystery (ZoneScripts/Lavastorm.lua).
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
