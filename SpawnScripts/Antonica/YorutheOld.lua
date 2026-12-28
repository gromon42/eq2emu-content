--[[
    Script Name    : SpawnScripts/Antonica/YorutheOld.lua
    Script Author  : Dorbin (original dialog), Heritage Quest dialog added for the Eternal Pigs server
    Script Purpose : Yoru the Old (120168), giver of the Heritage Quest "The Teachings of Yoru" (9016)
    Script Notes   : The voiced lines are the original ones. Yoru starts the two timed parts of the quest:
                   : the ale run (15 minutes to the keg, 15 back) and the meditation that brings the
                   : highwaymen (99003101).
--]]
require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9016
local HIGHWAYMAN = 99003101
local SUNFISH_CASSEROLE = { 37295, 37294, 36048 }
local FLASK_SECONDS = 900
local MEDITATION_MS = 60000

function spawn(NPC)
	ProvidesQuest(NPC, QUEST_ID)
end

function respawn(NPC)
	spawn(NPC)
end

-- The flask lives in the player's temp variables: yoru_flask is its deadline, yoru_flask_full is set once it is
-- filled at the keg. Both go with a relog or a zone change, like the quest timer.
local function FlaskRunning(Spawn)
	local deadline = tonumber((GetTempVariable(Spawn, "yoru_flask")))
	return deadline ~= nil and deadline > os.time()
end

local function FlaskFull(Spawn)
	return FlaskRunning(Spawn) and GetTempVariable(Spawn, "yoru_flask_full") == "1"
end

-- An empty flask: 15 minutes to fill it at the keg. `step` is the quest step the timer belongs to (5, or 6 when a
-- flask of ale went flat on the way back).
local function StartFlaskTimer(Spawn, step)
	local quest = GetQuest(Spawn, QUEST_ID)
	if quest ~= nil then
		SetQuestTimer(quest, Spawn, step, FLASK_SECONDS, "FlaskFailed")
		SetTempVariable(Spawn, "yoru_flask", tostring(os.time() + FLASK_SECONDS))
		SetTempVariable(Spawn, "yoru_flask_full", nil)
		SendMessage(Spawn, "You have 15 minutes to fill the flask at the keg in Frontier Farm.", "yellow")
	end
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, QUEST_ID) then
		Say(NPC, "My teachings live on in you now. Walk your path with patience.", Spawn)
		return
	end

	if not HasQuest(Spawn, QUEST_ID) then
		if CanReceiveQuest(Spawn, QUEST_ID) then
			Dialog3(NPC, Spawn)
		else
			Dialog5(NPC, Spawn)
		end
		return
	end

	local step = GetQuestStep(Spawn, QUEST_ID)
	if step == 1 then
		Dialog2(NPC, Spawn)
	elseif step == 2 then
		Firewood1(NPC, Spawn)
	elseif step == 3 then
		Say(NPC, "A casserole made by your own hands, my friend. A merchant's dish has no lesson in it.", Spawn)
	elseif step == 4 then
		Casserole1(NPC, Spawn)
	elseif step == 5 or step == 6 then
		if FlaskFull(Spawn) then
			Ale1(NPC, Spawn)
		elseif FlaskRunning(Spawn) then
			Say(NPC, "Why are you still here? The keg is at Frontier Farm. Hurry!", Spawn)
		else
			Flask1(NPC, Spawn)
		end
	elseif step == 7 then
		Meditate1(NPC, Spawn)
	elseif step == 8 then
		Calm1(NPC, Spawn)
	else
		Say(NPC, "Cythan awaits you in the Feerrott, near the Hand of Sacrifice.", Spawn)
	end
end

function RandomGreeting(NPC, Spawn)
	local choice = MakeRandomInt(1,4)

	if choice == 1 then
		PlayVoice(NPC, "voiceover/english/voice_emotes/greetings/greetings_2_1052.mp3", 0, 0, Spawn)
	elseif choice == 2 then
		PlayVoice(NPC, "voiceover/english/voice_emotes/greetings/greetings_2_1004.mp3", 0, 0, Spawn)
	elseif choice == 3 then
		PlayVoice(NPC, "voiceover/english/voice_emotes/greetings/greetings_1_1052.mp3", 0, 0, Spawn)
	elseif choice == 4 then
		PlayVoice(NPC, "voiceover/english/voice_emotes/greetings/greetings_3_1052.mp3", 0, 0, Spawn)
	end
end

-- Original dialog

function Dialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Return here when you have enough to last me the winter.  I await your return. I have much to teach you.")
	Dialog.AddVoiceover("yoru_the_old/antonica/quests/yoru_the_old/yorutheold004.mp3", 629868488, 2564006750)
	Dialog.AddOption("I'll be back soon.", "OfferNow")
	Dialog.Start()
end

function OfferNow(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST_ID) then
		OfferQuest(NPC, Spawn, QUEST_ID)
	end
end

function Dialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Did you bring the firewood I asked you to gather?")
	Dialog.AddVoiceover("yoru_the_old/antonica/quests/yoru_the_old/yorutheold005.mp3", 3195537863, 1349887913)
	Dialog.AddOption("No, I'm still collecting it.")
	Dialog.Start()
end

