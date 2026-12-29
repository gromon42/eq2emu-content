--[[
    Script Name    : Spells/Commoner/TearsofLuclin.lua
    Script Purpose : Heroic opportunity (fighter + priest + mage + scout), ultra-rare: instant single-target magic damage (Prima guide, Kingdom of Sky, 2006).
                   : Data: damage type, min, max per level of the finisher.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
end
