--[[
    Script Name    : Spells/Commoner/Pin.lua
    Script Author  : neatz09
    Script Date    : 2020.10.28 03:10:23
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target)
    -- Roots target
    AddControlEffect(Target, 5)
    -- 5% chance to dispel when target takes damage
    AddProc(Target, 15, 5)
end

function proc(Caster, Target, Type)
    if Type == 15 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 5)
    RemoveProc(Target)
end
