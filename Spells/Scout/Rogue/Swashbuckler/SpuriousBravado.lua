--[[
    Script Name    : Spells/Scout/Rogue/Swashbuckler/SpuriousBravado.lua
    Script Author  : neatz09
    Script Date    : 2019.11.04 10:11:56
    Script Purpose : 
                   : 
--]]

-- On a melee hit this spell may cast Bravado on caster.  Lasts for 20.0 seconds.  Triggers about 5.0 times per minute. 
--     Increases Hate Gain of caster by 5.0%
--     Increases Haste of caster by 28.5
--     Dispelled when target takes damage
-- Chance (data index 2) is the chance per melee hit; no chance in the data means no proc.

function cast(Caster, Target, Hate, Haste, Chance)
    if Chance ~= nil and Chance > 0 then
        AddProc(Target, 3, Chance)
    end
end

function proc(Caster, Target, Type, Hate, Haste, Chance)
    if Type ~= 3 then
        return
    end

    -- Bravado (5438) has the same tiers as this spell
    local Spell = GetSpell(5438, GetSpellTier())
    SetSpellDataIndex(Spell, 0, Hate)
    SetSpellDataIndex(Spell, 1, Haste)
    CastCustomSpell(Spell, Caster, Caster)
end

function remove(Caster, Target)
    RemoveProc(Target)
end
