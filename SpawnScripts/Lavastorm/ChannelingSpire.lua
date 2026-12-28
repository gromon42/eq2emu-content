--[[
    Script Name    : SpawnScripts/Lavastorm/ChannelingSpire.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Najena's five channeling spires (1710256, 1710244, 1710245, 1710257, 1710258) for "Saving Soles"
                   : (9017): steps 12-16 shut them down, steps 18-22 wake them again. "Touch the spire" is a
                   : right-click command; walking up to a spire while on those steps does the same.
--]]

local SavingSoles = 9017
local TOUCH = "Touch the spire"

-- spawn id = spire number (1-5)
local SPIRES = {
	[1710256] = 1,
	[1710244] = 2,
	[1710245] = 3,
	[1710257] = 4,
	[1710258] = 5,
}

function prespawn(NPC)
	AddPrimaryEntityCommand(NPC, NPC, TOUCH, 6, TOUCH, "", 0, 0, 0)
	SpawnSet(NPC, "show_command_icon", "1", true)
	SpawnSet(NPC, "display_hand_icon", "1", true)
end

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 6, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

-- Returns true when the touch did something for the player's quest.
local function Touch(NPC, Player)
	local spire = SPIRES[GetSpawnID(NPC)]
	if spire == nil or not HasQuest(Player, SavingSoles) then
		return false
	end

	local current = GetQuestStep(Player, SavingSoles)
	if current >= 12 and current <= 16 then
		local step = 11 + spire
		if QuestStepIsComplete(Player, SavingSoles, step) then
			return false
		end
		SetStepComplete(Player, SavingSoles, step)
		SendMessage(Player, "You press the spire key against the spire. Its hum fades and the light inside it dies.")
		return true
	end

	if current >= 18 and current <= 22 then
		local step = 17 + spire
		if QuestStepIsComplete(Player, SavingSoles, step) then
			return false
		end
		SetStepComplete(Player, SavingSoles, step)
		SendMessage(Player, "You press the spire key against the spire. It roars back to life, and the old boots in your pack grow warm.")
		return true
	end

	return false
end

function InRange(NPC, Player)
	Touch(NPC, Player)
end

function LeaveRange(NPC, Player)
end

function casted_on(NPC, Player, Message)
	if Message ~= TOUCH then
		return
	end

	if not Touch(NPC, Player) then
		SendMessage(Player, "A tall spire of black stone, humming with stolen power.")
	end
end
