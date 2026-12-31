--[[
    Script Name    : SpawnScripts/Antonica/DarvinGallowyn.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Darvin Gallowyn, a youth by the Oracle Tower tempted by Freeport. Freeport to Qeynos - Exile step 13.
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

	if not HasQuest(Spawn, EXILE) or GetQuestStep(Spawn, EXILE) ~= 13 then
		PlayFlavor(NPC, "", "Leave me be.  I'm thinking.", "", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The oracles talk and talk.  In Freeport they say a strong man takes what he wants and nobody lectures him.  I'm thinking of going.")
	Dialog.AddOption("I was born in Freeport.  Strength there means stepping on whoever is below you, until someone steps on you.", "Dialog2")
	Dialog.Start()
end

function Dialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You'd know?  ...Then why did you leave?")
	Dialog.AddOption("Because I watched what it made of me.  Stay, and learn from the oracles while you can.", "Convinced")
	Dialog.Start()
end

function Convinced(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 13)
	PlayFlavor(NPC, "", "...All right.  I'll stay.", "nod", 0, 0, Spawn)
end
