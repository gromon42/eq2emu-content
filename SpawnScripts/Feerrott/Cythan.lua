--[[
    Script Name    : SpawnScripts/Feerrott/Cythan.lua
    Script Purpose : Cythan (1210149) near the Hand of Sacrifice, and the Cythan who comes back after Cythan the
                   : Last is defeated (99003124, temporary): "The Teachings of Yoru" (9016), steps 9 to 18
    Script Notes   : Starts the five minute trial of the spirit monks (99003111-99003114, chained by
                   : SpawnScripts/Feerrott/aspiritmonk.lua) and turns into Cythan the Last (99003123).
--]]
require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9016
local CYTHAN = 1210149
local CYTHAN_RETURNED = 99003124
local CYTHAN_THE_LAST = 99003123
local MONK_SEQUENCE = { 99003111, 99003111, 99003111, 99003112, 99003112, 99003112, 99003113, 99003113, 99003113, 99003114 }
local MONKS = { 99003111, 99003112, 99003113, 99003114 }
local TRIAL_SECONDS = 300
local RETURNED_STAY_MS = 270000


local SPIRITS = {
	{ step = 12, text = "Borbin the Prevailer haunts Rivervale. Burdop, on the hill above the general store, can call him." },
	{ step = 13, text = "Oodan the Tranquil haunts the north of the Enchanted Lands. Lo'volonus can call him." },
	{ step = 14, text = "Brother Raster haunts the top of Deathfist Lookout in Zek. Zan Filis can call him." },
	{ step = 15, text = "Sartar the Unrivaled, the strongest of us, haunts the stream near the Temple of Cazic-Thule. Tarnis can call him." },
}

function spawn(NPC)
	if GetSpawnID(NPC) == CYTHAN_RETURNED then
		AddTimer(NPC, RETURNED_STAY_MS, "Leave")
	end
end

function respawn(NPC)
	spawn(NPC)
end

function Leave(NPC)
	Despawn(NPC)
end

local function MonksUp(NPC)
	for _, monk_id in ipairs(MONKS) do
		if GetSpawn(NPC, monk_id) ~= nil then
			return true
		end
	end
	return false
end

local function TrialDeadline(Player)
	if Player == nil then
		return nil
	end
	local deadline = tonumber((GetTempVariable(Player, "yoru_trial")))
	if deadline == nil or deadline <= os.time() then
		return nil
	end
	return deadline
end

-- A trial runs while its player's own deadline (temp variable yoru_trial, set below) runs. Monks left over from a
-- trial whose player camped or zoned (the temp variable is gone) are sent away so a new trial can start.
local function TrialRunning(NPC)
	if not MonksUp(NPC) then
		return false
	end
	if TrialDeadline(GetTempVariable(NPC, "yoru_trial_player")) ~= nil then
		return true
	end
	for _, monk_id in ipairs(MONKS) do
		local monk = GetSpawn(NPC, monk_id)
		if monk ~= nil then
			Despawn(monk)
		end
	end
	SetTempVariable(NPC, "yoru_trial_index", "0")
	return false
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, QUEST_ID) then
		Say(NPC, "Thank you, friend. My brothers and I are at peace.", Spawn)
		return
	end

	local step = 0
	if HasQuest(Spawn, QUEST_ID) then
		step = GetQuestStep(Spawn, QUEST_ID)
	end

	if step == 9 then
		Meet1(NPC, Spawn)
	elseif step == 10 then
		if TrialRunning(NPC) and TrialDeadline(Spawn) ~= nil then
			Say(NPC, "Fight! Time is short!", Spawn)
		elseif TrialRunning(NPC) then
			Say(NPC, "Another stands before the spirits of my order. Wait your turn.", Spawn)
		else
			Trial1(NPC, Spawn)
		end
	elseif step == 11 then
		Passed1(NPC, Spawn)
	elseif step >= 12 and step <= 15 then
		Spirits(NPC, Spawn)
	elseif step == 16 then
		Last1(NPC, Spawn)
	elseif step == 17 then
		Free1(NPC, Spawn)
	elseif step == 18 then
		Say(NPC, "Look beneath the rock behind me. It is yours now.", Spawn)
	else
		Say(NPC, "The spirits of this place are restless, traveler. Tread lightly.", Spawn)
	end
end

-- Step 9

