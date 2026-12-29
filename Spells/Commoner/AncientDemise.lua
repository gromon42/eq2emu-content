--[[
    Script Name    : Spells/Commoner/AncientDemise.lua
    Script Purpose : Heroic opportunity (fighter + priest + mage + scout), uncommon: instant magic damage;
                   : lowers the opponents' magic mitigation (Prima guide, Kingdom of Sky, 2006). Hits the target's encounter.
                   : Data: damage type, min, max, mitigation min, max per level of the finisher.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal, MitMin, MitMax)
	local Level = GetLevel(Caster) * 1.08
	local MitAmt = randomFloat(Level * MitMin, Level * MitMax)
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
	AddSpellBonus(Target, 203, -MitAmt) -- vs magic
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
