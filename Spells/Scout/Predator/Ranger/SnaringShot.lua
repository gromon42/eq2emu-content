--[[
    Script Name    : Spells/Scout/Predator/Ranger/SnaringShot.lua
    Script Author  : neatz09
    Script Date    : 2020.09.18 02:09:38
    Script Purpose : 
                   : 
--]]

-- Inflicts 182 - 304 ranged damage on target
-- Slows target by 36.8%
-- 10% chance to dispel when target receives hostile action
-- Requires bow or aim
function precast(Caster, Target)
    -- Requires bow
    local item = GetEquippedItemBySlot(Caster, 16)
    if not item or GetItemType(item) ~= 2 then
        -- no item or item is not a ranged item (no way to determine different range items currently)
        return false, 68
    end

    return true
end

function cast(Caster, Target, DmgMin, DmgMax, SlowAmt, Chance)
	SpellDamage(Target, nil, DmgMin, DmgMax)
	SetSpellSnareValue(SlowAmt, Target)
	AddControlEffect(Target, 11)
	-- 10% chance to dispel when target receives hostile action
	AddProc(Target, 2, Chance)
end

function proc(Caster, Target, Type, DmgMin, DmgMax, SlowAmt, Chance)
	if Type == 2 then
		CancelSpell()
	end
end

function remove(Caster, Target)
	RemoveProc(Target)
	RemoveControlEffect(Target, 11)
end
