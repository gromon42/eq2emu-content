--[[
    Script Name    : Spells/Scout/Predator/Ranger/Shadowflame.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 09:11:30
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 84 - 141 heat damage on target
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
    -- Inflicts 84 - 141 heat damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end
