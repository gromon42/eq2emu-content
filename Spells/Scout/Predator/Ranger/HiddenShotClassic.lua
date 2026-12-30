--[[
    Script Name    : Spells/Scout/Predator/Ranger/HiddenShotClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 09:11:49
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 298 - 497 ranged damage on target
*I need to be stealthed!
*Requires bow or aim

--]]


function precast(Caster, Target)
    -- You must be sneaking to use this ability.
    if not IsStealthed(Caster) then
        SendMessage(Caster, "You must be sneaking to use this ability.", "yellow")
        return false
    end
    -- Requires a ranged weapon
    local item = GetEquippedItemBySlot(Caster, 16)
    if not item or GetItemType(item) ~= 2 then
        return false, 68
    end
    return true
end

function cast(Caster, Target, MinVal, MaxVal)
    -- Inflicts 298 - 497 ranged damage on target
    SpellDamage(Target, 2, MinVal, MaxVal)
end
