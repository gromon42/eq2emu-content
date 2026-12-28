--[[
    Script Name    : Spells/Priest/DivineProvidence.lua
    Script Author  : neatz09
    Script Date    : 2020.01.02 04:01:17
    Script Purpose : 
                   : 
--]]

function precast(Caster, Target)
    -- Any enemy, or a friend's enemy: StartHeroicOpportunity engages it as the caster's first blow,
    -- so a starter can open a fight solo or in a group.
    if CanStartHeroicOpportunity(Caster) then
        return true
    end
    return {false, 38}
end

function cast(Caster, Target)
    -- Begins a Heroic Opportunity
    StartHeroicOpportunity(Caster, 11)
end
