--[[
	Script Name		:	Quests/EastFreeport/the_stein_of_moggok_it_can_be_rebuilt.lua
	Script Purpose	:	Handles the quest, "The Stein of Moggok:  It Can Be Rebuilt..." (5975, the copy Rumdum offers)
	Script Author	:	premierio015
	Script Date		:	02.04.2022
	Script Notes	:	2026.12.13 Eternal Pigs: the four pieces can be taken in any order (the lid no longer
					:	adds "speak with Rumdum" early, and the check uses this quest's id, not 5511); Reload
					:	only rebuilds the journal, so a relog on the craft step no longer hands out the Blood
					:	Ruby, the four parts and the recipe again.

	Zone			:	Freeport
	Quest Giver		:	Rumdum
	Preceded by		:	None
	Followed by		:	None
--]]

local TheSteinOfMoggok = 5975
local RUMDUM = 1280030
local RUMDUM_FREEPORT = 5590392
local CLURG = 1210294
local BLOOD_RUBY = 13961
local FOUR_PARTS = 14072
local STEIN_RECIPE = 31562
local STEIN = 54775

function Init(Quest)
	AddQuestStepKill(Quest, 1, "I need to recover the left half of the Stein from the Feerrott Bouncers.", 1, 100, "I need to collect the four pieces of the Stein of Moggok from the Bouncers in the Feerrott.", 11, 1210139)
	AddQuestStepKill(Quest, 2, "I need to recover the right half of the Stein from the Feerrott Bouncers.", 1, 100, "I need to collect the four pieces of the Stein of Moggok from the Bouncers in the Feerrott.", 11, 1210156)
	AddQuestStepKill(Quest, 3, "I need to recover the handle of the Stein from the Feerrott Bouncers.", 1, 100, "I need to collect the four pieces of the Stein of Moggok from the Bouncers in the Feerrott.", 11, 1210148)
	AddQuestStepKill(Quest, 4, "I need to recover the lid of the Stein from the Feerrott Bouncers.", 1, 100, "I need to collect the four pieces of the Stein of Moggok from the Bouncers in the Feerrott.", 11, 1210098)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
	SetQuestRewardStatus(Quest, 44800)
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

-- Journal updates. Reload calls only these, so nothing here gives items.

function PieceFound(Quest, Player, step)
	if step == 1 then
		UpdateQuestStepDescription(Quest, 1, "I got the left half of the Stein from Bouncer Flerb.")
	elseif step == 2 then
		UpdateQuestStepDescription(Quest, 2, "I got the right half of the Stein from Bouncer Fug.")
	elseif step == 3 then
		UpdateQuestStepDescription(Quest, 3, "I got the handle of the Stein from Bouncer Hurd.")
	elseif step == 4 then
		UpdateQuestStepDescription(Quest, 4, "I got the lid of the Stein from Bouncer Prud.")
	end
	if AllPieces(Player) then
		AddStep5(Quest)
	end
end

function AllPieces(Player)
	for step = 1, 4 do
		if not QuestStepIsComplete(Player, TheSteinOfMoggok, step) then
			return false
		end
	end
	return true
end

function AddStep5(Quest)
	UpdateQuestTaskGroupDescription(Quest, 1, "I collected all four pieces of the Stein of Moggok.")
	AddQuestStepChat(Quest, 5, "I should speak with Rumdum.", 1, "I should speak with Rumdum.", 11, RUMDUM, RUMDUM_FREEPORT)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function AddStep6(Quest)
	UpdateQuestStepDescription(Quest, 5, "I spoke with Rumdum.")
	UpdateQuestTaskGroupDescription(Quest, 2, "I spoke with Rumdum.")
	AddQuestStepKill(Quest, 6, "I need to get the Blood Ruby.", 1, 100, "I need to find the resting place of Clurg in the Feerrott and find a Blood Ruby.", 1194, CLURG)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function AddStep7(Quest)
	UpdateQuestStepDescription(Quest, 6, "I got the Blood Ruby from Clurg.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I got the Blood Ruby from Clurg.")
	AddQuestStepChat(Quest, 7, "I should speak with Rumdum.", 1, "I should speak with Rumdum.", 11, RUMDUM, RUMDUM_FREEPORT)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function AddStep8(Quest)
	UpdateQuestStepDescription(Quest, 7, "I spoke with Rumdum.")
	UpdateQuestTaskGroupDescription(Quest, 4, "I spoke with Rumdum.")
	AddQuestStepCraft(Quest, 8, "I need to remake the Stein of Moggok.", 1, 100, "I need to remake the Stein of Moggok using Rumdum's family Recipe.", 11, STEIN)
	AddQuestStepCompleteAction(Quest, 8, "QuestComplete")
end

-- Step completion: the journal update, plus what happens in the world.

function Step1Complete(Quest, QuestGiver, Player)
	PieceFound(Quest, Player, 1)
end

function Step2Complete(Quest, QuestGiver, Player)
	PieceFound(Quest, Player, 2)
end

function Step3Complete(Quest, QuestGiver, Player)
	PieceFound(Quest, Player, 3)
end

function Step4Complete(Quest, QuestGiver, Player)
	PieceFound(Quest, Player, 4)
end

function Step5Complete(Quest, QuestGiver, Player)
	AddStep6(Quest)
end

function Step6Complete(Quest, QuestGiver, Player)
	AddStep7(Quest)
end

function Step7Complete(Quest, QuestGiver, Player)
	AddStep8(Quest)
	GiveQuestItem(Quest, Player, "I spoke with Rumdum.", BLOOD_RUBY, FOUR_PARTS, STEIN_RECIPE)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I remade the Stein of Moggok!")
	UpdateQuestTaskGroupDescription(Quest, 5, "I remade the Stein of Moggok!")
	UpdateQuestDescription(Quest, "I was able to rebuild the Stein of Moggok!  I'll be sure not to mention this to Rumdum...")
	GiveQuestReward(Quest, Player)
end

-- Reload runs once per completed step in ascending order, so step 5 comes back when the last of the four
-- pieces is reached, whatever order they were taken in. A temporary reward not yet accepted at logout is
-- restored by the server itself (character_quest_temporary_rewards).
function Reload(Quest, QuestGiver, Player, Step)
	if Step >= 1 and Step <= 4 then
		PieceFound(Quest, Player, Step)
	elseif Step == 5 then
		AddStep6(Quest)
	elseif Step == 6 then
		AddStep7(Quest)
	elseif Step == 7 then
		AddStep8(Quest)
	end
end
