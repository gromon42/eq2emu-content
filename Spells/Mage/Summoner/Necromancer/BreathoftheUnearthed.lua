--[[
    Script Name    : Spells/Mage/Summoner/Necromancer/BreathoftheUnearthed.lua
    Script Author  : LordPazuzu
    Script Date    : 2024.11.14 02:11:44
    Script Purpose : 
                   : 
--]]

--[[ Info from spell_display_effects (remove from script when done)

*Heals caster for 135
*Inflicts 204 disease damage on targets in Area of Effect

--]]


function cast(Caster, Target, Heal, DmgType, Dmg)
    SpellDamage(Target, DmgType, Dmg)
    local First = GetSpellInitialTarget()
    if First ~= nil and GetID(First) == GetID(Target) then
        SpellHeal("Heal", Heal, Heal, Caster)
    end
end
