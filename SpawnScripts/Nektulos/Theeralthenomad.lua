--[[
    Script Name    : SpawnScripts/Nektulos/Theeralthenomad.lua
    Script Author  : Premierio015 (dialog), Eternal Pigs (quest)
    Script Date    : 2023.05.06 03:05:19
    Script Purpose : Theeral the nomad (1790111). Gives the Flesh Bound Tome (7339) to a player on step 1 of
                   : "Whispers of Fortune" (5809); getting the tome completes that step.
--]]

require "SpawnScripts/Generic/DialogModule"

local WhispersOfFortune = 5809
local FleshBoundTome = 7339

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Sit and chat. I've been waiting for you. I know where you're going.")
	Dialog.AddVoiceover("voiceover/english/theeral/nektulos/theeral000.mp3", 1126460949, 1988970207)
	if GetQuestStep(Spawn, WhispersOfFortune) == 1 then
		Dialog.AddOption("How can an old nomad know my destination?", "Destination")
	end
	Dialog.AddOption("No thanks, you're a bit creepy.")
	Dialog.Start()
end

function Destination(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The dead on the bridge whisper, and I listen. Another fortune hunter walked this road long ago. His path is written in this book. Take it, and follow where it leads... if you dare.")
	Dialog.AddOption("I will take the book.", "GiveTome")
	Dialog.AddOption("I want nothing from you.")
	Dialog.Start()
end

function GiveTome(NPC, Spawn)
	if GetQuestStep(Spawn, WhispersOfFortune) ~= 1 then
		return
	end

	if not HasItem(Spawn, FleshBoundTome, 1) then
		SummonItem(Spawn, FleshBoundTome, 1)
	end

	if GetQuestStep(Spawn, WhispersOfFortune) == 1 then
		SetStepComplete(Spawn, WhispersOfFortune, 1)
	end
end
