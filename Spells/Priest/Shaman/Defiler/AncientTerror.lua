--[[
    Script Name    : Spells/Priest/Shaman/Defiler/AncientTerror.lua
    Script Author  : neatz09
    Script Date    : 2019.10.10 10:10:36
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Makes target afraid
-- 30% chance to dispel when target takes damage
-- Does not affect Epic targets
-- Resistibility increases against targets higher than level 29.

function cast(Caster, Target)
    if IsEpic(Target) then
        return
    end
    AddControlEffect(Target, 6)
    AddProc(Target, 2, 30)
end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 6)
    RemoveProc(Target)
end
