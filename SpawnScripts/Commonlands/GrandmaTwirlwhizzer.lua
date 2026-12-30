--[[
    Script Name    : SpawnScripts/Commonlands/GrandmaTwirlwhizzer.lua
    Script Author  : Premierio015, betrayal added for Eternal Pigs (feedback #85)
    Script Date    : 2021.05.24 09:05:58
    Script Purpose : Grandma Twirlwhizzer at the Crossroads. Qeynos to Freeport - Exile step 14 (her husband's medal).
                   : Three answers from 2006; a wrong one ends the talk, hail again to retry.
--]]
require "SpawnScripts/Generic/DialogModule"

local EXILE = 5896

local QUESTIONS = {
	{ ask = "A medal?  Oh dear me, I have nothing of value.  The tax collectors took it all.  Surely you don't mean my Pazzik's old Militia medal?",
	  right = "Exactly.  Now fork it over or I'm going to have to get more persuasive with you.",
	  wrong = "Never mind, grandma.  Keep your memories." },
	{ ask = "You can't be serious!  That medal was the only thing my husband gave me during his time in the Militia.  I've sold everything I own to pay my taxes, and this is all I have left.  I won't give up the only memory I have of my dear, sweet Pazzik.  I still remember his face every time I look at this medal...",
	  right = "Save the drama, lady.  Either hand it over or I'll pry it from your cold fingers.",
	  wrong = "I'm sorry.  I'll leave you in peace." },
	{ ask = "You heartless brute!  Here... take it.  May it bring you the misery you've brought me.",
	  right = "Thanks, grandma.  I'll be sure to give this to some deserving orc.",
	  wrong = "Keep it.  I've changed my mind." }
}

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, EXILE) and GetQuestStep(Spawn, EXILE) == 14 then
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

	SetStepComplete(Spawn, EXILE, 14)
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
	PlayFlavor(NPC, "voiceover/english/grandma_twirlwhizzer/commonlands/quest/qst_grandma_twirlwhizzer_callout1_80772375.mp3", "Oh dear me, who are you?", "", 3303419274, 103282159, Spawn)
end
