--[[
    Script Name    : SpawnScripts/QueensPrivateChamber/QueenAntoniaBayle.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Qeynos to Freeport - Part 2 ending. Once the bodyguard is dead the Queen waits with Cordun and Remy,
                   : lectures the would-be assassin, and the Jailer knocks the player out: the player becomes an exile
                   : and wakes up on the Antonica beach next to Yuri (revive point of zone 844).
                   : No 2006 text of this scene survives; the lines are written for the server.
--]]
require "SpawnScripts/Generic/PigsBetrayal"

local PART2 = 5895
local EXILE = 5896
local JAILER = 99100025
local CORDUN = 99100026
local REMY = 99100027

function spawn(NPC)
	SetTempVariable(NPC, "PigsSceneBusy", "0")
	SetPlayerProximityFunction(NPC, 11, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	InRange(NPC, Spawn)
end

function LeaveRange(NPC, Spawn)
end

function InRange(NPC, Spawn)
	if not IsPlayer(Spawn) or not IsAlive(Spawn) then
		return
	end

	if not HasCompletedQuest(Spawn, PART2) or HasQuest(Spawn, EXILE) or HasCompletedQuest(Spawn, EXILE) then
		return
	end

	if GetAlignment(Spawn) == PigsBetrayal.ALIGN_EXILE or GetTempVariable(NPC, "PigsSceneBusy") == "1" then
		return
	end

	SetTempVariable(NPC, "PigsSceneBusy", "1")
	FaceTarget(NPC, Spawn)
	PlayFlavor(NPC, "", "That is far enough.  Did you truly believe my own chambers would have no eyes?  Your friends told me everything.", "", 0, 0, Spawn)

	AddTimer(NPC, 7000, "CordunLine", 1, Spawn)
	AddTimer(NPC, 13000, "RemyLine", 1, Spawn)
	AddTimer(NPC, 19000, "Lecture", 1, Spawn)
	AddTimer(NPC, 30000, "Sentence", 1, Spawn)
	AddTimer(NPC, 35000, "Execute", 1, Spawn)
	AddTimer(NPC, 40000, "SceneDone", 1, Spawn)
end

function CordunLine(NPC, Spawn)
	local cordun = GetSpawn(NPC, CORDUN)

	if cordun ~= nil then
		FaceTarget(cordun, Spawn)
		PlayFlavor(cordun, "", "As we promised, Your Majesty.  The assassin, delivered to your door.", "bow", 0, 0, Spawn)
	end
end

function RemyLine(NPC, Spawn)
	local remy = GetSpawn(NPC, REMY)

	if remy ~= nil then
		FaceTarget(remy, Spawn)
		PlayFlavor(remy, "", "Gold to the vaults, ha!  You'd believe anything.  We'll take that reward now, Majesty.", "chuckle", 0, 0, Spawn)
	end
end

function Lecture(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	PlayFlavor(NPC, "", "You were raised under the protection of Qeynos.  You ate its bread and walked its streets in safety, and you repaid that kindness with a blade.  Qeynos has no place for you.", "no", 0, 0, Spawn)
end

function Sentence(NPC, Spawn)
	PlayFlavor(NPC, "", "Jailer.  Take this traitor from my sight.", "", 0, 0, Spawn)

	local jailer = GetSpawn(NPC, JAILER)

	if jailer ~= nil then
		FaceTarget(jailer, Spawn)
	end
end

function Execute(NPC, Spawn)
	if not IsAlive(Spawn) or GetZoneID(Spawn) ~= GetZoneID(NPC) then
		return
	end

	PigsBetrayal.Exile(Spawn, "Qeynos")

	local jailer = GetSpawn(NPC, JAILER)

	if jailer ~= nil then
		PlayFlavor(jailer, "", "", "attack", 0, 0, Spawn)
	end

	SendMessage(Spawn, "The Jailer strikes you down.", "red")
	KillSpawn(Spawn, jailer, 1)
end

function SceneDone(NPC, Spawn)
	SetTempVariable(NPC, "PigsSceneBusy", "0")
end
