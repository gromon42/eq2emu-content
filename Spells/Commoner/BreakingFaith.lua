--[[
    Script Name    : Spells/Commoner/BreakingFaith.lua
    Script Purpose : Heroic opportunity (scout + priest + mage), common: single-target divine damage;
                   : lowers the opponent's magic and divine mitigation (Prima guide, Kingdom of Sky, 2006).
                   : Data: damage type, min, max, mitigation min, max per level of the finisher.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal, MitMin, MitMax)
	local Level = GetLevel(Caster) * 1.08
	local MitAmt = randomFloat(Level * MitMin, Level * MitMax)
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
	AddSpellBonus(Target, 203, -MitAmt) -- vs magic
	AddSpellBonus(Target, 209, -MitAmt) -- vs divine
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
