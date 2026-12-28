--[[
    Script Name    : SpawnScripts/RuinsVarsoon/widget_varsoon_book.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : widget_varsoon_book (2560154), book on a table just inside the Workshop of the Enchanter.
                   : "Stiletto's Orders Intercepted" (9006) step 5.
--]]

local StilettosOrders = 9006

function spawn(NPC)
	SpawnSet(NPC, "show_command_icon", 1)
	SpawnSet(NPC, "display_hand_icon", 1)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	local conversation = CreateConversation()
	if HasQuest(Spawn, StilettosOrders) and GetQuestStep(Spawn, StilettosOrders) == 5 then
		AddConversationOption(conversation, "Read on.", "ReadOn")
		StartDialogConversation(conversation, 1, NPC, Spawn, "The book is an enchanter's ledger. One entry stands out: 'Shroud for the master's manastone. Woven of enchanted linen on the Weavemaster's own pattern, the only cloth fine enough to contain the stone's power. The first shroud was lost with the ship that carried the stone from Freeport.'")
	else
		AddConversationOption(conversation, "Close the book.", "CloseConversation")
		StartDialogConversation(conversation, 1, NPC, Spawn, "The book is an enchanter's ledger, full of measurements, threads and incantations you cannot make sense of.")
	end
end

function ReadOn(NPC, Spawn)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Close the book.", "CloseConversation")
	StartDialogConversation(conversation, 1, NPC, Spawn, "'Weavemaster Esh'rax keeps the pattern and the last of the enchanted linen in the tailoring room. The stone itself the master keeps close, in his own chamber.' The torn silk bag in your pack matches the description of the lost shroud.")
	if GetQuestStep(Spawn, StilettosOrders) == 5 then
		SetStepComplete(Spawn, StilettosOrders, 5)
	end
end
