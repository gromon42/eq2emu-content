--[[
    Script Name    : Spells/Priest/Shaman/Mystic/WardsoftheEidolon.lua
    Script Author  : neatz09
    Script Date    : 2020.02.07 01:02:07
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- Wards group members (AE) collectively against 1383 total points of all damage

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
