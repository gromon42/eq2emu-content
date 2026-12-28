--[[
    Script Name    : SpawnScripts/TheChamberoftheKeeper/ScreamingMaceTruetiki.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : The true idol (5930004) in The Chamber of the Keeper: touching it awakens Gorfuzod the Keeper.
--]]

local GORFUZOD = 5930002

function spawn(NPC)
	SpawnSet(NPC, "name", "an idol of the Keeper")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Player, SpellName)
	local keepers = GetSpawnListBySpawnID(NPC, GORFUZOD)
	if keepers ~= nil then
		for _, keeper in pairs(keepers) do
			if IsAlive(keeper) and not IsInCombat(keeper) then
				SendMessage(Player, "The idol's eyes flare red. Gorfuzod the Keeper awakens!", "red")
				Attack(keeper, Player)
				return
			end
		end
	end

	SendMessage(Player, "The idol is cold and silent.", "white")
end
