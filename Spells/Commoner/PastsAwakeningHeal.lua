--[[
    Script Name    : Spells/Commoner/PastsAwakeningHeal.lua
    Script Purpose : Group heal of the Past's Awakening heroic opportunity (spell 5217): completely
                   : heals the health and power of the finisher's group.
--]]

function cast(Caster, Target)
	SpellHealPct("Heal", 100, false, false, Target)
	SpellHealPct("Power", 100, false, false, Target)
end
