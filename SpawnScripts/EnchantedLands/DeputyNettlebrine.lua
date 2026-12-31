--[[
	Script Name	: SpawnScripts/EnchantedLands/DeputyNettlebrine.lua
	Script Purpose	: Deputy Nettlebrine 
	Script Author	: Cynnar/Patrick_Boyd
	Script Date	: 2020.9.7
	Script Notes	: Updated to include WatchYourStepInTheTSPartIV quest complete. Eternal Pigs 2026.12.31: the
			  Enchanted Lands deputy quests 5777-5780 (offers and turn-ins).
--]]

local WatchYourStepInTheTSPartIV = 102
local StartofSomethingBig = 5777
local SurveyorSays = 5778
local WhatsThisThingDo = 5779
local SanityCheck = 5780
local UnusualObject = 3829

function spawn(NPC)
	ProvidesQuest(NPC, StartofSomethingBig)
	ProvidesQuest(NPC, SurveyorSays)
	ProvidesQuest(NPC, WhatsThisThingDo)
	ProvidesQuest(NPC, SanityCheck)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()
	if HasQuest(Spawn, WatchYourStepInTheTSPartIV) and GetQuestStep(Spawn, WatchYourStepInTheTSPartIV) == 1 then
		PlayFlavor(NPC, "", "Greetings, stranger!", "", 1689589577, 4560189, Spawn)
		AddConversationOption(conversation, "I have a letter for you.", "dlg_5_0")
		StartConversation(conversation, NPC, Spawn, "How can I help you?")
	elseif GetQuestStep(Spawn, StartofSomethingBig) == 7 then
		SetStepComplete(Spawn, StartofSomethingBig, 7)
		AddConversationOption(conversation, "Glad I could help.")
		StartConversation(conversation, NPC, Spawn, "You found them! The mask, the gladius, the old Bravefoot helm... all of it! The museum committee will have to listen to me now. Thank you, friend!")
	elseif HasQuest(Spawn, StartofSomethingBig) then
		PlayFlavor(NPC, "", "Greetings, stranger!", "", 1689589577, 4560189, Spawn)
		AddConversationOption(conversation, "No, not yet.")
		StartConversation(conversation, NPC, Spawn, "How's it going? Any luck getting back the artifacts?")
	elseif GetQuestStep(Spawn, SurveyorSays) == 5 then
		SetStepComplete(Spawn, SurveyorSays, 5)
		AddConversationOption(conversation, "You're welcome.")
		StartConversation(conversation, NPC, Spawn, "The Fae Isle, the Riverwatch, Granary Hill and the Runnyeye Ward... this survey is just what the committee asked for! Here, this is for your trouble.")
	elseif HasQuest(Spawn, SurveyorSays) then
		AddConversationOption(conversation, "Not yet.")
		StartConversation(conversation, NPC, Spawn, "Have you finished the survey? The committee needs to see the Fae Isle, the Riverwatch, Granary Hill and the Runnyeye Ward.")
	elseif GetQuestStep(Spawn, WhatsThisThingDo) == 1 then
		if not HasItem(Spawn, UnusualObject, 1) then
			SummonItem(Spawn, UnusualObject, 1)
		end
		SetStepComplete(Spawn, WhatsThisThingDo, 1)
		AddConversationOption(conversation, "I'll see what I can do.")
		StartConversation(conversation, NPC, Spawn, "Here it is. We found it in the wreck of my wagon. It looks like part of something, but none of us can tell what. Some pieces must be missing. Those briarpaw cubs drag off anything shiny...")
	elseif GetQuestStep(Spawn, WhatsThisThingDo) == 5 then
		SetStepComplete(Spawn, WhatsThisThingDo, 5)
		AddConversationOption(conversation, "Thank you!")
		StartConversation(conversation, NPC, Spawn, "So it was a weapon all along! Well, a weapon doesn't belong in a museum of peaceful halfling life. You rebuilt it, you keep it.")
	elseif HasQuest(Spawn, WhatsThisThingDo) then
		AddConversationOption(conversation, "Not yet.")
		StartConversation(conversation, NPC, Spawn, "Any luck figuring out what that thing is?")
	elseif not HasQuest(Spawn, StartofSomethingBig) and not HasCompletedQuest(Spawn, StartofSomethingBig) then
		PlayFlavor(NPC, "", "Greetings, stranger!", "", 1689589577, 4560189, Spawn)
		AddConversationOption(conversation, "Are you having a hard day, Deputy?", "dlg_4_1")
		AddConversationOption(conversation, "Farewell.")
		StartConversation(conversation, NPC, Spawn, "Oh, hello there. Don't mind me, I'm just thinking about all we've lost.")
	elseif HasCompletedQuest(Spawn, StartofSomethingBig) and CanReceiveQuest(Spawn, SurveyorSays) then
		AddConversationOption(conversation, "What do you need?", "OfferSurveyorSays")
		AddConversationOption(conversation, "Perhaps later.")
		StartConversation(conversation, NPC, Spawn, "The committee loved the artifacts! Now they want to know how the land lies before they decide where the museum goes. Would you survey a few places for me?")
	elseif HasCompletedQuest(Spawn, SurveyorSays) and CanReceiveQuest(Spawn, WhatsThisThingDo) then
		AddConversationOption(conversation, "Show me.", "OfferWhatsThisThingDo")
		AddConversationOption(conversation, "Perhaps later.")
		StartConversation(conversation, NPC, Spawn, "Say, you're good at finding things. I have an unusual object here, and nobody can tell me what it is. Want to take a look?")
	elseif HasCompletedQuest(Spawn, WhatsThisThingDo) and CanReceiveQuest(Spawn, SanityCheck) then
		AddConversationOption(conversation, "How is the museum coming along?", "dlg_2_1")
		AddConversationOption(conversation, "Perhaps later.")
		StartConversation(conversation, NPC, Spawn, "Greetings, friend!")
	else
		PlayFlavor(NPC, "", "Greetings, stranger!", "", 1689589577, 4560189, Spawn)
		AddConversationOption(conversation, "Farewell.")
		StartConversation(conversation, NPC, Spawn, "Thanks again for all your help. The village won't forget it.")
	end
