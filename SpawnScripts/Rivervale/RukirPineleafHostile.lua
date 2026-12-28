--[[
	Script Name		: SpawnScripts/Rivervale/RukirPineleafHostile.lua
	Script Purpose	: Rukir Pineleaf, hostile (99004003), last step of the Heritage Quest "By Hook or by..." (9013).
					: Spawned by SpawnScripts/Rivervale/RukirPineleaf.lua at a 0% placement on the friendly
					: Rukir's spot; despawns when left alone for five minutes.
	Script Author	: Eternal Pigs
	Script Date		: 2026.12.12
--]]

local IDLE_DESPAWN_MS = 300000

function spawn(NPC)
	Shout(NPC, "Nobody leaves this house knowing what you know!")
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
	Say(NPC, "My crook... take it, then... much good may it do you...")
end
