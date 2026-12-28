--[[
    Script Name    : SpawnScripts/Lavastorm/TomekeeperSunto.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Tomekeeper Sunto (99007000), ghost in the library of the Temple of Solusek Ro. Steps 27 and 39
                   : of "The Lost Legend of Lavastorm" (9015).
--]]
require "SpawnScripts/Generic/DialogModule"

local LostLegend = 9015

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	local step = 0
	if HasQuest(Spawn, LostLegend) then
		step = GetQuestStep(Spawn, LostLegend)
	end

	if step == 27 then
		Knights(NPC, Spawn)
	elseif step >= 28 and step <= 37 then
		PlayFlavor(NPC, "", "Ten knights, ten graves. Antonica, the Commonlands, the Thundering Steppes, Nektulos, Zek, the Enchanted Lands, the Feerrott, Everfrost, and two here in Lavastorm. Find them all.", "", 0, 0, Spawn)
	elseif step == 38 then
		PlayFlavor(NPC, "", "Place the bones in the Censer of Souls, at the far end of the temple. The flame will free what is left of them.", "", 0, 0, Spawn)
	elseif step == 39 then
		Spirits(NPC, Spawn)
	elseif step == 40 then
		PlayFlavor(NPC, "", "The Tome of Tranix lies just there. Read it.", "point", 0, 0, Spawn)
	elseif step > 40 then
		PlayFlavor(NPC, "", "The Chamber of the Speaker of Fates lies deep in Solusek's Eye. Be wary of the servants of Thyr.", "", 0, 0, Spawn)
	else
		PlayFlavor(NPC, "", "Shhh. The tomes are sleeping.", "", 0, 0, Spawn)
	end
end

function Knights(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("A living visitor... how rare. What brings you to my shelves? King Tranix? I have not heard that name spoken in an age.")
	Dialog.AddOption("A goblin told me Tranix's crown was never found.", "Knights2")
	Dialog.Start()
end

function Knights2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The goblin speaks true. When Tranix fell, the priests of Solusek Ro sent ten Knights of the Swords of Flame across the land to hide his secrets where no servant of Nagafen would look. None of them came home. Their bones lie where they fell.")
	Dialog.AddOption("Where are they?", "Knights3")
	Dialog.Start()
end

function Knights3(NPC, Spawn)
	SetStepComplete(Spawn, LostLegend, 27)

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Narisin in Antonica, Desdarn in the Commonlands, Weldin in the Thundering Steppes, Hogosh in Nektulos, Karysin in Zek, Jartellin in the Enchanted Lands, Edgarin in the Feerrott, Mortanis in Everfrost, and Liantis and Usalin here in Lavastorm. Gather what remains of them. Their spirits still remember.")
	Dialog.AddOption("I will find them.")
	Dialog.Start()
end

function Spirits(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I felt them pass. Ten knights, at rest at last. As they left, they whispered one thing to me: the Tome of Tranix. It has lain on my floor all these years, and I never knew what it was.")
	Dialog.AddOption("Where is it?", "Spirits2")
	Dialog.Start()
end

function Spirits2(NPC, Spawn)
	SetStepComplete(Spawn, LostLegend, 39)

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Just there, a few steps from me. It is written in Krombral, the tongue of the giants. Read it, and you will know where the crown is.")
	Dialog.AddOption("Thank you, Tomekeeper.")
	Dialog.Start()
end
