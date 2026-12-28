--[[
    Script Name    : SpawnScripts/Zek/SentryGoorlux.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Sentry Goorlux (99006000), Sullon named for "The Rescue of the Green Hoods" (9010).
                   : Same setup as the other Sullon orcs of Zek (SpawnScripts/Zek/aSullonelite.lua).
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC, Spawn)
    NPCModule(NPC, Spawn)
    Deathfist(NPC)
    OrcArmorCommon(NPC)
end

function aggro(NPC, Spawn)
    PlayFlavor(NPC, "", "Green Hood spy! The Sullon will hang your scalp from the mill!", "", 0, 0)
end

function hailed(NPC, Spawn)
    FaceTarget(NPC, Spawn)
end

function respawn(NPC)
    spawn(NPC)
end
