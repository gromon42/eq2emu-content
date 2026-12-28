--[[
    Script Name    : SpawnScripts/Lavastorm/FendarisKLorn.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Fendaris K'Lorn (1710040 and 1710107, same spot in the Shrine of Thunder). Gives the heritage
                   : quest "The Lost Legend of Lavastorm" (9015) and translates the goblin banners.
--]]
require "SpawnScripts/Generic/DialogModule"

local LostLegend = 9015
local TRANSLATION = 6604 -- Druzaic translation of a goblin tablet.
local BANNER_ITEMS = { 14251, 14252, 14253, 14254, 14255, 14256, 14257, 14258 }

function spawn(NPC)
	ProvidesQuest(NPC, LostLegend)
	SetPlayerProximityFunction(NPC, 12, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if CanReceiveQuest(Spawn, LostLegend) and math.random(1, 100) <= 30 then
		PlayFlavor(NPC, "", "Ah, an adventurer! Have you ever wondered what the goblins of this valley are hiding?", "beckon", 0, 0, Spawn)
	end
end

function LeaveRange(NPC, Spawn)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, LostLegend) then
		Finished(NPC, Spawn)
		return
	end

	if not HasQuest(Spawn, LostLegend) then
		Intro(NPC, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, LostLegend)
	if step == 1 then
		PlayFlavor(NPC, "", "The Sootfoot goblins carry the pieces of that table everywhere. Twenty shards should be enough to read it.", "", 0, 0, Spawn)
	elseif step == 2 then
		Shards(NPC, Spawn)
	elseif step >= 3 and step <= 10 then
		PlayFlavor(NPC, "", "Eight banners, friend. Najena, Might, Ancient Mines, Krombral, Nagafen, War, Flame and Marnek. The goblins planted them all over the valley.", "", 0, 0, Spawn)
	elseif step == 11 then
		Banners(NPC, Spawn)
	elseif step >= 12 and step <= 16 then
		PlayFlavor(NPC, "", "Follow the stanzas of the poem. Each one names a place in Lavastorm.", "", 0, 0, Spawn)
	else
		PlayFlavor(NPC, "", "You have gone further down this road than I ever could. Do tell me how it ends.", "smile", 0, 0, Spawn)
	end
end

function Intro(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Greetings. I am Fendaris K'Lorn, scholar and quill master. I came to Lavastorm to study the Sootfoot goblins, and I believe I have stumbled on something remarkable.")
	Dialog.AddOption("What did you find?", "Intro2")
	Dialog.AddOption("Goblins bore me. Farewell.")
	Dialog.Start()
end

function Intro2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Sootfoots once kept a great stone table covered in carvings. Some fool smashed it, and now every goblin in the valley carries a shard as a good luck charm. If the table could be pieced back together, I am sure it would tell us something the goblins have kept to themselves for ages.")
	if CanReceiveQuest(Spawn, LostLegend) then
		Dialog.AddOption("I will bring you the shards.", "Offer")
	end
	Dialog.AddOption("Good luck with that.")
	Dialog.Start()
end

function Offer(NPC, Spawn)
	OfferQuest(NPC, Spawn, LostLegend)
end

function Shards(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Twenty shards! Let me see... yes, this piece fits here, and this one here. Look! The carvings name eight banners, each written in a secret goblin code.")
	Dialog.AddOption("Banners?", "Shards2")
	Dialog.Start()
end

function Shards2(NPC, Spawn)
	SetStepComplete(Spawn, LostLegend, 2)

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Sootfoot Banners of Najena, Might, Ancient Mines, Krombral, Nagafen, War, Flame and Marnek. The goblins hung them all around the valley. Bring me all eight and I will break their code.")
	Dialog.AddOption("I will find them.")
	Dialog.Start()
end

function Banners(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("All eight banners! Give me a moment... The code is simple once you see it. The banners form a poem, five stanzas long. Each stanza describes a place in Lavastorm.")
	Dialog.AddOption("What does the poem say?", "Banners2")
	Dialog.Start()
end

function Banners2(NPC, Spawn)
	for _, item in ipairs(BANNER_ITEMS) do
		if HasItem(Spawn, item, 1) then
			RemoveItem(Spawn, item, 1)
		end
	end
	if not HasItem(Spawn, TRANSLATION, 1) then
		SummonItem(Spawn, TRANSLATION, 1)
	end
	SetStepComplete(Spawn, LostLegend, 11)

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I have written the translation out for you in Druzaic. Visit each place the poem describes, in any order. The last stanza names an old goblin who keeps a legend no one else remembers. I would very much like to hear it.")
	Dialog.AddOption("Thank you, Fendaris.")
	Dialog.Start()
end

function Finished(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Crown of King Tranix! From a broken goblin table to the crown of a fire giant king. I must write this down at once. In Druzaic, of course.")
	Dialog.AddOption("Of course.")
	Dialog.Start()
end
