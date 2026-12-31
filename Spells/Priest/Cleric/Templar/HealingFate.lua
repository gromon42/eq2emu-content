--[[
    Script Name    : Spells/Priest/Cleric/Templar/HealingFate.lua
    Script Author  : neatz09
    Script Date    : 2019.11.04 08:11:11
    Script Purpose : 
                   : 
--]]

-- Each 20 % of max health the enemy loses after the cast fires once. The mark is kept on the enemy as a temporary
-- variable named after this spell and its caster.
local function MarkKey(Owner)
    return "pigs_drop20_" .. GetSpellID() .. "_" .. GetID(Owner)
end

local function HealthPct(Spawn)
    local Max = GetMaxHP(Spawn)
    if Max == nil or Max <= 0 then
        return 100
    end
    return math.floor(GetHP(Spawn) * 100 / Max)
end

-- Redemptive Fate / Atoning Fate: each 20 % the enemy loses, the templar casts FateID (Fate of Healing).
function cast(Caster, Target, FateID)
    SetTempVariable(Target, MarkKey(Caster), tostring(HealthPct(Target)))
    AddProc(Target, 15, 100)
end

function proc(Caster, Target, Type, FateID)
    local Templar = GetSpellCaster()
    if Type ~= 15 or Templar == nil or not IsAlive(Templar) then
        return
    end
    local Key = MarkKey(Templar)
    local Mark = tonumber(GetTempVariable(Caster, Key)) or 100
    if HealthPct(Caster) <= Mark - 20 then
        SetTempVariable(Caster, Key, tostring(Mark - 20))
        CastSpell(Templar, FateID, GetSpellTier(), Templar)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
