--[[
    Script Name    : Spells/Commoner/PastsAwakeningHeal.lua
    Script Purpose : Group heal of the Past's Awakening heroic opportunity (spell 5217): completely
                   : heals the health and power of the finisher's group.
--]]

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

function cast(Caster, Target)
	for _, Member in ipairs(GroupTargets(Caster, Target)) do
		SpellHealPct("Heal", 100, false, false, Member)
		SpellHealPct("Power", 100, false, false, Member)
	end
end
