--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/ChainsofTorment.lua
    Script Author  : Cynnar
    Script Date    : 2016.09.21 19:19:47
    Script Purpose : 
                   : 
--]]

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
    -- Applies Chains of Torment on termination: fear and slow for 5 s (spell 5518, from the restart)
    if Caster == nil or Target == nil or not IsAlive(Target) or IsEpic(Target) then
        return
    end
    local Spell = GetSpell(5518, 1)
    if Spell ~= nil and Slow ~= nil then
        SetSpellDataIndex(Spell, 0, Slow)
        CastCustomSpell(Spell, Caster, Target)
    end
end
