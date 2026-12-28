--[[
    Script Name    : SpawnScripts/CazicThule1/questbasinofbarakur.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : The Basin of Bara'Kur (widget 280133), step 8 of "The Screaming Mace" (9019).
                   : Gives the Congealed Blood Sphere (5473) when the blood is poured in within the hour.
--]]

local THE_SCREAMING_MACE = 9019
local BLOOD_SPHERE = 5473

function spawn(NPC)
	-- The database row has no command icon, which makes the widget unusable; enable it for this session only.
	SpawnSet(NPC, "show_command_icon", "1")
	SpawnSet(NPC, "name", "Basin of Bara'Kur")
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Player, SpellName)
	if GetQuestStep(Player, THE_SCREAMING_MACE) ~= 8 then
		SendMessage(Player, "The basin is stained with old, dark blood.", "white")
		return
	end

	local quest = GetQuest(Player, THE_SCREAMING_MACE)
	if quest ~= nil and GetQuestFlags(quest) % 2 == 1 then
		SendMessage(Player, "The blood sinks into the basin and nothing happens. The power of the Fountain of Fear has faded from it; you must return to the fountain.", "yellow")
		return
	end

	if not HasItem(Player, BLOOD_SPHERE, 1) then
		SummonItem(Player, BLOOD_SPHERE, 1)
	end
	SendMessage(Player, "You pour the blood and the waters of the Fountain of Fear into the basin. The mixture churns, then congeals into a dark sphere.", "white")
	SetStepComplete(Player, THE_SCREAMING_MACE, 8)
end
