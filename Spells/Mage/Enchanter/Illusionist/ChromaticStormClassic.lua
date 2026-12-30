--[[
    Script Name    : Spells/Mage/Enchanter/Illusionist/ChromaticStormClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.12 11:11:06
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Stumble on termination.
	*Interrupts target
*Interrupts target encounter
*Inflicts 18 - 23 mental damage on target encounter instantly and every 2 seconds

--]]


function cast(Caster, Target, DoTType, MinVal, MaxVal)
    Interrupt(Caster, Target)
    SpellDamage(Target, DoTType, MinVal, MaxVal)
end

function tick(Caster, Target, DoTType, MinVal, MaxVal)
    SpellDamage(Target, DoTType, MinVal, MaxVal)
end

function remove(Caster, Target)
    if Target ~= nil and IsAlive(Target) then
        Interrupt(Caster, Target)
    end
end
