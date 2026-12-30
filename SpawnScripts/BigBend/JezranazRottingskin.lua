--[[
	Script Name		: SpawnScripts/BigBend/JezranazRottingskin.lua
	Script Purpose	: Jezranaz Rottingskin
	Script Author	: torsten
	Script Date		: 2022.07.13
	Script Notes	: Auto-Generated Conversation from PacketParser Data
--]]

require "SpawnScripts/Generic/DialogModule"

local HideousLocket = 9480 -- Jezranaz's Hideous Locket

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
    if GetQuestStep(Spawn, HideousLocket) == 1 then
        FaceTarget(NPC, Spawn)
        Say(NPC, "Dat's me locket! Where you find it? Me thanks you, here, take dis.", Spawn)
        SetStepComplete(Spawn, HideousLocket, 1)
        return
    end
    Dialog1(NPC, Spawn)
end

function Dialog1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Curses, where is da doctor in the district?")
	Dialog.AddVoiceover("voiceover/english/jezranaz_rottingskin/fprt_hood01/jezranazrottingskin000.mp3", 304055100, 199645713)
	Dialog.AddOption("Uh, I don't know, but it sure looks like you need one.")
	Dialog.Start()
end

