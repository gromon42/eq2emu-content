--[[
    Script Name    : Quests/Heritage/haddens_earring.lua
    Script Purpose : Handles the quest, "Hadden's Earring" (classic 2005 Heritage Quest)
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Notes   : Steps 7 and 9 are completed by Kerath McMarrin's spawn script.
                   : Hrath's Journal (item 8185) shows the page that points to the current step.
                   : Reload only rebuilds steps; items and spawns are handled in the StepNComplete functions.

    Zone           : The Thundering Steppes
    Quest Giver    : Kerath McMarrin (2490023)
    Preceded by    : None
    Followed by    : None
--]]

local HaddensEarring = 9004
local MALTUS_EVERLING = 1780296
local HRATH_TVOL = 99002003
local CAPTAIN_KRIEGER = 99002004
local ENRAGED_OCTOPUS = 99002005
local HRATHS_JOURNAL = 8185

local ANTONICA = 12
local COMMONLANDS = 33
local NEKTULOS = 179
local STEPPES = 249

function Init(Quest)
	SetQuestFeatherColor(Quest, 1)
	SetQuestPrereqLevel(Quest, 25)
	SetQuestRewardStatus(Quest, 37200)

	AddQuestStepZoneLoc(Quest, 1, "I need to search the ground floor of the Tower of Vhalen in Antonica.", 15, "Hrath T'vol wrote that he was holed up in a tower near Qeynos where the bells drove him mad. That sounds like the Tower of Vhalen, the bell tower in Antonica.", 11, -1300, 38, 45, ANTONICA)
	AddQuestStepCompleteAction(Quest, 1, "Step1Complete")
end

function Accepted(Quest, QuestGiver, Player)
	if not HasItem(Player, HRATHS_JOURNAL, 1) then
		SummonItem(Player, HRATHS_JOURNAL, 1)
	end
end

function Declined(Quest, QuestGiver, Player)
end

function Deleted(Quest, QuestGiver, Player)
	if HasItem(Player, HRATHS_JOURNAL, 1) then
		RemoveItem(Player, HRATHS_JOURNAL, 1)
	end
end

-- Step builders: add the next step only (used by both StepNComplete and Reload).

function AddStep2(Quest)
	UpdateQuestStepDescription(Quest, 1, "I searched the ground floor of the Tower of Vhalen.")
	UpdateQuestTaskGroupDescription(Quest, 1, "The earring is not in the Tower of Vhalen. The journal says Hrath learned to breathe beneath the water and explored the waters of his homeland's forest.")

	AddQuestStepZoneLoc(Quest, 2, "I need to search the Torrent River in Nektulos Forest.", 20, "Hrath's homeland is Neriak, so his homeland's forest must be Nektulos. The Torrent River runs through the middle of it.", 11, 465, -3, -1289, NEKTULOS, -185, -2, 136, NEKTULOS, -212, -3, -668, NEKTULOS)
	AddQuestStepCompleteAction(Quest, 2, "Step2Complete")
end

function AddStep3(Quest)
	UpdateQuestStepDescription(Quest, 2, "I searched the Torrent River.")
	UpdateQuestTaskGroupDescription(Quest, 2, "Nothing in the Torrent River. The next page tells of bones in the oceans around Freeport, among them the skeleton of a dragon.")

	AddQuestStepZoneLoc(Quest, 3, "I need to search the dragon skeleton on the sea floor north of the Commonlands.", 25, "The waters off the northern coast of the Commonlands, beyond the Fisherman's Dock, hide the bones of a dragon.", 11, -858.43, -198.53, -986.63, COMMONLANDS)
	AddQuestStepCompleteAction(Quest, 3, "Step3Complete")
end

function AddStep4(Quest)
	UpdateQuestStepDescription(Quest, 3, "I searched the dragon skeleton beneath the sea.")
	UpdateQuestTaskGroupDescription(Quest, 3, "The dragon bones held nothing. Hrath then wrote of using the earring to plunder the sunken ships off the coast of Qeynos.")

	AddQuestStepZoneLoc(Quest, 4, "I need to search the sunken ship near the Shrine of the Sirens in the Thundering Steppes.", 20, "A ship lies sunk in the water near the Shrine of the Sirens on the western shore of the Thundering Steppes.", 11, 1647, -44, 128, STEPPES)
	AddQuestStepCompleteAction(Quest, 4, "Step4Complete")
end

function AddStep5(Quest)
	UpdateQuestStepDescription(Quest, 4, "I searched the sunken ship.")
	UpdateQuestTaskGroupDescription(Quest, 4, "The wreck was empty but for an angry octopus. The journal says Lord Everling invited Hrath to dinner, hoping to win his patronage.")

	AddQuestStepKill(Quest, 5, "I need to slay Lord Everling in Nektropos Castle.", 1, 100, "Hrath dined with Lord Maltus Everling in Nektropos Castle. Perhaps the earring stayed with the lord of the castle.", 611, MALTUS_EVERLING)
	AddQuestStepCompleteAction(Quest, 5, "Step5Complete")
end

