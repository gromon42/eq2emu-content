--[[
    Script Name    : Spells/Scout/Bard/Dirge/NoxiousChorus.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.20 04:11:38
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Applies Concentrated Symphony.
	*Increases Mitigation of group members (AE) vs noxious damage by 252
*Increases Mitigation of raid and group members (AE) vs noxious damage by 252

--]]


function cast(Caster, Target, Mit)
    -- Increases Mitigation of group members (AE) vs noxious damage
    AddSpellBonus(Target, 202, Mit)
end

function remove(Caster, Target)
    RemoveSpellBonus(Target)
end
