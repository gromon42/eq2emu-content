--[[
    Script Name    : Spells/Commoner/ArcaneSalvation.lua
    Script Purpose : Heroic opportunity (fighter + priest + mage), ultra-rare: instantly heals the
                   : health and power of the group (Prima guide, Kingdom of Sky, 2006).
                   : Data: heal min, max, power min, max per level of the finisher.
--]]

function cast(Caster, Target, HealMin, HealMax, PowerMin, PowerMax)
	local Level = GetLevel(Caster) * 1.08
	SpellHeal("Heal", Level * HealMin, Level * HealMax)
	SpellHeal("Power", Level * PowerMin, Level * PowerMax)
end
