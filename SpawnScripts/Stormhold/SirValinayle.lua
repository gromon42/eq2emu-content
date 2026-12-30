--[[
	Script Name		: SpawnScripts/Stormhold/SirValinayle.lua
	Script Purpose	: Sir Valinayle (150219), Stormhold entrance tunnel: his eleven 2006 kill tasks (9300-9310),
					: offered one after the other, and the "return to Sir Valinayle" step of each.
	Script Author	: Eternal Pigs (voice lines from TyroneSWG's 2020 packet dump)
	Script Date		: 2026.12.30
	Script Notes	: The quests only exist once their rows are loaded: before that CanReceiveQuest is false and he
					: only beckons and talks.
--]]

local CALLOUT = { "voiceover/english/optional4/sir_valinayle/callout_64.mp3", 1716252141, 4089896987 }
local THANKS = { "voiceover/english/optional4/sir_valinayle/z_no_script15_64.mp3", 4276722630, 4280487983 }
local NOT_YET = { "voiceover/english/optional4/sir_valinayle/task02_64.mp3", 2113863262, 2263319370 }
local GO_AWAY = { "voiceover/english/optional4/sir_valinayle/weak01_64.mp3", 1392983189, 1110575775 }
local AMBUSH = { "voiceover/english/optional4/sir_valinayle/cap_64.mp3", 2691414939, 1655329377 }
local EXPECTED = { "voiceover/english/voice_emotes/greetings/greetings_2_1034.mp3", 0, 0 }
local FORESEEN = { "voiceover/english/optional4/sir_valinayle/z_no_script21_64.mp3", 3783994912, 4037347686 }
local PATIENCE = { "voiceover/english/optional4/sir_valinayle/z_no_script22_64.mp3", 3839049805, 1239867034 }
local GYDAK_1 = { "voiceover/english/optional4/sir_valinayle/z_no_script01_64.mp3", 2298163488, 3689217989 }
local GYDAK_2 = { "voiceover/english/optional4/sir_valinayle/z_no_script02_64.mp3", 4004435203, 430849973 }
local GYDAK_3 = { "voiceover/english/optional4/sir_valinayle/z_no_script03_64.mp3", 2738232666, 4257491883 }
local GYDAK_4 = { "voiceover/english/optional4/sir_valinayle/z_no_script04_64.mp3", 491010397, 1674796 }
local GYDAK_5 = { "voiceover/english/optional4/sir_valinayle/z_no_script05_64.mp3", 1032096322, 2918389414 }

local LORD_GYDAK = 9309

-- the chain in 2006 order: quest id, the step that brings the player back to him, and his request
local TASKS = {
	{ id = 9300, back = 2, ask = "The knights I once served beside walk these halls still, defiled and hollow. Destroy twenty of the defiled knights. They deserve rest, and you deserve your reward." },
	{ id = 9301, back = 2, ask = "Their squires followed them into death. Destroy twenty of the defiled squires." },
	{ id = 9302, back = 2, ask = "The lancers were the pride of the Knights of Thunder. Now look at them! Destroy twenty of the defiled lancers." },
	{ id = 9303, back = 2, ask = "Beyond the Chessboard the defiled keepers still guard what is no longer theirs to guard. Destroy twenty of them." },
	{ id = 9304, back = 2, ask = "The defiled sentries keep their watch, though there is nothing left to watch over. Destroy twenty of them." },
	{ id = 9305, back = 2, ask = "Even our priests were not spared. Twenty of the defiled priests must fall." },
	{ id = 9306, back = 2, ask = "Now for the lords who led them. Defiled Lord Byron haunts the quartermaster's hall. Destroy him." },
	{ id = 9307, back = 2, ask = "Defiled Lord Benfield walks the halls beyond the quartermaster's. Destroy him." },
	{ id = 9308, back = 2, ask = "Defiled Lord Dyana rides with the lancers on the first level. Destroy her." },
	{ id = 9309, back = 2, ask = "" },
	{ id = 9310, back = 3, ask = "Zombies are digging through Stormhold like moles. Destroy eight scrounging zombies and eight tunneling zombies before they bring the halls down on all of us!" },
}

local function Flavor(NPC, Spawn, line, text, emote)
	PlayFlavor(NPC, line[1], text or "", emote or "", line[2], line[3], Spawn)
end

-- the task the player is on, if any
local function ActiveTask(Spawn)
	for _, task in ipairs(TASKS) do
		if HasQuest(Spawn, task.id) then
			return task
		end
	end
	return nil
end

-- the first task of the chain the player has not done yet
local function NextTask(Spawn)
	for _, task in ipairs(TASKS) do
		if not HasCompletedQuest(Spawn, task.id) then
			return task
		end
	end
	return nil
end

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 10, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if CanReceiveQuest(Spawn, TASKS[1].id) then
		Flavor(NPC, Spawn, CALLOUT, "This way, fair adventurer!  I hold the key to the riddle of hidden treasure.", "beckon")
	end
end

function LeaveRange(NPC, Spawn)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	local active = ActiveTask(Spawn)
	if active ~= nil then
		if GetQuestStep(Spawn, active.id) == active.back then
			SetStepComplete(Spawn, active.id, active.back)
			Thank(NPC, Spawn, active)
		elseif active.id == LORD_GYDAK then
			Flavor(NPC, Spawn, AMBUSH, "Please! You must destroy him! If you stay here, he will surely ambush and kill us all!", "beg")
		elseif math.random(1, 2) == 1 then
			Flavor(NPC, Spawn, NOT_YET, "I'm afraid I cannot offer you anything yet, my friend.  Now, quit wasting my time and finish what you've begun!", "no")
		else
			Flavor(NPC, Spawn, GO_AWAY, "Please! It's not as if I asked you to bring me back from the dead.  I don't want to see you again until you finish your task!", "sigh")
		end
		return
	end

	local task = NextTask(Spawn)
	if task == nil then
		Flavor(NPC, Spawn, THANKS)
		local conversation = CreateConversation()
		AddConversationOption(conversation, "Rest well, Sir Valinayle.")
		StartConversation(conversation, NPC, Spawn, "Excellent! I appreciate your help, my friend. If you have any more time, please feel free to return and visit me again!")
		return
	end

	if not CanReceiveQuest(Spawn, task.id) then
		Flavor(NPC, Spawn, CALLOUT, "This way, fair adventurer!  I hold the key to the riddle of hidden treasure.", "beckon")
		return
	end

	if task.id == TASKS[1].id then
		Greeting(NPC, Spawn)
	elseif task.id == LORD_GYDAK then
		Gydak1(NPC, Spawn)
	else
		Offer(NPC, Spawn, task)
	end
end

-- the task that follows a finished one (its reward window may still be open, so it is not "completed" yet)
local function TaskAfter(finished)
	for index, task in ipairs(TASKS) do
		if task.id == finished.id then
			return TASKS[index + 1]
		end
	end
	return nil
end

function Thank(NPC, Spawn, finished)
	Flavor(NPC, Spawn, THANKS)
	local conversation = CreateConversation()
	if TaskAfter(finished) ~= nil then
		AddConversationOption(conversation, "Is there anything else I can do for you?", "MoreWork")
	end
	AddConversationOption(conversation, "I'll think about it.  Goodbye.")
	StartConversation(conversation, NPC, Spawn, "Excellent! I appreciate your help, my friend. If you have any more time, please feel free to return and visit me again!")
end

function MoreWork(NPC, Spawn)
	local task = NextTask(Spawn)
	if task == nil then
		return
	end
	if not CanReceiveQuest(Spawn, task.id) then
		local conversation = CreateConversation()
		AddConversationOption(conversation, "I'll be back.")
		StartConversation(conversation, NPC, Spawn, "Not so fast, my friend. Come back to me in a moment.")
		return
	end
	if task.id == LORD_GYDAK then
		Gydak1(NPC, Spawn)
	else
		Offer(NPC, Spawn, task)
	end
end

function Offer(NPC, Spawn, task)
	FaceTarget(NPC, Spawn)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Consider it done.", "Accept" .. task.id)
	AddConversationOption(conversation, "Not now.")
	StartConversation(conversation, NPC, Spawn, task.ask)
end

local function Give(NPC, Spawn, quest_id)
	if CanReceiveQuest(Spawn, quest_id) then
		OfferQuest(NPC, Spawn, quest_id)
	end
end

function Accept9300(NPC, Spawn)
	Give(NPC, Spawn, 9300)
end

function Accept9301(NPC, Spawn)
	Give(NPC, Spawn, 9301)
end

function Accept9302(NPC, Spawn)
	Give(NPC, Spawn, 9302)
end

function Accept9303(NPC, Spawn)
	Give(NPC, Spawn, 9303)
end

function Accept9304(NPC, Spawn)
	Give(NPC, Spawn, 9304)
end

function Accept9305(NPC, Spawn)
	Give(NPC, Spawn, 9305)
end

function Accept9306(NPC, Spawn)
	Give(NPC, Spawn, 9306)
end

function Accept9307(NPC, Spawn)
	Give(NPC, Spawn, 9307)
end

function Accept9308(NPC, Spawn)
	Give(NPC, Spawn, 9308)
end

function Accept9309(NPC, Spawn)
	Give(NPC, Spawn, 9309)
end

function Accept9310(NPC, Spawn)
	Give(NPC, Spawn, 9310)
end


-- first meeting: the 2006 greeting, then the first task

function Greeting(NPC, Spawn)
	Flavor(NPC, Spawn, EXPECTED)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "You were expecting me?", "Foreseen")
	AddConversationOption(conversation, "Yeah right, I don't have time to waste with ghosts and goblins.  Goodbye!")
	StartConversation(conversation, NPC, Spawn, "Well, glad you made it finally.  I was beginning to wonder if you were going to show up at all!")
