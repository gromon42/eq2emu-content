--[[
    Script Name    : SpawnScripts/DeathfistCitadel/ShelmayWavecrest.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Shelmay Wavecrest (99006002), Green Hood locked in a jail cell of Deathfist Citadel.
                   : Step 13 of "The Rescue of the Green Hoods" (9010); needs the key step (12, Chief Torturer
                   : Goortz) done first.
--]]
require "SpawnScripts/Generic/DialogModule"

local RescueOfTheGreenHoods = 9010
local KEY_STEP = 12
local RESCUE_STEP = 13

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	local onRescue = HasQuest(Spawn, RescueOfTheGreenHoods) and QuestStepIsComplete(Spawn, RescueOfTheGreenHoods, 9) and not QuestStepIsComplete(Spawn, RescueOfTheGreenHoods, RESCUE_STEP)
	if not onRescue then
		PlayFlavor(NPC, "", "Unless you have the key to this cell, there's nothing you can do for me.", "", 0, 0, Spawn)
		return
	end

	if not QuestStepIsComplete(Spawn, RescueOfTheGreenHoods, KEY_STEP) then
		PlayFlavor(NPC, "", "Stryjin sent you? The cell is locked, and Chief Torturer Goortz carries the only key. Get it from him!", "", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("That's Goortz's key! Hurry, open the lock... There. I owe you my life. Tell Stryjin I'll meet her outside the walls.")
	Dialog.AddOption("Go, while the way is clear.", "Rescued")
	Dialog.Start()
end

function Rescued(NPC, Spawn)
	SetStepComplete(Spawn, RescueOfTheGreenHoods, RESCUE_STEP)
end
