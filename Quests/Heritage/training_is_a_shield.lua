--[[
	Script Name		:	Quests/Heritage/training_is_a_shield.lua
	Script Purpose	:	Handles the heritage quest "Training is a Shield"
	Script Author	:	Eternal Pigs heritage quests
	Script Date		:	2026.12.12
	Script Notes	:	Classic (2005) heritage quest, level 40, reward Shiny Brass Shield (kite 54557 or buckler 54558).
	                    Trials 1-6 take place in Grozmag's Trial (zone 770), entered through the door at the bottom
	                    of the Deathfist quarry in Zek. Emperor Fyst (99006003) is created by quest 9010's apply.sql.

	Zone			:	Zek, the Orcish Wastes / Grozmag's Trial / Deathfist Citadel
	Quest Giver		:	Grozmag the Trainer (1900171)
	Preceded by		:	None
	Followed by		:	None
--]]

local THIS_QUEST = 9011

-- Grozmag's Trial (zone 770)
local ZEK_BERSERKER = 7700001
local ZEK_DARK_KNIGHT = 7700002
local ZEK_DEFILER = 7700003
local ZEK_PUMMELER = 7700004
local ZEK_WARRIOR = 7700005
local ZEK_DESTROYER = 7700006
local ZEK_WAR_WOLF = 7700007
local ZEK_INQUISITOR = 7700008
local GROZMAGS_CHAMPION = 7700009

-- Deathfist Citadel (zone 35); most citadel spawns exist twice in the database
local DEATHFIST_ZONE = 35
local GOORTZ = { 350019, 350123 }
local KUZBAK = { 350006, 350111 }
local YALLESSUL = { 350025, 350128 }
local KRAZK = 350137
local GLUNTOK = { 350017, 350122 }
local VALTORIS = { 350010, 350115 }
local FYST = 99006003
local FYST_X, FYST_Y, FYST_Z, FYST_HEADING = 0.97, 16.26, 9.96, 0
-- Placement of the existing, non-attackable Fyst (350136) on the Emperor's Terrace.
local TERRACE_FYST_LOCATION = 618516

local RETURN_TEXT = "I need to return to Grozmag the Trainer."

-- One task group per trial: the trial's kills and the return to Grozmag share its text.
local TRIAL1 = "Grozmag's first trial: I must defeat one of his Zek berserkers, then tell Grozmag how it felt."
local TRIAL2 = "Grozmag's second trial: I must defeat a mixture of his Zek berserkers, dark knights and defilers, then tell Grozmag how they performed."
local TRIAL3 = "Grozmag's third trial: I must defeat a Zek pummeler and a Zek warrior."
local TRIAL4 = "Grozmag's fourth trial: I must defeat a mixture of his Zek war wolves and Zek destroyers."
local TRIAL5 = "Grozmag's fifth trial: I must defeat a Zek defiler, a Zek berserker and a Zek war wolf."
local TRIAL6 = "Grozmag's sixth and last trial: I must defeat Grozmag's champion, a Zek inquisitor and two Zek war wolves."
local FYST_TASK = "With his court dead, Emperor Fyst has come down to the Emperor's Terrace of Deathfist Citadel. If he is not there, Infiltrator Stryjin in the SW courtyard tower can draw him out. Once he is dead I must tell Grozmag."
local TRIAL_PLACE = "Grozmag's Trial is behind the door at the bottom of the Deathfist quarry, reached by the mine lift across from Grozmag."

-- Set while Reload replays completed steps at login, so replaying never spawns anything.
local reloading = false

local function SummonFyst(Player)
	if reloading then
		return
	end

	local zone = GetZone(Player)
	if zone == nil or GetZoneID(zone) ~= DEATHFIST_ZONE then
		return
	end

	local fyst = GetSpawn(Player, FYST)
	if fyst ~= nil and IsAlive(fyst) then
		return
	end

	local placeholder = GetSpawnByLocationID(zone, TERRACE_FYST_LOCATION)
	if placeholder ~= nil then
		Despawn(placeholder)
	end

	SpawnMob(zone, FYST, 0, FYST_X, FYST_Y, FYST_Z, FYST_HEADING)
	SendMessage(Player, "Emperor Fyst has come down to the Emperor's Terrace!", "yellow")
end

local function AllComplete(Player, first, last)
	for step = first, last do
		if not QuestStepIsComplete(Player, THIS_QUEST, step) then
			return false
		end
	end
	return true
end

local function AddReturnStep(Quest, step, task)
	AddQuestStep(Quest, step, RETURN_TEXT, 1, 100, task, 11)
	AddQuestStepCompleteAction(Quest, step, "Step" .. step .. "Complete")
