--[[
    Script Name    : Spells/Scout/Predator/Assassin/PoisonersBlade.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 04:11:40
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 90 - 150 melee damage on target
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

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts 85 - 142 melee damage on target
    if MinVal == nil then
        return
    end
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end
