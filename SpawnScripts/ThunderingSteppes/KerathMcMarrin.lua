--[[
    Script Name    : SpawnScripts/ThunderingSteppes/KerathMcMarrin.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Kerath McMarrin, barbarian at the Dead River Docks.
                   : Gives the Heritage Quest "Hadden's Earring" (9004) and completes its steps 7 and 9.
--]]
require "SpawnScripts/Generic/DialogModule"

local HaddensEarring = 9004

function spawn(NPC)
	ProvidesQuest(NPC, HaddensEarring)
	SetPlayerProximityFunction(NPC, 12, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if CanReceiveQuest(Spawn, HaddensEarring) and MakeRandomInt(1, 100) <= 30 then
		PlayFlavor(NPC, "", "If only I knew where that cursed dark elf had gone...", "sigh", 0, 0, Spawn)
	end
end

function LeaveRange(NPC, Spawn)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, HaddensEarring) then
		PlayFlavor(NPC, "", "Wear Hadden's earring with pride, friend. The McMarrins will not forget what you did.", "bow", 0, 0, Spawn)
		return
	end

	if HasQuest(Spawn, HaddensEarring) then
		local step = GetQuestStep(Spawn, HaddensEarring)
		if step == 7 then
			ReturnDialog1(NPC, Spawn)
		elseif step == 9 then
			FinalDialog1(NPC, Spawn)
		elseif step == 8 then
			PlayFlavor(NPC, "", "Captain Krieger keeps to the northern shore of the bay east of the Fallow Farmlands. Be careful, he does not take kindly to visitors.", "", 0, 0, Spawn)
		else
			PlayFlavor(NPC, "", "Hrath's journal is all we have to go on. Follow it, page by page, and you will find him.", "", 0, 0, Spawn)
		end
		return
	end

	if CanReceiveQuest(Spawn, HaddensEarring) then
		Dialog1(NPC, Spawn)
	else
		PlayFlavor(NPC, "", "These docks are no place for the weak. Come back when you've seen more of the world.", "", 0, 0, Spawn)
	end
end

function Dialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You have the look of someone who has traveled. Tell me, have you ever heard the name Hadden? No? He was my ancestor, a warrior of the north, and he wore an earring carved from the bones of a great fish. It was the pride of my family.")
	Dialog.AddEmote("sigh")
	Dialog.AddOption("What happened to it?", "Dialog2")
	Dialog.AddOption("I've never heard of him. Good day.")
	Dialog.Start()
end

function Dialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("A dark elf sorcerer named Hrath T'vol murdered him and took it. Burned him where he stood. I came by the wretch's journal, but I am no scholar, and I cannot make sense of half of it. Hrath went everywhere: towers, rivers, the bottom of the sea.")
	Dialog.AddOption("Let me see the journal. I'll find the earring.", "Dialog3")
	Dialog.AddOption("That sounds like a lot of swimming. No thanks.")
	Dialog.Start()
end

function Dialog3(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Here, take it. Follow where he went, page by page. If you find Hadden's earring, bring it back to me and I will see you rewarded.")
	Dialog.AddOption("I'll start right away.", "Offer")
	Dialog.Start()
end

function Offer(NPC, Spawn)
	OfferQuest(NPC, Spawn, HaddensEarring)
end

function ReturnDialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Hrath T'vol, destroyed? Then my ancestor is avenged at last. But you say he did not have the earring?")
	Dialog.AddOption("No. He must have lost it somewhere along the way.", "ReturnDialog2")
	Dialog.Start()
end

function ReturnDialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Wait... a fisherman told me the other day about a gnome sea captain, Krieger, who struts along the bay wearing a fishbone earring. He swore he pulled it from a sunken wreck. That has to be Hadden's earring!")
	Dialog.AddOption("Where can I find this Captain Krieger?", "ReturnDialog3")
	Dialog.Start()
end

function ReturnDialog3(NPC, Spawn)
	SetStepComplete(Spawn, HaddensEarring, 7)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("On the northern shoreline of the bay east of the Fallow Farmlands. He will not give it up willingly, I'd wager.")
	Dialog.AddOption("Then I won't ask him nicely.")
	Dialog.Start()
end

function FinalDialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Is that... it is! Hadden's earring, after all these years. You have done my family a great service.")
	Dialog.AddEmote("cheer")
	Dialog.AddOption("It was quite a journey.", "FinalDialog2")
	Dialog.Start()
end

function FinalDialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Hadden would have wanted it worn by a warrior, not locked away in a chest. Keep it. You have earned it more than any McMarrin alive.")
	Dialog.AddOption("Thank you, Kerath.", "Finish")
	Dialog.Start()
end

function Finish(NPC, Spawn)
	SetStepComplete(Spawn, HaddensEarring, 9)
end
