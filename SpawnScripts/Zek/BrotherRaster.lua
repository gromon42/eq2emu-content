--[[
    Script Name    : SpawnScripts/Zek/BrotherRaster.lua
    Script Purpose : Brother Raster (99003121), level 44 ^^^ heroic spirit atop Deathfist Lookout:
                   : "The Teachings of Yoru" (9016), step 14. Called by Zan Filis; temporary.
--]]

local IDLE_DESPAWN_MS = 900000

function spawn(NPC)
	AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	PlayFlavor(NPC, "", "Who disturbs my vigil?", "", 0, 0, Spawn)
end

function IdleCheck(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
	else
		Despawn(NPC)
	end
end
