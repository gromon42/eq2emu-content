--[[
    Script Name    : SpawnScripts/RuinsVarsoon/researchtomebinding.lua
    Script Purpose : "gather research" widget (2560135) in the Tome of Life room: the Brown Research Tome on
                   : Binding of "A Strange Black Rock" (9001), step 4
--]]

local QUEST_ID = 9001
local STEP = 4
local TOME = "Brown Research Tome on Binding"

function spawn(NPC)
	-- the widget has show_command_icon 0 in the database, and Widget::HandleUse ignores every verb on a
	-- widget whose command icon is off
	SpawnSet(NPC, "show_command_icon", 1)
	SpawnSet(NPC, "display_hand_icon", 1)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
	if SpellName ~= "gather research" then
		return
	end
	if HasQuest(Spawn, QUEST_ID) and GetQuestStep(Spawn, QUEST_ID) >= 4 and not QuestStepIsComplete(Spawn, QUEST_ID, STEP) then
		SendMessage(Spawn, "You find the " .. TOME .. " among Varsoon's notes.", "yellow")
		SetStepComplete(Spawn, QUEST_ID, STEP)
	else
		SendMessage(Spawn, "You leaf through the dusty notes but find nothing of use.", "white")
	end
end
