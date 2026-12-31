--[[
    Script Name    : Spells/Scout/Rogue/Brigand/Shank.lua
    Script Author  : neatz09
    Script Date    : 2019.10.07 02:10:00
    Script Purpose : 
                   : 
--]]

function precast(Caster, Target)
    -- Must be flanking or behind
    if not IsFlanking(Caster, Target) then
        SendMessage(Caster, "Must be flanking or behind", "yellow")
        return false
    end
    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal, DotType, DotMin)
    -- Inflicts melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Inflicts piercing damage on target instantly and every 4 seconds
    SpellDamage(Target, DotType, DotMin, DotMin)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DotType, DotMin)
    SpellDamage(Target, DotType, DotMin, DotMin)
end
