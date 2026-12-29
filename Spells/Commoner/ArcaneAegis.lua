--[[
    Script Name    : Spells/Commoner/ArcaneAegis.lua
    Script Author  : neatz09
    Script Date    : 2020.04.09 09:04:09
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (fighter + mage): increases the group's crushing and magic mitigation
-- (2 Feb 2005 notes: "Grants increased protection against crushing and magic attacks").
-- x - y per level of the finisher, from spell_data tier 1. The 6-minute duration is in spell_tiers.

function cast(Caster, Target, MinVal, MaxVal)
	local Val1 = (GetLevel(Caster) * 1.08) * MinVal
	local Val2 = (GetLevel(Caster) * 1.08) * MaxVal
	local MitAmt = randomFloat(Val1, Val2)
	AddSpellBonus(Target, 205, MitAmt) -- vs crushing
	AddSpellBonus(Target, 203, MitAmt) -- vs magic
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1);
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
