--[[
	Script Name	: Quests/Heritage/foombys_stolen_goods.lua
	Script Purpose	: Heritage Quest "Foomby's Stolen Goods" (2005 version)
	Zone		: Enchanted Lands
	Quest Giver	: Foomby Slopdigger (390214)
	Reward		: Bag of Sewn Evil Eye (20613), from quest_details
	Notes		: Steps 6 and 7 are timed as in 2005: fifteen lamias within twenty minutes of the first kill,
			  then Baz'Tarog the Corruptor within five minutes of the last lamia. Running out of time on
			  step 7 removes it and resets the lamia count (RemoveQuestStep rolls back to step 6).
--]]

local QUEST = 9008
local FOOMBY = 390214
local BELLENDIS = 390117
local CHOMPER = 390166
local DARKFLIGHT_ADVISOR = 390163
local DARKFLIGHT_HELLION = 390164
local DARKFLIGHT_INITIATE = 390165
local DARKFLIGHT_HAG = 390161
local DARKFLIGHT_SAVAGE = 390160
local LAMIA_CHARMER = 390013
local LAMIA_CARVER = 390016
local LAMIA_TEMPTRESS = 390017
local LAMIA_DEATHSINGER = 390176
local LAMIA_THRASHER = 390177
local BAZTAROG = 390516
local BAZTAROG_QUEST = 99005000
local BAZTAROG_LOCATION = 135005000

-- Quest flag: step 6 went back to 0 after a failed timer and no lamia has counted since. The server saves step
-- progress only when it is above 0 and never deletes the row, so after a relog step 6 would come back with its
-- old count (15/15 even, bringing step 7 back); the flag (saved with the quest) tells Reload/CurrentStep to undo that.
local FLAG_LAMIAS_RESET = 1

local LAMIA_COUNT = 15
local LAMIA_SECONDS = 1200
local BAZTAROG_SECONDS = 300
-- 8 gold 29 silver 88 copper, given by Bellendis Tempestcall when she hears Baz'Tarog is dead
local BELLENDIS_COIN = 82988

local LAMIA_TEXT = "I need to slay fifteen lamias within twenty minutes."
local LAMIA_GROUP = "Bellendis Tempestcall will not trust me until I prove I am free of Baz'Tarog's corruption. I must slay fifteen of his lamias in quick succession, which should draw the Corruptor out near Misty Grove."
local BAZTAROG_GROUP = "My slaughter of the lamias has drawn out Baz'Tarog the Corruptor. He will not linger for long."

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 32)
	SetQuestRewardStatus(Quest, 44800)
	AddQuestStepKill(Quest, 1, "I need to recover Foomby's cracked gold monocle from the Darkflight fairies.", 1, 20, "Foomby Slopdigger tore his bag running from Runnyeye and lost the baubles he took from Horguz. The Darkflight fairies near Chomper's Pond grabbed his cracked gold monocle.", 45, DARKFLIGHT_ADVISOR, DARKFLIGHT_HELLION, DARKFLIGHT_INITIATE, DARKFLIGHT_HAG, DARKFLIGHT_SAVAGE)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
end

-- Steps after each completed step. Reload calls only these, so nothing here spawns, pays or speaks.

