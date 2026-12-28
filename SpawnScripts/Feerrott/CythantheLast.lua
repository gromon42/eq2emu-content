--[[
    Script Name    : SpawnScripts/Feerrott/CythantheLast.lua
    Script Purpose : Cythan the Last (99003123), level 45 ^^^ heroic: "The Teachings of Yoru" (9016), step 16.
                   : Spawned by Cythan when he turns on the player; temporary.
    Script Notes   : When he dies, Cythan (99003124) comes back where he stood for the last two steps.
--]]

local CYTHAN_RETURNED = 99003124
local CYTHAN_X = 1.35334
local CYTHAN_Y = 26.7003
local CYTHAN_Z = 961.565
local CYTHAN_HEADING = 10.0156
local IDLE_DESPAWN_MS = 600000

function spawn(NPC)
	AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	PlayFlavor(NPC, "", "Show me everything Yoru taught you!", "", 0, 0, Spawn)
end

function IdleCheck(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
	else
		Despawn(NPC)
	end
end

function death(NPC, Spawn)
	SpawnMob(GetZone(NPC), CYTHAN_RETURNED, false, CYTHAN_X, CYTHAN_Y, CYTHAN_Z, CYTHAN_HEADING)
end
