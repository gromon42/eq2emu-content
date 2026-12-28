--[[
    Script Name    : SpawnScripts/CazicThule1/SealoftheKeeper.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.13
    Script Purpose : The Seal of the Keeper (99001201), beside the sacred chambers beneath the great pyramid: a zone
                   : sign to The Chamber of the Keeper (zone 593), for players who hold the key from
                   : "The Screaming Mace" (9019).
                   : The sign itself does the zoning (Sign::HandleUse -> Client::TryZoneInstance), so a group's key
                   : holders share one chamber. Access: on step 10 (key found, chamber not entered yet), and with
                   : continued access once step 10 is done or the quest is complete. Others see an idol they cannot use.
--]]

local THE_SCREAMING_MACE = 9019
local ENTER_STEP = 10

function spawn(NPC)
	SetRequiredQuest(NPC, THE_SCREAMING_MACE, ENTER_STEP, 0, 1)
end

function respawn(NPC)
	spawn(NPC)
end
