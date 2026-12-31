--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/BlindingLight.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:33
    Script Purpose : 
                   : 
--]]

local function Roll(MinVal, MaxVal)
    if MaxVal == nil or MaxVal <= MinVal then
        return MinVal
    end
    return math.random(math.floor(MinVal), math.floor(MaxVal))
end

function cast(Caster, Target, MinVal, MaxVal, Mit)
    -- Increases Threat to target encounter
    AddHate(Caster, Target, Roll(MinVal, MaxVal), 1)
    -- Decreases Mitigation of target encounter vs arcane damage
    AddSpellBonus(Target, 203, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
