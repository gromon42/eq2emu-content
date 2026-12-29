--[[
    Script Name    : Spells/Commoner/InspiringPietyBuff.lua
    Script Purpose : Buff of the Inspiring Piety heroic opportunity (spell 5212): increases the
                   : finisher's Focus skill for 6 minutes.
                   : Data: Focus min, max per level of the finisher.
--]]

function cast(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	AddSpellBonus(Target, 111, randomFloat(Level * MinVal, Level * MaxVal)) -- Focus
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
