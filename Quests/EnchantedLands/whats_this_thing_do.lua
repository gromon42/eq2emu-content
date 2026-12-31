--[[
    Script Name    : Quests/EnchantedLands/whats_this_thing_do.lua
    Script Author  : Neveruary (stub), Eternal Pigs
    Script Date    : 2026.12.31
    Script Purpose : "What's This Thing Do?" (5779), level 32, Enchanted Lands. 2005 version (eq2 wiki).
        Zone       : Enchanted Lands
        Quest Giver: Deputy Nettlebrine (390085)
        Preceded by: Surveyor Says
        Followed by: Sanity Check
    Step 1 Nettlebrine hands over An Unusual Object (3829). The parts drop from briarpaw cubs and mischievous
    maidens (quest updates). The 2005 "examine the object" steps between them are left out (no item script).
    Reward: one 2005 weapon per class (eq2 wiki).
--]]

local Nettlebrine = 390085
local BRIARPAW_CUB = 390104
local MAIDEN = 390075
local VERY_MAIDEN = 390065

local function WeaponReward(Player)
	local Class = GetClass(Player)
	if Class >= 15 and Class <= 17 then
		return 76905 -- Feral Runeblade (druids)
	elseif Class >= 11 and Class <= 20 then
		return 76120 -- Edged Obsidian Mace (clerics, shamans)
	elseif Class >= 5 and Class <= 7 then
		return 83715 -- Knuckles (brawlers)
	elseif Class >= 1 and Class <= 10 then
		return 84593 -- Obsidian Edged Shortblade (warriors, crusaders)
	elseif Class >= 21 and Class <= 30 then
		return 76382 -- Enchanted Jambiya of the Mist (mages)
	end
	return 76386 -- Enchanted Sai (scouts)
end

function Init(Quest)
	AddQuestStepChat(Quest, 1, "I need to speak with Deputy Nettlebrine again.", 1, "Deputy Nettlebrine has something he wants me to look at.", 11, Nettlebrine)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "Deputy Nettlebrine gave me an unusual object.")
	AddQuestStepKill(Quest, 2, "I need to find the missing pieces of the unusual object.", 3, 40, "The unusual object looks like a broken weapon. Perhaps the briarpaw cubs have the missing pieces.", 11, BRIARPAW_CUB)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I found the missing pieces.")
	AddQuestStepKill(Quest, 3, "I need leather straps to bind the pieces together.", 5, 50, "The pieces fit together, but they need binding. The briarpaw cubs should provide some leather straps.", 11, BRIARPAW_CUB)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I gathered the leather straps.")
	AddQuestStepKill(Quest, 4, "I need a magic-based bonding adhesive.", 1, 35, "The straps won't hold without something magical. The mischievous maidens may carry a bonding adhesive.", 11, MAIDEN, VERY_MAIDEN)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I found a magic-based bonding adhesive.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I rebuilt the unusual object. It turned out to be a weapon!")
	AddQuestStepChat(Quest, 5, "I need to show the rebuilt weapon to Deputy Nettlebrine.", 1, "I should show Deputy Nettlebrine what his unusual object really is.", 11, Nettlebrine)
	AddQuestStepCompleteAction(Quest, 5, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I showed Deputy Nettlebrine the rebuilt weapon.")
	UpdateQuestDescription(Quest, "Deputy Nettlebrine's unusual object turned out to be a broken weapon. I rebuilt it, and he let me keep it.")
	RemoveItem(Player, 3829, 1)
	AddQuestRewardItem(Quest, WeaponReward(Player), 1)
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		Step1Complete(Quest, QuestGiver, Player)
	elseif Step == 2 then
		Step2Complete(Quest, QuestGiver, Player)
	elseif Step == 3 then
		Step3Complete(Quest, QuestGiver, Player)
	elseif Step == 4 then
		Step4Complete(Quest, QuestGiver, Player)
	elseif Step == 5 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
