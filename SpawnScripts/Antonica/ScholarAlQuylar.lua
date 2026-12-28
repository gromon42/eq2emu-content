--[[
    Script Name    : SpawnScripts/Antonica/ScholarAlQuylar.lua
    Script Purpose : Scholar Al'Quylar (120022), giver of the Heritage Quest "A Strange Black Rock" (9001)
    Script Notes   : Dialog text from the 2005 quest. On the last step he turns on the player: he despawns
                   : (his normal respawn brings him back) and the hostile Scholar Al'Quylar (99003001) takes
                   : his place.
--]]
require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9001
local SCHOLAR_HOSTILE = 99003001

local PALLADIUM = { 168912, 168910, 151479, 151480, 151481, 151469, 151470, 151471, 151472,
	176836, 176831, 176832, 140978, 140973, 140974 }

function spawn(NPC)
	ProvidesQuest(NPC, QUEST_ID)
	SetPlayerProximityFunction(NPC, 12, "InRange", "")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST_ID) then
		PlayFlavor(NPC, "", "How ever am I going to power this stone?", "ponder", 0, 0, Spawn)
	end
end

local function PalladiumItem(Spawn)
	for _, item_id in ipairs(PALLADIUM) do
		if HasItem(Spawn, item_id) then
			return item_id
		end
	end
	return nil
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, QUEST_ID) then
		Say(NPC, "Have we met? Forgive me, my memory has been... clouded of late.", Spawn)
		return
	end

	if not HasQuest(Spawn, QUEST_ID) then
		if CanReceiveQuest(Spawn, QUEST_ID) then
			Offer1(NPC, Spawn)
		else
			Say(NPC, "How ever am I going to power this stone?", Spawn)
		end
		return
	end

	local step = GetQuestStep(Spawn, QUEST_ID)
	if step == 1 or step == 2 then
		Say(NPC, "The power sources lie under water, in Nektulos Forest and in the Thundering Steppes. Do bring them to me.", Spawn)
	elseif step == 3 then
		PowerSources1(NPC, Spawn)
	elseif step == 4 or step == 5 then
		Say(NPC, "Varsoon's research lies in his ruined laboratories in the Thundering Steppes. Bring me both tomes.", Spawn)
	elseif step == 6 then
		Research1(NPC, Spawn)
	elseif step == 7 or step == 8 then
		if PalladiumItem(Spawn) ~= nil then
			Necklace1(NPC, Spawn)
		else
			Say(NPC, "Don't return unless you have my necklace! A palladium torque, wretch, or a bangle at the very least.", Spawn)
		end
	elseif step == 9 or step == 10 then
		Say(NPC, "Destroy his research! Both tomes! Return to me when you're done!", Spawn)
	elseif step == 11 then
		Tomes1(NPC, Spawn)
	elseif step == 12 then
		Say(NPC, "Go, before I lose my patience. Varsoon must die!", Spawn)
	elseif step == 13 then
		Final1(NPC, Spawn)
	end
end

-- Offering the quest

function Offer1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("It's this black chunk of marble, you see. I'm quite curious about it, and have been investigating a way to power it.")
	Dialog.AddOption("Power it? Why?", "Offer2")
	Dialog.AddOption("I'll leave you to it.")
	Dialog.Start()
end

function Offer2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The stone has strange markings. I've traced the markings to ancient magical runes that invoke a spell of warding.")
	Dialog.AddOption("Warding? What would the stone ward?", "Offer3")
	Dialog.Start()
end

