--[[
    Script Name    : Quests/Heritage/the_journey_is_half_the_fun.lua
    Script Purpose : Heritage Quest "The Journey is Half the Fun" (2005 version)
    Zone           : Antonica
    Quest Giver    : Cru Naseto (121239), outside the North Qeynos gate
    Reward         : Legendary Journeyman's Boots for the player's armor type (added in QuestComplete),
                   : 62,000 status and XP from quest_details. Sian's Bracelet of Adroitness, the Runner's Ring
                   : and the Amulet of the Far-runner are handed out by the race NPCs after the Commonlands,
                   : Nektulos Forest and Enchanted Lands races.

    Seven timed races, one per zone, in the 2005 order: Antonica (Selinda Whispersong), the Commonlands
    (Sian D'ior), the Thundering Steppes (Lessa Gentare), Nektulos Forest (Stro D'proi), Zek (Soci Esign),
    the Enchanted Lands (Banoo Corest), the Feerrott (Chon Ar'edij, level 30 or more).
    Data and race logic: SpawnScripts/Generic/HeritageJourneyRace.lua (step ids, checkpoints, time limits).
--]]
require "SpawnScripts/Generic/HeritageJourneyRace"

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 15)
	SetQuestRewardStatus(Quest, 62000)
	JourneyRace.AddLeg(Quest, 1)
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	JourneyRace.Stop(Player)
end

-- Win step of each leg (Leg1Won ... Leg7Won), completed by the race NPC

function LegDone(Quest, Player, index)
	local leg = JourneyRace.LEGS[index]
	UpdateQuestStepDescription(Quest, leg.base, "I won " .. leg.npc .. "'s race.")
	UpdateQuestTaskGroupDescription(Quest, index, "I won the race through " .. leg.zone .. ".")
	if index < #JourneyRace.LEGS then
		JourneyRace.AddLeg(Quest, index + 1)
	else
		QuestComplete(Quest, Player)
	end
end

function Leg1Won(Quest, QuestGiver, Player)
	LegDone(Quest, Player, 1)
end

function Leg2Won(Quest, QuestGiver, Player)
	LegDone(Quest, Player, 2)
end

function Leg3Won(Quest, QuestGiver, Player)
	LegDone(Quest, Player, 3)
end

function Leg4Won(Quest, QuestGiver, Player)
	LegDone(Quest, Player, 4)
end

function Leg5Won(Quest, QuestGiver, Player)
	LegDone(Quest, Player, 5)
end

function Leg6Won(Quest, QuestGiver, Player)
	LegDone(Quest, Player, 6)
end

function Leg7Won(Quest, QuestGiver, Player)
	LegDone(Quest, Player, 7)
end

function CheckpointReached(Quest, QuestGiver, Player)
	JourneyRace.CheckpointSaved(Quest, Player)
	local running = JourneyRace.Running(Player)
	if running == nil then
		return
	end
	local missing = JourneyRace.Missing(Player, running)
	local done = #running.checkpoints - #missing
	if #missing == 0 then
		SendMessage(Player, "Every checkpoint reached! Speak with " .. running.npc .. " before the time runs out.", "yellow")
	else
		SendMessage(Player, "Checkpoint " .. done .. " of " .. #running.checkpoints .. ".", "yellow")
	end
end

function RaceFailed(Quest, QuestGiver, Player)
	local base = tonumber((GetTempVariable(Player, "hq_journey_leg")))
	JourneyRace.Stop(Player)
	if base == nil then
		return
	end
	local leg = JourneyRace.LegForStep(base)
	if leg == nil or QuestStepIsComplete(Player, JourneyRace.QUEST_ID, leg.base) then
		return
	end
	SendPopUpMessage(Player, "Time's up!", 255, 50, 50)
	SendMessage(Player, "Time's up! Speak with " .. leg.npc .. " to run the race through " .. leg.zone .. " again.", "red")
end

function QuestComplete(Quest, Player)
	local boots = JourneyRace.BOOTS_BY_CLASS[GetClass(Player)]
	if boots ~= nil then
		AddQuestRewardItem(Quest, boots, 1)
	end
	UpdateQuestDescription(Quest, "I ran seven races across Norrath, from Antonica to the Feerrott, and won every one of them. Chon Ar'edij gave me a pair of Legendary Journeyman's Boots. The journey really was half the fun.")
	GiveQuestReward(Quest, Player)
end

-- Called at login after the saved progress is loaded: checkpoints put back by a race start come back from stale
-- saved rows; put them back again (JourneyRace.Login).
function CurrentStep(Quest, QuestGiver, Player, Step)
	JourneyRace.Login(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	local leg, index = JourneyRace.LegForStep(Step)
	if leg ~= nil and Step == leg.base then
		LegDone(Quest, Player, index)
	end
end
