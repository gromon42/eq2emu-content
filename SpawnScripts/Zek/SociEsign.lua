--[[
    Script Name    : Zek/SociEsign.lua
    Script Purpose : Soci Esign (1900080), fifth race (Zek) of the Heritage Quest "The Journey is Half the Fun" (9018)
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
		Say(NPC, "Orcs, orcs and more orcs. Welcome to Zek.", Spawn)
	end
end

function StartRace(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	if leg ~= nil and JourneyRace.Start(NPC, Spawn, leg) then
		Say(NPC, "Go! The horses can help, if the orcs let you reach them!", Spawn)
	end
end

function Race1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Stro sent you all the way to Zek? Then you must be good. Mind the Deathfist, they don't take kindly to runners.")
	Dialog.AddOption("What's the route?", "Race2")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Race2(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Grove of Stones, the Charred Vale, up to Deathfist Lookout, the Bridge of Zek, the Deathfist Citadel, Spirit Lake, down into the Deathfist Quarry, then back through the gates by this tower. You have " .. JourneyRace.Clock(JourneyRace.Seconds(leg)) .. ". Your journal lists every checkpoint.")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Won(NPC, Spawn, left)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ha! You made it look easy. You had " .. JourneyRace.Clock(left) .. " to spare. Banoo Corest at Granary Hill in the Enchanted Lands runs the next one.")
	Dialog.AddOption("Where to now?")
	Dialog.Start()
end
