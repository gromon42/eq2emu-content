--[[
    Script Name    : Feerrott/ChonAredij.lua
    Script Purpose : Chon Ar'edij (1210129), seventh and last race (the Feerrott), who gives the final reward of the Heritage Quest "The Journey is Half the Fun" (9018)
    Script Notes   : New script (the NPC had none). Players under level 30 cannot start this race, as in 2005.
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
		Say(NPC, "Every record I ever set still stands. Every one.", Spawn)
	end
end

function StartRace(NPC, Spawn)
	if GetLevel(Spawn) < 30 then
		Say(NPC, "The Feerrott will eat you alive, friend. Come back when you've seen thirty seasons of adventure.", Spawn)
		return
	end
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	if leg ~= nil and JourneyRace.Start(NPC, Spawn, leg) then
		Say(NPC, "Go! Let's see if my record survives the day!", Spawn)
	end
end

function Race1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("So you're the one beating all my times. One course left, and it's mine: the Feerrott. Win this and my boots are yours.")
	Dialog.AddOption("What's the route?", "Race2")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Race2(NPC, Spawn)
	local leg = JourneyRace.LegForNpc(GetSpawnID(NPC))
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Temple of Alliz, the Ruins of Thule, the Alliz Tae Outpost, the Ulguth Bridge, the Tower of Vul, the Altar of the Four Canons, Murdunk's Fall, then up the path to me from the south. You have " .. JourneyRace.Clock(JourneyRace.Seconds(leg)) .. ". Your journal lists every checkpoint.")
	Dialog.AddOption("I'm ready. Start the race!", "StartRace")
	Dialog.AddOption("Not yet.")
	Dialog.Start()
end

function Won(NPC, Spawn, left)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I can't believe it. My last record, broken. You had " .. JourneyRace.Clock(left) .. " to spare. These boots carried me through every race I ever ran. They're yours now.")
	Dialog.AddOption("Thank you, Chon.")
	Dialog.Start()
end
