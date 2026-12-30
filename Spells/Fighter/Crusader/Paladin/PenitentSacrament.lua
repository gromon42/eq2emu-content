--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/PenitentSacrament.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:37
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

function cast(Caster, Target, MaxHealth, HealMin, HealMax)
    -- Increases Max Health of caster
    AddSpellBonus(Target, 606, MaxHealth)
    -- Heals caster for a % of max health; cannot be critical or modified
    HealPct(Caster, HealMin, HealMax)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
