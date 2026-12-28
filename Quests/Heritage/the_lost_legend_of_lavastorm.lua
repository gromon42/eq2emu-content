--[[
	Script Name		:	Quests/Heritage/the_lost_legend_of_lavastorm.lua
	Script Purpose	:	Handles the heritage quest "The Lost Legend of Lavastorm"
	Script Author	:	Eternal Pigs heritage quests
	Script Date		:	2026.12.12
	Script Notes	:	Classic (2005) heritage quest, level 45, reward Crown of King Tranix (140761).
					:	Steps 3-10, 12-16, 18-25, 28-37 and 42-45 are parallel groups; the step after a group
					:	is added once every step of the group is complete.

	Zone			:	Lavastorm (also Solusek's Eye and the ten knight graves across the Shattered Lands)
	Quest Giver		:	Fendaris K'Lorn (1710040 / 1710107), Shrine of Thunder
	Preceded by		:	None
	Followed by		:	None
--]]

local THIS_QUEST = 9015

local LAVASTORM = 171

local FENDARIS = { 1710040, 1710107 }
local BUNGLEGREEDER = 1710126
local SUNTO = 99007000

-- Every Sootfoot goblin of Lavastorm
local SOOTFOOTS = { 1710053, 1710096, 1710097, 1710125, 1710101, 1710105, 1710100, 1710104, 1710110, 1710111,
	1710149, 1710154, 1710098, 1710156, 1710051, 1710052 }

-- step = banner name (the banners themselves are handled by SpawnScripts/Lavastorm/SootfootBanner.lua)
local BANNERS = {
	[3] = "Najena",
	[4] = "Might",
	[5] = "Ancient Mines",
	[6] = "Krombral",
	[7] = "Nagafen",
	[8] = "War",
	[9] = "Flame",
	[10] = "Marnek",
}

local STANZAS = {
	[12] = { "first", -672.22, -80.00, 82.64 },
	[13] = { "second", -678.00, -67.00, -159.00 },
	[14] = { "third", -635.00, -111.00, 302.00 },
	[15] = { "fourth", -210.00, -114.00, 149.00 },
	[16] = { "fifth", -193.00, -114.00, 252.00 },
}

-- The eight rare rocks. Harvest steps update on the items the two node types give.
local METAMORPHIC_STONE_ITEMS = { 11674, 6423, 11521, 11715 }
local FLAME_LICKED_ORE_ITEMS = { 7562, 4489, 6655, 7592 }

local BONES = {
	[28] = { "Narisin", "Antonica" },
	[29] = { "Desdarn", "the Commonlands" },
	[30] = { "Weldin", "the Thundering Steppes" },
	[31] = { "Hogosh", "Nektulos Forest" },
	[32] = { "Karysin", "Zek, the Orcish Wastes" },
	[33] = { "Jartellin", "the Enchanted Lands" },
	[34] = { "Edgarin", "the Feerrott" },
	[35] = { "Mortanis", "Everfrost" },
	[36] = { "Liantis", "Lavastorm" },
	[37] = { "Usalin", "Lavastorm" },
}

-- Solusek's Eye
local SPEAKER_OF_FATES = 2450039
local CASTIGATOR = 2450063
local LORD_CRANA = 2450071
local ONYXLAM = 2450003

local BANNER_ITEMS = { 14251, 14252, 14253, 14254, 14255, 14256, 14257, 14258 }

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
	SetQuestPrereqLevel(Quest, 40)

	AddQuestStepKill(Quest, 1, "I need to collect twenty shards of the broken goblin table from the Sootfoot goblins of Lavastorm.", 20, 25, "Fendaris K'Lorn believes the Sootfoot goblins smashed an ancient stone table and carried off the pieces. He wants the shards brought to him so he can read what was carved on it.", 2339, table.unpack(SOOTFOOTS))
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
	for _, item in ipairs(BANNER_ITEMS) do
		if HasItem(Player, item, 1) then
			RemoveItem(Player, item, 1)
		end
	end
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I collected twenty shards of the broken goblin table.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I gathered the shards of the goblin table from the Sootfoot goblins.")

	AddQuestStepChat(Quest, 2, "I should bring the shards to Fendaris K'Lorn in the Shrine of Thunder.", 1, "Fendaris K'Lorn will want to piece the goblin table back together.", 11, table.unpack(FENDARIS))
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I brought the shards to Fendaris K'Lorn.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Fendaris pieced the table together. It speaks of eight banners written in a secret goblin code.")

	for step = 3, 10 do
		AddQuestStep(Quest, step, "I need to find the Sootfoot Banner of " .. BANNERS[step] .. ".", 1, 100, "The goblin table names eight Sootfoot banners scattered around Lavastorm. Fendaris needs all eight to break their code.", 374)
		AddQuestStepCompleteAction(Quest, step, "BannerFound" .. step)
	end
end

local function BannerFound(Quest, Player, step)
	UpdateQuestStepDescription(Quest, step, "I found the Sootfoot Banner of " .. BANNERS[step] .. ".")
	if AllComplete(Player, 3, 10) then
		UpdateQuestTaskGroupDescription(Quest, 3, "I found all eight Sootfoot banners.")

		AddQuestStepChat(Quest, 11, "I should bring the banners to Fendaris K'Lorn.", 1, "Fendaris K'Lorn should be able to break the code of the goblin banners.", 11, table.unpack(FENDARIS))
		AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
	end
end

for step = 3, 10 do
	_ENV["BannerFound" .. step] = function(Quest, QuestGiver, Player)
		BannerFound(Quest, Player, step)
	end
end

function Step11Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 11, "I brought the banners to Fendaris K'Lorn.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Fendaris decoded the banners into a goblin poem of five stanzas and wrote it down for me in Druzaic.")

	for step = 12, 16 do
		local stanza = STANZAS[step]
		AddQuestStepZoneLoc(Quest, step, "I need to find the place described in the " .. stanza[1] .. " stanza of the goblin poem.", 25, "Each stanza of the goblin poem describes a place in Lavastorm. I should visit all five.", 11, stanza[2], stanza[3], stanza[4], LAVASTORM)
		AddQuestStepCompleteAction(Quest, step, "StanzaFound" .. step)
	end
