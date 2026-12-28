--[[
	Script Name		:	Quests/Heritage/the_bone_bladed_claymore.lua
	Script Purpose	:	Handles the Heritage Quest "The Bone Bladed Claymore" (2005 version)
	Script Author	:	Eternal Pigs
	Script Date		:	2026.12.12

	Zone			:	Stormhold
	Quest Giver		:	Inert Bone Bladed Claymore (item 83245), from "grab the sword" in Stormhold
	Preceded by		:	None
	Followed by		:	None

	The reward is picked on the final examine of the sword: the item script stores the choice in the
	player temp variable "hq9014_reward" and QuestComplete adds that item to the reward.
--]]

local TheBoneBladedClaymore = 9014

local OPOLLA = 99004010
local REDAK = 99004011
local GYNOK_MOLTAR = 99004012

local INERT_CLAYMORE = 83245
local BONE_BLADED_CLAYMORE = 72472
local ELECTRIFIED_CLAYMORE = 76134

-- race 275 (sentient) is the base type of every sentient race; 340 and 343 add skeletons and zombies
local SENTIENT = 275
local SKELETON = 340
local ZOMBIE = 343

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)

	AddQuestStepKill(Quest, 1, "I need to slay Opolla in Blackburrow.", 1, 100, "The sword whispered of a gnoll named Opolla who hides in the depths of Blackburrow. Opolla must die.", 611, OPOLLA)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
	SendMessage(Player, "The sword hums against your palm. In your mind you hear a single name, spoken with hate: Opolla.", "yellow")
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	SetTempVariable(Player, "hq9014_reward", nil)
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I slew Opolla.")
	UpdateQuestTaskGroupDescription(Quest, 1, "Opolla is dead. The sword feels different in my hands.")
	UpdateQuestZone(Quest, "Stormhold")

	AddQuestStep(Quest, 2, "I should examine the Inert Bone Bladed Claymore.", 1, 100, "The sword feels different now that Opolla is dead. I should examine it.", 11)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I examined the sword.")
	UpdateQuestTaskGroupDescription(Quest, 2, "The sword showed me a troll named Redak who haunts the chapel of Stormhold.")

	AddQuestStepKill(Quest, 3, "I need to slay Redak in the chapel of Stormhold.", 1, 100, "The sword showed me a troll named Redak who haunts the chapel of Stormhold. I must slay him.", 611, REDAK)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I slew Redak.")
	UpdateQuestTaskGroupDescription(Quest, 3, "Redak is dead.")

	AddQuestStep(Quest, 4, "I should examine the Inert Bone Bladed Claymore.", 1, 100, "Redak is dead. I should examine the sword again.", 11)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I examined the sword.")
	UpdateQuestTaskGroupDescription(Quest, 4, "The hilt of the sword is cracked. It must be re-forged with ebon at the Underfoot Forge in Runnyeye.")
	UpdateQuestZone(Quest, "Runnyeye")

	AddQuestStep(Quest, 5, "I need to re-forge the hilt of the sword at the Underfoot Forge in Runnyeye.", 1, 100, "The hilt of the sword is cracked. I need to bring some ebon (an ebon cluster, a bent ebon disk or a shaped ebon coin) to the Underfoot Forge in Runnyeye and re-forge the hilt.", 1176)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function Step5Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I re-forged the hilt at the Underfoot Forge.")
	UpdateQuestTaskGroupDescription(Quest, 5, "The hilt of the sword has been re-forged with ebon.")

	AddQuestStep(Quest, 6, "I should examine the Inert Bone Bladed Claymore.", 1, 100, "The hilt has been re-forged. I should examine the sword again.", 11)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function Step6Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 6, "I examined the sword.")
	UpdateQuestTaskGroupDescription(Quest, 6, "The sword thirsts for blood. It must taste the blood of a thousand foes before it will awaken.")
	UpdateQuestZone(Quest, "Multiple Zones")

	AddQuestStepKillByRace(Quest, 7, "I need to slay sentient creatures with the sword.", 1000, 100, "The sword must taste the blood of a thousand sentient creatures before it will awaken.", 611, SENTIENT, SKELETON, ZOMBIE)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function Step7Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I slew a thousand sentient creatures.")
	UpdateQuestTaskGroupDescription(Quest, 7, "The sword has tasted the blood of a thousand foes.")

	AddQuestStep(Quest, 8, "I should examine the Inert Bone Bladed Claymore.", 1, 100, "The sword is sated. I should examine it again.", 11)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function Step8Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I examined the sword.")
	UpdateQuestTaskGroupDescription(Quest, 8, "The sword's previous owner, Gynok Moltar, still lingers where the sword once rested in Stormhold. He must be destroyed.")
	UpdateQuestZone(Quest, "Stormhold")

	AddQuestStepKill(Quest, 9, "I need to destroy Gynok Moltar in Stormhold.", 1, 100, "The spirit of Gynok Moltar, the sword's previous owner, lingers where the sword once rested in Stormhold. I should grab the sword's old resting place to call him out and destroy him.", 611, GYNOK_MOLTAR)
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
end

function Step9Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I destroyed Gynok Moltar.")
	UpdateQuestTaskGroupDescription(Quest, 9, "Gynok Moltar is destroyed and the sword is mine.")

	AddQuestStep(Quest, 10, "I should examine the Inert Bone Bladed Claymore.", 1, 100, "With Gynok Moltar destroyed, the sword is finally mine. I should examine it one last time.", 11)
	AddQuestStepCompleteAction(Quest, 10, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 10, "I awakened the Bone Bladed Claymore.")
	UpdateQuestTaskGroupDescription(Quest, 10, "The Bone Bladed Claymore has awakened.")

	local reward = BONE_BLADED_CLAYMORE
	if GetTempVariable(Player, "hq9014_reward") == tostring(ELECTRIFIED_CLAYMORE) then
		reward = ELECTRIFIED_CLAYMORE
	end
	SetTempVariable(Player, "hq9014_reward", nil)

	if HasItem(Player, INERT_CLAYMORE) then
		RemoveItem(Player, INERT_CLAYMORE)
	end

	AddQuestRewardItem(Quest, reward)

	UpdateQuestDescription(Quest, "I avenged the Bone Bladed Claymore on Opolla and Redak, re-forged its hilt at the Underfoot Forge, fed it the blood of a thousand foes and destroyed its previous owner, Gynok Moltar. The sword has finally awakened.")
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
		Step5Complete(Quest, QuestGiver, Player)
	elseif Step == 6 then
		Step6Complete(Quest, QuestGiver, Player)
	elseif Step == 7 then
		Step7Complete(Quest, QuestGiver, Player)
	elseif Step == 8 then
		Step8Complete(Quest, QuestGiver, Player)
	elseif Step == 9 then
		Step9Complete(Quest, QuestGiver, Player)
	end
end
