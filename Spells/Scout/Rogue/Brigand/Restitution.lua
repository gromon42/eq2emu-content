--[[
    Script Name    : Spells/Scout/Rogue/Brigand/Restitution.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.04 03:12:16
    Script Purpose : Restitution: melee damage and an interrupt on targets in Area of Effect
    Script Notes   : classspells (Eternal Pigs) 2027.01.01: damage first; the interrupt only when the hit landed.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts 81 - 135 melee damage on targets in Area of Effect
    SpellDamage(Target, DmgType, MinVal, MaxVal)

    -- Interrupts targets in Area of Effect
    if LastSpellAttackHit() then
        Interrupt(Caster, Target)
    end
end
