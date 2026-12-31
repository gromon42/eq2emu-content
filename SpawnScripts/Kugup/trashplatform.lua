--[[
    Script Name    : SpawnScripts/Kugup/trashplatform.lua
    Script Author  : neatz09, Eternal Pigs
    Script Date    : 2023.05.06 12:05:37
    Script Purpose : The trash platform behind Pohpiks ("ogre wall 1", 1230034) for "Taking Out the Trash"
                   : (5810): stepping on it with a sack of froglok trash (2558) places the sack and counts it
                   : (5 sacks).
--]]

local TakingOuttheTrash = 5810
local TrashSack = 2558

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 6, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if GetQuestStep(Spawn, TakingOuttheTrash) ~= 1 then
		return
	end

	if HasItem(Spawn, TrashSack, 1) then
		RemoveItem(Spawn, TrashSack, 1)
		SendMessage(Spawn, "You place the sack of froglok trash on the platform.", "white")
		AddStepProgress(Spawn, TakingOuttheTrash, 1, 1)
	else
		SendMessage(Spawn, "This is where I am supposed to place the trash...", "white")
	end
end

function LeaveRange(NPC, Spawn)
end
