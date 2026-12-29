--[[
    Script Name    : Spells/Commoner/GrandProclamation.lua
    Script Purpose : Heroic opportunity (scout + fighter + mage), ultra-rare: increases the max power
                   : of the group for a short time (Prima guide, Kingdom of Sky, 2006). Lasts 3 minutes.
                   : Data: max power min, max per level of the finisher.
--]]

function cast(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	AddSpellBonus(Target, 501, randomFloat(Level * MinVal, Level * MaxVal)) -- max power
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
