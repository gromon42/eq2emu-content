--[[
    Script Name    : Spells/Scout/Rogue/Brigand/TanglingStrike.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.04 03:12:31
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 77 - 129 melee damage on target
*Decreases STR of target by 15.0
*You must be sneaking to use this ability.

--]]


function precast(Caster, Target)
    -- You must be sneaking to use this ability.
    if not IsStealthed(Caster) then
        SendMessage(Caster, "You must be sneaking to use this ability.", "yellow")
        return false
    end
    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal, Str)
    -- Inflicts 77 - 129 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Decreases STR of target by 15.0
    AddSpellBonus(Target, 0, Str)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
