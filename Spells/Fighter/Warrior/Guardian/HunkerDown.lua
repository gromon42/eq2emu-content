--[[
    Script Name    : Spells/Fighter/Warrior/Guardian/HunkerDown.lua
    Script Author  : neatz09
    Script Date    : 2020.10.28 03:10:47
    Script Purpose : 
                   : 
--]]

-- Skill bonuses go through AddSpellBonus (item stats): combat does not read AddSkillBonus (fighter-stance-effects)
local STAT_STA = 1
local STAT_AGGRESSION = 101
local STAT_CRUSHING = 105
local STAT_DEFENSE = 106
local STAT_DEFLECTION = 107
local STAT_PARRY = 119
local STAT_PIERCING = 120
local STAT_RANGED = 121
local STAT_SLASHING = 125
local STAT_VS_PHYSICAL = 200
local STAT_VS_ELEMENTAL = 201
local STAT_VS_NOXIOUS = 202
local STAT_VS_ARCANE = 203
local STAT_HASTE = 617
local STAT_DEFLECT_CHANCE = 670
local STAT_ARMOR_EFFECTIVENESS = 678
local STAT_BASE_AVOIDANCE = 696

function cast(Caster, Target, Haste, Mit)
    -- Decreases Haste of caster
    AddSpellBonus(Target, STAT_HASTE, Haste)
    -- Increases Mitigation of caster vs physical damage
    AddSpellBonus(Target, STAT_VS_PHYSICAL, Mit)
    -- On a melee hit this spell may cast Pin on target of attack (about 5 times a minute)
    AddProc(Target, 3, 25)
end

function proc(Caster, Target, Type)
    -- Pin roots for 10 seconds; epic targets are left alone (2006: a short root and a 30 s immunity)
    if Type == 3 and Target ~= nil and IsAlive(Target) and not IsEpic(Target) then
        CastSpell(Target, 5452, 1, Caster)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveProc(Target)
end
