--[[
	Script Name	: SpawnScripts/MiragulsMenagerie/MasterTLysAmbush.lua
	Script Purpose	: Master T'Lys in the summoning room, step 12 of "An Eye for Power" (9012), spawn 99005036.
	Script Notes	: Spawned with his six minions. He leaves when the minions are all dead (the quest makes him
			  shout and leave at that moment) or after ten minutes without a fight.
--]]

local MINION = 99005037
local CHECK_MS = 15000
local IDLE_LIMIT = 40

function spawn(NPC)
	SetTempVariable(NPC, "idle_checks", "0")
	AddTimer(NPC, CHECK_MS, "Check")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	Say(NPC, "The eye belongs to me!")
end

function Check(NPC)
	if not IsAlive(NPC) then
		return
	end
	if not MinionsAlive(NPC) and not IsInCombat(NPC) then
		Shout(NPC, "Curse you! Our paths will cross again!")
		Despawn(NPC, 2000)
		return
	end

	local idle = tonumber((GetTempVariable(NPC, "idle_checks"))) or 0
	if IsInCombat(NPC) then
		idle = 0
	else
		idle = idle + 1
	end
	if idle >= IDLE_LIMIT then
		Despawn(NPC)
		return
	end
	SetTempVariable(NPC, "idle_checks", tostring(idle))
	AddTimer(NPC, CHECK_MS, "Check")
end

function MinionsAlive(NPC)
	local spawns = GetSpawnListBySpawnID(NPC, MINION)
	if spawns == nil then
		return false
	end
	for _, spawn in pairs(spawns) do
		if IsAlive(spawn) then
			return true
		end
	end
	return false
end
