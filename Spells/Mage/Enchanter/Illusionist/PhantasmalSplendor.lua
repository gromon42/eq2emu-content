--[[
    Script Name    : Spells/Mage/Enchanter/Illusionist/PhantasmalSplendor.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.12 11:11:33
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Mesmerizes target encounter
*Dispelled when target takes damage

--]]


function cast(Caster, Target)
    if not IsEpic(Target) then
        AddControlEffect(Target, 1, 1)
    end
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 1, 1)
end
