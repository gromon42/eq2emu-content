--[[
    Script Name    : Spells/Scout/Rogue/Swashbuckler/DeviousBlade.lua
    Script Author  : neatz09
    Script Date    : 2019.11.04 10:11:32
    Script Purpose : 
                   : 
--]]

-- Inflicts 443 - 542 melee damage on target
function cast(Caster, Target, DmgType, MinVal, MaxVal, Hate)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    if LastSpellAttackHit() then
        SetSpellTriggerCount(1, 1)
        AddProc(Caster, 3, 100)
    end
end

function proc(Caster, Target, Type, DmgType, MinVal, MaxVal, Hate)
    if Type ~= 3 or Target == nil or not IsAlive(Target) then
        return
    end
    local Spell = GetSpell(5446, 1)
    if Spell ~= nil and Hate ~= nil then
        SetSpellDataIndex(Spell, 0, Hate)
        CastCustomSpell(Spell, Caster, Target)
    end
    RemoveTriggerFromSpell()
end

function remove(Caster, Target)
    RemoveProc(Caster)
end
