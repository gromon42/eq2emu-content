--[[
    Script Name    : SpawnScripts/Stormhold/UnearthedScionsBrazier.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a brazier (150179), at the Ruined Altar of Karana on the balcony of Stormhold's main hall:
                   : "Examine" offers "The Unearthed Scions" (9323) and completes its step 5.
--]]

local UnearthedScions = 9323
local RETURN_STEP = 5

function spawn(NPC)
	SpawnSet(NPC, "show_command_icon", "1")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "Examine" then
		return
	end

	if HasQuest(Spawn, UnearthedScions) then
		if GetQuestStep(Spawn, UnearthedScions) == RETURN_STEP then
			SendMessage(Spawn, "The flames of the brazier flare white. The four Scions are destroyed.", "yellow")
			SetStepComplete(Spawn, UnearthedScions, RETURN_STEP)
		else
			SendMessage(Spawn, "The flames gutter. The Scions still walk Stormhold.", "white")
		end
		return
	end

	if CanReceiveQuest(Spawn, UnearthedScions) then
		SendMessage(Spawn, "In the flames you see four shapes rising from the depths of Stormhold: the Scions of Darkness, Destruction, Pain and Suffering. They have been unearthed, and they must be destroyed.", "yellow")
		OfferQuest(NPC, Spawn, UnearthedScions)
		return
	end

	SendMessage(Spawn, "An old brazier before the ruined altar of Karana.", "white")
end
