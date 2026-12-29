--[[
    Script Name    : Spells/Commoner/AncientWrath.lua
    Script Author  : neatz09
    Script Date    : 2020.04.10 01:04:46
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity Cry of Conviction (fighter + priest + mage), rare: heat damage and stuns the encounter
-- (Prima guide, Kingdom of Sky, 2006). Stun: spell 2559006 tier 2 (4 seconds), not on epic targets.
-- Data: damage type, min, max per level of the finisher.

local STUN = 2559006

function cast(Caster, Target, DmgType, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
	for _, Spawn in ipairs(GetSpellTargets() or {}) do
		if IsAlive(Spawn) then
			CastSpell(Spawn, STUN, 2, Caster)
		end
	end
end
