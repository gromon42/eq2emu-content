--[[
    Script Name    : Spells/Priest/Shaman/Defiler/DeadlyInvective.lua
    Script Purpose : Deadly Invective (5857), cast by Dread Invective
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- Percentage of the power the target spends that it also loses as health, by tier (2006 text of Dread Invective).
local DRAIN_PCT = { [1] = 44, [2] = 47, [3] = 50, [4] = 55, [5] = 60, [7] = 76, [9] = 80, [10] = 83 }

-- Disease damage at once and every 4 s for 24 s; while it lasts, power the target spends also comes off its health.
function cast(Caster, Target, Dmg)
    SpellDamage(Target, 8, Dmg, Dmg)

    -- proc 23 (power spent) and GetLastPowerSpent come with the 31/12 server build
    if GetLastPowerSpent ~= nil then
        AddProc(Target, 23, 100)
    end
end

function tick(Caster, Target, Dmg)
    SpellDamage(Target, 8, Dmg, Dmg)
end

-- Caster here is the afflicted enemy (the proc's owner).
function proc(Caster, Target, Type, Dmg)
    if Type ~= 23 or GetLastPowerSpent == nil or not IsAlive(Caster) then
        return
    end
    local Pct = DRAIN_PCT[GetSpellTier()] or DRAIN_PCT[1]
    local Drain = math.floor(GetLastPowerSpent(Caster) * Pct / 100)
    if Drain > 0 then
        SpellDamage(Caster, 8, Drain, Drain)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
