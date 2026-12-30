--[[
    Script Name    : SpawnScripts/EnchantedLands/adementedRunnyeyemedic.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a demented Runnyeye medic (L35, Enchanted Lands)
                   : Stands where it is placed. Level, faction, combat and loot come from the database.
                   : No 2006 script survives for it (none in the eq2emu-content history).
--]]

function spawn(NPC)
end

function respawn(NPC)
    spawn(NPC)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end
