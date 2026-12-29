--[[
    Script Name    : Spells/Commoner/LuminaryFate.lua
    Script Purpose : Heroic opportunity (scout + priest + mage), ultra-rare: places a power regen on the
                   : group (Prima guide, Kingdom of Sky, 2006). Every 12 seconds for 6 minutes.
                   : Data: power min, max per tick per level of the finisher.
--]]

function cast(Caster, Target, MinVal, MaxVal)
end

function tick(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellHeal("Power", Level * MinVal, Level * MaxVal)
end
