--[[
	Script Name		: SpawnScripts/TombofValor/ghoulbane_object.lua
	Script Purpose	: ghoulbane_object (160005) in the Tomb of Valor: the "Take Ghoulbane" update of the
					: Heritage Quest Restoring Ghoulbane (9007).
	Script Author	: Eternal Pigs
	Script Date		: 2026.12.12
--]]

local RestoringGhoulbane = 9007

function spawn(NPC)
	-- objects only run their entity command when the command icon is shown
	SpawnSet(NPC, "show_command_icon", "1")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "Take Ghoulbane" then
		return
	end

	if HasQuest(Spawn, RestoringGhoulbane) and GetQuestStep(Spawn, RestoringGhoulbane) == 1 then
		SendMessage(Spawn, "You lift Ghoulbane from its resting place. The blade is cold and dull, but the empty setting in its hilt matches the blue stone exactly.", "yellow")
		SetStepComplete(Spawn, RestoringGhoulbane, 1)
	else
		SendMessage(Spawn, "The sword rests among the honored dead of the Stormlords. You have no reason to disturb it.", "white")
	end
end
