--[[
    Script Name    : Spells/Scout/Predator/Assassin/HeadShotClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 07:11:40
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 191 - 318 ranged damage on target
*If weapon equipped in Ranged
*Must be flanking or behind

--]]


function precast(Caster, Target)
    -- Must be flanking or behind
    if not IsFlanking(Caster, Target) then
        SendMessage(Caster, "Must be flanking or behind", "yellow")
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
    -- Inflicts ranged damage on target
    SpellDamage(Target, 2, MinVal, MaxVal)
end
