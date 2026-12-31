--[[
    Script Name    : Spells/Mage/DispelArcane.lua
    Script Author  : LordPazuzu
    Script Date    : 2022.12.06 04:12:14
    Script Purpose : Dispel Arcane (Mage 9.6)
                   :
--]]

-- Dispels arcane beneficial effects on the target, up to the caster's level in spell levels.
-- The 2006 text gives no number ("X levels"); spell_data index 0, if ever set, overrides it.
function cast(Caster, Target, Levels)
    if DispelByType == nil then
        return
    end
    if Levels == nil then
        Levels = GetLevel(Caster)
    end
    DispelByType(Levels, 2, Target)
end
