--[[
	Script Name		:	Quests/Heritage/saving_soles.lua
	Script Purpose	:	Handles the heritage quest "Saving Soles"
	Script Author	:	Eternal Pigs heritage quests
	Script Date		:	2026.12.12
	Script Notes	:	Classic (2005) heritage quest, level 50, reward Golden Efreeti Boots (155740).
					:	Steps 1-2, 12-16 and 18-22 are parallel groups; the step after a group is added once
					:	every step of the group is complete.

	Zone			:	Lavastorm, Solusek's Eye, the Bastion of Flames
	Quest Giver		:	Charly Ashlash (1710157)
	Preceded by		:	None
	Followed by		:	None
--]]

local THIS_QUEST = 9017

local CHARLY = 1710157
local TAZGAR = 99007003
local PROJECTION = 99007006

local CRAWLERS = { 1710113, 1710048, 2450017, 2450001, 2450009, 2450013 }
local DRAKES = { 1710043, 1710112, 1710171, 1710047, 1710215, 1710006, 1710004, 1710003, 1710065, 1710066, 1710094 }
local FISH = { 1710213, 1710042 }
local BIG_SQUIGGLY = 99007005
local FLARES = { 99007004, 1710142, 1710143, 1710144, 1710145 }
local THYR_GUARDS = { 2450002, 2450012 }
local DJARN = { 2470006, 99007008 }

local LEFT_BOOT = 10154
local RIGHT_BOOT = 10155

local SPIRES = {
	"first channeling spire, near -635, -111, 300",
	"second channeling spire, near 121, -6, -463",
	"third channeling spire, near -114, 19, 75",
	"fourth channeling spire, near -440, -99, 120",
	"fifth channeling spire, near -566, -28, -411",
}

local function AllComplete(Player, first, last)
	for step = first, last do
		if not QuestStepIsComplete(Player, THIS_QUEST, step) then
			return false
		end
	end
	return true
end

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 45)

	local group = "Charly Ashlash wants proof that I can handle myself before he trusts me with his boots."
	AddQuestStepKill(Quest, 1, "I need to slay fifty lava crawlers.", 50, 100, group, 611, table.unpack(CRAWLERS))
	AddQuestStepKill(Quest, 2, "I need to slay fifty drakes and wyrms of Lavastorm.", 50, 100, group, 611, table.unpack(DRAKES))
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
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

