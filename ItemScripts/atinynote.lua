--[[
    Script Name    : ItemScripts/atinynote.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : a tiny note (2994), found in a crate in the basement of Nektropos Castle.
                   : Examining it offers the heritage quest "A Missing Mask" (9005).
--]]

local A_MISSING_MASK = 9005

function examined(Item, Player)
	if HasQuest(Player, A_MISSING_MASK) or HasCompletedQuest(Player, A_MISSING_MASK) then
		return
	end

	local conversation = CreateConversation()
	if CanReceiveQuest(Player, A_MISSING_MASK) then
		AddConversationOption(conversation, "Follow the tiny footprints.", "Offer")
	end
	AddConversationOption(conversation, "[Put the note away]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "To whom so ever may find this - Please keep this mask away from those who may seek to use it. The power it holds to sway the eyes of others should never escape these walls. - Leelav Yekl")
end

function Offer(Item, Player)
	if CanReceiveQuest(Player, A_MISSING_MASK) then
		OfferQuest(nil, Player, A_MISSING_MASK)
	end
	CloseItemConversation(Item, Player)
end
