--[[
    Script Name    : Spells/Commoner/CrucibleofLife.lua
    Script Purpose : Heroic opportunity (scout + priest + mage), rare: completely heals the group's
                   : health and power; chance to stun when the group is hit (Prima guide, Kingdom of Sky, 2006). The stun chance lasts
                   : 6 minutes and can be cancelled (8 March 2005 update notes). Stun: spell 2559006 tier 1.
                   : Data: stun chance per hit taken (%).
--]]

local STUN = 2559006

function cast(Caster, Target, Chance)
	SpellHealPct("Heal", 100, false, false, Target)
	SpellHealPct("Power", 100, false, false, Target)
	AddProc(Target, 2, Chance, nil, 1)
end

function proc(Caster, Target, Type, Chance)
	CastSpell(Target, STUN, 1, Caster)
end

function remove(Caster, Target)
	RemoveProc()
end
