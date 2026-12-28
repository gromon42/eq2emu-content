--[[
	Script Name		:	Quests/Heritage/the_rescue_of_the_green_hoods.lua
	Script Purpose	:	Handles the heritage quest "The Rescue of the Green Hoods"
	Script Author	:	Eternal Pigs heritage quests
	Script Date		:	2026.12.12
	Script Notes	:	Classic (2005) heritage quest, level 40, reward Short Sword of the Ykesha (87680).

	Zone			:	Zek, the Orcish Wastes / Deathfist Citadel
	Quest Giver		:	Sashra Thaltalis (1900161)
	Preceded by		:	None
	Followed by		:	None
--]]

local THIS_QUEST = 9010

-- Zek, the Orcish Wastes
local SASHRA = 1900161
local GOORLUX = 99006000
local SULLON_CENTURION = 1900433
local TALLON_RAIDERS = { 1900087, 1900088, 1900147 }
local VALLON_GRUNT = 1900149

-- Deathfist Citadel (zone 35); most citadel spawns exist twice in the database
local DEATHFIST_ZONE = 35
local STRYJIN = { 350026, 350129 }
local RINIS = { 350024, 350127 }
local WENSA = 99006001
local SHELMAY = 99006002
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

local SCALP_TIME_LIMIT = 3600
local SCALP_TASK = "Sashra Thaltalis wants proof that I can fight the orc brigades: five scalps each from Sullon centurions, Tallon raiders and Vallon grunts. I have one hour."
local SCALP_STEPS = {
	[3] = "I need to collect five Sullon centurion scalps.",
	[4] = "I need to collect five Tallon raider scalps.",
	[5] = "I need to collect five Vallon grunt scalps.",
}

-- Quest flag bit per scalp step, set while the step is back at 0 after the hour ran out. The server never rewrites
-- the saved count of a step that went back to 0, so at the next login the old count would come back; Reload and
-- CurrentStep put such a step back to 0. The bit clears at the step's first new scalp (a new count gets saved).
local function StaleBit(step)
	return 1 << step
end

local function IsStale(Quest, step)
	return (GetQuestFlags(Quest) & StaleBit(step)) ~= 0
end

local function ClearStale(Quest, step)
	if IsStale(Quest, step) then
		SetQuestFlags(Quest, GetQuestFlags(Quest) & ~StaleBit(step))
	end
end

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

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 32)

	AddQuestStepZoneLoc(Quest, 1, "I need to find the mine lift.", 10, "Sashra Thaltalis wants me to see whether the mine lift near the Deathfist mine still works.", 11, 329, 0, -114, 190)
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
	SetQuestTimerComplete(Quest, Player)
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I found the mine lift. It still works.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I found the mine lift near the Deathfist mine. It still works, and the orcs are guarding it closely.")

	AddQuestStepChat(Quest, 2, "I need to return to Sashra Thaltalis.", 1, "I should tell Sashra Thaltalis what I found at the mine lift.", 11, SASHRA)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I returned to Sashra Thaltalis.")
	UpdateQuestTaskGroupDescription(Quest, 2, "I told Sashra Thaltalis about the mine lift.")

	AddQuestStepKill(Quest, 3, SCALP_STEPS[3], 5, 100, SCALP_TASK, 611, SULLON_CENTURION)
	AddQuestStepKill(Quest, 4, SCALP_STEPS[4], 5, 100, SCALP_TASK, 611, TALLON_RAIDERS[1], TALLON_RAIDERS[2], TALLON_RAIDERS[3])
	AddQuestStepKill(Quest, 5, SCALP_STEPS[5], 5, 100, SCALP_TASK, 611, VALLON_GRUNT)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
	AddQuestStepProgressAction(Quest, 3, "Step3Progress")
	AddQuestStepProgressAction(Quest, 4, "Step4Progress")
	AddQuestStepProgressAction(Quest, 5, "Step5Progress")

	if not QuestStepIsComplete(Player, THIS_QUEST, 3) or not QuestStepIsComplete(Player, THIS_QUEST, 4) or not QuestStepIsComplete(Player, THIS_QUEST, 5) then
		SetQuestTimer(Quest, Player, 3, SCALP_TIME_LIMIT, "ScalpsTimedOut")
	end
end

