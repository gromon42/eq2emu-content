--[[
    Script Name    : SpawnScripts/Nektulos/eggice01powersource.lua
    Script Purpose : egg_ice_01 (1790423) in the pool beneath Soul Eater Falls: the underwater power source of
                   : "A Strange Black Rock" (9001), step 1
--]]

local QUEST_ID = 9001
local STEP = 1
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