function Dialog3(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ah, there you are.  I was beginning to wonder if you would ever come speak to me.  There are great things in store for you. I have many things to teach you and my time grows short.  But first, I need firewood for my hearth.  Will you be so kind as to gather me some?")
	Dialog.AddVoiceover("yoru_the_old/antonica/quests/yoru_the_old/yorutheold002.mp3", 1009748728, 1361657719)
	Dialog.AddOption("I'll get the firewood for you.", "Dialog1")
	Dialog.AddOption("Go get your own wood!", "Dialog4")
	Dialog.Start()
end

function Dialog4(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I was wrong.  You are not ready yet. ")
	Dialog.AddVoiceover("yoru_the_old/antonica/quests/yoru_the_old/yorutheold003.mp3", 3376218357, 2854464536)
	Dialog.AddOption("That's your opinion.")
	Dialog.Start()
end

function Dialog5(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Someday you will be ready, but not now... not now.  You have so much more to learn.")
	Dialog.AddOption("I will speak with you another time.")
	Dialog.Start()
	RandomGreeting(NPC, Spawn)
end

-- Step 2: the firewood

function Firewood1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ah, the firewood. Stacked with care, I see. My old bones thank you; this hearth will burn all winter.")
	Dialog.AddOption("What would you teach me?", "Firewood2")
	Dialog.Start()
end

function Firewood2(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) == 2 then
		SetStepComplete(Spawn, QUEST_ID, 2)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Patience. First lesson: a body cannot learn on an empty stomach. Cook me a Sunfish Casserole with your own hands. Not bought, not begged. Cooked.")
	Dialog.AddOption("A casserole? Very well.")
	Dialog.Start()
end

-- Step 4: the casserole

function Casserole1(NPC, Spawn)
	for _, item_id in ipairs(SUNFISH_CASSEROLE) do
		if HasItem(Spawn, item_id) then
			RemoveItem(Spawn, item_id, 1)
			break
		end
	end
	-- SetStepComplete is queued (Client::AddPendingQuestUpdate): GetQuestStep still says 4 until the update runs
	local step = GetQuestStep(Spawn, QUEST_ID)
	if step == 4 then
		SetStepComplete(Spawn, QUEST_ID, 4)
	end
	if (step == 4 or step == 5) and not FlaskRunning(Spawn) then
		StartFlaskTimer(Spawn, 5)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Mmm. A little too much salt, but made with care. Now, a meal like this deserves a drink. Take this flask to the keg at Frontier Farm and fill it with Addson's ale. Bring it back before it goes flat!")
	Dialog.AddOption("How long do I have?", "Casserole2")
	Dialog.Start()
end

function Casserole2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("A quarter of an hour to reach the keg, and another to come back. Go!")
	Dialog.AddOption("I'm off!")
	Dialog.Start()
end

-- Step 5 again: the ale went flat

function Flask1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Too slow! The ale is flat, or the flask is still empty. Swiftness is a lesson too. Here is another flask. The keg is at Frontier Farm.")
	Dialog.AddOption("I'll be quick this time.", "Flask2")
	Dialog.Start()
end

function Flask2(NPC, Spawn)
	local step = GetQuestStep(Spawn, QUEST_ID)
	if (step == 5 or step == 6) and not FlaskRunning(Spawn) then
		StartFlaskTimer(Spawn, step)
	end
end

-- Step 6: the ale

function Ale1(NPC, Spawn)
	local quest = GetQuest(Spawn, QUEST_ID)
	if quest ~= nil then
		SetQuestTimerComplete(quest, Spawn)
	end
	SetTempVariable(Spawn, "yoru_flask", nil)
	SetTempVariable(Spawn, "yoru_flask_full", nil)
	if GetQuestStep(Spawn, QUEST_ID) == 6 then
		SetStepComplete(Spawn, QUEST_ID, 6)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ahh, still cold! You have done well. You have shown me patience, and you have shown me speed. Now let us see if you can keep your calm.")
	Dialog.AddOption("How?", "Meditate1")
	Dialog.Start()
end

-- Step 7: the meditation

function Meditate1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Sit with me. Close your eyes. Clear your mind of everything... whatever may come.")
	Dialog.AddOption("[Sit and meditate with Yoru]", "Meditate2")
	Dialog.AddOption("Not now.")
	Dialog.Start()
end

function Meditate2(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) ~= 7 then
		return
	end
	if GetSpawn(NPC, HIGHWAYMAN) ~= nil then
		Say(NPC, "Open your eyes! They are already upon us!", Spawn)
		return
	end
	if GetTempVariable(NPC, "yoru_meditating") == "1" then
		Say(NPC, "Patience... breathe...", Spawn)
		return
	end
	SetTempVariable(NPC, "yoru_meditating", "1")
	SendMessage(Spawn, "You sit beside Yoru and empty your mind...", "yellow")
	AddTimer(NPC, MEDITATION_MS, "HighwaymenArrive", 1, Spawn)
end

function HighwaymenArrive(NPC, Spawn)
	SetTempVariable(NPC, "yoru_meditating", nil)
	Say(NPC, "We have company. Remember: calm.")

	local zone = GetZone(NPC)
	local x = GetX(NPC)
	local y = GetY(NPC)
	local z = GetZ(NPC)
	local offsets = { { 8, 6 }, { -8, 6 }, { 8, -6 }, { -8, -6 } }
	for _, offset in ipairs(offsets) do
		local highwayman = SpawnMob(zone, HIGHWAYMAN, false, x + offset[1], y, z + offset[2], 0)
		if highwayman ~= nil and Spawn ~= nil then
			Attack(highwayman, Spawn)
		end
	end
end

-- Step 8: the lesson is over

function Calm1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You kept your calm, even with steel at your throat. There is nothing more an old man like me can teach you.")
	Dialog.AddOption("What now?", "Calm2")
	Dialog.Start()
end

function Calm2(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) == 8 then
		SetStepComplete(Spawn, QUEST_ID, 8)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Long ago I had another student, Cythan. He went south to the Feerrott with his brothers of the order, and never came back. Find him near the Hand of Sacrifice. He will know what to do with you.")
	Dialog.AddOption("I will find him.")
	Dialog.Start()
end
