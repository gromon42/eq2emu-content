--[[
    Script Name    : SpawnScripts/Feerrott/rock01cythan.lua
    Script Purpose : rock01 (1210238), the rock behind Cythan: last step (18) of "The Teachings of Yoru" (9016)
--]]

local QUEST_ID = 9016
local STEP = 18
local COMMAND = "search the rock"

function spawn(NPC)
	AddPrimaryEntityCommand(nil, NPC, COMMAND, 10, COMMAND, "", 20, 0)
	SpawnSet(NPC, "show_command_icon", 1)
	SpawnSet(NPC, "display_hand_icon", 1)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
	if SpellName ~= COMMAND then
		return
	end
	if HasQuest(Spawn, QUEST_ID) and GetQuestStep(Spawn, QUEST_ID) == STEP then
		SendMessage(Spawn, "Beneath the rock you find a sash of flowing black silk.", "yellow")
		SetStepComplete(Spawn, QUEST_ID, STEP)
	else
		SendMessage(Spawn, "You find nothing but dirt and beetles under the rock.", "white")
	end
end
