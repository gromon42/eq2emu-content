--[[
    Script Name    : SpawnScripts/Lavastorm/Tazgar.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Tazgar (99007003), efreeti cobbler bound in a circle of summoned flares. Steps 8, 10, 23 and 25
                   : of "Saving Soles" (9017). At step 8 he calls four summoned flares (99007004) on the player;
                   : at step 9 hailing him calls them again if none is left alive.
--]]
require "SpawnScripts/Generic/DialogModule"

local SavingSoles = 9017
local SUMMONED_FLARE = 99007004
local LEFT_BOOT = 10154
local RIGHT_BOOT = 10155

-- Offsets from Tazgar where the flares appear.
local FLARE_OFFSETS = { { 6, 0 }, { -6, 0 }, { 0, 6 }, { 0, -6 } }

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, SavingSoles) then
		PlayFlavor(NPC, "", "Walk well, mortal. Few boots have ever been made with such fire.", "", 0, 0, Spawn)
		return
	end

	local step = 0
	if HasQuest(Spawn, SavingSoles) then
		step = GetQuestStep(Spawn, SavingSoles)
	end

	if step == 8 then
		Bound(NPC, Spawn)
	elseif step == 9 then
		if GetSpawn(NPC, SUMMONED_FLARE) == nil then
			PlayFlavor(NPC, "", "The binding calls more of them! Destroy them!", "", 0, 0, Spawn)
			SummonFlares(NPC, Spawn)
		else
			PlayFlavor(NPC, "", "The flares! Destroy the flares!", "", 0, 0, Spawn)
		end
	elseif step == 10 then
		Freed(NPC, Spawn)
	elseif step == 11 then
		PlayFlavor(NPC, "", "The servants of Thyr in Solusek's Eye carry the spire keys. Take one.", "", 0, 0, Spawn)
	elseif step >= 12 and step <= 22 then
		PlayFlavor(NPC, "", "The spires, mortal. Shut them down, break Najena's golem, then wake them for the boots.", "", 0, 0, Spawn)
	elseif step == 23 then
		Spires(NPC, Spawn)
	elseif step == 24 then
		PlayFlavor(NPC, "", "Djarn waits in the Bastion of Flames, deep in Solusek's Eye. Bring me his fire.", "", 0, 0, Spawn)
	elseif step == 25 then
		Finish(NPC, Spawn)
	else
		PlayFlavor(NPC, "", "Leave me, mortal. The binding burns.", "", 0, 0, Spawn)
	end
end

function SummonFlares(NPC, Spawn)
	local zone = GetZone(NPC)
	local x, y, z = GetX(NPC), GetY(NPC), GetZ(NPC)

	for _, offset in ipairs(FLARE_OFFSETS) do
		local flare = SpawnMob(zone, SUMMONED_FLARE, 0, x + offset[1], y, z + offset[2], 0)
		if flare ~= nil then
			Attack(flare, Spawn)
		end
	end
end

function Bound(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Those boots... I know those boots. I made them, mortal, for the Lords of Flame, before Najena's binding caught me in this ring of fire. Careful! The binding knows you are here!")
	Dialog.AddOption("I will deal with it.", "Bound2")
	Dialog.Start()
end

function Bound2(NPC, Spawn)
	SetStepComplete(Spawn, SavingSoles, 8)
	SummonFlares(NPC, Spawn)
end

function Freed(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ahh, I can breathe again. Thank you. Now, the boots. These are Golden Efreeti Boots, or they were. Their fire was stolen by Najena. Her five channeling spires drink the magic of Lavastorm and feed it to her Magolemus.")
	Dialog.AddOption("How do I get the fire back?", "Freed2")
	Dialog.Start()
end

function Freed2(NPC, Spawn)
	SetStepComplete(Spawn, SavingSoles, 10)

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The servants of Thyr in Solusek's Eye carry keys to the spires. Take one and shut the spires down. Without them, the Magolemus can be broken. Najena will not be pleased, but that is her problem.")
	Dialog.AddOption("I will find a key.")
	Dialog.Start()
end

function Spires(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I can feel the spires' power in the boots. Good! But stolen power is wild. To bind it, I need the fire of an efreeti lord, and only one is close enough: Djarn, a traitor imprisoned in the Bastion of Flames.")
	Dialog.AddOption("Then I will take his fire.", "Spires2")
	Dialog.Start()
end

function Spires2(NPC, Spawn)
	SetStepComplete(Spawn, SavingSoles, 23)
end

function Finish(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Djarn's fire! Give me the boots. Hold still... There. Golden Efreeti Boots, as they were made to be. Wear them well, mortal.")
	Dialog.AddOption("Thank you, Tazgar.", "Finish2")
	Dialog.Start()
end

function Finish2(NPC, Spawn)
	if HasItem(Spawn, LEFT_BOOT) then
		RemoveItem(Spawn, LEFT_BOOT, 1)
	end
	if HasItem(Spawn, RIGHT_BOOT) then
		RemoveItem(Spawn, RIGHT_BOOT, 1)
	end
	SetStepComplete(Spawn, SavingSoles, 25)
end
