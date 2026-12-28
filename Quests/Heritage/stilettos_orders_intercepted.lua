--[[
    Script Name    : Quests/Heritage/stilettos_orders_intercepted.lua
    Script Purpose : Handles the quest, "Stiletto's Orders Intercepted" (classic 2005 Heritage Quest)
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Notes   : Steps completed by spawn scripts:
                   :   2 quest_chest_captains_hand (Cove of Decay), 3 captains_bones (Cove of Decay),
                   :   5 widget_varsoon_book (Ruins of Varsoon), 9 treasure_chest (Chamber of Immortality).
                   : Reload only rebuilds steps; items are handed out in the StepNComplete functions.

    Zone           : The Thundering Steppes
    Quest Giver    : Stiletto's Orders (item 13360), dropped by Stiletto in the Thundering Steppes
    Preceded by    : None
    Followed by    : None
--]]

local StilettosOrders = 9006
local OCTAGORGON = 2500008
local CAPTAIN_ULSSISSARIS = 99002002
local WEAVEMASTER_ESHRAX = 2560037
local VARSOON = 2570000

local ORDERS = 13360
local DIGESTED_HAND = 2361
local SHROUD_RECIPE = 32303
local ENCHANTED_LINEN = 6792
local SHROUD = 20898

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 25)
	SetQuestRewardStatus(Quest, 51150)

	AddQuestStepKill(Quest, 1, "I need to slay the Octagorgon in the Cove of Decay.", 1, 100, "Stiletto's orders speak of the Kedge's Lament, a ship that sailed from Freeport over a decade ago and never returned. Sailors say a wreck lies in the Cove of Decay, guarded by a monstrous octopus, the Octagorgon.", 611, OCTAGORGON)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
	if HasItem(Player, ORDERS, 1) then
		RemoveItem(Player, ORDERS, 1)
		SendMessage(Player, "You tuck Stiletto's orders away in your quest journal.", "yellow")
	end
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

-- Step builders: add the next step only (used by both StepNComplete and Reload).

function AddStep2(Quest)
	UpdateQuestStepDescription(Quest, 1, "I slew the Octagorgon.")
	UpdateQuestTaskGroupDescription(Quest, 1, "The Octagorgon is dead. The wreck of the Kedge's Lament lies on the sea floor beneath where it lurked.")

	AddQuestStep(Quest, 2, "I need to search the wreck on the sea floor for the captain.", 1, 100, "The captain of the Kedge's Lament kept the bag himself. Whatever is left of him may be in the chests scattered on the sea floor beneath the Octagorgon's waters.", 92)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function AddStep3(Quest)
	UpdateQuestStepDescription(Quest, 2, "I found a partially digested hand in the wreck.")
	UpdateQuestTaskGroupDescription(Quest, 2, "All that is left of the captain is a corroded hand. There is a fire pit on the beach where something still smoulders among a pile of bones.")

	AddQuestStep(Quest, 3, "I need to place the hand in the fire pit on the beach.", 1, 100, "A pile of bones lies in a fire pit on the beach of the Cove of Decay. Perhaps the captain's restless remains can be called back with the hand.", 92)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function AddStep4(Quest)
	UpdateQuestStepDescription(Quest, 3, "I placed the hand in the flames.")
	UpdateQuestTaskGroupDescription(Quest, 3, "The flames roared and the captain of the Kedge's Lament rose from the bones.")

	AddQuestStepKill(Quest, 4, "I need to slay Captain Ulssissaris.", 1, 100, "Captain Ulssissaris of the Kedge's Lament has risen from the fire pit. I must put him down and search his remains.", 611, CAPTAIN_ULSSISSARIS)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function AddStep5(Quest)
	UpdateQuestStepDescription(Quest, 4, "I slew Captain Ulssissaris.")
	UpdateQuestTaskGroupDescription(Quest, 4, "The captain carried a torn silk bag, empty. Its thread shimmers with enchantment, much like the work of Varsoon's weavers.")

	AddQuestStep(Quest, 5, "I need to find information about the torn silk bag in the Workshop of the Enchanter.", 1, 100, "The silk bag looks like the work of Varsoon's enchanters. There may be records of it in the Workshop of the Enchanter in the Ruins of Varsoon.", 717)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function AddStep6(Quest)
	UpdateQuestStepDescription(Quest, 5, "I read the enchanter's book.")
	UpdateQuestTaskGroupDescription(Quest, 5, "The enchanter's notes speak of a shroud woven to contain a stone of pure mana, and of the weavemaster who keeps the pattern.")

	AddQuestStepKill(Quest, 6, "I need to slay Weavemaster Esh'rax.", 1, 100, "Weavemaster Esh'rax keeps the pattern for the shroud and the enchanted linen needed to make it. He works in the tailoring room of the Ruins of Varsoon.", 611, WEAVEMASTER_ESHRAX)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function AddStep7(Quest)
	UpdateQuestStepDescription(Quest, 6, "I slew Weavemaster Esh'rax.")
	UpdateQuestTaskGroupDescription(Quest, 6, "I took the Shroud of the Manastone pattern and the Weavemaster's enchanted linen.")

	AddQuestStepCraft(Quest, 7, "I need to craft a Shroud of the Manastone.", 1, 100, "I should scribe the Shroud of the Manastone recipe and, at a sewing table, combine the Enchanted Linen of the Weavemaster with a boiled leather pelt, a glimmering material and a basic filament. The recipe requires a level 9 Artisan.", 401, SHROUD)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function AddStep8(Quest)
	UpdateQuestStepDescription(Quest, 7, "I crafted the Shroud of the Manastone.")
	UpdateQuestTaskGroupDescription(Quest, 7, "I wove a new shroud. Now I need the stone it was made for.")

	AddQuestStepKill(Quest, 8, "I need to slay Varsoon the Undying.", 1, 100, "The stone the Kedge's Lament carried ended up with Varsoon himself. He waits in the Chamber of Immortality, deep in the Ruins of Varsoon.", 611, VARSOON)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function AddStep9(Quest)
	UpdateQuestStepDescription(Quest, 8, "I slew Varsoon the Undying.")
	UpdateQuestTaskGroupDescription(Quest, 8, "Varsoon the Undying is dead.")

	AddQuestStep(Quest, 9, "I need to retrieve the stone from the chest in the side room of the Chamber of Immortality.", 1, 100, "Varsoon kept his treasure in a chest in the small room off the main chamber. I will need the Shroud of the Manastone to hold the stone.", 1175)
	AddQuestStepCompleteAction(Quest, 9, "QuestComplete")
