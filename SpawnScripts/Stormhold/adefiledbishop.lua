--[[
    Script Name    : SpawnScripts/Stormhold/adefiledbishop.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a defiled bishop (L20, Stormhold, the Chessboard)
                   : Stands at its placement. Combat and loot come from the database (no stat override).
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
