--[[
    Script Name    : Quests/Heritage/the_teachings_of_yoru.lua
    Script Purpose : Heritage Quest "The Teachings of Yoru" (2005 version)
    Zone           : Antonica
    Quest Giver    : Yoru the Old (120168), Windstalker Village
    Reward         : Flowing Black Silk Sash (152633) and XP from quest_details, 54,400 status (set in Init:
                   : quest_details has no status subtype)

    Steps
      1      harvest 10 severed maple from wind felled trees
      2      return to Yoru
      3      craft a Sunfish Casserole (level 9 provisioner recipe)
      4      bring it to Yoru
      5      fill a flask at the ale keg in Frontier Farm (15 minutes, timer started by Yoru)
      6      bring the ale back to Yoru (15 minutes, timer started by the keg)
      7      meditate with Yoru and defeat the four highwaymen who come
      8      speak with Yoru
      9      speak with Cythan in the Feerrott
      10     defeat Cythan's ten spirit monks within 5 minutes (timer started by Cythan)
      11     speak with Cythan
      12-15  defeat the four spirits: Borbin the Prevailer (Rivervale), Oodan the Tranquil (Enchanted Lands),
             Brother Raster (Zek), Sartar the Unrivaled (the Feerrott)
      16     return to Cythan, who becomes Cythan the Last: defeat him
      17     speak with Cythan
      18     search the rock behind Cythan

    The timers live only while the player stays in the zone (server quest timers are not saved). When the
    player logs in or zones in the middle of a timed step, CurrentStep puts that step back to its start.
--]]

local QUEST_ID = 9016
local YORU = 120168
local CYTHAN = 1210149
local CYTHAN_RETURNED = 99003124
local CYTHAN_THE_LAST = 99003123
local HIGHWAYMAN = 99003101
local SEVERED_MAPLE = 12101
local SUNFISH_CASSEROLE = { 37295, 37294, 36048 }
local MONKS = { 99003111, 99003112, 99003113, 99003114 }
local BORBIN = 2390232
local OODAN = 390524
local RASTER = 99003121
local SARTAR = 99003122

local FLASK_TG = "Yoru wants a flask of Addson's ale from the keg at Frontier Farm, and he wants it quickly."
local FLASK_STEP5 = "Fill a flask with ale at the keg in Frontier Farm. I have 15 minutes."
local FLASK_STEP6 = "Bring the ale to Yoru the Old before it goes flat. I have 15 minutes."
local TRIAL_TG = "Cythan wants to see what I have learned. His spirit monks will test me."
local TRIAL_STEP10 = "Defeat Cythan's ten spirit monks, one after another, within five minutes."

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 40)
	AddQuestPrereqTradeskillLevel(Quest, 9)
	SetQuestRewardStatus(Quest, 54400)

	AddQuestStepHarvest(Quest, 1, "Harvest ten pieces of severed maple from the wind felled trees of Antonica.", 10, 100, "Yoru the Old needs firewood to last him the winter.", 824, SEVERED_MAPLE)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I gathered the firewood.")
	AddQuestStepChat(Quest, 2, "Return to Yoru the Old in Windstalker Village.", 1, "Yoru the Old needs firewood to last him the winter.", 11, YORU)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I gave Yoru his firewood.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I gathered enough firewood to last Yoru the winter.")

	AddQuestStepCraft(Quest, 3, "Cook a Sunfish Casserole.", 1, 100, "Yoru is hungry. He wants a Sunfish Casserole, cooked by my own hands.", 303, SUNFISH_CASSEROLE[1], SUNFISH_CASSEROLE[2], SUNFISH_CASSEROLE[3])
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I cooked a Sunfish Casserole.")
	AddQuestStepChat(Quest, 4, "Bring the Sunfish Casserole to Yoru the Old.", 1, "Yoru is hungry. He wants a Sunfish Casserole, cooked by my own hands.", 303, YORU)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I brought Yoru his casserole.")
	UpdateQuestTaskGroupDescription(Quest, 2, "I cooked Yoru a Sunfish Casserole.")

	AddQuestStep(Quest, 5, FLASK_STEP5, 1, 100, FLASK_TG, 260)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function Step5Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I filled the flask with Addson's ale.")
	AddQuestStepChat(Quest, 6, FLASK_STEP6, 1, FLASK_TG, 260, YORU)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function Step6Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 6, "I brought Yoru his ale in time.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I fetched Yoru a flask of ale from Frontier Farm in time.")

	AddQuestStepKill(Quest, 7, "Meditate with Yoru the Old and defeat the highwaymen who come.", 4, 100, "Yoru wants me to meditate with him.", 611, HIGHWAYMAN)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function Step7Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I defeated the highwaymen.")
	AddQuestStepChat(Quest, 8, "Speak with Yoru the Old.", 1, "Yoru wants me to meditate with him.", 11, YORU)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function Step8Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I spoke with Yoru.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Even under attack, I kept my calm. Yoru has nothing left to teach me.")

	AddQuestStepChat(Quest, 9, "Speak with Cythan near the Hand of Sacrifice in the Feerrott.", 1, "Yoru sent me to his old student Cythan, in the Feerrott.", 11, CYTHAN, CYTHAN_RETURNED)
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
end

