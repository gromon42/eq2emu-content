--[[
    Script Name    : Quests/Heritage/a_strange_black_rock.lua
    Script Purpose : Heritage Quest "A Strange Black Rock" (2005 version)
    Zone           : Antonica
    Quest Giver    : Scholar Al'Quylar (120022), behind the Tower of the Oracles
    Reward         : Glowing Black Stone (155484), from quest_details

    Steps
      1, 2   harvest the underwater power sources (Nektulos Forest, Thundering Steppes)
      3      return to Al'Quylar
      4, 5   gather the two research tomes in the Ruins of Varsoon
      6      return to Al'Quylar
      7      obtain a palladium torque or bangle (Stormhold drop, crafted or bought)
      8      bring it to Al'Quylar
      9, 10  destroy the Tome of Life and the Tome of Death
      11     return to Al'Quylar
      12     slay Varsoon the Undying in the Chamber of Immortality
      13     return to Al'Quylar, who turns on you: slay him
--]]

local QUEST_ID = 9001
local SCHOLAR = 120022
local SCHOLAR_HOSTILE = 99003001
local TOME_OF_LIFE = 2560031
local TOME_OF_DEATH = 2560065
local VARSOON = 2570000

-- palladium bangles and torques: the Stormhold drops and every crafted quality
local PALLADIUM = { 168912, 168910, 151479, 151480, 151481, 151469, 151470, 151471, 151472,
	176836, 176831, 176832, 140978, 140973, 140974 }

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 25)
	SetQuestRewardStatus(Quest, 37200)

	AddQuestStep(Quest, 1, "Harvest the underwater power source in the pool beneath Soul Eater Falls in Nektulos Forest.", 1, 100, "Scholar Al'Quylar gave me a list of the underwater power sources he needs to power his black rock.", 178)
	AddQuestStep(Quest, 2, "Harvest the underwater power source in the shipwreck west of the Shrine of the Sirens in the Thundering Steppes.", 1, 100, "Scholar Al'Quylar gave me a list of the underwater power sources he needs to power his black rock.", 178)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function Accepted(Quest, QuestGiver, Player)
	if QuestGiver ~= nil then
		FaceTarget(QuestGiver, Player)
		Say(QuestGiver, "Splendid! Bring me those power sources and we shall see what this stone is hiding.", Player)
	end
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function Step1Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I harvested the power source beneath Soul Eater Falls.")
	CheckPowerSources(Quest, QuestGiver, Player)
end

function Step2Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 2, "I harvested the power source in the Thundering Steppes shipwreck.")
	CheckPowerSources(Quest, QuestGiver, Player)
end

function CheckPowerSources(Quest, QuestGiver, Player)
	if QuestStepIsComplete(Player, QUEST_ID, 1) and QuestStepIsComplete(Player, QUEST_ID, 2) then
		UpdateQuestTaskGroupDescription(Quest, 1, "I gathered both underwater power sources.")
		AddQuestStepChat(Quest, 3, "Return to Scholar Al'Quylar behind the Tower of the Oracles in Antonica.", 1, "I should bring the power sources back to Scholar Al'Quylar.", 11, SCHOLAR)
		AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
	end
end

function Step3Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 3, "I gave the power sources to Scholar Al'Quylar.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Al'Quylar believes the stone's ward keeps something in. He wants to learn more about Varsoon's research into immortality.")

	AddQuestStep(Quest, 4, "Find the Brown Research Tome on Binding in the Ruins of Varsoon.", 1, 100, "Scholar Al'Quylar wants me to recover Varsoon's research from his ruined laboratories in the Thundering Steppes.", 717)
	AddQuestStep(Quest, 5, "Find the Black Research Tome on Immortality in the Ruins of Varsoon.", 1, 100, "Scholar Al'Quylar wants me to recover Varsoon's research from his ruined laboratories in the Thundering Steppes.", 717)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function Step4Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 4, "I found the Brown Research Tome on Binding.")
	CheckTomes(Quest, QuestGiver, Player)
end

function Step5Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 5, "I found the Black Research Tome on Immortality.")
	CheckTomes(Quest, QuestGiver, Player)
end

function CheckTomes(Quest, QuestGiver, Player)
	if QuestStepIsComplete(Player, QUEST_ID, 4) and QuestStepIsComplete(Player, QUEST_ID, 5) then
		UpdateQuestTaskGroupDescription(Quest, 3, "I recovered Varsoon's research tomes.")
		AddQuestStepChat(Quest, 6, "Return to Scholar Al'Quylar with Varsoon's research.", 1, "I should bring Varsoon's research to Scholar Al'Quylar.", 11, SCHOLAR)
		AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
	end
end