end

-- Step completion.

function Step1Complete(Quest, QuestGiver, Player)
	AddStep2(Quest)
	if HasItem(Player, DIGESTED_HAND, 1) then
		SendMessage(Player, "You still carry the partially digested hand from an earlier visit.", "yellow")
		SetStepComplete(Player, StilettosOrders, 2)
	end
end

function Step2Complete(Quest, QuestGiver, Player)
	AddStep3(Quest)
end

function Step3Complete(Quest, QuestGiver, Player)
	AddStep4(Quest)
end

function Step4Complete(Quest, QuestGiver, Player)
	SendMessage(Player, "Among the captain's remains you find a torn silk bag. It is empty.", "yellow")
	AddStep5(Quest)
end

function Step5Complete(Quest, QuestGiver, Player)
	AddStep6(Quest)
end

function Step6Complete(Quest, QuestGiver, Player)
	SummonItem(Player, SHROUD_RECIPE, 1)
	SummonItem(Player, ENCHANTED_LINEN, 1)
	AddStep7(Quest)
end

function Step7Complete(Quest, QuestGiver, Player)
	AddStep8(Quest)
end

function Step8Complete(Quest, QuestGiver, Player)
	AddStep9(Quest)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I retrieved the Manastone.")
	UpdateQuestTaskGroupDescription(Quest, 9, "I wrapped the Manastone in its shroud.")

	UpdateQuestDescription(Quest, "I intercepted orders meant for the ratonga Stiletto and followed the trail of the Kedge's Lament from the Cove of Decay to the Ruins of Varsoon. The object the ship carried was a Manastone, and it is mine now. Master T'Lys will have to find another errand runner.")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		AddStep2(Quest)
	elseif Step == 2 then
		AddStep3(Quest)
	elseif Step == 3 then
		AddStep4(Quest)
	elseif Step == 4 then
		AddStep5(Quest)
	elseif Step == 5 then
		AddStep6(Quest)
	elseif Step == 6 then
		AddStep7(Quest)
	elseif Step == 7 then
		AddStep8(Quest)
	elseif Step == 8 then
		AddStep9(Quest)
	end
end
