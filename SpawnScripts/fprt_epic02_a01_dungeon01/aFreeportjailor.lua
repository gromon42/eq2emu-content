--[[
    Script Name    : SpawnScripts/fprt_epic02_a01_dungeon01/aFreeportjailor.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a Freeport jailor (L30, A Musty Dungeon)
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
