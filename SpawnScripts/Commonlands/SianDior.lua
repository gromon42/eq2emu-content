--[[
    Script Name    : Commonlands/SianDior.lua
    Script Purpose : Sian D'ior (330035), second race (the Commonlands) of the Heritage Quest "The Journey is Half the Fun" (9018)
    Script Notes   : New script. Sian was not placed on this server; apply.sql places her by the towers near the Nektulos gate.
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/HeritageJourneyRace"

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	local result, left = JourneyRace.Hailed(NPC, Spawn)
	if result == "won" then
		Won(NPC, Spawn, left)
	elseif result == "offer" then
		Race1(NPC, Spawn)
	elseif result == false then
		Say(NPC, "Out of the way, I'm stretching. A runner never knows when the next race comes.", Spawn)
	end
end

function StartRace(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	if leg ~= nil and JourneyRace.Start(NPC, Spawn, leg) then
		Say(NPC, "Go! And mind the Crossroads, it's busier than it looks!", Spawn)
	end
end

function Race1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("So Selinda sent you? Beating Chon's time in Antonica is one thing, but the Commonlands are wide open and the road is long. Think you've got the legs for it?")
	Dialog.AddOption("What's the route?", "Race2")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Race2(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("From here: the Crossroads, Lucan's Mount, the Tower of Zarvonn, the Ring of Nature, the Ruins of Val`marr, the Turmoil Cemetery, then back through the towers here. You have " .. JourneyRace.Clock(JourneyRace.Seconds(leg)) .. ". Your journal lists every checkpoint.")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Won(NPC, Spawn, left)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You did it! I didn't think anyone could, not on that course. You had " .. JourneyRace.Clock(left) .. " to spare. Here, take this bracelet. You've earned it. Lessa Gentare is waiting on the docks of the Thundering Steppes.")
	Dialog.AddOption("Where to next?")
	Dialog.Start()
end