local function HuntDone(Quest, Player)
	if AllComplete(Player, 1, 2) then
		UpdateQuestTaskGroupDescription(Quest, 1, "I proved myself to Charly Ashlash.")

		AddQuestStepChat(Quest, 3, "I should return to Charly Ashlash.", 1, "Charly Ashlash should be impressed by now.", 11, CHARLY)
		AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
	end
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I slew fifty lava crawlers.")
	HuntDone(Quest, Player)
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I slew fifty drakes and wyrms.")
	HuntDone(Quest, Player)
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I returned to Charly Ashlash.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Charly gave me an old worn left boot. He lost the right one long ago.")

	AddQuestStep(Quest, 4, "I need to examine the old worn left boot.", 1, 100, "Charly Ashlash gave me an old worn left boot. I should take a closer look at it.", 185)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I examined the old worn left boot.")
	UpdateQuestTaskGroupDescription(Quest, 3, "The boot is efreeti work, signed by a cobbler named Tazgar. Charly says the right boot is in the belly of Big Squiggly, a rumbler that lives by the goblin trap.")

	AddQuestStepKill(Quest, 5, "I need to catch a smelly fish to bait the goblin trap.", 1, 100, "Big Squiggly loves goblins, and goblins love rotten fish. A smelly fish from the pools near -190, -137, 540 should do.", 132, table.unpack(FISH))
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function Step5Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I caught a smelly fish.")
	UpdateQuestTaskGroupDescription(Quest, 4, "I caught a smelly fish to use as bait.")

	AddQuestStep(Quest, 6, "I need to bait the goblin-made trap with the fish.", 1, 100, "The goblin-made trap lies near -566, -113, 406. A goblin will come for the fish, and Big Squiggly will come for the goblin.", 132)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function Step6Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 6, "I baited the goblin-made trap.")
	UpdateQuestTaskGroupDescription(Quest, 5, "A hungry goblin went for the fish, and Big Squiggly went for the goblin.")

	AddQuestStepKill(Quest, 7, "I need to slay Big Squiggly.", 1, 100, "Big Squiggly has come out of hiding. The right boot is somewhere in its belly.", 611, BIG_SQUIGGLY)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function Step7Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I slew Big Squiggly.")
	UpdateQuestTaskGroupDescription(Quest, 6, "I slew Big Squiggly. The old worn right boot was inside it.")

	-- Reload replays this at login: only give the boot if the player does not already have it.
	if not HasItem(Player, RIGHT_BOOT, 1) then
		SummonItem(Player, RIGHT_BOOT, 1)
	end

	AddQuestStepChat(Quest, 8, "I need to find Tazgar, the efreeti who made the boots.", 1, "Tazgar the efreeti cobbler is said to be bound in a circle of flares near -329, -48, -680.", 11, TAZGAR)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function Step8Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I found Tazgar.")
	UpdateQuestTaskGroupDescription(Quest, 7, "I found Tazgar. The efreeti made the boots, but he is bound by summoned flares.")

	AddQuestStepKill(Quest, 9, "I need to destroy the summoned flares that bind Tazgar.", 4, 100, "Tazgar cannot speak freely while the summoned flares hold him.", 611, table.unpack(FLARES))
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
end

function Step9Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I destroyed the summoned flares.")
	UpdateQuestTaskGroupDescription(Quest, 8, "I destroyed the summoned flares that bound Tazgar.")

	AddQuestStepChat(Quest, 10, "I should speak with Tazgar again.", 1, "With the flares gone, Tazgar can tell me about the boots.", 11, TAZGAR)
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
end

function Step10Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 10, "I spoke with Tazgar.")
	UpdateQuestTaskGroupDescription(Quest, 9, "I freed Tazgar. He says the magic of the boots was drained by Najena's five channeling spires, which feed the Magolemus.")

	AddQuestStepKill(Quest, 11, "I need to take a spire key from the servants of Thyr in Solusek's Eye.", 1, 15, "The defenders and pyredukes of Thyr in Solusek's Eye carry the keys that control Najena's channeling spires.", 2304, table.unpack(THYR_GUARDS))
	AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
end

function Step11Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 11, "I took a spire key from a servant of Thyr.")
	UpdateQuestTaskGroupDescription(Quest, 10, "I took a spire key from a servant of Thyr.")

	for step = 12, 16 do
		AddQuestStep(Quest, step, "I need to shut down the " .. SPIRES[step - 11] .. ".", 1, 100, "With the spire key I can shut down Najena's five channeling spires in Lavastorm, cutting the Magolemus off from its power.", 2304)
		AddQuestStepCompleteAction(Quest, step, "SpireDisabled" .. step)
	end
end

local function SpireDisabled(Quest, Player, step)
	UpdateQuestStepDescription(Quest, step, "I shut down the " .. SPIRES[step - 11] .. ".")
	if AllComplete(Player, 12, 16) then
		UpdateQuestTaskGroupDescription(Quest, 11, "I shut down all five channeling spires.")

		AddQuestStepChat(Quest, 17, "I need to destroy the Magolemus and speak with whatever answers.", 1, "Without its spires, the Magolemus, high on the volcano near -247, 86, -225, can be harmed. Najena will not let it fall unnoticed.", 11, PROJECTION)
		AddQuestStepCompleteAction(Quest, 17, "Step17Complete")
	end
end

for step = 12, 16 do
	_ENV["SpireDisabled" .. step] = function(Quest, QuestGiver, Player)
		SpireDisabled(Quest, Player, step)
	end
end

