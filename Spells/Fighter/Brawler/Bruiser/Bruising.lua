--[[
    Script Name    : Spells/Fighter/Brawler/Bruiser/Bruising.lua
    Script Author  : neatz09
    Script Date    : 2020.01.24 11:01:59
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

function cast(Caster, Target, Deflect, Parry, Skills, Nox, Armor, DmgType, MinVal, MaxVal)
    -- Caster will deflect X% of incoming attacks
    AddSpellBonus(Target, STAT_DEFLECT_CHANCE, Deflect)
    AddSpellBonus(Target, STAT_PARRY, Parry)
    -- Increases Deflection, Slashing, Piercing, Crushing and Ranged of caster
    AddSpellBonus(Target, STAT_DEFLECTION, Skills)
    AddSpellBonus(Target, STAT_SLASHING, Skills)
    AddSpellBonus(Target, STAT_PIERCING, Skills)
    AddSpellBonus(Target, STAT_CRUSHING, Skills)
    AddSpellBonus(Target, STAT_RANGED, Skills)
    AddSpellBonus(Target, STAT_VS_NOXIOUS, Nox)
    AddSpellBonus(Target, STAT_ARMOR_EFFECTIVENESS, Armor)
    -- On a melee hit this spell may cast Engulf on target of attack (about once a minute)
    AddProc(Target, 3, 7.5)
end

function proc(Caster, Target, Type, Deflect, Parry, Skills, Nox, Armor, DmgType, MinVal, MaxVal)
    if Type == 3 and Target ~= nil and IsAlive(Target) and MinVal ~= nil then
        ProcDamage(Caster, Target, "Engulf", DmgType, MinVal, MaxVal or MinVal)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
    RemoveProc(Target)
end
