--[[
    Script Name    : Spells/Mage/DispelArcane.lua
    Script Author  : LordPazuzu
    Script Date    : 2022.12.06 04:12:14
    Script Purpose : Dispel Arcane (Mage 9.6)
                   :
--]]

-- Dispels Levels levels of arcane beneficial effects on the target.
-- The 2006 text gives no number ("X levels"): with no Levels in spell_data the spell dispels nothing.
function cast(Caster, Target, Levels)
    if DispelByType ~= nil and Levels ~= nil then
        DispelByType(Levels, 2, Target)
    end
end
