--[[
    Script Name    : Spells/Scout/Rogue/ShadowSlip.lua
    Script Author  : Jabantiz
    Script Date    : 2013.12.16 04:12:17
    Script Purpose : Smugglers Talent, Lie Low, Shadowslip, Hideaway: threat reduction on the target
    Script Notes   : classspells (Eternal Pigs) 2027.01.01: the hate now comes from the caster
                     (AddHate(Caster, Target, ...), as Evade does); HateAmt is negative in spell_data.
--]]

function cast(Caster, Target, HateAmt)
    -- Decreases Threat to target by HateAmt
    AddHate(Caster, Target, HateAmt, 1)

    -- Applies Lie Low on termination.  Lasts for 12 hours.
    --     Grants stealth to caster
    --     Suspends caster's movement speed enhancements
end