function Step9Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I spoke with Cythan.")
	UpdateQuestTaskGroupDescription(Quest, 5, "I found Cythan in the Feerrott.")

	-- completed by the monk chain (SpawnScripts/Feerrott/aspiritmonk.lua) when the tenth monk falls in time
	AddQuestStep(Quest, 10, TRIAL_STEP10, 1, 100, TRIAL_TG, 611)
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
end

function Step10Complete(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	SetTempVariable(Player, "yoru_trial", nil)
	UpdateQuestStepDescription(Quest, 10, "I defeated Cythan's spirit monks in time.")
	AddQuestStepChat(Quest, 11, "Speak with Cythan.", 1, TRIAL_TG, 11, CYTHAN, CYTHAN_RETURNED)
	AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
end

function Step11Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 11, "I spoke with Cythan.")
	UpdateQuestTaskGroupDescription(Quest, 6, "I passed Cythan's trial.")

	local group = "The spirits of four of Cythan's brothers cannot rest. I must defeat them to set them free."
	AddQuestStepKill(Quest, 12, "Speak with Burdop in Rivervale and defeat Borbin the Prevailer.", 1, 100, group, 611, BORBIN)
	AddQuestStepKill(Quest, 13, "Speak with Lo'volonus in the Enchanted Lands and defeat Oodan the Tranquil.", 1, 100, group, 611, OODAN)
	AddQuestStepKill(Quest, 14, "Speak with Zan Filis atop Deathfist Lookout in Zek and defeat Brother Raster.", 1, 100, group, 611, RASTER)
	AddQuestStepKill(Quest, 15, "Speak with Tarnis near the Temple of Cazic-Thule in the Feerrott and defeat Sartar the Unrivaled.", 1, 100, group, 611, SARTAR)
	AddQuestStepCompleteAction(Quest, 12, "Step12Complete")
	AddQuestStepCompleteAction(Quest, 13, "Step13Complete")
	AddQuestStepCompleteAction(Quest, 14, "Step14Complete")
	AddQuestStepCompleteAction(Quest, 15, "Step15Complete")
end

function Step12Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 12, "I set Borbin the Prevailer free.")
	CheckSpirits(Quest, QuestGiver, Player)
end

function Step13Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 13, "I set Oodan the Tranquil free.")
	CheckSpirits(Quest, QuestGiver, Player)
end

function Step14Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 14, "I set Brother Raster free.")
	CheckSpirits(Quest, QuestGiver, Player)
end

function Step15Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 15, "I set Sartar the Unrivaled free.")
	CheckSpirits(Quest, QuestGiver, Player)
end

function CheckSpirits(Quest, QuestGiver, Player)
	for step = 12, 15 do
		if not QuestStepIsComplete(Player, QUEST_ID, step) then
			return
		end
	end
	UpdateQuestTaskGroupDescription(Quest, 7, "I set the four spirits free.")
	AddQuestStepKill(Quest, 16, "Return to Cythan in the Feerrott.", 1, 100, "I should tell Cythan that his brothers are at rest.", 11, CYTHAN_THE_LAST)
	AddQuestStepCompleteAction(Quest, 16, "Step16Complete")
