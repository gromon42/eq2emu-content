--[[
    Script Name    : Spells/Priest/Druid/Warden/Spores.lua
    Script Purpose : Spores (5860, 5861), cast by Numbing / Tranquilizing Spores
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

-- Heals at once and every 2 s for 10 s: Low-High above 50 % health, LowHurt-HighHurt at 50 % or less.
local function Heal(Target, Low, High, LowHurt, HighHurt)
    if GetHP(Target) > GetMaxHP(Target) / 2 then
        SpellHeal("Heal", Low, High, Target)
    else
        SpellHeal("Heal", LowHurt, HighHurt, Target)
    end
end

function cast(Caster, Target, Low, High, LowHurt, HighHurt)
    Heal(Target, Low, High, LowHurt, HighHurt)
end

function tick(Caster, Target, Low, High, LowHurt, HighHurt)
    Heal(Target, Low, High, LowHurt, HighHurt)
end
