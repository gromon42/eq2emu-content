--[[
    Script Name    : Spells/Commoner/SoldiersGambit.lua
    Script Purpose : Heroic opportunity (scout + fighter + mage), uncommon: instant single-target crushing damage (Prima guide, Kingdom of Sky, 2006).
                   : Data: damage type, min, max per level of the finisher.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
end
