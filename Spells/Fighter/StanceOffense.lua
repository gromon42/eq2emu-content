--[[
    Script Name    : Spells/Fighter/StanceOffense.lua
    Script Author  : neatz09
    Script Date    : 2020.11.03 03:11:06
    Script Purpose : Stance: Offense: more strength and weapon skills, less Defense.
--]]

-- Combat ignores AddSkillBonus (it reads skill->current_val). Item stats are what it reads: the weapon skill
-- stats in the hit roll (DetermineHit) and the Defense stat in the dodge chance (CalculateBonuses).
local STAT_STR = 0
local STAT_CRUSHING = 105
local STAT_DEFENSE = 106
local STAT_PIERCING = 120
local STAT_SLASHING = 125

function cast(Caster, Target, Str, Def, SkillAmt)
    AddSpellBonus(Target, STAT_STR, Str)
    AddSpellBonus(Target, STAT_DEFENSE, Def)
    AddSpellBonus(Target, STAT_SLASHING, SkillAmt)
    AddSpellBonus(Target, STAT_PIERCING, SkillAmt)
    AddSpellBonus(Target, STAT_CRUSHING, SkillAmt)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    -- clears the skill bonuses an older version of this script added
    RemoveSkillBonus(Target)
end
