--[[
	Script Name	: SpawnScripts/WestFreeport/KreglebopYekl.lua
	Script Purpose	: Kreglebop Yekl (West Freeport), step 1 of "The Reaching Blade of the Assassin" (9009)
	Script Notes	: New script for the Eternal Pigs server; the dialog has no recording.
--]]

require "SpawnScripts/Generic/DialogModule"

local QUEST = 9009

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	if HasQuest(Spawn, QUEST) and GetQuestStep(Spawn, QUEST) == 1 then
		Cousin1(NPC, Spawn)
		return
	end
	Emote(NPC, "groans when he looks at you and goes back to his ale.", Spawn)
end

function Cousin1(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Bah.  Another one wanting something from old Kreglebop.  What is it?")
	Dialog.AddEmote("sigh")
	Dialog.AddOption("Your cousin Leelav sent me. Someone tried to kill him.", "Cousin2")
	Dialog.AddOption("Nothing. Enjoy your ale.")
	Dialog.Start()
end

function Cousin2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Leelav?  Still alive, is he?  Huh.  Well, I'll tell you what I told no one else: the brute who wrecked his shop drank at the Blood Haze for a week afterwards.  Short fellow, brown hair, nasty grin.  Never paid for a single drink.")
	Dialog.AddOption("Where did he go?", "Cousin3")
	Dialog.Start()
end

function Cousin3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	SetStepComplete(Spawn, QUEST, 1)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Qeynos, of all places.  Bragged he'd collect the rest of his pay from a halfling who drinks in the basement of Irontoes East.  Lodo, he called him.  Now leave me to my ale, and don't tell Leelav I helped.")
	Dialog.AddOption("Thank you, Kreglebop.")
	Dialog.Start()
end
