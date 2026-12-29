--[[
    Script Name    : Spells/Commoner/InspiringPiety.lua
    Script Author  : neatz09
    Script Date    : 2020.03.29 03:03:22
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (priest), uncommon: single-target divine damage; increases the Focus skill of the
-- finisher (Prima guide, Kingdom of Sky, 2006). The Focus part is its own 6-minute buff (spell 2559004, InspiringPietyBuff.lua):
-- a bonus added here would land on the enemy (AddSpellBonus applies to the spell's targets).
-- Data: damage type, min, max per level of the finisher.

local BUFF = 2559004

function cast(Caster, Target, DmgType, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
	CastSpell(Caster, BUFF, 1, Caster)
end
