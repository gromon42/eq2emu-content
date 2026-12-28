--[[
    Script Name    : ItemScripts/GoblinTerritoryMarker.lua
    Script Author  : Dorbin
    Script Date    : 2022.05.29 02:05:51
    Script Purpose : Classic Version of quest examination
                   :
    Heritage Quests: edited copy of the live script. "Claiming the Goblish Tongue" (5568) needs seven studied
                   : markers (13528), but the live script only gave one when the player had none, so the quest
                   : stopped at 1/7. Every study now gives a studied marker. Goblish is required by "Saving Soles"
                   : (9017) and "The Lost Legend of Lavastorm" (9015).
--]]

local LANGUAGE_QUEST = 5568
local MARKER = 7832
local STUDIED_MARKER = 13528

function examined(Item, Player)
	local conversation = CreateConversation()
	if not HasQuest(Player, LANGUAGE_QUEST) or GetQuestStep(Player, LANGUAGE_QUEST) == 1 then
		AddConversationOption(conversation, "Closely inspect the territory marker.", "Study")
	end
	AddConversationOption(conversation, "Hold on to the territory marker for use later", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "This plank looks like it is part of a goblin signpost. There are words on it written both in Norrathian and some other indecipherable script. It seems to be a goblin territory marker. ")
end

function Study(Item, Player)
	CloseItemConversation(Item, Player)
	if not HasQuest(Player, LANGUAGE_QUEST) and not HasCompletedQuest(Player, LANGUAGE_QUEST) then
		OfferQuest(nil, Player, LANGUAGE_QUEST)
		return
	end

	if HasItem(Player, MARKER) then
		RemoveItem(Player, MARKER, 1)
		SummonItem(Player, STUDIED_MARKER)
	end

	local conversation = CreateConversation()
	AddConversationOption(conversation, "Put away the studied marker.", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "With what little of the note appeared in both languages you were able to study it and gain a better understanding of the goblin language.")
end
