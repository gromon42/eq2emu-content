--[[
    Script Name    : SpawnScripts/Runnyeye/TheUnderfootForge.lua
    Script Purpose : The Underfoot Forge (2420075), "re-forge the hilt": step 5 of the Heritage Quest
                   : "The Bone Bladed Claymore" (9014), and the later Berik upgrade of the finished claymore.
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
--]]

local TheBoneBladedClaymore = 9014
local FORGE_STEP = 5

local EBON_ITEMS = { 6655, 4228, 12238 } -- ebon cluster, Bent Ebon Disk, Shaped Ebon Coin
local BERIK_SWORDS = { 71057, 71058 }
local BONE_BLADED_CLAYMORE = 72472
local ELECTRIFIED_CLAYMORE = 76134

function spawn(NPC)
    -- widgets only run their entity command when the command icon is shown
    SpawnSet(NPC, "show_command_icon", "1")
end

function respawn(NPC)
    spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
    if Message ~= "re-forge the hilt" then
        return
    end

    if HasQuest(Spawn, TheBoneBladedClaymore) and GetQuestStep(Spawn, TheBoneBladedClaymore) == FORGE_STEP then
        ReforgeHilt(NPC, Spawn)
        return
    end

    if HasCompletedQuest(Spawn, TheBoneBladedClaymore) and HasItem(Spawn, BONE_BLADED_CLAYMORE) then
        BreakBerik(NPC, Spawn)
        return
    end

    SendMessage(Spawn, "The goblins' forge glows with a dull heat. You have nothing to work on here.", "white")
end

function ReforgeHilt(NPC, Spawn)
    for _, id in ipairs(EBON_ITEMS) do
        if RemoveItem(Spawn, id, 1) then
            SendMessage(Spawn, "You melt the ebon in the Underfoot Forge and work it into the cracked hilt. The bone blade drinks in the dark metal and the crack seals.", "yellow")
            SetStepComplete(Spawn, TheBoneBladedClaymore, FORGE_STEP)
            return
        end
    end

    SendMessage(Spawn, "You need ebon to re-forge the hilt: an ebon cluster, a bent ebon disk or a shaped ebon coin, carried in your bags.", "red")
end

-- Live Update 13 let players who kept the plain claymore break Berik over this forge later.
function BreakBerik(NPC, Spawn)
    local hasBerik = false
    for _, id in ipairs(BERIK_SWORDS) do
        if HasItem(Spawn, id) then
            hasBerik = true
        end
    end

    if not hasBerik then
        SendMessage(Spawn, "The Bone Bladed Claymore is whole. Only the lightning of Berik, Sword of Thunder, could make it stronger.", "white")
        return
    end

    if not RemoveItem(Spawn, BONE_BLADED_CLAYMORE, 1) then
        SendMessage(Spawn, "Unequip the Bone Bladed Claymore and carry it in your bags to work it at the forge.", "red")
        return
    end

    for _, id in ipairs(BERIK_SWORDS) do
        if RemoveItem(Spawn, id, 1) then
            SendMessage(Spawn, "You break Berik over the Underfoot Forge. Its lightning pours into the bone blade!", "yellow")
            SummonItem(Spawn, ELECTRIFIED_CLAYMORE, 1)
            return
        end
    end

    SummonItem(Spawn, BONE_BLADED_CLAYMORE, 1)
    SendMessage(Spawn, "Unequip Berik, Sword of Thunder, and carry it in your bags to break it over the forge.", "red")
end
