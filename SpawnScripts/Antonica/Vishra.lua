--[[
	Script Name	: SpawnScripts/Antonica/Vishra.lua
	Script Purpose	: Vishra, mentor of the Freeport to Qeynos betrayal (Exile 5891, Conversion 5892, Acceptance 5893)
	Script Author	: TyroneSWG, betrayal added for Eternal Pigs (feedback #85)
	Script Date	: 2019.01.15
--]]
require "SpawnScripts/Generic/DialogModule"
require "SpawnScripts/Generic/PigsBetrayal"

local EXILE = 5891
local CONVERSION = 5892
local ACCEPTANCE = 5893
local PENANCE_COPPER = 10000

function spawn(NPC)
	SetPlayerProximityFunction(NPC, 10, "InRange", "LeaveRange")
	ProvidesQuest(NPC, CONVERSION)
	ProvidesQuest(NPC, ACCEPTANCE)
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

	if HasQuest(Spawn, EXILE) then
		ExileDialog(NPC, Spawn, GetQuestStep(Spawn, EXILE))
	elseif HasQuest(Spawn, CONVERSION) and GetQuestStep(Spawn, CONVERSION) == 5 then
		ConversionDone(NPC, Spawn)
	elseif HasCompletedQuest(Spawn, EXILE) and not HasQuest(Spawn, CONVERSION) and not HasCompletedQuest(Spawn, CONVERSION) then
		OfferConversion(NPC, Spawn)
	elseif HasCompletedQuest(Spawn, CONVERSION) and not HasQuest(Spawn, ACCEPTANCE) and not HasCompletedQuest(Spawn, ACCEPTANCE) then
		OfferQuest(NPC, Spawn, ACCEPTANCE)
	else
		PlayFlavor(NPC, "voiceover/english/vishra/antonica/service/050_quest_vishra_callout1_a2281965.mp3", "Beware of  the gnolls that prowl nearby.", "", 3599735399, 999434437, Spawn)
	end
end

function ExileDialog(NPC, Spawn, step)
	if step == 2 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("Selindi's message reached me.  She thinks there is good in you, but I have seen what Freeport makes of people.  Words are cheap.  The Sabertooth gnolls of Blackburrow raid our farms and kill our people.  Fight them, and their leaders in the forest and in the burrow, and then we will talk.")
		Dialog.AddOption("I will prove myself against the gnolls.", "Step2")
		Dialog.Start()
	elseif step == 9 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("You fought without hatred.  I watched.  Good.  A man named Timothy Cooper keeps a dock by the Caltorsis ruins.  He needs help, and he will not ask for it.  Go to him and offer yours.")
		Dialog.AddOption("I will find Timothy Cooper.", "Step9")
		Dialog.Start()
	elseif step == 10 and GetTempVariable(Spawn, "PigsBetrayalPenance") == "1" then
		Penance(NPC, Spawn)
	elseif step == 12 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("Felzik will sell no more of our people.  Now a harder task.  Some of the young ones of Antonica have started to listen to whispers from Freeport.  Darvin Gallowyn at the Oracle Tower, Wolfgang Constantine at the Claymore and Sialla Windwhisper near the Keep of the Gnollslayers.  You know where those whispers lead.  Tell them.")
		Dialog.AddOption("I will speak with them.", "Step12")
		Dialog.Start()
	elseif step == 16 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("They listened to you because you have walked the path they were about to take.  One thing remains.  Go to Lower Magistrate Rachelle in the tower west of the Qeynos gates and confess what you did in Freeport.  All of it.  Qeynos does not ask for a clean past, only an honest one.")
		Dialog.AddOption("I will confess to the magistrate.", "Step16")
		Dialog.Start()
	elseif step == 18 then
		Dialog.New(NPC, Spawn)
		Dialog.AddDialog("Rachelle sent word.  You told her everything, and you paid for it.  Then you are free to walk among the people of Qeynos.  There is still work before the city will call you its own.")
		Dialog.AddOption("I am ready.", "Step18")
		Dialog.Start()
	else
		PlayFlavor(NPC, "", "You have work to do.  Come back when it is done.", "", 0, 0, Spawn)
	end
end

function Step2(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 2)
end

function Step9(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 9)
end

function Step12(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 12)
end

function Step16(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 16)
end

function Step18(NPC, Spawn)
	SetStepComplete(Spawn, EXILE, 18)
	OfferConversion(NPC, Spawn)
end

function Penance(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Timothy sent you away.  Greed is the Freeport in you talking.  Pay a gold piece as penance, and go back to him with a better heart.")
	Dialog.AddOption("I will pay my penance. (1 gold)", "PayPenance")
	Dialog.AddOption("Not now.")
	Dialog.Start()
end

function PayPenance(NPC, Spawn)
	if not PigsBetrayal.Fine(Spawn, PENANCE_COPPER) then
		PlayFlavor(NPC, "", "You do not have it.  Come back when you do.", "no", 0, 0, Spawn)
		return
	end

	SetTempVariable(Spawn, "PigsBetrayalPenance", "0")
	PlayFlavor(NPC, "", "Good.  Go back to Timothy Cooper.", "nod", 0, 0, Spawn)
end

function OfferConversion(NPC, Spawn)
	OfferQuest(NPC, Spawn, CONVERSION)
end

function ConversionDone(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("The Sabertooths will be a long time choosing new leaders.  You have done more for Qeynos than many who were born there.  It is time the city knew it.")
	Dialog.AddOption("Thank you, Vishra.", "Conversion5")
	Dialog.Start()
end

function Conversion5(NPC, Spawn)
	SetStepComplete(Spawn, CONVERSION, 5)
	OfferQuest(NPC, Spawn, ACCEPTANCE)
end

