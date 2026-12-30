--[[
    Script Name    : SpawnScripts/Antonica/Yuri.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Yuri, on the beach where exiles from Qeynos wake up. Gives Qeynos to Freeport - Exile (5896).
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/PigsBetrayal"

local PART2 = 5895
local EXILE = 5896

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 15, "InRange", "LeaveRange")
	ProvidesQuest(NPC, EXILE)
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if HasCompletedQuest(Spawn, PART2) and not HasQuest(Spawn, EXILE) and not HasCompletedQuest(Spawn, EXILE) then
		PlayFlavor(NPC, "", "Psst!  You, the one who just washed up.  Over here.", "beckon", 0, 0, Spawn)
	end
end

function LeaveRange(NPC, Spawn)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, PART2) and not HasQuest(Spawn, EXILE) and not HasCompletedQuest(Spawn, EXILE) then
		PigsBetrayal.Exile(Spawn, "Qeynos")
		OfferQuest(NPC, Spawn, EXILE)
	elseif HasQuest(Spawn, EXILE) and GetQuestStep(Spawn, EXILE) == 1 then
		Dialog1(NPC, Spawn)
	else
		PlayFlavor(NPC, "", "Watch out for the treants.  They don't like company.", "", 0, 0, Spawn)
	end
end

function Dialog1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Jailer dumps them here, the ones the Queen doesn't want to look at.  Most stay on the sand and cry.  You don't look like the crying sort.  Qeynos is closed to you now.  If you want a home, go to the Commonlands and find Matthias Siegemaker.  He collects people like you.")
	Dialog.AddOption("Where do I find him?", "Dialog2")
	Dialog.Start()
end

function Dialog2(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 1)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Hidden in a valley north of the Hidden Canyon griffon tower, killing cutthroats for fun.  Take the Thundering Steppes to Nektulos and run.  Don't stop for anything.")
	Dialog.AddOption("Thank you, Yuri.")
	Dialog.Start()
end
