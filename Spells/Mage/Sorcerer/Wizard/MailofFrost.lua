--[[
    Script Name    : Spells/Mage/Sorcerer/Wizard/MailofFrost.lua
    Script Author  : John Adams
    Script Date    : 2013.08.11 07:08:56
    Script Purpose : 
                   : 
--]]

-- Self, until cancelled: the first hit taken that leaves the caster at 30 % health or less makes them cast
-- SubID on themselves (once per cast).
local function UsedKey()
    return "pigs_lowhp_" .. GetSpellID()
end

function cast(Caster, Target, SubID)
    SetTempVariable(Caster, UsedKey(), "0")
    AddProc(Caster, 15, 100)
end

function proc(Caster, Target, Type, SubID)
    if Type ~= 15 or not IsAlive(Caster) or GetTempVariable(Caster, UsedKey()) == "1" then
        return
    end
    if GetHP(Caster) * 100 <= GetMaxHP(Caster) * 30 then
        SetTempVariable(Caster, UsedKey(), "1")
        CastSpell(Caster, SubID, GetSpellTier(), Caster)
    end
end

function remove(Caster, Target)
    RemoveProc(Caster)
end
