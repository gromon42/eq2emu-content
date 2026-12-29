--[[
    Script Name    : Spells/Fighter/StanceToughness.lua
    Script Author  : neatz09
    Script Date    : 2020.11.03 03:11:34
    Script Purpose : Toughness stance: more Defense, Parry and armor, less weapon skill.
--]]

-- Combat ignores AddSkillBonus (it reads skill->current_val). Item stats are what it reads: the weapon skill
-- stats in the hit roll (DetermineHit), Defense and Parry in the dodge and parry chances (CalculateBonuses).
local STAT_CRUSHING = 105
local STAT_DEFENSE = 106
local STAT_PARRY = 119
local STAT_PIERCING = 120
local STAT_SLASHING = 125
local STAT_ARMOR_MITIGATION_INCREASE = 678

function cast(Caster, Target, OffSkills, DefSkills, Armor)
    AddSpellBonus(Target, STAT_SLASHING, OffSkills)
    AddSpellBonus(Target, STAT_CRUSHING, OffSkills)
    AddSpellBonus(Target, STAT_PIERCING, OffSkills)
    AddSpellBonus(Target, STAT_DEFENSE, DefSkills)
    AddSpellBonus(Target, STAT_PARRY, DefSkills)
    AddSpellBonus(Target, STAT_ARMOR_MITIGATION_INCREASE, Armor)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    -- clears the skill bonuses an older version of this script added
    RemoveSkillBonus(Target)
end
