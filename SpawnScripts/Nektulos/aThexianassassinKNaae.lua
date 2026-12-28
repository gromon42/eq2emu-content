--[[
    Script Name    : SpawnScripts/Nektulos/aThexianassassinKNaae.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : The Thexian assassins (99001000) that Dragoon K'Naae's script spawns at the end of
                   : "Dragoon K'Naae of the Thexians" (9003). They leave once nobody fights them.
--]]

local EXPIRE_MS = 300000

function spawn(NPC)
	AddTimer(NPC, EXPIRE_MS, "CheckExpire")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	if math.random(1, 3) == 1 then
		PlayFlavor(NPC, "", "The traitor dies today, and you with him!", "", 0, 0, Spawn)
	end
end

function CheckExpire(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, EXPIRE_MS, "CheckExpire")
		return
	end

	Despawn(NPC)
end
