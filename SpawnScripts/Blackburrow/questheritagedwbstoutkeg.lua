--[[
    Script Name    : SpawnScripts/Blackburrow/questheritagedwbstoutkeg.lua
    Script Author  : Premierio015
    Script Date    : 2023.04.21 08:04:22
    Script Purpose : 
                   : 2026.12.13 Eternal Pigs (heritage-quests 5805-these_boots): the keg's spawn row has
                   : show_command_icon 0, and Widget::HandleUse ignores a widget's command unless the icon is shown,
                   : so "pour some Blackburrow Stout for Hwal" did nothing. spawn() now shows it.
--]]

local TheseBootsWereMadeFor = 5805 -- These Boots Were Made For QUEST ID

function spawn(NPC)
SetRequiredQuest(NPC, TheseBootsWereMadeFor, 8)
-- widgets only run their entity command when the command icon is shown
SpawnSet(NPC, "show_command_icon", "1")
end

function casted_on(NPC, Spawn, Spell)
if Spell == 'pour some Blackburrow Stout for Hwal' then
SetStepComplete(Spawn, TheseBootsWereMadeFor, 8)
  end
end    

function respawn(NPC)
	spawn(NPC)
end