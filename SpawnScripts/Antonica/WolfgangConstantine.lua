--[[
    Script Name    : SpawnScripts/Antonica/WolfgangConstantine.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Wolfgang Constantine, a youth at the Claymore Monument tempted by Freeport. Freeport to Qeynos - Exile step 14.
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

	if not HasQuest(Spawn, EXILE) or GetQuestStep(Spawn, EXILE) ~= 14 then
		PlayFlavor(NPC, "", "Leave me be.  I'm thinking.", "", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Look at this sword.  Somebody fought for Qeynos and all they got was a monument.  A man from Freeport told me the Overlord pays his soldiers in gold, not statues.")
	Dialog.AddOption("He pays them until he has no more use for them.  Then the Militia makes an example of them in the Commonlands.", "Dialog2")
	Dialog.Start()
end

function Dialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("And Qeynos is better?")
	Dialog.AddOption("Qeynos remembers the people who stood for it.  That's what this monument is.  Don't trade it for a purse.", "Convinced")
	Dialog.Start()
end

function Convinced(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 14)
	PlayFlavor(NPC, "", "...All right.  I'll stay.", "nod", 0, 0, Spawn)
end
