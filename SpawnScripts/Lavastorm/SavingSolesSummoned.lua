--[[
    Script Name    : SpawnScripts/Lavastorm/SavingSolesSummoned.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Mobs that "Saving Soles" (9017) spawns on demand: a summoned flare (99007004), Big Squiggly
                   : (99007005), the hungry goblin (99007007) and Efreeti Lord Djarn's copy (99007008). Each one
                   : despawns once its lifetime is over and it is out of combat.
--]]

local LIFETIME = {
	[99007004] = 300000,
	[99007005] = 600000,
	[99007007] = 60000,
	[99007008] = 900000,
}

function spawn(NPC)
	AddTimer(NPC, LIFETIME[GetSpawnID(NPC)] or 300000, "CheckExpire")
end

function respawn(NPC)
	spawn(NPC)
end

function CheckExpire(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, 60000, "CheckExpire")
		return
	end

	Despawn(NPC)
end
