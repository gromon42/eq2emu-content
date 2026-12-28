--[[
    Script Name    : SpawnScripts/Stormhold/bonebladedclaymore.lua
    Script Author  : neatz09
    Script Date    : 2022.03.14
    Script Purpose : bone_bladed_claymore (150384).
                   : 2026.12.12 Eternal Pigs: Heritage Quest "The Bone Bladed Claymore" (9014). At level 40+
                   : "grab the sword" gives the Inert Bone Bladed Claymore (83245), whose examine offers the
                   : quest. On step 9 it calls up Gynok Moltar (99004012) at spawn location 135004012.
--]]

local TheBoneBladedClaymore = 9014
local INERT_CLAYMORE = 83245
local GYNOK_LOCATION = 135004012
local MIN_LEVEL = 40

function spawn(NPC)

end

function respawn(NPC)
    spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
    if Message ~= "grab the sword" then
        return
    end

    if GetLevel(Spawn) < MIN_LEVEL then
        SendMessage(Spawn, "As you near the sword, a ringing in your mind drives you back. You know somewhere in the back of your mind that the sword's previous owner must be destroyed before you can claim it as your own.", "yellow")
        return
    end

    if HasQuest(Spawn, TheBoneBladedClaymore) then
        if GetQuestStep(Spawn, TheBoneBladedClaymore) == 9 then
            CallGynok(NPC, Spawn)
        elseif not HasItem(Spawn, INERT_CLAYMORE, 1) then
            SummonItem(Spawn, INERT_CLAYMORE, 1)
        else
            SendMessage(Spawn, "The sword's resting place is empty. You already carry the bone bladed claymore.", "white")
        end
        return
    end

    if HasCompletedQuest(Spawn, TheBoneBladedClaymore) then
        SendMessage(Spawn, "The sword's resting place is silent. Gynok Moltar no longer haunts it.", "white")
        return
    end

    if HasItem(Spawn, INERT_CLAYMORE, 1) then
        SendMessage(Spawn, "You already carry the bone bladed claymore. Perhaps you should examine it more closely.", "white")
        return
    end

    SendMessage(Spawn, "As you near the sword, a ringing fills your mind, but you push through it and take hold of the cold bone hilt. The sword is yours, for now.", "yellow")
    SummonItem(Spawn, INERT_CLAYMORE, 1)
end

function CallGynok(NPC, Spawn)
    local zone = GetZone(NPC)
    local gynok = GetSpawnByLocationID(zone, GYNOK_LOCATION)

    if gynok ~= nil and IsAlive(gynok) then
        SendMessage(Spawn, "Gynok Moltar is already here!", "yellow")
        return
    end

    SendMessage(Spawn, "As you reach for the sword's resting place, the ringing in your mind becomes a scream. The spirit of Gynok Moltar rises to claim what was his!", "yellow")
    gynok = SpawnByLocationID(zone, GYNOK_LOCATION)
    if gynok ~= nil then
        Attack(gynok, Spawn)
    end
end
