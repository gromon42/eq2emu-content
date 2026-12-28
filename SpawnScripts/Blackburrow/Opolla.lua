--[[
    Script Name    : SpawnScripts/Blackburrow/Opolla.lua
    Script Purpose : Opolla (99004010), quest mob of the Heritage Quest "The Bone Bladed Claymore" (9014).
                   : Spawned by SpawnScripts/Blackburrow/OpollaTrigger.lua at a 0% placement; despawns when
                   : left alone for five minutes.
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
--]]

local IDLE_DESPAWN_MS = 300000

function spawn(NPC)
    Shout(NPC, "Who carries that bone sword into my den? I broke its maker and I will break you!")
    AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
end

function respawn(NPC)
    spawn(NPC)
end

function IdleCheck(NPC)
    if IsInCombat(NPC) then
        AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
        return
    end
    Despawn(NPC)
end

function death(NPC, Spawn)
    Say(NPC, "The bone... it remembers...")
end
