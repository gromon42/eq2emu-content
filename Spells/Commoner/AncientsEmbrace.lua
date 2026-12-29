--[[
    Script Name    : Spells/Commoner/AncientsEmbrace.lua
    Script Purpose : Heroic opportunity (scout + fighter + mage), rare: chance to deal cold damage
                   : whenever the group is hit by an opponent (Prima guide, Kingdom of Sky, 2006). Lasts 6 minutes.
                   : Data: damage type, min, max per level of the finisher, chance per hit taken (%).
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal, Chance)
	AddProc(Target, 2, Chance, nil, 1)
end

function proc(Caster, Target, Type, DmgType, MinVal, MaxVal, Chance)
	local Level = GetLevel(Caster) * 1.08
	ProcDamage(Caster, Target, "Ancient's Embrace", DmgType, Level * MinVal, Level * MaxVal)
end

function remove(Caster, Target)
	RemoveProc()
end
