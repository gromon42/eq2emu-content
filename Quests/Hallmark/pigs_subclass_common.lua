--[[
    Script Name    : Quests/Hallmark/pigs_subclass_common.lua
    Script Purpose : Shared body of the level 19 subclass quests (2006 way). Each quest script sets
                     SUBCLASS_QUEST_ID, then dofile()s this file. The quest's subclass and giver come from
                     SpawnScripts/Generic/SubclassQuestData.lua.
                     Step 1: the giver's task (kill step). Step 2: return to the giver, who completes it.
                     The reward is the 2005 weapon when the item is in our database (GIVER.rewards).
                     Completing the quest stores the choice like the trainer dialog (sub-<id>);
                     PlayerScripts/global.lua applies it at level 20, or it applies at once at level 20.
--]]
require "SpawnScripts/Generic/SubclassQuestData"

local QUEST = SUBCLASS_QUESTS[SUBCLASS_QUEST_ID]
local GIVER = SUBCLASS_GIVERS[QUEST.giver]
local SUB_NAME = SUBCLASS_NAMES[QUEST.id]

function Init(Quest)
    SetQuestPrereqLevel(Quest, 19)
    AddQuestPrereqClass(Quest, SUBCLASS_PARENT[QUEST.id])
    AddQuestStepKill(Quest, 1, GIVER.step, GIVER.count, 100, GIVER.step_long, 611, (table.unpack or unpack)(GIVER.kill_ids))
    AddQuestStepCompleteAction(Quest, 1, "Step1Complete")

    local reward = GIVER.rewards and GIVER.rewards[SUBCLASS_QUEST_ID]
    if reward ~= nil then
        AddQuestRewardItem(Quest, reward)
    end
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function Step1Complete(Quest, QuestGiver, Player)
    UpdateQuestStepDescription(Quest, 1, GIVER.step_done)
    UpdateQuestTaskGroupDescription(Quest, 1, GIVER.step_done)
    AddQuestStepChat(Quest, 2, "I need to return to " .. GIVER.name .. ".", 1, "I should return to " .. GIVER.name .. " " .. GIVER.where .. ".", 11, GIVER.spawn_id)
    AddQuestStepCompleteAction(Quest, 2, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
    UpdateQuestStepDescription(Quest, 2, "I returned to " .. GIVER.name .. ".")
    UpdateQuestTaskGroupDescription(Quest, 2, "I returned to " .. GIVER.name .. ".")
    UpdateQuestDescription(Quest, "I passed the test of " .. GIVER.name .. ". My path is chosen: I will be " .. SubclassWithArticle(SUB_NAME) .. ".")

    if SUBCLASS_PARENT[QUEST.id] == GetClass(Player) then
        SetInfoStructString(Player, "adventure_class_selection", "sub-" .. QUEST.id)
        if GetLevel(Player) >= 20 then
            PromoteByKeyStrict(Player, "sub-" .. QUEST.id)
            SetInfoStructString(Player, "adventure_class_selection", "")
            SendNewAdventureSpells(Player)
        else
            SendMessage(Player, "You will become " .. SubclassWithArticle(SUB_NAME) .. " when you reach level 20. Any creature that gives experience will take you there.", "yellow")
            SendPopUpMessage(Player, "You will become " .. SubclassWithArticle(SUB_NAME) .. " at level 20.", 250, 250, 200)
        end
    end

    GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
    if Step == 1 then
        Step1Complete(Quest, QuestGiver, Player)
    elseif Step == 2 then
        QuestComplete(Quest, QuestGiver, Player)
    end
end
