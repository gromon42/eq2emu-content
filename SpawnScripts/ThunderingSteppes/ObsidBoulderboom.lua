--[[
    Script Name    : SpawnScripts/ThunderingSteppes/ObsidBoulderboom.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.09.30 01:09:07
    Script Purpose : Obsid Boulderboom, firerock giant on the bluff southwest of Crater Mine.
                   : Eternal Pigs 2026.12.12: dialog for the Heritage Quest "An Axe from the Past" (9002),
                   : and the Cracked Stone Hand Axe (stand-in for "Little Tarby Lost", which the server lacks).
                   : Obsid only speaks Krombral (language 25, from "Words of a Giant").
--]]
require "SpawnScripts/Generic/NPCModule"
require "SpawnScripts/Generic/DialogModule"

local AnAxeFromThePast = 9002
local KROMBRAL = 25
local CRACKED_AXE = 5602
local DULL_TOMAHAWK = 75947
local SHARPENED_TOMAHAWK = 87629
local AXE_MIN_LEVEL = 25

function spawn(NPC, Spawn)
    NPCModule(NPC, Spawn)
    RandomMovement(NPC, Spawn, 20, -20, 2, 8, 15)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasLanguage(Spawn, KROMBRAL) then
		SendMessage(Spawn, "Obsid Boulderboom rumbles something in a deep, gravelly tongue. You cannot understand a word of it. Perhaps if you knew Krombral, the language of the giants...", "white")
		PlayFlavor(NPC, "", "", "shrug", 0, 0, Spawn)
		return
	end

	if HasCompletedQuest(Spawn, AnAxeFromThePast) then
		PlayFlavor(NPC, "", "Har! That tomahawk shines like it did when my grandfather's grandfather swung it. Use it well, little one.", "chuckle", 0, 0, Spawn)
		return
	end

	if HasQuest(Spawn, AnAxeFromThePast) then
		QuestDialog(NPC, Spawn, GetQuestStep(Spawn, AnAxeFromThePast))
		return
	end

	if HasItem(Spawn, CRACKED_AXE, 1) then
		PlayFlavor(NPC, "", "That old axe is yours now, little one. Look it over. Maybe you see more in it than I do.", "nod", 0, 0, Spawn)
		return
	end

	if GetLevel(Spawn) >= AXE_MIN_LEVEL then
		TarbyDialog1(NPC, Spawn)
	else
		PlayFlavor(NPC, "", "Hmph. Tiny one. Go and grow, then come back to talk to Obsid.", "", 0, 0, Spawn)
	end
end

-- Little Tarby Lost stand-in: Obsid hands out the Cracked Stone Hand Axe.

function TarbyDialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Little one! You speak the old tongue? Good, good. Obsid has a pet bear, Tarby. Little Tarby wanders off to the gully, and the hungry wolves come for him. He is back now, safe, and Obsid is grateful to the small folk who look after him.")
	Dialog.AddEmote("happy")
	Dialog.AddOption("I'm glad Tarby is safe.", "TarbyDialog2")
	Dialog.AddOption("Good for Tarby. Farewell.")
	Dialog.Start()
end

function TarbyDialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Take this. An old axe of my family, cracked long ago. It is too small for Obsid's hand, but maybe there is still some magic in the stone. Maybe you find a way to make it whole.")
	Dialog.AddOption("Thank you, Obsid.", "GiveAxe")
	Dialog.Start()
end

function GiveAxe(NPC, Spawn)
	if not HasItem(Spawn, CRACKED_AXE, 1) and not HasQuest(Spawn, AnAxeFromThePast) and not HasCompletedQuest(Spawn, AnAxeFromThePast) then
		SummonItem(Spawn, CRACKED_AXE, 1)
	end
end

-- "An Axe from the Past" dialog by quest step.

function QuestDialog(NPC, Spawn, step)
	if step == 1 then
		PlayFlavor(NPC, "", "Granite! The wind swept stones out here have good granite in them. Bring the old blade some new stone.", "point", 0, 0, Spawn)
	elseif step == 2 then
		PlayFlavor(NPC, "", "You have the granite? Then take it to a forge, little smith, and put a new edge on the old haft.", "nod", 0, 0, Spawn)
	elseif step == 3 then
		if HasItem(Spawn, DULL_TOMAHAWK, 1) then
			DullDialog1(NPC, Spawn)
		else
			PlayFlavor(NPC, "", "Where is the tomahawk you made? Bring it here so Obsid can see it.", "shrug", 0, 0, Spawn)
		end
	elseif step == 4 then
		PlayFlavor(NPC, "", "Still dull! The bones of the dead will sharpen it. Many bones. One hundred skeletons, little one.", "", 0, 0, Spawn)
	elseif step == 5 then
		if HasItem(Spawn, SHARPENED_TOMAHAWK, 1) then
			SharpDialog1(NPC, Spawn)
		else
			PlayFlavor(NPC, "", "Show Obsid the sharpened tomahawk. Did you lose it?", "shrug", 0, 0, Spawn)
		end
	elseif step == 6 then
		PlayFlavor(NPC, "", "Why are you standing here? Go! The Skindancers by the Shrine of Decay, before the edge goes cold!", "", 0, 0, Spawn)
	elseif step == 7 then
		TemperedDialog1(NPC, Spawn)
	elseif step == 8 then
		PlayFlavor(NPC, "", "The Octagorgon, in the Cove of Decay. Its ink will give the stone its old shine.", "", 0, 0, Spawn)
	end
end

function DullDialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You made the old axe whole again! Har! But look at this edge. Obsid could not cut butter with it. Dull, dull, dull.")
	Dialog.AddEmote("chuckle")
	Dialog.AddOption("How do I sharpen it?", "DullDialog2")
	Dialog.Start()
end

function DullDialog2(NPC, Spawn)
	SetStepComplete(Spawn, AnAxeFromThePast, 3)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Not on a whetstone, no. The old axes of my people were honed on the bones of the dead. Find the restless skeletons and break them with it. One hundred of them, and the edge will be keen again.")
	Dialog.AddOption("One hundred skeletons. Right.")
	Dialog.Start()
end

function SharpDialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Now that is an edge! But a sharp blade is a brittle blade. It must be tempered in blood, and quickly, while the stone still remembers the bones.")
	Dialog.AddOption("Whose blood?", "SharpDialog2")
	Dialog.Start()
end

function SharpDialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Skindancer gnolls by the Shrine of Decay. Twenty-five of them, and you must do it within the hour, or the temper will not take. Are you ready?")
	Dialog.AddOption("I'm ready. The hour starts now.", "SharpDialog3")
	Dialog.AddOption("Not yet. Let me prepare first.")
	Dialog.Start()
end

function SharpDialog3(NPC, Spawn)
	SetStepComplete(Spawn, AnAxeFromThePast, 5)
	PlayFlavor(NPC, "", "Go! Go now!", "point", 0, 0, Spawn)
end

function TemperedDialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You did it in time! Feel the weight of it now. One last thing: the stone has lost its shine. The ink of the great octopus, the Octagorgon of the Cove of Decay, will polish it like new.")
	Dialog.AddOption("Then I will hunt the Octagorgon.", "TemperedDialog2")
	Dialog.Start()
end

function TemperedDialog2(NPC, Spawn)
	SetStepComplete(Spawn, AnAxeFromThePast, 7)
	PlayFlavor(NPC, "", "Mind the water, little one. The Octagorgon does not leave it, and the drowned dead keep it company.", "", 0, 0, Spawn)
end
