--[[
    Script Name    : Spells/Commoner/NaturesGrowth.lua
    Script Purpose : Heroic opportunity (scout + fighter + priest), uncommon: places a health regen on
                   : the group (Prima guide, Kingdom of Sky, 2006). Every 12 seconds for 6 minutes.
                   : Data: heal min, max per tick per level of the finisher.
--]]

function cast(Caster, Target, MinVal, MaxVal)
end

function tick(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellHeal("Heal", Level * MinVal, Level * MaxVal)
end
