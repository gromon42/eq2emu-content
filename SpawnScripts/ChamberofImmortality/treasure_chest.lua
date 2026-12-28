--[[
    Script Name    : SpawnScripts/ChamberofImmortality/treasure_chest.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : treasure_chest (2570008), chest in the small room off the Chamber of Immortality.
                   : The object has no command in the database; this adds "Search the chest".
                   : "Stiletto's Orders Intercepted" (9006) step 9: needs the Shroud of the Manastone.
--]]

local StilettosOrders = 9006
local SHROUD = 20898

function spawn(NPC)
	AddPrimaryEntityCommand(nil, NPC, "Search the chest", 5, "search_chest", "", 0, 0)
	SpawnSet(NPC, "show_command_icon", 1)
	SpawnSet(NPC, "display_hand_icon", 1)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if not HasQuest(Spawn, StilettosOrders) or GetQuestStep(Spawn, StilettosOrders) ~= 9 then
		SendMessage(Spawn, "The chest has been picked clean.", "white")
		return
	end

	if not HasItem(Spawn, SHROUD, 1) then
		SendMessage(Spawn, "A small stone hums with raw power at the bottom of the chest. It stings your fingers when you reach for it. You will need the Shroud of the Manastone to carry it.", "red")
		return
	end

	SendMessage(Spawn, "You wrap the humming stone in the Shroud of the Manastone and lift it from the chest.", "yellow")
	SetStepComplete(Spawn, StilettosOrders, 9)
end