end

function dlg_0_1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()

	PlayFlavor(NPC, "", "", "", 0, 0, Spawn)
		AddConversationOption(conversation, "No.  Was I supposed to?", "dlg_0_2")
	StartConversation(conversation, NPC, Spawn, "Nicely done, friend!  These'll sell tickets to our fish fry, that's for sure! Have you thought of any other fundraising ideas we can use?")
end

function dlg_0_2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()

	PlayFlavor(NPC, "", "", "", 0, 0, Spawn)
		AddConversationOption(conversation, "I'll go ask him first, then.", "dlg_0_3")
	StartConversation(conversation, NPC, Spawn, "No, no.  I was just hoping.  Maybe you might run over to see Deputy Hopple or Deputy Stoutgut?  They're both on the Fundraising Committee and I haven't gotten their ideas yet.  They're stationed over near the wall.  Deputy Hopple's the more dependable of the two, though that's not saying much.")
end

function dlg_1_1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()

	PlayFlavor(NPC, "", "", "", 0, 0, Spawn)
		AddConversationOption(conversation, "I can do that.")
	StartConversation(conversation, NPC, Spawn, "Unless we have some fundraisers.  We're going to hold a fish fry and can always use some fresh fish, if you'd like to hunt some up for us.  Something big, that'll feed a whole crowd!")
end

function dlg_2_1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()

	PlayFlavor(NPC, "", "", "", 0, 0, Spawn)
		AddConversationOption(conversation, "Sure, what do you need?", "dlg_2_2")
		AddConversationOption(conversation, "Perhaps later.")
	StartConversation(conversation, NPC, Spawn, "It's progressing nicely.  The whole museum plan is in the committee right now, thanks to your help!  I do have one other small thing you might do for me, if you have time.")
end

function dlg_2_2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()

	PlayFlavor(NPC, "", "", "", 0, 0, Spawn)
		AddConversationOption(conversation, "A baked badger?", "dlg_2_3")
	StartConversation(conversation, NPC, Spawn, "One of the deputies stationed out by the Lazy Drain's been moping lately.  His partner kind of disappeared on him and Deputy Kegie -- that's the one who's left -- is a bit anxious.  Maybe you might cheer him up with a visit?  Oh!  And he sure likes baked badger.  Maybe you could take him one as a sort of gift?")
end

function dlg_2_3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()

	PlayFlavor(NPC, "", "", "", 0, 0, Spawn)
		AddConversationOption(conversation, "No problem.", "OfferSanityCheck")
	StartConversation(conversation, NPC, Spawn, "You don't have to bake it yourself, of course.  Just pick one up on your way to see Deputy Kegie.  He's in the wagon alongside the Drain, this side of the wall.")
end

function dlg_4_1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()

	PlayFlavor(NPC, "", "", "", 0, 0, Spawn)
		AddConversationOption(conversation, "I suppose I can help.", "dlg_4_2")
		AddConversationOption(conversation, "I haven't got time to help.")
	StartConversation(conversation, NPC, Spawn, "Don't I wish! I've been trying to get a museum built to honor our fallen and tell folks the history of our beloved old Misty Thicket and Rivervale!  Say...you don't have time to help ME out instead, do you?")
end

function dlg_4_2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	conversation = CreateConversation()

	PlayFlavor(NPC, "", "", "", 0, 0, Spawn)
		AddConversationOption(conversation, "I'll see what I can do.", "OfferStartofSomethingBig")
	StartConversation(conversation, NPC, Spawn, "Terrific!  You see, I'm trying to gather up some of the artifacts from the old days.  The wagon I'd been storing the items in was smashed to bits and those mischievous fairies and sirens conspired to get all my artifacts!  I've been able to get most of them, but there's still a few missing.  Could you look around and get them back for me?")
end

function OfferStartofSomethingBig(NPC, Spawn)
	OfferQuest(NPC, Spawn, StartofSomethingBig)
end

function OfferSurveyorSays(NPC, Spawn)
	OfferQuest(NPC, Spawn, SurveyorSays)
end

function OfferWhatsThisThingDo(NPC, Spawn)
	OfferQuest(NPC, Spawn, WhatsThisThingDo)
end

function OfferSanityCheck(NPC, Spawn)
	OfferQuest(NPC, Spawn, SanityCheck)
end

function dlg_5_0(NPC, Spawn)
	SetStepComplete(Spawn, WatchYourStepInTheTSPartIV, 1)
end

--[[ raw_conversations
	PlayFlavor(NPC, "", "Greetings, stranger!", "", 1689589577, 4560189, Spawn)
	PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_1_1023.mp3", "", "", 0, 0, Spawn)
	PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_2_1023.mp3", "", "", 0, 0, Spawn)
	PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_3_1023.mp3", "", "", 0, 0, Spawn)
	PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_1_1005.mp3", "", "", 0, 0, Spawn)
	PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_2_1005.mp3", "", "", 0, 0, Spawn)
	PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_3_1005.mp3", "", "", 0, 0, Spawn)
--]]

