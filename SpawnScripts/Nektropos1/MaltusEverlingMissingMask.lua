--[[
    Script Name    : SpawnScripts/Nektropos1/MaltusEverlingMissingMask.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Fallback Maltus Everling (99001105), summoned by ZoneScripts/NektroposCastle.lua only when a player
                   : is on step 12 of "A Missing Mask" (9005) and the original Lord Everling is already dead in this
                   : instance.
--]]

local EXPIRE_MS = 600000

function spawn(NPC)
	AddTimer(NPC, EXPIRE_MS, "CheckExpire")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	Say(NPC, "You again? Death is a minor setback in this house. I shall recreate my family from your remains!")
end

function CheckExpire(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, EXPIRE_MS, "CheckExpire")
		return
	end

	Despawn(NPC)
end
