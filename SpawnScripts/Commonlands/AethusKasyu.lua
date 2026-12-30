--[[
    Script Name    : SpawnScripts/Commonlands/AethusKasyu.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Aethus Kasyu near the fallen orcs east of the docks. Qeynos to Freeport - Exile step 13 (his ring).
                   : Three answers from 2006; a wrong one ends the talk, hail again to retry.
--]]
require "SpawnScripts/Generic/DialogModule"

local EXILE = 5896

local QUESTIONS = {
	{ ask = "A ring?  What ring?  I don't have a ring.  I haven't bought one yet.  Not yet.",
	  right = "You're lying - you've already bought the ring.  Now hand it over and I'll be nice.",
	  wrong = "Sorry, I must have the wrong man." },
	{ ask = "It's for my sweetheart!  I saved for a whole year.  I'm going to ask her tonight.  Please, you can't.",
	  right = "Give me the ring or she'll find your corpse waiting to propose to her.",
	  wrong = "Fine, keep it.  Good luck tonight." },
	{ ask = "Take it, take it!  ...She would probably have said no anyway.",
	  right = "Cheer up, friend.  I'm certain there's some goblin out there that will marry you.  Thanks!",
	  wrong = "Don't worry, I'll give it back someday." }
}

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, EXILE) and GetQuestStep(Spawn, EXILE) == 13 then
		Ask(NPC, Spawn, 1)
		return
	end

	Greeting(NPC, Spawn)
end

function Ask(NPC, Spawn, index)
	local question = QUESTIONS[index]

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog(question.ask)

	if MakeRandomInt(1, 2) == 1 then
		Dialog.AddOption(question.right, "Right" .. index)
		Dialog.AddOption(question.wrong, "Wrong" .. index)
	else
		Dialog.AddOption(question.wrong, "Wrong" .. index)
		Dialog.AddOption(question.right, "Right" .. index)
	end

	Dialog.Start()
end

function Next(NPC, Spawn, index)
	if index < #QUESTIONS then
		Ask(NPC, Spawn, index + 1)
		return
	end

	SetStepComplete(Spawn, EXILE, 13)
end

function Wrong(NPC, Spawn, index)
	PlayFlavor(NPC, "", "I don't have to listen to this.  Go away.", "", 0, 0, Spawn)
end

function Right1(NPC, Spawn)
	Next(NPC, Spawn, 1)
end

function Right2(NPC, Spawn)
	Next(NPC, Spawn, 2)
end

function Right3(NPC, Spawn)
	Next(NPC, Spawn, 3)
end

function Wrong1(NPC, Spawn)
	Wrong(NPC, Spawn, 1)
end

function Wrong2(NPC, Spawn)
	Wrong(NPC, Spawn, 2)
end

function Wrong3(NPC, Spawn)
	Wrong(NPC, Spawn, 3)
end

function Greeting(NPC, Spawn)
	PlayFlavor(NPC, "", "Not now.  I am waiting for someone.", "", 0, 0, Spawn)
end
