--[[
    Script Name    : SpawnScripts/BastionOfFlames/BastionExit.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Unnamed widget at the Bastion of Flames zone-in (2470009). The Bastion has no exit of its own:
                   : "Leave the Bastion" sends the player back to Solusek's Eye, next to the Bastion entrance.
                   : For "Saving Soles" (9017), step 24: Efreeti Lord Djarn's own placement sits inside a genie
                   : bottle the server cannot take players into, so a player on that step who arrives here calls
                   : out a copy of Djarn (99007008) into the hall, or uses "Open Djarn's bottle".
--]]

local SavingSoles = 9017
local LEAVE = "Leave the Bastion"
local OPEN = "Open Djarn's bottle"

local SOLEYE = 245
local SOLEYE_X, SOLEYE_Y, SOLEYE_Z, SOLEYE_HEADING = -156.00, -369.00, -279.00, 0

local DJARN_COPY = 99007008
local DJARN_X, DJARN_Y, DJARN_Z, DJARN_HEADING = -152.00, -414.66, -276.00, 180

function prespawn(NPC)
	AddPrimaryEntityCommand(NPC, NPC, LEAVE, 10, LEAVE, "", 0, 0, 0)
	AddPrimaryEntityCommand(NPC, NPC, OPEN, 10, OPEN, "", 0, 0, 0)
	SpawnSet(NPC, "show_command_icon", "1", true)
	SpawnSet(NPC, "display_hand_icon", "1", true)
end

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 15, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

-- Returns true when the player is on the Djarn step.
local function ReleaseDjarn(NPC, Player)
	if not HasQuest(Player, SavingSoles) or GetQuestStep(Player, SavingSoles) ~= 24 then
		return false
	end

	local djarn = GetSpawn(NPC, DJARN_COPY)
	if djarn ~= nil and IsAlive(djarn) then
		return true
	end

	djarn = SpawnMob(GetZone(NPC), DJARN_COPY, 0, DJARN_X, DJARN_Y, DJARN_Z, DJARN_HEADING)
	if djarn ~= nil then
		SendMessage(Player, "A great genie bottle cracks open with a roar of fire. Efreeti Lord Djarn steps out into the hall!", "yellow")
		Say(djarn, "Free! At last! And a mortal to burn for my trouble!")
	end
	return true
end

function InRange(NPC, Player)
	ReleaseDjarn(NPC, Player)
end

function LeaveRange(NPC, Player)
end

function casted_on(NPC, Player, Message)
	if Message == LEAVE then
		Zone(GetZone(SOLEYE), Player, SOLEYE_X, SOLEYE_Y, SOLEYE_Z, SOLEYE_HEADING)
	elseif Message == OPEN then
		if not ReleaseDjarn(NPC, Player) then
			SendMessage(Player, "The bottles of the Bastion are sealed tight.")
		end
	end
end
