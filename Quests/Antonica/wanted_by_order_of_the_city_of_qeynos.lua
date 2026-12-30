--[[
    Script Name    : Quests/Antonica/wanted_by_order_of_the_city_of_qeynos.lua
    Script Purpose : Wanted by Order of the City of Qeynos (5836), level 18, Antonica.
                     Started by inspecting a wanted poster (spawn 121735, SpawnScripts/Antonica/wantedposter.lua).
                     2006: kill 15 of the wanted creatures, the bounty is paid on completion.
                     The Darkpaw soldiers of the poster list are not placed in our Antonica: highwaymen,
                     risen protectors and Sabertooth battlers count.
--]]

local HIGHWAYMEN = { 120161, 120162, 120171, 121858 }
local RISEN_PROTECTOR = 120449
local SABERTOOTH_BATTLER = 120184

function Init(Quest)
	AddQuestStepKill(Quest, 1, "I need to slay fifteen of the creatures named on the wanted poster.", 15, 100,
		"The City of Qeynos wants the highwaymen, risen protectors and Sabertooth battlers of Antonica destroyed.", 104,
		HIGHWAYMEN[1], HIGHWAYMEN[2], HIGHWAYMEN[3], HIGHWAYMEN[4], RISEN_PROTECTOR, SABERTOOTH_BATTLER)
	AddQuestStepCompleteAction(Quest, 1, "QuestComplete")
end

function Accepted(Quest, QuestGiver, Player)
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 1, "I have slain fifteen of the wanted creatures.")
	UpdateQuestTaskGroupDescription(Quest, 1, "I have done my duty to the City of Qeynos.")

	UpdateQuestDescription(Quest, "I answered a wanted poster and destroyed fifteen of the creatures troubling Antonica. The City of Qeynos has paid the bounty.")
	GiveQuestReward(Quest, Player)
end

function Reload(Quest, QuestGiver, Player, Step)
	if Step == 1 then
		QuestComplete(Quest, QuestGiver, Player)
	end
end
