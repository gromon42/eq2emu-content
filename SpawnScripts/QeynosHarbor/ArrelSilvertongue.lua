--[[
    Script Name    : SpawnScripts/QeynosHarbor/ArrelSilvertongue.lua
    Script Author  : Dorbin
    Script Date    : 2022.06.12 12:06:14
    Script Purpose : Arrel Silvertongue, on the docks. Gives the Qeynos scout subclass quests
                     (SpawnScripts/Generic/SubclassGiver.lua).
--]]
require "SpawnScripts/Generic/SubclassGiver"

function spawn(NPC)
    SetInfoStructString(NPC, "action_state", "drinking_idle")
    SubclassGiverSpawn(NPC, "arrel")
end

local function Greet(NPC, Spawn)
    FaceTarget(NPC, Spawn)
    Dialog.New(NPC, Spawn)
    Dialog.AddDialog("Oh bother!  Is it really going to start hailing?  I do so hate ill weather...")
    PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_3_1024.mp3", "", "sigh", 0, 0, Spawn)
    Dialog.AddOption("No, not that kind of hail!")
    Dialog.Start()
end

function hailed(NPC, Spawn)
    SubclassGiverHail(NPC, Spawn, "arrel", Greet)
end

function respawn(NPC)
    spawn(NPC)
end