function AddStep6(Quest)
	UpdateQuestStepDescription(Quest, 5, "I slew Lord Everling.")
	UpdateQuestTaskGroupDescription(Quest, 5, "Lord Everling did not have the earring. The last page says Hrath became an apprentice to the necromancer Varsoon.")

	AddQuestStepKill(Quest, 6, "I need to slay Hrath T'vol in the Ruins of Varsoon.", 1, 100, "Hrath T'vol sought immortality in Varsoon's service. He may still haunt the Workshop of the Sorcerer in the Ruins of Varsoon.", 611, HRATH_TVOL)
	AddQuestStepCompleteAction(Quest, 6, "Step6Complete")
end

function AddStep7(Quest)
	UpdateQuestStepDescription(Quest, 6, "I slew Hrath T'vol.")
	UpdateQuestTaskGroupDescription(Quest, 6, "Hrath T'vol is destroyed, but he did not have the earring.")

	AddQuestStep(Quest, 7, "I need to return to Kerath McMarrin.", 1, 100, "I should tell Kerath McMarrin at the Dead River Docks what I found.", 11)
	AddQuestStepCompleteAction(Quest, 7, "Step7Complete")
end

function AddStep8(Quest)
	UpdateQuestStepDescription(Quest, 7, "I returned to Kerath McMarrin.")
	UpdateQuestTaskGroupDescription(Quest, 7, "Kerath has heard that a gnome sea captain named Krieger wears a fishbone earring.")

	AddQuestStepKill(Quest, 8, "I need to slay Captain Krieger.", 1, 100, "Captain Krieger can be found on the northern shoreline of the bay east of the Fallow Farmlands, in the Thundering Steppes.", 611, CAPTAIN_KRIEGER)
	AddQuestStepCompleteAction(Quest, 8, "Step8Complete")
end

function AddStep9(Quest)
	UpdateQuestStepDescription(Quest, 8, "I slew Captain Krieger and recovered Hadden's earring.")
	UpdateQuestTaskGroupDescription(Quest, 8, "Captain Krieger had Hadden's earring.")

	AddQuestStep(Quest, 9, "I need to return the earring to Kerath McMarrin.", 1, 100, "I should bring Hadden's earring back to Kerath McMarrin at the Dead River Docks.", 2212)
	AddQuestStepCompleteAction(Quest, 9, "QuestComplete")
end

-- Step completion.

function Step1Complete(Quest, QuestGiver, Player)
	SendMessage(Player, "There is no sign of the earring here. A new page of Hrath's Journal catches your eye.", "yellow")
	AddStep2(Quest)
end

function Step2Complete(Quest, QuestGiver, Player)
	SendMessage(Player, "Nothing but mud and weeds. You turn to the next page of Hrath's Journal.", "yellow")
	AddStep3(Quest)
end

function Step3Complete(Quest, QuestGiver, Player)
	SendMessage(Player, "The great bones hold no earring. You turn to the next page of Hrath's Journal.", "yellow")
	AddStep4(Quest)
end

function Step4Complete(Quest, QuestGiver, Player)
	SendMessage(Player, "Something large stirs in the wreck!", "red")
	SpawnEnragedOctopus(Player)
	AddStep5(Quest)
end

function Step5Complete(Quest, QuestGiver, Player)
	AddStep6(Quest)
end

function Step6Complete(Quest, QuestGiver, Player)
	AddStep7(Quest)
end

function Step7Complete(Quest, QuestGiver, Player)
	AddStep8(Quest)
end

function Step8Complete(Quest, QuestGiver, Player)
	AddStep9(Quest)
end

-- The octopus in the wreck is optional: it only spawns if none is already alive nearby.
function SpawnEnragedOctopus(Player)
	local existing = GetSpawn(Player, ENRAGED_OCTOPUS)
	if existing ~= nil and IsAlive(existing) and GetDistance(Player, existing) < 60 then
		return
	end

	local octopus = SpawnMob(GetZone(Player), ENRAGED_OCTOPUS, false, GetX(Player) + 4, GetY(Player), GetZ(Player) + 4, GetHeading(Player))
	if octopus ~= nil then
		Attack(octopus, Player)
	end
end

function QuestComplete(Quest, QuestGiver, Player)
	UpdateQuestStepDescription(Quest, 9, "I returned the earring to Kerath McMarrin.")
	UpdateQuestTaskGroupDescription(Quest, 9, "I returned Hadden's earring to Kerath McMarrin.")

	if HasItem(Player, HRATHS_JOURNAL, 1) then
		RemoveItem(Player, HRATHS_JOURNAL, 1)
	end

	UpdateQuestDescription(Quest, "I followed the journal of the dark elf Hrath T'vol from the Tower of Vhalen to the Ruins of Varsoon, and finally recovered Hadden's earring from Captain Krieger. Kerath McMarrin gave me the earring as thanks.")
	GiveQuestReward(Quest, Player)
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
	elseif Step == 6 then
		AddStep7(Quest)
	elseif Step == 7 then
		AddStep8(Quest)
	elseif Step == 8 then
		AddStep9(Quest)
	end
end
