--[[
    Script Name    : SpawnScripts/Stormhold/ArchiovianixtheScionofDarkness.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : Archiovianix the Scion of Darkness (L23 ^^^ named, Stormhold, the Chessboard)
                   : Stands at its placement. Combat and loot come from the database.
                   : Its 2006 quest (The Unearthed Scions) is not in the database: nothing scripted here.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
