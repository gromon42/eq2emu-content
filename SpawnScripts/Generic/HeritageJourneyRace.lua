--[[
    Script Name    : SpawnScripts/Generic/HeritageJourneyRace.lua
    Script Purpose : Shared data and race logic for the Heritage Quest "The Journey is Half the Fun" (9018).
                   : Required by the quest script and by the seven race NPC scripts.
    Script Notes   : Each leg has a block of step ids starting at its base (20, 40, ... 140):
                   :   base        "win the race" step, completed by the race NPC
                   :   base+1..n   the checkpoints (location steps), the last one is the finish line
                   : A race runs only while the player's temp variables say so (hq_journey_leg and
                   : hq_journey_deadline); the checkpoints are put back to zero at each start, so a race
                   : counts only the checkpoints reached during it. Nothing about a running race is saved: a
                   : player who logs out or crashes simply starts that leg again.
                   : The server never rewrites a saved step that went back to 0, so a checkpoint put back at a
                   : start would come back as reached at the next login. The quest flags (saved with the quest)
                   : keep one bit per checkpoint of the current leg that was put back and not reached since;
                   : at login (CurrentStep) those checkpoints are put back again.
--]]

JourneyRace = {}

JourneyRace.QUEST_ID = 9018

-- The 2005 time limits are multiplied by this factor. 1.0 gives the original times.
JourneyRace.TIME_FACTOR = 2.0

-- Manhattan distance (|dx|+|dy|+|dz|) that counts as reaching a checkpoint.
JourneyRace.CHECKPOINT_RADIUS = 50

JourneyRace.LEGS = {
	{
		base = 20, zone_id = 12, zone = "Antonica", npc = "Selinda Whispersong", npc_id = 120272,
		place = "between the guard towers on the road west of the Qeynos gates", limit = 540,
		checkpoints = {
			{ "The Bells of Vhalen", -1300, 38, 45 },
			{ "The Keep of the Gnollslayers", -2121, -46, 415 },
			{ "The Ruins of Caltorsis", -1383, -16, -720 },
			{ "The Tower of the Oracles", -1024, 13, -614 },
			{ "The Keep of the Ardent Needle", -554, -14, -344 },
			{ "the start line between the two guard towers", -380, -10.5, 210 },
		},
	},
	{
		base = 40, zone_id = 33, zone = "the Commonlands", npc = "Sian D'ior", npc_id = 330035,
		place = "by the towers east of the Nektulos Forest gate", limit = 630, reward = 178922,
		checkpoints = {
			{ "The Crossroads", -488, -45, -317 },
			{ "Lucan's Mount", 10, -15, -741 },
			{ "The Tower of Zarvonn", 896, -45, -518 },
			{ "The Ring of Nature", 686, -60, -95 },
			{ "The Ruins of Val`marr", 378, -47, 338 },
			{ "The Turmoil Cemetery", -1296, -69, 339 },
			{ "the towers near Sian", -930, -48, -14 },
		},
	},
	{
		base = 60, zone_id = 249, zone = "the Thundering Steppes", npc = "Lessa Gentare", npc_id = 2490236,
		place = "on the docks", limit = 810,
		checkpoints = {
			{ "The Village of Thundermist", 550, -10, -27 },
			{ "Deadview Pass", 919, 8, 603 },
			{ "The Shrine of the Sirens", 1481, -20, 239 },
			{ "The Shrine of Decay", 391, 1, 1188 },
			{ "Coldwind Cove", 235, -22, 1350 },
			{ "The Grave Pool", 130, -22, 753 },
			{ "the posts on the docks", -494, -21, -400 },
		},
	},
	{
		base = 80, zone_id = 179, zone = "Nektulos Forest", npc = "Stro D'proi", npc_id = 1790096,
		place = "at the Commonlands gate", limit = 810, reward = 174910,
		checkpoints = {
			{ "Behemoth Pond", -209, 0, -247 },
			{ "Gargoyle Gorge", -926, 79, -1605 },
			{ "Nektropos Castle", -1402, 121, -1856 },
			{ "N'Mar's Ascent", -344, 1, -1264 },
			{ "D'Abth Bridge", -258, 0, -665 },
			{ "Port Naythex", 673, 0, -273 },
			{ "the bridge near the Commonlands gate", -284.16, -0.33, 198.15 },
		},
	},
	{
		base = 100, zone_id = 190, zone = "Zek", npc = "Soci Esign", npc_id = 1900080,
		place = "in the guard tower right of the main gate", limit = 685,
		checkpoints = {
			{ "The Grove of Stones", 228, 14, 93 },
			{ "The Charred Vale", -422, -35, -387 },
			{ "Deathfist Lookout", -24, 75, -364 },
			{ "The Bridge of Zek", -192, -25, -553 },
			{ "Deathfist Citadel", -43.66, -35.72, -642.51 },
			{ "Spirit Lake", -59, -4, -72 },
			{ "The Deathfist Quarry", 343, -114, -119 },
			{ "the gates near Soci", 495, -40, 219 },
		},
	},
	{
		base = 120, zone_id = 39, zone = "the Enchanted Lands", npc = "Banoo Corest", npc_id = 390116,
		place = "at Granary Hill", limit = 413, reward = 131052,
		checkpoints = {
			{ "The Runnyeye Ward", 165, 0, -429 },
			{ "Tagglefoot Farms", -724, 0, -683 },
			{ "Camp Ghobber", -790, 0, -939 },
			{ "Goblin Pass", 220, 30, -750 },
			{ "Lookout Stump", 331, 12, -420 },
			{ "the granary", 213, 9, -246 },
		},
	},
	{
		base = 140, zone_id = 121, zone = "the Feerrott", npc = "Chon Ar'edij", npc_id = 1210129,
		place = "near the wizard spire", limit = 430, min_level = 30,
		checkpoints = {
			{ "The Temple of Alliz", -301, -7, 819 },
			{ "The Ruins of Thule", -729, -3, 823 },
			{ "The Alliz Tae Outpost", -1221, 3, 688 },
			{ "The Ulguth Bridge", -1198, -4, 430 },
			{ "The Tower of Vul", -1018, 0, 488 },
			{ "The Altar of the Four Canons", -719, 6, 195 },
			{ "Murdunk's Fall", -265, 5, 140 },
			{ "the path near Chon, from the south", -114, 7, -71 },
		},
	},
}

