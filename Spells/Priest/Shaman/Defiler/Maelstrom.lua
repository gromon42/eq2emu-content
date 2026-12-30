--[[
    Script Name    : Spells/Priest/Shaman/Defiler/Maelstrom.lua
    Script Author  : neatz09
    Script Date    : 2019.10.12 11:10:55
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Inflicts 337 - 412 disease damage on target encounter instantly and every 5 seconds
-- Decreases power of target encounter by 56 - 68 instantly and every 5 seconds
-- Heals group members (AE) for 365 - 446 instantly and every 5 seconds
-- Increases power of group members (AE) by 61 - 74 instantly and every 5 seconds

function cast(Caster, Target, DmgType, MinDmg, MaxDmg, MinDrain, MaxDrain, MinHeal, MaxHeal, MinPower, MaxPower)
    Pulse(Caster, Target, DmgType, MinDmg, MaxDmg, MinDrain, MaxDrain, MinHeal, MaxHeal, MinPower, MaxPower)
end

function tick(Caster, Target, DmgType, MinDmg, MaxDmg, MinDrain, MaxDrain, MinHeal, MaxHeal, MinPower, MaxPower)
    Pulse(Caster, Target, DmgType, MinDmg, MaxDmg, MinDrain, MaxDrain, MinHeal, MaxHeal, MinPower, MaxPower)
end

function Pulse(Caster, Target, DmgType, MinDmg, MaxDmg, MinDrain, MaxDrain, MinHeal, MaxHeal, MinPower, MaxPower)
    SpellDamage(Target, DmgType, MinDmg, MaxDmg)
    local Drain = math.random(math.min(MinDrain, MaxDrain), math.max(MinDrain, MaxDrain))
    local Targets = GetSpellTargets()
    if Targets ~= nil then
        for _, Enemy in ipairs(Targets) do
            if IsAlive(Enemy) then
                ModifyPower(Enemy, -math.abs(Drain))
            end
        end
    end
    if Caster == nil or not IsAlive(Caster) then
        return
    end
    local Members = GetGroup(Caster)
    if Members == nil or #Members == 0 then
        Members = { Caster }
    end
    for _, Member in ipairs(Members) do
        if IsAlive(Member) and GetDistance(Caster, Member) <= 50 then
            SpellHeal("Heal", MinHeal, MaxHeal, Member)
            ModifyPower(Member, math.random(MinPower, MaxPower))
        end
    end
end
