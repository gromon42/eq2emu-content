--[[
    Script Name    : Spells/Commoner/ArchaicShackles.lua
    Script Purpose : Heroic opportunity (scout + priest + mage), uncommon: single-target magic damage;
                   : lowers the opponent's movement and attack speed (Prima guide, Kingdom of Sky, 2006).
                   : Data: damage type, min, max per level of the finisher, snare %, attack speed %.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal, Snare, Slow)
	local Level = GetLevel(Caster) * 1.08
	SpellDamage(Target, DmgType, Level * MinVal, Level * MaxVal)
	if not IsEpic(Target) then
		SetSpellSnareValue(Snare, Target)
		AddControlEffect(Target, 11)
	end
	AddSpellBonus(Target, 617, -Slow)
end

function remove(Caster, Target)
	RemoveControlEffect(Target, 11)
	RemoveSpellBonus(Target)
end
