--[[
    Script Name    : Spells/Fighter/Warrior/Berserker/AbandonedFury.lua
    Script Author  : neatz09
    Script Date    : 2019.10.29 11:10:17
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

function cast(Caster, Target, Def, OffSkills, DmgType, MinVal, MaxVal)
    -- Decreases Defense of caster
    AddSpellBonus(Target, STAT_DEFENSE, Def)
    -- Increases Slashing, Piercing and Crushing of caster
    AddSpellBonus(Target, STAT_SLASHING, OffSkills)
    AddSpellBonus(Target, STAT_PIERCING, OffSkills)
    AddSpellBonus(Target, STAT_CRUSHING, OffSkills)
    -- On a melee hit this spell may cast Furious Assault on target of attack (about 2 times a minute)
    AddProc(Target, 3, 10)
end

function proc(Caster, Target, Type, Def, OffSkills, DmgType, MinVal, MaxVal)
    if Type == 3 and Target ~= nil and IsAlive(Target) and MinVal ~= nil then
        ProcDamage(Caster, Target, "Furious Assault", DmgType, MinVal, MaxVal or MinVal)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
    RemoveProc(Target)
end
