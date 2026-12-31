--[[
	Script Name	: SpawnScripts/EnchantedLands/DeputyKegie.lua
	Script Purpose	: Deputy Kegie (390183), in his wagon at the Riverwatch
	Script Author	: Cynnar (dialog, 2015 packet log), Eternal Pigs (2026.12.31: quests)
	Script Notes	: Turns in "Sanity Check" (5780, step 2), offers and turns in "Halt, Who Goes There?"
			  (5781, step 2). His lines are the 2005 ones from the packet log.
--]]

local SanityCheck = 5780
local HaltWhoGoesThere = 5781

function spawn(NPC)
	ProvidesQuest(NPC, HaltWhoGoesThere)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	local conversation = CreateConversation()
	PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_1_1006.mp3", "", "", 0, 0, Spawn)

	if GetQuestStep(Spawn, SanityCheck) == 2 then
		AddConversationOption(conversation, "Calm down, Deputy! Nettlebrine sent me.  With badgers.", "dlg_4_1")
		AddConversationOption(conversation, "This isn't worth it.")
		StartConversation(conversation, NPC, Spawn, "I'm warning you!  Identify yourself or pay the ultimate price!")
	elseif HasCompletedQuest(Spawn, SanityCheck) and CanReceiveQuest(Spawn, HaltWhoGoesThere) then
		AddConversationOption(conversation, "It's me again, Deputy. You wanted help?", "dlg_4_2")
		AddConversationOption(conversation, "This isn't worth it.")
		StartConversation(conversation, NPC, Spawn, "I'm warning you!  Identify yourself or pay the ultimate price!")
	elseif GetQuestStep(Spawn, HaltWhoGoesThere) == 2 then
		AddConversationOption(conversation, "Are you sure 'they' are the problem?", "dlg_5_1")
		AddConversationOption(conversation, "Not yet.")
		StartConversation(conversation, NPC, Spawn, "Have you gotten rid of them?  Have you?")
	elseif HasQuest(Spawn, HaltWhoGoesThere) then
		AddConversationOption(conversation, "Not yet.")
		StartConversation(conversation, NPC, Spawn, "Have you gotten rid of them?  Have you?")
	else
		PlayFlavor(NPC, "", "Don't come closer or I'll sic my hound on you!", "", 1689589577, 4560189, Spawn)
		AddConversationOption(conversation, "This isn't worth it.")
		StartConversation(conversation, NPC, Spawn, "I'm warning you!  Identify yourself or pay the ultimate price!")
	end
end

function dlg_4_1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if GetQuestStep(Spawn, SanityCheck) == 2 then
		SetStepComplete(Spawn, SanityCheck, 2)
	end
	local conversation = CreateConversation()
	if CanReceiveQuest(Spawn, HaltWhoGoesThere) then
		AddConversationOption(conversation, "I am?", "dlg_4_2")
	end
	AddConversationOption(conversation, "Maybe later.  I'll be back.")
	StartConversation(conversation, NPC, Spawn, "Have they found out what happened to Deputy Mirebrook? Wait.  Did you say badgers? You're here to help me!")
end

function dlg_4_2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "What have I gotten into this time?", "dlg_4_3")
	StartConversation(conversation, NPC, Spawn, "Thank you! You've no idea...I've been trying to keep my eye peeled, in case Deputy Mirebrook returns.  They came in the middle of the night and I haven't seen him since! You must kill them!")
end

function dlg_4_3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Whoa! All right! I'll take care of them.", "dlg_4_4")
	StartConversation(conversation, NPC, Spawn, "They're in the water, poisoning it! I told Mirebrook to stay away from them, but he wouldn't listen! Don't let them take me!")
end

function dlg_4_4(NPC, Spawn)
	if CanReceiveQuest(Spawn, HaltWhoGoesThere) then
		OfferQuest(NPC, Spawn, HaltWhoGoesThere)
	end
end

function dlg_5_1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if GetQuestStep(Spawn, HaltWhoGoesThere) == 2 then
		SetStepComplete(Spawn, HaltWhoGoesThere, 2)
	end
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Never mind.")
	StartConversation(conversation, NPC, Spawn, "You mean...there might be others out there?! Oh, no! Quick! Quick! Bar the doors!  Lock the windows! Help!")
end
