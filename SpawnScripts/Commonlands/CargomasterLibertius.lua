--[[
    Script Name    : SpawnScripts/Commonlands/CargomasterLibertius.lua
    Script Author  : dorbin, betrayal added for Eternal Pigs (feedback #85)
    Script Date    : 2024.01.13 04:01:25
    Script Purpose : Cargomaster Libertius at the mariner bell dock. Qeynos to Freeport - Exile step 11:
                   : the runner's codes, 1 gold fine for each wrong answer (2006), then he dies of poison.
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/PigsBetrayal"

local EXILE = 5896
local FINE_COPPER = 10000

local QUESTIONS = {
	{ ask = "A runner?  You?  You look like you just walked out of a bath in Qeynos.  The usual man looks like he sleeps in a ditch.",
	  right = "Hmmm... I'll have to rough up my appearance to blend in.  I didn't think about that.",
	  wrong = "The usual man is dead.  You'll deal with me now." },
	{ ask = "Fine, fine.  You have the codes, so you're one of us.  But the next shipment to Qeynos isn't due for a week.  Why is this so urgent?",
	  right = "It's not.  There has been an attempt on the life of the queen.",
	  wrong = "The Overlord found out about the shipments." },
	{ ask = "On the Queen?  By the gods... is she...?",
	  right = "Fear not... the murderer was unable to breach her defenses, thankfully.",
	  wrong = "Nobody knows yet." }
}

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, EXILE) and GetQuestStep(Spawn, EXILE) == 11 then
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

	PlayFlavor(NPC, "", "Thank the gods.  Let me drink to her health... ugh... this wine... what did you... put in...", "", 0, 0, Spawn)
	AddTimer(NPC, 4000, "Poisoned", 1, Spawn)
end

function Wrong(NPC, Spawn, index)
	if not PigsBetrayal.Fine(Spawn, FINE_COPPER) then
		PlayFlavor(NPC, "", "That's not what the runner would say, and you can't even pay my fee.  Come back when you know your business.", "", 0, 0, Spawn)
		return
	end

	PlayFlavor(NPC, "", "Hm.  That's not how the runner would put it.  The usual fee for my trouble, then.", "", 0, 0, Spawn)
	Next(NPC, Spawn, index)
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

function Poisoned(NPC, Spawn)
	if HasQuest(Spawn, EXILE) and GetQuestStep(Spawn, EXILE) == 11 then
		SetStepComplete(Spawn, EXILE, 11)
	end

	KillSpawn(NPC, nil, 1)
end

function Greeting(NPC, Spawn)
	local choice = MakeRandomInt(1,1)

	if choice == 1 then
		PlayFlavor(NPC, "voiceover/english/cargomaster_libertius/commonlands/quest/qst_cargomaster_libertius_callout1_d5d85945.mp3", "I've nothing to offer you, traveler.", "no", 100112139, 1434536394, Spawn, 0)
	end
end
