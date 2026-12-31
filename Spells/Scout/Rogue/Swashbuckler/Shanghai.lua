--[[
    Script Name    : Spells/Scout/Rogue/Swashbuckler/Shanghai.lua
    Script Author  : LordPazuzu
    Script Date    : 12/4/2024
    Script Purpose : 
                   : 
--]]

function precast(Caster, Target)
    -- You must be sneaking to use this ability.
    return IsStealthed(Caster)
end

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    Level = GetLevel(Caster)
    SpellLevel = 21
    Mastery = SpellLevel + 10

    if Level < Mastery then
        LvlBonus = Level - SpellLevel
        else LvlBonus = Mastery - SpellLevel
    end
    
    DmgBonus = math.floor(LvlBonus * 2.5)
    MinDmg = MinVal + DmgBonus
    MaxDmg = MaxVal + DmgBonus
    
    SpellDamage(Target, DmgType, MinDmg, MaxDmg)
    
    -- Applies Knockdown on termination. Lasts for 2.5 seconds.
    ApplyKnockdown(Caster, Target, 25)
end

-- Knockdown 5001 (stun and blur, not on epic targets) cast with this art's duration in tenths of a second:
-- the art itself has no duration, so an effect put on the target in cast() would end at once
function ApplyKnockdown(Caster, Target, Tenths)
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

