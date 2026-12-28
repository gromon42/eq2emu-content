--[[
    Script Name    : ItemScripts/StilettosOrders.lua
    Script Purpose : Stiletto's Orders (item 13360), dropped by Stiletto in the Thundering Steppes:
                   : examining it offers "Stiletto's Orders Intercepted" (9006)
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
--]]

local StilettosOrders = 9006

function examined(Item, Player)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Continue reading.", "Page2")
	AddConversationOption(conversation, "[Put the orders away]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "As stated in our previous meeting, this information is not to be shared with anyone.  The sailing vessel, 'The Kedge's Lament', set out to sea with a very peculiar item on board over a decade ago from Freeport.  It seems this ship was hired by a merchant family in Freeport who did not weather the Shattering well and was in dire need of money.")
end

function Page2(Item, Player)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "Continue reading.", "Page3")
	AddConversationOption(conversation, "[Put the orders away]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "Evidently the family sold this object to a mysterious buyer who wished to remain anonymous.  Apparently the buyer wished the item to be delivered to the southern part of Karan.  However, the ship did not return to Freeport and was never heard of again.  This intrigues me greatly.  I want you to find the whereabouts of this ship and learn the fate of this object.")
end

function Page3(Item, Player)
	local conversation = CreateConversation()
	if CanReceiveQuest(Player, StilettosOrders) then
		AddConversationOption(conversation, "I think I'll find this ship myself.", "Offer")
	end
	AddConversationOption(conversation, "[Put the orders away]", "CloseItemConversation")
	StartDialogConversation(conversation, 2, Item, Player, "Look for a small bag made of an exceedingly thin but strong material.  It was important enough that the captain himself would have been in possession of it.  Return to me with this bag and its contents and I will pay you the remaining half of your money.  Your kind has failed me in the past, do not test my capacity to forgive any further, you will not appreciate it.  -- Master T'Lys")
end

function Offer(Item, Player)
	if CanReceiveQuest(Player, StilettosOrders) then
		OfferQuest(nil, Player, StilettosOrders)
	end
	CloseItemConversation(Item, Player)
end
