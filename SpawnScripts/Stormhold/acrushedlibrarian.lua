--[[
    Script Name    : SpawnScripts/Stormhold/acrushedlibrarian.lua
    Script Author  : lordpazuzu
    Script Date    : 2025.04.19 03:04:54
    Script Purpose : a crushed librarian (150279), Stormhold library
                   : 2026.12.30 Eternal Pigs: offers "A Key to the Past" (9321) and completes its chat steps
                   : (2, 4, 8 and 11).
--]]
require "SpawnScripts/Generic/NPCModule"

local KeyToThePast = 9321

local REPLIES = {
	[2] = "The squire's pages... yes. He wrote of the knights' secret, of a tomb beneath the halls where the bravest were laid to rest. But a squire knew only rumors. The knights wrote more. Bring me the pages of the knight's journal.",
	[4] = "The 21st page... and the 28th. The tomb was sealed by Lord Chesgard himself, and only his household knew how it was opened. Guard Captain Hess and Lord Androus kept the secret to the end, and Lady Chesgard wrote it down. Slay the two knights and find her journal; the zombie handmaidens that were once her servants may still carry it.",
	[8] = "Lady Chesgard's own hand! The key... she hid it at the foot of the first statue on the right of the entrance hall, where no one would think to look. Take it, and find the grate in the floor of the halls below. Enter the Tomb of Valor, then come back to me.",
	[11] = "You have opened the Tomb of Valor. After all these years... Take this. It was mine when I still had a body to wear it. The past is yours now.",
}

function spawn(NPC, Spawn)
    NPCModule(NPC, Spawn)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, KeyToThePast) then
		local step = GetQuestStep(Spawn, KeyToThePast)
		local conversation = CreateConversation()
		AddConversationOption(conversation, "I understand.")
		if REPLIES[step] ~= nil then
			StartConversation(conversation, NPC, Spawn, REPLIES[step])
			SetStepComplete(Spawn, KeyToThePast, step)
		else
			StartConversation(conversation, NPC, Spawn, "The answers must lie within the journals of those who dug deeply beneath the cells. Go on, find them.")
		end
		return
	end

	if CanReceiveQuest(Spawn, KeyToThePast) then
		local conversation = CreateConversation()
		AddConversationOption(conversation, "What answers?", "Answers")
		AddConversationOption(conversation, "Rest in peace.")
		StartConversation(conversation, NPC, Spawn, "Crushed... crushed under the weight of all these books. And still I cannot find the answers.")
		return
	end

	local conversation = CreateConversation()
	AddConversationOption(conversation, "Rest in peace.")
	StartConversation(conversation, NPC, Spawn, "So many books, and so little left of me to read them.")
end

function Answers(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	local conversation = CreateConversation()
	AddConversationOption(conversation, "I will find the journals.", "Offer")
	AddConversationOption(conversation, "Not now.")
	StartConversation(conversation, NPC, Spawn, "The way into the Tomb of Valor, where the greatest Knights of Thunder were laid to rest. The answers must lie within the journals of those who dug deeply beneath the cells. Begin with the squires near the Chessboard: one of them kept a journal.")
end

function Offer(NPC, Spawn)
	if CanReceiveQuest(Spawn, KeyToThePast) then
		OfferQuest(NPC, Spawn, KeyToThePast)
	end
end
