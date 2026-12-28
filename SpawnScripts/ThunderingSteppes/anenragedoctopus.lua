--[[
    Script Name    : SpawnScripts/ThunderingSteppes/anenragedoctopus.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : An enraged octopus (level 30 ^^^ heroic), spawned by "Hadden's Earring" (9004) when a
                   : player searches the sunken ship near the Shrine of the Sirens. Not needed for the quest.
                   : Despawns after 10 minutes if left alone.
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
	AddTimer(NPC, 600000, "Leave")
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
