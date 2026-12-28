--[[
    Script Name    : SpawnScripts/Feerrott/SartartheUnrivaled.lua
    Script Purpose : Sartar the Unrivaled (99003122), level 44 ^^^ heroic spirit near the Temple of Cazic-Thule:
                   : "The Teachings of Yoru" (9016), step 15. Called by Tarnis; temporary.
--]]

local IDLE_DESPAWN_MS = 900000

function spawn(NPC)
	AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	PlayFlavor(NPC, "", "None have ever bested me. None ever will!", "", 0, 0, Spawn)
end

function IdleCheck(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
	else
		Despawn(NPC)
	end
end
