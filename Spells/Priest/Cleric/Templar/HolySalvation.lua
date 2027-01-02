--[[
    Script Name    : Spells/Priest/Cleric/Templar/HolySalvation.lua
    Script Author  : neatz09, death save by classspells (Eternal Pigs)
    Script Date    : 2020.10.27 12:10:03, 2027.01.02
    Script Purpose : Holy Salvation: death save on the group
                   :
--]]

-- On death this spell will cast Salvation on target.  Lasts for 36.0 seconds.
--     Heals target for 512
--     Increases Mitigation of target vs physical damage by 369
--     Grants a total of 1 trigger of the spell.

-- A hit that would kill a member holds them at 1 hp and runs proc 22 (death save): they cast Salvation on
-- themselves, which heals them above 0, and the spell's one trigger is used.
function cast(Caster, Target, HealAmt, MitAmt, Triggers)
    AddProc(Target, 22, 100)
    SetSpellTriggerCount(Triggers, 1)
end

-- Caster here is the member being saved (the proc's owner).
function proc(Caster, Target, Type, HealAmt, MitAmt, Triggers)
    if Type ~= 22 then
        return
    end

    local Spell = GetSpell(5448, GetSpellTier())
    if Spell ~= nil then
        SetSpellDataIndex(Spell, 0, HealAmt)
        SetSpellDataIndex(Spell, 1, MitAmt)
        CastCustomSpell(Spell, Caster, Caster)
    end

    -- no CancelSpell here: the server is walking the proc list; the last trigger cancels the spell afterwards
    RemoveProc(Caster)
    RemoveTriggerFromSpell()
end

function remove(Caster, Target)
    RemoveProc(Target)
end
