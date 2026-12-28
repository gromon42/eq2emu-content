--[[
    Script Name    : SpawnScripts/TheChamberoftheKeeper/ScreamingMaceFalsetiki.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : The false idol (5930003) in The Chamber of the Keeper: touching it sets the harbingers of Fear
                   : on the player.
--]]

local HARBINGER = 5930001

function spawn(NPC)
	SpawnSet(NPC, "name", "an idol of the Keeper")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Player, SpellName)
	local woke = false
	local harbingers = GetSpawnListBySpawnID(NPC, HARBINGER)
	if harbingers ~= nil then
		for _, harbinger in pairs(harbingers) do
			if IsAlive(harbinger) and not IsInCombat(harbinger) then
				Attack(harbinger, Player)
				woke = true
			end
		end
	end

	if woke then
		SendMessage(Player, "The idol shrieks! The harbingers of Fear turn on you!", "red")
	else
		SendMessage(Player, "The idol is cold and silent.", "white")
	end
end
