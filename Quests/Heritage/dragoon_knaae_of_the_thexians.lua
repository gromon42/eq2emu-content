--[[
	Script Name		:	Quests/Heritage/dragoon_knaae_of_the_thexians.lua
	Script Purpose	:	Handles the heritage quest "Dragoon K'Naae of the Thexians"
	Script Author	:	Eternal Pigs
	Script Date		:	2026.12.12
	Script Notes	:	2005 version. Quest flags: bit 0 = the pond water went stale, the rest = number of refills.

	Zone			:	Nektulos Forest
	Quest Giver		:	Dragoon K'Naae (1790166)
	Preceded by		:	None
	Followed by		:	None
--]]

local QUEST_ID = 9003
local KNAAE = 1790166
local NEKTULOS = 179

-- Behemoth Pond
local POND_X, POND_Y, POND_Z = -226, 2, -237
local POND_RADIUS = 25

-- 9 minutes to bring the water back once the flask is filled
local WATER_SECONDS = 540

-- Refill steps after the water goes stale get ids 100, 101, ...
local REFILL_BASE = 100

-- Step 6 while the water is stale
local STALE_TEXT = "The water went stale. I need fresh water from Behemoth Pond."

-- The refill steps share step 6's task group so the task group numbers of later steps do not shift.
local WATER_TASKGROUP = "Dragoon K'Naae needs the water from Behemoth Pond while it is still fresh. I have about nine minutes to bring it to him."

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 24)

	AddQuestStepKill(Quest, 1, "I need to gather thirty pieces of ash owlbear meat.", 30, 100, "Dragoon K'Naae of the Thexians wants me to prove my worth by hunting the ash owlbears of Nektulos Forest. They roam the small valley along the road east of the Commonlands gate.", 611, 1790131, 1790132, 1790133)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
end

-- Step 1: owlbear meat
function Step1Complete(Quest, QuestGiver, Player)
	AfterStep1(Quest)
end

function AfterStep1(Quest)
	UpdateQuestStepDescription(Quest, 1, "I gathered thirty pieces of ash owlbear meat.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I hunted the ash owlbears of Nektulos Forest and gathered their meat.")

	AddQuestStep(Quest, 2, "I need to bring the meat to Dragoon K'Naae.", 1, 100, "I should return to Dragoon K'Naae in the hidden gorge near the tunnel to Darklight Wood.", 11)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

-- Step 2: back to K'Naae (completed from his dialog)
function Step2Complete(Quest, QuestGiver, Player)
	AfterStep2(Quest)
end

function AfterStep2(Quest)
	UpdateQuestStepDescription(Quest, 2, "I brought the meat to Dragoon K'Naae.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Dragoon K'Naae accepted the meat, but he is not done testing me.")

	AddQuestStepKill(Quest, 3, "I need to destroy thirty undead near Nektropos Castle.", 30, 100, "Dragoon K'Naae wants me to destroy the undead that wander near Nektropos Castle: the patchwork men and decaying flesh beings of Gargoyle Gorge, the rotting followers of Grelkor and the ghouls of Camp Leott.", 611, 1790206, 1790205, 1790194, 1790220, 1790241)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

-- Step 3: thirty undead
function Step3Complete(Quest, QuestGiver, Player)
	AfterStep3(Quest)
end

function AfterStep3(Quest)
	UpdateQuestStepDescription(Quest, 3, "I destroyed thirty undead near Nektropos Castle.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I cut down the undead that plague the lands around Nektropos Castle.")

	AddQuestStep(Quest, 4, "I need to return to Dragoon K'Naae.", 1, 100, "I should tell Dragoon K'Naae that the undead near Nektropos Castle have been destroyed.", 11)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

-- Step 4: back to K'Naae, he hands over his flask
function Step4Complete(Quest, QuestGiver, Player)
	AfterStep4(Quest)
end

function AfterStep4(Quest)
	UpdateQuestStepDescription(Quest, 4, "I returned to Dragoon K'Naae.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Dragoon K'Naae gave me his flask and asked me to fill it at Behemoth Pond.")

	AddQuestStepZoneLoc(Quest, 5, "I need to fill Dragoon K'Naae's flask at Behemoth Pond.", POND_RADIUS, "Dragoon K'Naae wants water from Behemoth Pond. The water does not stay fresh for long, so I must hurry back once the flask is full.", 11, POND_X, POND_Y, POND_Z, NEKTULOS)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

-- Step 5: flask filled, the clock starts
function Step5Complete(Quest, QuestGiver, Player)
	SetQuestFlags(Quest, 0)
	AfterStep5(Quest, Player, false)
	SendMessage(Player, "The flask is full. The water will not stay fresh for long; bring it to Dragoon K'Naae quickly.", "yellow")
end

function AfterStep5(Quest, Player, reloading)
	UpdateQuestStepDescription(Quest, 5, "I filled the flask at Behemoth Pond.")
	UpdateQuestTaskGroupDescription(Quest, 5, "I filled Dragoon K'Naae's flask with water from Behemoth Pond.")

	AddQuestStep(Quest, 6, "I need to bring the water to Dragoon K'Naae before it goes stale.", 1, 100, WATER_TASKGROUP, 11)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")

	-- earlier refills (their saved progress is restored after this Reload)
	for refill = 0, RefillCount(Quest) - 1 do
		AddRefillStep(Quest, refill)
	end

	if IsWaterStale(Quest) then
		UpdateQuestStepDescription(Quest, 6, STALE_TEXT)
		AddRefillStep(Quest, RefillCount(Quest))
		return
	end

	StartWaterTimer(Quest, Player)
