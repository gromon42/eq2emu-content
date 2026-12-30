--[[
    Script Name    : Spells/Priest/Shaman/Mystic/RunicArmor.lua
    Script Author  : Jabantiz
    Script Date    : 2013.12.13 06:12:49
    Script Purpose : 
                   : 
--]]

-- Info from spell_display_effects (remove from script when done)
-- VIII and above missing max health portion of script - Neatz09


function cast(Caster, Target, WardValue, MitValue)
    -- Wards group members (AE) against physical damage (one ward for every target of the spell)
    if GetID(Target) == GetID(Caster) then
        AddWard(WardValue, 0, 1)
    end
    -- Increases Mitigation of group members (AE) vs physical damage, if not fighter
    local arch = GetArchetypeName(Target)
    if arch == nil or string.lower(arch) ~= "fighter" then
        AddSpellBonus(Target, 200, MitValue)
    end
end

function remove(Caster, Target)
    RemoveWard()
    RemoveSpellBonus(Target)
end
