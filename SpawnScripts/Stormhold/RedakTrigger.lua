--[[
    Script Name    : SpawnScripts/Stormhold/RedakTrigger.lua
    Script Purpose : invisible trigger (99004014) in the Stormhold chapel: calls up Redak (99004011, location
                   : 135004011) when a player on step 3 of "The Bone Bladed Claymore" (9014) comes near.
                   : Also checks every ten seconds, so a player who reaches the step while already standing in
                   : range (examining the sword there, or after a wipe) still calls it up.
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
--]]

local TheBoneBladedClaymore = 9014
local QUEST_STEP = 3
local MOB_LOCATION = 135004011
local TRIGGER_RANGE = 25
local SCAN_MS = 10000

function spawn(NPC)
    SetPlayerProximityFunction(NPC, TRIGGER_RANGE, "InRange", "LeaveRange")
    AddTimer(NPC, SCAN_MS, "Scan")
end

function respawn(NPC)
    spawn(NPC)
end

function InRange(NPC, Spawn)
    if not HasQuest(Spawn, TheBoneBladedClaymore) or GetQuestStep(Spawn, TheBoneBladedClaymore) ~= QUEST_STEP then
        return
    end

    local zone = GetZone(NPC)
    local mob = GetSpawnByLocationID(zone, MOB_LOCATION)
    if mob ~= nil and IsAlive(mob) then
        return
    end

    SendMessage(Spawn, "The bone bladed claymore shudders in your pack. Something it hates is near.", "yellow")
    mob = SpawnByLocationID(zone, MOB_LOCATION)
    if mob ~= nil then
        Attack(mob, Spawn)
    end
end

function LeaveRange(NPC, Spawn)
end

function Scan(NPC)
    local players = GetPlayersInZone(GetZone(NPC))
    if players ~= nil then
        for _, player in pairs(players) do
            if IsAlive(player) and GetDistance(NPC, player) <= TRIGGER_RANGE then
                InRange(NPC, player)
            end
        end
    end
    AddTimer(NPC, SCAN_MS, "Scan")
end
