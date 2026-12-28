--[[
    Script Name    : SpawnScripts/Nektulos/DragoonKNaae.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Dragoon K'Naae (1790166), giver of the heritage quest "Dragoon K'Naae of the Thexians" (9003)
                   : and target of the Thexian assassins at the end of it.
--]]

require "SpawnScripts/Generic/DialogModule"

local QUEST_ID = 9003
local ASSASSIN = 99001000

function spawn(NPC)
	ProvidesQuest(NPC, QUEST_ID)
	SetPlayerProximityFunction(NPC, 12, "InRange", "LeaveRange")
end

function respawn(NPC)
	spawn(NPC)
end

function InRange(NPC, Spawn)
	if CanReceiveQuest(Spawn, QUEST_ID) then
		PlayFlavor(NPC, "", "You there. Do you have the stomach to serve a Dragoon of the Thexians?", "beckon", 0, 0, Spawn)
	end
end

function LeaveRange(NPC, Spawn)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if HasCompletedQuest(Spawn, QUEST_ID) then
		PlayFlavor(NPC, "", "Wield that blade with honor. The Thexians do not forget those who stand with them.", "salute", 0, 0, Spawn)
		return
	end

	if not HasQuest(Spawn, QUEST_ID) then
		OfferDialog(NPC, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, QUEST_ID)

	if step == 1 then
		PlayFlavor(NPC, "", "Thirty portions of ash owlbear meat. The ash owlbears roam the valley east of the Commonlands gate. Do not return empty handed.", "", 0, 0, Spawn)
	elseif step == 2 then
		MeatDialog(NPC, Spawn)
	elseif step == 3 then
		PlayFlavor(NPC, "", "The dead still walk near Nektropos Castle. Thirty of them, I said. Go.", "no", 0, 0, Spawn)
	elseif step == 4 then
		UndeadDialog(NPC, Spawn)
	elseif step == 5 then
		PlayFlavor(NPC, "", "My flask is still empty. Behemoth Pond is out on the island near the Commonlands griffon tower.", "", 0, 0, Spawn)
	elseif step == 6 then
		WaterDialog(NPC, Spawn)
	elseif step == 7 then
		PlayFlavor(NPC, "", "Captain T'Sanne still holds my weapon. Find him in the Citadel of Gul'thex.", "", 0, 0, Spawn)
	elseif step == 8 then
		WeaponDialog(NPC, Spawn)
	elseif step == 9 then
		AssassinsReminder(NPC, Spawn)
	elseif step == 10 then
		FinalDialog(NPC, Spawn)
	end
end

