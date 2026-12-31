--[[
	Script Name		:	SpawnScripts/Commonlands/scp_orc_ghost_blade.lua
	Script Purpose	:	The searchable remains beside Lieutenant Vrah'Kna's tower (-406, -48, 450) that hold
					:	Argorym's blade (3963), the item that starts "An Orcish Trinket" (5254), as in 2006.
	Script Author	:	Eternal Pigs
	Script Date		:	2026.12.30
--]]

local AnOrcishTrinket = 5254
local ArgorymsBlade = 3963

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
	if SpellName ~= "Search" or not IsPlayer(Spawn) then
		return
	end

	if HasCompletedQuest(Spawn, AnOrcishTrinket) or HasItem(Spawn, ArgorymsBlade, 1) then
		SendMessage(Spawn, "You search the remains but find nothing more of interest.")
		return
	end

	SummonItem(Spawn, ArgorymsBlade, 1)
	SendMessage(Spawn, "Among the remains you find an old orcish blade.")
end
