--[[
    Script Name    : Spells/Scout/Rogue/Swashbuckler/SwashbucklersCharm.lua
    Script Purpose : Swashbuckler's Charm: winks at the target
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.30
--]]

function cast(Caster, Target)
    PlayAnimationString(Caster, "wink", Target, false)
end