end

local function StanzaFound(Quest, Player, step)
	UpdateQuestStepDescription(Quest, step, "I found the place described in the " .. STANZAS[step][1] .. " stanza.")
	if AllComplete(Player, 12, 16) then
		UpdateQuestTaskGroupDescription(Quest, 5, "I visited the five places named in the goblin poem. The poem ends with the name of an old goblin who keeps the legend: Bunglegreeder.")

		AddQuestStepChat(Quest, 17, "I need to learn the name of the Unknown Legend from Bunglegreeder.", 1, "The poem speaks of a legend that only Bunglegreeder remembers. He lives in a hut in the Wounds, and he speaks only Goblish.", 11, BUNGLEGREEDER)
		AddQuestStepCompleteAction(Quest, 17, "Step17Complete")
	end
end

for step = 12, 16 do
	_ENV["StanzaFound" .. step] = function(Quest, QuestGiver, Player)
		StanzaFound(Quest, Player, step)
	end
end

function Step17Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 17, "I spoke with Bunglegreeder.")
	UpdateQuestTaskGroupDescription(Quest, 6, "Bunglegreeder will only share the legend if I bring him eight rare rocks of Lavastorm.")

	local group = "Bunglegreeder wants eight rare rocks from Lavastorm before he tells me the legend."
	AddQuestStepHarvest(Quest, 18, "I need to mine a piece of metamorphite from metamorphic stone.", 1, 15, group, 1139, table.unpack(METAMORPHIC_STONE_ITEMS))
	AddQuestStepHarvest(Quest, 19, "I need to mine a flame licked diamond from flame licked ore.", 1, 15, group, 1139, table.unpack(FLAME_LICKED_ORE_ITEMS))
	AddQuestStepKill(Quest, 20, "I need to find a piece of molten fragmite on the molten fragments.", 1, 25, group, 1139, 1710099, 1710152)
	AddQuestStepKill(Quest, 21, "I need to find a noxious pearl on the noxious emissions.", 1, 30, group, 1139, 1710185, 1710184)
	AddQuestStepKill(Quest, 22, "I need to find a piece of basalt turquizite on the basalt rumblers.", 1, 25, group, 1139, 1710119)
	AddQuestStepKill(Quest, 23, "I need to find a globule rose on the flaming globules.", 1, 25, group, 1139, 1710148, 1710176)
	AddQuestStepKill(Quest, 24, "I need to find a piece of dormizite on the dormant basalt rumblers.", 1, 20, group, 1139, 1710073)
	AddQuestStepKill(Quest, 25, "I need to find a bouldering heart on the boulderings.", 1, 30, group, 1139, 1710146, 1710147)
	for step = 18, 25 do
		AddQuestStepCompleteAction(Quest, step, "RockFound" .. step)
	end
