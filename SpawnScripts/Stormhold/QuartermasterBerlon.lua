--[[
	Script Name		: SpawnScripts/Stormhold/QuartermasterBerlon.lua
	Script Purpose	: Quartermaster Berlon (150009 and 150226, one spawn location), Stormhold first level: offers
					: the three repeatable 2006 "Cleansing" quests (9318-9320) and completes their return step.
	Script Author	: Eternal Pigs
	Script Date		: 2026.12.30
--]]

local CLEANSINGS = {
	{ id = 9318, back = 4, option = "What filth do you want cleansed?", ask = "Vermin crawl through these halls, feeding on what is left of us. Dispatch five centipedes, five oozes and five kohlrats. Cleanse the filth, so that my soul may begin to rest." },
	{ id = 9319, back = 10, option = "How can I cleanse the corruption?", ask = "My brothers in arms are corrupted, every rank of them. Put them to rest: four sentries, four squires, four knights, four cavaliers and four crusaders, two storm lords, two squalls, two torrents and a tempest." },
	{ id = 9320, back = 2, option = "Who is the enemy?", ask = "The bone blood goblins have dug into the lowest halls of Stormhold. Slay six of their soldiers and drive them back into the dark." },
}

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	for _, cleansing in ipairs(CLEANSINGS) do
		if HasQuest(Spawn, cleansing.id) and GetQuestStep(Spawn, cleansing.id) == cleansing.back then
			SetStepComplete(Spawn, cleansing.id, cleansing.back)
			local conversation = CreateConversation()
			AddConversationOption(conversation, "Rest easy, Quartermaster.")
			StartConversation(conversation, NPC, Spawn, "You have done well. My soul is a little lighter. Take this; it was of value once, and may be again.")
			return
		end
	end

	local conversation = CreateConversation()
	local offered = false
	for _, cleansing in ipairs(CLEANSINGS) do
		if CanReceiveQuest(Spawn, cleansing.id) then
			AddConversationOption(conversation, cleansing.option, "Ask" .. cleansing.id)
			offered = true
		end
	end
	AddConversationOption(conversation, "Farewell.")
	if offered then
		StartConversation(conversation, NPC, Spawn, "I kept the stores of this keep once. Now I keep only my regrets. If you would help a dead man find his rest, there is much to be cleansed.")
	else
		StartConversation(conversation, NPC, Spawn, "Stormhold is not yet clean. Finish what you have begun.")
	end
end

local function Ask(NPC, Spawn, quest_id)
	FaceTarget(NPC, Spawn)
	for _, cleansing in ipairs(CLEANSINGS) do
		if cleansing.id == quest_id then
			local conversation = CreateConversation()
			AddConversationOption(conversation, "I will do it.", "Give" .. quest_id)
			AddConversationOption(conversation, "Not now.")
			StartConversation(conversation, NPC, Spawn, cleansing.ask)
		end
	end
end

local function Give(NPC, Spawn, quest_id)
	if CanReceiveQuest(Spawn, quest_id) then
		OfferQuest(NPC, Spawn, quest_id)
	end
end

function Ask9318(NPC, Spawn)
	Ask(NPC, Spawn, 9318)
end

function Ask9319(NPC, Spawn)
	Ask(NPC, Spawn, 9319)
end

function Ask9320(NPC, Spawn)
	Ask(NPC, Spawn, 9320)
end

function Give9318(NPC, Spawn)
	Give(NPC, Spawn, 9318)
end

function Give9319(NPC, Spawn)
	Give(NPC, Spawn, 9319)
end

function Give9320(NPC, Spawn)
	Give(NPC, Spawn, 9320)
end
