--[[
    Script Name    : SpawnScripts/VerminsSnye_Classic/CryptcleanerRemy.lua
    Script Author  : Neifion, betrayal added for Eternal Pigs (feedback #85)
    Script Date    : 2024.04.24 10:04:19
    Script Purpose : Cryptcleaner Remy, Cordun's partner. Takes the code phrase (Qeynos to Freeport - Part 1),
                   : gives Part 2 and sends the player into the Queen's Private Chamber. Also used by Remy in VerminSnye_KoS.
--]]
require "SpawnScripts/Generic/NPCModule"
require "SpawnScripts/Generic/DialogModule"

local PART1 = 5894
local PART2 = 5895

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
	ProvidesQuest(NPC, PART2)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, PART2) then
		Retry(NPC, Spawn)
	elseif HasQuest(Spawn, PART1) and GetQuestStep(Spawn, PART1) == 1 then
		Dialog1(NPC, Spawn)
	elseif HasCompletedQuest(Spawn, PART1) and not HasCompletedQuest(Spawn, PART2) then
		Offer(NPC, Spawn)
	else
		PlayFlavor(NPC, "", "Mind the muck.  These crypts don't clean themselves.", "", 0, 0, Spawn)
	end
end

function Dialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Crypts to sweep, rats to chase.  Busy, busy.  What do you want?")
	Dialog.AddOption("Only the darkness will save you.", "Code")
	Dialog.AddOption("Nothing.  Sorry to bother you.")
	Dialog.Start()
end

function Code(NPC, Spawn)
	SetStepComplete(Spawn, PART1, 1)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Keep your voice down!  So Cordun found someone after all.  Listen.  The Queen's bodyguard carries the only key to the royal vaults.  One quick strike and we are all rich, on a ship to Freeport before anyone knows.  But once you do this, you can never show your face in Qeynos again.")
	Dialog.AddOption("I want what I deserve.  Tell me what to do.", "Offer")
	Dialog.AddOption("I've changed my mind.")
	Dialog.Start()
end

function Offer(NPC, Spawn)
	if GetLevel(Spawn) < 18 then
		OfferQuest(NPC, Spawn, PART2)
	else
		TooLate(NPC, Spawn)
	end
end

function Retry(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Still here?  The guard changes soon.  I'll get you into the palace.  Find the bodyguard and be quick about it.")
	Dialog.AddOption("I'm ready.", "Ready")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Ready(NPC, Spawn)
	if GetLevel(Spawn) >= 18 then
		TooLate(NPC, Spawn)
		return
	end

	CastSpell(NPC, 95, 1, 1, NPC)
	ApplySpellVisual(Spawn, 73)
	AddTimer(NPC, 2500, "Port", 1, Spawn)
end

function Port(NPC, Spawn)
	local chamber = GetZone("QueensPrivateChamber")
	Zone(chamber, Spawn, 1.5, -2, 7.5, 180)
end

function TooLate(NPC, Spawn)
	CloseConversation(NPC, Spawn)
	SendPopUpMessage(Spawn, "You are too late!  The job has already been done.", 250, 50, 50)
	SendMessage(Spawn, "You are too late!  The job has already been done.", "red")
	PlaySound(Spawn, "sounds/ui/ui_warning.wav", GetX(NPC), GetY(NPC), GetZ(NPC))
end
