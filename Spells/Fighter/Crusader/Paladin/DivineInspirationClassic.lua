--[[
    Script Name    : Spells/Fighter/Crusader/Paladin/DivineInspirationClassic.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.09 09:11:53
    Script Purpose : 
                   : 
--]]

local RACE_UNDEAD = 333

local function IsUndead(Spawn)
    return Spawn ~= nil and CheckRaceType(Spawn, RACE_UNDEAD) == true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    -- On a hit this spell may cast Divine Strike on target of attack (about 1.6 times a minute), group members
    AddProc(Target, 3, 12.5, nil, 1)
end

function proc(Caster, Target, Type, DmgType, MinVal, MaxVal)
    if Type ~= 3 or Target == nil or not IsAlive(Target) or MinVal == nil then
        return
    end
    ProcDamage(Caster, Target, "Divine Strike", DmgType, MinVal, MaxVal or MinVal)
    -- the same damage again if target is undead
    if IsUndead(Target) and IsAlive(Target) then
        ProcDamage(Caster, Target, "Divine Strike", DmgType, MinVal, MaxVal or MinVal)
    end
end

function remove(Caster, Target)
    RemoveProc()
end
