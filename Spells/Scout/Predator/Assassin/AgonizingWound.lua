--[[
    Script Name    : Spells/Scout/Predator/Assassin/AgonizingWound.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 07:11:55
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Untreated Bleeding on termination.
	*Inflicts 65 - 109 piercing damage on target
*Inflicts 9 - 15 melee damage on target
*Inflicts 14 - 23 piercing damage on target instantly and every 4 seconds

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax, EndType, EndMin, EndMax)
    -- Inflicts 9 - 15 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Inflicts 14 - 23 piercing damage on target instantly and every 4 seconds
    SpellDamage(Target, DoTType, DoTMin, DoTMax)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax, EndType, EndMin, EndMax)
    SpellDamage(Target, DoTType, DoTMin, DoTMax)
end

-- Applies Untreated Bleeding on termination: 65 - 109 piercing damage
function remove(Caster, Target, Reason, DmgType, MinVal, MaxVal, DoTType, DoTMin, DoTMax, EndType, EndMin, EndMax)
    if Caster ~= nil and Target ~= nil and EndMin ~= nil and IsAlive(Caster) and IsAlive(Target) then
        ProcDamage(Caster, Target, "Untreated Bleeding", EndType, EndMin, EndMax)
    end
end
