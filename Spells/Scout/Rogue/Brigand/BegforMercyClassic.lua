--[[
    Script Name    : Spells/Scout/Rogue/Brigand/BegforMercyClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.03 11:12:54
    Script Purpose : Beg for Mercy / Plead for Mercy (Brigand)
                   :
--]]

-- On a non-fighter ally: absorbs Pct % of each hit, 3 hits, then ends. Each time they are damaged, every living member
-- of the attacker's encounter (spawn group) hates them Hate less and moves them one place down its hate list.
function precast(Caster, Target)
    if GetArchetypeName(Target) == "Fighter" then
        return false, 44
    end
    return true
end

function cast(Caster, Target, Pct, Hate)
    AddWard(1000000, 1, 0, 0, math.floor(Pct + 0.5), 0, 0, 3)
    AddProc(Target, 15, 100)
end

-- Caster here is the protected ally (the proc's owner), Target the attacker.
local function Beg(Ally, Mob, Hate)
    ProcHate(Ally, Mob, -Hate, "Beg")

    -- ChangeThreatPosition comes with the 31/12 server build
    if ChangeThreatPosition ~= nil then
        ChangeThreatPosition(Ally, Mob, 1)
    end
end

function proc(Caster, Target, Type, Pct, Hate)
    if Type ~= 15 or Target == nil or IsPlayer(Target) then
        return
    end
    local Encounter = GetGroup(Target)
    if Encounter == nil then
        Beg(Caster, Target, Hate)
        return
    end
    for _, Mob in ipairs(Encounter) do
        if IsAlive(Mob) then
            Beg(Caster, Mob, Hate)
        end
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
    RemoveWard()
end
