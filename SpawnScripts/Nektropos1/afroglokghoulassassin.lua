--[[
    Script Name    : SpawnScripts/Nektropos1/afroglokghoulassassin.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : a froglok ghoul assassin (1780011) in the castle jail, steps 6 and 11 of "A Missing Mask" (9005).
--]]

require "SpawnScripts/Generic/DialogModule"

local A_MISSING_MASK = 9005

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	FaceTarget(NPC, Spawn)

	if not HasQuest(Spawn, A_MISSING_MASK) then
		PlayFlavor(NPC, "", "Leave me... to my torment...", "", 0, 0, Spawn)
		return
	end

	local step = GetQuestStep(Spawn, A_MISSING_MASK)
	if step == 6 then
		FirstMeeting(NPC, Spawn)
	elseif step == 7 then
		PlayFlavor(NPC, "", "The scroll... in the hidden room of the library... read it.", "", 0, 0, Spawn)
	elseif step == 8 or step == 9 or step == 10 then
		PlayFlavor(NPC, "", "The archfiend... the Swine Lord... the dolls... while they remain, my soul burns.", "", 0, 0, Spawn)
	elseif step == 11 then
		SecondMeeting(NPC, Spawn)
	elseif step == 12 or step == 13 then
		PlayFlavor(NPC, "", "Everling's laboratory... beneath the castle... the mask lies there.", "", 0, 0, Spawn)
	else
		PlayFlavor(NPC, "", "Leave me... to my torment...", "", 0, 0, Spawn)
	end
end

function FirstMeeting(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The doll sent you. Yes... I took the mask. I was paid to steal it from this cursed house. But Lord Everling found me before I could escape, and he made me into... this.")
	Dialog.AddOption("Where is the mask now?", "FirstMeeting2")
	Dialog.Start()
end

function FirstMeeting2(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I will tell you... but first, soothe my soul. It is bound to this house by the creatures of its master. Everling wrote down the ritual that binds me; the scroll lies in the hidden room of the library. Read it, and do what it says.")
	Dialog.AddOption("I will find the scroll.", "FirstMeeting3")
	Dialog.Start()
end

function FirstMeeting3(NPC, Spawn)
	SetStepComplete(Spawn, A_MISSING_MASK, 6)
	PlayFlavor(NPC, "", "Go... I will tell you when the transformation is complete.", "", 0, 0, Spawn)
end

function SecondMeeting(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("I can feel it... the chains are gone. My soul is quiet for the first time since Everling's knife. You kept your word, and I will keep mine.")
	Dialog.AddOption("The mask?", "SecondMeeting2")
	Dialog.Start()
end

function SecondMeeting2(NPC, Spawn)
	SetStepComplete(Spawn, A_MISSING_MASK, 11)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Lord Everling took it from me and locked it in a chest in his secret laboratory, deep beneath the castle. He will not part with it while he lives. Kill him, and the mask is yours.")
	Dialog.AddOption("Then Lord Everling dies.")
	Dialog.Start()
end
