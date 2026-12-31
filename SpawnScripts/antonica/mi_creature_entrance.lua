--[[
    Script Name    : SpawnScripts/Antonica/mi_creature_entrance.lua
    Script Purpose : The statue in the cave below the cliff north of the Ulteran Spires (spawn 121759).
                     "Place gem in eye socket" completes A Strange Gem (5817) for a player who has the quest
                     and the gem, then takes the player into the small hideout (zone 450, SmallHideout).
--]]

local A_STRANGE_GEM = 5817
local GEM_ITEM = 2885
local SMALL_HIDEOUT = 450

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "Place gem in eye socket" then
		return
	end

	if not HasQuest(Spawn, A_STRANGE_GEM) or not HasItem(Spawn, GEM_ITEM) then
		SendMessage(Spawn, "One of the statue's eyes is missing. A gem of the right size would fit the empty socket.", "yellow")
		return
	end

	RemoveItem(Spawn, GEM_ITEM)
	SetStepComplete(Spawn, A_STRANGE_GEM, 1)
	SendMessage(Spawn, "You place the gem in the statue's eye socket. A small crawl space opens beneath the statue.", "yellow")

	local hideout = GetZone(SMALL_HIDEOUT)
	if hideout ~= nil then
		Zone(hideout, Spawn)
	end
end
