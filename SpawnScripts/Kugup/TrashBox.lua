--[[
    Script Name    : SpawnScripts/Kugup/TrashBox.lua
    Script Author  : neatz09, Eternal Pigs
    Script Date    : 2023.05.05 11:05:05
    Script Purpose : Trash Box (1230037) for "Taking Out the Trash" (5810): "Collect Trash" gives a sack of
                   : froglok trash (2558), one at a time. The trash platform behind Pohpiks takes the sack and
                   : counts it (SpawnScripts/Kugup/trashplatform.lua).
--]]

local TakingOuttheTrash = 5810
local TrashSack = 2558

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "Collect Trash" then
		return
	end

	if GetQuestStep(Spawn, TakingOuttheTrash) ~= 1 then
		return
	end

	if HasItem(Spawn, TrashSack, 1) then
		SendMessage(Spawn, "You can only carry one trash bag at a time. You must place the current trash bag on the platform before picking up another.", "white")
		return
	end

	SummonItem(Spawn, TrashSack, 1)
end
