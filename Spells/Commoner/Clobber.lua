--[[
    Script Name    : Spells/Commoner/Clobber.lua
    Script Purpose : Clobber: a "for fun" ability (2006 ability list), the caster whacks the target,
                     who shakes their head. No damage, no effect.
    Script Author  : classspells (Eternal Pigs, item 13)
    Script Date    : 2026.12.31
--]]

function cast(Caster, Target)
    PlayAnimationString(Caster, "attack", nil, true)

    if Target ~= nil and Target ~= Caster then
        PlayAnimationString(Target, "ouch_headshake01", nil, true)
    end
end
