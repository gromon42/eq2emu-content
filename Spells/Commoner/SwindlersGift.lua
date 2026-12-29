--[[
    Script Name    : Spells/Commoner/SwindlersGift.lua
    Script Author  : neatz09
    Script Date    : 2020.04.02 12:04:08
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity: increases the crushing, piercing, slashing and ranged skills of the group.
-- AddSpellBonus with the skill stats (105, 120, 121, 125) is what combat reads.
-- Data: skill min, max per level of the finisher.

function cast(Caster, Target, MinVal, MaxVal)
	local Level = GetLevel(Caster) * 1.08
	local SkillAmt = randomFloat(Level * MinVal, Level * MaxVal)
	AddSpellBonus(Target, 125, SkillAmt) -- Slashing
	AddSpellBonus(Target, 120, SkillAmt) -- Piercing
	AddSpellBonus(Target, 105, SkillAmt) -- Crushing
	AddSpellBonus(Target, 121, SkillAmt) -- Ranged
end

function randomFloat(Val1, Val2)
	return Val1 + math.random() * (Val2 - Val1)
end

function remove(Caster, Target)
	RemoveSpellBonus(Target)
end
