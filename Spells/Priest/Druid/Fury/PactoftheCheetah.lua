--[[
    Script Name    : Spells/Priest/Druid/Fury/PactoftheCheetah.lua
    Script Author  : neatz09
    Script Date    : 2019.10.28 05:10:12
    Script Purpose : 
                   : 
--]]

-- Group (AE), 36 s: cures one root effect up to Levels on each member, in-combat run speed +Speed %.
function cast(Caster, Target, Levels, Speed)
    CureByControlEffect(1, 5, "", Levels)
    AddSpellBonus(Target, 616, Speed)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
