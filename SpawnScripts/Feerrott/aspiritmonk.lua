--[[
    Script Name    : SpawnScripts/Feerrott/aspiritmonk.lua
    Script Purpose : a spirit monk (99003111 level 40, 99003112 level 41, 99003113 level 42) and a Spirit Master
                   : (99003114): Cythan's trial in "The Teachings of Yoru" (9016), step 10. Temporary spawns.
    Script Notes   : Ten fights in a row: three monks of each level, then the Spirit Master. The tenth death
                   : completes step 10 (a plain step, so no kill count is ever put back). Each death calls the
                   : next one; the position in the sequence is kept on Cythan (temp variable yoru_trial_index,
                   : "0" when no trial runs). The chain goes on only while the player's own trial (temp
                   : variable yoru_trial, its deadline) runs.
--]]

local QUEST_ID = 9016
local CYTHAN = 1210149
local CYTHAN_RETURNED = 99003124
local MONK_SEQUENCE = { 99003111, 99003111, 99003111, 99003112, 99003112, 99003112, 99003113, 99003113, 99003113, 99003114 }
local IDLE_DESPAWN_MS = 330000

function spawn(NPC)
	AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
end

function respawn(NPC)
	spawn(NPC)
end

function IdleCheck(NPC)
	if IsInCombat(NPC) then
		AddTimer(NPC, IDLE_DESPAWN_MS, "IdleCheck")
	else
		Despawn(NPC)
	end
end

local function FindCythan(NPC)
	local cythan = GetSpawn(NPC, CYTHAN)
	if cythan == nil then
		cythan = GetSpawn(NPC, CYTHAN_RETURNED)
	end
	return cythan
end

function death(NPC, Spawn)
	local cythan = FindCythan(NPC)
	if cythan == nil then
		return
	end

	local index = tonumber((GetTempVariable(cythan, "yoru_trial_index"))) or 0
	if index <= 0 then
		return
	end

	local target = GetTempVariable(cythan, "yoru_trial_player")
	if target == nil then
		target = Spawn
	end

	-- The trial lives on the player (temp variable yoru_trial, its deadline, set by Cythan and lost when the player
	-- camps or zones, like the quest timer): without it the chain stops and nothing counts.
	local deadline = nil
	if target ~= nil then
		deadline = tonumber((GetTempVariable(target, "yoru_trial")))
	end
	if deadline == nil or deadline <= os.time() then
		SetTempVariable(cythan, "yoru_trial_index", "0")
		return
	end

	if index >= #MONK_SEQUENCE then
		SetTempVariable(cythan, "yoru_trial_index", "0")
		Say(cythan, "Enough! You have proven yourself.")
		if HasQuest(target, QUEST_ID) and GetQuestStep(target, QUEST_ID) == 10 then
			SetStepComplete(target, QUEST_ID, 10)
		end
		return
	end
	SendMessage(target, "Spirit monks defeated: " .. index .. " of " .. #MONK_SEQUENCE .. ".", "yellow")

	index = index + 1
	SetTempVariable(cythan, "yoru_trial_index", tostring(index))
	local monk = SpawnMob(GetZone(cythan), MONK_SEQUENCE[index], false, GetX(cythan) + 3, GetY(cythan), GetZ(cythan) - 6, GetHeading(cythan))
	if monk ~= nil then
		Attack(monk, target)
	end
end
