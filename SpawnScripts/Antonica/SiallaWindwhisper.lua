--[[
    Script Name    : SpawnScripts/Antonica/SiallaWindwhisper.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Sialla Windwhisper, a youth near the Keep of the Gnollslayers tempted by Freeport. Freeport to Qeynos - Exile step 15.
--]]
require "SpawnScripts/Generic/DialogModule"

local EXILE = 5891

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasQuest(Spawn, EXILE) or GetQuestStep(Spawn, EXILE) ~= 15 then
		PlayFlavor(NPC, "", "Leave me be.  I'm thinking.", "", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The gnollslayers think I'm weak because I talk to the shadows.  A dark elf promised me real power in Freeport, if I bring him the keep's patrol routes.")
	Dialog.AddOption("That power has a price.  Whoever gives you the routes today gives your name to the Overlord tomorrow.", "Dialog2")
	Dialog.Start()
end

function Dialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You sound like you've paid it.")
	Dialog.AddOption("I have.  Keep your gift for the people who trust you.  It's worth more than anything Freeport will hand you.", "Convinced")
	Dialog.Start()
end

function Convinced(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 15)
	PlayFlavor(NPC, "", "...All right.  I'll stay.", "nod", 0, 0, Spawn)
end
