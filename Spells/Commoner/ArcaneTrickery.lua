--[[
    Script Name    : Spells/Commoner/ArcaneTrickery.lua
    Script Author  : neatz09
    Script Date    : 2020.03.22 05:03:34
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (mage + scout), common: single-target magic damage; increases the magic and piercing
-- mitigation of the group (Prima guide, Kingdom of Sky, 2006). The mitigation is its own 6-minute group buff (spell 2559005,
-- ArcaneTrickeryBuff.lua): a bonus added here would land on the enemy.
-- Data: damage type, min, max per level of the finisher.

local BUFF = 2559005

function cast(Caster, Target, DmgType, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
	CastSpell(Caster, BUFF, 1, Caster)
end
