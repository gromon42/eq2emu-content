--[[
    Script Name    : Quests/Heritage/an_axe_from_the_past.lua
    Script Purpose : Handles the quest, "An Axe from the Past" (classic 2005 Heritage Quest)
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Notes   : Steps 3, 5 and 7 are completed by Obsid Boulderboom's spawn script.
                   : Reload only rebuilds steps; items are handed out in the StepNComplete functions.
                   : Quest timers live in memory (Client::quest_timers), so a relog or zone drops the Skindancer
                   : hour: Reload starts a fresh hour while step 6 is open (progress is kept).

    Zone           : The Thundering Steppes
    Quest Giver    : Cracked Stone Hand Axe (item 5602, examined)
    Preceded by    : Little Tarby Lost (Obsid Boulderboom hands out the axe)
    Followed by    : None
--]]

local OBSID = 2490278
local OCTAGORGON = 2500008
local SKELETON_RACE = 340

local CRACKED_AXE = 5602
local PRISTINE_GRANITE = 2487
local TOMAHAWK_RECIPE = 31763
local DULL_TOMAHAWK = 75947
local SHARPENED_TOMAHAWK = 87629

local SKINDANCER_TIME_LIMIT = 3600
local SKINDANCER_STEP_TEXT = "I need to slay twenty-five Skindancer gnolls within the hour."
local SKINDANCER_TASK_TEXT = "Obsid wants the tomahawk tempered in the blood of the Skindancer gnolls near the Shrine of Decay, and quickly, before the edge loses its bite."

-- Quest flag set while step 6 is back at 0 after the hour ran out. The server never rewrites the saved count of a
-- step that went back to 0, so the old count would come back at the next login; CurrentStep puts it back to 0. The
-- flag clears at the first new kill (a new count gets saved).
local SKINDANCERS_STALE = 1

local function SkindancersStale(Quest)
	return (GetQuestFlags(Quest) & SKINDANCERS_STALE) ~= 0
end

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 25)
	SetQuestRewardStatus(Quest, 37200)

	AddQuestStepHarvest(Quest, 1, "I need to mine ten pieces of granite from wind swept stones.", 10, 20, "The cracked blade of the axe has to be replaced with fresh granite. Wind swept stones in the Thundering Steppes should hold the kind of granite I need.", 1178, 11670, 7838, 11684, 10308)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
	SendMessage(Player, "You decide to restore the old stone hand axe to its former glory.", "yellow")
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
end

-- Step builders: add the next step only (used by both StepNComplete and Reload).

function AddStep2(Quest)
	UpdateQuestStepDescription(Quest, 1, "I found ten pieces of granite and shaped a pristine piece from them.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I gathered enough granite to replace the cracked blade, and found a recipe for a granite tomahawk with it.")

	AddQuestStepCraft(Quest, 2, "I need to craft a dull tomahawk at a forge.", 1, 100, "I should scribe the Granite Tomahawk recipe and, at any forge, combine the pristine piece of granite with the Cracked Stone Hand Axe, a piece of severed ash, a sparkling material and a glimmering coal. The recipe requires a level 9 Artisan.", 1643, DULL_TOMAHAWK)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function AddStep3(Quest)
	UpdateQuestStepDescription(Quest, 2, "I crafted a dull tomahawk.")
	UpdateQuestTaskGroupDescription(Quest, 2, "I forged the granite onto the old haft. The result is a dull tomahawk.")

	AddQuestStep(Quest, 3, "I need to show the dull tomahawk to Obsid Boulderboom.", 1, 100, "Obsid Boulderboom should see what has become of his old axe. He wanders the bluff southwest of Crater Mine.", 11)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function AddStep4(Quest)
	UpdateQuestStepDescription(Quest, 3, "I showed the dull tomahawk to Obsid.")
	UpdateQuestTaskGroupDescription(Quest, 3, "Obsid says the blade is too dull to be of any use. The bones of the restless dead will hone it.")

	AddQuestStepKillByRace(Quest, 4, "I need to sharpen the tomahawk on the bones of one hundred skeletons.", 100, 100, "Obsid told me to sharpen the dull tomahawk on the bones of the undead. One hundred skeletons should give it a proper edge.", 611, SKELETON_RACE)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function AddStep5(Quest)
	UpdateQuestStepDescription(Quest, 4, "I slew one hundred skeletons.")
	UpdateQuestTaskGroupDescription(Quest, 4, "The bones of one hundred skeletons have honed the tomahawk to a fine edge.")

	AddQuestStep(Quest, 5, "I need to show the sharpened tomahawk to Obsid Boulderboom.", 1, 100, "I should show Obsid Boulderboom the sharpened granite tomahawk.", 11)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function AddStep6(Quest)
	UpdateQuestStepDescription(Quest, 5, "I showed the sharpened tomahawk to Obsid.")
	UpdateQuestTaskGroupDescription(Quest, 5, "Obsid was pleased with the edge, but a sharp blade is nothing until it has been tempered.")

	AddQuestStepKill(Quest, 6, SKINDANCER_STEP_TEXT, 25, 100, SKINDANCER_TASK_TEXT, 611, 2490094, 2490096, 2490097, 2490100, 2490883)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
	AddQuestStepProgressAction(Quest, 6, "Step6Progress")
