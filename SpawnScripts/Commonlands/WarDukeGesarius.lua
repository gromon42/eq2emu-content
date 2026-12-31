--[[
    Script Name    : SpawnScripts/Commonlands/WarDukeGesarius.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : War Duke Gesarius, a deserter waiting by the tent at the north entrance of the Yapping Maze.
                   : Qeynos to Freeport - Exile step 17 is his death; the 2006 answer starts the fight.
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/NPCModule"

local EXILE = 5896

function spawn(NPC, Spawn)
	NPCModule(NPC, Spawn)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasQuest(Spawn, EXILE) or GetQuestStep(Spawn, EXILE) ~= 17 then
		PlayFlavor(NPC, "", "Move along, citizen.  Militia business.", "", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You're not Militia.  Who sent you?  ...It doesn't matter.  By tomorrow I'll be in Qeynos, and everything I know about the Overlord's armies goes with me.  Step aside.")
	Dialog.AddOption("I'm not letting you make it to Qeynos alive, craven.  Now it's time for you to die.", "Fight")
	Dialog.Start()
end

function Fight(NPC, Spawn)
	PlayFlavor(NPC, "", "Then you die first!", "", 0, 0, Spawn)
	Attack(NPC, Spawn)
end
