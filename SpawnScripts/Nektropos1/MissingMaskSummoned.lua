--[[
    Script Name    : SpawnScripts/Nektropos1/MissingMaskSummoned.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Billy (99001100) and Archfiend Ivariai (99001102), summoned by ZoneScripts/NektroposCastle.lua
                   : for "A Missing Mask" (9005). They leave after ten minutes out of combat; walking back into
                   : the room brings them back.
--]]

local EXPIRE_MS = 600000

function spawn(NPC)
	AddTimer(NPC, EXPIRE_MS, "CheckExpire")
end

function respawn(NPC)
	spawn(NPC)
end

function aggro(NPC, Spawn)
	if GetName(NPC) == "Billy" then
		PlayFlavor(NPC, "", "Hee hee! Can't catch me!", "", 0, 0, Spawn)
	end
end

function death(NPC, Spawn)
	if GetName(NPC) == "Billy" then
		Say(NPC, "Ow! That's not fair! I'm telling!")
	end
end

function CheckExpire(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, EXPIRE_MS, "CheckExpire")
		return
	end

	Despawn(NPC)
end
