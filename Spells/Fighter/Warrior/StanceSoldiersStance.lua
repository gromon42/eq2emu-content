--[[
    Script Name    : Spells/Fighter/Warrior/StanceSoldiersStance.lua
    Script Author  : neatz09
    Script Date    : 2020.01.02 03:01:17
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

function cast(Caster, Target, OffSkill, DefSkill, Armor)
    -- Decreases Slashing, Piercing and Crushing of caster
    AddSpellBonus(Target, STAT_SLASHING, OffSkill)
    AddSpellBonus(Target, STAT_PIERCING, OffSkill)
    AddSpellBonus(Target, STAT_CRUSHING, OffSkill)
    -- Increases Defense and Parry of caster
    AddSpellBonus(Target, STAT_DEFENSE, DefSkill)
    AddSpellBonus(Target, STAT_PARRY, DefSkill)
    -- Increases the caster's effectiveness of worn armor vs physical damage
    AddSpellBonus(Target, STAT_ARMOR_EFFECTIVENESS, Armor)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
end
