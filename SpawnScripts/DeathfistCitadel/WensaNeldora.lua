--[[
    Script Name    : SpawnScripts/DeathfistCitadel/WensaNeldora.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Wensa Neldora (99006001), Green Hood prisoner near the torture chamber of Deathfist Citadel.
                   : Step 11 of "The Rescue of the Green Hoods" (9010).
--]]
require "SpawnScripts/Generic/DialogModule"

local RescueOfTheGreenHoods = 9010
local RESCUE_STEP = 11

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, RescueOfTheGreenHoods) and QuestStepIsComplete(Spawn, RescueOfTheGreenHoods, 9) and not QuestStepIsComplete(Spawn, RescueOfTheGreenHoods, RESCUE_STEP) then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("You're not an orc... A Green Hood sent you? I thought no one would come. My legs still work, and I've had a long time to learn the guard rotations. I can find my own way out now.")
		Dialog.AddOption("Then go. Sashra is waiting for you.", "Rescued")
		Dialog.Start()
		return
	end

	PlayFlavor(NPC, "", "Shh! Goortz will hear you.", "", 0, 0, Spawn)
end

function Rescued(NPC, Spawn)
	SetStepComplete(Spawn, RescueOfTheGreenHoods, RESCUE_STEP)
end
