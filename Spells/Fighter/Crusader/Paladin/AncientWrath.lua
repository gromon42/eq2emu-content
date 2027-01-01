--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/AncientWrath.lua
    Script Author  : Jabantiz
    Script Date    : 2013.12.06 08:12:08
    Script Purpose : Ancient Wrath: divine damage and a stun on targets in Area of Effect
    Script Notes   : classspells (Eternal Pigs) 2027.01.01: damage first; the stun only when the hit landed.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts 66 - 110 divine damage on targets in Area of Effect
    if MaxVal ~= nil and MinVal < MaxVal then
        SpellDamage(Target, DmgType, math.random(MinVal, MaxVal))
    else
        SpellDamage(Target, DmgType, MinVal)
    end

    -- Stuns targets in Area of Effect, if Target is not Epic
    if LastSpellAttackHit() and not IsEpic(Target) then
        AddControlEffect(Target, 4)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 4)
end
