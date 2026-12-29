--[[
    Script Name    : SpawnScripts/Generic/SubclassChoice.lua
    Script Purpose : Level 19 subclass choice, offered by the city class trainers.
                     The choice is stored in adventure_class_selection ("sub-<class id>") and
                     PlayerScripts/global.lua applies it when the player reaches level 20
                     (PromoteToSubclass in SpawnScripts/Generic/ClassChangeModule.lua).
                     Either subclass of a class can be chosen in either city.
                     The menu also points to the named givers of the 2006 subclass quests
                     (SpawnScripts/Generic/SubclassQuestData.lua), the other way to choose.
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/ClassChangeModule"
require "SpawnScripts/Generic/SubclassQuestData"

local SUBCLASS_CHOICE_LEVEL = 19

local FREEPORT_ZONES = {[128] = true, [144] = true, [168] = true, [559] = true}

local SUBCLASS_PAIRS = {
    [2] = {3, 4},
    [5] = {6, 7},
    [8] = {9, 10},
    [12] = {13, 14},
    [15] = {16, 17},
    [18] = {19, 20},
    [22] = {23, 24},
    [25] = {26, 27},
    [28] = {29, 30},
    [32] = {33, 34},
    [35] = {36, 37},
    [38] = {39, 40},
}

local CLASS_NAMES = {
    [2] = "Warrior", [5] = "Brawler", [8] = "Crusader",
    [12] = "Cleric", [15] = "Druid", [18] = "Shaman",
    [22] = "Sorcerer", [25] = "Enchanter", [28] = "Summoner",
    [32] = "Rogue", [35] = "Bard", [38] = "Predator",
}

local SUBCLASS_TEXT = {
    [3] = "Guardians are the shield of their allies. They stand at the front and take the blows meant for others.",
    [4] = "Berserkers turn the rage of battle into strength, striking many foes at once.",
    [6] = "Monks fight with discipline and calm, turning aside blows that would fell others.",
    [7] = "Bruisers fight with raw force, breaking their foes with fists and brute strength.",
    [9] = "Paladins are holy warriors who protect their allies and heal them in the heat of battle.",
    [10] = "Shadowknights are dark warriors who drain the life of their foes to sustain their own.",
    [13] = "Templars are the purest healers, restoring their allies and shielding them from harm.",
    [14] = "Inquisitors are zealots who heal their allies while punishing the unfaithful.",
    [16] = "Wardens heal with the patience of nature, mending wounds over time.",
    [17] = "Furies call the storm down on their foes and still keep their allies alive.",
    [19] = "Mystics ward their allies with the spirits, stopping harm before it lands.",
    [20] = "Defilers ward their allies and weaken their foes with dark spirits.",
    [23] = "Wizards master the elements and strike single foes with great force.",
    [24] = "Warlocks wield dark magic that tears through many foes at once.",
    [26] = "Illusionists bend the mind, hasten their allies and confuse their foes.",
    [27] = "Coercers dominate the minds of others and turn foes into servants.",
    [29] = "Conjurors summon elemental servants to fight and to protect.",
    [30] = "Necromancers raise the dead to serve them and drain the life of their foes.",
    [33] = "Swashbucklers are nimble duelists who dodge blows and hold a foe's attention.",
    [34] = "Brigands fight dirty, weakening and stunning their foes.",
    [36] = "Troubadours sing songs that strengthen spellcasters and their magic.",
    [37] = "Dirges sing dirges of war that strengthen fighters in battle.",
    [39] = "Rangers strike from afar with bow and arrow.",
    [40] = "Assassins strike from the shadows with deadly blows.",
}

local function SubclassArticle(name)
    if string.find(name, "^[AEIOU]") then
        return "an " .. name
    end

    return "a " .. name
end

local function ChosenSubclass(Player)
    local key = GetInfoStructString(Player, "adventure_class_selection")
    if key == nil then
        return nil
    end

    local id = tonumber(string.match(key, "^sub%-(%d+)$"))
    if id == nil or SUBCLASS_PARENT[id] ~= GetClass(Player) then
        return nil
    end

    return id
end

--- Adds the subclass option to a trainer's greeting when the player is one of the trainer's classes at level 19 or more.
function SubclassChoiceOption(Player, trainer_classes)
    local class_id = GetClass(Player)
    if GetLevel(Player) < SUBCLASS_CHOICE_LEVEL or SUBCLASS_PAIRS[class_id] == nil then
        return
    end

    for _, handled in ipairs(trainer_classes) do
        if handled == class_id then
            Dialog.AddOption("I am ready to choose my path beyond " .. CLASS_NAMES[class_id] .. ".", "SubclassChoiceMenu")
            return
        end
    end
end

function SubclassChoiceMenu(NPC, Spawn)
    local class_id = GetClass(Spawn)
    local pair = SUBCLASS_PAIRS[class_id]
    if pair == nil then
        return
    end

    FaceTarget(NPC, Spawn)
    Dialog.New(NPC, Spawn)

    local chosen = ChosenSubclass(Spawn)
    if chosen ~= nil then
        Dialog.AddDialog("You have chosen to become " .. SubclassArticle(SUBCLASS_NAMES[chosen]) .. ". It will be done when you reach level 20. If your heart has changed, choose again.")
    else
        Dialog.AddDialog("Every " .. CLASS_NAMES[class_id] .. " must choose a final path. Choose it now and it will be yours when you reach level 20. Once it is done, it cannot be undone.")
    end

    for _, sub in ipairs(pair) do
        if sub ~= chosen then
            Dialog.AddOption("Tell me about the " .. SUBCLASS_NAMES[sub] .. "s.", "SubclassAsk" .. sub)
        end
    end

    if #SubclassGiversForClass(class_id, "") > 0 then
        Dialog.AddOption("Is there another way to prove myself?", "SubclassOldWay")
    end

    Dialog.AddOption("I need more time to think.")
    Dialog.Start()
end

local function JoinNames(names)
    if #names == 1 then
        return names[1]
    end

    return table.concat(names, ", ", 1, #names - 1) .. " or " .. names[#names]
end

function SubclassOldWay(NPC, Spawn)
    local city = FREEPORT_ZONES[GetZoneID(NPC)] and "Freeport" or "Qeynos"
    local givers = SubclassGiversForClass(GetClass(Spawn), city)
    if #givers == 0 then
        return
    end

    local parts = {}
    for _, entry in ipairs(givers) do
        local names = {}
        for _, sub in ipairs(entry.subs) do
            table.insert(names, SUBCLASS_NAMES[sub] .. "s")
        end

        table.insert(parts, entry.giver.name .. ", " .. entry.giver.where .. ", tests those who would become " .. JoinNames(names) .. ".")
    end

    FaceTarget(NPC, Spawn)
    Dialog.New(NPC, Spawn)
    Dialog.AddDialog("There is the old way: prove yourself with a task. " .. table.concat(parts, " ") .. " Pass the test and the path is yours, just as if you had chosen it here.")
    Dialog.AddOption("Let me think again.", "SubclassChoiceMenu")
    Dialog.AddOption("Thank you.")
    Dialog.Start()
end

local function SubclassAsk(NPC, Spawn, sub)
    if SUBCLASS_PARENT[sub] ~= GetClass(Spawn) then
        return
    end

    FaceTarget(NPC, Spawn)
    Dialog.New(NPC, Spawn)
    Dialog.AddDialog(SUBCLASS_TEXT[sub] .. " Is this the path you choose?")
    Dialog.AddOption("Yes. I will become " .. SubclassArticle(SUBCLASS_NAMES[sub]) .. ".", "SubclassPick" .. sub)
    Dialog.AddOption("Let me think again.", "SubclassChoiceMenu")
    Dialog.Start()
end

local function SubclassPick(NPC, Spawn, sub)
    if SUBCLASS_PARENT[sub] ~= GetClass(Spawn) then
        return
    end

    local name = SUBCLASS_NAMES[sub]
    SetInfoStructString(Spawn, "adventure_class_selection", "sub-" .. sub)
    FaceTarget(NPC, Spawn)
    PlayFlavor(NPC, "", "", "nod", 0, 0, Spawn)

    if GetLevel(Spawn) >= 20 then
        PromoteByKeyStrict(Spawn, "sub-" .. sub)
        SetInfoStructString(Spawn, "adventure_class_selection", "")
        SendNewAdventureSpells(Spawn)
        return
    end

    SendMessage(Spawn, "You will become " .. SubclassArticle(name) .. " when you reach level 20. Any creature that gives experience will take you there.", "yellow")
    SendPopUpMessage(Spawn, "You will become " .. SubclassArticle(name) .. " at level 20.", 250, 250, 200)

    Dialog.New(NPC, Spawn)
    Dialog.AddDialog("So be it. When you reach level 20, you will be " .. SubclassArticle(name) .. ". Go, and make your path proud.")
    Dialog.AddOption("I will.")
    Dialog.Start()
end

for sub, _ in pairs(SUBCLASS_PARENT) do
    _G["SubclassAsk" .. sub] = function(NPC, Spawn)
        SubclassAsk(NPC, Spawn, sub)
    end
    _G["SubclassPick" .. sub] = function(NPC, Spawn)
        SubclassPick(NPC, Spawn, sub)
    end
end
