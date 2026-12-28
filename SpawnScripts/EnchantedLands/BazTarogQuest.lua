--[[
	Script Name	: SpawnScripts/EnchantedLands/BazTarogQuest.lua
	Script Purpose	: Baz'Tarog the Corruptor summoned by "Foomby's Stolen Goods" (9008), spawn 99005000.
	Script Notes	: Placed at 0%, so it never spawns on its own; the quest spawns it after fifteen lamias.
			  As in 2005 he leaves after five minutes unless someone is fighting him.
--]]

local STAY_MS = 300000
local RECHECK_MS = 30000

function spawn(NPC)
	AddTimer(NPC, STAY_MS, "Leave")
end

function respawn(NPC)
	spawn(NPC)
end

function Leave(NPC)
	if not IsAlive(NPC) then
		return
	end
	if IsInCombat(NPC) then
		AddTimer(NPC, RECHECK_MS, "Leave")
		return
	end
	Say(NPC, "Your time is up, mortal.  The corruption will find you another day.")
	Despawn(NPC)
end