function Meet1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Yoru sent you? Then the old man still lives... He was my teacher, long ago, before my brothers and I came south to this cursed forest.")
	Dialog.AddOption("He says he has nothing left to teach me.", "Meet2")
	Dialog.Start()
end

function Meet2(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) == 9 then
		SetStepComplete(Spawn, QUEST_ID, 9)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("That is for me to judge. The spirits of my order still answer my call. Face them, one after another, and do not dawdle: you will have five minutes.")
	Dialog.AddOption("I am ready.", "StartTrial")
	Dialog.AddOption("Give me a moment to prepare.")
	Dialog.Start()
end

-- Step 10

function Trial1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Are you ready to face the spirits of my order? Five minutes, no more.")
	Dialog.AddOption("I am ready.", "StartTrial")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function StartTrial(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) ~= 10 or TrialRunning(NPC) then
		return
	end

	local quest = GetQuest(Spawn, QUEST_ID)
	if quest == nil then
		return
	end

	local monk = SpawnMob(GetZone(NPC), MONK_SEQUENCE[1], false, GetX(NPC) + 3, GetY(NPC), GetZ(NPC) - 6, GetHeading(NPC))
	if monk == nil then
		return
	end
	SetTempVariable(NPC, "yoru_trial_index", "1")
	SetTempVariable(NPC, "yoru_trial_player", Spawn)
	SetTempVariable(Spawn, "yoru_trial", tostring(os.time() + TRIAL_SECONDS))
	SetQuestTimer(quest, Spawn, 10, TRIAL_SECONDS, "TrialFailed")
	Say(NPC, "Begin!", Spawn)
	SendMessage(Spawn, "You have five minutes to defeat Cythan's spirit monks.", "yellow")
	Attack(monk, Spawn)
end

-- Step 11

function Passed1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Well fought. Yoru taught you well. Perhaps you are the one who can do what I could not.")
	Dialog.AddOption("What could you not do?", "Passed2")
	Dialog.Start()
end

function Passed2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("My brothers fell, one by one, far from home. Their spirits are bound to this world, and they attack all who disturb them. I have not the strength to free them. You must defeat them, all four.")
	Dialog.AddOption("Where are they?", "Passed3")
	Dialog.Start()
end

function Passed3(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) == 11 then
		SetStepComplete(Spawn, QUEST_ID, 11)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Borbin the Prevailer in Rivervale; Burdop can call him. Oodan the Tranquil in the Enchanted Lands; ask Lo'volonus. Brother Raster atop Deathfist Lookout in Zek; Zan Filis keeps watch there. And Sartar the Unrivaled, by the Temple of Cazic-Thule; Tarnis will call him. Beware Sartar. He was the strongest of us.")
	Dialog.AddOption("I will set them free.")
	Dialog.Start()
end

-- Steps 12 to 15

function Spirits(NPC, Spawn)
	for _, spirit in ipairs(SPIRITS) do
		if not QuestStepIsComplete(Spawn, QUEST_ID, spirit.step) then
			Say(NPC, spirit.text, Spawn)
			return
		end
	end
end

-- Step 16: Cythan the Last

function Last1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You have done it. I felt each of them pass on. All my brothers are free... all but one.")
	Dialog.AddOption("All but one?", "Last2")
	Dialog.Start()
end

function Last2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I am the last of my order. I died here too, long ago, and I have lingered too long. Free me as you freed them. Fight me with everything Yoru taught you!")
	Dialog.AddOption("If that is your wish.", "BecomeLast")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function BecomeLast(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) ~= 16 or GetSpawn(NPC, CYTHAN_THE_LAST) ~= nil then
		return
	end
	local last = SpawnMob(GetZone(NPC), CYTHAN_THE_LAST, false, GetX(NPC), GetY(NPC), GetZ(NPC), GetHeading(NPC))
	Despawn(NPC)
	if last ~= nil then
		Attack(last, Spawn)
	end
end

-- Step 17

function Free1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("It is over. I can feel the pull of the beyond at last. Thank you, friend.")
	Dialog.AddOption("Rest well, Cythan.", "Free2")
	Dialog.Start()
end

function Free2(NPC, Spawn)
	if GetQuestStep(Spawn, QUEST_ID) == 17 then
		SetStepComplete(Spawn, QUEST_ID, 17)
	end
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Before I go: beneath the rock behind me lies the sash of our order. I hid it there when I fell. Wear it, and the teachings of Yoru will live on.")
	Dialog.AddOption("I will.")
	Dialog.Start()
end
