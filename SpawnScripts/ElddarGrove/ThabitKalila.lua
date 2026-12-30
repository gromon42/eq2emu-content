--[[
    Script Name    : SpawnScripts/ElddarGrove/ThabitKalila.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : Thabit Kalila (The Elddar Grove)
                   : Faces whoever hails him. A Frostfell NPC (Feelin' Gifty in Qeynos!); the quest is not in the
                   : database.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
