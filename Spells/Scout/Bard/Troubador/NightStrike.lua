--[[
    Script Name    : Spells/Scout/Bard/Troubador/NightStrike.lua
    Script Author  : Zcoretri
    Script Date    : 17.March.2014
    Script Purpose : Clara's Midnight Cadence, Startling Shriek: melee damage from stealth and an INT debuff
    Script Notes   : classspells (Eternal Pigs) 2027.01.01: damage first; the debuff only when the hit landed.
--]]

function precast(Caster, Target)
    -- You must be sneaking to use this ability.
    if IsStealthed(Caster) then
        return true
    else
        SendMessage(Caster, "You must be sneaking to use this ability!", "yellow")
        return false, 0
    end
end

function cast(Caster, Target, DmgType, MinDmg, MaxDmg, IntAmt)
    -- Inflicts melee damage on target
    SpellDamage(Target, DmgType, MinDmg, MaxDmg)

    -- Decreases INT of target by 10.4
    if LastSpellAttackHit() then
        AddSpellBonus(Target, 4, IntAmt)
    end
end

function remove(Caster, Target, DmgType, MinDmg, MaxDmg, IntAmt)
    RemoveSpellBonus(Target)
end
