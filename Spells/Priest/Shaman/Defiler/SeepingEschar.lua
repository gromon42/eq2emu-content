--[[
    Script Name    : Spells/Priest/Shaman/Defiler/SeepingEschar.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:46
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Wards group members (AE) collectively against 626 total points of all damage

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
