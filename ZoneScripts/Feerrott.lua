--[[
	Script Name		:	ZoneScripts/Feerrott.lua
	Script Purpose	:
	Script Author	:	Neatz09
	Script Date		:	2/24/2019
	Script Notes	:	2026.12.13 Eternal Pigs: Clurg the Bartender rises for "The Stein of Moggok: It Can Be
					:	Rebuilt..." step 6 in both copies of the quest (5975 is the one Rumdum offers; only 5511
					:	was checked, so Clurg never came), and not again while one is still standing.
					:	The seven stable master proximities passed the undefined global `zone` (and a missing
					:	"Leave" callback), so the server ignored them: EQ2Emu_lua_SetLocationProximityFunction
					:	needs a zone. They are left out, which changes nothing in game; StableMasters is kept.
--]]

local TheSteinOfMoggok = 5511
local TheSteinOfMoggokEastFreeport = 5975
local CLURG = 1210294

function init_zone_script(Zone)
    SetLocationProximityFunction(Zone, 30, -9, 698, 10, "ClurgTheBartender", "LeaveLocation")
end

function LeaveLocation(Zone, Player)

end

function StableMasters(Zone, Spawn)
	if IsPlayer(Spawn) and IsOnAutoMount(Spawn) then
		EndAutoMount(Spawn)
	end
end

function OnClurgStep(Player)
	for _, quest in ipairs({ TheSteinOfMoggok, TheSteinOfMoggokEastFreeport }) do
		if HasQuest(Player, quest) and GetQuestStep(Player, quest) == 6 then
			return true
		end
	end
	return false
end

function ClurgIsUp(Player)
	local clurgs = GetSpawnListBySpawnID(Player, CLURG)
	if clurgs == nil then
		return false
	end
	for _, clurg in pairs(clurgs) do
		if IsAlive(clurg) then
			return true
		end
	end
	return false
end

function ClurgTheBartender(Zone, Player)
	if not OnClurgStep(Player) or ClurgIsUp(Player) then
		return
	end
	local ClurgBartender = SpawnMob(Zone, CLURG, false, 30, -9, 698, 349.984)
	if ClurgBartender ~= nil then
		Attack(ClurgBartender, Player)
	end
end

function player_entry(Zone, player)
end

function enter_location(Zone, spawn, grid)
end

function leave_location(Zone, spawn, grid)
end

function dawn(Zone)
end

function dusk(Zone)
end
