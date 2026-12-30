--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/UnyieldingConviction.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:03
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
    -- Inflicts divine damage on targets in Area of Effect
    SpellDamage(Target, DmgType, Roll(MinVal, MaxVal))
    -- Stuns targets in Area of Effect, if Target is not Epic
    local Targets = GetSpellTargets()
    if Targets ~= nil then
        for _, Spawn in pairs(Targets) do
            if Spawn ~= nil and IsAlive(Spawn) and not IsEpic(Spawn) then
                AddControlEffect(Spawn, 4, 1)
            end
        end
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 4)
end
