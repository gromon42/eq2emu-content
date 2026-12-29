--[[
    Script Name    : Spells/Commoner/ResonatingCascade.lua
    Script Author  : neatz09
    Script Date    : 2020.04.12 01:04:55
    Script Purpose : 
                   : 
--]]

-- Heroic opportunity (mage + scout), ultra-rare: power at once, then every 12 seconds, for the group.
-- Data: power per level of the finisher.

function cast(Caster, Target, PowerMin)
	SpellHeal("Power", GetLevel(Caster) * 1.08 * PowerMin)
end

function tick(Caster, Target, PowerMin)
	SpellHeal("Power", GetLevel(Caster) * 1.08 * PowerMin)
end
