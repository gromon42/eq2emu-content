--[[
	Script Name		:	Quests/Heritage/the_screaming_mace.lua
	Script Purpose	:	Handles the heritage quest "The Screaming Mace"
	Script Author	:	Eternal Pigs
	Script Date		:	2026.12.12
	Script Notes	:	2005 version. Quest flags: bit 0 = the hour after the Fountain of Fear ran out, the rest = number
					:	of returns to the fountain.

	Zone			:	The Feerrott / The Temple of Cazic-Thule / The Chamber of the Keeper
	Quest Giver		:	Ill-Fated Cleric Journal (item 8254), dropped by Agony in the Feerrott
	Preceded by		:	None
	Followed by		:	None
--]]

local QUEST_ID = 9019
local JOURNAL = 8254
local BLOOD_SPHERE = 5473

local CAZIC_THULE = 28
local CHAMBER_OF_THE_KEEPER = 593

-- The chamber's safe point, where the Seal of the Keeper sets the player down; the radius covers the whole chamber
local CHAMBER_X, CHAMBER_Y, CHAMBER_Z = 0.46, -10, -179.08
local CHAMBER_RADIUS = 40

-- The Fountain of Fear, at the back of the large pyramid
local FOUNTAIN_X, FOUNTAIN_Y, FOUNTAIN_Z = 0, 27, -231
local FOUNTAIN_RADIUS = 15

-- One hour from the fountain to the Basin of Bara'Kur
local BASIN_SECONDS = 3600

-- Returns to the fountain after the hour runs out get step ids 100, 101, ...
local REFILL_BASE = 100

-- The return steps share step 8's task group so the task group numbers of later steps do not shift.
local BASIN_TASKGROUP = "The Fountain of Fear has marked me. Within the hour I must find the Basin of Bara'Kur inside the temple and pour the blood into it."
local FADED = "The power of the Fountain of Fear has faded from the blood."

local LIZARDMEN = {
	280004, 280006, 280007, 280008, 280009, 280012, 280047, 280049, -- Tae Ew
	280021, 280025, 280027, 280029, 280030, 280031 -- Thulian
}

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 42)

	AddQuestStepZoneLoc(Quest, 1, "I need to enter the Temple of Cazic-Thule.", 40, "This journal belonged to a cleric who sought the Screaming Mace, an artifact hidden deep within the Temple of Cazic-Thule. He never made it. Perhaps I will.", 11, -0.05, 7.89, 154.43, CAZIC_THULE)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
	if HasItem(Player, JOURNAL, 1) then
		RemoveItem(Player, JOURNAL)
	end
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	if HasItem(Player, BLOOD_SPHERE, 1) then
		RemoveItem(Player, BLOOD_SPHERE)
	end
end

-- Step 1: into the temple
function Step1Complete(Quest, QuestGiver, Player)
	AfterStep1(Quest)
end

function AfterStep1(Quest)
	UpdateQuestStepDescription(Quest, 1, "I entered the Temple of Cazic-Thule.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I entered the Temple of Cazic-Thule.")

	local taskgroup = "The cleric's journal says the ritual needs the blood of four lizardman champions of the temple, and the blood of many more of their kind."
	AddQuestStepKill(Quest, 2, "I need the blood of Hukulan the Despoiler.", 1, 100, taskgroup, 611, 280038)
	AddQuestStepKill(Quest, 3, "I need the blood of Kaxor the Cenobite.", 1, 100, taskgroup, 611, 280063)
	AddQuestStepKill(Quest, 4, "I need the blood of Xilarga the Tae Ew Champion.", 1, 100, taskgroup, 611, 280048)
	AddQuestStepKill(Quest, 5, "I need the blood of Tzugaax the Torturer.", 1, 100, taskgroup, 611, 280032)
	AddQuestStepKill(Quest, 6, "I need to slay forty lizardmen in the Temple of Cazic-Thule.", 40, 100, taskgroup, 611, table.unpack(LIZARDMEN))
	for step = 2, 6 do
		AddQuestStepCompleteAction(Quest, step, "BloodStepComplete")
	end
end

-- Steps 2 to 6: the blood
function BloodStepComplete(Quest, QuestGiver, Player)
	CheckBlood(Quest, Player)
