--[[
    Script Name    : SpawnScripts/Lavastorm/aProjectionofNajena.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : A Projection of Najena (99007006), called by the death of the Magolemus. Step 17 of "Saving
                   : Soles" (9017). Fades after three minutes.
--]]
require "SpawnScripts/Generic/DialogModule"

local SavingSoles = 9017

function spawn(NPC)
	AddTimer(NPC, 180000, "Fade")
	Say(NPC, "Who dares destroy my creation?")
end

function respawn(NPC)
	spawn(NPC)
end

function Fade(NPC)
	Say(NPC, "We will meet again, little thief.")
	Despawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasQuest(Spawn, SavingSoles) and GetQuestStep(Spawn, SavingSoles) == 17 then
		Projection(NPC, Spawn)
	else
		PlayFlavor(NPC, "", "You are beneath my notice.", "", 0, 0, Spawn)
	end
end

function Projection(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("So, you are the one who silenced my spires and broke my Magolemus. And all for a pair of old boots? How small mortal ambitions are.")
	Dialog.AddOption("The power you stole belongs in those boots.", "Projection2")
	Dialog.Start()
end

function Projection2(NPC, Spawn)
	SetStepComplete(Spawn, SavingSoles, 17)

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Belongs? Power belongs to whoever takes it. Wake the spires again if you wish; with my golem gone, their power will flow to whatever lies nearest. Enjoy your boots, thief. I will build another golem.")
	Dialog.AddOption("Goodbye, Najena.")
	Dialog.Start()
end
