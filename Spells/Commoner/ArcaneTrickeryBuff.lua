--[[
    Script Name    : Spells/Commoner/ArcaneTrickeryBuff.lua
    Script Purpose : Buff of the Arcane Trickery heroic opportunity (spell 5190): increases the magic
                   : and piercing mitigation of the finisher's group for 6 minutes.
                   : Data: mitigation min, max per level of the finisher.
--]]

function cast(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	local MitAmt = randomFloat(Level * MinVal, Level * MaxVal)
	AddSpellBonus(Target, 203, MitAmt) -- vs magic
	AddSpellBonus(Target, 206, MitAmt) -- vs piercing
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
