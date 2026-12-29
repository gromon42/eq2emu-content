--[[
    Script Name    : Spells/Commoner/StrengthinUnity.lua
    Script Purpose : Heroic opportunity (fighter + priest + mage + scout), common: increases the
                   : agility, strength, intelligence and wisdom of the group (Prima guide, Kingdom of Sky, 2006). Lasts 6 minutes.
                   : Data: stat min, max per level of the finisher.
--]]

function cast(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	local StatAmt = randomFloat(Level * MinVal, Level * MaxVal)
	AddSpellBonus(Target, 0, StatAmt) -- strength
	AddSpellBonus(Target, 2, StatAmt) -- agility
	AddSpellBonus(Target, 3, StatAmt) -- wisdom
	AddSpellBonus(Target, 4, StatAmt) -- intelligence
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