-- Offering the quest
function OfferDialog(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I am Dragoon K'Naae of the Thexians. I have served Neriak since before you drew breath, and I have little patience for wanderers. Still, a Dragoon in the field has need of capable hands... if they are capable.")
	Dialog.AddEmote("stare")
	if CanReceiveQuest(Spawn, QUEST_ID) then
		Dialog.AddOption("Test me, Dragoon. You will not be disappointed.", "Offer")
	end
	Dialog.AddOption("I have business elsewhere.")
	Dialog.Start()
end

function Offer(NPC, Spawn)
	OfferQuest(NPC, Spawn, QUEST_ID)
end

-- Step 2: the meat
function MeatDialog(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ash owlbear meat, and plenty of it. My scouts will eat well tonight. Hunting beasts proves you can swing a weapon; it does not prove you can face what truly threatens us.")
	Dialog.AddEmote("nod")
	Dialog.AddOption("Then tell me what does.", "MeatDialog2")
	Dialog.Start()
end

function MeatDialog2(NPC, Spawn)
	SetStepComplete(Spawn, QUEST_ID, 2)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The dead. They crawl out of Nektropos Castle and the gorges around it, and every season there are more of them. Destroy thirty of the walking dead near the castle, then come back to me.")
	Dialog.AddOption("Thirty undead. Consider it done.")
	Dialog.Start()
end

-- Step 4: the undead
function UndeadDialog(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("You return, and in one piece. Good. The dead will think twice before they wander this far from their castle. I have a simpler errand for you now, though do not mistake simple for easy.")
	Dialog.AddOption("What is it?", "UndeadDialog2")
	Dialog.Start()
end

function UndeadDialog2(NPC, Spawn)
	SetStepComplete(Spawn, QUEST_ID, 4)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Take my flask and fill it at Behemoth Pond. Its water is clean, unlike the filth of these woods, but it goes stale quickly once drawn. Bring it back to me within a few minutes of filling it, or do not bother bringing it at all.")
	Dialog.AddEmote("point")
	Dialog.AddOption("I will be quick.")
	Dialog.Start()
end

-- Step 6: the water
function WaterDialog(NPC, Spawn)
	local quest = GetQuest(Spawn, QUEST_ID)
	if quest ~= nil and GetQuestFlags(quest) % 2 == 1 then
		PlayFlavor(NPC, "", "This water is stale! I told you to hurry. Refill the flask at Behemoth Pond and run this time.", "glare", 0, 0, Spawn)
		return
	end

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Still cool. You ran the whole way, I can tell.")
	Dialog.AddEmote("drink")
	Dialog.AddOption("You seem troubled, Dragoon.", "WaterDialog2")
	Dialog.Start()
end

function WaterDialog2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Troubled. Yes. Years ago I fought beside Captain T'Sanne. When I was wounded he took my weapon from my side, and he never gave it back. Now he is one of the restless dead that hold the Citadel of Gul'thex, still clutching what he stole.")
	Dialog.AddOption("I will take it back for you.", "WaterDialog3")
	Dialog.Start()
end

function WaterDialog3(NPC, Spawn)
	SetStepComplete(Spawn, QUEST_ID, 6)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Do that and you will have earned more than my respect. The dead of the citadel do not sleep; be ready to fight your way to him.")
	Dialog.AddOption("I will return with your weapon.")
	Dialog.Start()
end

-- Step 8: the weapon, then the assassins
function WeaponDialog(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("My weapon! After all these years... T'Sanne finally rests, and I am whole again. You have my thanks, and more than that...")
	Dialog.AddEmote("bow")
	Dialog.AddOption("[Hand him the weapon]", "WeaponDialog2")
	Dialog.Start()
end

function WeaponDialog2(NPC, Spawn)
	SetStepComplete(Spawn, QUEST_ID, 8)
	PlayFlavor(NPC, "", "Wait. We are not alone. Assassins! To arms!", "", 0, 0, Spawn)
	SpawnAssassins(NPC, Spawn)
end

function AssassinsReminder(NPC, Spawn)
	if LivingAssassinNear(NPC) then
		PlayFlavor(NPC, "", "Talk later. Fight now!", "", 0, 0, Spawn)
		return
	end

	PlayFlavor(NPC, "", "There are more of them in the trees. Here they come!", "", 0, 0, Spawn)
	SpawnAssassins(NPC, Spawn)
end

function LivingAssassinNear(NPC)
	local assassins = GetSpawnListBySpawnID(NPC, ASSASSIN)
	if assassins == nil then
		return false
	end

	for _, assassin in pairs(assassins) do
		if IsAlive(assassin) and GetDistance(NPC, assassin) < 60 then
			return true
		end
	end
	return false
end

function SpawnAssassins(NPC, Spawn)
	local zone = GetZone(NPC)
	local x = GetX(Spawn)
	local y = GetY(Spawn)
	local z = GetZ(Spawn)
	local offsets = { { 6, 4 }, { -6, 4 }, { 0, -7 } }

	for _, offset in ipairs(offsets) do
		local assassin = SpawnMob(zone, ASSASSIN, 0, x + offset[1], y, z + offset[2], 0)
		if assassin ~= nil then
			Attack(assassin, Spawn)
		end
	end
end

-- Step 10
function FinalDialog(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Thexian assassins. They tire of an old Dragoon who still remembers what loyalty means. Without you, they would have had me. You have shown honor, skill and loyalty, and the Thexians reward all three.")
	Dialog.AddEmote("salute")
	Dialog.AddOption("It was an honor, Dragoon.", "FinalDialog2")
	Dialog.Start()
end

function FinalDialog2(NPC, Spawn)
	SetStepComplete(Spawn, QUEST_ID, 10)
end
