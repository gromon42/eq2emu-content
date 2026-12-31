--[[
    Script Name    : Spells/Mage/Enchanter/Illusionist/Manatap.lua
    Script Author  : neatz09
    Script Date    : 2019.10.12 03:10:32
    Script Purpose : 
                   : 
--]]

function Tap(Caster, Target, EncPwr, GrpPwr)
    -- drain the hostile target
    if Target ~= nil and EncPwr ~= nil and not IsPlayer(Target) and not IsPet(Target) then
        local Drain = math.min(math.abs(EncPwr), GetPower(Target))
        if Drain > 0 then
            ModifyPower(Target, -Drain)
        end
    end
    -- the group gains once per tick, not once per encounter member
    if GrpPwr == nil then
        return
    end
    local Initial = GetSpellInitialTarget()
    if Initial == nil or GetID(Initial) ~= GetID(Target) then
        return
    end
    local group = GetGroup(Caster)
    if group == nil then
        SpellHeal("Power", GrpPwr, GrpPwr, Caster)
    else
        for k, v in ipairs(group) do
            SpellHeal("Power", GrpPwr, GrpPwr, v)
        end
    end
end

function cast(Caster, Target, EncPwr, GrpPwr)
    Tap(Caster, Target, EncPwr, GrpPwr)
end

function tick(Caster, Target, EncPwr, GrpPwr)
    Tap(Caster, Target, EncPwr, GrpPwr)
end
