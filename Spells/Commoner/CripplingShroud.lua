--[[
    Script Name    : Spells/Commoner/CripplingShroud.lua
    Script Author  : neatz09
    Script Date    : 2020.04.09 08:04:38
    Script Purpose : Crippling Shroud heroic opportunity (2004 version)
--]]

-- Reactive for 36 seconds: the first enemy that damages the target is slowed by 10% for 36 seconds.

local CRIPPLED = 2559002

function cast(Caster, Target, Triggers)
    AddProc(Target, 15, 100, nil, 1)
    SetSpellTriggerCount(Triggers, 1)
end

function proc(Caster, Target, Type, Triggers)
    CastSpell(Target, CRIPPLED, 1, Caster)
    RemoveTriggerFromSpell(1)
end

function remove(Caster, Target)
    RemoveProc(Target)
end
