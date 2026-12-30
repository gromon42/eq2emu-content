--[[
    Script Name    : SpawnScripts/Stormhold/widgetlightningchest.lua
    Script Author  : neatz09
    Script Date    : 2022.03.14
    Script Purpose : widget_lightning_chest (150186), the chest in Defiled Lord Garinok's room, Stormhold
                   : 2026.12.30 Eternal Pigs: the Lightning Bolt Shaped Key opens it and completes
                   : "A Lightning Bolt Shaped Key" (9314).
--]]

local LightningBoltShapedKey = 9314
local LIGHTNING_KEY = 9024

function spawn(NPC)
end

function casted_on(NPC, Spawn, Message)
	if Message ~= "Open" then
		return
	end

	if HasQuest(Spawn, LightningBoltShapedKey) and GetQuestStep(Spawn, LightningBoltShapedKey) == 1 and HasItem(Spawn, LIGHTNING_KEY, 1) then
		SendMessage(Spawn, "The lightning bolt shaped key slides into the lock and turns. The old chest creaks open.", "yellow")
		SetStepComplete(Spawn, LightningBoltShapedKey, 1)
		return
	end

	SendMessage(Spawn, "The lock holds strong after all these years.", "white")
end
