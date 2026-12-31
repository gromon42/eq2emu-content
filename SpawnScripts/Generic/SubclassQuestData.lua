--[[
    Script Name    : SpawnScripts/Generic/SubclassQuestData.lua
    Script Purpose : Data for the level 19 subclass quests given the 2006 way: named givers in each city,
                     one short task near the city, then back to the giver.
                     Finishing a quest stores the same choice as the trainer dialog (sub-<id>), and
                     PlayerScripts/global.lua applies it at level 20.
                     Used by SpawnScripts/Generic/SubclassGiver.lua, SpawnScripts/Generic/SubclassChoice.lua
                     and Quests/Hallmark/pigs_subclass_common.lua. Plain data only: no game function runs
                     when this file loads.

                     rewards: the 2005 reward weapon of each quest, where the item is in our database
                     (none found for the Freeport Guardian and Troubadour).
                     Quest ids: 9100 + subclass id in Freeport, 9150 + subclass id in Qeynos.
                     City split from the 2004 manual: Guardian, Berserker, Troubadour, Dirge, Warden, Fury,
                     Wizard and Warlock in both cities, the others in one.
--]]
require "SpawnScripts/Generic/ClassChangeModule"

SUBCLASS_GIVERS = {
    monarvia = {
        name = "Captain Monarvia",
        spawn_id = 9991001,
        city = "Freeport",
        zone = "West Freeport",
        where = "in the Militia House of West Freeport",
        task_zone = "Commonlands",
        count = 1,
        kill_ids = {330085},
        step = "I must kill a Dervish go-between in the Commonlands.",
        step_long = "Captain Monarvia wants me to kill a Dervish go-between, one of the messengers who carry orders between the Dervish camps in the Commonlands.",
        step_done = "I killed a Dervish go-between.",
        quests = {[9103] = 3, [9104] = 4, [9107] = 7, [9110] = 10},
        rewards = {[9104] = 83454, [9107] = 72750, [9110] = 86282},
        greet = "The Militia has no time for idle talk, citizen. Move along.",
        pitch = "You have the look of a fighter who is tired of taking orders from lesser soldiers. The Overlord rewards strength. Tell me what you want to become, and I will see if you have earned it.",
        accept = "The Dervish cutthroats in the Commonlands pass their orders through go-betweens. Find one of these messengers and kill it. Then come back to me.",
        busy = "The Dervish go-between still carries its messages in the Commonlands. Kill it, then come back.",
        back = "You are back. Is the go-between dead?",
        done = "Good. You do what you are told, and you do it well.",
    },
    camtur = {
        name = "Camtur Flograttle",
        spawn_id = 9991002,
        city = "Freeport",
        zone = "North Freeport",
        where = "inside the Academy of Arcane Science in North Freeport",
        task_zone = "Commonlands",
        count = 1,
        kill_ids = {330118},
        step = "I must destroy the strangely stitched zombie near Zarvonn's Tower.",
        step_long = "Camtur Flograttle wants me to destroy the strangely stitched zombie that walks near Zarvonn's Tower, among the tortured souls of the Commonlands.",
        step_done = "I destroyed the strangely stitched zombie.",
        quests = {[9123] = 23, [9124] = 24, [9127] = 27, [9130] = 30},
        rewards = {[9123] = 70027, [9124] = 70026, [9127] = 70024, [9130] = 70025},
        greet = "Hmm? Oh. Yes, yes, the Academy is open to all who serve the Overlord. Do not touch anything.",
        pitch = "Sonius tells me you are ready for your final test. Splendid! The Academy trains four kinds of mages beyond your station. Which one will it be?",
        accept = "Near the old tower of Zarvonn, in the Commonlands, the tortured souls wander. One of them is not a soul at all, but a strangely stitched zombie, sewn together by some fool's magic. Destroy it and come back to me.",
        busy = "The stitched zombie still walks near Zarvonn's Tower. It does not always show itself. Be patient.",
        back = "Back already? Did you destroy the zombie?",
        done = "Splendid, splendid! The Academy is pleased with you.",
    },
    mizzog = {
        name = "Mizzog the Sighted",
        spawn_id = 1440006,
        city = "Freeport",
        zone = "North Freeport",
        where = "by Torlig's Herbs and Potions in North Freeport",
        task_zone = "WailingCaves",
        count = 3,
        kill_ids = {2580033, 2580034, 2580015},
        step = "I must defeat three of the Shin`Ree in the Wailing Caves.",
        step_long = "Mizzog the Sighted wants me to defeat three of the Shin`Ree in the Wailing Caves: their aggressors, their spirits or their spiritists.",
        step_done = "I defeated three of the Shin`Ree.",
        quests = {[9114] = 14, [9116] = 16, [9117] = 17, [9120] = 20},
        rewards = {[9114] = 88966, [9116] = 89003, [9117] = 88950, [9120] = 88938},
        pitch = "Can you hear them? Mizzog hears them. The spirits say you are ready to choose. Tell Mizzog which path the spirits should show you.",
        accept = "The Shin`Ree in the Wailing Caves call to the spirits too, but the spirits do not answer them. Mizzog wants three of them silenced: the aggressors, the spirits or the spiritists. Then come back to Mizzog.",
        busy = "The Shin`Ree still call in the Wailing Caves. Silence three of them.",
        back = "Mizzog hears the Shin`Ree no more. You have done it?",
        done = "Yes. The spirits are quiet. They will remember you.",
    },
    mitsya = {
        name = "Emissary Mitsya",
        spawn_id = 9991003,
        city = "Freeport",
        zone = "East Freeport",
        where = "upstairs in the Seafarer's Roost in East Freeport",
        task_zone = "Commonlands",
        count = 1,
        kill_ids = {330126},
        step = "I must intercept an orc runner in the Commonlands.",
        step_long = "Emissary Mitsya wants me to intercept one of the orc runners who carry messages through the Commonlands.",
        step_done = "I intercepted an orc runner.",
        quests = {[9134] = 34, [9136] = 36, [9137] = 37, [9140] = 40},
        rewards = {[9134] = 72647, [9137] = 75510, [9140] = 70874},
        greet = "I am waiting for someone, and it is not you.",
        pitch = "You have quick hands and a quiet step. I have work for someone like you, and the work leads somewhere. Tell me which path you want.",
        accept = "Orc runners carry messages through the Commonlands. I want one of those messages. Find a runner, stop it for good, and come back to me.",
        busy = "The orc runners still carry their messages through the Commonlands. Stop one of them.",
        back = "Well? Did you catch a runner?",
        done = "Nicely done. Nobody saw a thing, I trust.",
    },
    delacar = {
        name = "Delacar Mithanson",
        spawn_id = 9991004,
        city = "Qeynos",
        zone = "North Qeynos",
        where = "on the palace steps of North Qeynos",
        task_zone = "Blackburrow",
        count = 25,
        kill_ids = {170095, 170022, 170032, 170044, 170097},
        step = "I must defeat 25 Sabertooth gnolls in Blackburrow.",
        step_long = "Delacar Mithanson wants me to defeat 25 Sabertooth gnolls in Blackburrow to prove I can defend Qeynos.",
        step_done = "I defeated 25 Sabertooth gnolls.",
        quests = {[9153] = 3, [9154] = 4, [9159] = 9},
        rewards = {[9153] = 75404, [9154] = 75403, [9159] = 75405},
        greet = "The call to arms affects us all. Will you be ready when Qeynos needs you?",
        pitch = "The call to arms affects us all, and I can see you have answered it. Qeynos needs more than soldiers. Tell me which path you would walk.",
        accept = "The Sabertooth gnolls of Blackburrow raid our lands every day. Go into Blackburrow and defeat 25 of them. Then come back to me.",
        busy = "The gnolls of Blackburrow still threaten Qeynos. Defeat 25 of them.",
        back = "You have returned from Blackburrow. Are 25 gnolls defeated?",
        done = "Well fought. Qeynos is safer for it.",
    },
    makoto = {
        name = "Sensei Makoto Shoda",
        spawn_id = 9991005,
        city = "Qeynos",
        zone = "The Elddar Grove",
        where = "at the dojo in the Elddar Grove",
        task_zone = "Blackburrow",
        count = 25,
        kill_ids = {170044, 170097, 170042, 170099, 170003},
        step = "I must defeat 25 of the strongest Sabertooth gnolls in Blackburrow.",
        step_long = "Sensei Makoto Shoda wants me to defeat 25 of the strongest Sabertooth gnolls in Blackburrow: their commanders, tacticians, oracles, chanters and brewery guards.",
        step_done = "I defeated 25 of the strongest Sabertooth gnolls.",
        quests = {[9156] = 6},
        rewards = {[9156] = 84119},
        greet = "Breathe. Be still. Then you may speak.",
        pitch = "Your body is ready. Is your mind? The way of the Monk asks for both.",
        accept = "Discipline is shown against a worthy foe. Go into Blackburrow and defeat 25 of the strongest gnolls there: commanders, tacticians, oracles, chanters or the guards of their brewery. Then return to me.",
        busy = "Defeat 25 of the strongest gnolls of Blackburrow. Return when it is done.",
        back = "You have returned. Is it done?",
        done = "You fought with a calm mind. That is the beginning.",
    },
    aurora = {
        name = "Aurora Elianas",
        spawn_id = 84800015,
        city = "Qeynos",
        zone = "North Qeynos",
        where = "at the Temple of Life in North Qeynos",
        task_zone = "Vermin's Snye",
        count = 3,
        kill_ids = {2000016, 2000019, 2000017, 8480019, 8480020, 8480021},
        step = "I must defeat three Bloodsabers in Vermin's Snye.",
        step_long = "Aurora Elianas wants me to defeat three of the Bloodsaber cultists hiding in Vermin's Snye, under Qeynos: their adepts, proficients or specialists.",
        step_done = "I defeated three Bloodsabers.",
        quests = {[9163] = 13, [9166] = 16, [9167] = 17, [9169] = 19},
        rewards = {[9163] = 70888, [9166] = 70887, [9167] = 70890, [9169] = 70889},
        greet = "Though the deities have left, it is the faith we hold in our hearts that keeps Qeynos strong.",
        pitch = "Though the deities have left, your faith has held. You are ready to choose how you will serve. Which path calls to you?",
        accept = "The Bloodsabers, servants of Bertoxxulous, hide in Vermin's Snye beneath our city. Defeat three of them: an adept, a proficient or a specialist. Then return to me.",
        busy = "The Bloodsabers still hide in Vermin's Snye. Defeat three of them.",
        back = "You have returned from the Snye. Are the Bloodsabers defeated?",
        done = "Bless you. Qeynos is cleaner for your work.",
    },
    telamina = {
        name = "Telamina Garendell",
        spawn_id = 2310384,
        city = "Qeynos",
        zone = "South Qeynos",
        where = "in the Mage Tower of South Qeynos",
        task_zone = "Blackburrow",
        count = 3,
        kill_ids = {170019, 170099, 170042},
        step = "I must take stones from three Sabertooth spellcasters in Blackburrow.",
        step_long = "Telamina Garendell wants the shamanistic stones carried by the Sabertooth diviners, chanters and oracles of Blackburrow. I must defeat three of them.",
        step_done = "I took the stones from three Sabertooth spellcasters.",
        quests = {[9173] = 23, [9174] = 24, [9176] = 26, [9179] = 29},
        rewards = {[9173] = 88889, [9174] = 88888, [9176] = 88886, [9179] = 88887},
        greet = "Magical aptitude is achieved only through rigorous training and testing. One is not granted magical power through talent alone.",
        pitch = "You've a strong aptitude for the magical arts, do you not? I can see it in your aura as plainly as I see your face. You must determine your fate before you begin this path. Which will it be?",
        accept = "First, you must prove to me that you can handle yourself on the battlefield. The gnolls of Blackburrow carry shamanistic stones. Defeat three of their diviners, chanters or oracles and bring me their stones.",
        busy = "Return to me only when you have the stones of which I spoke. Beware, for the gnolls guard them with their very lives.",
        back = "So, you return. Did you bring me the stones I requested?",
        done = "Well done, indeed! Only one who has worked hard to achieve their station could delve as deeply into Blackburrow as you delved.",
    },
    arrel = {
        name = "Arrel Silvertongue",
        spawn_id = 2210092,
        city = "Qeynos",
        zone = "Qeynos Harbor",
        where = "on the docks of Qeynos Harbor",
        task_zone = "Blackburrow",
        count = 3,
        kill_ids = {170003},
        step = "I must defeat three Sabertooth brewery guards in Blackburrow.",
        step_long = "Arrel Silvertongue wants me to sneak into the Blackburrow brewery and defeat three of the Sabertooth guards watching it.",
        step_done = "I defeated three Sabertooth brewery guards.",
        quests = {[9183] = 33, [9186] = 36, [9187] = 37, [9189] = 39},
        rewards = {[9183] = 70840, [9186] = 70842, [9187] = 70841, [9189] = 40177},
        pitch = "Hail nothing! Don't speak that foolishness to me! I can tell there is more to you than just adventuring. Ready to put your skills to a real test? Tell me which path you want.",
        accept = "Someone is passing secrets to the gnolls, and I think it happens at their brewery in Blackburrow. Get in there and take out three of the brewery guards. Then come back and tell me what you saw.",
        busy = "The Blackburrow brewery, three of its guards. Off you go.",
        back = "There you are! Did you get into the brewery?",
        done = "Ha! I knew you had it in you.",
    },
}

