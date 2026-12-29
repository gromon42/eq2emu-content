--[[
    Script Name    : Spells/Commoner/ScholarsInsightBuff.lua
    Script Purpose : Buff of the Scholar's Insight heroic opportunity (spell 5222): increases the
                   : finisher's Disruption skill for 6 minutes.
                   : Data: Disruption min, max per level of the finisher.
--]]

function cast(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	AddSpellBonus(Target, 108, randomFloat(Level * MinVal, Level * MaxVal)) -- Disruption
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
