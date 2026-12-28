--[[
    Script Name    : SpawnScripts/ChamberofImmortality/VarsoontheUndying.lua
    Script Purpose : Varsoon the Undying (2570000), Chamber of Immortality
    Script Notes   : The database has him unattackable with no faction, so nobody could ever kill him. In 2005
                   : he was a killable ^^^ heroic named (Heritage Quests "A Strange Black Rock" and "Stiletto's
                   : Orders Intercepted"). This makes him attackable and hostile when he spawns; his level,
                   : difficulty, loot and respawn are untouched.
--]]

function spawn(NPC)
	SpawnSet(NPC, "faction", 1)
	SpawnSet(NPC, "attackable", 1)
	SpawnSet(NPC, "show_level", 1)
	SpawnSet(NPC, "command_primary", 11)
end

function respawn(NPC)
	spawn(NPC)
end
