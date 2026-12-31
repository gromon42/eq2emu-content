--[[
    Script Name    : Spells/Scout/Rogue/Swashbuckler/Hamstring.lua
    Script Author  : neatz09
    Script Date    : 2019.10.11 10:10:02
    Script Purpose : 
                   : 
--]]

-- Inflicts 211 - 352 melee damage on target
function cast(Caster, Target, DmgType, MinVal, MaxVal, Snare)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    if LastSpellAttackHit() then
        -- Slows target; 5% chance to dispel when target receives hostile action or takes damage
        SetSpellSnareValue(Snare, Target)
        AddControlEffect(Target, 11)
        AddProc(Target, 2, 5)
    end
end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 11)
    RemoveProc(Target)
end
