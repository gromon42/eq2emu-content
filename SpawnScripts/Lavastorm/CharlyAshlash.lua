--[[
    Script Name    : SpawnScripts/Lavastorm/CharlyAshlash.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Charly Ashlash (1710157), Sootfoot goblin. Gives the heritage quest "Saving Soles" (9017)
                   : and the old worn left boot (step 3). He speaks only Goblish.
--]]
require "SpawnScripts/Generic/DialogModule"

local SavingSoles = 9017
local GOBLISH = 20
local LEFT_BOOT = 10154

function spawn(NPC)
	ProvidesQuest(NPC, SavingSoles)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasLanguage(Spawn, GOBLISH) then
		Say(NPC, "Feet! Feet everywhere and no good boots! What tall-folk want?", Spawn, 0, GOBLISH)
		SendMessage(Spawn, "Charly Ashlash only speaks Goblish. You will have to learn the goblin tongue to understand him.", "yellow")
		return
	end

	if HasCompletedQuest(Spawn, SavingSoles) then
		PlayFlavor(NPC, "", "Golden boots! Charly so jealous. Charly will find his own someday.", "", 0, 0, Spawn)
		return
	end

	if not HasQuest(Spawn, SavingSoles) then
		Intro(NPC, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, SavingSoles)
	if step == 1 or step == 2 then
		PlayFlavor(NPC, "", "Fifty crawlers, fifty drakes! Charly counts. Charly counts good.", "", 0, 0, Spawn)
	elseif step == 3 then
		Boot(NPC, Spawn)
	elseif step == 4 then
		PlayFlavor(NPC, "", "Look in the boot! Look look!", "", 0, 0, Spawn)
		GiveBootIfMissing(Spawn)
	elseif step >= 5 and step <= 7 then
		PlayFlavor(NPC, "", "Big Squiggly ate the right boot, and the goblin wearing it. Bait the trap with a stinky fish and a goblin will come. Then Squiggly will come. Hee!", "", 0, 0, Spawn)
		GiveBootIfMissing(Spawn)
	else
		PlayFlavor(NPC, "", "Find the fire-man who made the boots. Charly hopes he makes them pretty again.", "", 0, 0, Spawn)
		GiveBootIfMissing(Spawn)
	end
end

function GiveBootIfMissing(Spawn)
	if not HasItem(Spawn, LEFT_BOOT, 1) then
		SummonItem(Spawn, LEFT_BOOT, 1)
		SendMessage(Spawn, "Charly Ashlash hands you another old worn left boot. He seems to have a pile of them.")
	end
end

function Intro(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You! You have feet. Charly loves feet. No, Charly loves boots! Boots for feet! Charly has the best boot in all of Lavastorm, but only one.")
	Dialog.AddOption("Only one boot?", "Intro2")
	Dialog.AddOption("I have to go.")
	Dialog.Start()
end

function Intro2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The left one! The right one is gone, gone, gone. Maybe Charly tells you where. But first, Charly needs to know you are strong. Kill fifty lava crawlers and fifty drakes. Then Charly trusts you with his boot.")
	if CanReceiveQuest(Spawn, SavingSoles) then
		Dialog.AddOption("Fifty crawlers and fifty drakes. Fine.", "Offer")
	end
	Dialog.AddOption("That is a lot of killing for one boot.")
	Dialog.Start()
end

function Offer(NPC, Spawn)
	OfferQuest(NPC, Spawn, SavingSoles)
end

function Boot(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You did it! So many dead crawlers. Charly is impressed. Here, look at Charly's boot. Old and worn, yes, but a fire-man made it. Look inside, you see.")
	Dialog.AddOption("Let me see.", "Boot2")
	Dialog.Start()
end

function Boot2(NPC, Spawn)
	GiveBootIfMissing(Spawn)
	SetStepComplete(Spawn, SavingSoles, 3)
end