end

local ROCKS = {
	[18] = "a piece of metamorphite",
	[19] = "a flame licked diamond",
	[20] = "a piece of molten fragmite",
	[21] = "a noxious pearl",
	[22] = "a piece of basalt turquizite",
	[23] = "a globule rose",
	[24] = "a piece of dormizite",
	[25] = "a bouldering heart",
}

local function RockFound(Quest, Player, step)
	UpdateQuestStepDescription(Quest, step, "I found " .. ROCKS[step] .. ".")
	if AllComplete(Player, 18, 25) then
		UpdateQuestTaskGroupDescription(Quest, 7, "I found all eight rare rocks Bunglegreeder asked for.")

		AddQuestStepChat(Quest, 26, "I should bring the rocks to Bunglegreeder.", 1, "Bunglegreeder should be pleased with his shiny rocks.", 11, BUNGLEGREEDER)
		AddQuestStepCompleteAction(Quest, 26, "Step26Complete")
	end
end

for step = 18, 25 do
	_ENV["RockFound" .. step] = function(Quest, QuestGiver, Player)
		RockFound(Quest, Player, step)
	end
end

function Step26Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 26, "I gave the rocks to Bunglegreeder.")
	UpdateQuestTaskGroupDescription(Quest, 8, "Bunglegreeder told me the Unknown Legend is King Tranix, a fire giant king who served Lord Nagafen.")

	AddQuestStepChat(Quest, 27, "I need to seek out Tomekeeper Sunto in the library of the Temple of Solusek Ro.", 1, "If anyone remembers King Tranix, it is the keeper of the temple library.", 11, SUNTO)
	AddQuestStepCompleteAction(Quest, 27, "Step27Complete")
end

function Step27Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 27, "I spoke with Tomekeeper Sunto.")
	UpdateQuestTaskGroupDescription(Quest, 9, "Tomekeeper Sunto told me of the ten Knights of the Swords of Flame who were sent across the land and never returned.")

	for step = 28, 37 do
		local knight = BONES[step]
		AddQuestStep(Quest, step, "I need to find the bones of " .. knight[1] .. " in " .. knight[2] .. ".", 1, 100, "Sunto needs the bones of the ten Knights of the Swords of Flame. Their spirits remember where King Tranix's secret was hidden.", 3488)
		AddQuestStepCompleteAction(Quest, step, "BonesFound" .. step)
	end
end

local function BonesFound(Quest, Player, step)
	UpdateQuestStepDescription(Quest, step, "I found the bones of " .. BONES[step][1] .. ".")
	if AllComplete(Player, 28, 37) then
		UpdateQuestTaskGroupDescription(Quest, 10, "I gathered the bones of all ten Knights of the Swords of Flame.")

		AddQuestStep(Quest, 38, "I need to place the knights' bones in the Censer of Souls in the Temple of Solusek Ro.", 1, 100, "Sunto says the Censer of Souls will let the knights' spirits speak.", 3488)
		AddQuestStepCompleteAction(Quest, 38, "Step38Complete")
	end
end

for step = 28, 37 do
	_ENV["BonesFound" .. step] = function(Quest, QuestGiver, Player)
		BonesFound(Quest, Player, step)
	end
end

function Step38Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 38, "I placed the bones in the Censer of Souls.")
	UpdateQuestTaskGroupDescription(Quest, 11, "The censer burned the bones and the knights' spirits were released.")

	AddQuestStepChat(Quest, 39, "I should speak with Tomekeeper Sunto again.", 1, "Sunto will want to know what the knights' spirits revealed.", 11, SUNTO)
	AddQuestStepCompleteAction(Quest, 39, "Step39Complete")
end

function Step39Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 39, "I spoke with Tomekeeper Sunto again.")
	UpdateQuestTaskGroupDescription(Quest, 12, "Sunto pointed me to the Tome of Tranix that lies near him in the library.")

	AddQuestStep(Quest, 40, "I need to read the Tome of Tranix.", 1, 100, "The Tome of Tranix lies on the floor a few steps from Tomekeeper Sunto. It is written in Krombral, the tongue of the giants.", 715)
	AddQuestStepCompleteAction(Quest, 40, "Step40Complete")
end

