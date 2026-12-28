--[[
    Script Name    : SpawnScripts/Lavastorm/agoblinmadetrap.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : A goblin-made trap (1710328) for "Saving Soles" (9017), step 6. Baiting the trap with the fish
                   : draws a hungry goblin (99007007), and Big Squiggly (99007005) comes out of the lava for it and
                   : attacks the player. "Bait the trap" is a right-click command; walking onto the trap while on
                   : the step does the same, for clients that do not send the command.
--]]

local SavingSoles = 9017
local BAIT = "Bait the trap"

local HUNGRY_GOBLIN = 99007007
local BIG_SQUIGGLY = 99007005

local GOBLIN_START_X, GOBLIN_START_Y, GOBLIN_START_Z = -553.00, -117.20, 440.00
local TRAP_X, TRAP_Y, TRAP_Z = -565.17, -112.89, 408.50
local SQUIGGLY_X, SQUIGGLY_Y, SQUIGGLY_Z, SQUIGGLY_HEADING = -566.00, -113.00, 410.00, 180

function prespawn(NPC)
	AddPrimaryEntityCommand(NPC, NPC, BAIT, 5, BAIT, "", 0, 0, 0)
	SpawnSet(NPC, "show_command_icon", "1", true)
	SpawnSet(NPC, "display_hand_icon", "1", true)
end

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 5, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

local function SquigglyAlive(NPC)
	local squiggly = GetSpawn(NPC, BIG_SQUIGGLY)
	return squiggly ~= nil and IsAlive(squiggly)
end

local function Bait(NPC, Player)
	if not HasQuest(Player, SavingSoles) then
		return false
	end

	-- Step 7 may bait again if Big Squiggly despawned or killed the player.
	local step = GetQuestStep(Player, SavingSoles)
	if step ~= 6 and step ~= 7 then
		return false
	end

	if GetTempVariable(NPC, "busy") == "1" or SquigglyAlive(NPC) then
		SendMessage(Player, "Something is already stirring near the trap. Wait a moment.", "yellow")
		return true
	end

	SetTempVariable(NPC, "busy", "1")
	if step == 6 then
		SetStepComplete(Player, SavingSoles, 6)
	end
	SendMessage(Player, "You stuff the smelly fish into the goblin-made trap. The stench is unbelievable.")

	local goblin = SpawnMob(GetZone(NPC), HUNGRY_GOBLIN, 0, GOBLIN_START_X, GOBLIN_START_Y, GOBLIN_START_Z, 180)
	if goblin ~= nil then
		SetTempVariable(NPC, "goblin", goblin)
		Say(goblin, "Fish! Stinky fish! Mine mine mine!", Player)
		MoveToLocation(goblin, TRAP_X, TRAP_Y, TRAP_Z, 5, "", false, true)
	end

	AddTimer(NPC, 10000, "SquigglyComes", 1, Player)
	return true
end

function SquigglyComes(NPC, Player)
	local goblin = GetTempVariable(NPC, "goblin")
	if goblin ~= nil then
		Despawn(goblin)
		SetTempVariable(NPC, "goblin", nil)
	end

	local squiggly = SpawnMob(GetZone(NPC), BIG_SQUIGGLY, 0, SQUIGGLY_X, SQUIGGLY_Y, SQUIGGLY_Z, SQUIGGLY_HEADING)
	SetTempVariable(NPC, "busy", "0")
	if squiggly == nil then
		return
	end

	SendMessage(Player, "The ground heaves as Big Squiggly bursts from the rock and swallows the goblin whole!", "yellow")
	if Player ~= nil and IsAlive(Player) and GetDistance(NPC, Player) <= 60 then
		Attack(squiggly, Player)
	end
end

function InRange(NPC, Player)
	Bait(NPC, Player)
end

function LeaveRange(NPC, Player)
end

function casted_on(NPC, Player, Message)
	if Message ~= BAIT then
		return
	end

	if not Bait(NPC, Player) then
		SendMessage(Player, "A crude goblin trap of sticks and wire. It needs bait.")
	end
end