function ScalpsTimedOut(Quest, QuestGiver, Player)
	local flags = GetQuestFlags(Quest)
	for step, text in pairs(SCALP_STEPS) do
		ResetQuestStep(Quest, step, text, SCALP_TASK)
		flags = flags | StaleBit(step)
	end
	SetQuestFlags(Quest, flags)
	SetQuestTimer(Quest, Player, 3, SCALP_TIME_LIMIT, "ScalpsTimedOut")
	SendMessage(Player, "You ran out of time. The scalps have spoiled: you must collect all fifteen again within the hour.", "red")
end

function Step3Progress(Quest, QuestGiver, Player)
	ClearStale(Quest, 3)
end

function Step4Progress(Quest, QuestGiver, Player)
	ClearStale(Quest, 4)
end

function Step5Progress(Quest, QuestGiver, Player)
	ClearStale(Quest, 5)
end

-- At login, after the saved counts are back: a scalp step still marked stale goes back to 0.
function CurrentStep(Quest, QuestGiver, Player, Step)
	for step, text in pairs(SCALP_STEPS) do
		if IsStale(Quest, step) and GetQuestStepProgress(Player, THIS_QUEST, step) > 0 then
			ResetQuestStep(Quest, step, text, SCALP_TASK)
		end
	end
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I collected five Sullon centurion scalps.")
	CheckScalps(Quest, QuestGiver, Player)
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I collected five Tallon raider scalps.")
	CheckScalps(Quest, QuestGiver, Player)
end

function Step5Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I collected five Vallon grunt scalps.")
	CheckScalps(Quest, QuestGiver, Player)
end

function CheckScalps(Quest, QuestGiver, Player)
	if not (QuestStepIsComplete(Player, THIS_QUEST, 3) and QuestStepIsComplete(Player, THIS_QUEST, 4) and QuestStepIsComplete(Player, THIS_QUEST, 5)) then
		return
	end

	SetQuestTimerComplete(Quest, Player)
	UpdateQuestTaskGroupDescription(Quest, 3, "I collected the scalps of the Sullon, Tallon and Vallon orcs in time.")

	AddQuestStepChat(Quest, 6, "I need to return to Sashra Thaltalis.", 1, "I should bring the scalps to Sashra Thaltalis.", 11, SASHRA)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function Step6Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 6, "I returned to Sashra Thaltalis.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Sashra Thaltalis accepted the scalps.")

	AddQuestStepKill(Quest, 7, "I need to slay Sentry Goorlux.", 1, 100, "Sashra Thaltalis wants Sentry Goorlux dead. He watches over the Sullon lumberjacks west of the Green Hood camp.", 611, GOORLUX)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function Step7Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I slew Sentry Goorlux.")
	UpdateQuestTaskGroupDescription(Quest, 5, "I killed Sentry Goorlux.")

	AddQuestStepChat(Quest, 8, "I need to return to Sashra Thaltalis.", 1, "I should tell Sashra Thaltalis that Sentry Goorlux is dead.", 11, SASHRA)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function Step8Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I returned to Sashra Thaltalis.")
	UpdateQuestTaskGroupDescription(Quest, 6, "Sashra Thaltalis trusts me now. She told me about the Green Hoods held in Deathfist Citadel.")

	AddQuestStepChat(Quest, 9, "I need to find Infiltrator Stryjin inside Deathfist Citadel.", 1, "Sashra Thaltalis sent me into Deathfist Citadel to find Infiltrator Stryjin, a Green Hood hiding in one of the courtyard towers.", 11, STRYJIN[1], STRYJIN[2])
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")

	-- The court can be killed before Stryjin is found (the walkthrough clears the courtyard first), so these steps
	-- start with the citadel step. Task groups: 7 is Stryjin, 8 the court, 9 the rescue (CheckCitadel).
	local court = "Emperor Fyst only shows himself once his court has fallen. I must slay his lieutenants in the citadel."
	AddQuestStepKill(Quest, 14, "I need to slay High Priest Kuzbak.", 1, 100, court, 611, KUZBAK[1], KUZBAK[2])
	AddQuestStepKill(Quest, 15, "I need to slay Alchemist Yallessul.", 1, 100, court, 611, YALLESSUL[1], YALLESSUL[2])
	AddQuestStepKill(Quest, 16, "I need to slay Arena Champion Kraz'k.", 1, 100, court, 611, KRAZK)
	AddQuestStepKill(Quest, 17, "I need to slay Prince Gluntok.", 1, 100, court, 611, GLUNTOK[1], GLUNTOK[2])
	AddQuestStepKill(Quest, 18, "I need to slay Prince Valtoris.", 1, 100, court, 611, VALTORIS[1], VALTORIS[2])
	AddQuestStepCompleteAction(Quest, 14, "Step14Complete")
	AddQuestStepCompleteAction(Quest, 15, "Step15Complete")
	AddQuestStepCompleteAction(Quest, 16, "Step16Complete")
	AddQuestStepCompleteAction(Quest, 17, "Step17Complete")
	AddQuestStepCompleteAction(Quest, 18, "Step18Complete")
