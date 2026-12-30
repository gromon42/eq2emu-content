--[[
    Script Name    : Spells/Priest/Druid/Warden/Frost.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:56
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 150 - 183 cold damage on target
*Inflicts 150 - 183 cold damage on target
	*If target is elemental

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, DmgType2, MinVal2, MaxVal2)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    if MinVal2 ~= nil and GetRaceBaseType(Target) == 250 then
        SpellDamage(Target, DmgType2, MinVal2, MaxVal2)
    end
end
