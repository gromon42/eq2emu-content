--[[
    Script Name    : Spells/Scout/Rogue/Brigand/Deceit.lua
    Script Author  : neatz09
    Script Date    : 2020.05.13 09:05:05
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Increases Haste of caster by 18.7
-- On a melee hit this spell may cast Knockdown on target of attack.  Lasts for 2.5 seconds.  Triggers about 4.0 times per minute. 
--     Throws target back
--     Blurs vision of target
--     Stuns target
--     Does not affect Epic targets

function cast(Caster, Target, Haste)
    if Haste == nil then
        return
    end
    -- Increases Haste of caster by 18.7
    AddSpellBonus(Target, 617, Haste)
    -- On a melee hit this spell may cast Knockdown on target of attack (2.5 s, about 4 times a minute)
    AddProc(Target, 3, 16)
end

function proc(Self, Victim, Type, Haste)
    if Type == 3 and Victim ~= nil and not IsEpic(Victim) then
        Knockback(Self, Victim, 2500)
        ApplyKnockdown(Self, Victim, 25)
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
    RemoveProc(Target)
end

-- Knockdown 5001 (stun and blur, not on epic targets) cast with this length in tenths of a second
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
