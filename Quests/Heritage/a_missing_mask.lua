--[[
	Script Name		:	Quests/Heritage/a_missing_mask.lua
	Script Purpose	:	Handles the heritage quest "A Missing Mask"
	Script Author	:	Eternal Pigs
	Script Date		:	2026.12.12
	Script Notes	:	2005 version. Billy, the courtyard Billy, Archfiend Ivariai and the fallback spawns are
					:	summoned by ZoneScripts/NektroposCastle.lua when a player on the right step walks in.

	Zone			:	Nektropos Castle
	Quest Giver		:	a tiny note (item 2994), found in a crate in the castle basement
	Preceded by		:	None
	Followed by		:	None
--]]

local QUEST_ID = 9005
local TINY_NOTE = 2994

local BILLY = 99001100
local IVARIAI = 99001102
local SWINE_LORD = 1780204
local NYTH_DOLL = 1780274
local NYTH_DOLL_CRYSTA = 1780203
local MALTUS = 1780296
local MALTUS_FALLBACK = 99001105

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 31)

	AddQuestStepKill(Quest, 1, "I need to find whoever left the tiny footprints in the basement beneath Elise's bedroom.", 1, 100, "I opened a crate which once contained what must have once been a powerful mask. It appears that someone tried to keep the mask hidden by hiding it in a crate, but tiny footsteps lead away from the crate it was stored in.", 611, BILLY)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
	if HasItem(Player, TINY_NOTE, 1) then
		RemoveItem(Player, TINY_NOTE)
	end
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

-- Step 1: Billy in the basement under Elise's bedroom
function Step1Complete(Quest, QuestGiver, Player)
	AfterStep1(Quest)
end

function AfterStep1(Quest)
	UpdateQuestStepDescription(Quest, 1, "I found Billy beneath Elise's bedroom, but he got away.")
	UpdateQuestTaskGroupDescription(Quest, 1, "The footprints belong to a doll named Billy. I struck him down beneath Elise's bedroom, but the little thing pulled itself together and scampered off, giggling.")

	AddQuestStepKill(Quest, 2, "I need to find Billy in the game room.", 1, 100, "Billy ran off toward the game room. He must know what happened to the mask.", 611, BILLY)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

-- Step 2: Billy in the game room
function Step2Complete(Quest, QuestGiver, Player)
	AfterStep2(Quest)
end

function AfterStep2(Quest)
	UpdateQuestStepDescription(Quest, 2, "I found Billy in the game room, but he got away again.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Billy escaped me again in the game room. I heard him giggling on his way to the chapel.")

	AddQuestStepKill(Quest, 3, "I need to find Billy in the chapel.", 1, 100, "Billy fled toward the chapel.", 611, BILLY)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

-- Step 3: Billy in the chapel
function Step3Complete(Quest, QuestGiver, Player)
	AfterStep3(Quest)
end

function AfterStep3(Quest)
	UpdateQuestStepDescription(Quest, 3, "I found Billy in the chapel, and he vanished once more.")
	UpdateQuestTaskGroupDescription(Quest, 3, "Billy cannot be killed for good. Perhaps the castle's library holds something about Lord Everling's dolls.")

	AddQuestStep(Quest, 4, "I need to search the library for information about Billy.", 1, 100, "Lord Everling made the dolls of this castle. His library, and the secret room behind its bookcase, may explain how to deal with Billy.", 1176)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

-- Step 4: the book behind the library bookcase
function Step4Complete(Quest, QuestGiver, Player)
	AfterStep4(Quest)
end

function AfterStep4(Quest)
	UpdateQuestStepDescription(Quest, 4, "I found Lord Everling's notes in the library.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Lord Everling wrote: \"the dolls I need always come to me in the courtyard.\"")

	AddQuestStep(Quest, 5, "I need to find Billy in the courtyard.", 1, 100, "If Lord Everling's notes are right, Billy will come to me in the main courtyard by the entrance.", 11)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

