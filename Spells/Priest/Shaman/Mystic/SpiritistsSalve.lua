--[[
    Script Name    : Spells/Priest/Shaman/Mystic/SpiritistsSalve.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 12:11:38
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Heals target for 154 - 188
*Increases Max Health of target by 18.6

--]]


function cast(Caster, Target, MinVal, MaxVal, Health)
    SpellHeal("Heal", MinVal, MaxVal)
    AddSpellBonus(Target, 500, Health)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
