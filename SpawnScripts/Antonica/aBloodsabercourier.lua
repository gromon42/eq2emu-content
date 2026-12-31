--[[
    Script Name    : SpawnScripts/Antonica/aBloodsabercourier.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : a Bloodsaber courier (99100100), Unraveling the Bloodsaber Plots (5519) step 5. Spawned by
                   : ZoneScripts/Antonica.lua on the Qeynos Highway; leaves after 5 minutes out of combat.
--]]
require "SpawnScripts/Generic/NPCModule"

function spawn(NPC)
    NPCModule(NPC)
    AddTimer(NPC, 300000, "LeaveIfIdle")
end

function respawn(NPC)
    spawn(NPC)
end

function LeaveIfIdle(NPC)
    if IsInCombat(NPC) then
        AddTimer(NPC, 60000, "LeaveIfIdle")
    else
        Despawn(NPC)
    end
end
