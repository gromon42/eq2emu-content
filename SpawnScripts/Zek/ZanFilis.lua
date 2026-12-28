--[[
    Script Name    : SpawnScripts/Zek/ZanFilis.lua
    Script Purpose : Zan Filis (1900012): calls Brother Raster for "The Teachings of Yoru" (9016), step 14
    Script Notes   : Brother Raster (99003121) is a temporary spawn with his own script (SpawnScripts/Zek/BrotherRaster.lua).
--]]
require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9016
local STEP = 14
local SPIRIT = 99003121
local SPIRIT_X = -20.0
local SPIRIT_Y = 75.4
local SPIRIT_Z = -366.0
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
		Say(NPC, "Mind the edge. It is a long way down.", Spawn)
	end
end

function Spirit1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Brother Raster kept watch from this tower until the orcs cut him down. He keeps watch still, and lets no one near. Cythan sent you? Then I will call him.")
	Dialog.AddOption("Call him forth.", "Spirit2")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Spirit2(NPC, Spawn)
	if SpiritNearby(NPC) then
		Say(NPC, "He is already here. Stand fast!", Spawn)
		return
	end
	local spirit = SpawnMob(GetZone(NPC), SPIRIT, false, SPIRIT_X, SPIRIT_Y, SPIRIT_Z, SPIRIT_HEADING)
	if spirit == nil then
		return
	end
	Say(NPC, "Brother Raster! Your watch is over!", Spawn)
	Attack(spirit, Spawn)
end
