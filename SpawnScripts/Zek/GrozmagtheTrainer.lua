--[[
    Script Name    : SpawnScripts/Zek/GrozmagtheTrainer.lua
    Script Author  : LordPazuzu
    Script Date    : 2025.04.04 06:04:43
    Script Purpose : Grozmag the Trainer (1900171), across from the Deathfist mine in Zek.
                   : 2026.12.12 Eternal Pigs heritage quests: gives "Training is a Shield" (9011) and
                   : completes its return steps (2, 4, 7, 9, 13, 17, 25).
--]]
require "SpawnScripts/Generic/NPCModule"
require "SpawnScripts/Generic/DialogModule"

local TrainingIsAShield = 9011

function spawn(NPC, Spawn)
    NPCModule(NPC, Spawn)
    Deathfist(NPC)
    OrcArmorCommon(NPC)
    ProvidesQuest(NPC, TrainingIsAShield)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, TrainingIsAShield) then
		PlayFlavor(NPC, "", "Hah! The one who killed Fyst. Soon the Deathfist will have a ruler worth following.", "", 0, 0, Spawn)
		return
	end

	if not HasQuest(Spawn, TrainingIsAShield) then
		Intro(NPC, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, TrainingIsAShield)
	if step == 2 then
		Trial1Report(NPC, Spawn)
	elseif step == 4 then
		Trial2Report(NPC, Spawn)
	elseif step == 7 then
		TrialReport(NPC, Spawn, 7, "Two more of my whelps on the ground. Good. Next time it will be wolves, and my destroyers.")
	elseif step == 9 then
		TrialReport(NPC, Spawn, 9, "You came back again. My trainees never do. Down to the pit once more: a defiler, a berserker and a war wolf.")
	elseif step == 13 then
		TrialReport(NPC, Spawn, 13, "One trial left. My champion waits for you, with an inquisitor and two of my best wolves.")
	elseif step == 17 then
		Trial6Report(NPC, Spawn)
	elseif step >= 18 and step <= 24 then
		PlayFlavor(NPC, "", "Why are you still here? Fyst still breathes. Go to the citadel!", "", 0, 0, Spawn)
	elseif step == 25 then
		FystReport(NPC, Spawn)
	else
		PlayFlavor(NPC, "", "The trial pit is down the mine lift, behind the door at the bottom of the quarry. Go!", "point", 0, 0, Spawn)
	end
end

function Intro(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You! You look like you have held a weapon before. I train the warriors of the Deathfist, and they grow soft fighting each other. They need a real enemy.")
	if CanReceiveQuest(Spawn, TrainingIsAShield) then
		Dialog.AddOption("You want me to fight your warriors?", "Intro2")
	end
	Dialog.AddOption("I'll leave you to it.")
	Dialog.Start()
end

function Intro2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Six trials, in my pit at the bottom of the quarry. Take the mine lift down and go through the door. Beat my warriors, come back and tell me what you saw. Live through all six and I will make it worth your while.")
	Dialog.AddOption("I accept your trials.", "OfferTrials")
	Dialog.AddOption("I'd rather not.")
	Dialog.Start()
end

function OfferTrials(NPC, Spawn)
	OfferQuest(NPC, Spawn, TrainingIsAShield)
end

function Trial1Report(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You live! So tell me, how did it feel to spill orc blood in my pit?")
	Dialog.AddOption("It was a hard fight.", "Trial1Wrong")
	Dialog.AddOption("I am exhilarated!", "Trial1Right")
	Dialog.AddOption("I felt nothing.", "Trial1Wrong")
	Dialog.Start()
end

function Trial1Wrong(NPC, Spawn)
	PlayFlavor(NPC, "", "Bah! That is not the answer of a warrior. Think again, and speak to me when you know what you felt.", "", 0, 0, Spawn)
end

function Trial1Right(NPC, Spawn)
	SetStepComplete(Spawn, TrainingIsAShield, 2)
	PlayFlavor(NPC, "", "Hah! Spoken like a true warrior! Back to the pit. This time several of my trainees will face you.", "", 0, 0, Spawn)
end

function Trial2Report(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Back again. And my berserkers, dark knights and defilers? How did they perform?")
	Dialog.AddOption("They fought well.", "Trial2Wrong")
	Dialog.AddOption("They performed poorly.", "Trial2Right")
	Dialog.Start()
end

function Trial2Wrong(NPC, Spawn)
	PlayFlavor(NPC, "", "Well? They lost to you! Do not lie to me to spare their feelings. Tell me the truth.", "", 0, 0, Spawn)
end

function Trial2Right(NPC, Spawn)
	SetStepComplete(Spawn, TrainingIsAShield, 4)
	PlayFlavor(NPC, "", "Poorly! I knew it. They will pay for it in drills. Go back down: a pummeler and a warrior wait for you.", "", 0, 0, Spawn)
end

function TrialReport(NPC, Spawn, step, text)
	SetStepComplete(Spawn, TrainingIsAShield, step)
	PlayFlavor(NPC, "", text, "", 0, 0, Spawn)
end

function Trial6Report(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You beat my champion. No one beats my champion. You are stronger than any orc I have trained... strong enough for what I really need. Emperor Fyst is a fool who will lead the Deathfist to ruin. Kill his court, kill him, and the clan will need a new leader.")
	Dialog.AddOption("I will do your bidding.", "Trial6Right")
	Dialog.AddOption("I won't kill your emperor for you.", "Trial6Wrong")
	Dialog.Start()
end

function Trial6Wrong(NPC, Spawn)
	PlayFlavor(NPC, "", "Then you have wasted my time and yours. Come back when you have found your courage.", "", 0, 0, Spawn)
end

function Trial6Right(NPC, Spawn)
	SetStepComplete(Spawn, TrainingIsAShield, 17)
	PlayFlavor(NPC, "", "Good. His court first: Goortz, Kuzbak, Yallessul, Kraz'k and the two princes. When they are dead, Fyst will come down to his terrace.", "", 0, 0, Spawn)
end

function FystReport(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Fyst is dead? Hah! The Deathfist will look for a new leader, and I know just the orc. You have earned this. A good shield is the first thing I teach. Training is a shield; this one is real.")
	Dialog.AddOption("Thank you, Grozmag.", "FystReportDone")
	Dialog.Start()
end

function FystReportDone(NPC, Spawn)
	SetStepComplete(Spawn, TrainingIsAShield, 25)
end
