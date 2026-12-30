--[[
    Script Name    : Spells/Commoner/MastersStrike.lua
    Script Purpose : Lore and Legend "<creature> Master's Strike", one script for every creature type.
                   : data: 0 race type (RaceTypes.h, GetRaceType), 1 damage type, 2/3 min/max damage per caster level
--]]

-- precast() gets no spell data: the creature type of each spell, as in its data
local RaceOf = {
    [2550063] = 317, -- Orc
    [2550068] = 298, -- Gnoll
    [2550198] = 340, -- Skeleton
    [2550201] = 343, -- Zombie
    [2550204] = 334, -- Ghost
    [2550323] = 258, -- Giant
    [2550324] = 121, -- Treant
    [2550325] = 283, -- Centaur
}

function precast(Caster, Target)
    local Race = RaceOf[GetSpellID()]
    if Race ~= nil and (Target == nil or GetRaceType(Target) ~= Race) then
        return false, 38
    end
    return true
end

function cast(Caster, Target, RaceType, DmgType, MinPerLevel, MaxPerLevel)
    if RaceType == nil or GetRaceType(Target) ~= RaceType then
        return
    end
    local Level = GetLevel(Caster)
    SpellDamage(Target, DmgType, math.floor(MinPerLevel * Level), math.floor(MaxPerLevel * Level))
end
