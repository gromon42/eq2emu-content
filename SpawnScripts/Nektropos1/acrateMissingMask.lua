--[[
    Script Name    : SpawnScripts/Nektropos1/acrateMissingMask.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : The crate in the basement storeroom (99001103) where "A Missing Mask" (9005) begins.
                   : Searching it gives a tiny note (2994), which offers the quest when examined.
--]]

local A_MISSING_MASK = 9005
local TINY_NOTE = 2994

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Player, SpellName)
	if HasQuest(Player, A_MISSING_MASK) or HasCompletedQuest(Player, A_MISSING_MASK) or HasItem(Player, TINY_NOTE, 1) then
		SendMessage(Player, "The crate is empty. Tiny footprints in the dust lead away from it.", "white")
		return
	end

	SummonItem(Player, TINY_NOTE, 1)
	SendMessage(Player, "The crate once held something the size of a face, but it is empty now. Tiny footprints in the dust lead away from it. Tucked in a corner of the crate is a tiny note.", "white")
end
