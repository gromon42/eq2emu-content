--[[
    Script Name    : SpawnScripts/Antonica/CruNaseto.lua
    Script Author  : Jabantiz (original, 2019), Heritage Quest dialog added for the Eternal Pigs server
    Script Purpose : Cru Naseto (121239), giver of the Heritage Quest "The Journey is Half the Fun" (9018)
--]]
require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9018

function spawn(NPC)
	ProvidesQuest(NPC, QUEST_ID)
	SetPlayerProximityFunction(NPC, 15, "InRange", "")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST_ID) then
		FaceTarget(NPC, Spawn)
		PlayFlavor(NPC, "", "You look like you could beat ol' Chon's record. Care to give it a try?", "beckon", 1689589577, 4560189, Spawn)
	end
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if HasCompletedQuest(Spawn, QUEST_ID) then
		Say(NPC, "There goes the fastest runner in Norrath! Chon still can't believe it.", Spawn)
	elseif HasQuest(Spawn, QUEST_ID) then
		Say(NPC, "What are you doing standing around? Selinda Whispersong is waiting by the guard towers down the road!", Spawn)
	elseif CanReceiveQuest(Spawn, QUEST_ID) then
		Offer1(NPC, Spawn)
	else
		Say(NPC, "Come back later. You look like a good runner.", Spawn)
	end
end

function Offer1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You look like a good runner. Ever heard of Chon Ar'edij? Fastest legs in Norrath. He set a time on seven courses, from Antonica all the way to the Feerrott, and nobody has ever beaten them all.")
	Dialog.AddOption("Seven courses? Tell me more.", "Offer2")
	Dialog.AddOption("Running isn't my thing.")
	Dialog.Start()
end

function Offer2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Antonica, the Commonlands, the Thundering Steppes, Nektulos Forest, Zek, the Enchanted Lands and the Feerrott. A friend of Chon's keeps the clock at each one. Beat them all and Chon will hand you his own boots, or so he says.")
	Dialog.AddOption("I'll take that challenge.", "Offer3")
	Dialog.AddOption("Maybe later.")
	Dialog.Start()
end

function Offer3(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST_ID) then
		OfferQuest(NPC, Spawn, QUEST_ID)
	end
	Say(NPC, "Ha! Start with Selinda Whispersong, by the guard towers west of here.", Spawn)
end
