--[[
    Script Name    : SpawnScripts/Nektropos1/BillyCourtyard.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Billy in the main courtyard (99001101), summoned by ZoneScripts/NektroposCastle.lua on
                   : step 5 of "A Missing Mask" (9005). For five gold he tells who took the mask.
--]]

require "SpawnScripts/Generic/DialogModule"

local A_MISSING_MASK = 9005
local FIVE_GOLD = 50000
local EXPIRE_MS = 600000

function spawn(NPC)
	AddTimer(NPC, EXPIRE_MS, "Vanish")
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if GetQuestStep(Spawn, A_MISSING_MASK) ~= 5 then
		PlayFlavor(NPC, "", "Go away! I'm playing!", "", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Hee hee! You found me! You're not very good at this game, you know. I saw who took the shiny mask out of the box. I'll tell you... if you give me five gold pieces!")
	Dialog.AddEmote("giggle")
	Dialog.AddOption("Fine. Here are five gold pieces.", "PayBilly")
	Dialog.AddOption("Tell me right now, you little brat!", "YellAtBilly")
	Dialog.Start()
end

function PayBilly(NPC, Spawn)
	if GetQuestStep(Spawn, A_MISSING_MASK) ~= 5 then
		return
	end

	if not HasCoin(Spawn, FIVE_GOLD) or not RemoveCoin(Spawn, FIVE_GOLD) then
		PlayFlavor(NPC, "", "You don't have five gold pieces! Liar, liar!", "", 0, 0, Spawn)
		return
	end

	SetStepComplete(Spawn, A_MISSING_MASK, 5)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ooh, shiny! All right, all right. It was the froglok! The sneaky one that Lord Everling locked up in the jail. He came for the mask, but Lord Everling caught him, and now he's all icky and dead-ish. Hee hee! Bye!")
	Dialog.AddEmote("giggle")
	Dialog.AddOption("The jail, then.")
	Dialog.Start()
	AddTimer(NPC, 10000, "Vanish")
end

function YellAtBilly(NPC, Spawn)
	PlayFlavor(NPC, "", "Waaah! You're mean! I'm not telling you anything unless you pay me!", "cry", 0, 0, Spawn)
end

function Vanish(NPC)
	Despawn(NPC)
end
