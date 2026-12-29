--[[
    Script Name    : Spells/Fighter/Crusader/StanceKnightsStance.lua
    Script Author  : LordPazuzu
    Script Date    : 3/17/2023
    Script Purpose : Knight's Defense: shield block chance and Defense up, weapon skills down.
--]]

-- Combat ignores AddSkillBonus (it reads skill->current_val). Item stats are what it reads: the weapon skill
-- stats in the hit roll (DetermineHit) and the Defense stat in the dodge chance (CalculateBonuses).
-- The first data value (23.8 at tier 1) is not in the spell's effect list and stays unused.
local STAT_CRUSHING = 105
local STAT_DEFENSE = 106
local STAT_PIERCING = 120
local STAT_SLASHING = 125
local STAT_EXTRA_SHIELD_BLOCK_CHANCE = 651

function cast(Caster, Target, Wis, OffSkill, DefSkill, ShieldBlock)
    local SpellLevel = 16
    local Mastery = SpellLevel + 10
    local LvlBonus = math.min(GetLevel(Caster), Mastery) - SpellLevel
    local Bonus = LvlBonus * 0.2

    AddSpellBonus(Caster, STAT_EXTRA_SHIELD_BLOCK_CHANCE, ShieldBlock)
    AddSpellBonus(Caster, STAT_SLASHING, OffSkill + Bonus)
    AddSpellBonus(Caster, STAT_PIERCING, OffSkill + Bonus)
    AddSpellBonus(Caster, STAT_CRUSHING, OffSkill + Bonus)
    AddSpellBonus(Caster, STAT_DEFENSE, DefSkill + Bonus)
end

function remove(Caster, Target)
    RemoveSpellBonus(Caster)
    -- clears the skill bonuses an older version of this script added
    RemoveSkillBonus(Caster)
end
