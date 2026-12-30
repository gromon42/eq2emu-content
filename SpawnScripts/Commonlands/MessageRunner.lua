--[[
    Script Name    : SpawnScripts/Commonlands/MessageRunner.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : The Message Runner, between the Freeport gates and the Crossroads. Qeynos to Freeport - Exile
                   : step 10 is his death. The wrong answer costs a 1 gold fine (2006), the right one starts the fight.
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/NPCModule"
require "SpawnScripts/Generic/PigsBetrayal"

local EXILE = 5896

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
	MovementLoopAddLocation(NPC, -800, -47.92, -200, 2, 5)
	MovementLoopAddLocation(NPC, -720, -40.59, -230, 2, 0)
	MovementLoopAddLocation(NPC, -640, -47.95, -260, 2, 5)
	MovementLoopAddLocation(NPC, -720, -40.59, -230, 2, 0)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasQuest(Spawn, EXILE) or GetQuestStep(Spawn, EXILE) ~= 10 then
		PlayFlavor(NPC, "", "Can't stop, urgent business.", "", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("What do you want?  I carry the Overlord's own dispatches.  Hold me up and the Militia will hear about it.  I see everything on this road and I never say a word.")
	Dialog.AddOption("I like the part about you not saying a word.  Ever.  Say goodbye to Freeport, friend.", "Fight")
	Dialog.AddOption("I only want to know who reads those dispatches before the Overlord does.", "Wrong")
	Dialog.Start()
end

function Fight(NPC, Spawn)
	PlayFlavor(NPC, "", "Matthias sent you!  I won't go quietly!", "", 0, 0, Spawn)
	Attack(NPC, Spawn)
end

function Wrong(NPC, Spawn)
	if PigsBetrayal.Fine(Spawn, 10000) then
		PlayFlavor(NPC, "", "Questions cost money on this road.  That's a gold piece for my silence.  Now leave me be.", "", 0, 0, Spawn)
	else
		PlayFlavor(NPC, "", "Questions cost money, and you're broke.  Leave me be.", "", 0, 0, Spawn)
	end
end
