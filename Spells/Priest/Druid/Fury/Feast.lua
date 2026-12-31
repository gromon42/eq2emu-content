--[[
    Script Name    : Spells/Priest/Druid/Fury/Feast.lua
    Script Author  : neatz09
    Script Date    : 2019.10.09 05:10:06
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

-- Each 20 % the enemy loses, the fury casts FeastID (Savage Feast) on their group.
function cast(Caster, Target, FeastID)
    SetTempVariable(Target, MarkKey(Caster), tostring(HealthPct(Target)))
    AddProc(Target, 15, 100)
end

function proc(Caster, Target, Type, FeastID)
    local Fury = GetSpellCaster()
    if Type ~= 15 or Fury == nil or not IsAlive(Fury) then
        return
    end
    local Key = MarkKey(Fury)
    local Mark = tonumber(GetTempVariable(Caster, Key)) or 100
    if HealthPct(Caster) <= Mark - 20 then
        SetTempVariable(Caster, Key, tostring(Mark - 20))
        CastSpell(Fury, FeastID, GetSpellTier(), Fury)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
