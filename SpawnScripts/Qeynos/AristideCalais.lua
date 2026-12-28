--[[
	Script Name		: SpawnScripts/SouthQeynos/AristideCalais.lua
	Script Purpose	: Aristide Calais
	Script Author	: Dorbin
	Script Date		: 2022.05.01
	Script Notes	: Auto-Generated Conversation from PacketParser Data.
					: 2026.12.12 Eternal Pigs: completes steps 4 and 6 of The Dusty Blue Stone (5509), which
					: leads to the Heritage Quest Restoring Ghoulbane.
--]]

require "SpawnScripts/Generic/DialogModule"

local DustyBlueStone = 5509

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function hailed(NPC, Spawn)
	if HasQuest(Spawn, DustyBlueStone) then
		local step = GetQuestStep(Spawn, DustyBlueStone)
		if step == 4 then
			StoneDialog1(NPC, Spawn)
			return
		elseif step == 5 then
			StoneWaiting(NPC, Spawn)
			return
		elseif step == 6 then
			StoneDialog3(NPC, Spawn)
			return
		end
	end
	Dialog1(NPC, Spawn)
end

function RandomGreeting(NPC, Spawn)

		PlayVoice(NPC, "voiceover/english/voice_emotes/greetings/greetings_1_1004.mp3", 0, 0, Spawn)
end

function Dialog1(NPC, Spawn)
	PlayVoice(NPC, "voiceover/english/voice_emotes/greetings/greetings_1_1004.mp3", 0, 0, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Hello, adventurer.  Please mind the books and pages spread about.  I'm in the middle of researching methods of enchanting stones with magical properties and it wouldn't do to have foot prints and smudges on the documents.")
--	Dialog.AddVoiceover("voiceover/english/aristide_calais/qey_south/aristidecalais001.mp3", 3711938676, 52229520)
	Dialog.AddOption("Oh, excuse me. ")
	Dialog.Start()
end

-- The Dusty Blue Stone, step 4: Gruffin sent the player to a mage who knows enchanted minerals.
function StoneDialog1(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Gruffin sent you? Let me have a look at that stone... Curious. It is no common gem. Something was bound into it long ago, though I cannot tell what without the proper reagents.")
	Dialog.AddOption("What reagents do you need?", "StoneDialog2")
	Dialog.Start()
end

function StoneDialog2(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Olden Highguard in Thundermist Village has been waiting on a shipment of enchanted steel bars from me. Take this bag of bars to him, and while you are gone I will study the stone. Come back once Olden has them.")
	Dialog.AddOption("I'll take the bars to Thundermist Village.", "StoneStep4Done")
	Dialog.Start()
end

function StoneStep4Done(NPC, Spawn)
	if GetQuestStep(Spawn, DustyBlueStone) == 4 then
		SetStepComplete(Spawn, DustyBlueStone, 4)
	end
end

function StoneWaiting(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Olden is still waiting for those steel bars in Thundermist Village. I need a little more time with this stone anyway.")
	Dialog.AddOption("I'm on my way.")
	Dialog.Start()
end

-- The Dusty Blue Stone, step 6: the bars are delivered; Aristide sends the player to a priest.
function StoneDialog3(NPC, Spawn)
	FaceTarget(NPC, Spawn)
	Dialog.New(NPC, Spawn)
	Dialog.AddDialog("Ah, you're back. I have learned what I can. The magic in this stone is not arcane at all; it is divine. It was blessed, not enchanted. A priest would know more than I do. Try the Temple of Life in North Qeynos.")
	Dialog.AddOption("Thank you, I'll visit the temple.", "StoneStep6Done")
	Dialog.Start()
end

function StoneStep6Done(NPC, Spawn)
	if GetQuestStep(Spawn, DustyBlueStone) == 6 then
		SetStepComplete(Spawn, DustyBlueStone, 6)
	end
end
