--[[
	Script Name	: SpawnScripts/Everfrost/MasterTLys.lua
	Script Purpose	: Master T'Lys (Everfrost), giver of the Heritage Quest "An Eye for Power" (9012)
	Script Notes	: New script for the Eternal Pigs server; the dialog has no recording.
--]]

require "SpawnScripts/Generic/DialogModule"

local QUEST = 9012

function spawn(NPC)
	ProvidesQuest(NPC, QUEST)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if HasCompletedQuest(Spawn, QUEST) then
		PlayFlavor(NPC, "", "You.  Leave me be, thief.", "glare", 0, 0, Spawn)
		return
	end
	if not HasQuest(Spawn, QUEST) then
		Offer1(NPC, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, QUEST)
	if step >= 1 and step <= 4 then
		PlayFlavor(NPC, "", "The shards are still out there in the snow.  Bring me all four.", "", 0, 0, Spawn)
	elseif step == 5 then
		Shards1(NPC, Spawn)
	elseif step >= 6 and step <= 8 then
		PlayFlavor(NPC, "", "Bloodrage, Iceburn and Webclaw still carry the talismans.  The wand is useless without them.", "", 0, 0, Spawn)
	elseif step == 9 then
		Talismans1(NPC, Spawn)
	elseif step == 10 or step == 11 then
		PlayFlavor(NPC, "", "The way is open.  Enter the Menagerie through the door nearby and find Tobrin's summoning room.", "point", 0, 0, Spawn)
	else
		PlayFlavor(NPC, "", "Why are you still here?  The eyepatch is waiting.", "", 0, 0, Spawn)
	end
end

-- Offer

function Offer1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You have the look of one who seeks power.  Few who come to this frozen rock do so for the scenery.")
	if CanReceiveQuest(Spawn, QUEST) then
		Dialog.AddOption("What power do you mean?", "Offer2")
	end
	Dialog.AddOption("I'm only passing through.")
	Dialog.Start()
end

function Offer2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Tobrin, apprentice to Miragul himself, wore an eyepatch that let him see through any ward.  It lies sealed in his old domain within the Menagerie behind me.  The seal can only be broken with his wand, and that wand was shattered into four shards long ago.")
	Dialog.AddOption("And you want me to find the shards.", "Offer3")
	Dialog.Start()
end

function Offer3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Clever.  One lies in the Jagged Plains, two in Hollowfrost Grove, one near the World Tree Root and one near the hunters' outpost, and the last in Guardian's Gulch.  They glimmer in the snow; a trained eye can track them as one would track any ore or root.  Bring them to me, and I will see that you are rewarded.")
	Dialog.AddOption("I'll find your shards.", "Offer")
	Dialog.AddOption("Find them yourself.")
	Dialog.Start()
end

function Offer(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST) then
		OfferQuest(NPC, Spawn, QUEST)
	end
end

-- Step 5: the shards

function Shards1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("All four?  Let me see them.  Yes... red, blue, white and green.  Tobrin's work, without a doubt.")
	Dialog.AddOption("So the wand can be rebuilt?", "Shards2")
	Dialog.Start()
end

function Shards2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 5)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Rebuilt, but empty.  Its power was bound into three talismans, and the brutes of this isle took them as trophies.  Bloodrage of the Frosthorn keeps his by the western fire pit of the Jagged Plains.  Chieftain Iceburn of the Numbfoot sits at the World Tree Root.  Master Webclaw of the Icegill hides in Icegill Lagoon.  Kill them and bring me the talismans.")
	Dialog.AddOption("Three chieftains.  I'll be back.")
	Dialog.Start()
end

-- Step 9: the talismans

function Talismans1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The talismans!  Feel how they hum.  Hold still while I bind them to the wand.")
	Dialog.AddEmote("smile")
	Dialog.AddOption("Is it done?", "Talismans2")
	Dialog.Start()
end

function Talismans2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 9)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("It is.  The seal on Tobrin's domain is broken.  Enter the Menagerie by the door nearby and make your way to his summoning room.  His shade still lingers there, guarding the eyepatch.  Destroy it, and the eyepatch is... yours.")
	Dialog.AddOption("I'll bring it back.")
	Dialog.Start()
end
