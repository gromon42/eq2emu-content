--[[
    Script Name    : SpawnScripts/QeynosHarbor/questbarrelstolenitem01.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.30
    Script Purpose : quest_barrel_stolen_item01 (barrel on the dock)
                   : Of Spars and Sails and ... (5587), step 2 (find a ship's sail). 2006 (eq2 wiki): a barrel at 799, -22, 48.
                   : Usable only while the step is active (SetRequiredQuest).
--]]

local OF_SPARS_AND_SAILS = 5587

function spawn(NPC)
    SetRequiredQuest(NPC, OF_SPARS_AND_SAILS, 2)
end

function respawn(NPC)
    spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
    if SpellName == "Search barrel" and HasQuest(Spawn, OF_SPARS_AND_SAILS) and not QuestStepIsComplete(Spawn, OF_SPARS_AND_SAILS, 2) then
        SendMessage(Spawn, "You find a ship's sail stuffed into the barrel.")
        SetStepComplete(Spawn, OF_SPARS_AND_SAILS, 2)
    end
end
