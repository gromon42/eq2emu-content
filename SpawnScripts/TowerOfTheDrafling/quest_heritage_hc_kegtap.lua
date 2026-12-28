--[[
	Script Name		: SpawnScripts/TowerOfTheDrafling/quest_heritage_hc_kegtap.lua
	Script Purpose	: quest_heritage_hc_kegtap (380039), "use the tap": step 3 of the Heritage Quest
					: "By Hook or by..." (9013), filling a flask with Jum Jum Juice.
	Script Author	: Eternal Pigs
	Script Date		: 2026.12.12
--]]

local ByHookOrBy = 9013

function spawn(NPC)
	-- widgets only run their entity command when the command icon is shown
	SpawnSet(NPC, "show_command_icon", "1")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "use the tap" then
		return
	end

	if HasQuest(Spawn, ByHookOrBy) and GetQuestStep(Spawn, ByHookOrBy) == 3 then
		SendMessage(Spawn, "You open the tap and fill a flask with sweet-smelling Jum Jum Juice.", "yellow")
		SetStepComplete(Spawn, ByHookOrBy, 3)
		return
	end

	SendMessage(Spawn, "A sticky, sweet smell drifts from the keg's tap.", "white")
end
