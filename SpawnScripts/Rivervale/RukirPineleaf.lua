--[[
	Script Name		: SpawnScripts/Rivervale/RukirPineleaf.lua
	Script Purpose	: Rukir Pineleaf (2390179), giver of the Heritage Quest "By Hook or by..." (9013).
	Script Author	: Eternal Pigs
	Script Date		: 2026.12.12
	Script Notes	: Step 6 calls up Asajj An'duuth and her assassins (0% placements 135004000-135004004).
					: Step 10 despawns him and spawns the hostile Rukir Pineleaf (99004003, location 135004005).
--]]

require "SpawnScripts/Generic/DialogModule"

local ByHookOrBy = 9013

local ENCOUNTER_LOCATIONS = { 135004000, 135004001, 135004002, 135004003, 135004004 }
local ASAJJ_LOCATION = 135004000
local HOSTILE_RUKIR_LOCATION = 135004005

local VEGETABLE_VAR = "hq9013_vegetables"
local VEGETABLE_FRESH_SECONDS = 360

function VegetablesFresh(Spawn)
	local given = tonumber((GetTempVariable(Spawn, VEGETABLE_VAR)))
	return given ~= nil and os.time() - given <= VEGETABLE_FRESH_SECONDS
end

function spawn(NPC)
	ProvidesQuest(NPC, ByHookOrBy)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasQuest(Spawn, ByHookOrBy) then
		if HasCompletedQuest(Spawn, ByHookOrBy) then
			Greeting(NPC, Spawn)
		elseif CanReceiveQuest(Spawn, ByHookOrBy) then
			Offer1(NPC, Spawn)
		else
			Greeting(NPC, Spawn)
		end
		return
	end

	local step = GetQuestStep(Spawn, ByHookOrBy)
	if step == 1 then
		Say(NPC, "A hundred nightblood horns, friend. The nightbloods roam the hills of Rivervale, and I hear they have kin in the Enchanted Lands.", Spawn)
	elseif step == 2 then
		Horns(NPC, Spawn)
	elseif step == 3 then
		Say(NPC, "The Jum Jum Juice! Find the keg in the Tower of the Drafling and use the tap.", Spawn)
	elseif step == 4 then
		Juice(NPC, Spawn)
	elseif step == 5 then
		Say(NPC, "Go back into the Tower of the Drafling and find the Queen's Chamber. Tell me what you see there.", Spawn)
	elseif step == 6 then
		QueensChamber(NPC, Spawn)
	elseif step == 7 then
		AsajjStillHere(NPC, Spawn)
	elseif step == 8 then
		Vegetables(NPC, Spawn)
	elseif step == 9 then
		VegetablesAgain(NPC, Spawn)
	elseif step == 10 then
		Question(NPC, Spawn)
	elseif step == 11 then
		TurnHostile(NPC, Spawn)
	else
		Greeting(NPC, Spawn)
	end
end

