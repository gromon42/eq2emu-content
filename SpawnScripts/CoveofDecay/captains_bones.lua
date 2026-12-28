--[[
    Script Name    : SpawnScripts/CoveofDecay/captains_bones.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : captains_bones (2500009), pile of bones in the fire pit on the beach of the Cove of Decay.
                   : "Stiletto's Orders Intercepted" (9006) step 3: placing the partially digested hand in the
                   : flames raises Captain Ulssissaris (99002002). On step 4, if he is not up, the ashes can be
                   : stirred to call him again (so a wipe or a despawn never blocks the quest).
--]]

local StilettosOrders = 9006
local DIGESTED_HAND = 2361
local CAPTAIN_ULSSISSARIS = 99002002

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	local step = 0
	if HasQuest(Spawn, StilettosOrders) then
		step = GetQuestStep(Spawn, StilettosOrders)
	end

	local conversation = CreateConversation()
	if step == 3 and HasItem(Spawn, DIGESTED_HAND, 1) then
		AddConversationOption(conversation, "Place the hand in the flames.", "PlaceHand")
		AddConversationOption(conversation, "Leave the bones alone.", "CloseConversation")
		StartDialogConversation(conversation, 1, NPC, Spawn, "Charred bones lie heaped among the embers of the fire pit. The flames flicker green whenever you bring the corroded hand near them.")
	elseif step == 4 and not CaptainIsUp(NPC) then
		AddConversationOption(conversation, "Stir the ashes.", "StirAshes")
		AddConversationOption(conversation, "Leave the bones alone.", "CloseConversation")
		StartDialogConversation(conversation, 1, NPC, Spawn, "The fire pit still burns with a sickly green light. Something here is not yet at rest.")
	else
		AddConversationOption(conversation, "Leave the bones alone.", "CloseConversation")
		StartDialogConversation(conversation, 1, NPC, Spawn, "Charred bones lie heaped among the embers of the fire pit.")
	end
end

function PlaceHand(NPC, Spawn)
	CloseConversation(NPC, Spawn)
	if GetQuestStep(Spawn, StilettosOrders) ~= 3 or not HasItem(Spawn, DIGESTED_HAND, 1) then
		return
	end
	RemoveItem(Spawn, DIGESTED_HAND, 1)
	SendMessage(Spawn, "You place the hand in the flames. The fire roars green and the bones begin to rattle and rise!", "red")
	RaiseCaptain(NPC, Spawn)
	SetStepComplete(Spawn, StilettosOrders, 3)
end

function StirAshes(NPC, Spawn)
	CloseConversation(NPC, Spawn)
	if GetQuestStep(Spawn, StilettosOrders) ~= 4 then
		return
	end
	SendMessage(Spawn, "You stir the ashes. The bones rattle and rise once more!", "red")
	RaiseCaptain(NPC, Spawn)
end

function CaptainIsUp(NPC)
	local captain = GetSpawn(NPC, CAPTAIN_ULSSISSARIS)
	return captain ~= nil and IsAlive(captain)
end

function RaiseCaptain(NPC, Spawn)
	if CaptainIsUp(NPC) then
		return
	end
	local captain = SpawnMob(GetZone(NPC), CAPTAIN_ULSSISSARIS, false, GetX(NPC) + 3, GetY(NPC), GetZ(NPC) + 3, GetHeading(NPC))
	if captain ~= nil then
		Attack(captain, Spawn)
	end
end
