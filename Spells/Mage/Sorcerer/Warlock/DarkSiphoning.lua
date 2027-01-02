--[[
    Script Name    : Spells/Mage/Sorcerer/Warlock/DarkSiphoning.lua
    Script Author  : neatz09
    Script Date    : 2019.10.12 12:10:50
    Script Purpose : 
                   : 
--]]

-- Decreases power of target encounter by 50 - 61 instantly and every 3 seconds
-- Inflicts 117 - 218 poison damage on target encounter instantly and every 3 seconds
-- Heals group members (AE) for 64 - 119 instantly and every 3 seconds
-- Increases power of group members (AE) by 1.3% instantly and every 3 seconds
--     This effect cannot be critically applied.

-- the encounter loses power (the spell data holds the drain as negative numbers)
local function DrainEncounter(MinDrain, MaxDrain)
    local Drain = math.abs(math.random(math.min(MinDrain, MaxDrain), math.max(MinDrain, MaxDrain)))
    local Targets = GetSpellTargets()
    if Targets == nil then
        return
    end
    for _, Enemy in ipairs(Targets) do
        if Enemy ~= nil and IsAlive(Enemy) then
            ModifyPower(Enemy, -math.min(Drain, GetPower(Enemy)))
        end
    end
end

function cast(Caster, Target, PotDebuffMin, PotDebuffMax, DoTType, DotMin, DotMax, HealMin, HealMax, Pwr)
    DrainEncounter(PotDebuffMin, PotDebuffMax)
    SpellDamage(Target, DoTType, DotMin, DotMax)
    local group = GetGroup(Caster)
    if group == nil then
        SpellHeal("Heal", HealMin, HealMax, Caster)
        SpellHealPct("Power", Pwr, false, true, Caster, 1, true)
    else
        for k,v in ipairs(group) do
            SpellHeal("Heal", HealMin, HealMax, v)
            SpellHealPct("Power", Pwr, false, true, v, 1, true)
        end
    end
end

function tick(Caster, Target, PotDebuffMin, PotDebuffMax, DoTType, DotMin, DotMax, HealMin, HealMax, Pwr)
    DrainEncounter(PotDebuffMin, PotDebuffMax)
    SpellDamage(Target, DoTType, DotMin, DotMax)
    local group = GetGroup(Caster)
    if group == nil then
        SpellHeal("Heal", HealMin, HealMax, Caster)
        SpellHealPct("Power", Pwr, false, true, Caster, 1, true)
    else
        for k,v in ipairs(group) do
            SpellHeal("Heal", HealMin, HealMax, v)
            SpellHealPct("Power", Pwr, false, true, v, 1, true)
        end
    end
end