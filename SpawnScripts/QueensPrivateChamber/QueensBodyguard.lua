--[[
    Script Name    : SpawnScripts/QueensPrivateChamber/QueensBodyguard.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : The Queen's bodyguard on the stairs. Her death completes Qeynos to Freeport - Part 2.
                   : A player killed here wakes up back in the Vermin's Snye next to Remy, as in FreeportBetrayal.
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
end

function respawn(NPC)
	spawn(NPC)
end

function victory(NPC, Spawn)
	if IsPlayer(Spawn) == true then
		AddTimer(NPC, 1500, "FailureExit", 1, Spawn)
	end
end

function FailureExit(NPC, Spawn)
	local snye = GetZone("VerminsSnye_Classic")
	Zone(snye, Spawn, 131.21, -6.92, -105.21, 0)
end
