--[[
    Script Name    : SpawnScripts/Feerrott/Tarnis.lua
    Script Purpose : Tarnis (1210186): calls Sartar the Unrivaled for "The Teachings of Yoru" (9016), step 15
    Script Notes   : Sartar the Unrivaled (99003122) is a temporary spawn with his own script (SpawnScripts/Feerrott/SartartheUnrivaled.lua).
--]]
require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9016
local STEP = 15
local SPIRIT = 99003122
local SPIRIT_X = -1860.0
local SPIRIT_Y = -23.0
local SPIRIT_Z = 740.0
local SPIRIT_HEADING = 0

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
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
		Say(NPC, "Stay away from the temple, stranger. Nothing good comes out of it.", Spawn)
	end
end

function Spirit1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Sartar the Unrivaled... none could best him in life, and none have bested him since. His spirit lingers by this stream. Are you sure you want me to call him? Find something to put your back against.")
	Dialog.AddOption("Call him forth.", "Spirit2")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Spirit2(NPC, Spawn)
	if SpiritNearby(NPC) then
		Say(NPC, "He is already here! Brace yourself!", Spawn)
		return
	end
	local spirit = SpawnMob(GetZone(NPC), SPIRIT, false, SPIRIT_X, SPIRIT_Y, SPIRIT_Z, SPIRIT_HEADING)
	if spirit == nil then
		return
	end
	Say(NPC, "Sartar! A challenger has come!", Spawn)
	Attack(spirit, Spawn)
end
