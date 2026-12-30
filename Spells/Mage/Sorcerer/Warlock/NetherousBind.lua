--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/NetherousBind.lua
    Script Author  : Jabantiz
    Script Date    : 2014.01.14 05:01:35
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)


function precast(Caster, Target)
    -- Does not affect Epic targets
    if IsEpic(Target) then
        return false, 43
    end
    return true
end

function cast(Caster, Target, Slow)
    -- Roots target; 15% chance to dispel when target takes damage
    AddControlEffect(Target, 5)
    AddProc(Target, 2, 15.0)
end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target, Reason, Slow)
    RemoveControlEffect(Target, 5)
    RemoveProc(Target)
    -- Applies Element of Fear on termination: fear and slow for 5 s (spell 5519, from the restart)
    if Caster == nil or Target == nil or not IsAlive(Target) or IsEpic(Target) then
        return
    end
    local Spell = GetSpell(5519, 1)
    if Spell ~= nil and Slow ~= nil then
        SetSpellDataIndex(Spell, 0, Slow)
        CastCustomSpell(Spell, Caster, Target)
    end
end