-- Quest id -> {id = subclass id, giver = key in SUBCLASS_GIVERS}
SUBCLASS_QUESTS = {}
for key, giver in pairs(SUBCLASS_GIVERS) do
    for quest_id, sub in pairs(giver.quests) do
        SUBCLASS_QUESTS[quest_id] = {id = sub, giver = key}
    end
end

--- Returns "a Name" or "an Name".
function SubclassWithArticle(name)
    if string.find(name, "^[AEIOU]") then
        return "an " .. name
    end

    return "a " .. name
end

--- Returns the givers that test the given level 10 class, the givers of the NPC's city first.
--- Each entry is {giver = <SUBCLASS_GIVERS entry>, subs = {subclass ids, ascending}}.
function SubclassGiversForClass(class_id, city)
    local found = {}
    for _, giver in pairs(SUBCLASS_GIVERS) do
        local subs = {}
        for _, sub in pairs(giver.quests) do
            if SUBCLASS_PARENT[sub] == class_id then
                table.insert(subs, sub)
            end
        end

        if #subs > 0 then
            table.sort(subs)
            table.insert(found, {giver = giver, subs = subs})
        end
    end

    table.sort(found, function(a, b)
        if (a.giver.city == city) ~= (b.giver.city == city) then
            return a.giver.city == city
        end

        return a.giver.name < b.giver.name
    end)

    return found
end