function AddStep2(Quest)
	UpdateQuestStepDescription(Quest, 1, "I recovered the cracked gold monocle.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I took Foomby's cracked gold monocle back from the Darkflight fairies.")
	AddQuestStepChat(Quest, 2, "I should bring the monocle to Foomby Slopdigger.", 1, "I have the cracked gold monocle. Foomby is waiting for me near the Tagglefoot farm.", 11, FOOMBY)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function AddStep3(Quest)
	UpdateQuestStepDescription(Quest, 2, "I gave Foomby his monocle.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Foomby has his monocle back, but his bent silver hoop is still missing.")
	AddQuestStepKill(Quest, 3, "I need to slay Chomper for Foomby's bent silver hoop.", 1, 100, "Foomby thinks the great fish Chomper swallowed his bent silver hoop. Chomper lives in the pond east of the Tagglefoot farm.", 611, CHOMPER)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function AddStep4(Quest)
	UpdateQuestStepDescription(Quest, 3, "I slew Chomper and found the bent silver hoop.")
	UpdateQuestTaskGroupDescription(Quest, 3, "I cut the bent silver hoop out of Chomper's belly.")
	AddQuestStepChat(Quest, 4, "I should bring the hoop to Foomby Slopdigger.", 1, "I have the bent silver hoop. Foomby is waiting for me near the Tagglefoot farm.", 11, FOOMBY)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function AddStep5(Quest)
	UpdateQuestStepDescription(Quest, 4, "I gave Foomby his hoop.")
	UpdateQuestTaskGroupDescription(Quest, 4, "Foomby has his hoop back. The last of his stolen goods, a medallion, was picked up by a halfling at the Granary Hill.")
	AddQuestStepChat(Quest, 5, "I need to speak with Bellendis Tempestcall at the Granary Hill.", 1, "Bellendis Tempestcall picked up Foomby's medallion. She is hiding inside the building on the Granary Hill.", 11, BELLENDIS)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function AddStep6(Quest)
	UpdateQuestStepDescription(Quest, 5, "I spoke with Bellendis Tempestcall.")
	UpdateQuestTaskGroupDescription(Quest, 5, "Bellendis Tempestcall has the medallion, but she fears I am corrupted like the creatures of the Enchanted Lands.")
	AddQuestStepKill(Quest, 6, LAMIA_TEXT, LAMIA_COUNT, 100, LAMIA_GROUP, 611, LAMIA_CHARMER, LAMIA_CARVER, LAMIA_TEMPTRESS, LAMIA_DEATHSINGER, LAMIA_THRASHER)
	AddQuestStepProgressAction(Quest, 6, "LamiaProgress")
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function AddStep7(Quest)
	UpdateQuestStepDescription(Quest, 6, "I slew fifteen lamias in time.")
	AddQuestStepKill(Quest, 7, "I need to slay Baz'Tarog the Corruptor within five minutes.", 1, 100, BAZTAROG_GROUP, 611, BAZTAROG, BAZTAROG_QUEST)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function AddStep8(Quest)
	UpdateQuestStepDescription(Quest, 7, "I slew Baz'Tarog the Corruptor.")
	UpdateQuestTaskGroupDescription(Quest, 6, "I slew fifteen of Baz'Tarog's lamias in time to draw him out.")
	UpdateQuestTaskGroupDescription(Quest, 7, "I proved I am free of the corruption: Baz'Tarog the Corruptor is dead.")
	AddQuestStepChat(Quest, 8, "I should return to Bellendis Tempestcall.", 1, "Bellendis Tempestcall should hand over Foomby's medallion now.", 11, BELLENDIS)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function AddStep9(Quest)
	UpdateQuestStepDescription(Quest, 8, "Bellendis gave me the medallion and a few coins for my trouble.")
	UpdateQuestTaskGroupDescription(Quest, 8, "Bellendis Tempestcall gave me Foomby's medallion.")
	AddQuestStepChat(Quest, 9, "I should bring the medallion to Foomby Slopdigger.", 1, "I have the medallion. Foomby is waiting for me near the Tagglefoot farm.", 11, FOOMBY)
	AddQuestStepCompleteAction(Quest, 9, "QuestComplete")
end

-- Step completion: the journal update, plus anything that happens in the world.

function Step1Complete(Quest, QuestGiver, Player)
	AddStep2(Quest)
end

function Step2Complete(Quest, QuestGiver, Player)
	AddStep3(Quest)
end

function Step3Complete(Quest, QuestGiver, Player)
	AddStep4(Quest)
end

function Step4Complete(Quest, QuestGiver, Player)
	AddStep5(Quest)
end

function Step5Complete(Quest, QuestGiver, Player)
	AddStep6(Quest)
end

function LamiaProgress(Quest, QuestGiver, Player, Progress)
	if GetQuestStepProgress(Player, QUEST, 6) <= 1 then
		SetQuestFlags(Quest, 0)
		SetQuestTimer(Quest, Player, 6, LAMIA_SECONDS, "LamiaTimeout")
		SendMessage(Player, "The first lamia falls. You have twenty minutes to slay fifteen of them.", "yellow")
	end
