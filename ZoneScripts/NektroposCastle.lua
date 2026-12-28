--[[
	Script Name	: ZoneScripts/NektroposCastle.lua
	Script Purpose	: Nektropos Castle
	Script Author	: smash
	Script Date	: 2016.1.24
	Script Notes	: 
--]]

function init_zone_script(Zone)
    SetLocationProximityFunction(Zone, -0.05, -0.34, 33.54, 10, "OfferVisionsOfHatred", "Leave")
    SetLocationProximityFunction(Zone, -51, 14, 80, 10, "SpawnArchfiend", "Leave")
    SetLocationProximityFunction(Zone, 57, 14, -84, 10, "SpawnNythDollsBed", "Leave")
    SetLocationProximityFunction(Zone, -27, 13, -28, 7, "SpawnNythDollsBedroomMaltus", "Leave")
    SetLocationProximityFunction(Zone, -40, -13, -45, 7, "SpawnNythDollsBasement1", "Leave")
    SetLocationProximityFunction(Zone, -24, -13, -45, 7, "SpawnNythDollsBasement2", "Leave")
	SetLocationProximityFunction(Zone, 48, -13.5, 10, 7, "MaltusHallwayTrap1", "Leave")
	SetLocationProximityFunction(Zone, 81, -13.5, 11, 7, "MaltusHallwayTrap2", "Leave")
	SetLocationProximityFunction(Zone, 130, -13.5, 11, 7, "MaltusHallwayTrap4", "Leave")
	SetLocationProximityFunction(Zone, 157, -13.5, 11, 7, "MaltusHallwayTrap5", "Leave")

	-- A Missing Mask (heritage quest 9005)
	SetLocationProximityFunction(Zone, 49, 0, 75, 10, "MissingMaskBillyBasement", "Leave")
	SetLocationProximityFunction(Zone, 32, 0, 59, 10, "MissingMaskBillyGameRoom", "Leave")
	SetLocationProximityFunction(Zone, -36, -1.3, 53, 10, "MissingMaskBillyChapel", "Leave")
	SetLocationProximityFunction(Zone, 0.2, -0.96, 0.4, 10, "MissingMaskBillyCourtyard", "Leave")
	SetLocationProximityFunction(Zone, -27, 13.5, 64, 5, "MissingMaskIvariai", "Leave")
	SetLocationProximityFunction(Zone, -17.7, 0, -30, 10, "MissingMaskSwineLord", "Leave")
	SetLocationProximityFunction(Zone, -18, -13, -38, 8, "MissingMaskNythDolls", "Leave")
	SetLocationProximityFunction(Zone, 205, -16, 5, 12, "MissingMaskMaltus", "Leave")
end

function OfferVisionsOfHatred(Zone, Player)
    if CanReceiveQuest(Player, 173) then
        OfferQuest(nil,Player, 173)
        SendMessage(Player, "A strange hatred grows inside you.")
    end
end

function Leave(Zone, Player)
end

function SpawnArchfiend(Zone, Player)
    --Using deirdre's door to keep track on if this mob was spawned
    local door = GetSpawnByLocationID(Zone, 1439497)
    if door == nil then
        return
    end
    
    if GetTempVariable(door, "ArchfiendSpawned") ~= "true" then
        --Spawn Archfiend Izzoroth
        SetTempVariable(door, "ArchfiendSpawned", "true")
        SpawnByLocationID(Zone, 616612)
    end
end

function SpawnNythDollsBed(Zone, Player)
    local bed = GetSpawnByLocationID(Zone, 439534)
    
    if GetTempVariable(bed, "NythDollsSpawned") ~= "true" then
        SpawnGroupByID(Zone, 1043630)
        SetTempVariable(bed, "NythDollsSpawned", "true")
        SendMessage(Player, "As you approach the bed dolls scurry out from under the bed to attack.")
    end
end

function SpawnNythDollsBedroomMaltus(Zone, Player)
    local door = GetSpawnByLocationID(Zone, 1439456)
    
    if GetTempVariable(door, "NythDollsSpawned") ~= "true" then
        SpawnGroupByID(Zone, 43686)
        SetTempVariable(door, "NythDollsSpawned", "true")
        SendMessage(Player, "You hear the sound of tiny voices laughing at you.")
    end
end

