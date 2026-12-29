--[[
    Script Name    : Spells/Commoner/ArchaicRuin.lua
    Script Author  : neatz09
    Script Date    : 2020.04.10 01:04:36
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (fighter + priest + mage): "Inflicts magic damage and decreases magic and slashing
-- damage mitigation" (original description). Data: damage type, min, max, mitigation min, max per level
-- of the finisher. The debuff is negative: it used to add mitigation to the enemy.
-- Only the magic part is applied: a negative slashing value wraps to the maximum in the server today
-- (InfoStruct::add_mitigation_skill1 takes an unsigned value), so it would help the enemy again.

function cast(Caster, Target, DmgType, MinVal, MaxVal, MitMin, MitMax)
	local Val1 = (GetLevel(Caster) * 1.08) * MitMin
	local Val2 = (GetLevel(Caster) * 1.08) * MitMax
	local MitAmt = randomFloat(Val1, Val2)

	SpellDamage(Target, DmgType, (GetLevel(Caster) * 1.08) * MinVal, (GetLevel(Caster) * 1.08) * MaxVal)
	AddSpellBonus(Target, 203, -MitAmt) -- vs magic
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1);
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
