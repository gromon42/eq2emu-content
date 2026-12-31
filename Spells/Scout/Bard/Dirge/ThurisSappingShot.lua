--[[
    Script Name    : Spells/Scout/Bard/Dirge/ThurisSappingShot.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.21 03:11:12
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 49 - 82 disease damage on target
*Inflicts 49 - 82 disease damage on target
*Roots target
	*If Target is not Epic
*If weapon equipped in Ranged
*Resistibility increases against targets higher than level 29.

--]]


function precast(Caster, Target)
    -- Requires a ranged weapon
    local item = GetEquippedItemBySlot(Caster, 16)
    if not item or GetItemType(item) ~= 2 then
        return false, 68
    end
    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts 49 - 82 disease damage on target, twice
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Roots target, if Target is not Epic
    if not IsEpic(Target) then
        AddControlEffect(Target, 5)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 5)
end
