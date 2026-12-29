--[[
    Script Name    : SpawnScripts/NorthFreeport/MizzogtheSighted.lua
    Script Author  : Dorbin
    Script Date    : 2022.06.19 12:06:41
    Script Purpose : Mizzog the Sighted, by Torlig's Herbs and Potions. Gives the Freeport priest subclass
                     quests (SpawnScripts/Generic/SubclassGiver.lua).
--]]
require "SpawnScripts/Generic/SubclassGiver"

function spawn(NPC)
    SubclassGiverSpawn(NPC, "mizzog")
end

local function Greet(NPC, Spawn)
    FaceTarget(NPC, Spawn)
    PlayFlavor(NPC, "voiceover/english/voice_emotes/greetings/greetings_1_1057.mp3", "Leave Mizzog be.  The spirits do not speak of this one.", "", 0, 0, Spawn, 0)
end

function hailed(NPC, Spawn)
    SubclassGiverHail(NPC, Spawn, "mizzog", Greet)
end

function respawn(NPC)
    spawn(NPC)
end
