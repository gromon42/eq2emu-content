--[[
	Script Name		: SpawnScripts/Rivervale/AsajjAnduuth.lua
	Script Purpose	: Asajj An'duuth (99004000) and her assassins (99004001, 99004002), quest mobs of the Heritage
					: Quest "By Hook or by..." (9013). Spawned by Rukir Pineleaf's script at 0% placements;
					: despawn when left alone for five minutes.
	Script Author	: Eternal Pigs
	Script Date		: 2026.12.12
--]]

local ASAJJ = 99004000
local IDLE_DESPAWN_MS = 300000

function spawn(NPC)
	if GetSpawnID(NPC) == ASAJJ then
		Shout(NPC, "Rukir! You thought the little ones could keep our secret? You and your hired blade will die here!")
	end
	AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
end

function respawn(NPC)
	spawn(NPC)
end

function IdleCheck(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
		return
	end
	Despawn(NPC)
end

function death(NPC, Spawn)
	if GetSpawnID(NPC) == ASAJJ then
		Say(NPC, "Rukir... you fool... he will betray you too...")
	end
end
