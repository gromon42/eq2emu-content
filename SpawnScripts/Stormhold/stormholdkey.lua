--[[
    Script Name    : SpawnScripts/Stormhold/stormholdkey.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : stormhold key (150201), at the foot of the statue next to Sir Valinayle, Stormhold:
                   : "get" completes the key step (9) of "A Key to the Past" (9321).
--]]

local KeyToThePast = 9321
local KEY_STEP = 9

function spawn(NPC)
	SpawnSet(NPC, "show_command_icon", "1")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "get" then
		return
	end

	if HasQuest(Spawn, KeyToThePast) and GetQuestStep(Spawn, KeyToThePast) == KEY_STEP then
		SendMessage(Spawn, "Half buried in the dust at the statue's foot lies an old iron key, just where Lady Chesgard wrote it would be.", "yellow")
		SetStepComplete(Spawn, KeyToThePast, KEY_STEP)
		return
	end

	SendMessage(Spawn, "An old iron key lies in the dust. It is fixed fast to the stone.", "white")
end
