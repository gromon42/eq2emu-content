--[[
	Script Name	: SpawnScripts/MiragulsMenagerie/AShadeOfTobrin.lua
	Script Purpose	: A shade of Tobrin, step 10 of "An Eye for Power" (9012), spawn 99005034.
	Script Notes	: Spawned by TobrinSummoningTrigger.lua. Its death brings out the eyepatch chest.
--]]

local CHEST = 99005039
local CHEST_LOCATION = 135005047

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	Say(NPC, "The eye of Tobrin is not for the living!")
end

function death(NPC, Spawn)
	local chests = GetSpawnListBySpawnID(NPC, CHEST)
	if chests == nil or #chests == 0 then
		SpawnByLocationID(GetZone(NPC), CHEST_LOCATION)
	end
end
