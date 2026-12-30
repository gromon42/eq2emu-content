--[[
    Script Name    : Spells/Priest/Shaman/Defiler/FuliginousSphere.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.19 07:11:46
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 33 - 40 disease damage on target instantly and every 4 seconds
*Decreases Haste of target by 5.5

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, Bonus)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    AddSpellBonus(Target, 617, Bonus)
end

function tick(Caster, Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
