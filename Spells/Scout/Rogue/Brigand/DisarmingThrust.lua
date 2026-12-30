--[[
    Script Name    : Spells/Scout/Rogue/Brigand/DisarmingThrust.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.12.04 03:12:14
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Inflicts 56 - 93 melee damage on target
*Decreases Haste of target by 11.6

--]]


function cast(Caster, Target, DmgType, MinVal, MaxVal, Haste)
    -- Inflicts 56 - 93 melee damage on target
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    -- Decreases Haste of target by 11.6
    AddSpellBonus(Target, 617, Haste)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
