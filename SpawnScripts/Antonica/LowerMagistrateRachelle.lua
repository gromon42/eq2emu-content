--[[
    Script Name    : SpawnScripts/Antonica/LowerMagistrateRachelle.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Lower Magistrate Rachelle, in the guard tower west of the Qeynos gates.
                   : Freeport to Qeynos - Exile step 17: confess every crime. Each lie costs a 2 gold fine (2006).
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/PigsBetrayal"

local EXILE = 5891
local FINE_COPPER = 20000

local QUESTIONS = {
	{
		ask = "Vishra tells me you wish to live in Qeynos.  The law requires a confession first.  While you lived in Freeport, did you ever take what was not yours?",
		truth = "Yes.  I stole, and I took coin from people who could not afford to lose it.",
		lie = "Never.  I earned everything honestly.",
	},
	{
		ask = "Did you ever raise your hand against someone who could not defend themselves?",
		truth = "I did.  I hurt people because the Militia told me to, and sometimes because I wanted to.",
		lie = "Only against criminals, magistrate.",
	},
	{
		ask = "And did you ever betray someone who trusted you?",
		truth = "I did.  I sold out people who trusted me for the Overlord's favor.",
		lie = "No.  I have always kept my word.",
	},
}

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasQuest(Spawn, EXILE) or GetQuestStep(Spawn, EXILE) ~= 17 then
		PlayFlavor(NPC, "", "Citizen.  The court is in session.  Make it brief.", "", 0, 0, Spawn)
		return
	end

	Ask(NPC, Spawn, 1)
end

function Ask(NPC, Spawn, index)
	local question = QUESTIONS[index]

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog(question.ask)

	if MakeRandomInt(1, 2) == 1 then
		Dialog.AddOption(question.truth, "Truth" .. index)
		Dialog.AddOption(question.lie, "Lie" .. index)
	else
		Dialog.AddOption(question.lie, "Lie" .. index)
		Dialog.AddOption(question.truth, "Truth" .. index)
	end

	Dialog.Start()
end

function Next(NPC, Spawn, index)
	if index < #QUESTIONS then
		Ask(NPC, Spawn, index + 1)
		return
	end

	SetStepComplete(Spawn, EXILE, 17)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("An honest confession, however ugly.  The court accepts it.  I will send word to Vishra that you have my backing.")
	Dialog.AddOption("Thank you, magistrate.")
	Dialog.Start()
end

function Fined(NPC, Spawn, index)
	if not PigsBetrayal.Fine(Spawn, FINE_COPPER) then
		PlayFlavor(NPC, "", "A lie, and you cannot even pay the fine.  Come back with two gold pieces and the truth.", "no", 0, 0, Spawn)
		return
	end

	PlayFlavor(NPC, "", "A lie.  That will cost you two gold pieces.  Let us continue.", "frustrated", 0, 0, Spawn)
	Next(NPC, Spawn, index)
end

function Truth1(NPC, Spawn)
	Next(NPC, Spawn, 1)
end

function Truth2(NPC, Spawn)
	Next(NPC, Spawn, 2)
end

function Truth3(NPC, Spawn)
	Next(NPC, Spawn, 3)
end

function Lie1(NPC, Spawn)
	Fined(NPC, Spawn, 1)
end

function Lie2(NPC, Spawn)
	Fined(NPC, Spawn, 2)
end

function Lie3(NPC, Spawn)
	Fined(NPC, Spawn, 3)
end
