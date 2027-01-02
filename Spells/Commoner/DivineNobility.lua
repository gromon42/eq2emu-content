--[[
    Script Name    : Spells/Commoner/DivineNobility.lua
    Script Author  : neatz09
    Script Date    : 2020.04.09 06:04:00
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (fighter + priest), ultra-rare: instantly heals and places a regen (every 12 seconds).
-- Data: heal min, max, tick min, max per level of the finisher.

function cast(Caster, Target, HealMin, HealMax, TickMin, TickMax)
	local Level = GetLevel(Caster) * 1.08
	SpellHeal("Heal", Level * HealMin, Level * HealMax, Caster)
end

function tick(Caster, Target, HealMin, HealMax, TickMin, TickMax)
	local Level = GetLevel(Caster) * 1.08
	SpellHeal("Heal", Level * TickMin, Level * TickMax, Caster)
end
