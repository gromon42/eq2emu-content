--[[
    Script Name    : SpawnScripts/Commonlands/MatthiasSiegemaker.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Matthias Siegemaker, mentor of the Qeynos to Freeport betrayal (Exile 5896, Conversion 5897,
                   : Acceptance 5914). Stands in the valley north of the Hidden Canyon griffon tower.
--]]
require "SpawnScripts/Generic/DialogModule"

local EXILE = 5896
local CONVERSION = 5897
local ACCEPTANCE = 5914

function spawn(NPC)
	ProvidesQuest(NPC, CONVERSION)
	ProvidesQuest(NPC, ACCEPTANCE)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, EXILE) then
		ExileDialog(NPC, Spawn, GetQuestStep(Spawn, EXILE))
	elseif HasQuest(Spawn, CONVERSION) and GetQuestStep(Spawn, CONVERSION) == 5 then
		ConversionDone(NPC, Spawn)
	elseif HasCompletedQuest(Spawn, EXILE) and not HasQuest(Spawn, CONVERSION) and not HasCompletedQuest(Spawn, CONVERSION) then
		OfferQuest(NPC, Spawn, CONVERSION)
	elseif HasCompletedQuest(Spawn, CONVERSION) and not HasQuest(Spawn, ACCEPTANCE) and not HasCompletedQuest(Spawn, ACCEPTANCE) then
		OfferQuest(NPC, Spawn, ACCEPTANCE)
	else
		PlayFlavor(NPC, "", "Unless you've come to bleed, move along.", "", 0, 0, Spawn)
	end
end

function ExileDialog(NPC, Spawn, step)
	if step == 2 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("Yuri sends me another stray.  Qeynos threw you out, so now you want Freeport.  Freeport doesn't want whiners.  It wants people who know how to hate.  The orcs of these lands are a good place to learn.  Kill them until you stop counting, and find the ones with names.  Then come back.")
		Dialog.AddOption("They will all die.", "Step2")
		Dialog.Start()
	elseif step == 9 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("You stink of orc blood.  Good.  Now something that needs a sharper knife.  A runner carries messages from Freeport to the Crossroads.  Someone pays him to share them with Qeynos.  Find him north of the road, and make sure he never says another word.")
		Dialog.AddOption("Consider it done.", "Step9")
		Dialog.Start()
	elseif step == 12 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("The cargomaster is dead and nobody saw a thing.  You are learning.  Now take what people hold dear.  A ring from Aethus Kasyu near the fallen orcs east of the docks, a medal from old Grandma Twirlwhizzer at the Crossroads, and a lucky shard from Stalker Granis south of the Ruins of Val'Marr.")
		Dialog.AddOption("They won't be keeping them.", "Step12")
		Dialog.Start()
	elseif step == 16 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("A ring, a medal and a shard.  Worthless, and that is the point.  Last task.  War Duke Gesarius is deserting to Qeynos with everything he knows.  He waits by the tent at the north entrance of the Yapping Maze.  He does not reach Qeynos.")
		Dialog.AddOption("He won't make it.", "Step16")
		Dialog.Start()
	elseif step == 18 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("The War Duke is dead.  You took his life without a second thought.  Now you understand Freeport.")
		Dialog.AddOption("I understand.", "Step18")
		Dialog.Start()
	else
		PlayFlavor(NPC, "", "You have your orders.", "", 0, 0, Spawn)
	end
end

function Step2(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 2)
end

function Step9(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 9)
end

function Step12(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 12)
end

function Step16(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 16)
end

function Step18(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 18)
	OfferQuest(NPC, Spawn, CONVERSION)
end

function ConversionDone(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The orc officers are dead and their blood will be in the mortar of our walls.  Freeport will open its gates to you.")
	Dialog.AddOption("At last.", "Conversion5")
	Dialog.Start()
end

function Conversion5(NPC, Spawn)
	SetStepComplete(Spawn, CONVERSION, 5)
	OfferQuest(NPC, Spawn, ACCEPTANCE)
end
