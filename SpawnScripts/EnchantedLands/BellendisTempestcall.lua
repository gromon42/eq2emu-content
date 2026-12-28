--[[
	Script Name	: SpawnScripts/EnchantedLands/BellendisTempestcall.lua
	Script Purpose	: Bellendis Tempestcall, steps 5 and 8 of "Foomby's Stolen Goods" (9008)
	Script Author	: Cynnar (voice line, 2015.02.17); quest dialog for the Eternal Pigs server
	Script Notes	: Line 001 is the original recorded voice line. The quest dialog has no recording.
--]]

require "SpawnScripts/Generic/DialogModule"

local QUEST = 9008

function spawn(NPC)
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
	local step = 0
	if HasQuest(Spawn, QUEST) then
		step = GetQuestStep(Spawn, QUEST)
	end

	if step == 5 then
		Medallion1(NPC, Spawn)
	elseif step == 6 or step == 7 then
		PlayFlavor(NPC, "", "The lamias still sing their corrupted songs.  Prove yourself, then we'll talk.", "no", 0, 0, Spawn)
	elseif step == 8 then
		Done1(NPC, Spawn)
	else
		StayBack(NPC, Spawn)
	end
end

function StayBack(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Stay back!  You're probably as corrupted as the others, and I'm not taking any chances. You hear me?")
	Dialog.AddVoiceover("voiceover/english/bellendis_tempestcall/enchanted/quests/bellendis_tempestcall001.mp3", 4041795000, 2514605241)
	Dialog.AddOption("I hear you.  I'm leaving.")
	Dialog.Start()
end

-- Step 5

function Medallion1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Stay back!  You're probably as corrupted as the others, and I'm not taking any chances. You hear me?")
	Dialog.AddVoiceover("voiceover/english/bellendis_tempestcall/enchanted/quests/bellendis_tempestcall001.mp3", 4041795000, 2514605241)
	Dialog.AddOption("A goblin named Foomby sent me.  He says you have his medallion.", "Medallion2")
	Dialog.AddOption("I hear you.  I'm leaving.")
	Dialog.Start()
end

function Medallion2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("A goblin's trinket?  That's what you came for, with the whole land rotting around us?  Every beast out there has been touched by the Corruptor.  How do I know you haven't been?")
	Dialog.AddEmote("glare")
	Dialog.AddOption("How can I prove it?", "Medallion3")
	Dialog.Start()
end

function Medallion3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 5)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Baz'Tarog the Corruptor keeps the lamias as his children.  Cut down fifteen of them, quickly, and he'll come out of hiding on the hill above Misty Grove.  He won't stay long.  Kill him, and I'll believe you're clean.  Then you can have your goblin's medallion.")
	Dialog.AddOption("Fifteen lamias, then Baz'Tarog.  Consider it done.")
	Dialog.Start()
end

-- Step 8

function Done1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Corruptor is dead?  I felt the air clear, I did.  No one carrying his taint could have done that.")
	Dialog.AddEmote("sigh")
	Dialog.AddOption("Then may I have the medallion?", "Done2")
	Dialog.Start()
end

function Done2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 8)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Take it, and take these coins too, for your trouble.  Tell that goblin to keep his sticky fingers out of my granary.")
	Dialog.AddOption("I will.  Thank you, Bellendis.")
	Dialog.Start()
end
