--[[
    Script Name    : Spells/Commoner/FerventQuickening.lua
    Script Author  : neatz09
    Script Date    : 2020.04.12 01:04:22
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (priest + scout), ultra-rare: heals power and increases Defense of the finisher.
-- Data: power (% of max), Defense. AddSpellBonus with the Defense stat (106) is what combat reads.

function cast(Caster, Target, PwrAmt, DefAmt)
	SpellHeal("Power", GetPCTOfPower(Caster, PwrAmt))
	AddSpellBonus(Target, 106, DefAmt) -- Defense
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
