--[[
    Script Name    : Spells/Commoner/CrucibleofLife.lua
    Script Purpose : Heroic opportunity (scout + priest + mage), rare: completely heals the group's
                   : health and power; chance to stun when the group is hit (Prima guide, Kingdom of Sky, 2006). The stun chance lasts
                   : 6 minutes and can be cancelled (8 March 2005 update notes). Stun: spell 2559006 tier 1.
                   : Data: stun chance per hit taken (%).
--]]

local STUN = 2559006

-- cast() runs once for the whole spell: restore each of its group targets
local function GroupTargets(Caster, Target)
	local Members = {}
	local Targets = GetSpellTargets()
	if Targets ~= nil then
		for _, Member in ipairs(Targets) do
			if Member ~= nil and IsAlive(Member) then
				table.insert(Members, Member)
			end
		end
	end
	if #Members == 0 then
		Members = { Target or Caster }
	end
	return Members
end

function cast(Caster, Target, Chance)
	for _, Member in ipairs(GroupTargets(Caster, Target)) do
		SpellHealPct("Heal", 100, false, false, Member)
		SpellHealPct("Power", 100, false, false, Member)
	end
	AddProc(Target, 2, Chance, nil, 1)
end

function proc(Caster, Target, Type, Chance)
	CastSpell(Target, STUN, 1, Caster)
end

function remove(Caster, Target)
	RemoveProc()
end
