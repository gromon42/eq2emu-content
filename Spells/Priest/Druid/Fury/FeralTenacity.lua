--[[
    Script Name    : Spells/Priest/Druid/Fury/FeralTenacity.lua
    Script Author  : neatz09, death save by classspells (Eternal Pigs)
    Script Date    : 2020.10.27 11:10:43, 2027.01.02
    Script Purpose : Feral Tenacity: death save on one ally
                   :
--]]

-- On death this spell will cast Feral Tenacity on target.  Lasts for 24.0 seconds.
--     Heals target for 256
--     Heals target for 64 every 2 seconds
--     Increases AGI of target by 28.6
--     Grants a total of 1 trigger of the spell.

-- A hit that would kill the target holds them at 1 hp and runs proc 22 (death save): they cast Feral Tenacity
-- (5451) on themselves, which heals them above 0, and the spell's one trigger is used.
function cast(Caster, Target, HealAmt, TickAmt, Agi, Triggers)
    AddProc(Target, 22, 100)
    SetSpellTriggerCount(Triggers, 1)
end

-- Caster here is the one being saved (the proc's owner).
function proc(Caster, Target, Type, HealAmt, TickAmt, Agi, Triggers)
    if Type ~= 22 then
        return
    end

    local Spell = GetSpell(5451, GetSpellTier())
    if Spell ~= nil then
        SetSpellDataIndex(Spell, 0, HealAmt)
        SetSpellDataIndex(Spell, 1, TickAmt)
        SetSpellDataIndex(Spell, 2, Agi)
        CastCustomSpell(Spell, Caster, Caster)
    end

    -- no CancelSpell here: the server is walking the proc list; the last trigger cancels the spell afterwards
    RemoveProc(Caster)
    RemoveTriggerFromSpell()
end

function remove(Caster, Target)
    RemoveProc(Target)
end
