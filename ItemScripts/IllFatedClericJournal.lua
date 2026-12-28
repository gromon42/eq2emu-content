--[[
    Script Name    : ItemScripts/IllFatedClericJournal.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Ill-Fated Cleric Journal (8254), dropped by Agony in the Feerrott.
                   : Examining it offers the heritage quest "The Screaming Mace" (9019).
--]]

local THE_SCREAMING_MACE = 9019

function examined(Item, Player)
	if HasQuest(Player, THE_SCREAMING_MACE) or HasCompletedQuest(Player, THE_SCREAMING_MACE) then
		return
	end

	local conversation = CreateConversation()
	if CanReceiveQuest(Player, THE_SCREAMING_MACE) then
		AddConversationOption(conversation, "Finish what the cleric started.", "Offer")
	end
	AddConversationOption(conversation, "[Close the journal]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "The last pages of the journal are stained with blood. \"The Screaming Mace lies beneath the Temple of Cazic-Thule, in the chamber of the Keeper. The way is opened by blood: the blood of the temple's champions, steeped in the Fountain of Fear and poured into the Basin of Bara'Kur. The terror that stalks these woods has found me. Whoever reads this, finish what I could not.\"")
end

function Offer(Item, Player)
	if CanReceiveQuest(Player, THE_SCREAMING_MACE) then
		OfferQuest(nil, Player, THE_SCREAMING_MACE)
	end
	CloseItemConversation(Item, Player)
end
