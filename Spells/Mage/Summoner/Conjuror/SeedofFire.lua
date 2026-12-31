--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/SeedofFire.lua
    Script Purpose : Seed of Fire (5851), cast by Fire Seed's proc
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

-- Heat damage at once and every 4 s for 16 s. If the enemy dies with it: Blooming Flames, heat damage on every other
-- living member of its encounter (spawn group), from the ally who planted the seed.
function cast(Caster, Target, DotLow, DotHigh, BloomLow, BloomHigh)
    SpellDamage(Target, 3, DotLow, DotHigh)
    AddProc(Target, 13, 100)
end

function tick(Caster, Target, DotLow, DotHigh, BloomLow, BloomHigh)
    SpellDamage(Target, 3, DotLow, DotHigh)
end

function proc(Caster, Target, Type, DotLow, DotHigh, BloomLow, BloomHigh)
    if Type ~= 13 then
        return
    end
    local Seeder = GetSpellCaster()
    local Encounter = GetGroup(Caster)
    if Seeder == nil or Encounter == nil then
        return
    end
    local DeadID = GetID(Caster)
    for _, Mob in ipairs(Encounter) do
        if GetID(Mob) ~= DeadID and IsAlive(Mob) then
            ProcDamage(Seeder, Mob, "Blooming Flames", 3, BloomLow, BloomHigh)
        end
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