function SpawnNythDollsBasement1(Zone, Player)
    local door = GetSpawnByLocationID(Zone, 1439456)
    
    if GetTempVariable(door, "NythDollsBasementSpawned") ~= "true" then
        SpawnGroupByID(Zone, 43685)
        SetTempVariable(door, "NythDollsBasementSpawned", "true")
        SendMessage(Player, "You hear the sound of tiny voices laughing at you.")
    end
end

function SpawnNythDollsBasement2(Zone, Player)
    local door = GetSpawnByLocationID(Zone, 1439456)
    
    if GetTempVariable(door, "NythDollsBasementSpawned2") ~= "true" then
        SpawnGroupByID(Zone, 43686)
        SetTempVariable(door, "NythDollsBasementSpawned2", "true")
        SendMessage(Player, "You hear the sound of tiny voices laughing at you.")
    end
end

function MaltusHallwayTrap1(Zone, Player)
	local door = GetSpawnByLocationID(Zone, 619853)
	
	if GetTempVariable(door, "MaltusHallwayTrap1") ~= "true" then
		SetTempVariable(door, "MaltusHallwayTrap1", "true")
		local door2 = GetSpawnByLocationID(Zone, 619850)
		UseWidget(door)
		UseWidget(door2)
		SendMessage(Player, "You hear the sound of grating stone as the doors slide open.")
		
		local fleshripper = GetSpawnByLocationID(Zone, 616395)
		if fleshripper ~= nil then
			Attack(fleshripper, Player)
		end
	end
end

function MaltusHallwayTrap2(Zone, Player)
	local door = GetSpawnByLocationID(Zone, 619866)
	
	if GetTempVariable(door, "MaltusHallwayTrap2") ~= "true" then
		SetTempVariable(door, "MaltusHallwayTrap2", "true")
		local door2 = GetSpawnByLocationID(Zone, 619867)
		local door3 = GetSpawnByLocationID(Zone, 439514)
		local door4 = GetSpawnByLocationID(Zone, 439515)
		UseWidget(door)
		UseWidget(door2)
		UseWidget(door3)
		UseWidget(door4)
		SendMessage(Player, "You're not sure but you think the walls were making noise.")
		
		local fleshripper = GetSpawnByLocationID(Zone, 616646)
		if fleshripper ~= nil then
			Attack(fleshripper, Player)
		end
	end
end

function MaltusHallwayTrap4(Zone, Player)
	local door = GetSpawnByLocationID(Zone, 439516)
	
	if GetTempVariable(door, "MaltusHallwayTrap4") ~= "true" then
		SetTempVariable(door, "MaltusHallwayTrap4", "true")
		local door2 = GetSpawnByLocationID(Zone, 619871)
		UseWidget(door)
		UseWidget(door2)
		SendMessage(Player, "You hear a grating noise as the walls begin to shift, but the doors fail to open completely.")
	end
end

function MaltusHallwayTrap5(Zone, Player)
	local door = GetSpawnByLocationID(Zone, 619886)
	
	if GetTempVariable(door, "MaltusHallwayTrap5") ~= "true" then
		SetTempVariable(door, "MaltusHallwayTrap5", "true")
		local door2 = GetSpawnByLocationID(Zone, 619884)
		UseWidget(door)
		UseWidget(door2)
		SendMessage(Player, "You're not sure but you think the walls were making noise.")
	end
end

--------------------------------------------------------------------------------
-- A Missing Mask (heritage quest 9005)
-- Billy, Archfiend Ivariai and the fallback spawns appear only for a player who is on the matching step,
-- and only when no living copy is already nearby, so walking back into a room brings them back.
--------------------------------------------------------------------------------

local MISSING_MASK = 9005
local MM_BILLY = 99001100
local MM_BILLY_COURTYARD = 99001101
local MM_IVARIAI = 99001102
local MM_MALTUS_FALLBACK = 99001105
local MM_SWINE_LORD = 1780204
local MM_NYTH_DOLL = 1780274
local MM_MALTUS = 1780296

function MissingMaskStepActive(Player, step)
	if not HasQuest(Player, MISSING_MASK) or QuestStepIsComplete(Player, MISSING_MASK, step) then
		return false
	end
	if step == 1 then
		return true
	end

	-- Steps 8, 9 and 10 are given together once step 7 is done; every other step follows the one before it.
	local previous = step - 1
	if step == 9 or step == 10 then
		previous = 7
	end
	return QuestStepIsComplete(Player, MISSING_MASK, previous)
