--[[
    Script Name    : SpawnScripts/Lavastorm/Bunglegreeder.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : Bunglegreeder (1710126), old Sootfoot goblin in a hut in the Wounds. Steps 17 and 26 of
                   : "The Lost Legend of Lavastorm" (9015): he names the Unknown Legend, King Tranix.
                   : He speaks only Goblish: a player who has not learned it hears goblin gibberish.
--]]
require "SpawnScripts/Generic/DialogModule"

local LostLegend = 9015
local GOBLISH = 20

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

	if step >= 17 and step <= 26 and not HasLanguage(Spawn, GOBLISH) then
		Say(NPC, "Bungle no talk to tall-folk who no speak proper goblin! Go learn, go learn!", Spawn, 0, GOBLISH)
		SendMessage(Spawn, "Bunglegreeder only speaks Goblish. You will have to learn the goblin tongue before he will tell you anything.", "yellow")
	elseif step == 17 then
		Legend(NPC, Spawn)
	elseif step >= 18 and step <= 25 then
		PlayFlavor(NPC, "", "Bungle wants rocks! Eight rocks, the shiny-special ones. No rocks, no story!", "", 0, 0, Spawn)
	elseif step == 26 then
		Rocks(NPC, Spawn)
	elseif step >= 27 then
		PlayFlavor(NPC, "", "Tranix, Tranix! Go ask the dusty book-ghost in the big fire temple. Bungle is busy.", "", 0, 0, Spawn)
	else
		PlayFlavor(NPC, "", "Go away, tall-folk! Bungle is thinking.", "", 0, 0, Spawn)
	end
end

function Legend(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Eh? Tall-folk knows the poem? The banner poem? Hee! Nobody knows the poem but Bungle! Bungle's grand-grand-grandpappy made the poem, so goblins don't forget the big legend.")
	Dialog.AddOption("What legend?", "Legend2")
	Dialog.Start()
end

function Legend2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Bungle tells the legend... but not for free! Bungle collects rocks. Special rocks. Metamorphite, flame licked diamond, molten fragmite, noxious pearl, basalt turquizite, globule rose, dormizite and a bouldering heart. You bring Bungle all eight, Bungle tells you everything.")
	Dialog.AddOption("Rocks. Fine.", "Legend3")
	Dialog.Start()
end

function Legend3(NPC, Spawn)
	SetStepComplete(Spawn, LostLegend, 17)

	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Mine the stones and the hot ores for the first two. The rumblers and the globs and the stinky clouds carry the others. Go go go!")
	Dialog.AddOption("I will be back.")
	Dialog.Start()
end

function Rocks(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ooooh! Shiny! All eight! Bungle keeps his word. The legend is about King Tranix, the biggest of the fire giants. He was the king of all the giants who served Lord Nagafen, the great red dragon, long before goblins came to this valley.")
	Dialog.AddOption("What happened to him?", "Rocks2")
	Dialog.Start()
end

function Rocks2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Tranix is dead, dead, dead. But his crown! Nobody found his crown. The goblins looked and looked. Knights in red armor looked too, and they never came back. Bungle doesn't know more. The ghosts in the big fire temple keep old books. Maybe they know.")
	Dialog.AddOption("The Temple of Solusek Ro. Thank you, Bunglegreeder.", "Rocks3")
	Dialog.Start()
end

function Rocks3(NPC, Spawn)
	SetStepComplete(Spawn, LostLegend, 26)
end
