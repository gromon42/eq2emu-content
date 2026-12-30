--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/PrayerofDevotion.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:10
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, MaxHealth, HealMin, HealMax)
    -- Increases Max Health of group members (AE)
    AddSpellBonus(Target, 606, MaxHealth)
    -- Heals group members (AE) for a % of their max health; cannot be critical or modified
    if HealMin == nil then
        return
    end
    local Targets = GetSpellTargets()
    if Targets == nil then
        return
    end
    for _, Spawn in pairs(Targets) do
        if Spawn ~= nil and IsAlive(Spawn) then
            local Pct = HealMin
            if HealMax ~= nil and HealMax > HealMin then
                Pct = HealMin + math.random() * (HealMax - HealMin)
            end
            local Amount = math.floor(GetMaxHP(Spawn) * Pct / 100)
            if Amount > 0 then
                ModifyHP(Spawn, Amount)
            end
        end
    end
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
