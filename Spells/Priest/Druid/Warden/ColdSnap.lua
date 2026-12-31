--[[
    Script Name    : Spells/Priest/Druid/Warden/ColdSnap.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.16 08:11:35
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 34 - 42 cold damage on target instantly and every 4 seconds
*Decreases Mitigation of target vs elemental damage by 207

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, Bonus)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    AddSpellBonus(Target, 201, Bonus)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
