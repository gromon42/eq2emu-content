--[[
    Script Name    : Quests/Hallmark/freeport_to_qeynos__conversion.lua
    Script Author  : Dorbin, finished for Eternal Pigs (feedback #85)
    Script Date    : 2023.09.28 08:09:28
    Script Purpose : Freeport to Qeynos - Conversion. No 2006 step text survives: the steps mirror
                   : Qeynos to Freeport - Conversion (four officers of the enemy race, then the mentor).

        Zone       : Hallmark
        Quest Giver: Vishra (Antonica)
        Preceded by: Freeport to Qeynos - Exile
        Followed by: Freeport to Qeynos - Acceptance
--]]

local VISHRA = 120402
local WUOLER = 170085
local FRAXZ = 170056
local GHUROX = 170046
local GRIXX = 170084

local TASKGROUP = "\"There is no peace to be made with the Sabertooths.  Strike down the officers who lead them out of Blackburrow and Qeynos will sleep a little easier.\" - Vishra"

function Init(Quest)
	AddQuestPrereqQuest(Quest, 5891)
	UpdateQuestZone(Quest, "Blackburrow")

	AddQuestStepKill(Quest, 1, "Slay the gnoll Overseer Wuoler", 1, 100, TASKGROUP, 611, WUOLER)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I have slain Overseer Wuoler")

	AddQuestStepKill(Quest, 2, "Slay the gnoll Captain Fraxz", 1, 100, TASKGROUP, 611, FRAXZ)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I have slain Captain Fraxz")

	AddQuestStepKill(Quest, 3, "Slay the gnoll Captain Ghurox", 1, 100, TASKGROUP, 611, GHUROX)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I have slain Captain Ghurox")

	AddQuestStepKill(Quest, 4, "Slay the gnoll High Shaman Grixx", 1, 100, TASKGROUP, 611, GRIXX)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestZone(Quest, "Antonica")
	UpdateQuestStepDescription(Quest, 4, "I have slain High Shaman Grixx")
	UpdateQuestTaskGroupDescription(Quest, 1, "I have killed the gnoll enemies of Qeynos")

	AddQuestStepChat(Quest, 5, "I need to return to Vishra", 1, "The leaders of the Sabertooths lie dead in their own burrow.  It is time I returned to Vishra and told him what I have done.", 11, VISHRA)
	AddQuestStepCompleteAction(Quest, 5, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I have returned to Vishra")
	UpdateQuestTaskGroupDescription(Quest, 2, "I have let Vishra know that the threats to Qeynos have been reduced in number.")

	UpdateQuestDescription(Quest, "I have done what I can to help Qeynos to ward off the threats that wish to destroy the unity of the city.  It will be a never ending fight, but I am willing to do my part, as others have before me.  I can only hope the people of Qeynos will accept me for what I really am.")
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