function Step40Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 40, "I read the Tome of Tranix.")
	UpdateQuestTaskGroupDescription(Quest, 13, "The tome says the Crown of King Tranix was sealed in a chest in the Chamber of the Speaker of Fates, deep in Solusek's Eye.")

	AddQuestStep(Quest, 41, "I need to examine the Chest of Tranix in the Chamber of the Speaker of Fates in Solusek's Eye.", 1, 100, "The Chest of Tranix lies in the Chamber of the Speaker of Fates, deep inside Solusek's Eye.", 11)
	AddQuestStepCompleteAction(Quest, 41, "Step41Complete")
end

function Step41Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 41, "I examined the Chest of Tranix.")
	UpdateQuestTaskGroupDescription(Quest, 14, "The chest is sealed by four circlets, each held by one of the masters of Solusek's Eye.")

	local group = "Four circlets will unseal the Chest of Tranix. Each is held by one of the masters of Solusek's Eye."
	AddQuestStepKill(Quest, 42, "I need to take a circlet from the Speaker of Fates.", 1, 100, group, 955, SPEAKER_OF_FATES)
	AddQuestStepKill(Quest, 43, "I need to take a circlet from the Castigator.", 1, 100, group, 955, CASTIGATOR)
	AddQuestStepKill(Quest, 44, "I need to take a circlet from Lord Crana.", 1, 100, group, 955, LORD_CRANA)
	AddQuestStepKill(Quest, 45, "I need to take a circlet from Onyxlam.", 1, 100, group, 955, ONYXLAM)
	for step = 42, 45 do
		AddQuestStepCompleteAction(Quest, step, "CircletFound" .. step)
	end
end

local CIRCLETS = {
	[42] = "the Speaker of Fates",
	[43] = "the Castigator",
	[44] = "Lord Crana",
	[45] = "Onyxlam",
}

local function CircletFound(Quest, Player, step)
	UpdateQuestStepDescription(Quest, step, "I took a circlet from " .. CIRCLETS[step] .. ".")
	if AllComplete(Player, 42, 45) then
		UpdateQuestTaskGroupDescription(Quest, 15, "I took all four circlets.")

		AddQuestStep(Quest, 46, "I need to return to the Chest of Tranix with the four circlets.", 1, 100, "With the four circlets I can open the Chest of Tranix in the Chamber of the Speaker of Fates.", 11)
		AddQuestStepCompleteAction(Quest, 46, "QuestComplete")
	end
end

for step = 42, 45 do
	_ENV["CircletFound" .. step] = function(Quest, QuestGiver, Player)
		CircletFound(Quest, Player, step)
	end
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 46, "I opened the Chest of Tranix.")
	UpdateQuestTaskGroupDescription(Quest, 16, "The four circlets opened the Chest of Tranix, and the crown of the fire giant king was inside.")
	UpdateQuestDescription(Quest, "Beginning with a broken goblin table, I followed a Sootfoot poem, an old goblin's tale, the bones of ten lost knights and an ancient tome to the Chest of Tranix in Solusek's Eye. The Crown of King Tranix, lost since the days of Lord Nagafen, is mine.")
	GiveQuestReward(Quest, Player)
end

-- Step N's completion function, so Reload can replay the steps a player has already completed.
local COMPLETE_ACTIONS = {
	[1] = "Step1Complete",
	[2] = "Step2Complete",
	[11] = "Step11Complete",
	[17] = "Step17Complete",
	[26] = "Step26Complete",
	[27] = "Step27Complete",
	[38] = "Step38Complete",
	[39] = "Step39Complete",
	[40] = "Step40Complete",
	[41] = "Step41Complete",
	[46] = "QuestComplete",
}
for step = 3, 10 do COMPLETE_ACTIONS[step] = "BannerFound" .. step end
for step = 12, 16 do COMPLETE_ACTIONS[step] = "StanzaFound" .. step end
for step = 18, 25 do COMPLETE_ACTIONS[step] = "RockFound" .. step end
for step = 28, 37 do COMPLETE_ACTIONS[step] = "BonesFound" .. step end
for step = 42, 45 do COMPLETE_ACTIONS[step] = "CircletFound" .. step end

function Reload(Quest, QuestGiver, Player, Step)
	local action = COMPLETE_ACTIONS[Step]
	if action ~= nil and _ENV[action] ~= nil then
		_ENV[action](Quest, QuestGiver, Player)
	end
end
