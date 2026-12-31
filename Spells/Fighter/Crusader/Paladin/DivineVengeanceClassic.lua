--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/DivineVengeanceClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:01
    Script Purpose : 
                   : 
--]]

local function Roll(MinVal, MaxVal)
    if MaxVal == nil or MaxVal <= MinVal then
        return MinVal
    end
    return math.random(math.floor(MinVal), math.floor(MaxVal))
end

local RACE_UNDEAD = 333

local function IsUndead(Spawn)
    return Spawn ~= nil and CheckRaceType(Spawn, RACE_UNDEAD) == true
end

-- Knockdown 5001 (stun and blur, not on epic targets) cast with the effect's length in tenths of a second:
-- an art with no duration cannot hold a stun itself, it would end at once
local function ApplyKnockdown(Caster, Target, Tenths)
    if Caster == nil or Target == nil or not IsAlive(Target) or IsEpic(Target) then
        return
    end
    local Spell = GetSpell(5001, 1)
    if Spell ~= nil then
        SetSpellData(Spell, "duration1", Tenths)
        SetSpellData(Spell, "duration2", Tenths)
        CastCustomSpell(Spell, Caster, Target)
    end
end

-- Glorious Strike: divine damage, more on undead, stun for 2 seconds if the target is not epic
local function GloriousStrike(Caster, Target, DmgType, MinVal, MaxVal, BonusType, BonusMin, BonusMax)
    if Target == nil or not IsAlive(Target) or MinVal == nil then
        return
    end
    ProcDamage(Caster, Target, "Glorious Strike", DmgType, MinVal, MaxVal or MinVal)
    if BonusMin ~= nil and IsUndead(Target) and IsAlive(Target) then
        ProcDamage(Caster, Target, "Glorious Strike", BonusType, BonusMin, BonusMax or BonusMin)
    end
    ApplyKnockdown(Caster, Target, 20)
end

function cast(Caster, Target, GsType, GsMin, GsMax, BonusType, BonusMin, BonusMax, DmgType, MinVal, MaxVal)
    -- Inflicts divine damage on target
    SpellDamage(Target, DmgType, Roll(MinVal, MaxVal))
    -- Applies Glorious Strike on termination (the art has no duration: right after the hit)
    if LastSpellAttackHit() then
        GloriousStrike(Caster, Target, GsType, GsMin, GsMax, BonusType, BonusMin, BonusMax)
    end
end
