--[[
    Script Name    : Spells/Scout/Predator/Ranger/WoundingArrow.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 09:11:39
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 100 - 166 ranged damage on target
*Decreases Deflection and Parry of target by 10.8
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

function cast(Caster, Target, MinVal, MaxVal, SkillAmt)
    -- Inflicts 100 - 166 ranged damage on target
    SpellDamage(Target, 2, MinVal, MaxVal)
    -- Decreases Deflection and Parry of target by 10.8
    AddSkillBonus(Target, GetSkillIDByName("Deflection"), SkillAmt)
    AddSkillBonus(Target, GetSkillIDByName("Parry"), SkillAmt)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveSkillBonus(Target)
end
