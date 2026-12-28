--[[
   Script Name   : SpawnScripts/TheThunderingSteppes/OldenHighguard.lua
   Script Purpose   : Olden Highguard
   Script Author   : Jabantiz
   Script Date   : 2016.06.13
   Script Notes   : Auto-Generated Conversation from PacketParser Data
                  : 2026.12.12 Eternal Pigs: completes step 5 of The Dusty Blue Stone (5509), which leads to
                  : the Heritage Quest Restoring Ghoulbane.
--]]

local DustyBlueStone = 5509

function spawn(NPC)
end

function respawn(NPC)
   spawn(NPC)
end

function hailed(NPC, Spawn)
   FaceTarget(NPC, Spawn)
   conversation = CreateConversation()

   if HasQuest(Spawn, DustyBlueStone) and GetQuestStep(Spawn, DustyBlueStone) == 5 then
      AddConversationOption(conversation, "Aristide Calais sent me with a bag of enchanted steel bars.", "DeliverBars")
   end

   PlayFlavor(NPC, "voiceover/english/olden_highguard/steppes/oldenhighguard000.mp3", "", "", 101809511, 0, Spawn)
   AddConversationOption(conversation, "Be careful, this land can be pretty dangerous.")
   StartConversation(conversation, NPC, Spawn, "Heather and I just made the journey from the docks.  The trip went smoothly, although we felt like there were eyes upon us from high atop the rocks.")
end

function DeliverBars(NPC, Spawn)
   FaceTarget(NPC, Spawn)
   if GetQuestStep(Spawn, DustyBlueStone) == 5 then
      SetStepComplete(Spawn, DustyBlueStone, 5)
   end
   conversation = CreateConversation()
   AddConversationOption(conversation, "I'll let him know.")
   StartConversation(conversation, NPC, Spawn, "Finally! I've been waiting on these bars for weeks. Tell Aristide I'm grateful, and that his payment is on its way.")
end
