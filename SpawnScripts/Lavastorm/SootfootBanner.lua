--[[
    Script Name    : SpawnScripts/Lavastorm/SootfootBanner.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : The eight Sootfoot banners of Lavastorm (1710361-1710368) for "The Lost Legend of Lavastorm"
                   : (9015), steps 3-10. The banners are ground spawns with an empty "Gather" command; this
                   : replaces it with "Take the banner" (right-click), which gives the banner item and updates the
                   : quest. Walking right up to a banner does the same, because the 2006 client sends an empty
                   : command when a ground spawn is clicked.
--]]

local LostLegend = 9015
local TAKE = "Take the banner"

-- spawn id = { quest step, banner item, banner name }
local BANNERS = {
	[1710362] = { 3, 14257, "Najena" },
	[1710361] = { 4, 14255, "Might" },
	[1710363] = { 5, 14251, "Ancient Mines" },
	[1710364] = { 6, 14253, "Krombral" },
	[1710365] = { 7, 14256, "Nagafen" },
	[1710366] = { 8, 14258, "War" },
	[1710367] = { 9, 14252, "Flame" },
	[1710368] = { 10, 14254, "Marnek" },
}

function prespawn(NPC)
	RemovePrimaryEntityCommand(NPC, "gather")
	AddPrimaryEntityCommand(NPC, NPC, TAKE, 5, TAKE, "", 0, 0, 0)
	SpawnSet(NPC, "show_command_icon", "1", true)
	SpawnSet(NPC, "display_hand_icon", "1", true)
end

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 6, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

-- Returns true when the player still needs this banner.
local function TakeBanner(NPC, Player)
	local banner = BANNERS[GetSpawnID(NPC)]
	if banner == nil or not HasQuest(Player, LostLegend) then
		return false
	end

	local step, item, name = banner[1], banner[2], banner[3]
	local current = GetQuestStep(Player, LostLegend)
	if current < 3 or current > 10 or QuestStepIsComplete(Player, LostLegend, step) then
		return false
	end

	if not HasItem(Player, item, 1) then
		SummonItem(Player, item, 1)
	end
	SetStepComplete(Player, LostLegend, step)
	SendMessage(Player, "You take down the Sootfoot Banner of " .. name .. ". The goblin writing on it is in some kind of code.")
	return true
end

function InRange(NPC, Player)
	TakeBanner(NPC, Player)
end

function LeaveRange(NPC, Player)
end

function casted_on(NPC, Player, Message)
	if Message ~= TAKE then
		return
	end

	if not TakeBanner(NPC, Player) then
		SendMessage(Player, "A Sootfoot banner covered in goblin scrawl. You have no use for it.")
	end
end
