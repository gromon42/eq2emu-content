--[[
    Script Name    : ItemScripts/PigsTravelBell.lua
    Script Purpose : Uber Travel Bell (item 9990001): travel to a great zone, a city, its villages and nearby zones, or join a group member.
                   : Out of combat only, no recast. Needs eternal-pigs with ZoneToPlayer.
                   : /travel <text> (eternal-pigs command 814) calls travel_command: search the destinations,
                   : "#<zone id>" travels straight there, "map [world|qeynos|freeport]" opens a travel map
                   : window (client UI patch travel-map), "group" opens the group menu.
--]]

-- Menus of { label, zone id }; a label with a menu name instead of a zone id opens that menu.
local MENUS = {
    Wilds = {
        title = "Ring the bell toward...",
        { "Antonica", 12 },
        { "The Commonlands", 33 },
        { "The Thundering Steppes", 249 },
        { "Nektulos Forest", 179 },
        { "Zek, the Orcish Wastes", 190 },
        { "Enchanted Lands", 39 },
        { "The Feerrott", 121 },
        { "Rivervale", 239 },
        { "Everfrost", 41 },
        { "Lavastorm", 171 },
    },
    Qeynos = {
        title = "Qeynos and its surroundings",
        { "South Qeynos", 231 },
        { "North Qeynos", 222 },
        { "Qeynos Harbor", 221 },
        { "The villages of Qeynos", "QeynosVillages" },
        { "Oakmyst Forest", 830 },
        { "The Peat Bog", 829 },
        { "The Forest Ruins", 827 },
        { "The Caves", 826 },
    },
    QeynosVillages = {
        title = "The villages of Qeynos",
        { "Nettleville Hovel", 233 },
        { "Starcrest Commune", 234 },
        { "Graystone Yard", 235 },
        { "Castleview Hamlet", 236 },
        { "The Willow Wood", 237 },
        { "The Baubbleshire", 238 },
    },
    Freeport = {
        title = "Freeport and its surroundings",
        { "North Freeport", 144 },
        { "South Freeport", 166 },
        { "East Freeport", 128 },
        { "West Freeport", 168 },
        { "The villages of Freeport", "FreeportVillages" },
        { "Sunken City", 841 },
        { "The Graveyard", 839 },
        { "The Sprawl", 840 },
        { "The Ruins", 842 },
    },
    FreeportVillages = {
        title = "The villages of Freeport",
        { "Big Bend", 134 },
        { "Stonestair Byway", 135 },
        { "Temple Street", 136 },
        { "Beggar's Court", 137 },
        { "Longshadow Alley", 138 },
        { "Scale Yard", 139 },
    },
}

-- Isle of Refuge, the boats and the other starting areas: leave them the normal way.
local BLOCKED_ZONES = {
    [26] = true, [27] = true, [253] = true, [254] = true, [255] = true, [278] = true,
    [314] = true, [324] = true, [325] = true, [348] = true, [450] = true, [665] = true,
    [770] = true, [775] = true, [804] = true, [828] = true, [838] = true, [846] = true,
}

local MAX_GROUP = 6

local function CanUseBell(Player)
    if IsInCombat(Player) then
        SendMessage(Player, "The bell is silent while you are in combat.", "yellow")
        return false
    end
    if BLOCKED_ZONES[GetZoneID(GetZone(Player))] then
        SendMessage(Player, "The bell is silent here. Finish your training and leave the usual way first.", "yellow")
        return false
    end
    return true
end

local function OtherGroupMembers(Player)
    local others = {}
    local group = GetGroup(Player)
    if group == nil then
        return others
    end
    local myID = GetID(Player)
    for _, member in ipairs(group) do
        if member ~= nil and GetID(member) ~= myID then
            table.insert(others, member)
        end
    end
    return others
end

function examined(Item, Player)
end

function used(Item, Player)
    if not CanUseBell(Player) then
        return
    end
    local conversation = CreateConversation()
    AddConversationOption(conversation, "The wilds", "Menu_Wilds")
    AddConversationOption(conversation, "Qeynos and its surroundings", "Menu_Qeynos")
    AddConversationOption(conversation, "Freeport and its surroundings", "Menu_Freeport")
    AddConversationOption(conversation, "Open the travel map", "OpenMap")
    if #OtherGroupMembers(Player) > 0 then
        AddConversationOption(conversation, "Join a group member", "GroupMenu")
    end
    AddConversationOption(conversation, "Put the bell away", "CloseItemConversation")
    StartDialogConversation(conversation, 2, Item, Player, "The bell hums softly. Where should it take you?")
end

local function ShowMenu(Item, Player, name)
    local menu = MENUS[name]
    local conversation = CreateConversation()
    for i, destination in ipairs(menu) do
        if type(destination[2]) == "string" then
            AddConversationOption(conversation, destination[1], "Menu_" .. destination[2])
        else
            AddConversationOption(conversation, destination[1], "TravelTo_" .. name .. "_" .. i)
        end
    end
    AddConversationOption(conversation, "Back", "used")
    StartDialogConversation(conversation, 2, Item, Player, menu.title)
end

function GroupMenu(Item, Player)
    local others = OtherGroupMembers(Player)
    if #others == 0 then
        CloseItemConversation(Item, Player)
        SendMessage(Player, "You are not in a group.", "yellow")
        return
    end
    local conversation = CreateConversation()
    for i, member in ipairs(others) do
        if i > MAX_GROUP then
            break
        end
        AddConversationOption(conversation, GetName(member), "JoinMember" .. i)
    end
    AddConversationOption(conversation, "Back", "used")
    StartDialogConversation(conversation, 2, Item, Player, "Ring the bell toward...")
