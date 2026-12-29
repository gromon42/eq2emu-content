--[[
    Script Name    : Spells/Commoner/HeroicStun.lua
    Script Purpose : Stun cast by heroic opportunities: Cry of Conviction (tier 2, 4 seconds) and the
                   : Crucible of Life buff when a group member is hit (tier 1, 2 seconds). Not on epic targets.
--]]

function cast(Caster, Target)
	if not IsEpic(Target) then
		AddControlEffect(Target, 4)
	end
end

function remove(Caster, Target)
	RemoveControlEffect(Target, 4)
end
