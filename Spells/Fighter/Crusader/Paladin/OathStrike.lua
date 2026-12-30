--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/OathStrike.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:04
    Script Purpose : 
                   : 
--]]

local function Roll(MinVal, MaxVal)
    if MaxVal == nil or MaxVal <= MinVal then
        return MinVal
    end
    return math.random(math.floor(MinVal), math.floor(MaxVal))
end

function cast(Caster, Target, DmgType, MinVal, MaxVal, DotType, DotMin, DotMax)
    -- Inflicts divine damage on target
    SpellDamage(Target, DmgType, Roll(MinVal, MaxVal))
end

function tick(Caster, Target, DmgType, MinVal, MaxVal, DotType, DotMin, DotMax)
    -- Inflicts divine damage on target every 4 seconds
    if DotMin ~= nil then
        SpellDamage(Target, DotType, Roll(DotMin, DotMax))
    end
end
