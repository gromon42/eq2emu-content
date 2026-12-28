--[[
    Script Name    : SpawnScripts/ThunderingSteppes/eggice01powersource.lua
    Script Purpose : egg_ice_01 (2490594) in the shipwreck west of the Shrine of the Sirens: the underwater power source of
                   : "A Strange Black Rock" (9001), step 2
--]]

local QUEST_ID = 9001
local STEP = 2
local COMMAND = "harvest the power source"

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
	if HasQuest(Spawn, QUEST_ID) and not QuestStepIsComplete(Spawn, QUEST_ID, STEP) then
		SendMessage(Spawn, "You carefully pry the glowing power source loose.", "yellow")
		SetStepComplete(Spawn, QUEST_ID, STEP)
	else
		SendMessage(Spawn, "The strange stone hums faintly. You have no use for it.", "white")
	end
end
