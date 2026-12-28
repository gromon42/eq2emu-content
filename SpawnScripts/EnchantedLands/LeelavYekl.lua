--[[
	Script Name	: SpawnScripts/EnchantedLands/LeelavYekl.lua
	Script Purpose	: Leelav Yekl, giver of the Heritage Quest "The Reaching Blade of the Assassin" (9009)
	Script Author	: Cynnar (voice lines, 2015.02.24); quest dialog for the Eternal Pigs server
	Script Notes	: Lines 001 to 005 are the original recorded voice lines; the rest has no recording.
			  On step 7 his dialog brings Lodo Bightn and two henchmen onto the beach (step 8). If the
			  encounter is gone before Lodo dies, hailing Leelav on step 8 brings it back.
--]]

require "SpawnScripts/Generic/DialogModule"

local QUEST = 9009
local LODO = 390520
local LODO_QUEST = 99005019
local LODO_LOCATION = 135005021
local HENCHMAN = 99005020
local HENCHMAN_LOCATIONS = { 135005022, 135005023 }

function spawn(NPC)
	ProvidesQuest(NPC, QUEST)
	SetPlayerProximityFunction(NPC, 10, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
end

function LeaveRange(NPC, Spawn)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if HasCompletedQuest(Spawn, QUEST) then
		PlayFlavor(NPC, "", "Free at last!  I may even go back to my workshop... someday.", "happy", 0, 0, Spawn)
		return
	end
	if not HasQuest(Spawn, QUEST) then
		Greeting(NPC, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, QUEST)
	if step == 7 then
		Return1(NPC, Spawn)
	elseif step == 8 then
		if not LodoUp(NPC) then
			Ambush(NPC, Spawn)
		end
		PlayFlavor(NPC, "", "He's here!  He's here!  Do something!", "cringe", 0, 0, Spawn)
	elseif step == 9 then
		Reward1(NPC, Spawn)
	else
		local choice = MakeRandomInt(1, 2)
		if choice == 1 then
			PlayFlavor(NPC, "", "Have you found him yet?  No, no, of course not!", "", 1689589577, 4560189, Spawn)
		else
			PlayFlavor(NPC, "", "Oh no, no, no!  He's going to get me! I just know it!", "", 1689589577, 4560189, Spawn)
		end
	end
end

-- Offer (original voice lines 001 to 005)

function Greeting(NPC, Spawn)
	local choice = MakeRandomInt(1, 3)
	if choice == 1 then
		PlayFlavor(NPC, "", "Oh no, no, no!  He's going to get me! I just know it!", "", 1689589577, 4560189, Spawn)
	elseif choice == 2 then
		PlayFlavor(NPC, "", "Have you found him yet?  No, no, of course not!", "", 1689589577, 4560189, Spawn)
	else
		PlayFlavor(NPC, "", "Maybe you can help me ... no ... he's too strong, he'd just kill you, too!", "", 1689589577, 4560189, Spawn)
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Who?  Who you ask?  HIM!  He's the worst!  There's no one more likely to kill me!")
	Dialog.AddVoiceover("voiceover/english/optional5/leelav_yekl/enchanted/leelav_yekl001.mp3", 203402242, 3544872625)
	if CanReceiveQuest(Spawn, QUEST) then
		Dialog.AddOption("I didn't ask who, but do tell me anyway.", "Offer2")
	end
	Dialog.AddOption("I'm not sure I can help. ")
	Dialog.Start()
end

function Offer2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I can't tell you everything!  It's so awful!  One day, I'm at home in Freeport, minding my tinkering shop, and the next, some crazed maniac is leaping over the counter of my workshop swinging a vicious dagger at me!")
	Dialog.AddVoiceover("voiceover/english/optional5/leelav_yekl/enchanted/leelav_yekl002.mp3", 548189434, 2599124808)
	Dialog.AddOption("Sounds like a fairly normal day in Freeport.", "Offer3")
	Dialog.AddOption("I'm not interested in your tale of woe.")
	Dialog.Start()
end

function Offer3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("No, see that's the thing!  I would normally expect it, but not from this one!  Oh, he was wily, let me tell you!")
	Dialog.AddVoiceover("voiceover/english/optional5/leelav_yekl/enchanted/leelav_yekl003.mp3", 1926338048, 2692781404)
	Dialog.AddOption("Can you describe him?", "Offer4")
	Dialog.Start()
end

function Offer4(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Kind of short, brutish, brown hair, seemed to be an unstoppable foe.  Really quite a menace, let me tell you!")
	Dialog.AddVoiceover("voiceover/english/optional5/leelav_yekl/enchanted/leelav_yekl004.mp3", 118861580, 1571095553)
	Dialog.AddOption("All right, I can help you.", "Offer5")
	Dialog.AddOption("I think you're on your own for this one.")
	Dialog.Start()
end

function Offer5(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I would recommend starting at the Blood Haze in Freeport.  I think I heard he was staying there.  I only managed to escape death at his skilled hands through the luckiest of chances.  Please find him. I'll reward you handsomely if you do!")
	Dialog.AddVoiceover("voiceover/english/optional5/leelav_yekl/enchanted/leelav_yekl005.mp3", 4114866306, 3213172070)
	Dialog.AddOption("I'll see what I can find.", "Offer6")
	Dialog.Start()
end

function Offer6(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Oh, and ask my cousin Kreglebop!  He drinks his days away in West Freeport, but he hears everything.  Just don't tell him where I am!")
	Dialog.AddOption("I'll find Kreglebop.", "Offer")
	Dialog.Start()
end

function Offer(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST) then
		OfferQuest(NPC, Spawn, QUEST)
	end
end

-- Step 7: back on the beach, and the assassin strikes

function Return1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You're back!  And alive!  Did you find him?  The one with the dagger?  Short, brutish, brown hair?")
	Dialog.AddOption("I killed every blade he hired, but not him. They were all paid by the same contract.", "Return2")
	Dialog.Start()
end

function Return2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 7)
	Ambush(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Hired?  Then who... wait.  Short.  Brutish.  Brown hair.  That halfling who has been sitting on this beach all week!  It's HIM!  Help!")
	Dialog.AddEmote("cringe")
	Dialog.AddOption("Stay behind me!")
	Dialog.Start()
end

-- Step 9

function Reward1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("He's dead?  Truly dead?  Oh, I could kiss you!  I won't, but I could!")
	Dialog.AddEmote("cheer")
	Dialog.AddOption("You mentioned a reward.", "Reward2")
	Dialog.Start()
end

function Reward2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 9)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Yes, yes!  Take his blade.  I never want to see that serrated thing again.  It reached all the way from Freeport to find me; may it serve you better than it served him.")
	Dialog.AddOption("Thank you, Leelav.")
	Dialog.Start()
end

-- The ambush: Lodo Bightn (the one already standing on the beach if he is alive, otherwise the quest copy)
-- and two shadowed halfling henchmen

function LodoUp(NPC)
	return AnyAlive(NPC, LODO) or AnyAlive(NPC, LODO_QUEST)
end

function Ambush(NPC, Spawn)
	local zone = GetZone(NPC)
	local lodo = nil
	if AnyAlive(NPC, LODO) then
		lodo = GetSpawn(NPC, LODO)
	elseif not AnyAlive(NPC, LODO_QUEST) then
		lodo = SpawnByLocationID(zone, LODO_LOCATION)
	end
	if lodo ~= nil and IsAlive(lodo) and not IsInCombat(lodo) then
		Shout(lodo, "You can run all the way to the edge of Norrath, gnome. The contract still stands!")
		Attack(lodo, Spawn)
	end

	if not AnyAlive(NPC, HENCHMAN) then
		for _, location in ipairs(HENCHMAN_LOCATIONS) do
			local henchman = SpawnByLocationID(zone, location)
			if henchman ~= nil then
				Attack(henchman, Spawn)
			end
		end
	end
end

function AnyAlive(NPC, SpawnID)
	local spawns = GetSpawnListBySpawnID(NPC, SpawnID)
	if spawns == nil then
		return false
	end
	for _, spawn in pairs(spawns) do
		if IsAlive(spawn) then
			return true
		end
	end
	return false
end