end

local function TravelTo(Item, Player, label, zone_id)
    CloseItemConversation(Item, Player)
    if not CanUseBell(Player) then
        return
    end
    local zone = GetZone(zone_id)
    if zone == nil then
        SendMessage(Player, "The bell cannot reach " .. label .. " right now.", "yellow")
        return
    end
    Zone(zone, Player)
end

local function JoinMember(Item, Player, index)
    CloseItemConversation(Item, Player)
    if not CanUseBell(Player) then
        return
    end
    local member = OtherGroupMembers(Player)[index]
    if member == nil then
        SendMessage(Player, "That group member is gone.", "yellow")
        return
    end
    if not ZoneToPlayer(Player, member) then
        SendMessage(Player, "The bell cannot reach " .. GetName(member) .. " right now.", "yellow")
    end
end

for name, menu in pairs(MENUS) do
    _G["Menu_" .. name] = function(Item, Player)
        ShowMenu(Item, Player, name)
    end
    for i, destination in ipairs(menu) do
        if type(destination[2]) == "number" then
            _G["TravelTo_" .. name .. "_" .. i] = function(Item, Player)
                TravelTo(Item, Player, destination[1], destination[2])
            end
        end
    end
end

for i = 1, MAX_GROUP do
    _G["JoinMember" .. i] = function(Item, Player)
        JoinMember(Item, Player, i)
    end
end

-- /travel ---------------------------------------------------------------------

local MAP_WINDOWS = {
    world = "MainHUD.PigsTravelWorld",
    qeynos = "MainHUD.PigsTravelQeynos",
    freeport = "MainHUD.PigsTravelFreeport",
}

local MAX_SEARCH_RESULTS = 10

-- Every destination once, with the conversation function that travels there.
local DESTINATIONS = {}
for _, name in ipairs({ "Wilds", "Qeynos", "QeynosVillages", "Freeport", "FreeportVillages" }) do
    for i, destination in ipairs(MENUS[name]) do
        if type(destination[2]) == "number" then
            table.insert(DESTINATIONS, {
                label = destination[1],
                zone_id = destination[2],
                fn = "TravelTo_" .. name .. "_" .. i,
            })
        end
    end
end

local function Normalize(text)
    text = string.lower(text or "")
    text = string.gsub(text, "[^%w%s]", "")
    text = string.gsub(text, "^%s*the%s+", "")
    text = string.gsub(text, "%s+", " ")
    return (string.gsub(text, "^%s*(.-)%s*$", "%1"))
end

local function ShowMap(Player, which)
    for name, window in pairs(MAP_WINDOWS) do
        ShowWindow(Player, window, name == which and 1 or 0)
    end
end

local function CloseMaps(Player)
    ShowMap(Player, nil)
end

function OpenMap(Item, Player)
    CloseItemConversation(Item, Player)
    ShowMap(Player, "world")
end

local function Search(query)
    local words = {}
    for word in string.gmatch(Normalize(query), "%S+") do
        table.insert(words, word)
    end

    local exact, matches = nil, {}
    for _, destination in ipairs(DESTINATIONS) do
        local label = Normalize(destination.label)
        if label == Normalize(query) then
            exact = destination
        end
        local found = true
        for _, word in ipairs(words) do
            if not string.find(label, word, 1, true) then
                found = false
                break
            end
        end
        if found then
            table.insert(matches, destination)
        end
    end
    return exact, matches
end

function travel_command(Item, Player)
    local query = GetTempVariable(Player, "pigs_travel_query") or ""
    SetTempVariable(Player, "pigs_travel_query", "")
    local lowered = Normalize(query)

    if lowered == "" or lowered == "map" then
        ShowMap(Player, "world")
        return
    end

    local map = string.match(lowered, "^map (%a+)$")
    if map then
        if MAP_WINDOWS[map] then
            ShowMap(Player, map)
        else
            CloseMaps(Player)
        end
        return
    end

    if lowered == "group" then
        CloseMaps(Player)
        if CanUseBell(Player) then
            GroupMenu(Item, Player)
        end
        return
    end

    local zone_id = tonumber(string.match(query, "^%s*#(%d+)%s*$"))
    if zone_id then
        for _, destination in ipairs(DESTINATIONS) do
            if destination.zone_id == zone_id then
                CloseMaps(Player)
                TravelTo(Item, Player, destination.label, destination.zone_id)
                return
            end
        end
        SendMessage(Player, "The bell does not know that place.", "yellow")
        return
    end

    local exact, matches = Search(query)
    if exact then
        matches = { exact }
    end

    if #matches == 0 then
        SendMessage(Player, "The bell knows no place called \"" .. query .. "\". Type /travel alone to open the map.", "yellow")
        return
    end

    if #matches == 1 then
        TravelTo(Item, Player, matches[1].label, matches[1].zone_id)
        return
    end

    if not CanUseBell(Player) then
        return
    end
    local conversation = CreateConversation()
    for i, destination in ipairs(matches) do
        if i > MAX_SEARCH_RESULTS then
            break
        end
        AddConversationOption(conversation, destination.label, destination.fn)
    end
    AddConversationOption(conversation, "Put the bell away", "CloseItemConversation")
    local title = "The bell knows " .. #matches .. " places for \"" .. query .. "\"."
    if #matches > MAX_SEARCH_RESULTS then
        title = title .. " Here are the first " .. MAX_SEARCH_RESULTS .. "."
    end
    StartDialogConversation(conversation, 2, Item, Player, title)
end
