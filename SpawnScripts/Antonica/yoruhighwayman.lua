--[[
    Script Name    : SpawnScripts/Antonica/yoruhighwayman.lua
    Script Purpose : a highwayman (99003101), the four level 41 heroic highwaymen who interrupt the meditation
                   : of "The Teachings of Yoru" (9016), step 7. Spawned by Yoru the Old; temporary.
--]]

local IDLE_DESPAWN_MS = 600000

function spawn(NPC)
	AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	if MakeRandomInt(1, 2) == 1 then
		PlayFlavor(NPC, "", "Your purse or your life, old man!", "", 0, 0, Spawn)
	end
end

function IdleCheck(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
	else
		Despawn(NPC)
	end
end
