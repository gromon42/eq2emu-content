--[[
    Script Name    : Spells/Commoner/PastsAwakening.lua
    Script Purpose : Heroic opportunity (fighter + priest + mage + scout), ultra-rare: completely heals
                   : the health and power of the group; deals magic damage to the encounter (Prima guide, Kingdom of Sky, 2006).
                   : This spell hits the encounter; the group heal is spell 2559007 (PastsAwakeningHeal.lua).
                   : Data: damage type, min, max per level of the finisher.
--]]

local HEAL = 2559007

function cast(Caster, Target, DmgType, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
	CastSpell(Caster, HEAL, 1, Caster)
end
