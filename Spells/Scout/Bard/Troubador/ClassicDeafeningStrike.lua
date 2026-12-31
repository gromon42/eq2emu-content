--[[
    Script Name    : Spells/Scout/Bard/Troubador/ClassicDeafeningStrike.lua
    Script Author  : Image
    Script Date    : 2025.08.10 15:58:21
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 56 - 93 mental damage on target
*Decreases power of target by 52 - 87
*Increases power of caster by 31 - 52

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
