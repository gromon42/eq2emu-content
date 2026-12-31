--[[
	Script Name		:	SpawnScripts/Hold of Prexus/Stonehew.lua
	Script Purpose	:	Stonehew (8150002): the script named in the database was never written.
					This one only gives it its callbacks (no text, no quest).
--]]

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
end
