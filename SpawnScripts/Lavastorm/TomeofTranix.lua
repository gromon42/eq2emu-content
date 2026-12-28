--[[
    Script Name    : SpawnScripts/Lavastorm/TomeofTranix.lua
    Script Author  : Eternal Pigs heritage quests
    Script Date    : 2026.12.12
    Script Purpose : The Tome of Tranix (99007001), library of the Temple of Solusek Ro, next to Tomekeeper Sunto.
                   : Step 40 of "The Lost Legend of Lavastorm" (9015). Written in Krombral.
--]]

local LostLegend = 9015
local KROMBRAL = 25

function spawn(NPC)
end

function respawn(NPC)
end

function casted_on(NPC, Player, Message)
	if Message ~= "inspect" then
		return
	end

	if not HasQuest(Player, LostLegend) or GetQuestStep(Player, LostLegend) ~= 40 then
		SendMessage(Player, "A huge book bound in scorched hide. The pages are covered in heavy giant runes.")
		return
	end

	if not HasLanguage(Player, KROMBRAL) then
		SendMessage(Player, "The Tome of Tranix is written in Krombral, the tongue of the giants. You cannot read a word of it. You will have to learn Krombral first.", "yellow")
		return
	end

	SetStepComplete(Player, LostLegend, 40)
	SendMessage(Player, "You read the Tome of Tranix. It tells of the fall of the fire giant king, and of how his crown was sealed in a chest in the Chamber of the Speaker of Fates, deep within Solusek's Eye, so that no servant of Nagafen would ever wear it.")
end