end

function UpdateBloodDescriptions(Quest, Player)
	local done = {
		[2] = "I have the blood of Hukulan the Despoiler.",
		[3] = "I have the blood of Kaxor the Cenobite.",
		[4] = "I have the blood of Xilarga the Tae Ew Champion.",
		[5] = "I have the blood of Tzugaax the Torturer.",
		[6] = "I slew forty lizardmen in the Temple of Cazic-Thule."
	}
	for step, text in pairs(done) do
		if QuestStepIsComplete(Player, QUEST_ID, step) then
			UpdateQuestStepDescription(Quest, step, text)
		end
	end
end

function CheckBlood(Quest, Player)
	UpdateBloodDescriptions(Quest, Player)
	for step = 2, 6 do
		if not QuestStepIsComplete(Player, QUEST_ID, step) then
			return
		end
	end

	UpdateQuestTaskGroupDescription(Quest, 2, "I collected the blood of the four lizardman champions and of forty of their kin.")

	AddQuestStepZoneLoc(Quest, 7, "I need to find the Fountain of Fear.", FOUNTAIN_RADIUS, "The journal says the blood must be steeped in the Fountain of Fear, at the back of the great pyramid, before it is poured into the Basin of Bara'Kur.", 11, FOUNTAIN_X, FOUNTAIN_Y, FOUNTAIN_Z, CAZIC_THULE)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

-- Step 7: the fountain, the hour starts
function Step7Complete(Quest, QuestGiver, Player)
	SetQuestFlags(Quest, 0)
	AfterStep7(Quest, Player)
	SendMessage(Player, "The waters of the Fountain of Fear seep into the vials of blood. You have one hour to reach the Basin of Bara'Kur.", "yellow")
end

function AfterStep7(Quest, Player)
	UpdateQuestStepDescription(Quest, 7, "I found the Fountain of Fear.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I steeped the blood in the Fountain of Fear.")

	AddQuestStep(Quest, 8, "I need to pour the blood into the Basin of Bara'Kur within the hour.", 1, 100, BASIN_TASKGROUP, 1176)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")

	-- On a reload, the returns already made come back so their saved progress has a step to land on.
	local refills = RefillCount(Quest)
	for made = 0, refills - 1 do
		AddRefillStep(Quest, made)
	end

	if IsHourOver(Quest) then
		UpdateQuestStepDescription(Quest, 8, FADED)
		AddRefillStep(Quest, refills)
		return
	end

	StartBasinTimer(Quest, Player)
end

