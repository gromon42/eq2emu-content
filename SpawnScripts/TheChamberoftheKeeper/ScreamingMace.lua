--[[
    Script Name    : SpawnScripts/TheChamberoftheKeeper/ScreamingMace.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : The Screaming Mace (5930007) above the table in The Chamber of the Keeper, last step of
                   : "The Screaming Mace" (9019).
--]]

local THE_SCREAMING_MACE = 9019

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Player, SpellName)
	local step = GetQuestStep(Player, THE_SCREAMING_MACE)

	if step == 12 then
		SendMessage(Player, "As your hand closes around the haft, the mace lets out a terrible scream.", "yellow")
		SetStepComplete(Player, THE_SCREAMING_MACE, 12)
		return
	end

	if HasQuest(Player, THE_SCREAMING_MACE) then
		SendMessage(Player, "A dark power holds the mace in place. The Keeper still guards it.", "white")
		return
	end

	SendMessage(Player, "The mace hangs in the air, screaming softly. It will not move for you.", "white")
end
