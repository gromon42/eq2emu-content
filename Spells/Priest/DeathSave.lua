--[[
    Script Name    : Spells/Priest/DeathSave.lua
    Script Purpose : Death saves: Nature's Reprieve, Eidolic Savior, Eerie Avenger, Minion's Intervention
    Script Author  : classspells (Eternal Pigs, group 2)
    Script Date    : 2026.12.31
--]]

-- On an ally (or pet), 1 trigger: when a hit would kill them, the server holds them at 1 hp and runs proc 22
-- (death save, 31/12 server build). They cast SaveID on themselves and the save ends.
function cast(Caster, Target, SaveID)
    AddProc(Target, 22, 100)
end

-- Caster here is the one being saved (the proc's owner).
function proc(Caster, Target, Type, SaveID)
    if Type ~= 22 then
        return
    end
    CastSpell(Caster, SaveID, GetSpellTier(), Caster)
    -- no CancelSpell here: the server is walking the proc list; without its proc the save does nothing more
    RemoveProc(Caster)
end

-- Eidolic Savior's tiers tick every 6 s (call_frequency 60): without a tick function the server ends the
-- spell at its first tick
function tick(Caster, Target, SaveID)
end

function remove(Caster, Target)
    RemoveProc(Target)
end