-- Step 8: the basin (completed by the basin's script, which also gives the Congealed Blood Sphere)
function Step8Complete(Quest, QuestGiver, Player)
	AfterStep8(Quest, Player)
end

function AfterStep8(Quest, Player)
	SetQuestTimerComplete(Quest, Player)
	UpdateQuestStepDescription(Quest, 8, "I poured the blood into the Basin of Bara'Kur.")
	UpdateQuestTaskGroupDescription(Quest, 4, "The blood congealed into a sphere in the Basin of Bara'Kur. The sphere will reveal the Keeper's true idol.")

	AddQuestStepKill(Quest, 9, "I need to find the key to the Keeper's chamber.", 1, 34, "The journal says the Thulian terrorfiends carry the key to the chamber where the Screaming Mace is kept.", 611, 280024)
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
end

-- Step 9: the key
function Step9Complete(Quest, QuestGiver, Player)
	AfterStep9(Quest)
end

function AfterStep9(Quest)
	UpdateQuestStepDescription(Quest, 9, "I found the key to the Keeper's chamber.")
	UpdateQuestTaskGroupDescription(Quest, 5, "A Thulian terrorfiend carried the key to the Keeper's chamber.")

	-- A location step inside the chamber: the player arrives through a zone change (the Seal of the Keeper is a zone
	-- sign), and a step update queued just before Client::Zone saves the character would be lost.
	AddQuestStepZoneLoc(Quest, 10, "I need to enter the Chamber of the Keeper.", CHAMBER_RADIUS, "The key opens the sacred chambers at the bottom of the temple, beneath the great pyramid.", 11, CHAMBER_X, CHAMBER_Y, CHAMBER_Z, CHAMBER_OF_THE_KEEPER)
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
end

-- Step 10: into the chamber (the Seal of the Keeper zones a key holder in)
function Step10Complete(Quest, QuestGiver, Player)
	AfterStep10(Quest)
end

function AfterStep10(Quest)
	UpdateQuestStepDescription(Quest, 10, "I entered the Chamber of the Keeper.")
	UpdateQuestTaskGroupDescription(Quest, 6, "I used the key to enter the Chamber of the Keeper.")

	AddQuestStepKill(Quest, 11, "I need to slay Gorfuzod the Keeper.", 1, 100, "The Keeper guards the Screaming Mace. The Congealed Blood Sphere will show which idol awakens him.", 611, 5930002)
	AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
end

-- Step 11: Gorfuzod
function Step11Complete(Quest, QuestGiver, Player)
	AfterStep11(Quest)
end

function AfterStep11(Quest)
	UpdateQuestStepDescription(Quest, 11, "I slew Gorfuzod the Keeper.")
	UpdateQuestTaskGroupDescription(Quest, 7, "Gorfuzod the Keeper is dead.")

	AddQuestStep(Quest, 12, "I need to claim the Screaming Mace.", 1, 100, "With the Keeper dead, the Screaming Mace hangs above the table at the back of the chamber.", 1176)
	AddQuestStepCompleteAction(Quest, 12, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 12, "I claimed the Screaming Mace.")
	UpdateQuestTaskGroupDescription(Quest, 8, "I claimed the Screaming Mace.")
	if HasItem(Player, BLOOD_SPHERE, 1) then
		RemoveItem(Player, BLOOD_SPHERE)
	end
	UpdateQuestDescription(Quest, "I followed the journal of an ill-fated cleric into the Temple of Cazic-Thule. With the blood of its lizardmen steeped in the Fountain of Fear and congealed in the Basin of Bara'Kur, I found the Keeper's chamber, slew Gorfuzod the Keeper and claimed the Screaming Mace.")
	GiveQuestReward(Quest, Player)
end

-- The one hour timer
function IsHourOver(Quest)
	return GetQuestFlags(Quest) % 2 == 1
end

function RefillCount(Quest)
	return math.floor(GetQuestFlags(Quest) / 2)
end

function StartBasinTimer(Quest, Player)
	SetQuestTimer(Quest, Player, 8, BASIN_SECONDS, "HourRanOut")
end

function AddRefillStep(Quest, refills)
	local step = REFILL_BASE + refills
	AddQuestStepZoneLoc(Quest, step, "I need to return to the Fountain of Fear.", FOUNTAIN_RADIUS, BASIN_TASKGROUP, 11, FOUNTAIN_X, FOUNTAIN_Y, FOUNTAIN_Z, CAZIC_THULE)
	AddQuestStepCompleteAction(Quest, step, "FountainRevisited")
end

function HourRanOut(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)

	if QuestStepIsComplete(Player, QUEST_ID, 8) or IsHourOver(Quest) then
		return
	end

	SetQuestFlags(Quest, GetQuestFlags(Quest) + 1)
	UpdateQuestStepDescription(Quest, 8, FADED)
	SendMessage(Player, "The power of the Fountain of Fear fades from the blood. You must return to the fountain.", "yellow")
	AddRefillStep(Quest, RefillCount(Quest))
end

function FountainRevisited(Quest, QuestGiver, Player)
	local refills = RefillCount(Quest) + 1
	SetQuestFlags(Quest, refills * 2)
	UpdateQuestStepDescription(Quest, 8, "I need to pour the blood into the Basin of Bara'Kur within the hour.")
	SendMessage(Player, "The waters of the Fountain of Fear seep into the blood once more. You have one hour to reach the Basin of Bara'Kur.", "yellow")
	StartBasinTimer(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		AfterStep1(Quest)
	elseif Step >= 2 and Step <= 6 then
		CheckBlood(Quest, Player)
	elseif Step == 7 then
		AfterStep7(Quest, Player)
	elseif Step == 8 then
		AfterStep8(Quest, Player)
	elseif Step == 9 then
		AfterStep9(Quest)
	elseif Step == 10 then
		AfterStep10(Quest)
	elseif Step == 11 then
		AfterStep11(Quest)
	end
end
