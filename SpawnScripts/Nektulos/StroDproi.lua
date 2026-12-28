--[[
    Script Name    : Nektulos/StroDproi.lua
    Script Purpose : Stro D'proi (1790096), fourth race (Nektulos Forest) of the Heritage Quest "The Journey is Half the Fun" (9018)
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
		Say(NPC, "Keep moving, traveler. The forest has eyes.", Spawn)
	end
end

function StartRace(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	if leg ~= nil and JourneyRace.Start(NPC, Spawn, leg) then
		Say(NPC, "Go! Keep to the paths if you value your life!", Spawn)
	end
end

function Race1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Lessa says you're fast. Nektulos is dark and the hills are steep, and the castle on the cliffs is no place to linger. Are you ready?")
	Dialog.AddOption("What's the route?", "Race2")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Race2(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Behemoth Pond, Gargoyle Gorge, the gates of Nektropos Castle, N'Mar's Ascent, the D'Abth Bridge, Port Naythex, then back across the bridge by this gate. You have " .. JourneyRace.Clock(JourneyRace.Seconds(leg)) .. ". Your journal lists every checkpoint.")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Won(NPC, Spawn, left)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Through the forest and back, and still breathing! You had " .. JourneyRace.Clock(left) .. " to spare. This ring belonged to a runner faster than me. Wear it well. Soci Esign keeps the next course, in Zek.")
	Dialog.AddOption("Who's next?")
	Dialog.Start()
end
