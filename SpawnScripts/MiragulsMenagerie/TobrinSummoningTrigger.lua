--[[
	Script Name	: SpawnScripts/MiragulsMenagerie/TobrinSummoningTrigger.lua
	Script Purpose	: Invisible trigger in the summoning room for "An Eye for Power" (9012), spawn 99005038.
	Script Notes	: For a player in the room, depending on the step:
			  10: spawns the shade of Tobrin and its four guardians if the shade is not up;
			  11: spawns the eyepatch chest if it is not there (the shade's death spawns it the first time);
			  12: spawns Master T'Lys and his six minions if no minion is up (the chest spawns them the first time).
			  Everything it spawns is placed at 0%, so it never spawns on its own.
--]]

local QUEST = 9012
local RADIUS = 30
local SCAN_MS = 10000

local SHADE = 99005034
local SHADE_LOCATION = 135005034
local GUARDIAN = 99005035
local GUARDIAN_LOCATIONS = { 135005035, 135005036, 135005037, 135005038 }
local CHEST = 99005039
local CHEST_LOCATION = 135005047
local TLYS = 99005036
local TLYS_LOCATION = 135005039
local MINION = 99005037
local MINION_LOCATIONS = { 135005040, 135005041, 135005042, 135005043, 135005044, 135005045 }

function spawn(NPC)
	SpawnSet(NPC, "targetable", 0)
	SpawnSet(NPC, "show_name", 0)
	SetPlayerProximityFunction(NPC, RADIUS, "InRange", "LeaveRange")
	AddTimer(NPC, SCAN_MS, "Scan")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	Check(NPC, Spawn)
end

function LeaveRange(NPC, Spawn)
end

function Scan(NPC)
	local players = GetPlayersInZone(GetZone(NPC))
	if players ~= nil then
		for _, player in pairs(players) do
			if GetDistance(NPC, player) <= RADIUS then
				Check(NPC, player)
			end
		end
	end
	AddTimer(NPC, SCAN_MS, "Scan")
end

function Check(NPC, Player)
	if not IsAlive(Player) or not HasQuest(Player, QUEST) then
		return
	end

	local step = GetQuestStep(Player, QUEST)
	if step == 10 then
		SpawnShade(NPC, Player)
	elseif step == 11 then
		SpawnChest(NPC)
	elseif step == 12 then
		SpawnAmbush(NPC, Player)
	end
end

function SpawnShade(NPC, Player)
	if AnyAlive(NPC, SHADE) or AnyAlive(NPC, GUARDIAN) then
		return
	end

	local zone = GetZone(NPC)
	local shade = SpawnByLocationID(zone, SHADE_LOCATION)
	if shade ~= nil then
		Shout(shade, "Who dares disturb the domain of Tobrin?")
		Attack(shade, Player)
	end
	for _, location in ipairs(GUARDIAN_LOCATIONS) do
		local guardian = SpawnByLocationID(zone, location)
		if guardian ~= nil then
			Attack(guardian, Player)
		end
	end
end

function SpawnChest(NPC)
	if AnySpawned(NPC, CHEST) then
		return
	end
	SpawnByLocationID(GetZone(NPC), CHEST_LOCATION)
end

function SpawnAmbush(NPC, Player)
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

function AnySpawned(NPC, SpawnID)
	local spawns = GetSpawnListBySpawnID(NPC, SpawnID)
	return spawns ~= nil and #spawns > 0
end
