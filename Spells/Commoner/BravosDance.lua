--[[
    Script Name    : Spells/Commoner/BravosDance.lua
    Script Author  : neatz09
    Script Date    : 2020.03.29 05:03:42
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (scout), rare: increases the finisher's attack speed and DPS.
-- Data: haste min, max, DPS min, max per level of the finisher.

function cast(Caster, Target, MinHaste, MaxHaste, MinDPS, MaxDPS)
	local Level = GetLevel(Caster) * 1.08
	AddSpellBonus(Target, 617, randomFloat(Level * MinHaste, Level * MaxHaste))
	AddSpellBonus(Target, 629, randomFloat(Level * MinDPS, Level * MaxDPS))
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
