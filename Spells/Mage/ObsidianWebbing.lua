--[[
    Script Name    : Spells/Mage/ObsidianWebbing.lua
    Script Author  : LordPazuzu
    Script Date    : 2022.11.20 12:11:18
    Script Purpose : 
                   : 
--]]

function precast(Caster, Target)
    -- Does not affect Epic targets
    if IsEpic(Target) then
        return false, 43
    end

    return true
end

function cast(Caster, Target, DmgType, MinVal, MaxVal)
  if MinVal ~= nil and MaxVal ~= nil then
  local IntBonus = 0 -- stats-scripts: was GetInt(Caster) / 10; the server adds the stat bonus now
  local MinDmg = math.floor(MinVal + IntBonus)
  local MaxDmg = math.floor(MaxVal + IntBonus)
  
    SpellDamage(Target, DmgType, MinDmg, MaxDmg)
    end
        AddControlEffect(Target, 5)
        AddProc(Target, 2, 10.0)

end

function proc(Caster, Target, Type)
    if Type == 2 then
        CancelSpell()
    end
end


function remove(Caster, Target)
    RemoveControlEffect(Target, 5)

end


