--[[
    Script Name    : Spells/Scout/Rogue/Brigand/BlackJack.lua
    Script Author  : neatz09
    Script Date    : 2019.10.17 11:10:50
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Inflicts 240 - 401 crushing damage on target
-- Prevents target from changing direction while active.
--     If Target is not Epic
-- Roots target
--     If Target is not Epic
-- Resistibility increases against targets higher than level 29.

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts crushing damage on target
    if MinVal ~= nil then
        SpellDamage(Target, DmgType, MinVal, MaxVal)
    end
    -- Roots target, if Target is not Epic ("prevents changing direction" is part of the root here)
    if not IsEpic(Target) then
        AddControlEffect(Target, 5)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 5)
end
