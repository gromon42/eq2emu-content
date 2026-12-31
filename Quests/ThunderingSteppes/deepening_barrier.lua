--[[
	Script Name		:	Quests/ThunderingSteppes/deepening_barrier.lua
	Script Purpose	:	Handles the quest "Deepening Barrier"
	Script Author	:	Eternal Pigs (classic 2006 version)
	Script Date		:	2026.12.30
	Script Notes	:	Started by examining "wooden plank" (item 15526), a drop from the writhers and beetles of the
					:	Thundering Steppes. Gnoll sweat glands are a random update from any gnoll of the zone.

	Zone			:	Thundering Steppes
	Quest Giver		:	wooden plank (15526)
	Preceded by		:	None
	Followed by		:	None
--]]

local GNOLL_RACE = 298
local STEELHOOF_MYSTIC = 2490068
local PLANK = 15526

function Init(Quest)
	SetQuestPrereqLevel(Quest, 15)
	AddQuestStepKillByRace(Quest, 1, "I need to collect ten gnoll sweat glands.", 10, 25, "The plank looks like part of a shield. Gnoll sweat, mystic paint and an old blessing could make it a barrier again.", 155, GNOLL_RACE)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I collected ten gnoll sweat glands.")

	AddQuestStepKill(Quest, 2, "I need to get mystic paint from a Steelhoof mystic.", 1, 100, "The Steelhoof centaurs of the Shattered Gully and the Crested Lowlands carry mystic paint.", 155, STEELHOOF_MYSTIC)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I took mystic paint from a Steelhoof mystic.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I treated the plank with gnoll sweat and painted it with mystic paint.")

	AddQuestStepLocation(Quest, 3, "I need to bless the armor at the Valley of the Ancients.", 20, "The Valley of the Ancients, near 714, -29, 616, is the place to bless the armor.", 11, 714, -29, 616)
	AddQuestStepCompleteAction(Quest, 3, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I blessed the armor at the Valley of the Ancients.")
	UpdateQuestTaskGroupDescription(Quest, 2, "The blessing turned the old plank into the Deepening Barrier.")
	UpdateQuestDescription(Quest, "With gnoll sweat, Steelhoof mystic paint and a blessing at the Valley of the Ancients, the old wooden plank became a sturdy pair of shoulder guards: the Deepening Barrier.")

	if HasItem(Player, PLANK) then
		RemoveItem(Player, PLANK, 1)
	end
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		Step1Complete(Quest, QuestGiver, Player)
	elseif Step == 2 then
		Step2Complete(Quest, QuestGiver, Player)
	elseif Step == 3 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
