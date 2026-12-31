--[[
    Script Name    : Spells/Scout/Predator/Ranger/FlamingShot.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.02 08:12:02
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 56 - 94 heat damage on target
*Inflicts 56 - 94 heat damage on target
*Requires bow or aim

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
    -- Inflicts 56 - 94 heat damage on target, twice
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end
