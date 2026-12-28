--[[
    Script Name    : Spells/Priest/Cleric/Inquisitor/ResoluteFlagellant.lua
    Script Author  : neatz09
    Script Date    : 2019.10.06 08:10:55
    Script Purpose : 
                   : 
--]]

-- Dispels 42 levels of any hostile effects on group members (AE)
function cast(Caster, Target, Amt)
    -- Amt is the cure level; trauma, arcane, noxious and elemental are detriment types 1-4.
    for det_type = 1, 4 do
        CureByType(1, det_type, "", Amt)
    end
end

-- You cannot cast this spell while under the effects of something that supresses the use of group cures!