end

function AddStep7(Quest)
	UpdateQuestStepDescription(Quest, 6, "I slew twenty-five Skindancer gnolls in time.")
	UpdateQuestTaskGroupDescription(Quest, 6, "The tomahawk has been tempered in the blood of the Skindancers.")

	AddQuestStep(Quest, 7, "I need to return to Obsid Boulderboom.", 1, 100, "I should return to Obsid Boulderboom and show him the tempered tomahawk.", 11)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function AddStep8(Quest)
	UpdateQuestStepDescription(Quest, 7, "I returned to Obsid.")
	UpdateQuestTaskGroupDescription(Quest, 7, "Obsid says only one thing will give the stone its old polish: the ink of the great octopus of the Cove of Decay.")

	AddQuestStepKill(Quest, 8, "I need to slay the Octagorgon for its ink.", 1, 100, "The Octagorgon lurks in the waters of the Cove of Decay, reached from the beach on the southern shore of the Thundering Steppes. Its ink will polish the tomahawk.", 611, OCTAGORGON)
	AddQuestStepCompleteAction(Quest, 8, "QuestComplete")
end

-- Step completion: hand out items, then build the next step.

function Step1Complete(Quest, QuestGiver, Player)
	SummonItem(Player, PRISTINE_GRANITE, 1)
	SummonItem(Player, TOMAHAWK_RECIPE, 1)
	SendMessage(Player, "You shape the best of the granite into a pristine piece. Tucked in among the stones you find a recipe for a granite tomahawk.", "yellow")
	AddStep2(Quest)
end

function Step2Complete(Quest, QuestGiver, Player)
	AddStep3(Quest)
end

function Step3Complete(Quest, QuestGiver, Player)
	AddStep4(Quest)
end

function Step4Complete(Quest, QuestGiver, Player)
	if HasItem(Player, DULL_TOMAHAWK, 1) then
		RemoveItem(Player, DULL_TOMAHAWK, 1)
	end
	SummonItem(Player, SHARPENED_TOMAHAWK, 1)
	SendMessage(Player, "The bones of the dead have honed your tomahawk to a fine edge.", "yellow")
	AddStep5(Quest)
end

function Step5Complete(Quest, QuestGiver, Player)
	AddStep6(Quest)
	SetQuestTimer(Quest, Player, 6, SKINDANCER_TIME_LIMIT, "SkindancerTimeout")
	SendMessage(Player, "You have one hour to slay twenty-five Skindancer gnolls.", "yellow")
end

-- The hour ran out: the count starts over with a fresh hour.
function SkindancerTimeout(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	if QuestStepIsComplete(Player, 9002, 6) then
		return
	end
	ResetQuestStep(Quest, 6, SKINDANCER_STEP_TEXT, SKINDANCER_TASK_TEXT)
	SetQuestFlags(Quest, GetQuestFlags(Quest) | SKINDANCERS_STALE)
	SetQuestTimer(Quest, Player, 6, SKINDANCER_TIME_LIMIT, "SkindancerTimeout")
	SendMessage(Player, "The tomahawk's edge has cooled. You must slay twenty-five Skindancer gnolls within the hour, starting over now.", "red")
end

function Step6Progress(Quest, QuestGiver, Player)
	if SkindancersStale(Quest) then
		SetQuestFlags(Quest, GetQuestFlags(Quest) & ~SKINDANCERS_STALE)
	end
end

function Step6Complete(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	AddStep7(Quest)
end

function Step7Complete(Quest, QuestGiver, Player)
	AddStep8(Quest)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I slew the Octagorgon and polished the tomahawk with its ink.")
	UpdateQuestTaskGroupDescription(Quest, 8, "I polished the tomahawk with the Octagorgon's ink.")

	if HasItem(Player, SHARPENED_TOMAHAWK, 1) then
		RemoveItem(Player, SHARPENED_TOMAHAWK, 1)
	end
	if HasItem(Player, CRACKED_AXE, 1) then
		RemoveItem(Player, CRACKED_AXE, 1)
	end

	UpdateQuestDescription(Quest, "I restored the axe Obsid Boulderboom gave me for saving Tarby. A new granite blade, honed on the bones of the dead, tempered in the blood of the Skindancers and polished with the ink of the Octagorgon: the old stone axe is now a Polished Granite Tomahawk.")
	GiveQuestReward(Quest, Player)
end

-- after the reloads at login: a count the hour had reset comes back from the save, put it back to 0
function CurrentStep(Quest, QuestGiver, Player, Step)
	if SkindancersStale(Quest) and not QuestStepIsComplete(Player, 9002, 6) and GetQuestStepProgress(Player, 9002, 6) > 0 then
		ResetQuestStep(Quest, 6, SKINDANCER_STEP_TEXT, SKINDANCER_TASK_TEXT)
	end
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
		-- Reload runs for each completed step in step order: Reload(6) cancels this if step 6 is done too
		SetQuestTimer(Quest, Player, 6, SKINDANCER_TIME_LIMIT, "SkindancerTimeout")
	elseif Step == 6 then
		SetQuestTimerComplete(Quest, Player)
		AddStep7(Quest)
	elseif Step == 7 then
		AddStep8(Quest)
	end
end