function Step6Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 6, "I gave Varsoon's research to Scholar Al'Quylar.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Al'Quylar is acting strangely. He now demands the finest palladium necklace I can find before he will pay me.")

	AddQuestStepObtainItem(Quest, 7, "Obtain a palladium torque or bangle. Lord Androus and the Char Fiend in Stormhold are known to carry them, and jewelers can fashion them.", 1, 100, "Scholar Al'Quylar wants a palladium torque to display his stone.", 951, PALLADIUM[1], PALLADIUM[2], PALLADIUM[3], PALLADIUM[4], PALLADIUM[5], PALLADIUM[6], PALLADIUM[7], PALLADIUM[8], PALLADIUM[9], PALLADIUM[10], PALLADIUM[11], PALLADIUM[12], PALLADIUM[13], PALLADIUM[14], PALLADIUM[15])
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function Step7Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 7, "I found a piece of palladium jewelry.")
	AddQuestStepChat(Quest, 8, "Bring the palladium torque or bangle to Scholar Al'Quylar.", 1, "Scholar Al'Quylar wants a palladium torque to display his stone.", 951, SCHOLAR)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function Step8Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 8, "I gave the palladium jewelry to Scholar Al'Quylar.")
	UpdateQuestTaskGroupDescription(Quest, 5, "I brought Al'Quylar his palladium necklace. He now wants Varsoon's research destroyed.")

	AddQuestStepKill(Quest, 9, "Destroy the Tome of Life in the Ruins of Varsoon.", 1, 100, "Al'Quylar wants Varsoon's research destroyed so that he can never again commit his evil deeds.", 717, TOME_OF_LIFE)
	AddQuestStepKill(Quest, 10, "Destroy the Tome of Death in the Ruins of Varsoon.", 1, 100, "Al'Quylar wants Varsoon's research destroyed so that he can never again commit his evil deeds.", 717, TOME_OF_DEATH)
	AddQuestStepCompleteAction(Quest, 9, "Step9Complete")
	AddQuestStepCompleteAction(Quest, 10, "Step10Complete")
end

function Step9Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I destroyed the Tome of Life.")
	CheckResearchDestroyed(Quest, QuestGiver, Player)
end

function Step10Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 10, "I destroyed the Tome of Death.")
	CheckResearchDestroyed(Quest, QuestGiver, Player)
end

function CheckResearchDestroyed(Quest, QuestGiver, Player)
	if QuestStepIsComplete(Player, QUEST_ID, 9) and QuestStepIsComplete(Player, QUEST_ID, 10) then
		UpdateQuestTaskGroupDescription(Quest, 6, "I destroyed the Tome of Life and the Tome of Death.")
		AddQuestStepChat(Quest, 11, "Return to Scholar Al'Quylar.", 1, "I should tell Scholar Al'Quylar that Varsoon's research is destroyed.", 11, SCHOLAR)
		AddQuestStepCompleteAction(Quest, 11, "Step11Complete")
	end
end

function Step11Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 11, "I told Scholar Al'Quylar that the tomes are destroyed.")
	UpdateQuestTaskGroupDescription(Quest, 7, "Something trapped in the stone has taken hold of Al'Quylar. It wants Varsoon dead.")

	AddQuestStepKill(Quest, 12, "Slay Varsoon the Undying in the Chamber of Immortality, deep within the Ruins of Varsoon.", 1, 100, "Al'Quylar, or whatever now speaks through him, wants Varsoon slain.", 611, VARSOON)
	AddQuestStepCompleteAction(Quest, 12, "Step12Complete")
end

function Step12Complete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 12, "I slew Varsoon the Undying.")
	UpdateQuestTaskGroupDescription(Quest, 8, "Varsoon the Undying is dead.")

	-- The kill step is the hail: the scholar turns on whoever speaks to him, and every group member on
	-- this step gets the update when he dies.
	AddQuestStepKill(Quest, 13, "Return to Scholar Al'Quylar in Antonica.", 1, 100, "I should tell Scholar Al'Quylar that Varsoon is dead and collect my payment.", 11, SCHOLAR_HOSTILE)
	AddQuestStepCompleteAction(Quest, 13, "QuestComplete")
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 13, "I slew the thing that possessed Scholar Al'Quylar.")
	UpdateQuestTaskGroupDescription(Quest, 9, "Al'Quylar wanted my body. I put an end to him instead and took the stone.")
	UpdateQuestDescription(Quest, "I helped Scholar Al'Quylar research a strange black rock, only to learn that it held a spirit trapped there by Varsoon long ago. The spirit took over the scholar and, once Varsoon was slain, tried to take my body too. I slew him and kept the glowing black stone.")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		Step1Complete(Quest, QuestGiver, Player)
	elseif Step == 2 then
		Step2Complete(Quest, QuestGiver, Player)
	elseif Step == 3 then
		Step3Complete(Quest, QuestGiver, Player)
	elseif Step == 4 then
		Step4Complete(Quest, QuestGiver, Player)
	elseif Step == 5 then
		Step5Complete(Quest, QuestGiver, Player)
	elseif Step == 6 then
		Step6Complete(Quest, QuestGiver, Player)
	elseif Step == 7 then
		Step7Complete(Quest, QuestGiver, Player)
	elseif Step == 8 then
		Step8Complete(Quest, QuestGiver, Player)
	elseif Step == 9 then
		Step9Complete(Quest, QuestGiver, Player)
	elseif Step == 10 then
		Step10Complete(Quest, QuestGiver, Player)
	elseif Step == 11 then
		Step11Complete(Quest, QuestGiver, Player)
	elseif Step == 12 then
		Step12Complete(Quest, QuestGiver, Player)
	elseif Step == 13 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
