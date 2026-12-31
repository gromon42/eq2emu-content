--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/BlindingBash.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:20
    Script Purpose : 
                   : 
--]]

local function Roll(MinVal, MaxVal)
    if MaxVal == nil or MaxVal <= MinVal then
        return MinVal
    end
    return math.random(math.floor(MinVal), math.floor(MaxVal))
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

function cast(Caster, Target, DmgType, MinVal, MaxVal, Hate)
    SpellDamage(Target, DmgType, Roll(MinVal, MaxVal))
    if Hate ~= nil then
        AddHate(Caster, Target, Hate, 1)
    end
    -- Applies Knockdown (2.5 seconds): throws target back, blurs, stuns; not on epic targets
    if not IsEpic(Target) and LastSpellAttackHit() then
        Knockback(Caster, Target, 1500)
        ApplyKnockdown(Caster, Target, 25)
    end
end
