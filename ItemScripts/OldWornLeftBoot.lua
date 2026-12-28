--[[
    Script Name    : ItemScripts/OldWornLeftBoot.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Old Worn Left Boot (10154). Examining it completes step 4 of "Saving Soles" (9017).
--]]

local SavingSoles = 9017

function examined(Item, Player)
	local conversation = CreateConversation()

	if HasQuest(Player, SavingSoles) and GetQuestStep(Player, SavingSoles) == 4 then
		AddConversationOption(conversation, "Look inside the boot.", "LookInside")
	end
	AddConversationOption(conversation, "Put the boot away.", "CloseItemConversation")

	StartDialogConversation(conversation, 2, Item, Player, "A battered old boot, far too fine for a goblin. Under the soot, the leather shimmers faintly gold, and it is still warm to the touch.")
end

function LookInside(Item, Player)
	CloseItemConversation(Item, Player)

	if HasQuest(Player, SavingSoles) and GetQuestStep(Player, SavingSoles) == 4 then
		SetStepComplete(Player, SavingSoles, 4)
		SendMessage(Player, "Burned into the inner sole are tiny flowing letters: \"Made for the Lords of Flame by Tazgar.\" Only an efreeti could have made this boot.")
	end
end
