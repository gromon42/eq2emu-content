--[[
    Script Name    : SpawnScripts/QeynosHarbor/questbarrelstolenitem02.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : quest_barrel_stolen_item02 (barrel by the Siren's Song)
                   : Of Spars and Sails and ... (5587), step 1 (find a ship's spar). 2006 (eq2 wiki): a barrel at 817, -23, 31.
                   : Usable only while the step is active (SetRequiredQuest).
--]]

local OF_SPARS_AND_SAILS = 5587

function spawn(NPC)
    SetRequiredQuest(NPC, OF_SPARS_AND_SAILS, 1)
end

function respawn(NPC)
    spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
    if SpellName == "Search barrel" and HasQuest(Spawn, OF_SPARS_AND_SAILS) and not QuestStepIsComplete(Spawn, OF_SPARS_AND_SAILS, 1) then
        SendMessage(Spawn, "You find a ship's spar hidden in the barrel.")
        SetStepComplete(Spawn, OF_SPARS_AND_SAILS, 1)
    end
end
