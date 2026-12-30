--[[
    Script Name    : Spells/Priest/Shaman/Defiler/Purulence.lua
    Script Author  : John Adams
    Script Date    : 2013.08.11 07:08:16
    Script Purpose : 
                   : 
--]]

function cast(Caster, Target, Ward)
    if Ward == nil then
        return
    end
    local Count = 1
    local Targets = GetSpellTargets()
    if Targets ~= nil and #Targets > 0 then
        Count = #Targets
    end
    AddWard(math.floor(Ward / Count))
end

function remove(Caster, Target)
    RemoveWard()
end
