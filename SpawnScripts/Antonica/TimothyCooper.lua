--[[
    Script Name    : SpawnScripts/Antonica/TimothyCooper.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Timothy Cooper, on his dock by the Caltorsis ruins. Freeport to Qeynos - Exile step 10.
                   : A greedy answer sends the player back to Vishra for the Penance for Failure (1 gold).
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

	if not HasQuest(Spawn, EXILE) or GetQuestStep(Spawn, EXILE) ~= 10 then
		PlayFlavor(NPC, "", "Mind the planks.  Half of them are rotten.", "", 0, 0, Spawn)
		return
	end

	if GetTempVariable(Spawn, "PigsBetrayalPenance") == "1" then
		PlayFlavor(NPC, "", "I've nothing to say to you.  Go and make your peace with Vishra.", "no", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Vishra sent you?  I didn't ask him for anything.  ...Fine.  My daughter went to the Coastal Grove for firewood three days ago and never came back.  The guards say a man called Felzik Dursin has been seen there with chains and a wagon.  I'm a cooper, not a fighter.  I have nothing to pay you with.")
	Dialog.AddOption("I don't want payment.  I'll find Felzik and bring her home.", "Good")
	Dialog.AddOption("Nobody risks their neck for free.  What's in it for me?", "Bad")
	Dialog.Start()
end

function Good(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 10)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You'd do that?  Then go, please.  He walks the woods south of the Windstalker village.  Tell Vishra I'm sorry I doubted him.")
	Dialog.AddOption("I'll find him.")
	Dialog.Start()
end

function Bad(NPC, Spawn)
	SetTempVariable(Spawn, "PigsBetrayalPenance", "1")
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Then you're no better than he is.  Get off my dock.")
	Dialog.AddOption("...")
	Dialog.Start()
end