-- Legendary Journeyman's Boots, by adventure class id: plate fighters, plate priests, chain, leather, cloth.
JourneyRace.BOOTS_BY_CLASS = {
	[3] = 162435, [4] = 162435, [9] = 162435, [10] = 162435,
	[13] = 162437, [14] = 162437,
	[19] = 162436, [20] = 162436, [33] = 162436, [34] = 162436, [36] = 162436, [37] = 162436,
	[39] = 162436, [40] = 162436, [42] = 162436,
	[6] = 162438, [7] = 162438, [16] = 162438, [17] = 162438,
	[23] = 162439, [24] = 162439, [26] = 162439, [27] = 162439, [29] = 162439, [30] = 162439,
}

--- Returns the leg table and its index for a step id (the win step or any of its checkpoints).
function JourneyRace.LegForStep(step)
	for index, leg in ipairs(JourneyRace.LEGS) do
		if step >= leg.base and step <= leg.base + #leg.checkpoints then
			return leg, index
		end
	end
	return nil, nil
end

--- Returns the leg table and its index for a race NPC spawn id.
function JourneyRace.LegForNpc(npc_id)
	for index, leg in ipairs(JourneyRace.LEGS) do
		if leg.npc_id == npc_id then
			return leg, index
		end
	end
	return nil, nil
end

--- Time limit of a leg in seconds, after TIME_FACTOR.
function JourneyRace.Seconds(leg)
	return math.floor(leg.limit * JourneyRace.TIME_FACTOR)
end

--- "m:ss" for a number of seconds.
function JourneyRace.Clock(seconds)
	if seconds < 0 then
		seconds = 0
	end
	return string.format("%d:%02d", math.floor(seconds / 60), seconds % 60)
end

function JourneyRace.TaskGroup(leg)
	return "I must win " .. leg.npc .. "'s race through " .. leg.zone .. " in " .. JourneyRace.Clock(JourneyRace.Seconds(leg)) .. "."
end

function JourneyRace.WinText(leg)
	return "Speak with " .. leg.npc .. " " .. leg.place .. " in " .. leg.zone .. ", run the course, then speak with " .. leg.npc .. " again before the time runs out."
end

function JourneyRace.CheckpointText(leg, k)
	local checkpoint = leg.checkpoints[k]
	if k == #leg.checkpoints then
		return "Finish through " .. checkpoint[1] .. "."
	end
	return "Run through " .. checkpoint[1] .. "."
end

--- Quest side: add the win step and the checkpoints of a leg.
function JourneyRace.AddLeg(Quest, index)
	local leg = JourneyRace.LEGS[index]
	local group = JourneyRace.TaskGroup(leg)
	AddQuestStep(Quest, leg.base, JourneyRace.WinText(leg), 1, 100, group, 11)
	AddQuestStepCompleteAction(Quest, leg.base, "Leg" .. index .. "Won")
	for k, checkpoint in ipairs(leg.checkpoints) do
		local step = leg.base + k
		AddQuestStepZoneLoc(Quest, step, JourneyRace.CheckpointText(leg, k), JourneyRace.CHECKPOINT_RADIUS, group, 194, checkpoint[2], checkpoint[3], checkpoint[4], leg.zone_id)
		AddQuestStepCompleteAction(Quest, step, "CheckpointReached")
	end
end

--- The leg the player is racing now, or nil.
function JourneyRace.Running(Player)
	local base = tonumber((GetTempVariable(Player, "hq_journey_leg")))
	local deadline = tonumber((GetTempVariable(Player, "hq_journey_deadline")))
	if base == nil or deadline == nil or deadline <= os.time() then
		return nil, 0
	end
	return JourneyRace.LegForStep(base), deadline - os.time()
end

