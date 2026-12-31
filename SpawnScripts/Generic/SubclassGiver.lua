--[[
    Script Name    : SpawnScripts/Generic/SubclassGiver.lua
    Script Purpose : Named giver of the level 19 subclass quests (2006 way). The giver's script calls:
                       SubclassGiverSpawn(NPC, key)                   from spawn
                       SubclassGiverHail(NPC, Spawn, key, greet_fn)   from hailed
                     key is the giver's entry in SUBCLASS_GIVERS (SpawnScripts/Generic/SubclassQuestData.lua).
                     greet_fn(NPC, Spawn) is optional: the giver's own greeting for players with nothing to do here.
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/SubclassQuestData"

local SUBCLASS_QUEST_LEVEL = 19

local function GiverQuestIds(giver)
    local ids = {}
    for quest_id, _ in pairs(giver.quests) do
        table.insert(ids, quest_id)
    end

    table.sort(ids)
    return ids
end

--- Marks the NPC as the giver of its subclass quests.
function SubclassGiverSpawn(NPC, key)
    for _, quest_id in ipairs(GiverQuestIds(SUBCLASS_GIVERS[key])) do
        ProvidesQuest(NPC, quest_id)
    end
end

--- Greets a player: turns in a finished task, reminds them of an open one, offers the quests of their class,
--- or falls back to the giver's greeting. Returns true when the giver had something to say about the quests.
function SubclassGiverHail(NPC, Spawn, key, greet_fn)
    local giver = SUBCLASS_GIVERS[key]
    local ids = GiverQuestIds(giver)

    for _, quest_id in ipairs(ids) do
        if HasQuest(Spawn, quest_id) then
            FaceTarget(NPC, Spawn)
            Dialog.New(NPC, Spawn)
            if GetQuestStep(Spawn, quest_id) == 2 then
                Dialog.AddDialog(giver.back)
                Dialog.AddOption("It is done.", "SubclassGiverReturn" .. quest_id)
            else
                Dialog.AddDialog(giver.busy)
                Dialog.AddOption("I will see it done.")
            end

            Dialog.Start()
            return true
        end
    end

    local eligible = {}
    if GetLevel(Spawn) >= SUBCLASS_QUEST_LEVEL then
        for _, quest_id in ipairs(ids) do
            local sub = giver.quests[quest_id]
            if SUBCLASS_PARENT[sub] == GetClass(Spawn) and not HasCompletedQuest(Spawn, quest_id) then
                table.insert(eligible, quest_id)
            end
        end
    end

    if #eligible > 0 then
        FaceTarget(NPC, Spawn)
        Dialog.New(NPC, Spawn)
        Dialog.AddDialog(giver.pitch)
        for _, quest_id in ipairs(eligible) do
            local name = SUBCLASS_NAMES[giver.quests[quest_id]]
            Dialog.AddOption("I want to become " .. SubclassWithArticle(name) .. ".", "SubclassGiverOffer" .. quest_id)
        end

        Dialog.AddOption("Not yet.")
        Dialog.Start()
        return true
    end

    if greet_fn ~= nil then
        greet_fn(NPC, Spawn)
        return false
    end

    FaceTarget(NPC, Spawn)
    Dialog.New(NPC, Spawn)
    Dialog.AddDialog(giver.greet)
    Dialog.AddOption("Farewell.")
    Dialog.Start()
    return false
end

local function SubclassGiverOffer(NPC, Spawn, quest_id)
    local quest = SUBCLASS_QUESTS[quest_id]
    if SUBCLASS_PARENT[quest.id] ~= GetClass(Spawn) or HasQuest(Spawn, quest_id) then
        return
    end

    FaceTarget(NPC, Spawn)
    Dialog.New(NPC, Spawn)
    Dialog.AddDialog(SUBCLASS_GIVERS[quest.giver].accept)
    Dialog.AddOption("I will.")
    Dialog.Start()
    OfferQuest(NPC, Spawn, quest_id)
end

local function SubclassGiverReturn(NPC, Spawn, quest_id)
    if not HasQuest(Spawn, quest_id) or GetQuestStep(Spawn, quest_id) ~= 2 then
        return
    end

    local quest = SUBCLASS_QUESTS[quest_id]
    local name = SubclassWithArticle(SUBCLASS_NAMES[quest.id])
    FaceTarget(NPC, Spawn)
    PlayFlavor(NPC, "", "", "nod", 0, 0, Spawn)
    SetStepComplete(Spawn, quest_id, 2)

    Dialog.New(NPC, Spawn)
    if GetClass(Spawn) == quest.id then
        Dialog.AddDialog(SUBCLASS_GIVERS[quest.giver].done .. " You are " .. name .. " now.")
    else
        Dialog.AddDialog(SUBCLASS_GIVERS[quest.giver].done .. " When you reach level 20, you will be " .. name .. ".")
    end

    Dialog.AddOption("Thank you.")
    Dialog.Start()
end

for quest_id, _ in pairs(SUBCLASS_QUESTS) do
    _G["SubclassGiverOffer" .. quest_id] = function(NPC, Spawn)
        SubclassGiverOffer(NPC, Spawn, quest_id)
    end
    _G["SubclassGiverReturn" .. quest_id] = function(NPC, Spawn)
        SubclassGiverReturn(NPC, Spawn, quest_id)
    end
end