-- Step 5: Billy talks in the courtyard (completed from Billy's dialog)
function Step5Complete(Quest, QuestGiver, Player)
	AfterStep5(Quest)
end

function AfterStep5(Quest)
	UpdateQuestStepDescription(Quest, 5, "I paid Billy to tell me what he knows.")
	UpdateQuestTaskGroupDescription(Quest, 5, "For five gold pieces, Billy told me that the froglok locked in the jail stole the mask.")

	AddQuestStep(Quest, 6, "I need to speak with the froglok ghoul assassin in the jail.", 1, 100, "Billy says a froglok locked in the castle jail took the mask.", 11)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

-- Step 6: the froglok ghoul assassin (completed from his dialog)
function Step6Complete(Quest, QuestGiver, Player)
	AfterStep6(Quest)
end

function AfterStep6(Quest)
	UpdateQuestStepDescription(Quest, 6, "I spoke with the froglok ghoul assassin.")
	UpdateQuestTaskGroupDescription(Quest, 6, "The froglok ghoul assassin wants something that will soothe his tormented soul before he tells me anything more.")

	AddQuestStep(Quest, 7, "I need to read the scroll in the library's secret room.", 1, 100, "The froglok spoke of a ritual written on a scroll in the library's hidden room.", 1176)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

-- Step 7: the scroll, then the three slayings
function Step7Complete(Quest, QuestGiver, Player)
	AfterStep7(Quest)
end

function AfterStep7(Quest)
	UpdateQuestStepDescription(Quest, 7, "I read the scroll in the library's secret room.")
	UpdateQuestTaskGroupDescription(Quest, 7, "The scroll describes a ritual of release: the froglok's soul is bound to the archfiend Ivariai, the Swine Lord and the Nyth dolls.")

	AddQuestStepKill(Quest, 8, "I need to slay Archfiend Ivariai.", 1, 100, "To soothe the froglok's soul I must slay Archfiend Ivariai, the Swine Lord and twenty-one Nyth dolls.", 611, IVARIAI)
	AddQuestStepKill(Quest, 9, "I need to slay the Swine Lord.", 1, 100, "To soothe the froglok's soul I must slay Archfiend Ivariai, the Swine Lord and twenty-one Nyth dolls.", 611, SWINE_LORD)
	AddQuestStepKill(Quest, 10, "I need to destroy twenty-one Nyth dolls.", 21, 100, "To soothe the froglok's soul I must slay Archfiend Ivariai, the Swine Lord and twenty-one Nyth dolls.", 611, NYTH_DOLL, NYTH_DOLL_CRYSTA)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
end

function Step8Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I slew Archfiend Ivariai.")
	CheckRitual(Quest, Player)
end

function Step9Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I slew the Swine Lord.")
	CheckRitual(Quest, Player)
end

function Step10Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 10, "I destroyed twenty-one Nyth dolls.")
	CheckRitual(Quest, Player)
end

function CheckRitual(Quest, Player)
	if not (QuestStepIsComplete(Player, QUEST_ID, 8) and QuestStepIsComplete(Player, QUEST_ID, 9) and QuestStepIsComplete(Player, QUEST_ID, 10)) then
		return
	end

	UpdateQuestTaskGroupDescription(Quest, 8, "I slew Archfiend Ivariai, the Swine Lord and twenty-one Nyth dolls.")

	AddQuestStep(Quest, 11, "I need to return to the froglok ghoul assassin.", 1, 100, "The ritual is done. I should return to the froglok ghoul assassin in the jail.", 11)
	AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
end

-- Step 11: back to the froglok (completed from his dialog)
function Step11Complete(Quest, QuestGiver, Player)
	AfterStep11(Quest)
end

function AfterStep11(Quest)
	UpdateQuestStepDescription(Quest, 11, "I returned to the froglok ghoul assassin.")
	UpdateQuestTaskGroupDescription(Quest, 9, "At peace at last, the froglok told me that Lord Everling took the mask from him and locked it away in his secret laboratory.")

	AddQuestStepKill(Quest, 12, "I need to slay Lord Maltus Everling.", 1, 100, "Lord Everling keeps the mask in his secret laboratory, deep beneath the castle.", 611, MALTUS, MALTUS_FALLBACK)
	AddQuestStepCompleteAction(Quest, 12, "Step12Complete")
end

-- Step 12: Lord Everling
function Step12Complete(Quest, QuestGiver, Player)
	AfterStep12(Quest)
end

function AfterStep12(Quest)
	UpdateQuestStepDescription(Quest, 12, "I slew Lord Maltus Everling.")
	UpdateQuestTaskGroupDescription(Quest, 10, "Lord Everling is dead.")

	AddQuestStep(Quest, 13, "I need to search the chest in Lord Everling's laboratory.", 1, 100, "The mask must be somewhere in Lord Everling's secret laboratory.", 1176)
	AddQuestStepCompleteAction(Quest, 13, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 13, "I found the mask in Lord Everling's chest.")
	UpdateQuestTaskGroupDescription(Quest, 11, "I recovered the Guise of the Deceiver.")
	UpdateQuestDescription(Quest, "I followed a doll named Billy through Nektropos Castle, learned that a froglok assassin had stolen the mask, freed his tormented soul and finally took the mask from Lord Everling's laboratory. The Guise of the Deceiver is mine.")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		AfterStep1(Quest)
	elseif Step == 2 then
		AfterStep2(Quest)
	elseif Step == 3 then
		AfterStep3(Quest)
	elseif Step == 4 then
		AfterStep4(Quest)
	elseif Step == 5 then
		AfterStep5(Quest)
	elseif Step == 6 then
		AfterStep6(Quest)
	elseif Step == 7 then
		AfterStep7(Quest)
	elseif Step == 8 then
		Step8Complete(Quest, QuestGiver, Player)
	elseif Step == 9 then
		Step9Complete(Quest, QuestGiver, Player)
	elseif Step == 10 then
		Step10Complete(Quest, QuestGiver, Player)
	elseif Step == 11 then
		AfterStep11(Quest)
	elseif Step == 12 then
		AfterStep12(Quest)
	end
end
