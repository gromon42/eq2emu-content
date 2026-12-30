--[[
    Script Name    : SpawnScripts/Generic/ADarkbladeAssassin.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a Darkblade assassin (L10, The Darkblade Den of Assassins)
                   : Replaces the 2019 draft (original/ keeps it): its group_dead said "group_dead triggered" and
                   : made the player say "I killed the first group", read a spawn location that does not exist
                   : (1586531, Lua error) and spawned a second Sinyaz and Zaynis V'rix while their placements
                   : (1586529/1586530, respawn 1 h) already hold them. Combat and loot come from the database.
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
