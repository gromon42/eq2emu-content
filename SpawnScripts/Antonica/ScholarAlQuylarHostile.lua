--[[
    Script Name    : SpawnScripts/Antonica/ScholarAlQuylarHostile.lua
    Script Purpose : Scholar Al'Quylar (99003001), the possessed scholar of "A Strange Black Rock" (9001)
    Script Notes   : Spawned by SpawnScripts/Antonica/ScholarAlQuylar.lua when a player on the last step hails
                   : him. Temporary: no spawn location, so he never respawns. If nobody kills him he leaves
                   : after 10 minutes out of combat; the regular scholar is back by then.
--]]

local IDLE_DESPAWN_MS = 600000

function spawn(NPC)
	AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	PlayFlavor(NPC, "", "Your body will serve me well!", "", 0, 0, Spawn)
end

function IdleCheck(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
	else
		Despawn(NPC)
	end
end

function death(NPC, Spawn)
	PlayFlavor(NPC, "", "Trapped... again... so cold...", "", 0, 0)
end