end

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 32)

	AddQuestStepKill(Quest, 1, "I need to slay a Zek berserker.", 1, 100, TRIAL1 .. " " .. TRIAL_PLACE, 611, ZEK_BERSERKER)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
	if QuestGiver ~= nil then
		FaceTarget(QuestGiver, Player)
	end
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

-- Trial 1
function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I slew a Zek berserker.")
	AddReturnStep(Quest, 2, TRIAL1 .. " " .. TRIAL_PLACE)
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I returned to Grozmag the Trainer.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I passed Grozmag's first trial.")

	AddQuestStepKill(Quest, 3, "I need to slay four of Grozmag's Zek berserkers, dark knights and defilers.", 4, 100, TRIAL2, 611, ZEK_BERSERKER, ZEK_DARK_KNIGHT, ZEK_DEFILER)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

-- Trial 2
function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I slew four of Grozmag's Zek berserkers, dark knights and defilers.")
	AddReturnStep(Quest, 4, TRIAL2)
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I returned to Grozmag the Trainer.")
	UpdateQuestTaskGroupDescription(Quest, 2, "I passed Grozmag's second trial.")

	local task = TRIAL3
	AddQuestStepKill(Quest, 5, "I need to slay a Zek pummeler.", 1, 100, task, 611, ZEK_PUMMELER)
	AddQuestStepKill(Quest, 6, "I need to slay a Zek warrior.", 1, 100, task, 611, ZEK_WARRIOR)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

-- Trial 3
function Step5Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I slew a Zek pummeler.")
	CheckTrial3(Quest, QuestGiver, Player)
end

function Step6Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 6, "I slew a Zek warrior.")
	CheckTrial3(Quest, QuestGiver, Player)
end

function CheckTrial3(Quest, QuestGiver, Player)
	if not AllComplete(Player, 5, 6) then
		return
	end
	AddReturnStep(Quest, 7, TRIAL3)
end

function Step7Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I returned to Grozmag the Trainer.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I passed Grozmag's third trial.")

	AddQuestStepKill(Quest, 8, "I need to slay four of Grozmag's Zek war wolves and destroyers.", 4, 100, TRIAL4, 611, ZEK_WAR_WOLF, ZEK_DESTROYER)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

-- Trial 4
function Step8Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I slew four of Grozmag's Zek war wolves and destroyers.")
	AddReturnStep(Quest, 9, TRIAL4)
end

function Step9Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I returned to Grozmag the Trainer.")
	UpdateQuestTaskGroupDescription(Quest, 4, "I passed Grozmag's fourth trial.")

	local task = TRIAL5
	AddQuestStepKill(Quest, 10, "I need to slay a Zek defiler.", 1, 100, task, 611, ZEK_DEFILER)
	AddQuestStepKill(Quest, 11, "I need to slay a Zek berserker.", 1, 100, task, 611, ZEK_BERSERKER)
	AddQuestStepKill(Quest, 12, "I need to slay a Zek war wolf.", 1, 100, task, 611, ZEK_WAR_WOLF)
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
	AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
	AddQuestStepCompleteAction(Quest, 12, "Step12Complete")
end

-- Trial 5
function Step10Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 10, "I slew a Zek defiler.")
	CheckTrial5(Quest, QuestGiver, Player)
end

function Step11Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 11, "I slew a Zek berserker.")
	CheckTrial5(Quest, QuestGiver, Player)
end

function Step12Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 12, "I slew a Zek war wolf.")
	CheckTrial5(Quest, QuestGiver, Player)
end

function CheckTrial5(Quest, QuestGiver, Player)
	if not AllComplete(Player, 10, 12) then
		return
	end
	AddReturnStep(Quest, 13, TRIAL5)
end

function Step13Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 13, "I returned to Grozmag the Trainer.")
	UpdateQuestTaskGroupDescription(Quest, 5, "I passed Grozmag's fifth trial.")

	local task = TRIAL6
	AddQuestStepKill(Quest, 14, "I need to slay Grozmag's champion.", 1, 100, task, 611, GROZMAGS_CHAMPION)
	AddQuestStepKill(Quest, 15, "I need to slay a Zek inquisitor.", 1, 100, task, 611, ZEK_INQUISITOR)
	AddQuestStepKill(Quest, 16, "I need to slay two Zek war wolves.", 2, 100, task, 611, ZEK_WAR_WOLF)
	AddQuestStepCompleteAction(Quest, 14, "Step14Complete")
	AddQuestStepCompleteAction(Quest, 15, "Step15Complete")
	AddQuestStepCompleteAction(Quest, 16, "Step16Complete")
end

-- Trial 6
function Step14Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 14, "I slew Grozmag's champion.")
	CheckTrial6(Quest, QuestGiver, Player)
end

function Step15Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 15, "I slew a Zek inquisitor.")
	CheckTrial6(Quest, QuestGiver, Player)
