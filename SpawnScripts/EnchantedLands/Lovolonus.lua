--[[
    Script Name    : SpawnScripts/EnchantedLands/Lovolonus.lua
    Script Purpose : Lo'volonus (390239): calls Oodan the Tranquil for "The Teachings of Yoru" (9016), step 13
    Script Notes   : Original author Cynnar (2015); keeps the original greeting. Oodan the Tranquil is also a permanent spawn here; this dialog calls a temporary copy when he is not up.
--]]
require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9016
local STEP = 13
local SPIRIT = 390524
local SPIRIT_X = -94.1304
local SPIRIT_Y = 31.0987
local SPIRIT_Z = -1130.94
local SPIRIT_HEADING = 0
local DISMISS_MS = 900000

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 10, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

-- The spirit is also a permanent spawn here. The copy called by this dialog has no spawn location;
-- it goes away after 15 minutes unless it is fighting.
function DismissSpirit(NPC)
	local spirit = GetSpawn(NPC, SPIRIT)
	if spirit == nil or GetSpawnLocationID(spirit) ~= 0 then
		return
	end
	if IsInCombat(spirit) then
		AddTimer(NPC, DISMISS_MS, "DismissSpirit")
	else
		Despawn(spirit)
	end
end

function InRange(NPC, Spawn)
end

function LeaveRange(NPC, Spawn)
end

local function SpiritNearby(NPC)
	local spirit = GetSpawn(NPC, SPIRIT)
	return spirit ~= nil and GetDistance(NPC, spirit) < 60
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if HasQuest(Spawn, QUEST_ID) and QuestStepIsComplete(Spawn, QUEST_ID, 11) and not QuestStepIsComplete(Spawn, QUEST_ID, STEP) then
		Spirit1(NPC, Spawn)
	else
		local conversation = CreateConversation()
		PlayFlavor(NPC, "voiceover/english/oodan_the_tranquil/enchanted/oodan000.mp3", "", "", 1489187634, 2222979196, Spawn)
		AddConversationOption(conversation, "Words to live by.")
		StartConversation(conversation, NPC, Spawn, "Control your emotions and you will control your destiny.")
	end
end

function Spirit1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Oodan was the calmest soul I ever knew. Now his spirit knows only rage. You come from Cythan... You would free him? Then I will call him.")
	Dialog.AddOption("Call him forth.", "Spirit2")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Spirit2(NPC, Spawn)
	if SpiritNearby(NPC) then
		Say(NPC, "Oodan is already here. Calm yourself, and fight.", Spawn)
		return
	end
	local spirit = SpawnMob(GetZone(NPC), SPIRIT, false, SPIRIT_X, SPIRIT_Y, SPIRIT_Z, SPIRIT_HEADING)
	if spirit == nil then
		return
	end
	Say(NPC, "Oodan! Wake, and be free!", Spawn)
	Attack(spirit, Spawn)
	AddTimer(NPC, DISMISS_MS, "DismissSpirit")
end
