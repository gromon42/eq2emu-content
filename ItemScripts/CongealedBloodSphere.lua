--[[
    Script Name    : ItemScripts/CongealedBloodSphere.lua
    Script Author  : Eternal Pigs
    Script Date    : 2026.12.12
    Script Purpose : Congealed Blood Sphere (5473), given by the Basin of Bara'Kur during "The Screaming Mace" (9019).
                   : Looked into inside the Chamber of the Keeper, it shows which idol awakens the Keeper.
--]]

local CHAMBER_OF_THE_KEEPER = 593

function examined(Item, Player)
	if GetZoneID(GetZone(Player)) ~= CHAMBER_OF_THE_KEEPER then
		SendMessage(Player, "The Blood Sphere can reveal the correct idol of the Keeper. You must look within its depths while standing in the Keeper's chamber.", "white")
		return
	end

	SendMessage(Player, "Deep within the sphere, the image of an idol flares red: the idol nearer the chamber's entrance, not the one closer to the Keeper's table.", "yellow")
end
