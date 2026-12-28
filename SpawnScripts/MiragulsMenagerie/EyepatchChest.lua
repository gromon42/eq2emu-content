--[[
	Script Name	: SpawnScripts/MiragulsMenagerie/EyepatchChest.lua
	Script Purpose	: The eyepatch chest, step 11 of "An Eye for Power" (9012), object 99005039.
	Script Notes	: Each player on step 11 examines it to complete the step. The first examine brings
			  Master T'Lys and his minions into the room (step 12); TobrinSummoningTrigger.lua brings them
			  back for a player who comes later. The chest leaves after ten minutes.
--]]

local QUEST = 9012
local STAY_MS = 600000
local TLYS = 99005036
local TLYS_LOCATION = 135005039
local MINION = 99005037
local MINION_LOCATIONS = { 135005040, 135005041, 135005042, 135005043, 135005044, 135005045 }

function spawn(NPC)
	AddTimer(NPC, STAY_MS, "Leave")
end

function respawn(NPC)
	spawn(NPC)
end

function Leave(NPC)
	Despawn(NPC)
end

function casted_on(NPC, Player, Command)
	if Command ~= "Examine" then
		return
	end
	if not HasQuest(Player, QUEST) or GetQuestStep(Player, QUEST) ~= 11 then
		SendMessage(Player, "The chest is empty.")
		return
	end

	SetStepComplete(Player, QUEST, 11)
	SendMessage(Player, "Beneath a layer of dust lies a black eyepatch stitched with silver runes: Tobrin's Mystical Eyepatch.")
	Ambush(NPC, Player)
end

function Ambush(NPC, Player)
	if AnyAlive(NPC, MINION) then
		return
	end

	local zone = GetZone(NPC)
	if not AnyAlive(NPC, TLYS) then
		local tlys = SpawnByLocationID(zone, TLYS_LOCATION)
		if tlys ~= nil then
			Shout(tlys, "Did you truly think I would let you walk out of here with Tobrin's eye?  Kill them!")
		end
	end
	for _, location in ipairs(MINION_LOCATIONS) do
		local minion = SpawnByLocationID(zone, location)
		if minion ~= nil then
			Attack(minion, Player)
		end
	end
end

function AnyAlive(NPC, SpawnID)
	local spawns = GetSpawnListBySpawnID(NPC, SpawnID)
	if spawns == nil then
		return false
	end
	for _, spawn in pairs(spawns) do
		if IsAlive(spawn) then
			return true
		end
	end
	return false
end
