--[[
    Script Name    : SpawnScripts/Antonica/questheritagefbssalekeg.lua
    Script Purpose : quest_heritage_fbss_ale_keg widgets (120894, 121578) at Frontier Farm: "Fill flask with
                   : Addson's ale" for "The Teachings of Yoru" (9016), step 5
    Script Notes   : Only works while one of Yoru's flasks is running (player temp variable yoru_flask, its
                   : deadline) and still empty. Filling it starts the 15 minute timer to bring it back
                   : (yoru_flask_full). Also at step 6, when Yoru gave a new flask after the first one went flat.
--]]

local QUEST_ID = 9016
local FLASK_SECONDS = 900

function spawn(NPC)
end

function respawn(NPC)
	spawn(NPC)
end

function casted_on(NPC, Spawn, SpellName)
	if SpellName ~= "Fill flask with Addson's ale" then
		return
	end
	local step = 0
	if HasQuest(Spawn, QUEST_ID) then
		step = GetQuestStep(Spawn, QUEST_ID)
	end
	if step ~= 5 and step ~= 6 then
		SendMessage(Spawn, "You have nothing to fill.", "white")
		return
	end

	local deadline = tonumber((GetTempVariable(Spawn, "yoru_flask")))
	if deadline == nil or deadline <= os.time() then
		SendMessage(Spawn, "You need a flask from Yoru the Old first.", "white")
		return
	end
	if GetTempVariable(Spawn, "yoru_flask_full") == "1" then
		SendMessage(Spawn, "Your flask is already full. Bring it to Yoru the Old.", "white")
		return
	end

	-- step 5 the first time; at step 6 this is a new flask after the first one went flat
	if step == 5 then
		SetStepComplete(Spawn, QUEST_ID, 5)
	end
	local quest = GetQuest(Spawn, QUEST_ID)
	if quest ~= nil then
		SetQuestTimer(quest, Spawn, 6, FLASK_SECONDS, "FlaskFailed")
	end
	SetTempVariable(Spawn, "yoru_flask", tostring(os.time() + FLASK_SECONDS))
	SetTempVariable(Spawn, "yoru_flask_full", "1")
	SendMessage(Spawn, "You fill the flask with Addson's ale. Bring it to Yoru the Old within 15 minutes.", "yellow")
end
