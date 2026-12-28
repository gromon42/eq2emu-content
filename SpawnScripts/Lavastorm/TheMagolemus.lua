--[[
    Script Name    : SpawnScripts/Lavastorm/TheMagolemus.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : The Magolemus (1710005) for "Saving Soles" (9017), step 17. The Magolemus is not attackable in
                   : the database. When a player who has shut down all five spires comes near, it becomes
                   : attackable and attacks; on death it calls a Projection of Najena (99007006). It respawns
                   : from the database as not attackable again, and turns back to not attackable when it has been
                   : out of combat for ten minutes.
--]]

local SavingSoles = 9017
local PROJECTION = 99007006
local RESEAL_AFTER = 600000

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 30, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Player)
	if not HasQuest(Player, SavingSoles) or GetQuestStep(Player, SavingSoles) ~= 17 then
		return
	end

	if not IsAlive(NPC) or IsInCombat(NPC) then
		return
	end

	SpawnSet(NPC, "attackable", "1")
	SpawnSet(NPC, "show_level", "1")
	SendMessage(Player, "With its spires silent, the Magolemus shudders. Cracks of light run across its body, and it turns toward you!", "yellow")
	Attack(NPC, Player)
	AddTimer(NPC, RESEAL_AFTER, "Reseal")
end

-- Left alone (the player died or fled), the Magolemus goes back to being untouchable instead of staying open to
-- everyone until it is killed. A quest player who comes back within 30 m turns it again.
function Reseal(NPC)
	if not IsAlive(NPC) then
		return
	end

	if IsInCombat(NPC) then
		AddTimer(NPC, RESEAL_AFTER, "Reseal")
		return
	end

	SpawnSet(NPC, "attackable", "0")
	SpawnSet(NPC, "show_level", "0")
end

function LeaveRange(NPC, Player)
end

function death(NPC, Killer)
	local projection = GetSpawn(NPC, PROJECTION)
	if projection ~= nil then
		return
	end

	SpawnMob(GetZone(NPC), PROJECTION, 0, GetX(NPC), GetY(NPC), GetZ(NPC), GetHeading(NPC))
end
