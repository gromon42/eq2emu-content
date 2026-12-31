--[[
    Script Name    : Spells/Scout/Bard/Troubador/SandrasDeafeningStrike.lua
    Script Author  : Zcoretri
    Script Date    : 17.March.2014
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, DmgType, MinDmg, MaxDmg, MinDecrease, MaxDecrease, MinIncrease, MaxIncrease)
    SpellDamage(Target, DmgType, MinDmg, MaxDmg)
    -- the data hold the drain as negative numbers (-52 to -87)
    local lo = math.min(MinDecrease, MaxDecrease)
    local hi = math.max(MinDecrease, MaxDecrease)
    local drain = math.random(math.floor(lo), math.floor(hi))
    if IsAlive(Target) and GetPower(Target) > 0 then
        ModifyPower(Target, math.max(drain, -GetPower(Target)))
    end
    ModifyPower(Caster, math.random(math.floor(MinIncrease), math.floor(MaxIncrease)))
end
