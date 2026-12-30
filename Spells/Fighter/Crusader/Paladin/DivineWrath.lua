--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/DivineWrath.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:48
    Script Purpose : 
                   : 
--]]

-- % of the healed one's max health. Not a group spell, so SpellHealPct heals only the spawn given; dead ones are
-- skipped (a failed heal would fall back to the spell's own targets)
local function HealPct(Spawn, MinPct, MaxPct)
    if Spawn == nil or not IsAlive(Spawn) or MinPct == nil then
        return
    end
    local Pct = MinPct
    if MaxPct ~= nil and MaxPct > MinPct then
        Pct = MinPct + math.random() * (MaxPct - MinPct)
    end
    SpellHealPct("Heal", Pct, false, false, Spawn, 1, true)
end

local function HealGroupPct(Caster, MinPct, MaxPct, Range)
    local Group = GetGroup(Caster)
    if Group == nil then
        HealPct(Caster, MinPct, MaxPct)
        return
    end
    local CasterZone = GetZoneID(GetZone(Caster))
    for _, Member in pairs(Group) do
        if Member ~= nil and GetZoneID(GetZone(Member)) == CasterZone and GetDistance(Caster, Member) <= Range then
            HealPct(Member, MinPct, MaxPct)
        end
    end
end

function cast(Caster, Target, DmgType, MinVal, MaxVal, HealMin, HealMax)
    -- Inflicts divine damage on targets in Area of Effect
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Heals group members (AE) for a % of max health; cannot be critical or modified
    HealGroupPct(Caster, HealMin, HealMax, 20)
end
