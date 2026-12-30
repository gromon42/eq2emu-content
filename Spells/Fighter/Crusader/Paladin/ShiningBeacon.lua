--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/ShiningBeacon.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:35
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

function cast(Caster, Target, Phys, Sta, Avoid, OffSkill, DefSkill, Arcane, Armor)
    -- "Reduces physical damage done to caster by 5%": needs the server (stance damage reduction), not applied
    AddSpellBonus(Target, STAT_STA, Sta)
    -- Adds to base avoidance
    AddSpellBonus(Target, STAT_BASE_AVOIDANCE, Avoid)
    -- Decreases Slashing, Piercing and Crushing of caster
    AddSpellBonus(Target, STAT_SLASHING, OffSkill)
    AddSpellBonus(Target, STAT_PIERCING, OffSkill)
    AddSpellBonus(Target, STAT_CRUSHING, OffSkill)
    -- Increases Defense and Aggression of caster
    AddSpellBonus(Target, STAT_DEFENSE, DefSkill)
    AddSpellBonus(Target, STAT_AGGRESSION, DefSkill)
    AddSpellBonus(Target, STAT_VS_ARCANE, Arcane)
    AddSpellBonus(Target, STAT_ARMOR_EFFECTIVENESS, Armor)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    -- clears the skill bonuses an older version of this script added
    RemoveSkillBonus(Target)
end
