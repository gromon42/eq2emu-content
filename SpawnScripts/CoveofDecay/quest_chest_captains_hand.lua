--[[
    Script Name    : SpawnScripts/CoveofDecay/quest_chest_captains_hand.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : quest_chest_captains_hand (2500010), chest on the sea floor beneath the Octagorgon.
                   : "Stiletto's Orders Intercepted" (9006) step 2: gives a partially digested hand (2361).
--]]

local StilettosOrders = 9006
local DIGESTED_HAND = 2361

function spawn(NPC)
	SpawnSet(NPC, "show_command_icon", 1)
	SpawnSet(NPC, "display_hand_icon", 1)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if not HasQuest(Spawn, StilettosOrders) or GetQuestStep(Spawn, StilettosOrders) ~= 2 then
		SendMessage(Spawn, "The waterlogged chest holds nothing but silt and broken shells.", "white")
		return
	end

	if not HasItem(Spawn, DIGESTED_HAND, 1) then
		SummonItem(Spawn, DIGESTED_HAND, 1)
	end
	SendMessage(Spawn, "Wedged among the rotted planks of the chest is a corroded, partially digested hand. A tarnished captain's ring still clings to one finger.", "yellow")
	SetStepComplete(Spawn, StilettosOrders, 2)
end
