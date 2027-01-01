--[[
    Script Name    : Spells/Scout/HiltStrike.lua
    Script Author  : neatz09
    Script Date    : 2020.09.03 11:09:49
    Script Purpose : Hilt Strike: crushing damage, an interrupt and a stun (not on Epic targets)
    Script Notes   : classspells (Eternal Pigs) 2027.01.01: damage first; the interrupt and stun only when the
                     hit landed.
--]]

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- Inflicts 17 - 21 crushing damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)

    if LastSpellAttackHit() then
        -- Interrupts target
        Interrupt(Caster, Target)

        -- Stuns target, if Target is not Epic
        if not IsEpic(Target) then
            AddControlEffect(Target, 4)
        end
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 4)
end