end

function MissingMaskLivingNear(Player, spawn_id, range)
	local spawns = GetSpawnListBySpawnID(Player, spawn_id)
	if spawns == nil then
		return false
	end

	for _, spawn in pairs(spawns) do
		if IsAlive(spawn) and GetDistance(spawn, Player) < range then
			return true
		end
	end
	return false
end

function MissingMaskSummon(Zone, Player, spawn_id, x, y, z, heading, attack)
	local spawn = SpawnMob(Zone, spawn_id, 0, x, y, z, heading)
	if spawn ~= nil and attack then
		Attack(spawn, Player)
	end
	return spawn
end

function MissingMaskBilly(Zone, Player, step, x, y, z)
	if not MissingMaskStepActive(Player, step) then
		return
	end
	if MissingMaskLivingNear(Player, MM_BILLY, 40) then
		return
	end

	SendMessage(Player, "You hear a child's giggle. \"Hee hee! You'll never catch me!\"", "yellow")
	MissingMaskSummon(Zone, Player, MM_BILLY, x, y, z, 0, true)
end

function MissingMaskBillyBasement(Zone, Player)
	MissingMaskBilly(Zone, Player, 1, 50, 0, 76)
end

function MissingMaskBillyGameRoom(Zone, Player)
	MissingMaskBilly(Zone, Player, 2, 31, 0, 57)
end

function MissingMaskBillyChapel(Zone, Player)
	MissingMaskBilly(Zone, Player, 3, -36, -1.3, 53)
end

function MissingMaskBillyCourtyard(Zone, Player)
	if not MissingMaskStepActive(Player, 5) then
		return
	end
	if MissingMaskLivingNear(Player, MM_BILLY_COURTYARD, 40) then
		return
	end

	SendMessage(Player, "A small doll toddles out of the shadows of the courtyard.", "yellow")
	MissingMaskSummon(Zone, Player, MM_BILLY_COURTYARD, 0.2, -0.96, 0.4, 0, false)
end

function MissingMaskIvariai(Zone, Player)
	if not MissingMaskStepActive(Player, 8) then
		return
	end
	if MissingMaskLivingNear(Player, MM_IVARIAI, 60) then
		return
	end

	SendMessage(Player, "A foul presence bars your way out of the library!", "red")
	MissingMaskSummon(Zone, Player, MM_IVARIAI, -23, 13.5, 67, 180, true)
end

function MissingMaskSwineLord(Zone, Player)
	if not MissingMaskStepActive(Player, 9) then
		return
	end
	if MissingMaskLivingNear(Player, MM_SWINE_LORD, 60) then
		return
	end

	SendMessage(Player, "A furious squeal echoes through the stables.", "red")
	MissingMaskSummon(Zone, Player, MM_SWINE_LORD, -17.7, 0, -30, 0, true)
end

function MissingMaskNythDolls(Zone, Player)
	if not MissingMaskStepActive(Player, 10) then
		return
	end
	if MissingMaskLivingNear(Player, MM_NYTH_DOLL, 30) then
		return
	end

	SendMessage(Player, "Tiny voices laugh from inside the crates.", "red")
	MissingMaskSummon(Zone, Player, MM_NYTH_DOLL, -24.2, -11.9, -35.3, 0, true)
	MissingMaskSummon(Zone, Player, MM_NYTH_DOLL, -21.4, -11.9, -41.5, 0, true)
	MissingMaskSummon(Zone, Player, MM_NYTH_DOLL, -16.6, -13.6, -45.5, 0, true)
	MissingMaskSummon(Zone, Player, MM_NYTH_DOLL, -13.6, -12.3, -36.5, 0, true)
end

function MissingMaskMaltus(Zone, Player)
	if not MissingMaskStepActive(Player, 12) then
		return
	end
	if MissingMaskLivingNear(Player, MM_MALTUS, 80) or MissingMaskLivingNear(Player, MM_MALTUS_FALLBACK, 80) then
		return
	end

	MissingMaskSummon(Zone, Player, MM_MALTUS_FALLBACK, 211, -16.2, 3.2, 0, false)
end
