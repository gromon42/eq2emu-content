--[[
    Script Name    : Spells/Scout/Rogue/Swashbuckler/Viscerate.lua
    Script Author  : Jabantiz
    Script Date    : 2013.12.15 08:12:23
    Script Purpose : Unfriendly Reminder, Cat's Paw: positional melee damage and an AGI debuff
    Script Notes   : classspells (Eternal Pigs) 2027.01.01: damage first; the debuff only when the hit landed.
--]]

function precast(Caster, Target)
    if IsFlanking(Caster, Target) then
        return true
    else
        SendMessage(Caster, "You must be flanking or behind your target to use this ability!", "yellow")
        return false
    end
end

function cast(Caster, Target, BonusAmt, DmgType, MinVal, MaxVal)
    -- Inflicts 16 - 27 melee damage on target
    if MaxVal ~= nil and MinVal < MaxVal then
        SpellDamage(Target, DmgType, math.random(MinVal, MaxVal))
    else
        SpellDamage(Target, DmgType, MinVal)
    end

    -- Decreases AGI of target by 5.0
    if LastSpellAttackHit() then
        AddSpellBonus(Target, 2, BonusAmt)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
