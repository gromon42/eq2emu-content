--[[
	Script Name	: SpawnScripts/Rivervale/EthruiaTrigger.lua
	Script Purpose	: Invisible trigger for "The Reaching Blade of the Assassin" (9009), spawn 99005018.
	Script Notes	: When a player on step 6 comes within 10 meters and none of the encounter is up, spawns
			  Ethruia Aj'dora and two shadowed halflings (placed at 0%, so they never spawn on their own) and sets them on the player.
			  Checks on entering range and every ten seconds, so a wiped group can come back and retry.
--]]

local QUEST = 9009
local STEP = 6
local FIRST_STEP = 6
local RADIUS = 10
local ENCOUNTER = { 99005016, 99005017 }
local NAMED_LOCATION = 135005017
local ADD_LOCATIONS = { 135005018, 135005019 }
local SCAN_MS = 10000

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
	if not HasQuest(Player, QUEST) then
		return
	end
	-- FIRST_STEP..STEP are steps that run in parallel: STEP is open when the quest has reached
	-- that set and STEP itself is not complete yet.
	local current = GetQuestStep(Player, QUEST)
	if current < FIRST_STEP or current > STEP or QuestStepIsComplete(Player, QUEST, STEP) then
		return
	end
	if IsDead(Player) then
		return
	end
	for _, spawn_id in ipairs(ENCOUNTER) do
		if AnyAlive(NPC, spawn_id) then
			return
		end
	end

	local zone = GetZone(NPC)
	local named = SpawnByLocationID(zone, NAMED_LOCATION)
	if named ~= nil then
		Shout(named, "Verishu was careless. I am not.")
		Attack(named, Player)
	end
	for _, location in ipairs(ADD_LOCATIONS) do
		local add = SpawnByLocationID(zone, location)
		if add ~= nil then
			Attack(add, Player)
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

function IsDead(Player)
	return not IsAlive(Player)
end