end

function Step16Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 16, "I defeated Cythan the Last.")
	UpdateQuestTaskGroupDescription(Quest, 8, "Cythan, the last of his order, fought me as his brothers had.")
	AddQuestStepChat(Quest, 17, "Speak with Cythan.", 1, "Cythan was the last of his order. He wanted to be set free as well.", 11, CYTHAN, CYTHAN_RETURNED)
	AddQuestStepCompleteAction(Quest, 17, "Step17Complete")
end

function Step17Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 17, "I spoke with Cythan.")
	AddQuestStep(Quest, 18, "Search the rock behind Cythan.", 1, 100, "Cythan was the last of his order. He wanted to be set free as well.", 2129)
	AddQuestStepCompleteAction(Quest, 18, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 18, "I found the sash Cythan left for me.")
	UpdateQuestTaskGroupDescription(Quest, 9, "Cythan is at peace, and the teachings of Yoru live on through me.")
	UpdateQuestDescription(Quest, "Yoru the Old taught me patience, discipline and calm, then sent me to his old student Cythan. I laid the restless spirits of Cythan's brothers to rest, and finally Cythan himself. Beneath the rock behind him I found a flowing black silk sash.")
	GiveQuestReward(Quest, Player)
end

-- Timed steps: called by the quest timers (SetQuestTimer from Yoru, the keg and Cythan).
-- No step is ever put back: the server never rewrites a saved step that went back to 0 (it would come back at the
-- next login). A running flask or trial lives in the player's temp variables instead (yoru_flask, yoru_flask_full,
-- yoru_trial), which a relog or a zone change clears like the quest timer itself.

function FlaskFailed(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	SetTempVariable(Player, "yoru_flask", nil)
	SetTempVariable(Player, "yoru_flask_full", nil)
	if QuestStepIsComplete(Player, QUEST_ID, 6) then
		return
	end
	SendMessage(Player, "The ale has gone flat. Ask Yoru the Old for another flask.", "red")
	SendPopUpMessage(Player, "The ale has gone flat. Ask Yoru the Old for another flask.", 255, 50, 50)
end

function TrialFailed(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	SetTempVariable(Player, "yoru_trial", nil)
	if QuestStepIsComplete(Player, QUEST_ID, 10) then
		return
	end
	for _, monk_id in ipairs(MONKS) do
		local monk = GetSpawn(Player, monk_id)
		if monk ~= nil then
			Despawn(monk)
		end
	end
	local cythan = GetSpawn(Player, CYTHAN)
	if cythan ~= nil then
		SetTempVariable(cythan, "yoru_trial_index", "0")
	end
	SendMessage(Player, "You were too slow. Speak with Cythan to face his spirit monks again.", "red")
	SendPopUpMessage(Player, "You were too slow. Speak with Cythan to face his spirit monks again.", 255, 50, 50)
end

-- Called at login after the saved progress is loaded. Nothing to undo: a flask or a trial that was running is
-- simply gone with the temp variables, and Yoru or Cythan start a new one.
function CurrentStep(Quest, QuestGiver, Player, Step)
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
	elseif Step == 10 then
		Step10Complete(Quest, QuestGiver, Player)
	elseif Step == 11 then
		Step11Complete(Quest, QuestGiver, Player)
	elseif Step == 12 then
		Step12Complete(Quest, QuestGiver, Player)
	elseif Step == 13 then
		Step13Complete(Quest, QuestGiver, Player)
	elseif Step == 14 then
		Step14Complete(Quest, QuestGiver, Player)
	elseif Step == 15 then
		Step15Complete(Quest, QuestGiver, Player)
	elseif Step == 16 then
		Step16Complete(Quest, QuestGiver, Player)
	elseif Step == 17 then
		Step17Complete(Quest, QuestGiver, Player)
	elseif Step == 18 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