end

function Foreseen(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Flavor(NPC, Spawn, FORESEEN)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Yes, I am the great defender of Norrath!  Now where is the treasure?", "Patience")
	AddConversationOption(conversation, "Sorry, you must have me confused with someone else.  I have to be going now.  Good luck!")
	StartConversation(conversation, NPC, Spawn, "Why do you think I called out to you?  I had foreseen your arrival, and now I must share my knowledge with you.  Are you not the great defender of Norrath?")
end

function Patience(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Flavor(NPC, Spawn, PATIENCE)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Okay, but just a simple service.", "FirstTask")
	AddConversationOption(conversation, "Sorry, I'm not interested.  I'm going to leave now.")
	StartConversation(conversation, NPC, Spawn, "Patience, my brave adventurer, patience. Soon, all of the riches of Stormhold will be yours. I ask that you perform a simple service on my behalf. Is that too much for one as powerful as you?")
end

function FirstTask(NPC, Spawn)
	Offer(NPC, Spawn, TASKS[1])
end

-- the Lord Gydak task (2006 voice lines)

function Gydak1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Flavor(NPC, Spawn, GYDAK_1)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "What?  Calm down what are you talking about!", "Gydak2")
	AddConversationOption(conversation, "Good, I hope whatever it is hurts a lot!")
	StartConversation(conversation, NPC, Spawn, "Thank goodness you returned!  It's terrible, just awful, I tell you!")
end

function Gydak2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Flavor(NPC, Spawn, GYDAK_2)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Relax, take a deep... wait.  Just tell me what's going on!", "Gydak3")
	AddConversationOption(conversation, "Finally after all this time it's good to see you grovel.  Now, I must leave.")
	StartConversation(conversation, NPC, Spawn, "He's after me!  The gods know how he discovered me, but he's sending them all to destroy me.  I've already died once, and trust me, that wasn't the most pleasant experience!")
end

function Gydak3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Flavor(NPC, Spawn, GYDAK_3)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Okay, tell me what can I do to help?", "Gydak4")
	AddConversationOption(conversation, "Sorry, this one sounds a bit too difficult.  Good luck with Lord... whomever.")
	StartConversation(conversation, NPC, Spawn, "Lord Gydak, you fool, that's who!  He's stirred up his entire camp and they want me.  Please, you must help!")
end

function Gydak4(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Flavor(NPC, Spawn, GYDAK_4)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "All right, don't worry.  I'll take care of this Lord Gydak.  Just calm down will you.", "Gydak5")
	AddConversationOption(conversation, "A troll?  This sounds a little more dangerous than what I was prepared for.  Time for me to get going.  Good luck!")
	StartConversation(conversation, NPC, Spawn, "You can kill him, that's what you can do!  That wretched troll, I thought he was only a legend.  But I've seen him in my dreams.  Please, he killed me! I'm sure of it! I'll do anything, but please, you must help!")
end

function Gydak5(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Flavor(NPC, Spawn, GYDAK_5)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "All right no problem.  I'll see you then!", "Accept9309")
	StartConversation(conversation, NPC, Spawn, "Thank you, my friend. I knew I could depend on you. You'll need to get a large group of your friends to defeat him. He has an army at his disposal and will stop at nothing to find me. Return to me after you kill him!")
end
