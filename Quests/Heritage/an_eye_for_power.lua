--[[
	Script Name	: Quests/Heritage/an_eye_for_power.lua
	Script Purpose	: Heritage Quest "An Eye for Power" (2005 version)
	Zone		: Everfrost, then Miragul's Menagerie
	Quest Giver	: Master T'Lys (410005)
	Reward		: Tobrin's Mystical Eyepatch (185773), from quest_details
	Notes		: Steps 1 to 4 (the four shards) and steps 6 to 8 (the three talisman holders) can be done in
			  any order. Bloodrage and Master Webclaw are spawned by invisible triggers when a player on the
			  quest comes near; the shade, the eyepatch chest and T'Lys' ambush in the Menagerie are spawned
			  by one trigger in the summoning room.
--]]

local QUEST = 9012
local TLYS = 410005
local RED_SHARD = 9905000
local BLUE_SHARD = 9905001
local WHITE_SHARD = 9905002
local GREEN_SHARD = 9905003
local BLOODRAGE = 99005030
local ICEBURN = 410103
local WEBCLAW = 99005032
local SHADE = 99005034
local MINION = 99005037
local TLYS_HOSTILE = 99005036
local SHARDS = { RED_SHARD, BLUE_SHARD, WHITE_SHARD, GREEN_SHARD }

local SHARD_GROUP = "Master T'Lys, a dark elf sage on Stormedge Isle, wants the four shards of a shattered wand that lie scattered across Everfrost. They can be tracked like any harvestable."
local TALISMAN_GROUP = "The wand's power was split into three talismans, carried by the chiefs of the Frosthorn minotaurs, the Numbfoot giants and the Icegill goblins."

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 40)
	SetQuestRewardStatus(Quest, 54400)
	AddQuestStepHarvest(Quest, 1, "I need to find the red shard in the Jagged Plains.", 1, 100, SHARD_GROUP, 183, RED_SHARD)
	AddQuestStepHarvest(Quest, 2, "I need to find the blue shard near the World Tree Root in eastern Hollowfrost Grove.", 1, 100, SHARD_GROUP, 183, BLUE_SHARD)
	AddQuestStepHarvest(Quest, 3, "I need to find the white shard near the hunters' outpost in western Hollowfrost Grove.", 1, 100, SHARD_GROUP, 183, WHITE_SHARD)
	AddQuestStepHarvest(Quest, 4, "I need to find the green shard in Guardian's Gulch.", 1, 100, SHARD_GROUP, 183, GREEN_SHARD)
	AddQuestStepCompleteAction(Quest, 1, "ShardFound")
	AddQuestStepCompleteAction(Quest, 2, "ShardFound")
	AddQuestStepCompleteAction(Quest, 3, "ShardFound")
	AddQuestStepCompleteAction(Quest, 4, "ShardFound")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	RemoveShards(Player)
end

-- Steps after each completed step. Reload calls only these, so nothing here spawns or speaks.

function AddStep5(Quest)
	UpdateQuestStepDescription(Quest, 1, "I found the red shard.")
	UpdateQuestStepDescription(Quest, 2, "I found the blue shard.")
	UpdateQuestStepDescription(Quest, 3, "I found the white shard.")
	UpdateQuestStepDescription(Quest, 4, "I found the green shard.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I found all four shards of the wand.")
	AddQuestStepChat(Quest, 5, "I should bring the shards to Master T'Lys.", 1, "Master T'Lys waits on Stormedge Isle.", 11, TLYS)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function AddSteps6To8(Quest)
	UpdateQuestStepDescription(Quest, 5, "I gave the shards to Master T'Lys.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Master T'Lys took the shards. The wand is whole, but its power is missing.")
	AddQuestStepKill(Quest, 6, "I need to slay Bloodrage of the Frosthorn at the westernmost fire pit in the Jagged Plains.", 1, 100, TALISMAN_GROUP, 611, BLOODRAGE)
	AddQuestStepKill(Quest, 7, "I need to slay Chieftain Iceburn of the Numbfoot at the World Tree Root in Hollowfrost Grove.", 1, 100, TALISMAN_GROUP, 611, ICEBURN)
	AddQuestStepKill(Quest, 8, "I need to slay Master Webclaw of the Icegill in Icegill Lagoon.", 1, 100, TALISMAN_GROUP, 611, WEBCLAW)
	AddQuestStepCompleteAction(Quest, 6, "TalismanFound")
	AddQuestStepCompleteAction(Quest, 7, "TalismanFound")
	AddQuestStepCompleteAction(Quest, 8, "TalismanFound")
end

