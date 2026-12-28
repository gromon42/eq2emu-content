--[[
	Script Name		: SpawnScripts/Rivervale/Franny.lua
	Script Purpose	: Franny (2390084) at the Fool's Gold: step 9 of the Heritage Quest "By Hook or by..." (9013),
					: the timed vegetable delivery from Rukir Pineleaf.
	Script Author	: Eternal Pigs
	Script Date		: 2026.12.12
--]]

require "SpawnScripts/Generic/DialogModule"

local ByHookOrBy = 9013
local VEGETABLE_VAR = "hq9013_vegetables"
local VEGETABLE_FRESH_SECONDS = 360

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, ByHookOrBy) and GetQuestStep(Spawn, ByHookOrBy) == 9 then
		DeliverVegetables(NPC, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Welcome to the Fool's Gold! Grab a seat, the stew's almost ready.")
	Dialog.AddOption("Thanks, Franny.")
	Dialog.Start()
end

function DeliverVegetables(NPC, Spawn)
	local given = tonumber((GetTempVariable(Spawn, VEGETABLE_VAR)))
	if given == nil or os.time() - given > VEGETABLE_FRESH_SECONDS then
		SetTempVariable(Spawn, VEGETABLE_VAR, nil)
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("Vegetables from Rukir? Ugh, look at them, they're wilted and brown! I can't cook with these. Tell Rukir to send me a fresh basket, and be quicker about it this time.")
		Dialog.AddOption("I'll go back to Rukir.")
		Dialog.Start()
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Vegetables from Rukir? How lovely, and so fresh! Let me try one of these carrots... mmm... oh. Oh, my stomach. Something's... not right...")
	Dialog.AddOption("Franny? Are you all right?", "FrannyFallsIll")
	Dialog.Start()
end

function FrannyFallsIll(NPC, Spawn)
	SetTempVariable(Spawn, VEGETABLE_VAR, nil)
	PlayFlavor(NPC, "", "", "sick", 0, 0, Spawn)
	SendMessage(Spawn, "Franny clutches her stomach and collapses into a chair, pale and shaking. The vegetables were poisoned! Rukir Pineleaf has some questions to answer.", "yellow")
	if GetQuestStep(Spawn, ByHookOrBy) == 9 then
		SetStepComplete(Spawn, ByHookOrBy, 9)
	end
end
