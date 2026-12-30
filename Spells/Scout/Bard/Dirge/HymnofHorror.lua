--[[
    Script Name    : Spells/Scout/Bard/Dirge/HymnofHorror.lua
    Script Author  : neatz09
    Script Date    : 2020.01.24 10:01:00
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- 1% chance to apply Knockdown.  Lasts for 1.5 seconds.
--     Throws target back
--     Blurs vision of target
--     Stuns target
--     Does not affect Epic targets
-- Interrupts targets in Area of Effect
-- Blurs vision of targets in Area of Effect

function cast(Caster, Target)
    -- Interrupts and blurs vision of the targets
    Interrupt(Caster, Target)
    BlurVision(Target, 1.0)
    -- 1% chance to apply Knockdown. Lasts for 1.5 seconds.
    if not IsEpic(Target) and math.random(100) <= 1 then
        ApplyKnockdown(Caster, Target, 15)
    end
end

function remove(Caster, Target)
    BlurVision(Target, 0)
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
