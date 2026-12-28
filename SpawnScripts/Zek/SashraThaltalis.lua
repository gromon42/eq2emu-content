--[[
    Script Name    : SpawnScripts/Zek/SashraThaltalis.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Sashra Thaltalis (1900161), Green Hood camp in Zek. Gives the heritage quest
                   : "The Rescue of the Green Hoods" (9010).
--]]
require "SpawnScripts/Generic/DialogModule"

local RescueOfTheGreenHoods = 9010

function spawn(NPC)
	ProvidesQuest(NPC, RescueOfTheGreenHoods)
	SetPlayerProximityFunction(NPC, 12, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if CanReceiveQuest(Spawn, RescueOfTheGreenHoods) and math.random(1, 100) <= 30 then
		PlayFlavor(NPC, "", "Psst. You look like you can handle yourself against an orc or two.", "beckon", 0, 0, Spawn)
	end
end

function LeaveRange(NPC, Spawn)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, RescueOfTheGreenHoods) then
		PlayFlavor(NPC, "", "The Green Hoods will not forget what you did in the citadel. May the Ykesha blade serve you well.", "bow", 0, 0, Spawn)
		return
	end

	if not HasQuest(Spawn, RescueOfTheGreenHoods) then
		Intro(NPC, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, RescueOfTheGreenHoods)
	if step == 1 then
		PlayFlavor(NPC, "", "The mine lift is across from the Deathfist mine, northeast of here. Go and see if it still works.", "nod", 0, 0, Spawn)
	elseif step == 2 then
		LiftReport(NPC, Spawn)
	elseif step >= 3 and step <= 5 then
		PlayFlavor(NPC, "", "Five scalps from each brigade: Sullon centurions on the road to the citadel, Tallon raiders east of the docks and Vallon grunts at the lumber mill. Hurry!", "", 0, 0, Spawn)
	elseif step == 6 then
		ScalpReport(NPC, Spawn)
	elseif step == 7 then
		PlayFlavor(NPC, "", "Sentry Goorlux still breathes. He watches the Sullon lumberjacks west of here.", "", 0, 0, Spawn)
	elseif step == 8 then
		GoorluxReport(NPC, Spawn)
	else
		PlayFlavor(NPC, "", "Infiltrator Stryjin is waiting for you in Deathfist Citadel. Our sisters are counting on you.", "", 0, 0, Spawn)
	end
end

function Intro(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Keep your voice down. The Deathfist have eyes everywhere in these wastes. I am Sashra Thaltalis, and I fight with the Green Hoods.")
	if CanReceiveQuest(Spawn, RescueOfTheGreenHoods) then
		Dialog.AddOption("The Green Hoods? What are you doing out here?", "Intro2")
	end
	Dialog.AddOption("Then I'll keep moving.")
	Dialog.Start()
end

function Intro2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The orcs took some of our sisters into Deathfist Citadel. We mean to get them back, but I won't send anyone in there blind. First tell me if the mine lift near the Deathfist mine still works. If it does, it may be our way in.")
	Dialog.AddOption("I'll go and look at the lift.", "OfferQuest1")
	Dialog.AddOption("Not my fight.")
	Dialog.Start()
end

function OfferQuest1(NPC, Spawn)
	OfferQuest(NPC, Spawn, RescueOfTheGreenHoods)
end

function LiftReport(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The lift still works? Good. But the orcs guard it, and I need to know you can deal with them. Bring me five scalps each from Sullon centurions, Tallon raiders and Vallon grunts, and be quick about it: you have one hour.")
	Dialog.AddOption("Fifteen scalps within the hour. Consider it done.", "LiftReportDone")
	Dialog.Start()
end

function LiftReportDone(NPC, Spawn)
	SetStepComplete(Spawn, RescueOfTheGreenHoods, 2)
end

function ScalpReport(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("All of them, and in time. You fight like one of us. One more thing before I trust you with our sisters: Sentry Goorlux. He watches the Sullon lumberjacks and has spotted too many of our scouts. Kill him.")
	Dialog.AddOption("Goorlux won't see another dawn.", "ScalpReportDone")
	Dialog.Start()
end

function ScalpReportDone(NPC, Spawn)
	SetStepComplete(Spawn, RescueOfTheGreenHoods, 6)
end

function GoorluxReport(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Goorlux is dead? Then listen well. One of ours, Infiltrator Stryjin, is hiding in a tower of the citadel's courtyard. There is no ladder up to her; you will have to come in from the ramparts. Find her. She knows where our sisters are held.")
	Dialog.AddOption("I'll find Stryjin.", "GoorluxReportDone")
	Dialog.Start()
end

function GoorluxReportDone(NPC, Spawn)
	SetStepComplete(Spawn, RescueOfTheGreenHoods, 8)
end