function Step17Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 17, "I destroyed the Magolemus and spoke with a projection of Najena.")
	UpdateQuestTaskGroupDescription(Quest, 12, "With the Magolemus destroyed, a projection of Najena appeared. She told me the spires can return the stolen power, to whoever wakes them.")

	for step = 18, 22 do
		AddQuestStep(Quest, step, "I need to reactivate the " .. SPIRES[step - 17] .. ".", 1, 100, "Woken again with the spire key, the channeling spires will pour their power into the boots instead of the Magolemus.", 2304)
		AddQuestStepCompleteAction(Quest, step, "SpireReactivated" .. step)
	end
end

local function SpireReactivated(Quest, Player, step)
	UpdateQuestStepDescription(Quest, step, "I reactivated the " .. SPIRES[step - 17] .. ".")
	if AllComplete(Player, 18, 22) then
		UpdateQuestTaskGroupDescription(Quest, 13, "I reactivated the five spires, and the boots grew warm with their power.")

		AddQuestStepChat(Quest, 23, "I should bring the boots back to Tazgar.", 1, "Tazgar will know what to do with the boots now.", 11, TAZGAR)
		AddQuestStepCompleteAction(Quest, 23, "Step23Complete")
	end
end

for step = 18, 22 do
	_ENV["SpireReactivated" .. step] = function(Quest, QuestGiver, Player)
		SpireReactivated(Quest, Player, step)
	end
end

function Step23Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 23, "I brought the boots back to Tazgar.")
	UpdateQuestTaskGroupDescription(Quest, 14, "Tazgar needs the fire of an efreeti lord to finish the boots.")

	AddQuestStepKill(Quest, 24, "I need to slay Efreeti Lord Djarn in the Bastion of Flames.", 1, 100, "Efreeti Lord Djarn is imprisoned in the Bastion of Flames, deep in Solusek's Eye. His fire will finish the boots.", 611, table.unpack(DJARN))
	AddQuestStepCompleteAction(Quest, 24, "Step24Complete")
end

function Step24Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 24, "I slew Efreeti Lord Djarn.")
	UpdateQuestTaskGroupDescription(Quest, 15, "I slew Efreeti Lord Djarn.")

	AddQuestStepChat(Quest, 25, "I should return to Tazgar.", 1, "Tazgar is waiting for the fire of Efreeti Lord Djarn.", 11, TAZGAR)
	AddQuestStepCompleteAction(Quest, 25, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 25, "I returned to Tazgar.")
	UpdateQuestTaskGroupDescription(Quest, 16, "Tazgar used his fire to remake the boots.")
	UpdateQuestDescription(Quest, "For a goblin who loves boots, I hunted crawlers and drakes, fed a goblin to Big Squiggly, freed the efreeti Tazgar, turned Najena's spires against her and slew Efreeti Lord Djarn. Tazgar remade the old boots into Golden Efreeti Boots, and they are mine.")
	GiveQuestReward(Quest, Player)
end

local COMPLETE_ACTIONS = {
	[1] = "Step1Complete",
	[2] = "Step2Complete",
	[3] = "Step3Complete",
	[4] = "Step4Complete",
	[5] = "Step5Complete",
	[6] = "Step6Complete",
	[7] = "Step7Complete",
	[8] = "Step8Complete",
	[9] = "Step9Complete",
	[10] = "Step10Complete",
	[11] = "Step11Complete",
	[17] = "Step17Complete",
	[23] = "Step23Complete",
	[24] = "Step24Complete",
	[25] = "QuestComplete",
}
for step = 12, 16 do COMPLETE_ACTIONS[step] = "SpireDisabled" .. step end
for step = 18, 22 do COMPLETE_ACTIONS[step] = "SpireReactivated" .. step end

function Reload(Quest, QuestGiver, Player, Step)
	local action = COMPLETE_ACTIONS[Step]
	if action ~= nil and _ENV[action] ~= nil then
		_ENV[action](Quest, QuestGiver, Player)
	end
end
