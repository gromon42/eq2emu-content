-- promotion_subset_router.lua
-- Call with: PromoteByKeyStrict(Player, "fp-22") or PromoteByKeyStrict(Player, "qy-28"), etc.

local PROMOTE_MAP = {
  -- Freeport (first two)
  ["fp-22"] = "PromoteToSorcerer",   -- 22
  ["fp-28"] = "PromoteToSummoner",   -- 28

  -- using qeynos as temp freeport holders (seem to be identical in requirements, unless we want to set something specific Qeynos/FP on the Player)
  ["fp-35"] = "PromoteToBardQ",      -- 35
  ["fp-5"]  = "PromoteToBrawlerQ",   -- 5
  ["fp-12"] = "PromoteToClericQ",    -- 12
  ["fp-8"]  = "PromoteToCrusaderQ",  -- 8
  ["fp-15"] = "PromoteToDruidQ",     -- 15
  ["fp-25"] = "PromoteToEnchanterQ", -- 25
  ["fp-38"] = "PromoteToPredatorQ",  -- 38
  ["fp-32"] = "PromoteToRogueQ",     -- 32
  ["fp-18"] = "PromoteToShamanQ",    -- 18
  ["fp-2"]  = "PromoteToWarriorQ",   -- 2
  -- temp freeport placeholders
  
  -- Qeynos (rest)
  ["qy-35"] = "PromoteToBardQ",      -- 35
  ["qy-5"]  = "PromoteToBrawlerQ",   -- 5
  ["qy-12"] = "PromoteToClericQ",    -- 12
  ["qy-8"]  = "PromoteToCrusaderQ",  -- 8
  ["qy-15"] = "PromoteToDruidQ",     -- 15
  ["qy-25"] = "PromoteToEnchanterQ", -- 25
  ["qy-38"] = "PromoteToPredatorQ",  -- 38
  ["qy-32"] = "PromoteToRogueQ",     -- 32
  ["qy-18"] = "PromoteToShamanQ",    -- 18
  ["qy-22"] = "PromoteToSorcererQ",  -- 22
  ["qy-28"] = "PromoteToSummonerQ",  -- 28
  ["qy-2"]  = "PromoteToWarriorQ",   -- 2
}

-- Strict dispatcher for your subset
function PromoteByKeyStrict(Player, key)
  local fname = PROMOTE_MAP[key]
  if not fname then
    return false, "Unsupported promotion key '"..tostring(key).."'."
  end
  local fn = _G[fname]
  if type(fn) ~= "function" then
    return false, "Missing promotion function '"..fname.."'."
  end
  fn(Player)
  SetInfoStructString(Player, "refresh_advspells", "true")
  return true
end

-- Optional: enumerate supported keys (useful for debugging/UI)
function ListSupportedPromotionKeys()
  local keys = {}
  for k,_ in pairs(PROMOTE_MAP) do table.insert(keys, k) end
  table.sort(keys)
  return keys
end

-- PromoteByKeyStrict(Player, "fp-22") → PromoteToSorcerer(Player)
-- PromoteByKeyStrict(Player, "qy-28") → PromoteToSummonerQ(Player)
-- ListSupportedPromotionKeys() → returns the full set you can expose in UI or logs.


------------------------------
-- Freeport Classes
------------------------------