end

-- Step 6: the water reached K'Naae in time (completed from his dialog)
function Step6Complete(Quest, QuestGiver, Player)
	AfterStep6(Quest, Player)
end

function AfterStep6(Quest, Player)
	SetQuestTimerComplete(Quest, Player)
	UpdateQuestStepDescription(Quest, 6, "I brought the water to Dragoon K'Naae.")
	UpdateQuestTaskGroupDescription(Quest, 6, "Dragoon K'Naae drank the water from Behemoth Pond. He then told me how Captain T'Sanne dishonorably took his weapon.")

	AddQuestStepKill(Quest, 7, "I need to recover Dragoon K'Naae's weapon from Captain T'Sanne.", 1, 100, "Captain T'Sanne took Dragoon K'Naae's weapon without honor. The captain haunts the Citadel of Gul'thex with the rest of the undead Gul'Thex.", 611, 1790290)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

-- Step 7: Captain T'Sanne
function Step7Complete(Quest, QuestGiver, Player)
	AfterStep7(Quest)
end

function AfterStep7(Quest)
	UpdateQuestStepDescription(Quest, 7, "I recovered Dragoon K'Naae's weapon from Captain T'Sanne.")
	UpdateQuestTaskGroupDescription(Quest, 7, "I destroyed Captain T'Sanne in the Citadel of Gul'thex and took back Dragoon K'Naae's weapon.")

	AddQuestStep(Quest, 8, "I need to return the weapon to Dragoon K'Naae.", 1, 100, "I should bring the weapon back to Dragoon K'Naae.", 11)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

-- Step 8: weapon handed back, the assassins strike (spawned from K'Naae's dialog)
function Step8Complete(Quest, QuestGiver, Player)
	AfterStep8(Quest)
end

function AfterStep8(Quest)
	UpdateQuestStepDescription(Quest, 8, "I returned the weapon to Dragoon K'Naae.")
	UpdateQuestTaskGroupDescription(Quest, 8, "As I handed Dragoon K'Naae his weapon, Thexian assassins attacked us.")

	AddQuestStepKill(Quest, 9, "I need to protect Dragoon K'Naae from the Thexian assassins.", 3, 100, "Thexian assassins have come for Dragoon K'Naae. I must cut them down.", 611, 99001000)
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
end

-- Step 9: the three assassins
function Step9Complete(Quest, QuestGiver, Player)
	AfterStep9(Quest)
end

function AfterStep9(Quest)
	UpdateQuestStepDescription(Quest, 9, "I killed the Thexian assassins.")
	UpdateQuestTaskGroupDescription(Quest, 9, "I protected Dragoon K'Naae from the Thexian assassins.")

	AddQuestStep(Quest, 10, "I need to speak with Dragoon K'Naae.", 1, 100, "The assassins are dead. I should speak with Dragoon K'Naae.", 11)
	AddQuestStepCompleteAction(Quest, 10, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 10, "I spoke with Dragoon K'Naae.")
	UpdateQuestTaskGroupDescription(Quest, 10, "Dragoon K'Naae rewarded me for my loyalty.")
	UpdateQuestDescription(Quest, "I proved my worth to Dragoon K'Naae of the Thexians. I hunted for him, fought the undead of Nektropos, carried water from Behemoth Pond, took back the weapon Captain T'Sanne stole and stood with him against the Thexian assassins. He rewarded me with a weapon worthy of a Dragoon.")
	GiveQuestReward(Quest, Player)
end

-- The water timer
function IsWaterStale(Quest)
	return GetQuestFlags(Quest) % 2 == 1
end

function RefillCount(Quest)
	return math.floor(GetQuestFlags(Quest) / 2)
end

function StartWaterTimer(Quest, Player)
	SetQuestTimer(Quest, Player, 6, WATER_SECONDS, "WaterWentStale")
end

function AddRefillStep(Quest, refills)
	local step = REFILL_BASE + refills
	AddQuestStepZoneLoc(Quest, step, "I need to refill the flask at Behemoth Pond.", POND_RADIUS, WATER_TASKGROUP, 11, POND_X, POND_Y, POND_Z, NEKTULOS)
	AddQuestStepCompleteAction(Quest, step, "FlaskRefilled")
end

function WaterWentStale(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)

	if QuestStepIsComplete(Player, QUEST_ID, 6) or IsWaterStale(Quest) then
		return
	end

	SetQuestFlags(Quest, GetQuestFlags(Quest) + 1)
	UpdateQuestStepDescription(Quest, 6, STALE_TEXT)
	SendMessage(Player, "The water in Dragoon K'Naae's flask has gone stale. You will have to refill it at Behemoth Pond.", "yellow")
	AddRefillStep(Quest, RefillCount(Quest))
end

function FlaskRefilled(Quest, QuestGiver, Player)
	local refills = RefillCount(Quest) + 1
	SetQuestFlags(Quest, refills * 2)
	UpdateQuestStepDescription(Quest, 6, "I need to bring the water to Dragoon K'Naae before it goes stale.")
	SendMessage(Player, "The flask is full again. Hurry back to Dragoon K'Naae before the water goes stale.", "yellow")
	StartWaterTimer(Quest, Player)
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
		AfterStep5(Quest, Player, true)
	elseif Step == 6 then
		AfterStep6(Quest, Player)
	elseif Step == 7 then
		AfterStep7(Quest)
	elseif Step == 8 then
		AfterStep8(Quest)
	elseif Step == 9 then
		AfterStep9(Quest)
	end
end
