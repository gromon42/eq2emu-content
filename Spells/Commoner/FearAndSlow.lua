--[[
    Script Name    : Spells/Commoner/FearAndSlow.lua
    Script Purpose : follow-up of Chains of Torment (5518) and Paralyzing Fear (5519): fear + slow, 5 s.
                   : data: 0 slow percent
--]]

function cast(Caster, Target, Slow)
    -- Makes target afraid
    AddControlEffect(Target, 6)
    -- Slows target by Slow%
    if Slow ~= nil then
        SetSpellSnareValue(Slow, Target)
        AddControlEffect(Target, 11)
    end
    -- 30% chance to dispel when target takes damage
    AddProc(Target, 2, 30.0)
end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 6)
    RemoveControlEffect(Target, 11)
    RemoveProc(Target)
end
