--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/OmenofBattle.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:05
    Script Purpose : 
                   : 
--]]

local function Roll(MinVal, MaxVal)
    if MaxVal == nil or MaxVal <= MinVal then
        return MinVal
    end
    return math.random(math.floor(MinVal), math.floor(MaxVal))
end

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    Interrupt(Caster, Target)
    SpellDamage(Target, DmgType, Roll(MinVal, MaxVal))
end
