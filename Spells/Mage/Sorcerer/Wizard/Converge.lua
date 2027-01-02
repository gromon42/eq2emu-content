--[[
    Script Name    : Spells/Mage/Sorcerer/Wizard/Converge.lua
    Script Author  : neatz09
    Script Date    : 2019.10.10 10:10:56
    Script Purpose : 
                   : 
--]]

-- Causes 2% Threat to transfer to target when in combat
--     If Fighter
--GetClass(Target) == fighter then AddThreatTransfer
-- When damaged with a melee weapon this spell has a 10% chance to cast Concurrence on target.  
--     Increases power of target by 12
--     Increases power of caster by 12

function cast(Caster, Target, Chance, Pwr, Hate)
local Class = GetArchetypeName(Target)
	if Class == "Fighter" then
		AddThreatTransfer(Caster, Target, Hate)
			end
	AddProc(Target, 16, Chance)
end

-- proc(): Caster is the ally holding the proc, GetSpellCaster() the wizard who cast the buff.
-- Concurrence is instant, so both halves are given here; no sub-spell, so no range to break.
function proc(Caster, Target, Type, Chance, Pwr, Hate)
    if Type ~= 16 then
        return
    end

    local Mage = GetSpellCaster()
    local MageOk = Mage ~= nil and GetID(Mage) ~= GetID(Caster) and IsAlive(Mage)
        and GetZoneID(GetZone(Mage)) == GetZoneID(GetZone(Caster))

    SpellHeal("Power", Pwr, Pwr, Caster)
    if MageOk then
        SpellHeal("Power", Pwr, Pwr, Mage)
    end
end

function remove(Caster, Target)
	RemoveThreatTransfer(Caster)
	RemoveProc(Target)
end