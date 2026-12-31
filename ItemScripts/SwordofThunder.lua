--[[
    Script Name    : ItemScripts/SwordofThunder.lua
    Script Purpose : Sword of Thunder (item 13637), dropped in Stormhold: examining it lets Berik speak, offers
                   : "Berik's Revenge" (9313) and completes its "examine the sword" steps (2 and 6).
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
--]]

local BeriksRevenge = 9313
local UNDEAD_SLAIN = 2
local MAKERS_SLAIN = 6

function examined(Item, Player)
	local conversation = CreateConversation()

	if HasQuest(Player, BeriksRevenge) then
		local step = GetQuestStep(Player, BeriksRevenge)
		if step == UNDEAD_SLAIN then
			AddConversationOption(conversation, "Who must die?", "CloseItemConversation")
			StartDialogConversation(conversation, 2, Item, Player, "\"One hundred! I felt every one of them. But it is not enough. Those who made me must pay: Defiled Lord Byron, who ordered me forged; Blacksmith Brigg, who forged me; and Battlepriest Alexandria, who blessed me. Their undeath is an insult to my purpose. End them.\"")
			SetStepComplete(Player, BeriksRevenge, UNDEAD_SLAIN)
		elseif step == MAKERS_SLAIN then
			AddConversationOption(conversation, "Rest, Berik.", "CloseItemConversation")
			StartDialogConversation(conversation, 2, Item, Player, "\"It is done. Those who made me are dust, and I am the blade I was meant to be. Carry me, and we will hunt the dead together.\"")
			SetStepComplete(Player, BeriksRevenge, MAKERS_SLAIN)
		else
			AddConversationOption(conversation, "[Put the sword away]", "CloseItemConversation")
			StartDialogConversation(conversation, 2, Item, Player, "\"Why do you stop? The dead still walk. Go!\"")
		end
		return
	end

	if HasCompletedQuest(Player, BeriksRevenge) then
		AddConversationOption(conversation, "[Put the sword away]", "CloseItemConversation")
		StartDialogConversation(conversation, 2, Item, Player, "An old sword of the Knights of Thunder. Whatever spoke through it has found its rest in another blade.")
		return
	end

	if CanReceiveQuest(Player, BeriksRevenge) then
		AddConversationOption(conversation, "Who are you?", "Berik")
	end
	AddConversationOption(conversation, "[Put the sword away]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "The sword hums in your grasp. A voice, faint and angry, speaks from the blade: \"You! You can hear me. Finally!\"")
end

function Berik(Item, Player)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "I will help you.", "Offer")
	AddConversationOption(conversation, "[Put the sword away]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "\"I am Berik, a Knight of Thunder. I gave my life to the eradication of the undead, and now my brothers are the undead, and I am trapped in this blade. Wield me against them. One hundred of them, to begin with.\"")
end

function Offer(Item, Player)
	if CanReceiveQuest(Player, BeriksRevenge) then
		OfferQuest(nil, Player, BeriksRevenge)
	end
	CloseItemConversation(Item, Player)
end
