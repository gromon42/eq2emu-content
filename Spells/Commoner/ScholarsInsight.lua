--[[
    Script Name    : Spells/Commoner/ScholarsInsight.lua
    Script Purpose : Heroic opportunity (fighter + mage), common: single-target mental damage;
                   : increases the Disruption skill of the finisher (Prima guide, Kingdom of Sky, 2006). The Disruption part is its own
                   : 6-minute buff (spell 2559003, ScholarsInsightBuff.lua), so it stays when the target dies.
                   : Data: damage type, min, max per level of the finisher.
--]]

local BUFF = 2559003

function cast(Caster, Target, DmgType, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
	CastSpell(Caster, BUFF, 1, Caster)
end
