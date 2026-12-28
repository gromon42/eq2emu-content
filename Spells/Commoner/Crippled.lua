--[[
    Script Name    : Spells/Commoner/Crippled.lua
    Script Purpose : Proc effect of Crippling Shroud: decreases the attack speed of the target by 10% for 36 seconds.
--]]

function cast(Caster, Target)
    AddSpellBonus(Target, 617, -10)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
