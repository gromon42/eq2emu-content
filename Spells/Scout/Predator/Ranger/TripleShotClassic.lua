--[[
    Script Name    : Spells/Scout/Predator/Ranger/TripleShotClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.02 08:12:55
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 32 - 54 ranged damage on target
*Inflicts 64 - 108 ranged damage on target
*Inflicts 97 - 162 ranged damage on target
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

function cast(Caster, Target, MinVal, MaxVal, MinVal2, MaxVal2, MinVal3, MaxVal3)
    -- Inflicts 32 - 54, then 64 - 108, then 97 - 162 ranged damage on target while the shots hit
    SpellDamage(Target, 2, MinVal, MaxVal)
    if LastSpellAttackHit() then
        SpellDamage(Target, 2, MinVal2, MaxVal2)
        if LastSpellAttackHit() then
            SpellDamage(Target, 2, MinVal3, MaxVal3)
        end
    end
end