function PromoteToSorcerer(Player)
    SetAdventureClass(Player,22)  -- Sorcerer (Freeport)
    SendMessage(Player, "Congratulations! You are a Sorcerer.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Sorcerer.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end




-- extracted promotion logic (Freeport Summoner)
function PromoteToSummoner(Player)
    SetAdventureClass(Player,28)
    SendMessage(Player, "Congratulations! You are a Summoner.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Summoner.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end





------------------------------
-- Qeynos Classes
------------------------------

function PromoteToBardQ(Player)
    SetAdventureClass(Player,35)
    SendMessage(Player, "Congratulations! You are a Bard.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Bard.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end

function PromoteToBrawlerQ(Player)
    SetAdventureClass(Player,5)  -- (preserved from your script)
    SendMessage(Player, "Congratulations! You are a Brawler.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Brawler.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)

    RemoveSpellBookEntry(Player, 2550401)
end




function PromoteToClericQ(Player)
    SetAdventureClass(Player,12)
    SendMessage(Player, "Congratulations! You are a Cleric.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Cleric.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end


function PromoteToCrusaderQ(Player)
    SetAdventureClass(Player,8)
    SendMessage(Player, "Congratulations! You are a Crusader.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Crusader.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end


-- extracted Qeynos Druid promotion logic
function PromoteToDruidQ(Player)
    SetAdventureClass(Player,15)
    SendMessage(Player, "Congratulations! You are a Druid.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Druid.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end

-- extracted promotion logic (Qeynos Enchanter)
function PromoteToEnchanterQ(Player)
    SetAdventureClass(Player,25)
    SendMessage(Player, "Congratulations! You are an Enchanter.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are an Enchanter.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end

-- extracted Qeynos Predator promotion logic
function PromoteToPredatorQ(Player)
    SetAdventureClass(Player,38)
    SendMessage(Player, "Congratulations! You are a Predator.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Predator.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end


-- extracted Qeynos Rogue promotion logic
function PromoteToRogueQ(Player)
    SetAdventureClass(Player,32)
    SendMessage(Player, "Congratulations! You are a Rogue.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Rogue.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end


-- extracted Qeynos Shaman promotion logic
function PromoteToShamanQ(Player)
    SetAdventureClass(Player,18)
    SendMessage(Player, "Congratulations! You are a Shaman.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Shaman.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end

-- extracted promotion logic (Qeynos Sorcerer)
function PromoteToSorcererQ(Player)
    SetAdventureClass(Player,22)
    SendMessage(Player, "Congratulations! You are a Sorcerer.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Sorcerer.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end


-- extracted promotion logic (Qeynos Summoner)
function PromoteToSummonerQ(Player)
    SetAdventureClass(Player,28)
    SendMessage(Player, "Congratulations! You are a Summoner.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Summoner.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end

-- extracted promotion logic (Qeynos Warrior)
function PromoteToWarriorQ(Player)
    SetAdventureClass(Player,2)
    SendMessage(Player, "Congratulations! You are a Warrior.","yellow")
    SendPopUpMessage(Player, "Congratulations! You are a Warrior.",250,250,200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end


------------------------------
-- Helpers
------------------------------

function EnsureSkills(Player, skills)
    for _, s in ipairs(skills) do
        if not HasSkill(Player, s.id) then
            AddSkill(Player, s.id, s.min, s.max)
            if s.message ~= nil then
                SendMessage(Player, s.message)
            end
        end
    end
end

function RemoveSkills(Player, skill_ids)
    for _, id in ipairs(skill_ids) do
        if HasSkill(Player, id) then
            RemoveSkill(Player, id)
        end
    end
end


------------------------------
-- Subclasses at level 20 (Eternal Pigs)
-- The level 19 choice (SpawnScripts/Generic/SubclassChoice.lua) stores "sub-<class id>";
-- the class change adds the subclass starting skills in the server.
------------------------------

SUBCLASS_PARENT = {
    [3] = 2, [4] = 2, [6] = 5, [7] = 5, [9] = 8, [10] = 8,
    [13] = 12, [14] = 12, [16] = 15, [17] = 15, [19] = 18, [20] = 18,
    [23] = 22, [24] = 22, [26] = 25, [27] = 25, [29] = 28, [30] = 28,
    [33] = 32, [34] = 32, [36] = 35, [37] = 35, [39] = 38, [40] = 38,
}

SUBCLASS_NAMES = {
    [3] = "Guardian", [4] = "Berserker", [6] = "Monk", [7] = "Bruiser",
    [9] = "Shadowknight", [10] = "Paladin", [13] = "Templar", [14] = "Inquisitor",
    [16] = "Warden", [17] = "Fury", [19] = "Mystic", [20] = "Defiler",
    [23] = "Wizard", [24] = "Warlock", [26] = "Illusionist", [27] = "Coercer",
    [29] = "Conjuror", [30] = "Necromancer", [33] = "Swashbuckler", [34] = "Brigand",
    [36] = "Troubadour", [37] = "Dirge", [39] = "Ranger", [40] = "Assassin",
}

function PromoteToSubclass(Player, class_id)
    if SUBCLASS_PARENT[class_id] ~= GetClass(Player) then
        return
    end

    local name = SUBCLASS_NAMES[class_id]
    local article = string.find(name, "^[AEIOU]") and "an " or "a "
    SetAdventureClass(Player, class_id)
    SendMessage(Player, "Congratulations! You are " .. article .. name .. ".", "yellow")
    SendPopUpMessage(Player, "Congratulations! You are " .. article .. name .. ".", 250, 250, 200)
    ApplySpellVisual(Player, 324)
    PlaySound(Player, "sounds/test/endquest.wav", GetX(Player), GetY(Player), GetZ(Player), Player)
end

for class_id, _ in pairs(SUBCLASS_PARENT) do
    local fname = "PromoteToSubclass" .. class_id
    _G[fname] = function(Player)
        PromoteToSubclass(Player, class_id)
    end
    PROMOTE_MAP["sub-" .. class_id] = fname
end