function AddStep9(Quest)
	UpdateQuestStepDescription(Quest, 6, "I slew Bloodrage and took his talisman.")
	UpdateQuestStepDescription(Quest, 7, "I slew Chieftain Iceburn and took his talisman.")
	UpdateQuestStepDescription(Quest, 8, "I slew Master Webclaw and took his talisman.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I took the three talismans from Bloodrage, Chieftain Iceburn and Master Webclaw.")
	AddQuestStepChat(Quest, 9, "I should bring the talismans to Master T'Lys.", 1, "Master T'Lys waits on Stormedge Isle.", 11, TLYS)
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
end

function AddStep10(Quest)
	UpdateQuestStepDescription(Quest, 9, "I gave the talismans to Master T'Lys.")
	UpdateQuestTaskGroupDescription(Quest, 4, "With the wand restored, Master T'Lys opened the way to Tobrin's former domain inside Miragul's Menagerie.")
	AddQuestStepKill(Quest, 10, "I need to slay the shade of Tobrin in the summoning room of Miragul's Menagerie.", 1, 100, "The shade of Tobrin guards his eyepatch in the summoning room of Miragul's Menagerie. The entrance is the door on Stormedge Isle near Master T'Lys.", 611, SHADE)
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
end

function AddStep11(Quest)
	UpdateQuestStepDescription(Quest, 10, "I slew the shade of Tobrin.")
	UpdateQuestTaskGroupDescription(Quest, 5, "I destroyed the shade of Tobrin. A chest appeared where it fell.")
	AddQuestStep(Quest, 11, "I need to examine the eyepatch chest.", 1, 100, "A chest appeared where the shade of Tobrin fell.", 185)
	AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
end

function AddStep12(Quest)
	UpdateQuestStepDescription(Quest, 11, "I found Tobrin's Mystical Eyepatch in the chest.")
	UpdateQuestTaskGroupDescription(Quest, 6, "I found Tobrin's Mystical Eyepatch, and Master T'Lys came to take it from me.")
	AddQuestStepKill(Quest, 12, "I need to slay the minions of Master T'Lys.", 6, 100, "Master T'Lys followed me into the Menagerie. He wants the eyepatch for himself, and his minions block the way out.", 611, MINION)
	AddQuestStepCompleteAction(Quest, 12, "QuestComplete")
end

-- Step completion: the journal update, plus anything that happens in the world.

function ShardFound(Quest, QuestGiver, Player)
	if AllComplete(Player, 1, 4) then
		AddStep5(Quest)
	end
end

function Step5Complete(Quest, QuestGiver, Player)
	AddSteps6To8(Quest)
	RemoveShards(Player)
end

function TalismanFound(Quest, QuestGiver, Player)
	if AllComplete(Player, 6, 8) then
		AddStep9(Quest)
	end
end

function Step9Complete(Quest, QuestGiver, Player)
	AddStep10(Quest)
end

function Step10Complete(Quest, QuestGiver, Player)
	AddStep11(Quest)
end

function Step11Complete(Quest, QuestGiver, Player)
	AddStep12(Quest)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 12, "I slew the minions of Master T'Lys.")
	UpdateQuestTaskGroupDescription(Quest, 7, "I slew the minions of Master T'Lys, and he fled with nothing.")
	UpdateQuestDescription(Quest, "I gathered the four shards of a shattered wand and the three talismans that held its power for Master T'Lys, who used it to open Tobrin's former domain in Miragul's Menagerie. I slew the shade of Tobrin and found his mystical eyepatch, then fought off T'Lys and his minions when he tried to take it from me.")

	local tlys = GetSpawn(Player, TLYS_HOSTILE)
	if tlys ~= nil and IsAlive(tlys) then
		Shout(tlys, "Curse you! Our paths will cross again!")
		Despawn(tlys, 2000)
	end
	GiveQuestReward(Quest, Player)
end

function AllComplete(Player, first, last)
	for step = first, last do
		if not QuestStepIsComplete(Player, QUEST, step) then
			return false
		end
	end
	return true
end

function RemoveShards(Player)
	for _, shard in ipairs(SHARDS) do
		if HasItem(Player, shard, 1) then
			RemoveItem(Player, shard)
		end
	end
end

-- Reload runs once per completed step in ascending order, so the last step of a parallel set
-- (4, then 8) is always reached once the whole set is complete.
function Reload(Quest, QuestGiver, Player, Step)
	if Step == 4 and AllComplete(Player, 1, 4) then
		AddStep5(Quest)
	elseif Step == 5 then
		AddSteps6To8(Quest)
	elseif Step == 8 and AllComplete(Player, 6, 8) then
		AddStep9(Quest)
	elseif Step == 9 then
		AddStep10(Quest)
	elseif Step == 10 then
		AddStep11(Quest)
	elseif Step == 11 then
		AddStep12(Quest)
	end
end
