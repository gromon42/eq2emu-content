--[[
    Script Name    : Spells/Mage/Summoner/Conjuror/Sacrifice.lua
    Script Author  : neatz09
    Script Date    : 2019.10.15 01:10:02
    Script Purpose : 
                   : 
--]]

-- On the conjuror's pet: the pet is stunned for the duration; the conjuror casts GiftID on their group.
function cast(Caster, Target, Pwr, Heal, GiftID)
    AddControlEffect(Target, 4)
    CastSpell(Caster, GiftID, GetSpellTier(), Caster)
end

function remove(Caster, Target)
    RemoveControlEffect(Target, 4)
end
