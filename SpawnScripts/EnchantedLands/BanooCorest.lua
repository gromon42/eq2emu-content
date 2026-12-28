--[[
    Script Name    : EnchantedLands/BanooCorest.lua
    Script Purpose : Banoo Corest (390116), sixth race (the Enchanted Lands) of the Heritage Quest "The Journey is Half the Fun" (9018)
    Script Notes   : New script (the NPC had none).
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
		Say(NPC, "Fine day for a run, isn't it?", Spawn)
	end
end

function StartRace(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	if leg ~= nil and JourneyRace.Start(NPC, Spawn, leg) then
		Say(NPC, "Go! Don't stop to pick the flowers!", Spawn)
	end
end

function Race1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Soci says you're nearly as fast as Chon himself. My course is short, but the time is shorter. Shall we see?")
	Dialog.AddOption("What's the route?", "Race2")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Race2(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Runnyeye Ward, Tagglefoot Farms, Camp Ghobber, Goblin Pass, Lookout Stump, and back to the granary. You have " .. JourneyRace.Clock(JourneyRace.Seconds(leg)) .. ". Your journal lists every checkpoint.")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Won(NPC, Spawn, left)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Now that was running! You had " .. JourneyRace.Clock(left) .. " to spare. Take this amulet, far-runner. Only Chon Ar'edij is left, in the Feerrott.")
	Dialog.AddOption("One more to go?")
	Dialog.Start()
end
