--[[
    Script Name    : SpawnScripts/DeathfistCitadel/InfiltratorStryjin.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Infiltrator Stryjin (350026 and 350129), SW courtyard tower of Deathfist Citadel.
                   : Steps 9 and 19 of "The Rescue of the Green Hoods" (9010). Also brings Emperor Fyst
                   : (99006003) down again for 9010 and "Training is a Shield" (9011) when he is not up.
--]]
require "SpawnScripts/Generic/DialogModule"

local RescueOfTheGreenHoods = 9010
local TrainingIsAShield = 9011
local TRAINING_FYST_STEP = 24

local DEATHFIST_ZONE = 35
local FYST = 99006003
local FYST_X, FYST_Y, FYST_Z, FYST_HEADING = 0.97, 16.26, 9.96, 0
-- Placement of the existing, non-attackable Fyst (350136) on the Emperor's Terrace.
local TERRACE_FYST_LOCATION = 618516

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

local function OnFystStep(Spawn)
	if HasQuest(Spawn, RescueOfTheGreenHoods) and GetQuestStep(Spawn, RescueOfTheGreenHoods) == 20 then
		return true
	end
	return HasQuest(Spawn, TrainingIsAShield) and GetQuestStep(Spawn, TrainingIsAShield) == TRAINING_FYST_STEP
end

local function FystIsUp(NPC)
	local fyst = GetSpawn(NPC, FYST)
	return fyst ~= nil and IsAlive(fyst)
end

local function SummonFyst(NPC, Spawn)
	local zone = GetZone(NPC)
	if zone == nil or GetZoneID(zone) ~= DEATHFIST_ZONE or FystIsUp(NPC) then
		return
	end

	local placeholder = GetSpawnByLocationID(zone, TERRACE_FYST_LOCATION)
	if placeholder ~= nil then
		Despawn(placeholder)
	end

	SpawnMob(zone, FYST, 0, FYST_X, FYST_Y, FYST_Z, FYST_HEADING)
	SendMessage(Spawn, "Emperor Fyst has come down to the Emperor's Terrace!", "yellow")
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, RescueOfTheGreenHoods) then
		local step = GetQuestStep(Spawn, RescueOfTheGreenHoods)
		if step == 9 then
			FirstMeeting(NPC, Spawn)
			return
		elseif step >= 10 and step <= 18 then
			PlayFlavor(NPC, "", "Rinis brews poisons for the alchemist upstairs, Wensa is below near the torture chamber, and Shelmay is locked in a cell by the jail. Goortz has the key. And Fyst will not show himself while his court still stands.", "", 0, 0, Spawn)
			return
		elseif step == 19 then
			RescueReport(NPC, Spawn)
			return
		end
	end

	if OnFystStep(Spawn) then
		if FystIsUp(NPC) then
			PlayFlavor(NPC, "", "Fyst is on the Emperor's Terrace. Go!", "point", 0, 0, Spawn)
		else
			PlayFlavor(NPC, "", "Fyst hid from you? I'll make enough noise to bring him back out. Watch the Emperor's Terrace.", "", 0, 0, Spawn)
			SummonFyst(NPC, Spawn)
		end
		return
	end

	PlayFlavor(NPC, "", "Quiet! If the orcs find me up here, we are both dead.", "", 0, 0, Spawn)
end

function FirstMeeting(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Sashra sent you? Thank the gods. I have been watching from this tower for days. Three of our sisters are held in this citadel: Rinis Nightsong, Wensa Neldora and Shelmay Wavecrest. Find them and get them out.")
	Dialog.AddOption("Where are they?", "FirstMeeting2")
	Dialog.Start()
end

function FirstMeeting2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Rinis is forced to brew poisons for the alchemist. Wensa is below, near the torture chamber. Shelmay is locked in a cell; Chief Torturer Goortz keeps the key on him. And the emperor's court must fall: Fyst will not come out while his lieutenants live.")
	Dialog.AddOption("I'll free them.", "FirstMeetingDone")
	Dialog.Start()
end

function FirstMeetingDone(NPC, Spawn)
	SetStepComplete(Spawn, RescueOfTheGreenHoods, 9)
end

function RescueReport(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("All three are free? You have done more for the Green Hoods than I can repay. But one wrong remains. Emperor Fyst carries the Short Sword of the Ykesha, a blade stolen from us. With his court dead he has come down to his terrace, furious.")
	Dialog.AddOption("Then he dies, and the blade comes back.", "RescueReportDone")
	Dialog.Start()
end

function RescueReportDone(NPC, Spawn)
	SetStepComplete(Spawn, RescueOfTheGreenHoods, 19)
	SummonFyst(NPC, Spawn)
end