end

function Step9Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I found Infiltrator Stryjin.")
	UpdateQuestTaskGroupDescription(Quest, 7, "I found Infiltrator Stryjin in a tower of Deathfist Citadel.")

	local rescue = "Infiltrator Stryjin asked me to free three Green Hood women held in Deathfist Citadel. Shelmay Wavecrest is locked in a cell; Chief Torturer Goortz carries the key."
	AddQuestStepChat(Quest, 10, "I need to find Rinis Nightsong.", 1, rescue, 11, RINIS[1], RINIS[2])
	AddQuestStepChat(Quest, 11, "I need to find Wensa Neldora.", 1, rescue, 11, WENSA)
	AddQuestStepKill(Quest, 12, "I need to take the cell key from Chief Torturer Goortz.", 1, 100, rescue, 611, GOORTZ[1], GOORTZ[2])
	AddQuestStep(Quest, 13, "I need to free Shelmay Wavecrest.", 1, 100, rescue, 11)
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
	AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
	AddQuestStepCompleteAction(Quest, 12, "Step12Complete")
	AddQuestStepCompleteAction(Quest, 13, "Step13Complete")
end

function Step10Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 10, "I freed Rinis Nightsong.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function Step11Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 11, "I freed Wensa Neldora.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function Step12Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 12, "I took the cell key from Chief Torturer Goortz.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function Step13Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 13, "I freed Shelmay Wavecrest.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function Step14Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 14, "I slew High Priest Kuzbak.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function Step15Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 15, "I slew Alchemist Yallessul.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function Step16Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 16, "I slew Arena Champion Kraz'k.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function Step17Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 17, "I slew Prince Gluntok.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function Step18Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 18, "I slew Prince Valtoris.")
	CheckCitadel(Quest, QuestGiver, Player)
end

function CheckCitadel(Quest, QuestGiver, Player)
	for step = 10, 18 do
		if not QuestStepIsComplete(Player, THIS_QUEST, step) then
			return
		end
	end

	UpdateQuestTaskGroupDescription(Quest, 8, "Emperor Fyst's court has fallen.")
	UpdateQuestTaskGroupDescription(Quest, 9, "I freed Rinis Nightsong, Wensa Neldora and Shelmay Wavecrest.")

	AddQuestStepChat(Quest, 19, "I need to return to Infiltrator Stryjin.", 1, "I should tell Infiltrator Stryjin that the three Green Hoods are free.", 11, STRYJIN[1], STRYJIN[2])
	AddQuestStepCompleteAction(Quest, 19, "Step19Complete")
end

function Step19Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 19, "I returned to Infiltrator Stryjin.")
	UpdateQuestTaskGroupDescription(Quest, 10, "Infiltrator Stryjin told me that Emperor Fyst carries the Short Sword of the Ykesha, a blade stolen from the Green Hoods.")

	AddQuestStepKill(Quest, 20, "I need to slay Emperor Fyst.", 1, 100, "Emperor Fyst has come down to the Emperor's Terrace. If I slay him, the Short Sword of the Ykesha is mine.", 611, FYST)
	AddQuestStepCompleteAction(Quest, 20, "QuestComplete")

	SummonFyst(Player)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 20, "I slew Emperor Fyst.")
	UpdateQuestTaskGroupDescription(Quest, 11, "I slew Emperor Fyst and took back the Short Sword of the Ykesha.")
	UpdateQuestDescription(Quest, "I helped the Green Hoods of Zek: I proved myself to Sashra Thaltalis, freed three Green Hoods held in Deathfist Citadel and slew Emperor Fyst. The Short Sword of the Ykesha he carried is now mine.")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	-- a stale saved count completed a scalp step that the timer had reset: put it back instead of completing it
	if SCALP_STEPS[Step] and IsStale(Quest, Step) then
		ResetQuestStep(Quest, Step, SCALP_STEPS[Step], SCALP_TASK)
		return
	end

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
		QuestComplete(Quest, QuestGiver, Player)
	end

	reloading = false
end
