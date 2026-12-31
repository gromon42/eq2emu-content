--[[
    Script Name    : Spells/Scout/Rogue/Brigand/HiddenShiv.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.03 11:12:47
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 68 - 113 melee damage on target
*Inflicts 23 piercing damage on target instantly and every 4 seconds
*Must be flanking or behind

--]]


function precast(Caster, Target)
    -- Must be flanking or behind
    if not IsFlanking(Caster, Target) then
        SendMessage(Caster, "Must be flanking or behind", "yellow")
        return false
    end
    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTDmg)
    -- Inflicts 68 - 113 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Inflicts 23 piercing damage on target instantly and every 4 seconds
    SpellDamage(Target, DoTType, DoTDmg)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DoTType, DoTDmg)
    SpellDamage(Target, DoTType, DoTDmg)
end