function Greeting(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Hello there. Mind the garden on your way out, the beans are just coming up.")
	Dialog.AddOption("Good day.")
	Dialog.Start()
end

-- Offer
function Offer1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You look like someone who can handle a weapon. I could use a strong arm. The nightbloods that roam Rivervale have been getting bolder, and I need their horns for... a remedy of mine. Lots of horns.")
	Dialog.AddOption("How many horns?", "Offer2")
	Dialog.AddOption("Not today.")
	Dialog.Start()
end

function Offer2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("A hundred should do it. Bring me a hundred nightblood horns and I'll make it worth your while. I have an old crook in the house that a hero like you might find useful.")
	Dialog.AddOption("I'll get your horns.", "OfferQuest9013")
	Dialog.AddOption("That's a lot of nightbloods. No thanks.")
	Dialog.Start()
end

function OfferQuest9013(NPC, Spawn)
	if CanReceiveQuest(Spawn, ByHookOrBy) then
		OfferQuest(NPC, Spawn, ByHookOrBy)
	end
end

-- Step 2: the horns
function Horns(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("A hundred horns! Splendid, splendid. Now I need something to mix them with. The fairies in the Tower of the Drafling brew a drink called Jum Jum Juice. There's a keg of it in the tower. Fill a flask from the tap and bring it to me.")
	Dialog.AddOption("I'll get you some Jum Jum Juice.", "HornsDone")
	Dialog.Start()
end

function HornsDone(NPC, Spawn)
	if GetQuestStep(Spawn, ByHookOrBy) == 2 then
		SetStepComplete(Spawn, ByHookOrBy, 2)
	end
end

-- Step 4: the juice
function Juice(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ah, that smell! That's the real thing. One more errand into the tower, friend. The bixie queen keeps her chamber at the top. I need to know who she has been meeting there. Go to the Queen's Chamber and see for yourself.")
	Dialog.AddOption("I'll go to the Queen's Chamber.", "JuiceDone")
	Dialog.Start()
end

function JuiceDone(NPC, Spawn)
	if GetQuestStep(Spawn, ByHookOrBy) == 4 then
		SetStepComplete(Spawn, ByHookOrBy, 4)
	end
end

-- Step 6: the Queen's Chamber, Asajj arrives
function QueensChamber(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("A lamia's scent in the Queen's Chamber? Then she knows. Asajj An'duuth knows what I... what we have been doing. And if she knows, she has already followed you here!")
	Dialog.AddOption("Followed me?", "QueensChamberDone")
	Dialog.Start()
end

function QueensChamberDone(NPC, Spawn)
	if GetQuestStep(Spawn, ByHookOrBy) == 6 then
		SetStepComplete(Spawn, ByHookOrBy, 6)
	end
	Shout(NPC, "Outside! She's outside! Kill her, quickly!")
	SpawnEncounter(NPC, Spawn)
end

function SpawnEncounter(NPC, Spawn)
	local zone = GetZone(NPC)
	local asajj = GetSpawnByLocationID(zone, ASAJJ_LOCATION)
	if asajj ~= nil and IsAlive(asajj) then
		return
	end

	for _, location in ipairs(ENCOUNTER_LOCATIONS) do
		local existing = GetSpawnByLocationID(zone, location)
		if existing == nil or not IsAlive(existing) then
			local mob = SpawnByLocationID(zone, location)
			if mob ~= nil then
				Attack(mob, Spawn)
			end
		end
	end
end

-- Step 7: Asajj not killed yet
function AsajjStillHere(NPC, Spawn)
	local asajj = GetSpawnByLocationID(GetZone(NPC), ASAJJ_LOCATION)
	if asajj ~= nil and IsAlive(asajj) then
		Say(NPC, "What are you doing in here? Asajj is right outside!", Spawn)
		return
	end
	Say(NPC, "She's back! Asajj An'duuth is back, and she brought her assassins!", Spawn)
	SpawnEncounter(NPC, Spawn)
end

-- Step 8: the vegetables
function Vegetables(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You killed her! Ha! Well done. One last favor and the crook is yours. Franny at the Fool's Gold ordered a basket of my vegetables. Take them to her, and hurry: they're fresh from the garden and won't keep long.")
	Dialog.AddOption("I'll take them to Franny.", "GiveVegetables")
	Dialog.Start()
end

function GiveVegetables(NPC, Spawn)
	SetTempVariable(Spawn, VEGETABLE_VAR, tostring(os.time()))
	SendMessage(Spawn, "Rukir hands you a basket of vegetables. You should get them to Franny at the Fool's Gold quickly.", "yellow")
	if GetQuestStep(Spawn, ByHookOrBy) == 8 then
		SetStepComplete(Spawn, ByHookOrBy, 8)
	end
end

function VegetablesAgain(NPC, Spawn)
	if VegetablesFresh(Spawn) then
		Say(NPC, "What are you waiting for? Those vegetables won't stay fresh forever. Franny is at the Fool's Gold.", Spawn)
		return
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Those vegetables will have spoiled by now. Bah. Here, take another basket, and this time don't dawdle.")
	Dialog.AddOption("I'll hurry.", "FreshVegetables")
	Dialog.Start()
end

function FreshVegetables(NPC, Spawn)
	SetTempVariable(Spawn, VEGETABLE_VAR, tostring(os.time()))
	SendMessage(Spawn, "Rukir hands you a fresh basket of vegetables.", "yellow")
end

-- Step 10: questioning Rukir
function Question(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Back already? Did Franny enjoy her vegetables?")
	Dialog.AddOption("Franny fell ill the moment she ate them. What did you put in them?", "Question2")
	Dialog.Start()
end

function Question2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ill, is she? Nightblood horn and Jum Jum Juice, ground fine. It hardly has a taste. She knew about me and Asajj, you see, the same as the bixie queen. Everyone who knows has to go. And now that includes you.")
	Dialog.AddOption("You won't get away with this.", "Question3")
	Dialog.Start()
end

function Question3(NPC, Spawn)
	if GetQuestStep(Spawn, ByHookOrBy) == 10 then
		SetStepComplete(Spawn, ByHookOrBy, 10)
	end
	TurnHostile(NPC, Spawn)
end

-- Step 11: the hostile copy takes his place until it is killed
function TurnHostile(NPC, Spawn)
	local zone = GetZone(NPC)
	local hostile = GetSpawnByLocationID(zone, HOSTILE_RUKIR_LOCATION)
	if hostile == nil or not IsAlive(hostile) then
		hostile = SpawnByLocationID(zone, HOSTILE_RUKIR_LOCATION)
	end
	if hostile == nil then
		return
	end

	Despawn(NPC)
	Attack(hostile, Spawn)
end
