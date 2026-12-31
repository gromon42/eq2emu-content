--[[
    Script Name    : SpawnScripts/Antonica/FelzikDursin.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Felzik Dursin, a slaver walking the woods south of the Windstalker village.
                   : Not aggressive until spoken to during Freeport to Qeynos - Exile (step 11 is his death).
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/NPCModule"

local EXILE = 5891

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
	MovementLoopAddLocation(NPC, -2200, -20.41, -300, 2, 8)
	MovementLoopAddLocation(NPC, -2185, -20.85, -285, 2, 0)
	MovementLoopAddLocation(NPC, -2170, -21.46, -300, 2, 8)
	MovementLoopAddLocation(NPC, -2185, -20.93, -318, 2, 0)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasQuest(Spawn, EXILE) or GetQuestStep(Spawn, EXILE) ~= 11 then
		PlayFlavor(NPC, "", "Keep walking, friend.  Nothing to see here.", "", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Lost?  The road's that way.  Unless you're buying.  I've got strong backs for the mines of Freeport, cheap, no questions asked.")
	Dialog.AddOption("Where is Timothy Cooper's daughter?", "Confront")
	Dialog.Start()
end

function Confront(NPC, Spawn)
	PlayFlavor(NPC, "", "Cooper's brat?  Sold and shipped.  And you'll fetch a better price than she did!", "", 0, 0, Spawn)
	SpawnSet(NPC, "attackable", 1)
	Attack(NPC, Spawn)
end
