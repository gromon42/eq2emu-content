--[[
    Script Name    : Spells/Scout/Predator/Assassin/HiddenAssault.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 07:11:04
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 89 - 148 melee damage on targets in Area of Effect
*Inflicts 27 piercing damage on targets in Area of Effect instantly and every 2 seconds
*You must be in stealth or have Bloody Assault.

--]]


function precast(Caster, Target)
    -- You must be sneaking to use this ability.
    if not IsStealthed(Caster) then
        SendMessage(Caster, "You must be sneaking to use this ability.", "yellow")
        return false
    end
    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTDmg)
    -- Inflicts 89 - 148 melee damage on targets in Area of Effect
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Inflicts 27 piercing damage on targets in Area of Effect instantly and every 2 seconds
    SpellDamage(Target, DoTType, DoTDmg)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTDmg)
    SpellDamage(Target, DoTType, DoTDmg)
end
