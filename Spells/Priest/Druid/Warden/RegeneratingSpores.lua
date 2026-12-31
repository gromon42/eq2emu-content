--[[
    Script Name    : Spells/Priest/Druid/Warden/RegeneratingSpores.lua
    Script Author  : neatz09
    Script Date    : 2019.11.09 12:11:19
    Script Purpose : 
                   : 
--]]

-- On an ally: each hit they take has 8 % to make them cast SporesID (Spores) on themselves.
function cast(Caster, Target, SporesID)
    AddProc(Target, 15, 8)
end

function proc(Caster, Target, Type, SporesID)
    if Type == 15 and IsAlive(Caster) then
        CastSpell(Caster, SporesID, GetSpellTier(), Caster)
    end
end

function remove(Caster, Target)
    RemoveProc(Target)
end
