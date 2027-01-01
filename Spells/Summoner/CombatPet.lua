--[[
    Script Name    : Spells/Summoner/CombatPet.lua
    Script Author  : LordPazuzu
    Script Date    : 2025.02.02 06:02:44
    Script Purpose : Main combat pets of the Summoner, Conjuror and Necromancer.
                   :
--]]

-- spell_data, by tier: PetID, Rank, Size, SpellList, MaxLvl, Arch
--   Rank: 1 to 7 for Apprentice I, II, III, IV, Adept I, Adept III, Master I (Grandmaster uses 7).
--   Size and SpellList: 0 keeps the pet NPC's own.
--   MaxLvl: the pet takes the owner's level, up to this one.
--   Arch: 1 fighter, 2 mage, 3 scout; 0 or missing takes it from the pet NPC's class.
-- The pet has the health (half for mage pets), power and attributes of a normal NPC of its level, with no down arrow
-- (update 13, 05/08/2005). Each rank above Apprentice I adds 5%: health for fighter pets, power for mage
-- pets, auto-attack damage for scout pets (update 16, 09/11/2005).

local NORMAL_DIFFICULTY = 6
local RANK_STEP = 0.05
local MAX_RANK = 7
-- Mage pets have half the health of a normal NPC ("less hit points than you").
local MAGE_HEALTH_SHARE = 0.5

local FIGHTER = 1
local MAGE = 2
local SCOUT = 3

-- Health and power of a normal NPC by level, 1 to 50 and above (the table of SpawnScripts/Generic/NPCModule.lua).
local HEALTH = {
    30, 45, 75, 110, 130, 150, 200, 240, 275, 370,
    430, 550, 680, 795, 920, 1045, 1180, 1290, 1440, 1930,
    2120, 2355, 2595, 2840, 3080, 3340, 3600, 3820, 4240, 4380,
    4570, 4825, 5030, 5240, 5455, 5735, 5875, 6095, 6320, 6550,
    6805, 7260, 7295, 7835, 7920, 8125, 8490, 8785, 9020, 9325,
}
local POWER = {
    25, 35, 45, 55, 65, 80, 90, 100, 110, 130,
    160, 185, 205, 240, 270, 310, 360, 410, 425, 475,
    500, 545, 575, 620, 670, 700, 755, 795, 835, 895,
    935, 985, 1040, 1070, 1165, 1290, 1255, 1335, 1375, 1475,
    1595, 1640, 1675, 1750, 1810, 1875, 2040, 2110, 2195, 2675,
}

-- Auto-attack damage share by archetype, as before.
local DAMAGE_SHARE = { [FIGHTER] = 0.75, [MAGE] = 0.50, [SCOUT] = 1.0 }

local function Archetype(Pet, Arch)
    if Arch ~= nil and Arch > 0 then
        return Arch
    end

    local PetClass = GetClass(Pet)
    if PetClass >= 21 and PetClass <= 30 then
        return MAGE
    end
    if PetClass >= 31 and PetClass <= 40 then
        return SCOUT
    end
    return FIGHTER
end

local function RankBonus(Rank)
    local Steps = math.max((Rank or 1) - 1, 0)
    Steps = math.min(Steps, MAX_RANK - 1)
    return 1 + Steps * RANK_STEP
end

local function ByLevel(Values, Level)
    local Row = math.max(math.min(Level, #Values), 1)
    return Values[Row]
end

local function SetAttributes(Pet, Level)
    local Stat = math.floor((Level + 22) * 2.5)

    SetInfoStructFloat(Pet, "str", Stat)
    SetStrBase(Pet, Stat)
    SetInfoStructFloat(Pet, "agi", Stat)
    SetAgiBase(Pet, Stat)
    SetInfoStructFloat(Pet, "sta", Stat)
    SetStaBase(Pet, Stat)
    SetInfoStructFloat(Pet, "intel", Stat)
    SetIntBase(Pet, Stat)
    SetInfoStructFloat(Pet, "wis", Stat)
    SetWisBase(Pet, Stat)
end

local function SetHealthPower(Pet, Level, Bonus, Arch)
    local Health = ByLevel(HEALTH, Level)
    local Power = ByLevel(POWER, Level)

    if Arch == FIGHTER then
        Health = Health * Bonus
    elseif Arch == MAGE then
        Health = Health * MAGE_HEALTH_SHARE
        Power = Power * Bonus
    end

    SetMaxHP(Pet, math.floor(Health))
    ModifyHP(Pet, math.floor(Health))
    SetMaxPower(Pet, math.floor(Power))
    ModifyPower(Pet, math.floor(Power))
end

local function SetAutoAttack(Pet, Level, Bonus, Arch)
    local StrengthPart = GetStr(Pet) / 10
    local Share = DAMAGE_SHARE[Arch]

    if Arch == SCOUT then
        Share = Share * Bonus
    end

    local LowDmg = math.ceil(Level * 0.6 * Share + StrengthPart)
    local HighDmg = math.ceil(Level * 1.65 * Share + StrengthPart)

    SetInfoStructUInt(Pet, "override_primary_weapon", 1)
    SetInfoStructUInt(Pet, "primary_weapon_damage_low", LowDmg)
    SetInfoStructUInt(Pet, "primary_weapon_damage_high", HighDmg)
    SetInfoStructUInt(Pet, "primary_weapon_delay", 3000)
end

local function SetStats(Pet, Rank, Arch)
    local Level = GetLevel(Pet)
    local Bonus = RankBonus(Rank)

    SetAttributes(Pet, Level)
    SetHealthPower(Pet, Level, Bonus, Arch)
    SetAutoAttack(Pet, Level, Bonus, Arch)
end

function cast(Caster, Target, PetID, Rank, Size, SpellList, MaxLvl, Arch)
    local Pet = SummonPet(Caster, PetID, MaxLvl)
    if Pet == nil then
        return
    end

    SpawnSet(Pet, "difficulty", NORMAL_DIFFICULTY)
    if Size ~= nil and Size > 0 then
        SpawnSet(Pet, "size", Size)
    end
    if SpellList ~= nil and SpellList > 0 then
        SetSpellList(Pet, SpellList)
    end

    SetStats(Pet, Rank, Archetype(Pet, Arch))
end

function remove(Caster, Target)
    local Pet = GetPet(Caster)
    if Pet ~= nil then
        DismissPet(Pet)
    end
end

-- Owner level-up (server hook pet_level_up; the pet's level is already the new one): the stats are set
-- again for that level. The summon's health and power bonuses are removed first (SetMaxHP/SetMaxPower
-- replace this spell's bonus but compute it from the current total), and the pet keeps its health and
-- power percentage instead of being refilled.
function pet_level_up(Caster, Target, PetID, Rank, Size, SpellList, MaxLvl, Arch)
    local Pet = GetPet(Caster)
    if Pet == nil then
        return
    end

    local HealthPct = GetHP(Pet) / math.max(GetMaxHP(Pet), 1)
    local PowerPct = GetPower(Pet) / math.max(GetMaxPower(Pet), 1)

    RemoveSpellBonus(Pet)
    SetStats(Pet, Rank, Archetype(Pet, Arch))

    local Health = math.max(math.floor(GetMaxHP(Pet) * HealthPct), 1)
    if Health ~= GetHP(Pet) then
        ModifyHP(Pet, Health - GetHP(Pet))
    end

    local Power = math.floor(GetMaxPower(Pet) * PowerPct)
    if Power ~= GetPower(Pet) then
        ModifyPower(Pet, Power - GetPower(Pet))
    end
end