function JourneyRace.Stop(Player)
	SetTempVariable(Player, "hq_journey_leg", nil)
	SetTempVariable(Player, "hq_journey_deadline", nil)
	local quest = GetQuest(Player, JourneyRace.QUEST_ID)
	if quest ~= nil then
		SetQuestTimerComplete(quest, Player)
	end
end

--- Names of the checkpoints of a leg that are not reached yet.
function JourneyRace.Missing(Player, leg)
	local missing = {}
	for k, checkpoint in ipairs(leg.checkpoints) do
		if not QuestStepIsComplete(Player, JourneyRace.QUEST_ID, leg.base + k) then
			table.insert(missing, checkpoint[1])
		end
	end
	return missing
end

--- Puts back the checkpoints of a leg whose bit is set in `mask` and that show as reached.
local function PutBack(quest, Player, leg, mask)
	local group = JourneyRace.TaskGroup(leg)
	for k = 1, #leg.checkpoints do
		local step = leg.base + k
		if mask & (1 << (k - 1)) ~= 0 and QuestStepIsComplete(Player, JourneyRace.QUEST_ID, step) then
			ResetQuestStep(quest, step, JourneyRace.CheckpointText(leg, k), group)
		end
	end
end

--- Quest side: a checkpoint of the current leg was reached; its saved value is a real one again.
function JourneyRace.CheckpointSaved(Quest, Player)
	local leg = JourneyRace.LegForStep(GetQuestStep(Player, JourneyRace.QUEST_ID))
	if leg == nil then
		return
	end
	local mask = GetQuestFlags(Quest)
	for k = 1, #leg.checkpoints do
		if QuestStepIsComplete(Player, JourneyRace.QUEST_ID, leg.base + k) then
			mask = mask & ~(1 << (k - 1))
		end
	end
	if mask ~= GetQuestFlags(Quest) then
		SetQuestFlags(Quest, mask)
	end
end

--- Quest side, at login: put back again the checkpoints whose stale saved value came back.
function JourneyRace.Login(Quest, Player)
	local mask = GetQuestFlags(Quest)
	local leg = JourneyRace.LegForStep(GetQuestStep(Player, JourneyRace.QUEST_ID))
	if leg ~= nil and mask ~= 0 then
		PutBack(Quest, Player, leg, mask)
	end
end

--- NPC side: start (or restart) the race of a leg for a player.
function JourneyRace.Start(NPC, Player, leg)
	local quest = GetQuest(Player, JourneyRace.QUEST_ID)
	if quest == nil or GetQuestStep(Player, JourneyRace.QUEST_ID) ~= leg.base then
		return false
	end
	local mask = GetQuestFlags(quest)
	for k = 1, #leg.checkpoints do
		if QuestStepIsComplete(Player, JourneyRace.QUEST_ID, leg.base + k) then
			mask = mask | (1 << (k - 1))
		end
	end
	PutBack(quest, Player, leg, mask)
	SetQuestFlags(quest, mask)
	local seconds = JourneyRace.Seconds(leg)
	SetTempVariable(Player, "hq_journey_leg", tostring(leg.base))
	SetTempVariable(Player, "hq_journey_deadline", tostring(os.time() + seconds))
	SetQuestTimer(quest, Player, leg.base, seconds, "RaceFailed")
	SendPopUpMessage(Player, "Go! You have " .. JourneyRace.Clock(seconds) .. ".", 255, 255, 0)
	SendMessage(Player, "The race through " .. leg.zone .. " has begun. You have " .. JourneyRace.Clock(seconds) .. " to run through every checkpoint and return to " .. leg.npc .. ".", "yellow")
	return true
end

--- NPC side: handles a hail from a player on this NPC's leg.
--- Returns false when the quest has nothing to say (the NPC uses its usual greeting), true when a line was said,
--- "won" (plus the seconds left) when the player just won this leg, or "offer" when the NPC should offer the race.
function JourneyRace.Hailed(NPC, Player)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	if leg == nil or not HasQuest(Player, JourneyRace.QUEST_ID) then
		return false
	end
	local step = GetQuestStep(Player, JourneyRace.QUEST_ID)
	if step ~= leg.base then
		if step > leg.base or QuestStepIsComplete(Player, JourneyRace.QUEST_ID, leg.base) then
			Say(NPC, "Nicely run! Don't keep the next racer waiting.", Player)
			return true
		end
		return false
	end

	local running, left = JourneyRace.Running(Player)
	if running ~= nil and running.base == leg.base then
		local missing = JourneyRace.Missing(Player, leg)
		if #missing == 0 then
			JourneyRace.Stop(Player)
			SetQuestFlags(GetQuest(Player, JourneyRace.QUEST_ID), 0)
			if leg.reward ~= nil then
				SummonItem(Player, leg.reward, 1)
			end
			SetStepComplete(Player, JourneyRace.QUEST_ID, leg.base)
			return "won", left
		end
		Say(NPC, "You're not done yet! You still need to run through " .. table.concat(missing, ", ") .. ". " .. JourneyRace.Clock(left) .. " left!", Player)
		return true
	end
	if running ~= nil then
		Say(NPC, "Finish the race you started in " .. running.zone .. " first!", Player)
		return true
	end
	return "offer"
end
