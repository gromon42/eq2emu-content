--[[
    Script Name    : SpawnScripts/Deathfist2/aDeathfistcenturion.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a Deathfist centurion (L50, Deathfist Citadel: Assault)
                   : Stands at its placement. Combat and loot come from the database.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