end

function Step16Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 16, "I slew two Zek war wolves.")
	CheckTrial6(Quest, QuestGiver, Player)
end

function CheckTrial6(Quest, QuestGiver, Player)
	if not AllComplete(Player, 14, 16) then
		return
	end
	AddReturnStep(Quest, 17, TRIAL6)
end

function Step17Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 17, "I returned to Grozmag the Trainer.")
	UpdateQuestTaskGroupDescription(Quest, 6, "I passed all six of Grozmag's trials and agreed to do his bidding.")

	local court = "Grozmag wants Emperor Fyst dead. Fyst only shows himself on the Emperor's Terrace of Deathfist Citadel once his court has fallen."
	AddQuestStepKill(Quest, 18, "I need to slay Chief Torturer Goortz.", 1, 100, court, 611, GOORTZ[1], GOORTZ[2])
	AddQuestStepKill(Quest, 19, "I need to slay High Priest Kuzbak.", 1, 100, court, 611, KUZBAK[1], KUZBAK[2])
	AddQuestStepKill(Quest, 20, "I need to slay Alchemist Yallessul.", 1, 100, court, 611, YALLESSUL[1], YALLESSUL[2])
	AddQuestStepKill(Quest, 21, "I need to slay Arena Champion Kraz'k.", 1, 100, court, 611, KRAZK)
	AddQuestStepKill(Quest, 22, "I need to slay Prince Gluntok.", 1, 100, court, 611, GLUNTOK[1], GLUNTOK[2])
	AddQuestStepKill(Quest, 23, "I need to slay Prince Valtoris.", 1, 100, court, 611, VALTORIS[1], VALTORIS[2])
	AddQuestStepCompleteAction(Quest, 18, "Step18Complete")
	AddQuestStepCompleteAction(Quest, 19, "Step19Complete")
	AddQuestStepCompleteAction(Quest, 20, "Step20Complete")
	AddQuestStepCompleteAction(Quest, 21, "Step21Complete")
	AddQuestStepCompleteAction(Quest, 22, "Step22Complete")
	AddQuestStepCompleteAction(Quest, 23, "Step23Complete")
end

-- Emperor Fyst's court
function Step18Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 18, "I slew Chief Torturer Goortz.")
	CheckCourt(Quest, QuestGiver, Player)
end

function Step19Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 19, "I slew High Priest Kuzbak.")
	CheckCourt(Quest, QuestGiver, Player)
end

function Step20Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 20, "I slew Alchemist Yallessul.")
	CheckCourt(Quest, QuestGiver, Player)
end

function Step21Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 21, "I slew Arena Champion Kraz'k.")
	CheckCourt(Quest, QuestGiver, Player)
end

function Step22Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 22, "I slew Prince Gluntok.")
	CheckCourt(Quest, QuestGiver, Player)
end

function Step23Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 23, "I slew Prince Valtoris.")
	CheckCourt(Quest, QuestGiver, Player)
end

function CheckCourt(Quest, QuestGiver, Player)
	if not AllComplete(Player, 18, 23) then
		return
	end

	UpdateQuestTaskGroupDescription(Quest, 7, "Emperor Fyst's court has fallen.")

	AddQuestStepKill(Quest, 24, "I need to slay Emperor Fyst.", 1, 100, FYST_TASK, 611, FYST)
	AddQuestStepCompleteAction(Quest, 24, "Step24Complete")

	SummonFyst(Player)
end

function Step24Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 24, "I slew Emperor Fyst.")

	AddQuestStep(Quest, 25, RETURN_TEXT, 1, 100, FYST_TASK, 11)
	AddQuestStepCompleteAction(Quest, 25, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 25, "I returned to Grozmag the Trainer.")
	UpdateQuestTaskGroupDescription(Quest, 8, "I slew Emperor Fyst and told Grozmag. He rewarded me with a shiny brass shield.")
	UpdateQuestDescription(Quest, "I passed the six trials of Grozmag the Trainer and slew Emperor Fyst for him. Grozmag rewarded me with a shiny brass shield.")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	reloading = true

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
		Step18Complete(Quest, QuestGiver, Player)
	elseif Step == 19 then
		Step19Complete(Quest, QuestGiver, Player)
	elseif Step == 20 then
		Step20Complete(Quest, QuestGiver, Player)
	elseif Step == 21 then
		Step21Complete(Quest, QuestGiver, Player)
	elseif Step == 22 then
		Step22Complete(Quest, QuestGiver, Player)
	elseif Step == 23 then
		Step23Complete(Quest, QuestGiver, Player)
	elseif Step == 24 then
		Step24Complete(Quest, QuestGiver, Player)
	elseif Step == 25 then
		QuestComplete(Quest, QuestGiver, Player)
	end

	reloading = false
end
