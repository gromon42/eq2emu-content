--[[
    Script Name    : ItemScripts/AStrangeGem.lua
    Script Purpose : Item 2885 "a strange gem" (highwaymen, Antonica): examining it offers the repeatable
                     access quest A Strange Gem (5817).
--]]

local A_STRANGE_GEM = 5817

function examined(Item, Player)
	if not HasQuest(Player, A_STRANGE_GEM) then
		OfferQuest(nil, Player, A_STRANGE_GEM)
	end
end
