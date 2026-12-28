--[[
    Script Name    : SpawnScripts/Stormhold/Redak.lua
    Script Purpose : Redak (99004011), quest mob of the Heritage Quest "The Bone Bladed Claymore" (9014).
                   : Spawned by SpawnScripts/Stormhold/RedakTrigger.lua at a 0% placement; despawns when
                   : left alone for five minutes.
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
--]]

local IDLE_DESPAWN_MS = 300000

function spawn(NPC)
    Shout(NPC, "Dat bone sword! Redak smash it, an' smash you too!")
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
    Say(NPC, "Sword... too strong...")
end
