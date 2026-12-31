--[[
    Script Name    : Spells/Scout/Predator/Ranger/TripleShot.lua
    Script Author  : neatz09
    Script Date    : 2019.10.24 03:10:20
    Script Purpose : 
                   : 
--]]

function precast(Caster, Target)   
 local item = GetEquippedItemBySlot(Caster, 16)
    if item~= nil then
        if GetItemType(item) == 2 then
            return true
        end
    end

    return false, 68
end

function cast(Caster, Target, MinVal, MaxVal, MinVal2, MaxVal2, MinVal3, MaxVal3)
    -- three shots, each needs the previous one to hit; the data holds min/max pairs only (piercing)
    SpellDamage(Target, 2, MinVal, MaxVal)
    if LastSpellAttackHit() then
        SpellDamage(Target, 2, MinVal2, MaxVal2)
        if LastSpellAttackHit() then
            SpellDamage(Target, 2, MinVal3, MaxVal3)
        end
    end
end



