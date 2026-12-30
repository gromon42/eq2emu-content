--[[
    Script Name    : SpawnScripts/QeynosHarbor/questwheelstolenitem03.lua
    Script Author  : Dorbin (2022); Eternal Pigs 2026.12.30
    Script Date    : 2022.06.14
    Script Purpose : quest_wheel_stolen_item03 (wheel on the wall of Fish's Alehouse)
                   : Of Spars and Sails and ... (5587), step 3 (find a ship's map; the old script completed step 1, the spar). 2006 (eq2 wiki): behind a wheel on the wall at 804, -24, 63.
                   : Usable only while the step is active (SetRequiredQuest).
--]]

local OF_SPARS_AND_SAILS = 5587

function spawn(NPC)
    SetRequiredQuest(NPC, OF_SPARS_AND_SAILS, 3)
end

function respawn(NPC)
    spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
    if SpellName == "Search Behind" and HasQuest(Spawn, OF_SPARS_AND_SAILS) and not QuestStepIsComplete(Spawn, OF_SPARS_AND_SAILS, 3) then
        SendMessage(Spawn, "You find a map behind the wheel on the wall.")
        SetStepComplete(Spawn, OF_SPARS_AND_SAILS, 3)
    end
end
