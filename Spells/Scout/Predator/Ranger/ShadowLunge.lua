--[[
    Script Name    : Spells/Scout/Predator/Ranger/ShadowLunge.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.25 09:11:55
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 212 - 354 melee damage on target
*You must be sneaking to use this ability.
*Must be flanking or behind

--]]


function precast(Caster, Target)
    -- You must be sneaking to use this ability.
    if not IsStealthed(Caster) then
        SendMessage(Caster, "You must be sneaking to use this ability.", "yellow")
        return false
    end
    -- Must be flanking or behind
    if not IsFlanking(Caster, Target) then
        SendMessage(Caster, "Must be flanking or behind", "yellow")
        return false
    end
    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts 212 - 354 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end
