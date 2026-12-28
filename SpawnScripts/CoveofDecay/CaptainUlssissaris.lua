--[[
    Script Name    : SpawnScripts/CoveofDecay/CaptainUlssissaris.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Captain Ulssissaris (99002002), undead captain of the Kedge's Lament (level 32 ^^^ heroic).
                   : Raised from the fire pit (captains_bones) during "Stiletto's Orders Intercepted" (9006).
                   : Not placed; despawns after 15 minutes out of combat.
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
	Named(NPC, Spawn)
	Say(NPC, "Who disturbs the captain of the Kedge's Lament? The cargo is mine! MINE!")
	AddTimer(NPC, 900000, "Leave")
end

function respawn(NPC)
	spawn(NPC)
end

function Leave(NPC)
	if IsAlive(NPC) and not IsInCombat(NPC) then
		Despawn(NPC)
	else
		AddTimer(NPC, 60000, "Leave")
	end
end

function death(NPC, Spawn)
	Say(NPC, "The bag... was empty... when they... took it...")
end
