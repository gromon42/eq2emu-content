--[[
	Script Name	: SpawnScripts/EnchantedLands/FoombySlopdigger.lua
	Script Purpose	: Foomby Slopdigger, giver of the Heritage Quest "Foomby's Stolen Goods" (9008)
	Script Author	: Cynnar (voice lines, 2015.02.24); quest dialog for the Eternal Pigs server
	Script Notes	: Lines 001 to 008 are the original recorded voice lines. The later dialog has no recording.
--]]

require "SpawnScripts/Generic/DialogModule"

local QUEST = 9008

function spawn(NPC)
	ProvidesQuest(NPC, QUEST)
	SetPlayerProximityFunction(NPC, 10, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST) then
		PlayFlavor(NPC, "", "Where did I drop them?!  How did this bag tear!", "", 1689589577, 4560189, Spawn)
	end
end

function LeaveRange(NPC, Spawn)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if HasCompletedQuest(Spawn, QUEST) then
		PlayFlavor(NPC, "", "Shh!  If Horguz comes asking, you never saw me, and I never saw his baubles!", "wink", 0, 0, Spawn)
		return
	end
	if not HasQuest(Spawn, QUEST) then
		Offer1(NPC, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, QUEST)
	if step == 1 then
		WaitingMonocle(NPC, Spawn)
	elseif step == 2 then
		Monocle1(NPC, Spawn)
	elseif step == 3 then
		PlayFlavor(NPC, "", "Chomper's still swimming around with my hoop in his belly!  Go get it!", "frustrated", 0, 0, Spawn)
	elseif step == 4 then
		Hoop1(NPC, Spawn)
	elseif step >= 5 and step <= 8 then
		PlayFlavor(NPC, "", "Did that crazy halfling give you my medallion yet?  The Granary Hill, up north!  Hurry!", "shrug", 0, 0, Spawn)
	elseif step == 9 then
		Medallion1(NPC, Spawn)
	end
end

-- Offer (original voice lines 001 to 007)

function Offer1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Hey hey hey! I don't got time for pitter patter chitter chatter.  I got to find my lost baubles and get out of here!")
	Dialog.AddVoiceover("voiceover/english/foomby_slopdigger/enchanted/quests/foomby_slopdigger001.mp3", 657177046, 878520688)
	if CanReceiveQuest(Spawn, QUEST) then
		Dialog.AddOption("How did you lose your things?", "Offer2")
	end
	Dialog.AddOption("Good luck finding them in this land.")
	Dialog.Start()
end

function Offer2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("My bag ripped when I ran out of Runny Eye.  Stupid old bag!  No surprise that an evil eye would have a flimsy bag.  What do they need to carry around? They don't have hands or nothin'!")
	Dialog.AddVoiceover("voiceover/english/foomby_slopdigger/enchanted/quests/foomby_slopdigger002.mp3", 3912708950, 1660270702)
	Dialog.AddOption("It is kind of strange that one would have a bag.", "Offer3")
	Dialog.Start()
end

function Offer3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("So, are you gonna start looking for my lost things or what?!")
	Dialog.AddVoiceover("voiceover/english/foomby_slopdigger/enchanted/quests/foomby_slopdigger003.mp3", 2418670083, 2304290657)
	Dialog.AddOption("I don't remember volunteering.", "Offer4")
	Dialog.Start()
end

function Offer4(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Come on!  Help me find my things so I can get out of here!  Horguz is gonna be furious when he finds out his stuff is missing!")
	Dialog.AddVoiceover("voiceover/english/foomby_slopdigger/enchanted/quests/foomby_slopdigger004.mp3", 2112487192, 3399141446)
	Dialog.AddOption("You stole his things didn't you...", "Offer5")
	Dialog.Start()
end

function Offer5(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Well his stuff didn't just fall into my bag!  You help me out and I'll give you a reward.  That sounds good, right? That sounds good?")
	Dialog.AddVoiceover("voiceover/english/foomby_slopdigger/enchanted/quests/foomby_slopdigger005.mp3", 2981894452, 1648038368)
	Dialog.AddOption("I'll help you, but the reward better be good.", "Offer6")
	Dialog.AddOption("Forget it.  Go find your own stolen loot.")
	Dialog.Start()
end

function Offer6(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Oh it will be, it will be!  Okay, you go find the cracked gold monocle, and I'll look for the bent silver hoop.  Meet back here after you find it.")
	Dialog.AddVoiceover("voiceover/english/foomby_slopdigger/enchanted/quests/foomby_slopdigger006.mp3", 1974862443, 3815333440)
	Dialog.AddOption("Wait, where did you last have the monocle?", "Offer7")
	Dialog.Start()
end

function Offer7(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I remember some nasty looking Darkflight fairies hovering around me when I tried it on. They must've grabbed it when it fell out of my bag.  Oooooh ... those winged insects!  Can you believe they'd steal from me?  Go get it back from them!")
	Dialog.AddVoiceover("voiceover/english/foomby_slopdigger/enchanted/quests/foomby_slopdigger007.mp3", 3563369595, 1191620411)
	Dialog.AddOption("I'll meet you back here with the monocle.", "Offer")
	Dialog.Start()
end

function Offer(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST) then
		OfferQuest(NPC, Spawn, QUEST)
	end
end

-- Step 1 (original voice line 008)

function WaitingMonocle(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Do you have the monocle?  I've been waiting forever for you to get back!")
	Dialog.AddVoiceover("voiceover/english/foomby_slopdigger/enchanted/quests/foomby_slopdigger008.mp3", 2465448933, 3199429146)
	Dialog.AddOption("I haven't found it yet.")
	Dialog.Start()
end

-- Step 2: the monocle

function Monocle1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("My monocle!  Gimme gimme!  Ooh, still cracked, but it's mine.  I mean Horguz's.  I mean mine!")
	Dialog.AddEmote("happy")
	Dialog.AddOption("Did you find the bent silver hoop?", "Monocle2")
	Dialog.Start()
end

function Monocle2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 2)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("No!  I looked and looked.  I was washing my feet in that pond to the east when it slipped out, and that big ugly fish Chomper gobbled it right up!  Go cut it out of him, and don't drop it this time!")
	Dialog.AddEmote("grumble")
	Dialog.AddOption("I didn't drop anything. You did.")
	Dialog.Start()
end

-- Step 4: the hoop

function Hoop1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Eww, fish slime!  But that's my hoop all right.  Bent, just like I like it.")
	Dialog.AddOption("Is that everything?", "Hoop2")
	Dialog.Start()
end

function Hoop2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 4)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Almost!  There's the medallion too, the shiny one.  Some halfling with stormy hair picked it up and ran off to the Granary Hill.  Bellendis, she's called.  She won't talk to a goblin, so you go get it!")
	Dialog.AddEmote("point")
	Dialog.AddOption("I'll go talk to Bellendis Tempestcall.")
	Dialog.Start()
end

-- Step 9: the medallion and the reward

function Medallion1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The medallion!  The monocle, the hoop and the medallion, all back in Foomby's hands!  Horguz will never know.")
	Dialog.AddEmote("cheer")
	Dialog.AddOption("You promised me a good reward.", "Medallion2")
	Dialog.Start()
end

function Medallion2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 9)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("And Foomby keeps his promises!  Here, take this bag.  I sewed it from the eye that chased me out of Runny Eye.  Strong stitches, see?  It won't tear like my old one.")
	Dialog.AddOption("Thank you, Foomby.")
	Dialog.Start()
end
