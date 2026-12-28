--[[
	Script Name		:	Quests/Heritage/restoring_ghoulbane.lua
	Script Purpose	:	Handles the Heritage Quest "Restoring Ghoulbane" (2005 version)
	Script Author	:	Eternal Pigs
	Script Date		:	2026.12.12

	Zone			:	North Qeynos
	Quest Giver		:	Toranim Skyblade (2220154)
	Preceded by		:	The Dusty Blue Stone (5509)
	Followed by		:	None
--]]

local RestoringGhoulbane = 9007

local TORANIM_SKYBLADE = 2220154
local THE_SPECTER_OF_IRE = 2010041
local THE_CREATOR = 2560048
local DESCENDANT_OF_THE_TORIG = 3390022
local MALTUS_EVERLING = 1780296

local WEAKENED_GHOULBANE = 90238
local DUSTY_BLUE_STONE = 6631

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)

	AddQuestStep(Quest, 1, "I need to recover Ghoulbane from the Tomb of Valor.", 1, 100, "Toranim Skyblade told me that the Knights of Thunder laid the holy sword Ghoulbane to rest in the tomb of the Stormlords, the Tomb of Valor within Stormhold. I should retrieve it.", 45)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	if HasItem(Player, WEAKENED_GHOULBANE) then
		RemoveItem(Player, WEAKENED_GHOULBANE)
	end
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I recovered Ghoulbane from the Tomb of Valor.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I found Ghoulbane resting within the Tomb of Valor.")
	UpdateQuestZone(Quest, "North Qeynos")

	AddQuestStepChat(Quest, 2, "I should bring Ghoulbane to Toranim Skyblade.", 1, "I should return to Toranim Skyblade at the Temple of Life in North Qeynos so that he can reseal the blue stone into the sword.", 11, TORANIM_SKYBLADE)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I brought Ghoulbane to Toranim Skyblade.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Toranim resealed the adornment into the blade, but the sword is still weak. It must destroy powerful undead to regain its strength.")

	if HasItem(Player, DUSTY_BLUE_STONE) then
		RemoveItem(Player, DUSTY_BLUE_STONE)
	end
	if not HasItem(Player, WEAKENED_GHOULBANE) then
		SummonItem(Player, WEAKENED_GHOULBANE, 1)
	end

	UpdateQuestZone(Quest, "Multiple Zones")
	AddQuestStepKill(Quest, 3, "I need to destroy the Specter of Ire in the Crypt of Betrayal.", 1, 100, "Ghoulbane must destroy three powerful undead to regain its strength.", 611, THE_SPECTER_OF_IRE)
	AddQuestStepKill(Quest, 4, "I need to destroy the Creator in the Ruins of Varsoon.", 1, 100, "Ghoulbane must destroy three powerful undead to regain its strength.", 611, THE_CREATOR)
	AddQuestStepKill(Quest, 5, "I need to destroy the Descendant of the Torig in the Cauldron Hollow.", 1, 100, "Ghoulbane must destroy three powerful undead to regain its strength.", 611, DESCENDANT_OF_THE_TORIG)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I destroyed the Specter of Ire.")
	CheckProgress(Quest, QuestGiver, Player)
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I destroyed the Creator.")
	CheckProgress(Quest, QuestGiver, Player)
end

function Step5Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I destroyed the Descendant of the Torig.")
	CheckProgress(Quest, QuestGiver, Player)
end

function CheckProgress(Quest, QuestGiver, Player)
	if QuestStepIsComplete(Player, RestoringGhoulbane, 3) and QuestStepIsComplete(Player, RestoringGhoulbane, 4) and QuestStepIsComplete(Player, RestoringGhoulbane, 5) and not QuestStepIsComplete(Player, RestoringGhoulbane, 6) then
		UpdateQuestTaskGroupDescription(Quest, 3, "I destroyed the Specter of Ire, the Creator and the Descendant of the Torig. Ghoulbane feels stronger in my hand.")
		UpdateQuestZone(Quest, "North Qeynos")

		AddQuestStepChat(Quest, 6, "I should return to Toranim Skyblade.", 1, "I should tell Toranim Skyblade that Ghoulbane has destroyed the three undead.", 11, TORANIM_SKYBLADE)
		AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
	end
end

function Step6Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 6, "I returned to Toranim Skyblade.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Toranim told me that one evil remains: Lord Everling of Nektropos Castle, master of the castle where Ghoulbane's last bearer fell.")
	UpdateQuestZone(Quest, "Nektropos Castle")

	AddQuestStepKill(Quest, 7, "I need to slay Lord Everling in Nektropos Castle.", 1, 100, "To restore Ghoulbane completely, I must destroy Lord Everling in the depths of Nektropos Castle.", 611, MALTUS_EVERLING)
	AddQuestStepCompleteAction(Quest, 7, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I slew Lord Everling.")
	UpdateQuestTaskGroupDescription(Quest, 5, "With Lord Everling destroyed, Ghoulbane's holy light has returned.")

	if HasItem(Player, WEAKENED_GHOULBANE) then
		RemoveItem(Player, WEAKENED_GHOULBANE)
	end

	UpdateQuestDescription(Quest, "I recovered the holy sword Ghoulbane from the Tomb of Valor and Toranim Skyblade resealed its blessed adornment. By destroying the Specter of Ire, the Creator, the Descendant of the Torig and finally Lord Everling, I restored the blade to its former glory.")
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
	end
end
