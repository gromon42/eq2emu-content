--[[
    Script Name    : Spells/Scout/Predator/Assassin/CutThroat.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.22 04:11:21
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 123 - 206 slashing damage on target
*Stifles target
	*If Target is not Epic
*You must be in stealth.
*Resistibility increases against targets higher than level 29.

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
    -- Inflicts 123 - 206 slashing damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Stifles target, if Target is not Epic
    if not IsEpic(Target) then
        AddControlEffect(Target, 2)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 2)
end
