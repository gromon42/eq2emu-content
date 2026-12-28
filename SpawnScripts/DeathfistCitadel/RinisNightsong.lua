--[[
    Script Name    : SpawnScripts/DeathfistCitadel/RinisNightsong.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Rinis Nightsong (350024 and 350127), Green Hood forced to brew poisons in Deathfist Citadel.
                   : Step 10 of "The Rescue of the Green Hoods" (9010).
--]]
require "SpawnScripts/Generic/DialogModule"

local RescueOfTheGreenHoods = 9010
local RESCUE_STEP = 10

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, RescueOfTheGreenHoods) and QuestStepIsComplete(Spawn, RescueOfTheGreenHoods, 9) and not QuestStepIsComplete(Spawn, RescueOfTheGreenHoods, RESCUE_STEP) then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("Who are you? Stryjin sent you? Oh, thank you! The alchemist makes me brew his poisons day and night. I know the way out through the sewers; I'll slip away while the guards are busy with you.")
		Dialog.AddOption("Go quickly, and stay out of sight.", "Rescued")
		Dialog.Start()
		return
	end

	PlayFlavor(NPC, "", "Please, leave me be. If the alchemist sees me talking, he'll make me taste my own brews.", "", 0, 0, Spawn)
end

function Rescued(NPC, Spawn)
	SetStepComplete(Spawn, RescueOfTheGreenHoods, RESCUE_STEP)
end
