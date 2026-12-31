--[[
    Script Name    : Spells/Priest/Shaman/Mystic/VeliumWinds.lua
    Script Author  : John Adams
    Script Date    : 2013.11.19 09:11:17
    Script Purpose : 
                   : 
--]]

local SLOW = {
    [190183] = 30.2, -- Chilling Wind
    [190186] = 36.2, -- Touch of the Grey
    [190188] = 39.0, -- Ire of the Grey
    [190189] = 40.4, -- Wrath of the Grey
    [190190] = 40.9, -- Velium Winds
    [190191] = 41.3, -- Velium Winds VIII
    [190187] = 41.7  -- Velium Winds IX
}

function cast(Caster, Target, DmgType, MinVal, MaxVal)
    SpellDamage(Target, DmgType, MinVal, MaxVal)
    if Target == nil or not IsAlive(Target) then
        return
    end
    local Spell = GetSpell(5501, 1)
    if Spell ~= nil then
        SetSpellData(Spell, "name", "Touch of the Grey")
        SetSpellData(Spell, "duration1", 100)
        SetSpellData(Spell, "duration2", 100)
        SetSpellDataIndex(Spell, 0, SLOW[GetSpellID()] or 30.2)
        CastCustomSpell(Spell, Caster, Target)
    end
end
