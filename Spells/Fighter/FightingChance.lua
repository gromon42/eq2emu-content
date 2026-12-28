--[[
    Script Name    : Spells/Fighter/FightingChance.lua
    Script Author  : John Adams
    Script Date    : 2013.11.22 09:11:34
    Script Purpose : Begins a Heroic Opportunity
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
    StartHeroicOpportunity(Caster, 1)
end
