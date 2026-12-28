--[[
    Script Name    : SpawnScripts/Rivervale/Burdop.lua
    Script Purpose : Burdop (2390113): calls Borbin the Prevailer for "The Teachings of Yoru" (9016), step 12
    Script Notes   : Borbin the Prevailer is also a permanent spawn here; this dialog calls a temporary copy when he is not up.
--]]
require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9016
local STEP = 12
local SPIRIT = 2390232
local SPIRIT_X = -17.9002
local SPIRIT_Y = 6.35489
local SPIRIT_Z = -213.513
local SPIRIT_HEADING = 0
local DISMISS_MS = 900000

function spawn(NPC)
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

local function SpiritNearby(NPC)
	local spirit = GetSpawn(NPC, SPIRIT)
	return spirit ~= nil and GetDistance(NPC, spirit) < 60
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if HasQuest(Spawn, QUEST_ID) and QuestStepIsComplete(Spawn, QUEST_ID, 11) and not QuestStepIsComplete(Spawn, QUEST_ID, STEP) then
		Spirit1(NPC, Spawn)
	else
		Say(NPC, "Lovely day on the hill, isn't it?", Spawn)
	end
end

function Spirit1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Borbin? Aye, I knew him, back when he was alive and kicking. His spirit still wanders this hill, angry as a hornet. Cythan sent you, didn't he? Shall I call him?")
	Dialog.AddOption("Call him forth.", "Spirit2")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Spirit2(NPC, Spawn)
	if SpiritNearby(NPC) then
		Say(NPC, "He's already here! Look sharp!", Spawn)
		return
	end
	local spirit = SpawnMob(GetZone(NPC), SPIRIT, false, SPIRIT_X, SPIRIT_Y, SPIRIT_Z, SPIRIT_HEADING)
	if spirit == nil then
		return
	end
	Say(NPC, "Borbin! Someone's come to set you free!", Spawn)
	Attack(spirit, Spawn)
	AddTimer(NPC, DISMISS_MS, "DismissSpirit")
end
