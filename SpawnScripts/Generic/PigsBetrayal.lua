--[[
    Script Name    : SpawnScripts/Generic/PigsBetrayal.lua
    Script Author  : Eternal Pigs (feedback #85)
    Script Purpose : Shared helpers for the two classic betrayal lines (Freeport to Qeynos, Qeynos to Freeport):
                   : exile, faction floors and the city villages where the new citizen signs the inn registry.
--]]

PigsBetrayal = PigsBetrayal or {}

PigsBetrayal.QEYNOS = 11
PigsBetrayal.FREEPORT = 12

PigsBetrayal.ALIGN_EVIL = 0
PigsBetrayal.ALIGN_GOOD = 1
PigsBetrayal.ALIGN_EXILE = 2

-- Village inns: zone id, village, innkeeper position. The Acceptance quests complete within 10 of any of them.
PigsBetrayal.INNS = {
    Qeynos = {
        { zone = 233, name = "Nettleville", x = 654.58, y = -24.93, z = 339.1 },
        { zone = 234, name = "Starcrest Commune", x = 734.83, y = -20.46, z = 261.87 },
        { zone = 235, name = "Graystone Yard", x = 877.24, y = -14.06, z = -127.08 },
        { zone = 236, name = "Castleview Hamlet", x = 783.29, y = -15.23, z = -138.28 },
        { zone = 237, name = "Willow Wood", x = 857.16, y = -20.48, z = -628.21 },
        { zone = 238, name = "the Baubbleshire", x = 898.69, y = -17.76, z = -491.03 },
    },
    Freeport = {
        { zone = 134, name = "Big Bend", x = -18.95, y = 0, z = -13.79 },
        { zone = 135, name = "Stonestair Byway", x = 7.99, y = 0, z = -46.23 },
        { zone = 136, name = "Temple Street", x = 11.9, y = 3, z = 88.17 },
        { zone = 137, name = "Beggar's Court", x = 10.24, y = 0.56, z = 78.46 },
        { zone = 138, name = "Longshadow Alley", x = -51.41, y = 2.41, z = 4.9 },
        { zone = 139, name = "Scale Yard", x = 25.61, y = -4.38, z = 35.49 },
    },
}

-- Village each race is sent to, as in the city alignment quests (5717 / 5758).
local QEYNOS_VILLAGE = {
    [0] = 235, [2] = 235, [3] = 234, [4] = 236, [5] = 238, [6] = 237, [7] = 238,
    [8] = 236, [9] = 233, [11] = 233, [15] = 237, [16] = 237,
}

local FREEPORT_VILLAGE = {
    [0] = 139, [1] = 138, [3] = 135, [5] = 136, [6] = 137, [9] = 137, [10] = 139,
    [11] = 135, [12] = 134, [13] = 136, [14] = 134, [17] = 138, [18] = 139, [19] = 138,
}

--- Adds every inn of the city as a location of one ZoneLoc step.
function PigsBetrayal.AddInnStep(Quest, step, description, taskgroup, icon, city)
    local args = {}

    for _, inn in ipairs(PigsBetrayal.INNS[city]) do
        table.insert(args, inn.x)
        table.insert(args, inn.y)
        table.insert(args, inn.z)
        table.insert(args, inn.zone)
    end

    AddQuestStepZoneLoc(Quest, step, description, 10, taskgroup, icon, table.unpack(args))
end

--- Name of the village the player's race calls home in the city.
function PigsBetrayal.HomeVillage(Player, city)
    local map = city == "Qeynos" and QEYNOS_VILLAGE or FREEPORT_VILLAGE
    local fallback = city == "Qeynos" and 233 or 137
    local zone_id = map[GetRace(Player)] or fallback

    for _, inn in ipairs(PigsBetrayal.INNS[city]) do
        if inn.zone == zone_id then
            return inn.name
        end
    end

    return PigsBetrayal.INNS[city][1].name
end

--- Raises a faction to at least the floor.
function PigsBetrayal.RaiseFaction(Player, faction_id, floor)
    local current = GetFactionAmount(Player, faction_id)

    if current < floor then
        ChangeFaction(Player, faction_id, floor - current)
    end
end

--- Lowers a faction to at most the ceiling.
function PigsBetrayal.LowerFaction(Player, faction_id, ceiling)
    local current = GetFactionAmount(Player, faction_id)

    if current > ceiling then
        ChangeFaction(Player, faction_id, ceiling - current)
    end
end

--- Turns a citizen of the old city into an exile: neutral alignment and no standing left in the old city.
function PigsBetrayal.Exile(Player, old_city)
    local old_alignment = old_city == "Qeynos" and PigsBetrayal.ALIGN_GOOD or PigsBetrayal.ALIGN_EVIL
    local old_faction = old_city == "Qeynos" and PigsBetrayal.QEYNOS or PigsBetrayal.FREEPORT

    if GetAlignment(Player) == old_alignment then
        SetAlignment(Player, PigsBetrayal.ALIGN_EXILE)
    end

    if GetFactionAmount(Player, old_faction) > 0 then
        ChangeFaction(Player, old_faction, -100000)
    end
end

--- Lets the new city's guards accept the exile before the registry is signed.
function PigsBetrayal.WelcomeFactions(Player, new_city)
    if new_city == "Qeynos" then
        PigsBetrayal.RaiseFaction(Player, PigsBetrayal.QEYNOS, 20000)
        PigsBetrayal.LowerFaction(Player, PigsBetrayal.FREEPORT, -40000)
    else
        PigsBetrayal.RaiseFaction(Player, PigsBetrayal.FREEPORT, 20000)
        PigsBetrayal.LowerFaction(Player, PigsBetrayal.QEYNOS, -40000)
    end
end

--- Makes the player a citizen of the new city: alignment, factions and a bind at the inn where the registry was signed.
function PigsBetrayal.GrantCitizenship(Player, new_city)
    PigsBetrayal.WelcomeFactions(Player, new_city)

    if new_city == "Qeynos" then
        SetAlignment(Player, PigsBetrayal.ALIGN_GOOD)
    else
        SetAlignment(Player, PigsBetrayal.ALIGN_EVIL)
    end

    Bind(Player, 0)
end

--- Takes a fine in copper. Returns false, and takes nothing, when the player cannot pay.
function PigsBetrayal.Fine(Player, copper)
    if not HasCoin(Player, copper) then
        return false
    end

    RemoveCoin(Player, copper)
    return true
end
