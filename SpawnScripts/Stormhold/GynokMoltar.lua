--[[
    Script Name    : SpawnScripts/Stormhold/GynokMoltar.lua
    Script Purpose : Gynok Moltar (99004012), quest mob of the Heritage Quest "The Bone Bladed Claymore" (9014).
                   : Spawned by SpawnScripts/Stormhold/bonebladedclaymore.lua at a 0% placement; despawns
                   : when left alone for five minutes.
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
--]]

local IDLE_DESPAWN_MS = 300000

function spawn(NPC)
    Shout(NPC, "That blade is mine! I will not let it go, not even in death!")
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
    Say(NPC, "Take it, then... and may it serve you better than it served me...")
end
