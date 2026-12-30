--[[
    Script Name    : SpawnScripts/Antonica/TheGrandPrankster.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : The Grand Prankster <Planar Manifestation> (Antonica)
                   : Faces whoever hails him. A Bristlebane Day event NPC; no event quest in the database.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
