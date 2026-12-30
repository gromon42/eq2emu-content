--[[
    Script Name    : SpawnScripts/Stormhold/widgetlayspear.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : widget_layspear (150178), the statue with three fish above the library entrance, Stormhold:
                   : "examine statue" completes "Rumble" (9316).
--]]

local Rumble = 9316

function spawn(NPC)
	SpawnSet(NPC, "show_command_icon", "1")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "examine statue" then
		return
	end

	if HasQuest(Spawn, Rumble) and GetQuestStep(Spawn, Rumble) == 1 then
		SendMessage(Spawn, "The statue holds a spear whose tip matches the broken javelin. As you touch it, thunder rumbles through the stone and the javelin's tip is whole again.", "yellow")
		SetStepComplete(Spawn, Rumble, 1)
		return
	end

	SendMessage(Spawn, "A statue of a Knight of Thunder, three fish carved at its feet.", "white")
end
