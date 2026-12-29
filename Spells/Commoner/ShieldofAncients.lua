--[[
    Script Name    : Spells/Commoner/ShieldofAncients.lua
    Script Purpose : Heroic opportunity (scout + fighter + priest), rare: increases the slashing,
                   : crushing and piercing mitigation of the group (Prima guide, Kingdom of Sky, 2006). Lasts 6 minutes.
                   : Data: mitigation min, max per level of the finisher.
--]]

function cast(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	AddSpellBonus(Target, 200, randomFloat(Level * MinVal, Level * MaxVal)) -- vs physical
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
