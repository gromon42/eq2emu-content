--[[
    Script Name    : ItemScripts/CrackedStoneHandAxe.lua
    Script Purpose : Cracked Stone Hand Axe (item 5602): examining it offers "An Axe from the Past"
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
--]]

local AnAxeFromThePast = 9002

function examined(Item, Player)
	local conversation = CreateConversation()

	if HasQuest(Player, AnAxeFromThePast) then
		AddConversationOption(conversation, "[Put the axe away]", "CloseItemConversation")
		StartDialogConversation(conversation, 2, Item, Player, "The new granite will have to be shaped and fitted before this old axe is of any use again.")
		return
	end

	if HasCompletedQuest(Player, AnAxeFromThePast) then
		AddConversationOption(conversation, "[Put the axe away]", "CloseItemConversation")
		StartDialogConversation(conversation, 2, Item, Player, "An old stone hand axe, its blade cracked through. You have already restored one of these to its former glory.")
		return
	end

	if CanReceiveQuest(Player, AnAxeFromThePast) then
		AddConversationOption(conversation, "I think I can restore this axe.", "Offer")
	end
	AddConversationOption(conversation, "[Put the axe away]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "The stone hand axe Obsid gave you for saving his pet bear Tarby is old and its blade is cracked through, but a faint warmth still lingers in the stone. There might be some magic left in it. With a few good stones to replace the cracked blade, it could be returned to its former glory.")
end

function Offer(Item, Player)
	if CanReceiveQuest(Player, AnAxeFromThePast) then
		OfferQuest(nil, Player, AnAxeFromThePast)
	end
	CloseItemConversation(Item, Player)
end
