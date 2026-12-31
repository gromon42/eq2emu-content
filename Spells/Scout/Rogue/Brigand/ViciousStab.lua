--[[
    Script Name    : Spells/Scout/Rogue/Brigand/ViciousStab.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.04 03:12:49
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 112 - 187 melee damage on target
*Decreases Parry of target by 15.7
*Must be in front of or flanking

--]]


function precast(Caster, Target)
    -- Must be in front of or flanking
    if IsBehind(Caster, Target) then
        SendMessage(Caster, "Must be in front of or flanking", "yellow")
        return false
    end
    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal, Parry)
    -- Inflicts 112 - 187 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Decreases Parry of target by 15.7
    AddSkillBonus(Target, GetSkillIDByName("Parry"), Parry)
end

function remove(Caster, Target)
    RemoveSkillBonus(Target)
end
