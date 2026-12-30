--[[
    Script Name    : SpawnScripts/Nektulos/HaroldWinemaster.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : Harold Winemaster (Nektulos Forest, Port Naythex)
                   : Faces whoever hails him. His quests (The Case of the Poisoned Wine, Defending Harold
                   : Winemaster) are not in the database.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