function Offer3(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I must confess; I'm not certain. It could've warded off any number of things in previous ages; things long lost to us.")
	Dialog.AddOption("How old is it then? Previous ages? Before the Shattering?", "Offer4")
	Dialog.Start()
end

function Offer4(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I would say so, yes. Likely quite a good bit before. Do you mind helping me research the stone?")
	Dialog.AddOption("I could be persuaded to help...", "Offer5")
	Dialog.AddOption("Not today.")
	Dialog.Start()
end

function Offer5(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Oh, by all means, I'll pay you for your efforts. While I understand that some people do things out of the goodness of their heart, I think everyone should be concerned with payment for services rendered!")
	Dialog.AddOption("Ok, so where do I start?", "Offer6")
	Dialog.Start()
end

function Offer6(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I've done preliminary research on what powers the stone, I'll give you a list of what I need.")
	Dialog.AddOption("I'll see what I can do.", "OfferQuestNow")
	Dialog.Start()
end

function OfferQuestNow(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST_ID) then
		OfferQuest(NPC, Spawn, QUEST_ID)
	end
end

-- Step 3: the power sources

function PowerSources1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Very impressive! I deciphered a few of the runes, and those energy sources may shed some light on my discoveries.")
	Dialog.AddOption("What's next?", "PowerSources2")
	Dialog.Start()
end

function PowerSources2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Originally, I thought the ward kept something out, but now I see that it's designed to keep something in. I must... yes... I must find a way to open it. Err, in the interest of knowledge, of course.")
	Dialog.AddOption("Are you okay?", "PowerSources3")
	Dialog.Start()
end

function PowerSources3(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Oh yes, fine. Something must have come over me. A sorcerer named Varsoon did research on this kind of thing; I've been reading quite a bit about him lately.")
	Dialog.AddOption("What research?", "PowerSources4")
	Dialog.Start()
end

function PowerSources4(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I've found several references to immortality in the books I'm reading. It seems Varsoon was intent on finding a method to indefinitely extend life. I'd like to see if you can find more information inside his ruined laboratories.")
	Dialog.AddOption("Very well.", "PowerSourcesDone")
	Dialog.Start()
end

function PowerSourcesDone(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) == 3 then
		SetStepComplete(Spawn, QUEST_ID, 3)
	end
end

-- Step 6: Varsoon's research

function Research1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Yes... I believe these notes will do... nicely. I'm certain I'll unlock the secrets of the stone... soon.")
	Dialog.AddOption("Ahem. That's nice.", "Research2")
	Dialog.Start()
end

function Research2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("What do you want?")
	Dialog.AddOption("Payment would be nice.", "Research3")
	Dialog.Start()
end

function Research3(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Not so fast, wretch. Bring me the finest necklace you can find! I can't allow my gorgeous stone to rot in this tiny box, it must be borne on my chest and displayed with the finest palladium torque money can buy!")
	Dialog.AddOption("You're serious?", "Research4")
	Dialog.Start()
end

function Research4(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) == 6 then
		SetStepComplete(Spawn, QUEST_ID, 6)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Of course I'm serious! Now leave me, and don't return unless you have my necklace!")
	Dialog.AddOption("What's come over you?")
	Dialog.Start()
end

-- Steps 7 and 8: the palladium necklace

function Necklace1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("It'll do, but that's about the best I can say. Your work sickens me. You sicken me! I don't know why I put up with you!")
	Dialog.AddOption("Hey now, take it easy!", "Necklace2")
	Dialog.Start()
end

function Necklace2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I'm sure you'd like... help me... that, wouldn't you!")
	Dialog.AddOption("Help you what?", "Necklace3")
	Dialog.Start()
end

function Necklace3(NPC, Spawn)
	local item_id = PalladiumItem(Spawn)
	local step = GetQuestStep(Spawn, QUEST_ID)
	if item_id == nil or (step ~= 7 and step ~= 8) then
		Say(NPC, "Don't return unless you have my necklace!", Spawn)
		return
	end

	-- SetStepComplete only queues the update (Client::AddPendingQuestUpdate), so step 7 is still the current step
	-- here. Queue both: ProcessQuestUpdates runs them in step order, and step 7's action adds step 8 first.
	RemoveItem(Spawn, item_id, 1)
	if step == 7 then
		SetStepComplete(Spawn, QUEST_ID, 7)
	end
	SetStepComplete(Spawn, QUEST_ID, 8)

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("To start, destroy Varsoon's research! We must never again allow him to commit the evil deeds he committed.")
	Dialog.AddOption("What deeds?", "Necklace4")
	Dialog.Start()
end

function Necklace4(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("So long ago... trapped... forever... inside... so cold...")
	Dialog.AddOption("What's come over you?", "Necklace5")
	Dialog.Start()
end

function Necklace5(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Nothing's come over me! Simply do what you're told! Destroy his research and return to me when you're done! He'll never do this again!")
	Dialog.AddOption("Very strange...")
	Dialog.Start()
end

-- Step 11: the tomes are destroyed

function Tomes1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Oh. Varsoon, there's no telling what I'll do to you for sticking me in that stone! You'll pay for the centuries I spent trapped inside that rock! Artifact, indeed!")
	Dialog.AddOption("Err... I'm not Varsoon.", "Tomes2")
	Dialog.Start()
end

function Tomes2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Of course you're not, you gibbering buffoon! But you will slay him! Strike deep into his lair, find him; eradicate him!")
	Dialog.AddOption("Me? Varsoon? This doesn't sound like a fight with an outcome I'd like.", "Tomes3")
	Dialog.Start()
end

function Tomes3(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) == 11 then
		SetStepComplete(Spawn, QUEST_ID, 11)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("That doesn't exactly concern me, does it? You'll do as you're told, whelp, or you'll suffer a fate worse than death. Go, before I lose my patience.")
	Dialog.AddOption("You've gone mad.")
	Dialog.Start()
end

-- Step 13: the final price

function Final1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Well done ... now it's time for you to pay the final price...")
	Dialog.AddOption("Pay? A price? Why? I did everything you asked!", "Final2")
	Dialog.Start()
end

function Final2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I need a new body... this one is tired and worn. Yours will do nicely!")
	Dialog.AddOption("Not this body!", "TurnHostile")
	Dialog.Start()
end

function TurnHostile(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) ~= 13 then
		return
	end

	local hostile = SpawnMob(GetZone(NPC), SCHOLAR_HOSTILE, false, GetX(NPC), GetY(NPC), GetZ(NPC), GetHeading(NPC))
	Despawn(NPC)
	if hostile ~= nil then
		Attack(hostile, Spawn)
	end
end
