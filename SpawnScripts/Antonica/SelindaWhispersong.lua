--[[
    Script Name    : SpawnScripts/Antonica/SelindaWhispersong.lua
    Script Purpose : Selinda Whispersong (120272), first race (Antonica) of the Heritage Quest "The Journey is Half the Fun" (9018)
    Script Notes   : Original author Jabantiz (2019); the original greeting is kept for players without the quest.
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
		Say(NPC, "If you're looking for a challenge, you might want to speak with Cru Naseto, and he'll explain our circuit", Spawn)
	end
end

function StartRace(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	if leg ~= nil and JourneyRace.Start(NPC, Spawn, leg) then
		Say(NPC, "Go! Run like the wind!", Spawn)
	end
end

function Race1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Cru sent you? Good! Chon Ar'edij set a time on every course from here to the Feerrott, and nobody has beaten them all. The first course is right here in Antonica.")
	Dialog.AddOption("What's the route?", "Race2")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Race2(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("From these towers: the Bells of Vhalen, the Keep of the Gnollslayers, the Ruins of Caltorsis, the Tower of the Oracles, the Keep of the Ardent Needle, then back between these two guard towers. You have " .. JourneyRace.Clock(JourneyRace.Seconds(leg)) .. ". Your journal lists every checkpoint.")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Won(NPC, Spawn, left)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Not bad at all! You beat Chon's time in Antonica. You had " .. JourneyRace.Clock(left) .. " to spare. Next is Sian D'ior, by the towers near the Nektulos Forest gate in the Commonlands.")
	Dialog.AddOption("What's next?")
	Dialog.Start()
end
