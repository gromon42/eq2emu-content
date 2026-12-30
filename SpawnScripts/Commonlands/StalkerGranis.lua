--[[
    Script Name    : SpawnScripts/Commonlands/StalkerGranis.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Stalker Granis near the village south of the Ruins of Val'Marr. Qeynos to Freeport - Exile step 15
                   : (his lucky shard). Three answers from 2006; a wrong one ends the talk, hail again to retry.
--]]
require "SpawnScripts/Generic/DialogModule"

local EXILE = 5896

local QUESTIONS = {
	{ ask = "Stop right there.  I don't know what you want, but you'll get nothing from me unless you tell me who sent you.",
	  right = "I think you're in no position to make demands, Granis.  Give me your lucky shard.",
	  wrong = "Nobody sent me.  I'll be on my way." },
	{ ask = "My shard?  Please... I've carried it since I was a boy.  I'll give you anything you say, just not that.",
	  right = "Anything you say?  How about your life?  Shall I take that?",
	  wrong = "Then give me ten gold and keep it." },
	{ ask = "No!  No... here.  Take it.  Just go.",
	  right = "Thanks, Granis.  I think I could get a whole copper for something like this.  Bye!",
	  wrong = "On second thought, keep it." }
}

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, EXILE) and GetQuestStep(Spawn, EXILE) == 15 then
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

	SetStepComplete(Spawn, EXILE, 15)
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
	PlayFlavor(NPC, "", "Quiet.  You will scare off the game.", "", 0, 0, Spawn)
end
