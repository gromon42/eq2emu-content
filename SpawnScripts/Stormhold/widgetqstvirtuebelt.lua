--[[
    Script Name    : SpawnScripts/Stormhold/widgetqstvirtuebelt.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : widget_qst_virtue_belt (150187), the chest next to Guard Captain Hess's barracks, Stormhold:
                   : "Search Chest" completes "Virtue Belt" (9312).
--]]

local VirtueBelt = 9312

function spawn(NPC)
	SpawnSet(NPC, "show_command_icon", "1")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "Search Chest" then
		return
	end

	if HasQuest(Spawn, VirtueBelt) and GetQuestStep(Spawn, VirtueBelt) == 1 then
		SendMessage(Spawn, "At the bottom of the chest you find a clean leather band. The rusted iron buckle fits it perfectly.", "yellow")
		SetStepComplete(Spawn, VirtueBelt, 1)
		return
	end

	SendMessage(Spawn, "The chest holds nothing but dust and rotted cloth.", "white")
end
