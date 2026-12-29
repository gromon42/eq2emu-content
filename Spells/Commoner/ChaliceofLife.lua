--[[
    Script Name    : Spells/Commoner/ChaliceofLife.lua
    Script Author  : neatz09
    Script Date    : 2020.04.10 01:04:32
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (fighter + priest), rare: instant heal and a ward, then a heal every 9 seconds.
-- Data: ward, heal min, max, tick min, max per level of the finisher.

function cast(Caster, Target, Ward, HealMin, HealMax, TickMin, TickMax)
	local Level = GetLevel(Caster) * 1.08
	AddWard(Level * Ward, 0, 0)
	SpellHeal("Heal", Level * HealMin, Level * HealMax)
end

function tick(Caster, Target, Ward, HealMin, HealMax, TickMin, TickMax)
	local Level = GetLevel(Caster) * 1.08
	SpellHeal("Heal", Level * TickMin, Level * TickMax)
end

function remove(Caster, Target)
	RemoveWard()
end