end

function LamiaTimeout(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	ResetQuestStep(Quest, 6, LAMIA_TEXT, LAMIA_GROUP)
	SetQuestFlags(Quest, FLAG_LAMIAS_RESET)
	SendMessage(Player, "You were too slow: the lamias have regrouped. You must slay fifteen of them within twenty minutes.", "red")
end

function Step6Complete(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	AddStep7(Quest)
	SetQuestTimer(Quest, Player, 7, BAZTAROG_SECONDS, "BazTarogTimeout")

	local zone = GetZone(Player)
	if not AnyAlive(Player, BAZTAROG) and not AnyAlive(Player, BAZTAROG_QUEST) then
		local baztarog = SpawnByLocationID(zone, BAZTAROG_LOCATION)
		if baztarog ~= nil then
			Shout(baztarog, "Who dares slaughter my children? Come, then, and be corrupted!")
		end
	end
	SendMessage(Player, "Baz'Tarog the Corruptor has appeared on the hill above Misty Grove. You have five minutes to slay him.", "yellow")
end

function BazTarogTimeout(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	RemoveQuestStep(Player, Quest, 7)
	UpdateQuestStepDescription(Quest, 6, LAMIA_TEXT)
	SetQuestFlags(Quest, FLAG_LAMIAS_RESET)
	SendMessage(Player, "Baz'Tarog the Corruptor has slipped away. You must slay fifteen more lamias to draw him out again.", "red")
end

function Step7Complete(Quest, QuestGiver, Player)
	SetQuestTimerComplete(Quest, Player)
	AddStep8(Quest)
end

function Step8Complete(Quest, QuestGiver, Player)
	AddStep9(Quest)
	AddCoin(Player, BELLENDIS_COIN)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I gave Foomby his medallion.")
	UpdateQuestTaskGroupDescription(Quest, 9, "Foomby Slopdigger has all of Horguz's baubles back, and he gave me a bag sewn from an evil eye.")
	UpdateQuestDescription(Quest, "I recovered the cracked gold monocle, the bent silver hoop and the medallion that Foomby Slopdigger stole from Horguz and lost in the Enchanted Lands. In return, Foomby gave me a bag sewn from the hide of an evil eye.")
	GiveQuestReward(Quest, Player)
end

function AnyAlive(Spawn, SpawnID)
	local spawns = GetSpawnListBySpawnID(Spawn, SpawnID)
	if spawns == nil then
		return false
	end
	for _, spawn in pairs(spawns) do
		if IsAlive(spawn) then
			return true
		end
	end
	return false
end

-- After a login or a zone change (Client::SetPlayerQuest calls this once the saved progress is back): a stale
-- lamia count goes back to 0, and since quest timers are not saved, the running one starts again in full.
function CurrentStep(Quest, QuestGiver, Player, Step)
	if GetQuestFlags(Quest) == FLAG_LAMIAS_RESET then
		if GetQuestStepProgress(Player, QUEST, 6) > 0 then
			ResetQuestStep(Quest, 6, LAMIA_TEXT, LAMIA_GROUP)
		end
		return
	end
	local current = GetQuestStep(Player, QUEST)
	if current == 6 and GetQuestStepProgress(Player, QUEST, 6) > 0 then
		SetQuestTimer(Quest, Player, 6, LAMIA_SECONDS, "LamiaTimeout")
	elseif current == 7 then
		SetQuestTimer(Quest, Player, 7, BAZTAROG_SECONDS, "BazTarogTimeout")
	end
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		AddStep2(Quest)
	elseif Step == 2 then
		AddStep3(Quest)
	elseif Step == 3 then
		AddStep4(Quest)
	elseif Step == 4 then
		AddStep5(Quest)
	elseif Step == 5 then
		AddStep6(Quest)
	elseif Step == 6 and GetQuestFlags(Quest) ~= FLAG_LAMIAS_RESET then
		AddStep7(Quest)
	elseif Step == 7 then
		AddStep8(Quest)
	elseif Step == 8 then
		AddStep9(Quest)
	end
end
