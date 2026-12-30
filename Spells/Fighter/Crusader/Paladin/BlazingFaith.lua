--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/BlazingFaith.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:52
    Script Purpose : 
                   : 
--]]

local function Roll(MinVal, MaxVal)
    if MaxVal == nil or MaxVal <= MinVal then
        return MinVal
    end
    return math.random(math.floor(MinVal), math.floor(MaxVal))
end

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

function cast(Caster, Target, DmgType, MinVal, MaxVal, HealMin, HealMax)
    SpellDamage(Target, DmgType, Roll(MinVal, MaxVal))
    -- Heals caster for a % of max health; cannot be critical or modified
    HealPct(Caster, HealMin, HealMax)
end
