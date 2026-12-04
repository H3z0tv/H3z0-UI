-- Generated from Polestar 0.4.4.2 (https://github.com/fitzforge/polestar), GPL-3.0: route order, steps, tips, quest IDs, NPCs and
-- coordinates (its data folders' notices: EG Link CC BY 4.0, CMaNGOS, VMaNGOS/pfQuest, ForeverTDB, QuestieDB and the game's tables).
-- Converted to Pathfinder's guide format. Do not edit by hand: convert the next Polestar release again.

local J = H3z0UI_SB.Journey

J:RegisterText([==[
#guide|id=CS_CLASS_DRUID_AQUATIC_FORM|title=Aquatic Form|bracket=10-20|faction=Both|levels=16-22|zone=Moonglade|confidence=external|source=polestar|classes=DRUID
level|16|factionOnly=Alliance|race=NightElf,Skyborne|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave. Skyborne: cast Teleport: Moonglade and take Silva Fil'naveth's flight from the middle of Nighthaven (she flies druids to Rut'theran Village, no flight path needed), then the portal up.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|factionOnly=Alliance|race=NightElf,Skyborne
level|16|factionOnly=Alliance|race=NightElf,Skyborne|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave. Skyborne: cast Teleport: Moonglade and take Silva Fil'naveth's flight from the middle of Nighthaven (she flies druids to Rut'theran Village, no flight path needed), then the portal up.
accept|A Lesson to Learn|qid=26|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|factionOnly=Alliance|race=NightElf,Skyborne
turnin|A Lesson to Learn|qid=26|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Alliance|race=NightElf,Skyborne|note=Cast Teleport: Moonglade to get here: Dendrite Starblaze stands upstairs in the building beside where you land. Trial of the Lake runs on a 30-minute timer: once you accept it, no teleport or Hearthstone until Tajarri has it. Six Bauble Containers (vases) lie in narrow hollows deep on the floor of Lake Elune'ara below Nighthaven, often near the bubbling fissures (the Bubbly Fissure in the middle of the lake refills your breath); each comes back three minutes after it is opened, and other druids take them too. Check the Shrine Bauble is in your bags before you surface: it fades five minutes after you loot it. Swim it straight to the Shrine of Remulos on the north-west shore, use it inside the shrine grounds and speak to Tajarri by the tree.
accept|Trial of the Lake|qid=29|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=NightElf,Skyborne
note|Collect Shrine Bauble from Bauble Container: Shrine Bauble, from a Bauble Container in the lake|map=Moonglade|mapid=1450|x=54.7|y=46.5|era=1|factionOnly=Alliance|race=NightElf,Skyborne
note|Use Shrine Bauble: At the Shrine of Remulos|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|factionOnly=Alliance|race=NightElf,Skyborne
complete|Trial of the Lake|qid=29|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|note=Shrine Of Remulos|factionOnly=Alliance|race=NightElf,Skyborne
turnin|Trial of the Lake|qid=29|npc=Tajarri|map=Moonglade|mapid=1450|x=36.3|y=40.1|factionOnly=Alliance|race=NightElf,Skyborne
accept|Trial of the Sea Lion|qid=272|npc=Tajarri|map=Moonglade|mapid=1450|x=36.3|y=40.1|factionOnly=Alliance|race=NightElf,Skyborne
fly|Auberdine|factionOnly=Alliance|race=NightElf,Skyborne|note=Fly from Nighthaven to Auberdine. The Strange Lockbox lies far out on the sea floor off the north coast, between tall rocks west of where the Cliffspring River reaches the sea: it cannot be seen from the east side of the rocks. Watch your breath and the Darkshore Threshers; fight above water.
note|Collect Half Pendant of Aquatic Agility from Strange Lockbox: Half Pendant of Aquatic Agility, from the Strange Lockbox|map=Darkshore|mapid=1439|x=48.8|y=11.3|era=1|factionOnly=Alliance|race=NightElf,Skyborne
fly|Sentinel Hill|factionOnly=Alliance|race=NightElf,Skyborne|note=Take the boat from Auberdine to Stormwind and fly to Sentinel Hill. Head west to the coast: the Strange Lockbox lies far out on the sea floor beside a bubbling fissure (air), west of a sunken anchor. Sharks roam here; do not swim on past the wreck beyond it, the deep water brings fatigue.
note|Collect Half Pendant of Aquatic Endurance from Strange Lockbox: Half Pendant of Aquatic Endurance, from the Strange Lockbox|map=Westfall|mapid=1436|x=17.9|y=33|era=1|factionOnly=Alliance|race=NightElf,Skyborne
complete|Trial of the Sea Lion|qid=272|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|note=Teleport: Moonglade also works inside Moonglade and lands by Dendrite Starblaze, who is upstairs in his building, and the arrow cannot tell the floors apart. Silva Fil'naveth, in the middle of Nighthaven, flies druids straight to Rut'theran Village. Use Half Pendant of Aquatic Agility; Collect Pendant of the Sea Lion from Shrine Of Remulos: Pendant of the Sea Lion: join the halves at the shrine|factionOnly=Alliance|race=NightElf,Skyborne
turnin|Trial of the Sea Lion|qid=272|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|factionOnly=Alliance|race=NightElf,Skyborne
accept|Aquatic Form|qid=5061|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|factionOnly=Alliance|race=NightElf,Skyborne
fly|Rut'theran Village|factionOnly=Alliance|race=NightElf,Skyborne
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|factionOnly=Alliance|race=NightElf,Skyborne|note=Take the portal up to Mathrengyl Bearwalker in the Cenarion Enclave. Aquatic Form: swim fast and breathe underwater.
turnin|Aquatic Form|qid=5061|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Take the portal up to Mathrengyl Bearwalker in the Cenarion Enclave. Aquatic Form: swim fast and breathe underwater. Mathrengyl Bearwalker: Aquatic Form|factionOnly=Alliance|race=NightElf,Skyborne
level|16|factionOnly=Horde|race=Tauren,Skyborne|note=Turak Runetotem stands in the druids' hut on Elder Rise.
accept|A Lesson to Learn|qid=27|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|factionOnly=Horde|race=Tauren,Skyborne
turnin|A Lesson to Learn|qid=27|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Horde|race=Tauren,Skyborne|note=Cast Teleport: Moonglade to get here: Dendrite Starblaze stands upstairs in the building beside where you land. Trial of the Lake runs on a 30-minute timer: once you accept it, no teleport or Hearthstone until Tajarri has it. Six Bauble Containers (vases) lie in narrow hollows deep on the floor of Lake Elune'ara below Nighthaven, often near the bubbling fissures (the Bubbly Fissure in the middle of the lake refills your breath); each comes back three minutes after it is opened, and other druids take them too. Check the Shrine Bauble is in your bags before you surface: it fades five minutes after you loot it. Swim it straight to the Shrine of Remulos on the north-west shore, use it inside the shrine grounds and speak to Tajarri by the tree.
accept|Trial of the Lake|qid=28|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Horde|race=Tauren,Skyborne
note|Collect Shrine Bauble from Bauble Container: Shrine Bauble, from a Bauble Container in the lake|map=Moonglade|mapid=1450|x=54.7|y=46.5|era=1|factionOnly=Horde|race=Tauren,Skyborne
note|Use Shrine Bauble: At the Shrine of Remulos|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|factionOnly=Horde|race=Tauren,Skyborne
complete|Trial of the Lake|qid=28|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|note=Shrine Of Remulos|factionOnly=Horde|race=Tauren,Skyborne
turnin|Trial of the Lake|qid=28|npc=Tajarri|map=Moonglade|mapid=1450|x=36.3|y=40.1|factionOnly=Horde|race=Tauren,Skyborne
accept|Trial of the Sea Lion|qid=30|npc=Tajarri|map=Moonglade|mapid=1450|x=36.3|y=40.1|factionOnly=Horde|race=Tauren,Skyborne
fly|Thunder Bluff|factionOnly=Horde|race=Tauren,Skyborne|note=Take Bunthen Plainswind's flight to Thunder Bluff and fly on to Orgrimmar. The Strange Lockbox lies underwater in the Sludge Fen pond, a short walk out of Orgrimmar's west gate, in front of a wooden wall. The Venture Co. there are quick to join a fight: come in from the west to avoid most of them.
fly|Orgrimmar|factionOnly=Horde|race=Tauren,Skyborne
note|Collect Half Pendant of Aquatic Agility from Strange Lockbox: Half Pendant of Aquatic Agility, from the Strange Lockbox|map=Barrens|mapid=1413|x=56.7|y=8.3|era=1|factionOnly=Horde|race=Tauren,Skyborne
goto|Zeppelin to Undercity|map=Durotar|mapid=1411|x=50.8|y=13.5|era=1|radius=30|factionOnly=Horde|race=Tauren,Skyborne|note=Back through Orgrimmar to the zeppelin towers outside its main gate: the zeppelin to the Undercity lands in Tirisfal Glades, and Silverpine Forest is south of the Undercity.
note|Collect Half Pendant of Aquatic Endurance from Strange Lockbox: Half Pendant of Aquatic Endurance, from the Strange Lockbox|map=Silverpine Forest|mapid=1421|x=29.5|y=29.4|era=1|factionOnly=Horde|race=Tauren,Skyborne|note=The Strange Lockbox lies at the bottom of very deep water off the coast north-west of the Sepulcher, beside an air fissure where you can breathe: watch your breath on the way down. Then Teleport: Moonglade takes you straight back.
complete|Trial of the Sea Lion|qid=30|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|note=Teleport: Moonglade also works inside Moonglade and lands by Dendrite Starblaze, who is upstairs in his building, and the arrow cannot tell the floors apart. Bunthen Plainswind flies druids to Thunder Bluff. Use Half Pendant of Aquatic Agility; Collect Pendant of the Sea Lion from Shrine Of Remulos: Pendant of the Sea Lion: join the halves at the shrine|factionOnly=Horde|race=Tauren,Skyborne
turnin|Trial of the Sea Lion|qid=30|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|factionOnly=Horde|race=Tauren,Skyborne
accept|Aquatic Form|qid=31|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|factionOnly=Horde|race=Tauren,Skyborne
fly|Thunder Bluff|factionOnly=Horde|race=Tauren,Skyborne
turnin|Aquatic Form|qid=31|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|note=Turak Runetotem: Aquatic Form|factionOnly=Horde|race=Tauren,Skyborne
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_DRUID_BEAR_FORM|title=Bear Form and Moonglade|bracket=10-20|faction=Both|levels=10-12|zone=Moonglade|confidence=external|source=polestar|classes=DRUID
level|10|race=NightElf|note=At 10 a druid's call reaches you: Kal in Dolanaar, Denatharion in Darnassus or Theridran in Stormwind. Any one of them sends you to Mathrengyl Bearwalker in the Cenarion Enclave of Darnassus.
accept|Heeding the Call|qid=5925|npc=Kal|map=Teldrassil|mapid=1438|x=55.9|y=61.5|note=Kal, Dolanaar; Denatharion's and Theridran's letters lead to the same place|race=NightElf
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave. He teaches you Teleport: Moonglade with the quest (it stays in your spellbook, Balance tab).
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave. He teaches you Teleport: Moonglade with the quest (it stays in your spellbook, Balance tab).
turnin|Heeding the Call|qid=5923|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|race=NightElf
turnin|Heeding the Call|qid=5924|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|race=NightElf
turnin|Heeding the Call|qid=5925|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave. He teaches you Teleport: Moonglade with the quest (it stays in your spellbook, Balance tab). or whichever of the three letters you carry|race=NightElf
accept|Moonglade|qid=5921|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|race=NightElf
turnin|Moonglade|qid=5921|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|race=NightElf|note=Cast Teleport: Moonglade: it lands you beside the building where Dendrite Starblaze stands upstairs, past the armor vendor. The Great Bear Spirit sits in the woods to the north-west. Speak to it and go through all of its words (what it represents, the strength of the body, the strength of the heart, then ask for its blessing): the talk is the objective, there is no fight. It blends into the ground, has no quest mark and gives off a faint blue-grey glow by a group of three trees: from Nighthaven go west along the foot of the northern mountains, through the gap between the trees and the hills. If Dendrite Starblaze is missing when you return, step outside and cast Teleport: Moonglade again. Learn the Moonglade flight path (Sindrayl, south of the lake) for later, then take Silva Fil'naveth's flight from the middle of Nighthaven: she flies druids straight to Rut'theran Village, no flight path needed. Take the portal up to Darnassus.
accept|Great Bear Spirit|qid=5929|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=NightElf
complete|Great Bear Spirit|qid=5929|map=Moonglade|mapid=1450|x=39.1|y=27.5|era=1|note=Seek out the Great Bear Spirit and learn what it has to share with you about the nature of the bear.: Speak with the Great Bear Spirit|race=NightElf
turnin|Great Bear Spirit|qid=5929|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=NightElf
accept|Back to Darnassus|qid=5931|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=NightElf
note|Get the flight path at Moonglade|npc=Sindrayl|map=Moonglade|mapid=1450|x=48.2|y=67.2|race=NightElf
fly|Rut'theran Village|race=NightElf
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf
turnin|Back to Darnassus|qid=5931|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|race=NightElf
accept|Body and Heart|qid=6001|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|race=NightElf
level|12|race=NightElf|note=The Moonkin Stone stands inside the nearest moonkin cave east of Auberdine: the northern of two small rock-pile caves where the Auberdine road meets the main north-south road. Moonkin (level 11-13) stand outside, and the cave is empty. The Cenarion Moondust calls Lunaclaw (level 12-13), who stays three minutes, and the talk with her spirit afterwards, asking for the strength of her body and heart, is the credit. Another druid's Lunaclaw gives you the spirit too.
fly|Auberdine|race=NightElf
note|Use Cenarion Moondust|map=Darkshore|mapid=1439|x=43.5|y=46|era=1|race=NightElf
complete|Body and Heart|qid=6001|map=Darkshore|mapid=1439|x=43.5|y=46.2|note=Talk to Lunaclaw Spirit|race=NightElf
fly|Rut'theran Village|race=NightElf|note=Fly back to Rut'theran Village and take the portal up to Mathrengyl Bearwalker.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf
turnin|Body and Heart|qid=6001|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker: Bear Form|race=NightElf
level|10|race=Tauren|note=At 10 a druid's call reaches you: Gennia Runetotem in Bloodhoof Village or Innkeeper Pala in Thunder Bluff (Innkeeper Gryshka's letter in Orgrimmar works too). Any one of them sends you to Turak Runetotem on Elder Rise in Thunder Bluff.
accept|Heeding the Call|qid=5928|npc=Gennia Runetotem|map=Mulgore|mapid=1412|x=47.4|y=62.9|note=Gennia Runetotem, Bloodhoof Village; Pala's and Gryshka's letters lead to the same place|race=Tauren
turnin|Heeding the Call|qid=5926|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|race=Tauren
turnin|Heeding the Call|qid=5927|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|race=Tauren
turnin|Heeding the Call|qid=5928|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|note=Turak Runetotem stands in the druids' hut on Elder Rise, over the rope bridges east of the lifts. He teaches you Teleport: Moonglade with the quest (it stays in your spellbook, Balance tab). or whichever of the three letters you carry|race=Tauren
accept|Moonglade|qid=5922|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|race=Tauren
turnin|Moonglade|qid=5922|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|race=Tauren|note=Cast Teleport: Moonglade: it lands you beside the building where Dendrite Starblaze stands upstairs. The Great Bear Spirit sits in the woods to the north-west. Speak to it and go through all of its words (what it represents, the strength of the body, the strength of the heart, then ask for its blessing): the talk is the objective, there is no fight. It blends into the ground, has no quest mark and gives off a faint blue-grey glow by a group of three trees: from Nighthaven go west along the foot of the northern mountains, through the gap between the trees and the hills. If Dendrite Starblaze is missing when you return, step outside and cast Teleport: Moonglade again. Learn the Moonglade flight path (Faustron, south-west of the lake); Bunthen Plainswind in Nighthaven flies druids to Thunder Bluff.
accept|Great Bear Spirit|qid=5930|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Tauren
complete|Great Bear Spirit|qid=5930|map=Moonglade|mapid=1450|x=39.1|y=27.5|era=1|note=Seek out the Great Bear Spirit and learn what it has to share with you about the nature of the bear.: Speak with the Great Bear Spirit|race=Tauren
turnin|Great Bear Spirit|qid=5930|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=Tauren
accept|Back to Thunder Bluff|qid=5932|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=Tauren
fly|Thunder Bluff|race=Tauren
turnin|Back to Thunder Bluff|qid=5932|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|race=Tauren
accept|Body and Heart|qid=6002|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|race=Tauren
level|12|race=Tauren|note=The Moonkin Stone stands in the Barrens just south-west of Camp Taurajo, by the road out of Mulgore. Level 20 Thunderheads roam close by. The Cenarion Lunardust calls Lunaclaw (level 12-13) for three minutes, and the talk with her spirit afterwards, asking for the strength of her body and heart, is the credit. After a death in the fight, Lunaclaw stays by the stone.
note|Use Cenarion Lunardust|map=Barrens|mapid=1413|x=42|y=60.9|era=1|race=Tauren
complete|Body and Heart|qid=6002|map=Barrens|mapid=1413|x=41.9|y=61|note=Talk to Lunaclaw Spirit|race=Tauren
turnin|Body and Heart|qid=6002|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|note=Back to Turak Runetotem on Elder Rise. Turak Runetotem: Bear Form|race=Tauren
goto|Skyboat to Zephras Isle|map=Alterac Mountains|mapid=1416|x=12.5|y=51.8|radius=30|factionOnly=Alliance|race=Skyborne|note=Bear Form is taught on Zephras Isle. Skip this if you are still on the isle; otherwise take the skyboat from the north side of Dalaran.
goto|Skyboat to Zephras Isle|map=Mulgore|mapid=1412|x=34.3|y=25.8|radius=30|factionOnly=Horde|race=Skyborne|note=Bear Form is taught on Zephras Isle. Skip this if you are still on the isle; otherwise take the skyboat from the cliffs south of Skywatcher Plateau, north of Thunder Bluff.
level|10|race=Skyborne|note=Lotheluum Starbreeze stands in Valanaar.
accept|The Great Ursera Spirit|qid=94006|npc=Lotheluum Starbreeze|map=Zephras Isle|mapid=2521|x=63.9|y=75.1|race=Skyborne
turnin|The Great Ursera Spirit|qid=94006|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.7|y=61.6|race=Skyborne|note=Urs'endris waits by the waterfall below the Shrine of Akir, north-east of Valanaar. Ur'endra (the bear you must defeat) lairs in an unmarked cave high on the cliff face west of him, where the Shen'dar Highlands meet the Gustberry Lowlands: take the path west out of Valanaar (not north), cross the river on the log bridge and reach the cave from the cliff's upper, northern side. The cave at the foot of the cliffs and the foggy cave are the wrong ones.
accept|Strength and Mercy|qid=94638|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.7|y=61.6|race=Skyborne
complete|Strength and Mercy|qid=94638|map=Zephras Isle|mapid=2521|x=55.5|y=67.3|note=Kill Ur'endra|race=Skyborne
turnin|Strength and Mercy|qid=94638|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.7|y=61.6|note=Back to Urs'endris by the falls. Urs'endris: Bear Form|race=Skyborne
goto|Valanaar Skydocks|map=Zephras Isle|mapid=2521|x=57.9|y=80.8|radius=30|factionOnly=Horde|race=Skyborne|note=Muln Earthfury is in Mulgore, where the skycutter from Zephras Isle lands. Board it at the Valanaar Skydocks on the village's south-west edge: go down through Valanaar on its paths, not over the cliffs around it, which drop off the isle.
level|10|factionOnly=Horde|race=Skyborne|note=Muln Earthfury waits where the airship from Zephras Isle lands, in northern Mulgore beside Thunder Bluff.
accept|Child of Nature|qid=94911|npc=Muln Earthfury|map=Mulgore|mapid=1412|x=33.3|y=22.5|factionOnly=Horde|race=Skyborne
turnin|Child of Nature|qid=94911|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|factionOnly=Horde|race=Skyborne|note=Turak Runetotem trains druids in the druids' hut on Elder Rise, over the rope bridges east of the lifts. He teaches you Teleport: Moonglade with the next quest (it stays in your spellbook, Balance tab).
accept|Moonglade|qid=94913|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|factionOnly=Horde|race=Skyborne
level|10|factionOnly=Alliance|race=Skyborne|note=Alfina Nightgaze stands beside Denaaris Stargale and the Skyborne Portal, west of Dalaran, where the skycutter from Zephras Isle lands. Archmage Ansirem Runeweaver offers the same quest.
accept|Child of Nature|qid=94912|npc=Alfina Nightgaze|map=Alterac Mountains|mapid=1416|x=11.7|y=56.7|factionOnly=Alliance|race=Skyborne
turnin|Child of Nature|qid=94912|npc=Sheldras Moontree|map=Stormwind|mapid=1453|x=35.9|y=67.5|factionOnly=Alliance|race=Skyborne|note=The Skyborne Portal takes you to Stormwind. Sheldras Moontree is the city's druid trainer (the arrow points at him); he teaches you Teleport: Moonglade with the next quest (it stays in your spellbook, Balance tab).
accept|Moonglade|qid=94914|npc=Sheldras Moontree|map=Stormwind|mapid=1453|x=35.8|y=67.3|factionOnly=Alliance|race=Skyborne
turnin|Moonglade|qid=94913|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Horde|race=Skyborne|note=Cast Teleport: Moonglade: it lands you beside the building where Dendrite Starblaze stands upstairs, in Nighthaven. Learn the Moonglade flight path while you are here (Faustron for the Horde, south-west of the lake; Sindrayl for the Alliance, south of it).
turnin|Moonglade|qid=94914|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=Skyborne
note|Get the flight path at Moonglade|npc=Sindrayl|map=Moonglade|mapid=1450|x=48.2|y=67.2|factionOnly=Alliance|race=Skyborne
note|Get the flight path at Moonglade|npc=Faustron|map=Moonglade|mapid=1450|x=32.3|y=66.6|factionOnly=Horde|race=Skyborne
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_DRUID_BLOODPETAL_POISON|title=Bloodpetal Poison|bracket=50-60|faction=Both|levels=50-54|zone=Un'Goro Crater|confidence=external|source=polestar|classes=DRUID
level|50|note=Cast Teleport: Moonglade. Loganaar stands in Nighthaven; your class trainer (Turak Runetotem, Mathrengyl Bearwalker or Theridran in Stormwind) offers the same quest.
accept|Torwa Pathfinder|qid=9063|npc=Loganaar|map=Moonglade|mapid=1450|x=52.4|y=40.6
level|51|note=Fly to Gadgetzan, ride west to the long ramp down into Un'Goro Crater: Torwa Pathfinder camps at its foot, in the south-east corner of the crater.
turnin|Torwa Pathfinder|qid=9063|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|Bloodpetal Poison|qid=9052|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
level|52|note=Eight of each. The Gorishi Wasps and Stingers (level 51-52) in and around the Slithering Scar, the hive in the south-west of the crater, drop a sting about one kill in seven; the wasps share spawn points with the other bugs, so kill whatever stands near you to make room for more wasps (respawn five minutes). The bugs' Silithid Pox makes you take more physical damage for 30 minutes; Workers call for help when hurt. The Bloodpetal Sprouts grow all over the crater (around Marshal's Refuge and the western half): open them, about every other one gives a Bloodcap, back in three to five minutes.
complete|Bloodpetal Poison|qid=9052|map=Un'Goro Crater|mapid=1449|x=54.8|y=82.4|era=1|note=Collect 8 Gorishi Sting from Gorishi Wasp; Collect 8 Bloodcap from Bloodpetal Sprout
level|51
turnin|Bloodpetal Poison|qid=9052|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|Toxic Test|qid=9051|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
level|54|note=Any Devilsaur counts, the Ironhide and Tyrant Devilsaurs too. They are elite (level 54-55), hit with Mighty Blow and outrun travel form. Grouping up is encouraged, but a druid can do it alone: Hibernate or Entangling Roots it from range, stab it with the Devilsaur Barb (the barb does not break Hibernate), then leave. The credit counts the moment the barb lands, even if you die after. The arrow points at the plain Devilsaurs of the west and north; an Ironhide Devilsaur roams the middle of the crater's south, nearer Torwa Pathfinder.
complete|Toxic Test|qid=9051|map=Un'Goro Crater|mapid=1449|x=57.3|y=23.7|era=1|note=Kill Devilsaur: Devilsaur: stab it with the Devilsaur Barb
level|51
turnin|Toxic Test|qid=9051|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|A Better Ingredient|qid=9053|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
level|51|note=A five-player dungeon: needs a group of five, about level 50-55. Horde: fly to Stonard; Alliance: fly to Nethergarde Keep in the Blasted Lands and ride north. The Temple of Atal'Hakkar stands in the middle of the Pool of Tears in the Swamp of Sorrows: climb the stairs on the ruin's south side, dive into the flooded hall, swim down through it and follow the stairs and passages down to the portal. Atal'alarion (level 50 elite, Sweeping Slam and Ground Tremor) only appears when the six serpent statues on the balcony ring above the altar pit are clicked in order: South, North, South-west, South-east, North-west, North-east (each turns green when right; a wrong order fails). Clear the trash by each statue and the pit below first; jumping down into the water is the quick way down, but a knockback near the edge can kill. The Putrid Vine always drops.
goto|The Temple of Atal'Hakkar|map=Swamp of Sorrows|mapid=1435|x=69.9|y=53.6|era=1|radius=30
complete|A Better Ingredient|qid=9053|map=Swamp of Sorrows|mapid=1435|x=69.9|y=53.6|era=1|note=Collect Putrid Vine: Putrid Vine: Atal'alarion
turnin|A Better Ingredient|qid=9053|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Back to Torwa Pathfinder in the south-east corner of Un'Goro Crater. Torwa Pathfinder: the old item choice may be gone, count on the experience
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_DRUID_CAT_FORM|title=Cat Form|bracket=20-30|faction=Both|levels=20-22|zone=Moonglade|confidence=external|source=polestar|classes=DRUID
level|20|factionOnly=Alliance|race=NightElf,Skyborne|note=Mathrengyl Bearwalker stands in the Cenarion Enclave. Skyborne far from Darnassus: cast Teleport: Moonglade and take Silva Fil'naveth's flight from the middle of Nighthaven (she flies druids to Rut'theran Village, no flight path needed), then the portal up. No Aquatic Form yet? Take A Lesson to Learn from him too: it also goes to Dendrite Starblaze, and its Trial of the Lake (the Aquatic Form guide) is in the same Moonglade.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|factionOnly=Alliance|race=NightElf,Skyborne
level|20|factionOnly=Alliance|race=NightElf,Skyborne|note=Mathrengyl Bearwalker stands in the Cenarion Enclave. Skyborne far from Darnassus: cast Teleport: Moonglade and take Silva Fil'naveth's flight from the middle of Nighthaven (she flies druids to Rut'theran Village, no flight path needed), then the portal up. No Aquatic Form yet? Take A Lesson to Learn from him too: it also goes to Dendrite Starblaze, and its Trial of the Lake (the Aquatic Form guide) is in the same Moonglade.
accept|The Great Cat Spirit|qid=98393|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|factionOnly=Alliance|race=NightElf,Skyborne
turnin|The Great Cat Spirit|qid=98393|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Alliance|race=NightElf,Skyborne|note=Cast Teleport: Moonglade. Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart. No Moonglade flight path yet? Learn it from Sindrayl, south of the lake: the flight master in Nighthaven flies only Druids, from her gossip, and has none to learn.
accept|The Great Cat Spirit|qid=98394|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=NightElf
accept|The Great Windborne Cat Spirit|qid=98341|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=Skyborne
note|Get the flight path at Moonglade|npc=Sindrayl|map=Moonglade|mapid=1450|x=48.2|y=67.2|factionOnly=Alliance|race=NightElf,Skyborne
turnin|The Great Cat Spirit|qid=98394|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|factionOnly=Alliance|race=NightElf|note=The Great Cat Spirit (Night Elves) waits on the hill above the bridge in southern Moonglade; the Avatar of Saeyleenan (Skyborne) stands on high ground past the twin bridges, south-west of Nighthaven: climb up to it. The relics lie in the Stormrage Barrow Dens east of the lake: leave your form and click the statue at the den's entrance for a short stealth (five minutes), then go deep into the cave and over the bridge. Enraged spirits guard the relics and attack anything they see: stay in the statue's stealth and keep moving. Each relic is a small orb beside a cat statue in an alcove: the Fang and the Claw have one spot each, the Silent Shadow two, and it is the one players camp. A relic shows as unusable while another player loots it: wait a moment and try again. Stealth gone? Walk back to the entrance statue for more.
accept|The Great Cat Spirit|qid=98396|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|factionOnly=Alliance|race=NightElf
turnin|The Great Windborne Cat Spirit|qid=98341|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|factionOnly=Alliance|race=Skyborne
accept|The Great Windborne Cat Spirit|qid=98404|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|factionOnly=Alliance|race=Skyborne
complete|The Great Cat Spirit|qid=98396|map=Moonglade|mapid=1450|x=72.4|y=66|era=1|note=Collect Relic of the Fang; Collect Relic of the Claw; Collect Relic of the Silent Shadow|factionOnly=Alliance|race=NightElf
complete|The Great Windborne Cat Spirit|qid=98404|map=Moonglade|mapid=1450|x=72.4|y=66|era=1|note=Collect Relic of the Fang; Collect Relic of the Claw; Collect Relic of the Silent Shadow|factionOnly=Alliance|race=Skyborne
turnin|The Great Cat Spirit|qid=98396|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|factionOnly=Alliance|race=NightElf
accept|Blessings of the Great Cat Spirit|qid=98731|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|factionOnly=Alliance|race=NightElf
turnin|The Great Windborne Cat Spirit|qid=98404|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|factionOnly=Alliance|race=Skyborne
accept|Blessings of the Great Windborne Cat Spirit|qid=98738|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|factionOnly=Alliance|race=Skyborne
turnin|Blessings of the Great Cat Spirit|qid=98731|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=NightElf|note=Cast Teleport: Moonglade to land by Dendrite Starblaze in Nighthaven (nobody on Zephras Isle takes the Skyborne quest), then take Silva Fil'naveth's flight to Rut'theran Village: she stands in the middle of Nighthaven and flies druids there, no flight path needed. Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
turnin|Blessings of the Great Windborne Cat Spirit|qid=98738|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=Skyborne
accept|To Darnassus|qid=98397|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=NightElf,Skyborne
fly|Rut'theran Village|factionOnly=Alliance|race=NightElf,Skyborne
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|factionOnly=Alliance|race=NightElf,Skyborne|note=Take the portal up to Mathrengyl Bearwalker, upstairs in the Cenarion Enclave: he teaches you Cat Form.
turnin|To Darnassus|qid=98397|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Take the portal up to Mathrengyl Bearwalker, upstairs in the Cenarion Enclave: he teaches you Cat Form. Mathrengyl Bearwalker: Cat Form|factionOnly=Alliance|race=NightElf,Skyborne
level|20|factionOnly=Horde|race=Tauren,Skyborne|note=Turak Runetotem stands in the druids' hut on Elder Rise. No Aquatic Form yet? Take A Lesson to Learn from him too: it also goes to Dendrite Starblaze, and its Trial of the Lake (the Aquatic Form guide) is in the same Moonglade.
accept|The Great Cat Spirit|qid=98340|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|factionOnly=Horde|race=Tauren,Skyborne
turnin|The Great Cat Spirit|qid=98340|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Horde|race=Tauren,Skyborne|note=Cast Teleport: Moonglade. Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart.
accept|The Great Cat Spirit|qid=98405|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Horde|race=Tauren
accept|The Great Windborne Cat Spirit|qid=98341|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Horde|race=Skyborne
turnin|The Great Cat Spirit|qid=98405|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|factionOnly=Horde|race=Tauren|note=The Great Cat Spirit (Tauren) waits on the hill above the bridge in southern Moonglade; the Avatar of Saeyleenan (Skyborne) stands on high ground past the twin bridges, south-west of Nighthaven: climb up to it. The relics lie in the Stormrage Barrow Dens east of the lake: leave your form and click the statue at the den's entrance for a short stealth (five minutes), then go deep into the cave and over the bridge. Enraged spirits guard the relics and attack anything they see: stay in the statue's stealth and keep moving. Each relic is a small orb beside a cat statue in an alcove: the Fang and the Claw have one spot each, the Silent Shadow two, and it is the one players camp. A relic shows as unusable while another player loots it: wait a moment and try again. Stealth gone? Walk back to the entrance statue for more.
accept|The Great Cat Spirit|qid=98342|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|factionOnly=Horde|race=Tauren
turnin|The Great Windborne Cat Spirit|qid=98341|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|factionOnly=Horde|race=Skyborne
accept|The Great Windborne Cat Spirit|qid=98404|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|factionOnly=Horde|race=Skyborne
complete|The Great Cat Spirit|qid=98342|map=Moonglade|mapid=1450|x=72.4|y=66|era=1|note=Collect Relic of the Fang; Collect Relic of the Claw; Collect Relic of the Silent Shadow|factionOnly=Horde|race=Tauren
complete|The Great Windborne Cat Spirit|qid=98404|map=Moonglade|mapid=1450|x=72.4|y=66|era=1|note=Collect Relic of the Fang; Collect Relic of the Claw; Collect Relic of the Silent Shadow|factionOnly=Horde|race=Skyborne
turnin|The Great Cat Spirit|qid=98342|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|factionOnly=Horde|race=Tauren
accept|Blessings of the Great Cat Spirit|qid=98739|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|factionOnly=Horde|race=Tauren
turnin|The Great Windborne Cat Spirit|qid=98404|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|factionOnly=Horde|race=Skyborne
accept|Blessings of the Great Windborne Cat Spirit|qid=98738|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|factionOnly=Horde|race=Skyborne
turnin|Blessings of the Great Cat Spirit|qid=98739|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Horde|race=Tauren|note=Cast Teleport: Moonglade to land by Dendrite Starblaze in Nighthaven (nobody on Zephras Isle takes the Skyborne quest), then take Bunthen Plainswind's flight to Thunder Bluff. Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
turnin|Blessings of the Great Windborne Cat Spirit|qid=98738|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Horde|race=Skyborne
accept|To Thunder Bluff|qid=98362|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Horde|race=Tauren,Skyborne
fly|Thunder Bluff|factionOnly=Horde|race=Tauren,Skyborne
turnin|To Thunder Bluff|qid=98362|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|note=Turak Runetotem on Elder Rise teaches you Cat Form. Turak Runetotem: Cat Form|factionOnly=Horde|race=Tauren,Skyborne
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_DRUID_CURE_POISON|title=Cure Poison|bracket=10-20|faction=Both|levels=14-20|zone=Moonglade|confidence=external|source=polestar|classes=DRUID
level|14|race=NightElf|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave. No Herbalism? Buy five Earthroot on the Auction House first: you need them later.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf
level|14|race=NightElf|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave. No Herbalism? Buy five Earthroot on the Auction House first: you need them later.
accept|Lessons Anew|qid=6121|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|race=NightElf
level|14|factionOnly=Alliance|race=Skyborne|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave; Alfina Nightgaze by the Skyborne Portal does not give this quest. Cast Teleport: Moonglade and take Silva Fil'naveth's flight from the middle of Nighthaven (she flies druids to Rut'theran Village, no flight path needed), then the portal up. No Herbalism? Buy five Earthroot on the Auction House first: you need them later.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|factionOnly=Alliance|race=Skyborne
level|14|factionOnly=Alliance|race=Skyborne|note=Mathrengyl Bearwalker stands upstairs in the druids' building of the Cenarion Enclave; Alfina Nightgaze by the Skyborne Portal does not give this quest. Cast Teleport: Moonglade and take Silva Fil'naveth's flight from the middle of Nighthaven (she flies druids to Rut'theran Village, no flight path needed), then the portal up. No Herbalism? Buy five Earthroot on the Auction House first: you need them later.
accept|Lessons Anew|qid=6121|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|factionOnly=Alliance|race=Skyborne
turnin|Lessons Anew|qid=6121|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Alliance|race=NightElf,Skyborne|note=Cast Teleport: Moonglade: Dendrite Starblaze stands upstairs in the building beside you. He hands you the Empty Cliffspring Falls Sampler. Then fly to Auberdine (learn the Moonglade flight path at Sindrayl first if you have not).
accept|The Principal Source|qid=6122|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=NightElf,Skyborne
fly|Auberdine|factionOnly=Alliance|race=NightElf,Skyborne
level|16|factionOnly=Alliance|race=NightElf,Skyborne|note=Head north-east from Auberdine to Cliffspring Falls. Stand at the cave mouth at the top of the waterfall, not in the river below, and use the Empty Cliffspring Falls Sampler (not the Empty Sampling Tube of another quest). Naga line the climb, a caster waits on the far bank, and filling the sampler calls two more (a Wave Rider and a Toxicologist, level 15): clear the way first and be ready to fight.
complete|The Principal Source|qid=6122|map=Darkshore|mapid=1439|x=54.9|y=33.3|era=1|note=Use Empty Cliffspring Falls Sampler: Empty Cliffspring Falls Sampler, at the cave mouth; Collect Filled Cliffspring Falls Sampler from Cliffspring Falls Cave Mouth|factionOnly=Alliance|race=NightElf,Skyborne
turnin|The Principal Source|qid=6122|npc=Alanndarian Nightsong|map=Darkshore|mapid=1439|x=37.6|y=40.6|factionOnly=Alliance|race=NightElf,Skyborne|note=Back in Auberdine, at the north end of the village.
accept|Gathering the Cure|qid=6123|npc=Alanndarian Nightsong|map=Darkshore|mapid=1439|x=37.6|y=40.6|factionOnly=Alliance|race=NightElf,Skyborne
complete|Gathering the Cure|qid=6123|map=Darkshore|mapid=1439|x=43.2|y=45.7|era=1|note=The Lunar Fungal Blooms are tiny white-spotted mushrooms on the floors and walls of the small moonkin caves in the hills just east and south-east of Auberdine; each gives one or two fungus, and each cave holds only a few, so go from cave to cave (they regrow in three minutes). The moonkin there are irritable. No Herbalism needed for the blooms. Earthroot needs Herbalism: herbalists pick it all over Darkshore, anyone else buys it (Maria Lumere or Bernard Gump in Stormwind, or the Auction House). Collect 12 Lunar Fungus from Lunar Fungal Bloom; Collect 5 Earthroot|factionOnly=Alliance|race=NightElf,Skyborne
turnin|Gathering the Cure|qid=6123|npc=Alanndarian Nightsong|map=Darkshore|mapid=1439|x=37.6|y=40.6|factionOnly=Alliance|race=NightElf,Skyborne|note=She hands you the Curative Animal Salve: ten doses, one per deer. Destroy any leftover Lunar Fungus.
accept|Curing the Sick|qid=6124|npc=Alanndarian Nightsong|map=Darkshore|mapid=1439|x=37.6|y=40.6|factionOnly=Alliance|race=NightElf,Skyborne
complete|Curing the Sick|qid=6124|map=Darkshore|mapid=1439|x=38.6|y=36.1|era=1|note=Sickly Deer (level 5) have a green cloud over them and roam Darkshore from the Cliffspring River to the Ashenvale border, many around the Blackwood furbolg camp. A deer rooted by Entangling Roots and salved before the roots tick counts twice. Alanndarian Nightsong gives a fresh salve if the quest is abandoned and taken again. Use Curative Animal Salve; Kill 10 Sickly Deer: Use the Curative Animal Salve on Sickly Deer|factionOnly=Alliance|race=NightElf,Skyborne
turnin|Curing the Sick|qid=6124|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Alliance|race=NightElf,Skyborne|note=Cast Teleport: Moonglade and see Dendrite Starblaze, then take Silva Fil'naveth's flight from the middle of Nighthaven (she flies druids to Rut'theran Village, no flight path needed) and the portal up to Darnassus. Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|Power over Poison|qid=6125|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Alliance|race=NightElf,Skyborne
fly|Rut'theran Village|factionOnly=Alliance|race=NightElf,Skyborne
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|factionOnly=Alliance|race=NightElf,Skyborne|note=Mathrengyl Bearwalker, upstairs in the Cenarion Enclave, teaches you Cure Poison.
turnin|Power over Poison|qid=6125|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker, upstairs in the Cenarion Enclave, teaches you Cure Poison. Mathrengyl Bearwalker: Cure Poison|factionOnly=Alliance|race=NightElf,Skyborne
level|14|factionOnly=Horde|race=Tauren,Skyborne|note=Turak Runetotem stands in the druids' hut on Elder Rise; Hana Lighthoof, the Skyborne druid trainer where the airship from Zephras Isle lands in northern Mulgore, gives the same quest. No Herbalism? Hula'mahi at the Crossroads sells Earthroot later, or buy five on the Auction House now.
accept|Lessons Anew|qid=6126|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|note=Turak Runetotem, or Hana Lighthoof in northern Mulgore|factionOnly=Horde|race=Tauren,Skyborne
turnin|Lessons Anew|qid=6126|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Horde|race=Tauren,Skyborne|note=Cast Teleport: Moonglade: Dendrite Starblaze stands upstairs in the building beside you. He hands you the Empty Dreadmist Peak Sampler. Bunthen Plainswind flies druids to Thunder Bluff; fly on to the Crossroads from there.
accept|The Principal Source|qid=6127|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Horde|race=Tauren,Skyborne
fly|Thunder Bluff|factionOnly=Horde|race=Tauren,Skyborne
fly|Crossroads|factionOnly=Horde|race=Tauren,Skyborne|note=From the Crossroads head north to Dreadmist Peak and climb to the bubbling Dreadmist Peak Pool on its summit. Burning Blade cultists camp around it: pull them one or two at a time. Stand in the water and use the Empty Dreadmist Peak Sampler: three Burning Blade Toxicologists (level 13-14, curses and warlock spells) appear and attack. You need not kill them: once the sampler is full, run.
complete|The Principal Source|qid=6127|map=Barrens|mapid=1413|x=48.4|y=18.9|era=1|note=Use Empty Dreadmist Peak Sampler: Empty Dreadmist Peak Sampler, standing in the pool; Collect Filled Dreadmist Peak Sampler from Dreadmist Peak Pool|factionOnly=Horde|race=Tauren,Skyborne
turnin|The Principal Source|qid=6127|npc=Tonga Runetotem|map=Barrens|mapid=1413|x=52.2|y=31.9|factionOnly=Horde|race=Tauren,Skyborne|note=Tonga Runetotem stands in the Crossroads. No Herbalism? Hula'mahi, a few steps away by the wind rider master, sells Earthroot for 80 copper each, three at a time until he restocks.
accept|Gathering the Cure|qid=6128|npc=Tonga Runetotem|map=Barrens|mapid=1413|x=52.2|y=31.9|factionOnly=Horde|race=Tauren,Skyborne
level|15|factionOnly=Horde|race=Tauren,Skyborne|note=Every Lost Barrens Kodo (level 14-15) drops a horn, but they are few and wander: search the far north near the Sludge Fen and the oases, above all the Stagnant Oasis south-east of the Crossroads. They charge from range and stomp. Herbalists find Earthroot all over the northern Barrens.
complete|Gathering the Cure|qid=6128|map=Barrens|mapid=1413|x=54.8|y=40.1|era=1|note=Collect 5 Kodo Horn from Lost Barrens Kodo; Collect 5 Earthroot|factionOnly=Horde|race=Tauren,Skyborne
turnin|Gathering the Cure|qid=6128|npc=Tonga Runetotem|map=Barrens|mapid=1413|x=52.2|y=31.9|factionOnly=Horde|race=Tauren,Skyborne|note=He hands you the Curative Animal Salve: ten doses, one per gazelle.
accept|Curing the Sick|qid=6129|npc=Tonga Runetotem|map=Barrens|mapid=1413|x=52.2|y=31.9|factionOnly=Horde|race=Tauren,Skyborne
complete|Curing the Sick|qid=6129|map=Barrens|mapid=1413|x=54.5|y=32.1|era=1|note=Sickly Gazelles (level 3) graze along the road north of the Crossroads up to the Ashenvale border and west of Ratchet. A gazelle rooted by Entangling Roots and salved before the roots tick counts twice. Tonga Runetotem gives a fresh salve if the quest is abandoned and taken again. Use Curative Animal Salve; Kill 10 Sickly Gazelle: Use the Curative Animal Salve on Sickly Gazelles|factionOnly=Horde|race=Tauren,Skyborne
turnin|Curing the Sick|qid=6129|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|factionOnly=Horde|race=Tauren,Skyborne|note=Cast Teleport: Moonglade and see Dendrite Starblaze, then take Bunthen Plainswind's flight to Thunder Bluff. Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|Power over Poison|qid=6130|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|factionOnly=Horde|race=Tauren,Skyborne
fly|Thunder Bluff|factionOnly=Horde|race=Tauren,Skyborne
turnin|Power over Poison|qid=6130|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|note=Turak Runetotem on Elder Rise teaches you Cure Poison. Turak Runetotem: Cure Poison|factionOnly=Horde|race=Tauren,Skyborne
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_DRUID_DUNGEON_SET_2|title=Feralheart Raiment (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=DRUID
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight Wildheart Raiment pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=84147|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight Wildheart Raiment pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=84155|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=84147|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=84155|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Wildheart Bracers: a rare drop from the mobs of Stratholme and Scholomance, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84147|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Wildheart Bracers|factionOnly=Alliance
turnin|An Earnest Proposition|qid=84147|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Wildheart Bracers: a rare drop from the mobs of Stratholme and Scholomance, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84155|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Wildheart Bracers|factionOnly=Horde
turnin|An Earnest Proposition|qid=84155|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|59|factionOnly=Alliance|note=Just Compensation takes your Wildheart Belt: a rare drop from the mobs of Scholomance, Blackrock Spire and Stratholme, or the auction house, and your Wildheart Gloves: a rare drop from the mobs of Stratholme and Blackrock Spire, or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=84163|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=84163|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Wildheart Belt; Collect Wildheart Gloves|factionOnly=Alliance
turnin|Just Compensation|qid=84163|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Just Compensation takes your Wildheart Belt: a rare drop from the mobs of Scholomance, Blackrock Spire and Stratholme, or the auction house, and your Wildheart Gloves: a rare drop from the mobs of Stratholme and Blackrock Spire, or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=84171|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=84171|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Wildheart Belt; Collect Wildheart Gloves|factionOnly=Horde
turnin|Just Compensation|qid=84171|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Wildheart Kilt you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Wildheart Boots: Mother Smolderweb in Lower Blackrock Spire (about 16%), your Wildheart Kilt: Baron Rivendare in Stratholme (about 10%), and your Wildheart Spaulders: Gizrul the Slavener in Lower Blackrock Spire (about 18%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=84179|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=84187|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=84179|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Wildheart Boots; Collect Wildheart Kilt; Collect Wildheart Spaulders|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=84179|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=84187|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Wildheart Boots; Collect Wildheart Kilt; Collect Wildheart Spaulders|factionOnly=Horde
turnin|Anthion's Parting Words|qid=84187|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8963|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At the Frostmaul giants' gorge in southern Winterspring, south of Everlook, Frostmaul Giants and Frostmaul Preservers (level 59-60 elites) drop the Starbreeze Village Relic (a rare drop: it can take dozens of kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8963|map=Winterspring|mapid=1452|x=61.8|y=68.6|era=1|note=Collect Starbreeze Village Relic from Frostmaul Giant
turnin|Components of Importance|qid=8963|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8967|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Isalien to the shrine by Alzzin the Wildshaper at the end of Dire Maul East: clear the area first. Use the brazier there, kill Isalien and loot the piece. She is an elite priestess spirit with a hippogryph at her side and strong heals: interrupt her or drain her mana. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Isalien|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Left Piece of Lord Valthalak's Amulet|qid=8967|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Kill Isalien; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8967|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8986|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Hive'Regal, the silithid hive in south-eastern Silithus, the Hive'Regal silithid (level 59-61 elites) drop the Druidical Remains (players report anything from 5 to 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8986|map=Silithus|mapid=1451|x=59|y=86.1|era=1|note=Collect Druidical Remains from Hive'Regal Ambusher
turnin|More Components of Importance|qid=8986|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8989|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Mor Grayhoof to War Master Voone's room in Lower Blackrock Spire, in Blackrock Mountain: clear the room and Voone first. Use the brazier there, kill Mor Grayhoof and loot the piece. He is an elite druid spirit: interrupt his heals and step out of his storm. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Mor Grayhoof|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Right Piece of Lord Valthalak's Amulet|qid=8989|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Mor Grayhoof; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8989|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Wildheart Cowl: Darkmaster Gandling in Scholomance (about 11%), and your Wildheart Vest: General Drakkisath in Upper Blackrock Spire (about 12%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=84195|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=84195|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Wildheart Cowl; Collect Wildheart Vest|factionOnly=Alliance
turnin|Saving the Best for Last|qid=84195|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Wildheart Cowl: Darkmaster Gandling in Scholomance (about 11%), and your Wildheart Vest: General Drakkisath in Upper Blackrock Spire (about 12%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=84203|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=84203|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Wildheart Cowl; Collect Wildheart Vest|factionOnly=Horde
turnin|Saving the Best for Last|qid=84203|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_HUNTER_DUNGEON_SET_2|title=Beastmaster Armor (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=HUNTER
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight Beaststalker Armor pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=84148|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight Beaststalker Armor pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=84156|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=84148|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=84156|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Beaststalker's Bindings: a rare drop from the mobs of Blackrock Spire and Stratholme, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84148|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Beaststalker's Bindings|factionOnly=Alliance
turnin|An Earnest Proposition|qid=84148|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Beaststalker's Bindings: a rare drop from the mobs of Blackrock Spire and Stratholme, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84156|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Beaststalker's Bindings|factionOnly=Horde
turnin|An Earnest Proposition|qid=84156|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|59|factionOnly=Alliance|note=Just Compensation takes your Beaststalker's Belt: a rare drop from the mobs of Blackrock Spire, or the auction house, and your Beaststalker's Gloves: War Master Voone in Lower Blackrock Spire (about 18%), or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=84164|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=84164|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Beaststalker's Belt; Collect Beaststalker's Gloves|factionOnly=Alliance
turnin|Just Compensation|qid=84164|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Just Compensation takes your Beaststalker's Belt: a rare drop from the mobs of Blackrock Spire, or the auction house, and your Beaststalker's Gloves: War Master Voone in Lower Blackrock Spire (about 18%), or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=84172|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=84172|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Beaststalker's Belt; Collect Beaststalker's Gloves|factionOnly=Horde
turnin|Just Compensation|qid=84172|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Beaststalker's Pants you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Beaststalker's Boots: Nerub'enkan in Stratholme (about 18%), your Beaststalker's Pants: Baron Rivendare in Stratholme (about 10%), and your Beaststalker's Mantle: Overlord Wyrmthalak in Lower Blackrock Spire (about 17%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=84180|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=84188|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=84180|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Beaststalker's Boots; Collect Beaststalker's Pants; Collect Beaststalker's Mantle|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=84180|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=84188|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Beaststalker's Boots; Collect Beaststalker's Pants; Collect Beaststalker's Mantle|factionOnly=Horde
turnin|Anthion's Parting Words|qid=84188|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8964|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Tyr's Hand, the Scarlet town in the south-east of the Eastern Plaguelands, the Scarlet Praetorians (level 56-57 elites) of its upper courtyard drop the Brilliant Sword of Zealotry (a rare drop: up to about 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8964|map=Eastern Plaguelands|mapid=1423|x=75.8|y=72.1|note=Collect Brilliant Sword of Zealotry from Scarlet Praetorian
turnin|Components of Importance|qid=8964|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8968|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Jarien and Sothos to Balnazzar's chamber at the end of Stratholme's Scarlet side, through the main gate: clear to it first. Use the brazier there, kill Jarien and Sothos and loot the piece. Both are elites: Jarien cleaves, so tank him facing away; Sothos fears. When one falls the other's spirit fights on. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Jarien and Sothos|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4
complete|The Left Piece of Lord Valthalak's Amulet|qid=8968|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Kill Jarien; Kill Sothos; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8968|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8988|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Purgation Isle, the island off the south coast of the Hillsbrad Foothills, the Condemned and Cursed undead (level 57-60 elites), thickest by the tower on the hill drop the Soul Ashes of the Banished (usually 5 to 15 kills; they stun, so a healer or dispeller helps). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8988|map=Hillsbrad Foothills|mapid=1424|x=19|y=77.4|era=1|note=Collect Soul Ashes of the Banished from Condemned Acolyte
turnin|More Components of Importance|qid=8988|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8992|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Kormok to Ras Frostwhisper's room in Scholomance: clear the room first. Use the brazier there, kill Kormok and loot the piece. He is an elite ogre spirit who keeps raising skeletons: dispel or purge his Bone Shield and burn him down. After a wipe he stays up: come back without summoning again. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Kormok|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2
complete|The Right Piece of Lord Valthalak's Amulet|qid=8992|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|note=Kill Kormok; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8992|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Beaststalker's Cap: Darkmaster Gandling in Scholomance (about 13%), and your Beaststalker's Tunic: General Drakkisath in Upper Blackrock Spire (about 11%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=84196|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=84196|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Beaststalker's Cap; Collect Beaststalker's Tunic|factionOnly=Alliance
turnin|Saving the Best for Last|qid=84196|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Beaststalker's Cap: Darkmaster Gandling in Scholomance (about 13%), and your Beaststalker's Tunic: General Drakkisath in Upper Blackrock Spire (about 11%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=84204|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=84204|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Beaststalker's Cap; Collect Beaststalker's Tunic|factionOnly=Horde
turnin|Saving the Best for Last|qid=84204|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_HUNTER_RHOKDELAR|title=Rhok'delar and Lok'delar|bracket=60|faction=Both|levels=60-60|zone=Felwood|confidence=external|source=polestar|classes=HUNTER
accept|The Ancient Leaf|qid=7632|note=Molten Core is a 40-player raid inside Blackrock Mountain. When Majordomo Executus yields, the Cache of the Firelord appears; it holds the Ancient Petrified Leaf about half the time, one per kill, so it may take several weeks of raids. Right-click the leaf to start the quest. from the Ancient Petrified Leaf
turnin|The Ancient Leaf|qid=7632|npc=Vartrus the Ancient|map=Felwood|mapid=1448|x=47.8|y=24.1|era=1|note=Vartrus, Stoma and Hastat the Ancient are petrified trees on a small island in a ring-shaped lake in Irontree Woods, north Felwood. Their spirits only appear when someone carrying the leaf climbs the island's little hill to its east edge. Alliance: fly to Talonbranch Glade; Horde: fly to Bloodvenom Post. Vartrus gives Stave of the Ancients, Stoma A Proper String, Hastat the quiver; each can be handed in on its own.
accept|An Introduction|qid=7633|npc=Vartrus the Ancient|map=Felwood|mapid=1448|x=47.8|y=24.1|era=1
turnin|An Introduction|qid=7633|npc=Vartrus the Ancient|map=Felwood|mapid=1448|x=47.8|y=24.1|era=1
accept|Stave of the Ancients|qid=7636|npc=Vartrus the Ancient|map=Felwood|mapid=1448|x=47.8|y=24.1|era=1
accept|A Proper String|qid=7635|npc=Stoma the Ancient|map=Felwood|mapid=1448|x=48.4|y=22.3|era=1
accept|Ancient Sinew Wrapped Lamina|qid=7634|npc=Hastat the Ancient|map=Felwood|mapid=1448|x=46.7|y=24.1|era=1|note=Hastat the Ancient: the quiver, last in this guide
note|Before the demons|note=The four demons are level 60 elites disguised as friendly travellers; talk to one and say you know what it is, and it turns into its demon form. Fight every one alone: no pet (dismiss it), no other player's heal, buff or attack once the fight starts, or the demon calls you a coward and vanishes, with a 3 hour wait for it to return (also after it dies). Buffs and potions you take before the pull are fine, and a friend may stand by to kill wandering monsters or enemy players, as long as they never touch the demon or you. Bring a Potion of Demon Slaying (Alchemy or the auction house), Major Mana Potions for the long kites, and a melee weapon with the Demonslaying enchant if you can. Track Demons, from your trainer, shows the disguised demons on the minimap. In a group, set loot to free for all so you can loot the head.
note|Talk to Simone the Inconspicuous|map=Un'Goro Crater|mapid=1449|x=44.3|y=66.2|note=Simone the Inconspicuous, a troll with a wolf, walks a long path that starts at the lake in western Un'Goro and can reach the south of the crater, and Track Demons shows her. Talk to her and she becomes Simone the Seductress, and her wolf Precious a Felstalker. The hardest of the four: Freezing Trap Precious and pull Simone well away from it, or kite Precious away and kill it first, let Simone reset and come back for her alone. Her Chain Lightning hits hard, so drain her mana with Viper Sting (a 15-second cooldown on Forever) and keep her busy; her Temptress' Kiss cuts your ranged attack power, so finish her in melee. Loot her head before Precious breaks free.
complete|Stave of the Ancients|qid=7636|map=Un'Goro Crater|mapid=1449|x=46.6|y=62.9|note=Collect Simone's Head from Simone the Inconspicuous
note|Talk to Franklin the Friendly|map=Burning Steppes|mapid=1428|x=24.8|y=65.9|era=1|note=Franklin the Friendly, a human, wanders the western Burning Steppes south of Blackrock Mountain. Talk to him and he becomes Klinfran the Crazed, the easiest of the four. Keep Scorpid Sting on him the whole fight: while it lasts he barely hurts you. When he goes into Demonic Frenzy, remove it with Tranquilizing Shot and never stand in melee while it is up; between frenzies you can fight him in melee with Wing Clip and Raptor Strike. He cannot leave the Burning Steppes, so kite him around the trees if needed.
complete|Stave of the Ancients|qid=7636|map=Burning Steppes|mapid=1428|x=24.8|y=65.9|era=1|note=Collect Klinfran's Head from Franklin the Friendly
note|Talk to Nelson the Nice|map=Silithus|mapid=1451|x=24.7|y=76|era=1|note=Nelson the Nice, a gnome, walks around the gates of Ahn'Qiraj in the far south-west of Silithus. Talk to him and he becomes Solenor the Slayer. He enrages with Soul Flame as he turns: drop a Frost Trap, Feign Death, and he resets without the enrage. Wing Clip roots him for a long time; while rooted he fears you and sends beetles (Creeping Doom): kill them fast with traps and Multi-Shot before they wear you down.
complete|Stave of the Ancients|qid=7636|map=Silithus|mapid=1451|x=24.7|y=76|era=1|note=Collect Solenor's Head from Nelson the Nice
note|Talk to Artorius the Amiable|map=Winterspring|mapid=1452|x=60.3|y=13.2|era=1|note=Artorius the Amiable, a tauren, walks a loop in the rocks of northern Winterspring, north of Everlook. Talk to him and he becomes Artorius the Doombringer. Within 30 yards of him Demonic Doom hits hard: keep your distance and kite him the whole fight, Aspect of the Cheetah on, south down the road. Serpent Sting on him adds Stinging Trauma, extra Nature damage, so keep it ticking while you run; his Demonic Frenzy can be removed with Tranquilizing Shot, but distance matters more. It is a long fight: bring mana potions and plan your kiting path.
complete|Stave of the Ancients|qid=7636|map=Winterspring|mapid=1452|x=60.3|y=13.2|era=1|note=Collect Artorius's Head from Artorius the Amiable
complete|A Proper String|qid=7635|map=Dustwallow Marsh|mapid=1445|x=52.1|y=75.8|era=1|note=Onyxia is the 40-player raid boss of Onyxia's Lair, a cave in the Wyrmbog of southern Dustwallow Marsh; she returns once a week. She drops one Mature Black Dragon Sinew in about two kills of five, lootable without the quest, so only one hunter per kill gets it: settle who first. Collect Mature Black Dragon Sinew: Mature Black Dragon Sinew, from Onyxia
turnin|Stave of the Ancients|qid=7636|npc=Vartrus the Ancient|map=Felwood|mapid=1448|x=47.8|y=24.1|era=1
turnin|A Proper String|qid=7635|npc=Stoma the Ancient|map=Felwood|mapid=1448|x=48.4|y=22.3|era=1
note|Use Ancient Rune Etched Stave: Ancient Rune Etched Stave, by Vartrus|map=Felwood|mapid=1448|x=47.8|y=24.1|era=1|note=Not confirmed in Forever. In Classic, using the Ancient Rune Etched Stave with the Enchanted Black Dragon Sinew in your bags made Rhok'delar, and talking to Vartrus once more then gave Lok'delar, Stave of the Ancient Keepers, at no extra cost.
complete|Ancient Sinew Wrapped Lamina|qid=7634|map=Azshara|mapid=1447|x=53.3|y=80.4|era=1|note=Hastat's quiver needs the Mature Blue Dragon Sinew. Azuregos, a world boss for a raid, stands in southern Azshara, returns only every two to four days and drops it nearly every kill. The elite Cobalt dragonkin in and around Mazthoril, the cave south of Everlook in Winterspring, drop it about once in 200 kills; Manaclaw there a little more often. Skip the rest of this guide if you do not want the quiver. Collect Mature Blue Dragon Sinew from Azuregos: Mature Blue Dragon Sinew, from Azuregos
turnin|Ancient Sinew Wrapped Lamina|qid=7634|npc=Hastat the Ancient|map=Felwood|mapid=1448|x=46.7|y=24.1|era=1
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_HUNTER_TAMING_THE_BEAST_ALLIANCE|title=Taming the Beast (Alliance)|bracket=10-20|faction=Alliance|levels=10-10|zone=Elwynn Forest|confidence=external|source=polestar|races=Human,Dwarf,NightElf,Skyborne|classes=HUNTER
level|10|race=Skyborne|note=At 10, Elayaa Easewind, a hunter trainer on Zephras Isle, may send you on to Valanaar with Taming the Beast. It is only a pointer: skip it if you are already in Valanaar.
accept|Taming the Beast|qid=94007|npc=Elayaa Easewind|map=Zephras Isle|mapid=2521|x=45.2|y=44.3|race=Skyborne
turnin|Taming the Beast|qid=94007|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne|note=Quel'ana Quickgale stands with the trainers by Valanaar's west gate, Quel'dora Quickgale beside her.
accept|Taming the Beast|qid=94978|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|note=Quel'ana Quickgale: the first Taming Rod|race=Skyborne
complete|Taming the Beast|qid=94978|note=Windsong Crawlers live only by water: the nearest scuttle along the shore south-west of Valanaar, among the crabs. The rod's channel only works on a living crawler, standing still while it hits you; moving, fighting back or anyone else's help breaks it and costs one of the rod's few charges. Killing one does not count. Each rod goes back to Quel'ana Quickgale. Use Taming Rod; Kill Windsong Crawler: Use the Taming Rod on a living crawler|race=Skyborne|map=Zephras Isle|mapid=2521|x=53.8|y=77
turnin|Taming the Beast|qid=94978|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
accept|Taming the Beast|qid=94979|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
complete|Taming the Beast|qid=94979|map=Zephras Isle|mapid=2521|x=60.5|y=71|note=Dismiss the crawler first (right-click the pet portrait, Dismiss Pet). Ornery Galestriders graze in the Gustberry Lowlands, the fields a short walk west and south-west of Valanaar. Kill Ornery Galestrider: Use the Taming Rod on a living galestrider|race=Skyborne
turnin|Taming the Beast|qid=94979|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
accept|Taming the Beast|qid=94013|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
complete|Taming the Beast|qid=94013|map=Zephras Isle|mapid=2521|x=58.2|y=71.8|note=Dismiss the galestrider. Vuldren Alphas hunt in the same Gustberry Lowlands, a little further south. Kill Vuldren Alpha: Use the Taming Rod on a living alpha|race=Skyborne
turnin|Taming the Beast|qid=94013|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|note=Quel'ana Quickgale: Tame Beast|race=Skyborne
accept|Training the Beast|qid=94050|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
turnin|Training the Beast|qid=94050|npc=Quel'dora Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.5|note=Quel'dora Quickgale, beside her: Beast Training|race=Skyborne
level|10|race=Dwarf|note=At 10 go to Grif Wildheart, the hunter trainer at the smithy in Kharanos. The Hunter's Path from Olmin Burningbeard in Ironforge, Tristane Shadowstone north-west of Kharanos or Einris Brightspear in Stormwind also leads here, for a little experience; it is only a pointer. In Elwynn at 10 instead? Josephine Carson's chain in Goldshire teaches the same.
accept|Taming the Beast|qid=6064|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|note=Grif Wildheart: the first Taming Rod|race=Dwarf
complete|Taming the Beast|qid=6064|note=Large Crag Boars (level 6-7) root around the fields west, south and north-west of Kharanos and respawn every 3 minutes. The rod's channel only works on a living beast, standing still while it hits you. Moving, fighting back, being out of range or anyone else's help breaks it and costs one of the rod's few charges; with none left, the quest has to be taken again from Grif Wildheart. The boars use Rushing Charge from 25 yards, so the rod comes before Auto Shot. Each rod goes back to Grif Wildheart. Use Taming Rod; Kill Large Crag Boar: Use the Taming Rod on a living boar|race=Dwarf|map=Dun Morogh|mapid=1426|x=49.2|y=54.8|era=1
turnin|Taming the Beast|qid=6064|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|race=Dwarf
accept|Taming the Beast|qid=6084|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|race=Dwarf
complete|Taming the Beast|qid=6084|map=Dun Morogh|mapid=1426|x=48.3|y=56.5|era=1|note=Dismiss the boar first (right-click the pet portrait, Dismiss Pet): a released practice pet can turn on you. Snow Leopards (level 7-8) prowl the slopes south-east of Kharanos, more north-west and west of it; the smaller Juvenile Snow Leopards do not count. Kill Snow Leopard: Use the Taming Rod on a living leopard|race=Dwarf
turnin|Taming the Beast|qid=6084|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|race=Dwarf
accept|Taming the Beast|qid=6085|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|race=Dwarf
complete|Taming the Beast|qid=6085|map=Dun Morogh|mapid=1426|x=50.3|y=53.8|era=1|note=Dismiss the leopard. Ice Claw Bears (level 7-8) roam the hills around Kharanos, many south-east of it and more north-west toward Anvilmar; their Ice Claw hits hard, so start at full health. Kill Ice Claw Bear: Use the Taming Rod on a living bear|race=Dwarf
turnin|Taming the Beast|qid=6085|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|note=Grif Wildheart: Tame Beast|race=Dwarf
accept|Training the Beast|qid=6086|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|race=Dwarf
turnin|Training the Beast|qid=6086|npc=Belia Thundergranite|map=Ironforge|mapid=1455|x=70.9|y=85.5|note=Belia Thundergranite, the pet trainer, stands in the Hall of Arms in Ironforge's Military Ward, by the hunter trainers. Belia Thundergranite: Beast Training|race=Dwarf
level|10|race=NightElf|note=At 10 go to Dazalar, the hunter trainer in Dolanaar. The Hunter's Path from Ayanna Everstride at Aldrassil, Jocaste in Darnassus, Einris Brightspear in Stormwind, Olmin Burningbeard in Ironforge or Grif Wildheart in Kharanos also leads here, for a little experience; it is only a pointer. In Elwynn at 10 instead? Josephine Carson's chain in Goldshire teaches the same.
accept|Taming the Beast|qid=6063|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|note=Dazalar: the first Taming Rod|race=NightElf
complete|Taming the Beast|qid=6063|note=Webwood Lurkers (level 5-6) creep through the woods just north-east, south-west and east of Dolanaar. The rod's channel only works on a living beast, standing still while it hits you; moving, attacking it or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. Their Web roots you but does not break the channel. Each rod goes back to Dazalar. Use Taming Rod; Kill Webwood Lurker: Use the Taming Rod on a living spider|race=NightElf|map=Teldrassil|mapid=1438|x=58.2|y=55.8|era=1
turnin|Taming the Beast|qid=6063|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|race=NightElf
accept|Taming the Beast|qid=6101|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|race=NightElf
complete|Taming the Beast|qid=6101|map=Teldrassil|mapid=1438|x=55.8|y=72.3|era=1|note=Dismiss the spider first (right-click the pet portrait, Dismiss Pet): a released practice pet can turn on you. Nightsaber Stalkers (level 7-8) lie on the hillside south of Lake Al'Ameth, south of Dolanaar; the plain Nightsabers by the village do not count. Kill Nightsaber Stalker: Use the Taming Rod on a living stalker|race=NightElf
turnin|Taming the Beast|qid=6101|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|race=NightElf
accept|Taming the Beast|qid=6102|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|race=NightElf
complete|Taming the Beast|qid=6102|map=Teldrassil|mapid=1438|x=64.2|y=67.2|era=1|note=Dismiss the cat. Strigid Screechers (level 7-8), owls, perch in the woods south, south-west and west of Dolanaar. Kill Strigid Screecher: Use the Taming Rod on a living owl|race=NightElf
turnin|Taming the Beast|qid=6102|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|note=Dazalar: Tame Beast|race=NightElf
accept|Training the Beast|qid=6103|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|race=NightElf
turnin|Training the Beast|qid=6103|npc=Jocaste|map=Darnassus|mapid=1457|x=40.2|y=8.8|note=Take the road west from Dolanaar to Darnassus. Jocaste stands inside the Cenarion Enclave with the hunter trainers; Silvaria, the pet trainer, is up the ramp next to her. Jocaste: Beast Training|race=NightElf
level|10|race=Human,Skyborne|note=At 10 go to Josephine Carson, the hunter trainer who stands with the other trainers by the Lion's Pride Inn in Goldshire; Isaac Chan, the pet trainer, is beside her. Skyborne: this is for one who left Zephras Isle without taming; it teaches the same.
accept|Taming the Beast|qid=94792|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|note=Josephine Carson: the first Taming Rod|race=Human,Skyborne
complete|Taming the Beast|qid=94792|note=Rockhide Boars (level 7-8) graze in three herds south and south-east of Goldshire, toward the Maclure Vineyards. The rod's channel only works on a living beast, standing still while it hits you. Moving, fighting back, a heal from someone else or anyone else hitting the beast breaks it and costs one of the rod's few charges; with none left, the quest has to be taken again. The boars use Rushing Charge, so the rod comes before Auto Shot, and killing a boar does not count. Each rod goes back to Josephine. A Dwarf or Night Elf who took Josephine's rod instead of their home trainer's is led through Goldshire from here. Use Taming Rod; Kill Rockhide Boar: Use the Taming Rod on a living boar|map=Elwynn Forest|mapid=1429|x=43.3|y=77.9|era=1
turnin|Taming the Beast|qid=94792|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2
accept|Taming the Beast|qid=94863|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2
complete|Taming the Beast|qid=94863|map=Elwynn Forest|mapid=1429|x=58.4|y=62.1|era=1|note=Dismiss the boar first (right-click the pet portrait, Dismiss Pet): a released practice pet can turn on you. Gray Forest Wolves (level 7-8) run in the woods east of Goldshire, east of Crystal Lake. Kill Gray Forest Wolf: Use the Taming Rod on a living wolf
turnin|Taming the Beast|qid=94863|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2
accept|Taming the Beast|qid=94864|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2
complete|Taming the Beast|qid=94864|map=Elwynn Forest|mapid=1429|x=43.4|y=80.4|era=1|note=Dismiss the wolf. Young Forest Bears (level 8-9) roam the woods just south of Goldshire, with more south-west and south-east of town. Kill Young Forest Bear: Use the Taming Rod on a living bear
turnin|Taming the Beast|qid=94864|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|note=Josephine Carson: Tame Beast
accept|Training the Beast|qid=94793|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2
turnin|Training the Beast|qid=94793|npc=Isaac Chan|map=Elwynn Forest|mapid=1429|x=41.7|y=66.3|note=Isaac Chan, beside her: Beast Training
note|Near Goldshire there are no cats: Prowlers (wolves, level 9-10) roam eastern Elwynn, Longsnouts (boars, 10-11) its far south-west by the Westfall border; at 12-13, Young Goretusks (boars) graze the fields of northern Westfall.|race=Human|note=Tame Beast works like the rod: a beast of your level or lower, a channel you must not move during, the beast hitting you all the while. A pet keeps the level you tame it at and levels up with you; it can never be above your level, so tame one close to yours. Each family has its own ability on Forever (a boar's Charge, for example). For levelling, a cat hits hardest (Claw and Bite) and a boar takes more punishment.
note|Near Kharanos: Snow Leopards (cats, level 7-8) prowl all over Dun Morogh, Scarred Crag Boars (9-10) its east toward Loch Modan; at 10-11, Mountain Boars roam western Loch Modan.|race=Dwarf
note|Near Dolanaar: Elder Nightsabers (cats, level 8-9) and Feral Nightsabers (cats, 10-11) prowl the woods of north-western Teldrassil.|race=NightElf
note|Near Valanaar: Vuldren Alphas (level 10), the beast of your last practice tame, hunt the Gustberry Lowlands; Shriekling Matriarchs (raptors, level 9) nest just west of Valanaar; Shadowgale Urseras (bears, 10-11) roam the north of Zephras Isle.|race=Skyborne
note|Feed Pet: open your spellbook, cast Feed Pet and click a food your pet's family eats (the pet's tooltip lists them: cats eat meat and fish, boars almost anything). Raw meat looted from beasts counts. To buy: Toddrick the butcher in Goldshire, Jaeana in Darnassus and the innkeepers on Zephras Isle sell meat; the innkeepers of Kharanos and Dolanaar sell bread. Food near the pet's level makes it happiest; much lower food gives about half. You cannot feed in combat.
note|Happiness: the face on the pet frame. An unhappy pet does three quarters of its damage, a happy one a quarter more. Happiness drains slowly, faster when the pet dies; a pet left unhappy too long can run away.
note|Loyalty grows with time and kills. Each loyalty rank raises the training points you spend in Beast Training (pet level times loyalty rank minus one).
note|Beast Training (spellbook, General tab) teaches your current pet the abilities you know. To learn a new ability or rank: leave your pet with a stable master (Erma in Goldshire, Shelby Stoneflint in Kharanos, Seriadne in Dolanaar, Genn Fairweather on Zephras Isle), tame a beast that has it (its pet spellbook tab shows what it knows), use the ability in fights until the game says you learned it, then take your own pet back and teach it with Beast Training. A pet holds four active abilities at most.
note|Pet trainers sell Growl ranks and resistances. Alliance: Isaac Chan in Goldshire, Karrina Mekenda by the hunter trainers in Stormwind's Dwarven District, Peria Lamenur in Kharanos, Belia Thundergranite in Ironforge's Hall of Arms, Keldas in Dolanaar, Silvaria in Darnassus' Cenarion Enclave, Quel'dora Quickgale in Valanaar.
note|Call Pet, Dismiss Pet and Revive Pet are in your spellbook now; Mend Pet comes from your trainer at 12. A dead pet needs Revive Pet; one that is away more than about 100 yards is dismissed and comes back with Call Pet.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_HUNTER_TAMING_THE_BEAST_HORDE|title=Taming the Beast (Horde)|bracket=10-20|faction=Horde|levels=10-10|zone=Durotar|confidence=external|source=polestar|races=Orc,Troll,Tauren,Skyborne|classes=HUNTER
level|10|race=Orc,Troll|note=At 10 go to Thotar, the hunter trainer inside the barracks in Razor Hill. If Sian'dur in Orgrimmar, Kali Remik in Sen'jin Village or Kary Thunderhorn in Thunder Bluff hands you The Hunter's Path, take it and hand it to Thotar for a little experience; it is only a pointer, and you can take the first rod without it.
accept|Taming the Beast|qid=6062|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|note=Thotar: the first Taming Rod|race=Orc,Troll
complete|Taming the Beast|qid=6062|note=Dire Mottled Boars (level 6-7) roam just north and west of Razor Hill. The rod's channel only works on a living beast from inside its range, standing still while the beast hits you. Moving, fighting back, a heal from someone else or anyone else hitting the beast breaks it and costs one of the rod's few charges; with none left, the quest has to be taken again from Thotar. The boars charge from 20 yards, so the rod comes before Auto Shot. The tamed boar becomes your pet for practice. Each rod goes back to Thotar. Use Taming Rod; Kill Dire Mottled Boar: Use the Taming Rod on a living boar|race=Orc,Troll|map=Durotar|mapid=1411|x=53.4|y=46.2|era=1
turnin|Taming the Beast|qid=6062|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|race=Orc,Troll
accept|Taming the Beast|qid=6083|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|race=Orc,Troll
complete|Taming the Beast|qid=6083|map=Durotar|mapid=1411|x=58.9|y=28.3|era=1|note=First dismiss the boar (right-click your pet's portrait, Dismiss Pet): a released practice pet can turn on you. Surf Crawlers (level 7-8) walk the beaches around Sen'jin Village and the Echo Isles; the small Pygmy Surf Crawlers do not count. A crawler runs for help at 15% health, so do not hurt it. Kill Surf Crawler: Use the Taming Rod on a living Surf Crawler|race=Orc,Troll
turnin|Taming the Beast|qid=6083|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|race=Orc,Troll
accept|Taming the Beast|qid=6082|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|race=Orc,Troll
complete|Taming the Beast|qid=6082|map=Durotar|mapid=1411|x=51|y=37.7|era=1|note=Dismiss the crawler. Armored Scorpids (level 7-8) crawl the dry plains west and south-west of Razor Hill, some just south of the road west out of town; Track Beasts shows them. Their hits can break the channel: start at full health and keep still. Kill Armored Scorpid: Use the Taming Rod on a living scorpid|race=Orc,Troll
turnin|Taming the Beast|qid=6082|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|note=Thotar: Tame Beast|race=Orc,Troll
accept|Training the Beast|qid=6081|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|race=Orc,Troll
turnin|Training the Beast|qid=6081|npc=Ormak Grimshot|map=Orgrimmar|mapid=1454|x=66.1|y=18.5|note=Follow the road north to Orgrimmar's gate. Ormak Grimshot stands with the hunter trainers in the Valley of Honor, up the ramp at the city's east side; Xao'tsu, the pet trainer, is a few steps north of him. Ormak Grimshot: Beast Training|race=Orc,Troll
level|10|race=Tauren|note=At 10 go to Yaw Sharpmane, who stands at the north edge of Bloodhoof Village. The Hunter's Path from Kary Thunderhorn in Thunder Bluff, Sian'dur in Orgrimmar or Thotar in Razor Hill also leads here, for a little experience; it is only a pointer.
accept|Taming the Beast|qid=6061|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|note=Yaw Sharpmane: the first Taming Rod|race=Tauren
complete|Taming the Beast|qid=6061|note=Adult Plainstriders (level 6-7) walk the plains south-west and north-west of Bloodhoof Village. The rod's channel only works on a living beast, standing still while it hits you; moving, fighting back or anyone else's help breaks it and costs one of the rod's few charges, and with none left the quest has to be taken again. A plainstrider flees at 25% health, so damaging it first loses it. Each rod goes back to Yaw. Use Taming Rod; Kill Adult Plainstrider: Use the Taming Rod on a living plainstrider|race=Tauren|map=Mulgore|mapid=1412|x=42.9|y=59.1
turnin|Taming the Beast|qid=6061|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|race=Tauren
accept|Taming the Beast|qid=6087|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|race=Tauren
complete|Taming the Beast|qid=6087|map=Mulgore|mapid=1412|x=44.6|y=54.1|note=Dismiss the plainstrider first (right-click the pet portrait, Dismiss Pet): a released practice pet may attack you. Prairie Stalkers (level 7-8) roam the grass north of Bloodhoof Village. Kill Prairie Stalker: Use the Taming Rod on a living stalker|race=Tauren
turnin|Taming the Beast|qid=6087|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|race=Tauren
accept|Taming the Beast|qid=6088|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|race=Tauren
complete|Taming the Beast|qid=6088|map=Mulgore|mapid=1412|x=45.5|y=54.6|note=Dismiss the stalker. Swoops (level 7-9) glide over the plains north-west and north-east of Bloodhoof; the Taloned Swoops do not count. A Swoop's knockdown breaks the channel, but it lands only once per channel: start the rod just after it has used it. Kill Swoop: Use the Taming Rod on a living Swoop|race=Tauren
turnin|Taming the Beast|qid=6088|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|note=Yaw Sharpmane: Tame Beast|race=Tauren
accept|Training the Beast|qid=6089|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|race=Tauren
turnin|Training the Beast|qid=6089|npc=Holt Thunderhorn|map=Thunder Bluff|mapid=1456|x=57.3|y=89.2|note=Head north to Thunder Bluff and take a lift up. Holt Thunderhorn stands with the hunter trainers on Hunter Rise; Hesuwa Thunderhorn, the pet trainer, is nearby. Holt Thunderhorn: Beast Training|race=Tauren
level|10|race=Skyborne|note=At 10, Elayaa Easewind, a hunter trainer on Zephras Isle, may send you on to Valanaar with Taming the Beast. It is only a pointer: skip it if you are already in Valanaar.
accept|Taming the Beast|qid=94007|npc=Elayaa Easewind|map=Zephras Isle|mapid=2521|x=45.2|y=44.3|race=Skyborne
turnin|Taming the Beast|qid=94007|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne|note=Quel'ana Quickgale stands with the trainers by Valanaar's west gate, Quel'dora Quickgale beside her.
accept|Taming the Beast|qid=94978|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|note=Quel'ana Quickgale: the first Taming Rod|race=Skyborne
complete|Taming the Beast|qid=94978|note=Windsong Crawlers live only by water: the nearest scuttle along the shore south-west of Valanaar, among the crabs. The rod's channel only works on a living crawler, standing still while it hits you; moving, fighting back or anyone else's help breaks it and costs a charge. Killing one does not count. Use Taming Rod; Kill Windsong Crawler: Use the Taming Rod on a living crawler|race=Skyborne|map=Zephras Isle|mapid=2521|x=53.8|y=77
turnin|Taming the Beast|qid=94978|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
accept|Taming the Beast|qid=94979|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
complete|Taming the Beast|qid=94979|map=Zephras Isle|mapid=2521|x=60.5|y=71|note=Dismiss the crawler first (right-click the pet portrait, Dismiss Pet). Ornery Galestriders graze in the Gustberry Lowlands, the fields a short walk west and south-west of Valanaar. Kill Ornery Galestrider: Use the Taming Rod on a living galestrider|race=Skyborne
turnin|Taming the Beast|qid=94979|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
accept|Taming the Beast|qid=94013|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
complete|Taming the Beast|qid=94013|map=Zephras Isle|mapid=2521|x=58.2|y=71.8|note=Dismiss the galestrider. Vuldren Alphas hunt in the same Gustberry Lowlands, a little further south. Kill Vuldren Alpha: Use the Taming Rod on a living alpha|race=Skyborne
turnin|Taming the Beast|qid=94013|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|note=Quel'ana Quickgale: Tame Beast|race=Skyborne
accept|Training the Beast|qid=94050|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|race=Skyborne
turnin|Training the Beast|qid=94050|npc=Quel'dora Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.5|note=Quel'dora Quickgale, beside her: Beast Training|race=Skyborne
note|Near Razor Hill: Durotar Tigers (cats, level 7-8) roam the south of Durotar, from Sen'jin Village down the coast; Venomtail Scorpids (9-10) the north-west toward Orgrimmar; at 11-12, Savannah Huntresses (cats) prowl the plains around the Crossroads in the Barrens.|race=Orc,Troll|note=Tame Beast works like the rod: a beast of your level or lower, a channel you must not move during, the beast hitting you all the while. A pet keeps the level you tame it at and levels up with you; it can never be above your level, so tame one close to yours. Each family has its own ability on Forever (a boar's Charge, for example). For levelling, a cat hits hardest (Claw and Bite) and a boar takes more punishment.
note|Near Bloodhoof: Flatland Prowlers (cats, level 9) and Prairie Wolf Alphas (wolves, 9-10) roam the plains of northern Mulgore; at 11-12, Savannah Huntresses (cats) prowl around the Crossroads in the Barrens.|race=Tauren
note|Near Valanaar: Vuldren Alphas (level 10), the beast of your last practice tame, hunt the Gustberry Lowlands; Shriekling Matriarchs (raptors, level 9) nest just west of Valanaar; Shadowgale Urseras (bears, 10-11) roam the north of Zephras Isle.|race=Skyborne
note|Feed Pet: open your spellbook, cast Feed Pet and click a food your pet's family eats (the pet's tooltip lists them: cats eat meat and fish, boars almost anything). Raw meat looted from beasts counts. To buy: Grimtak the butcher and Innkeeper Grosk in Razor Hill sell meat, Kaga Mistrunner in Thunder Bluff and the innkeepers on Zephras Isle too; Bloodhoof's innkeeper and bakers sell bread. Food near the pet's level makes it happiest; much lower food gives about half. You cannot feed in combat.
note|Happiness: the face on the pet frame. An unhappy pet does three quarters of its damage, a happy one a quarter more. Happiness drains slowly, faster when the pet dies; a pet left unhappy too long can run away.
note|Loyalty grows with time and kills. Each loyalty rank raises the training points you spend in Beast Training (pet level times loyalty rank minus one).
note|Beast Training (spellbook, General tab) teaches your current pet the abilities you know. To learn a new ability or rank: leave your pet with a stable master (Shoja'my in Razor Hill, Seikwa at Bloodhoof, Genn Fairweather on Zephras Isle, Xon'cha in Orgrimmar), tame a beast that has it (its pet spellbook tab shows what it knows), use the ability in fights until the game says you learned it, then take your own pet back and teach it with Beast Training. A pet holds four active abilities at most.
note|Pet trainers sell Growl ranks and resistances. Horde: Harruk in Razor Hill, Reban Freerunner at Bloodhoof, Xao'tsu in Orgrimmar's Valley of Honor, Hesuwa Thunderhorn on Thunder Bluff's Hunter Rise, Quel'dora Quickgale in Valanaar, later Grokor in Stonard and Zudd at Grom'gol.
note|Call Pet, Dismiss Pet and Revive Pet are in your spellbook now; Mend Pet comes from your trainer at 12. A dead pet needs Revive Pet; one that is away more than about 100 yards is dismissed and comes back with Call Pet.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_HUNTER_THE_HUNTERS_CHARM|title=The Hunter's Charm|bracket=50-60|faction=Both|levels=50-52|zone=Azshara|confidence=external|source=polestar|classes=HUNTER
level|50|factionOnly=Alliance|note=At 50 any Alliance hunter trainer offers it: Ulfir Ironbeard in Stormwind's Dwarven District, Olmin Burningbeard in Ironforge's Hall of Arms or Dorion in Darnassus' Cenarion Enclave.
accept|The Hunter's Charm|qid=8151|npc=Ulfir Ironbeard|map=Stormwind|mapid=1453|x=67.5|y=36|factionOnly=Alliance
level|50|factionOnly=Horde|note=At 50 any Horde hunter trainer offers it: Ormak Grimshot in Orgrimmar's Valley of Honor or Holt Thunderhorn on Hunter Rise in Thunder Bluff.
accept|The Hunter's Charm|qid=8151|npc=Ormak Grimshot|map=Orgrimmar|mapid=1454|x=66.1|y=18.5|factionOnly=Horde
level|51|note=Ogtinc lives on a raised spot on the cliffs at the north-east rim of the Ruins of Eldarath, west-central Azshara. Keep to the high ridges around the ruins: the pit below does not lead up to him. Alliance: fly to Talrendis Point; Horde: fly to Valormok, a short ride west of him.
note|Get the flight path at Talrendis Point|npc=Jarrodenus|map=Azshara|mapid=1447|x=11.8|y=77.5|factionOnly=Alliance
note|Get the flight path at Valormok|npc=Kroum|map=Azshara|mapid=1447|x=21.9|y=49.7|factionOnly=Horde
turnin|The Hunter's Charm|qid=8151|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
accept|Courser Antlers|qid=8153|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
level|53|note=You need two Perfect Courser Antlers. Mosshoof Coursers (level 52-53, deer) graze all over Azshara and drop one about one kill in twelve, so expect two dozen kills. Good herds: north of the Thalassian Base Camp in the north, and the hills north-east and south-east of Valormok; the Lake Mennar area also has elite giants and dragonkin. They Enrage at 30% health. Coursers share spawn points with the Thunderhead hippogryphs: if none are around, kill the hippogryphs and coursers may spawn instead. Respawn is about five and a half minutes.
complete|Courser Antlers|qid=8153|map=Azshara|mapid=1447|x=52.1|y=35.4|era=1|note=Collect 2 Perfect Courser Antler from Mosshoof Courser: Perfect Courser Antler, from Mosshoof Coursers
level|51
turnin|Courser Antlers|qid=8153|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
accept|Wavethrashing|qid=8231|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
level|52|note=You need six Wavethrasher Scales. Wavethrashers (three-headed sea beasts) live along Azshara's coasts, mostly underwater: the Young Wavethrashers (level 51-52) of the north-east shore drop a scale about one kill in three, the Wavethrashers (52-53) of the east coast by the Tower of Eldara about as often (a few walk the beach there), the Great Wavethrashers (53-54) of the south-east shore about one in seven. Track Beasts does not show them; fight them where you can breathe, and bring water breathing if you can. Elite sharks swim the deeper water.
complete|Wavethrashing|qid=8231|map=Azshara|mapid=1447|x=84.6|y=30.9|era=1|note=Collect 6 Wavethrasher Scales from Wavethrasher
level|51
turnin|Wavethrashing|qid=8231|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
accept|The Green Drake|qid=8232|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
level|51|note=Morphaz is an elite green drake (level 52) inside the Sunken Temple, a five-player dungeon: needs a group of five. The temple stands in the Pool of Tears in eastern Swamp of Sorrows: climb its outer steps, dive into the flooded hall and follow the stairs down to the entrance. Horde: fly to Stonard; Alliance: fly to Nethergarde Keep or Darkshire and ride on. He is not there when you arrive: first kill the six troll guardians on the platforms around the upper ring, which opens the way down to Jammal'an the Prophet in the Pit of Sacrifice. Jammal'an's death brings out two drakes, Weaver and Dreamscythe (pull them one at a time); when both are dead, Morphaz and Hazzas appear together and cannot be split. Clear the dragonkin around the pit first, because they call for help. Morphaz uses Acid Breath and Wing Flap. The tooth always drops. Warriors in the group may want the same run for the voodoo feathers of the balcony trolls.
complete|The Green Drake|qid=8232|map=Swamp of Sorrows|mapid=1435|x=69|y=54|era=1|note=Collect Tooth of Morphaz: Tooth of Morphaz, inside the Sunken Temple
turnin|The Green Drake|qid=8232|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6|note=In Classic Ogtinc let you choose the Devilsaur Eye, the Devilsaur Tooth or the Hunting Spear here. Forever's change notes say the choice is gone, though its quest page still lists three unnamed rewards: look at the reward window before you hand in.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_ARCANE_REFRESHMENT|title=Conjure Water (Arcane Refreshment)|bracket=60|faction=Both|levels=60-60|zone=Feralas|confidence=external|source=polestar|classes=MAGE
level|60|note=Fly to Feathermoon (Alliance) or Camp Mojache (Horde) and ride to Dire Maul in central Feralas. Lorekeeper Lydros waits in the Athenaeum, the library, reached through the West wing, or through the North wing's courtyard doors with a Crescent Key (it drops from the imp Pusillin in the East wing; a Powerful Seaforium Charge also opens them; Blink no longer gets past). Other mages in your group can take it too: share it.
accept|Arcane Refreshment|qid=7463|npc=Lorekeeper Lydros|map=Feralas|mapid=1444|x=58|y=44.5|era=1
complete|Arcane Refreshment|qid=7463|map=Feralas|mapid=1444|x=58|y=44.5|era=1|note=Hydrospawn, a level 57 elite water elemental, lives in the Warpwood Quarter (Dire Maul East): chase the imp Pusillin until he turns to fight, clear the satyr room, then take the spiral ramp down to the pool. A group of five. Frost does nothing to him, so frost mages switch to fire or arcane. His knockback hits everyone within 10 yards, so ranged stand back; at a quarter health he calls Hydrolings. The essence always drops; he does not come back until the instance resets. Collect Hydrospawn Essence: Hydrospawn Essence: Hydrospawn
turnin|Arcane Refreshment|qid=7463|npc=Lorekeeper Lydros|map=Feralas|mapid=1444|x=58|y=44.5|era=1|note=Lorekeeper Lydros: Conjure Water, and 200 Shen'dralar reputation
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_ASTRAL_KNOT_GARMENT|title=Astral Knot Garment|bracket=20-30|faction=Alliance|levels=26-30|zone=Stormwind City|confidence=external|source=polestar|classes=MAGE
level|26|race=Gnome|note=Bink teaches mages in Ironforge's Mystic Ward. Take the Deeprun Tram from Tinker Town to Stormwind afterwards.
accept|High Sorcerer Andromath|qid=1939|npc=Bink|map=Ironforge|mapid=1455|x=26.9|y=8.3|race=Gnome
level|26|race=Human|note=Jennea Cannon stands at the top of the Wizard's Sanctum, the violet tower of the Mage Quarter; the portal near the top of the spiral ramp takes you to her.
accept|High Sorcerer Andromath|qid=1939|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86|race=Human
level|27|race=Skyborne|note=You do not need a letter: at 26 climb the Wizard's Sanctum, the violet tower of Stormwind's Mage Quarter. High Sorcerer Andromath waits on the spiral walkway, just past the door of the portal room near the top, and has the quest for you. (Jennea Cannon may also offer you High Sorcerer Andromath, the pointer quest; it is only a pointer and you can skip it.)
accept|Ur's Treatise on Shadow Magic|qid=1938|npc=High Sorcerer Andromath|map=Stormwind|mapid=1453|x=48.7|y=87.4|race=Skyborne
level|27|race=Human,Gnome|note=High Sorcerer Andromath waits on the spiral walkway of the Wizard's Sanctum, just past the door of the portal room as you walk down from the trainers.
turnin|High Sorcerer Andromath|qid=1939|npc=High Sorcerer Andromath|map=Stormwind|mapid=1453|x=48.7|y=87.4|race=Human,Gnome
accept|Ur's Treatise on Shadow Magic|qid=1938|npc=High Sorcerer Andromath|map=Stormwind|mapid=1453|x=48.7|y=87.4|race=Human,Gnome
level|28|note=Head east through Elwynn Forest into Redridge, or fly to Lakeshire. The Tower of Ilgalar stands alone in the east of the zone. Climb to the very top floor (not the one below): the treatise is the book sticking out of the shelf where the stairs come up. Two gnoll dogs and a gnoll caster guard the shelf; the dogs' Mana Burn interrupts the click, so fight them on the stairs out of their sight. Morganth (level 26 elite) stands across the top floor: you do not need him, keep to the left edge of the ramp so he stays put. The book is back two seconds after anyone takes it. If you die, your ghost can run up and come back to life beside it.
complete|Ur's Treatise on Shadow Magic|qid=1938|map=Redridge Mountains|mapid=1433|x=73.8|y=47.6|note=Collect Ur's Treatise on Shadow Magic
turnin|Ur's Treatise on Shadow Magic|qid=1938|npc=High Sorcerer Andromath|map=Stormwind|mapid=1453|x=48.8|y=87.6
accept|Pristine Spider Silk|qid=1940|npc=High Sorcerer Andromath|map=Stormwind|mapid=1453|x=48.7|y=87.8
complete|Pristine Spider Silk|qid=1940|map=Duskwood|mapid=1431|x=20|y=41.2|era=1|note=Raven Hill Cemetery in western Duskwood: the six Carrion Recluses (level 25-26, green, Paralyzing Poison) walk the graves, the central statue and the riverbank, and every one drops a silk; they come back after 5 minutes. The Black Widow Hatchlings (24-25) on the slopes east of the cemetery drop it about one time in six, so mix them in while you wait. Mor'Ladim, a level 35 elite skeleton, walks the cemetery: watch for him. Collect 8 Pristine Spider Silk from Carrion Recluse
turnin|Pristine Spider Silk|qid=1940|npc=Wynne Larson|map=Stormwind|mapid=1453|x=52|y=83.6|note=Wynne Larson works at Larson Clothiers in the Mage Quarter. The robe gives intellect, stamina and spirit; the blouse more intellect and stamina but no spirit.
accept|Astral Knot Garment|qid=1942|npc=Wynne Larson|map=Stormwind|mapid=1453|x=52.1|y=83.5
turnin|Astral Knot Garment|qid=1942|npc=Wynne Larson|map=Stormwind|mapid=1453|x=52.1|y=83.5|note=Astral Knot Garment
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_CELESTIAL_ORB|title=Celestial Orb and Stave|bracket=30-40|faction=Both|levels=35-40|zone=Dustwallow Marsh|confidence=external|source=polestar|classes=MAGE
level|35|factionOnly=Alliance|note=Jennea Cannon at the top of the Wizard's Sanctum, Stormwind's Mage Quarter, sends you back to Tabetha; Bink in Ironforge gives the same quest.
accept|Return to the Marsh|qid=1953|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86|factionOnly=Alliance
level|35|factionOnly=Horde|note=Deino, one of Orgrimmar's mage trainers in Darkbriar Lodge, sends you back to Tabetha; Anastasia Hartwell in the Undercity and Ursyn Ghull in Thunder Bluff give the same quest.
accept|Return to the Marsh|qid=1953|npc=Deino|map=Orgrimmar|mapid=1454|x=38.4|y=86|factionOnly=Horde
level|39|note=Tabetha's cottage is deep in the marsh west of Theramore, just north of the Stonemaul Ruins; come in from the west road, the elites roam its east side.
turnin|Return to the Marsh|qid=1953|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.9|y=57.1
accept|The Infernal Orb|qid=1954|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
level|40|note=The Burning Blade Summoners (level 38-39, not elite) work the Mannoroc Coven in southern Desolace, east of Shadowprey Village, and every one carries an Infernal Orb. They cast Shadow Bolt from 40 yards, keep an imp at their side and run for help at low health; Nether Maidens patrol the pillared ruin beside them, so pull with care. Horde mages: one more summoner stands alone in western Mulgore, south-west of Thunder Bluff.
complete|The Infernal Orb|qid=1954|map=Desolace|mapid=1443|x=66.5|y=77.9|era=1|note=Collect Infernal Orb from Burning Blade Summoner: Infernal Orb: Burning Blade Summoner
turnin|The Infernal Orb|qid=1954|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.9|y=57.1|note=Back at Tabetha's. Hand in the orb now; The Exorcism waits for level 40. Kill the critters around the cottage first: they join the fight. Accepting The Exorcism starts a 3 minute timer, and Tabetha calls the Demon of the Orb out in her garden: a level 40 elite that resists many spells, roots and slows. Grouping up is encouraged: a mage of 40 may need help or potions, at about 45 it is soloable. You can pull it from range from the dock. The timer keeps running after it dies, so hand the quest in straight away. If time runs out, abandon the quest and take it again; she calls the demon again.
level|40
accept|The Exorcism|qid=1955|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
complete|The Exorcism|qid=1955|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57|era=1|note=Kill Demon of the Orb: Demon of the Orb (elite, 40)
turnin|The Exorcism|qid=1955|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
accept|Power in Uldaman|qid=1956|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
level|41|note=Uldaman is a dungeon in the northern Badlands: a group of five, from level 40 here. Go in by the rear entrance, a cave in Dustwind Gulch south-east of the main entrance (elite dragons fly nearby): the Obsidian Sentinel (level 42 elite) stands just past the first door. At 80, 60, 40 and 20 percent it breaks off an Obsidian Shard, an elite too; while a shard lives, both reflect targeted spells, so use area spells and your wand on them. A solo trick: step out through the nearby zone line each time a shard appears; the Sentinel heals but keeps shrinking. It always drops the power source, and takes 2 hours to come back.
complete|Power in Uldaman|qid=1956|map=Badlands|mapid=1418|x=49.1|y=13.7|era=1|note=Collect Obsidian Power Source: Obsidian Power Source: Obsidian Sentinel
level|40|note=Back to Tabetha. Accepting Mana Surges opens a rift beside her cottage and starts a 10 minute timer: twelve Mana Surges (level 40, Shock and Lightning Bolt) come out about four at a time. Attacking one does not pull the rest. Standing at the edge of the field draws them all; the tree south-west of it is out of their reach but in your spell range. Kill twelve and hand in before the timer runs out.
turnin|Power in Uldaman|qid=1956|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.9|y=57.1
accept|Mana Surges|qid=1957|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
complete|Mana Surges|qid=1957|map=Dustwallow Marsh|mapid=1445|x=45.8|y=56.9|era=1|note=Kill 12 Mana Surge
turnin|Mana Surges|qid=1957|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
accept|Celestial Power|qid=1958|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
turnin|Celestial Power|qid=1958|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1|note=Celestial Power: the Celestial Orb (off-hand) or the Celestial Stave
level|45|note=At 40 the mage trainers who send you to Tabetha (Jennea Cannon, Bink, Anastasia Hartwell, Deino) also have Tabetha's Task, a quest any class can do. Tabetha then wants the Tiara of the Deep from Hydromancer Velratha, a level 46 elite naga in Zul'Farrak, the troll dungeon in north-western Tanaris: a group of five, level 44-54. The reward window shows the Spellshifter Rod and the Gemshale Pauldrons.
accept|Tabetha's Task|qid=2861|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86|note=Jennea Cannon, Stormwind|factionOnly=Alliance
accept|Tabetha's Task|qid=2861|npc=Deino|map=Orgrimmar|mapid=1454|x=38.4|y=86|note=Deino, Orgrimmar|factionOnly=Horde
turnin|Tabetha's Task|qid=2861|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.9|y=57.1
accept|Tiara of the Deep|qid=2846|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
level|46|note=Zul'Farrak, the troll dungeon in north-western Tanaris, needs a group of five; the guide waits for level 46. Hydromancer Velratha is one of the bosses by the sacred pool, and the tiara always drops.
complete|Tiara of the Deep|qid=2846|map=Tanaris|mapid=1446|x=38.7|y=20|era=1|note=Collect Tiara of the Deep: Tiara of the Deep: Hydromancer Velratha, Zul'Farrak
turnin|Tiara of the Deep|qid=2846|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.9|y=57.1
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_DESTROY_MORPHAZ|title=Destroy Morphaz|bracket=50-60|faction=Both|levels=50-54|zone=Azshara|confidence=external|source=polestar|classes=MAGE
level|50|factionOnly=Alliance|note=Maginor Dumas, the Master Mage, stands in the Wizard's Sanctum in Stormwind's Mage Quarter; Dink in Ironforge gives the same quest.
accept|Magecraft|qid=8250|npc=Maginor Dumas|map=Stormwind|mapid=1453|x=49.1|y=87.5|factionOnly=Alliance
level|50|factionOnly=Horde|note=Uthel'nay, one of Orgrimmar's mage trainers in Darkbriar Lodge, gives it; so do Pierce Shackleton in the Undercity and Archmage Shymm in Thunder Bluff.
accept|Magecraft|qid=8250|npc=Uthel'nay|map=Orgrimmar|mapid=1454|x=38.9|y=86.1|factionOnly=Horde
level|51|note=Fly to Talrendis Point (Alliance) or Valormok (Horde). Sanath Lim-yo camps below his master's tower, a short way east of Valormok: from the fork of Azshara's main road at the Ruins of Eldarath, head straight north to the cliffs. Get off your mount before he teleports you up, or the teleport may not take you. A trail with no enemies climbs to Archmage Xylem at the top of the tower; an attendant at the top sends you back down, as often as you like.
turnin|Magecraft|qid=8250|npc=Sanath Lim-yo|map=Azshara|mapid=1447|x=28|y=50.1
accept|Magic Dust|qid=8251|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3|note=Archmage Xylem, in the tower
level|53|note=The blood elves hold the Thalassian Base Camp on the hills of north-eastern Azshara. Blood Elf Surveyors (51-52, Fire Nova up close) and Reclaimers (52-53, Fireball, and they heal and Renew each other) each drop the dust about one time in four; they spot you from far off, so pull at the edges. They come back after 5 1/2 minutes.
complete|Magic Dust|qid=8251|map=Azshara|mapid=1447|x=55.5|y=29.5|era=1|note=Collect 10 Glittering Dust from Blood Elf Surveyor
level|51|note=Back to Sanath Lim-yo, who teleports you up to the tower.
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30
turnin|Magic Dust|qid=8251|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
accept|The Siren's Coral|qid=8252|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
level|52|note=The Spitelash Sirens (level 50-52) walk the ruins and beaches around the Ruins of Eldarath and the bay east of Valormok, often three together, and a few stand inside the Temple of Zin-Malor; each drops a coral about one time in four. The Spitelash Screamers look almost the same but never drop it. Killing the other naga there makes more Sirens appear in their spots. Lingering Highborne ghosts wander the ruins: watch your back.
complete|The Siren's Coral|qid=8252|map=Azshara|mapid=1447|x=36.3|y=48|era=1|note=Collect 6 Enchanted Coral from Spitelash Siren: Enchanted Coral: Spitelash Siren
level|51|note=Back to Sanath Lim-yo and up to the tower.
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30
turnin|The Siren's Coral|qid=8252|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
accept|Destroy Morphaz|qid=8253|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
level|51|note=The Temple of Atal'Hakkar, the Sunken Temple, lies in the Pool of Tears: climb the steps into the sunken building, swim down through it and follow the passage down to the portal. A group of five, level 50-54. Morphaz is not waiting when you arrive. First kill the six troll guardians (elites of 50-52) on the platforms around the upper ring; that opens the way down (the left-hand ramp from the entrance) to Jammal'an the Prophet and Ogom the Wretched in the Pit of Sacrifice. Once Jammal'an dies, two green drakes, Weaver and Dreamscythe, come out and patrol the pit: pull them one at a time. When both are dead, Morphaz (level 52 elite, Acid Breath and Wing Flap) and Hazzas appear together and cannot be split, so fight both. The shard always drops. Hunters, Priests and Rogues of 50 need Morphaz too: a group of them shares one clear.
complete|Destroy Morphaz|qid=8253|map=Swamp of Sorrows|mapid=1435|x=69.9|y=53.6|era=1|note=Collect Arcane Shard: Arcane Shard: Morphaz
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30|note=Back to Azshara, Sanath Lim-yo and the tower. Look at the reward window before you hand in: Classic offered the Arcane Crystal Pendant, the Fire Ruby or the Glacial Spike, and Forever's notes say the choice may be gone.
turnin|Destroy Morphaz|qid=8253|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_DUNGEON_SET_2|title=Sorcerer's Regalia (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=MAGE
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight Magister's Regalia pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=84149|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight Magister's Regalia pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=84157|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=84149|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=84157|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Magister's Bindings: a rare drop from the mobs of Blackrock Spire, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84149|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Magister's Bindings|factionOnly=Alliance
turnin|An Earnest Proposition|qid=84149|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Magister's Bindings: a rare drop from the mobs of Blackrock Spire, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84157|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Magister's Bindings|factionOnly=Horde
turnin|An Earnest Proposition|qid=84157|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|59|factionOnly=Alliance|note=Just Compensation takes your Magister's Belt: a rare drop from the mobs of Stratholme, Blackrock Spire and Scholomance, or the auction house, and your Magister's Gloves: Doctor Theolen Krastinov in Scholomance (about 8%), or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=84165|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=84165|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Magister's Belt; Collect Magister's Gloves|factionOnly=Alliance
turnin|Just Compensation|qid=84165|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Just Compensation takes your Magister's Belt: a rare drop from the mobs of Stratholme, Blackrock Spire and Scholomance, or the auction house, and your Magister's Gloves: Doctor Theolen Krastinov in Scholomance (about 8%), or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=84173|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=84173|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Magister's Belt; Collect Magister's Gloves|factionOnly=Horde
turnin|Just Compensation|qid=84173|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Magister's Leggings you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Magister's Boots: Hearthsinger Forresten in Stratholme (about 14%), your Magister's Leggings: Baron Rivendare in Stratholme (about 11%), and your Magister's Mantle: Ras Frostwhisper in Scholomance (about 16%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=84181|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=84189|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=84181|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Magister's Boots; Collect Magister's Leggings; Collect Magister's Mantle|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=84181|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=84189|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Magister's Boots; Collect Magister's Leggings; Collect Magister's Mantle|factionOnly=Horde
turnin|Anthion's Parting Words|qid=84189|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8962|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Hive'Regal, the silithid hive in south-eastern Silithus, the Hive'Regal silithid (level 59-61 elites) drop the Druidical Remains (players report anything from 5 to 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8962|map=Silithus|mapid=1451|x=59|y=86.1|era=1|note=Collect Druidical Remains from Hive'Regal Ambusher
turnin|Components of Importance|qid=8962|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8966|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Mor Grayhoof to War Master Voone's room in Lower Blackrock Spire, in Blackrock Mountain: clear the room and Voone first. Use the brazier there, kill Mor Grayhoof and loot the piece. He is an elite druid spirit: interrupt his heals and step out of his storm. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Mor Grayhoof|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Left Piece of Lord Valthalak's Amulet|qid=8966|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Mor Grayhoof; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8966|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8987|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Tyr's Hand, the Scarlet town in the south-east of the Eastern Plaguelands, the Scarlet Praetorians (level 56-57 elites) of its upper courtyard drop the Brilliant Sword of Zealotry (a rare drop: up to about 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8987|map=Eastern Plaguelands|mapid=1423|x=75.8|y=72.1|note=Collect Brilliant Sword of Zealotry from Scarlet Praetorian
turnin|More Components of Importance|qid=8987|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8991|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Jarien and Sothos to Balnazzar's chamber at the end of Stratholme's Scarlet side, through the main gate: clear to it first. Use the brazier there, kill Jarien and Sothos and loot the piece. Both are elites: Jarien cleaves, so tank him facing away; Sothos fears. When one falls the other's spirit fights on. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Jarien and Sothos|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4
complete|The Right Piece of Lord Valthalak's Amulet|qid=8991|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Kill Jarien; Kill Sothos; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8991|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Magister's Crown: Darkmaster Gandling in Scholomance (about 13%), and your Magister's Robes: General Drakkisath in Upper Blackrock Spire (about 11%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=84197|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=84197|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Magister's Crown; Collect Magister's Robes|factionOnly=Alliance
turnin|Saving the Best for Last|qid=84197|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Magister's Crown: Darkmaster Gandling in Scholomance (about 13%), and your Magister's Robes: General Drakkisath in Upper Blackrock Spire (about 11%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=84205|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=84205|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Magister's Crown; Collect Magister's Robes|factionOnly=Horde
turnin|Saving the Best for Last|qid=84205|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_JU_JU_HEAPS|title=Ley or Arcane Staff or Orb (Horde)|bracket=10-20|faction=Horde|levels=10-12|zone=Durotar|confidence=external|source=polestar|classes=MAGE
level|10|race=Orc,Troll|note=Un'thuwa, the troll mage trainer, stands in Sen'jin Village on the Durotar coast south of Razor Hill. Orcs coming from Orgrimmar can take Speak with Un'thuwa from Uthel'nay in the Valley of Spirits first; it is only a pointer and Un'thuwa gives Ju-Ju Heaps without it. Taking it shuts out the Undercity's Balnir Farmstead.
accept|Ju-Ju Heaps|qid=1884|npc=Un'Thuwa|map=Durotar|mapid=1411|x=56.2|y=75.1|note=Un'thuwa|race=Orc,Troll
level|10|race=Scourge|note=At 10 Cain Firesong, the Brill mage trainer upstairs in the Gallows' End Tavern, sends you to Anastasia Hartwell in the Undercity. Taking it shuts out Ju-Ju Heaps; if Speak with Un'thuwa (from Orgrimmar or Thunder Bluff) is in your log, abandon it first or Cain Firesong cannot give you this one. (A Troll who took this one in Brill follows the Balnir steps; an Undead who took Ju-Ju Heaps in Sen'jin, the Echo Isles steps.)
accept|Speak with Anastasia|qid=1881|npc=Cain Firesong|map=Tirisfal Glades|mapid=1420|x=61.9|y=52.5|race=Scourge
complete|Ju-Ju Heaps|qid=1884|map=Durotar|mapid=1411|x=67.8|y=84.3|era=1|note=Wade across the shallows south-east of Sen'jin to the main Echo Isle, where Zalazane (level 10) holds his camp with Hexed and Voodoo Trolls (level 8). The heaps you can click are the skull piles inside the raised huts around his camp, one hut holding two, more in the huts to the north; the skulls lying on the ground outside cannot be clicked. Destroy four. There are seven and each comes back 30 seconds after it is destroyed. Click Ju-Ju Heap: Ju-Ju Heap, four of them|race=Orc,Troll,Scourge
turnin|Ju-Ju Heaps|qid=1884|npc=Un'Thuwa|map=Durotar|mapid=1411|x=56.2|y=75.1|note=The orb is an off-hand for a one-hand weapon; the staff is a two-hander. Un'thuwa: Ley Orb or Ley Staff|race=Orc,Troll,Scourge
turnin|Speak with Anastasia|qid=1881|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=85|y=10.3|race=Scourge,Troll|note=Walk south from Brill to the Ruins of Lordaeron and take the lift down into the Undercity. Anastasia stands in the Magic Quarter, the north-east ring of the city.
accept|The Balnir Farmstead|qid=1882|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=85|y=10.5|race=Scourge,Troll
complete|The Balnir Farmstead|qid=1882|map=Tirisfal Glades|mapid=1420|x=77.5|y=61.8|era=1|note=The Balnir Farmstead lies south-east of Brill, south of the road east to the Bulwark. The snapdragons grow in the farm's garden and look more like bushes than flowers; any of them will do and you need no Herbalism. They come back within seconds. Collect Balnir Snapdragons|race=Scourge,Troll
turnin|The Balnir Farmstead|qid=1882|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=85|y=10.3|note=Anastasia Hartwell: Arcane Orb or Arcane Staff|race=Scourge,Troll
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_MAGES_WAND|title=Mage's Wand|bracket=30-40|faction=Both|levels=30-40|zone=Dustwallow Marsh|confidence=external|source=polestar|classes=MAGE
level|30|factionOnly=Alliance|note=Jennea Cannon at the top of the Wizard's Sanctum, Stormwind's Mage Quarter, sends you to Tabetha; Bink in Ironforge gives the same quest.
accept|Journey to the Marsh|qid=1947|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86|factionOnly=Alliance
level|30|factionOnly=Horde|note=Deino, one of Orgrimmar's mage trainers in Darkbriar Lodge, sends you to Tabetha; Anastasia Hartwell in the Undercity and Ursyn Ghull in Thunder Bluff give the same quest.
accept|Journey to the Marsh|qid=1947|npc=Deino|map=Orgrimmar|mapid=1454|x=38.4|y=86|factionOnly=Horde
level|39|note=Tabetha, a hermit, lives in a cottage deep in the marsh west of Theramore, just north of the Stonemaul Ruins. Level 38-41 elites roam the east side of her farm, and swimming in passes level 42 Muckshells: come in from the west along the road from the Barrens. Her cottage is no refuge: mobs follow you inside. Take both her quests.
turnin|Journey to the Marsh|qid=1947|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.9|y=57.1
accept|Hidden Secrets|qid=1949|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
accept|Items of Power|qid=1948|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
turnin|Hidden Secrets|qid=1949|npc=Magus Tirth|map=Thousand Needles|mapid=1441|x=78.2|y=75.7|note=Magus Tirth spends his days at the race track in the Shimmering Flats, south-east Thousand Needles.
accept|Get the Scoop|qid=1950|npc=Magus Tirth|map=Thousand Needles|mapid=1441|x=78.2|y=75.7
level|39|note=Tirth's apprentice is "Plucky" Johnson, a small grey chicken pecking around the foot of the race track's lookout tower; at night type /target plucky. Target him and type /beckon (not /chicken or /wave): he turns human for a moment. Talk to him and ask for the phrase. Do not attack him. If he is gone, he is back within 5 minutes.
complete|Get the Scoop|qid=1950|map=Thousand Needles|mapid=1441|x=79.6|y=75.6|era=1|note="Plucky" Johnson
turnin|Get the Scoop|qid=1950|npc=Magus Tirth|map=Thousand Needles|mapid=1441|x=78.2|y=75.7
accept|Rituals of Power|qid=1951|npc=Magus Tirth|map=Thousand Needles|mapid=1441|x=78.2|y=75.7
level|40|note=The Witherbark trolls (level 30-36) hold the villages in south-eastern Arathi and south of Hammerfall; every kind of them drops a Witherbark Totem Stick about two times in five: you need ten. Then go to the Circle of Outer Binding (the outer one, not the Inner circle). Three elementals (level 33-39) stand around its middle stone: pull them one at a time and clear them first. Stand at the middle stone and use a totem stick; about ten seconds later the Bolt Charged Bramble forms on the stone: click it. If you die before you pick it up, the bramble and the sticks are lost and you need ten more.
note|Collect 10 Witherbark Totem Stick from Witherbark Troll|map=Arathi Highlands|mapid=1417|x=42.9|y=45.7|era=1
complete|Items of Power|qid=1948|map=Arathi Highlands|mapid=1417|x=52|y=50.7|era=1|note=Use Witherbark Totem Stick: at the middle stone of the Circle of Outer Binding; Collect Bolt Charged Bramble
level|40|note=Tabetha also wants one Jade, a green gem. Miners sometimes find one in ore veins; the Auction House sells it; the Torn Fin Coastrunners on the coast south-west of Southshore drop one about every fifth kill. Do not sell it to a vendor by mistake.
complete|Items of Power|qid=1948|map=Arathi Highlands|mapid=1417|x=54.3|y=50.4|era=1|note=Collect Jade
level|40|note=Tirth sold the book to the Scarlet Crusade. The Scarlet Monastery stands in north-eastern Tirisfal Glades; take the Library wing with a group of five. The book is in the last long hallway, the one that ends in Arcanist Doan's round room: on the left-hand shelf as you face his room, next to the Compendium of the Fallen. Take the thick, highlighted blue book sticking out of the shelf; a magnifying-glass cursor means a book you can only read.
complete|Rituals of Power|qid=1951|map=Tirisfal Glades|mapid=1420|x=82.6|y=33.8|era=1|note=Collect Rituals of Power: Rituals of Power: Scarlet Monastery Library
turnin|Rituals of Power|qid=1951|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.9|y=57.1|note=Back to Tabetha. With both quests handed in she starts the ritual: wait a few seconds, then talk to her again and pick your wand: Icefury (frost), Nether Force (arcane) or Ragefire (fire).
turnin|Items of Power|qid=1948|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
accept|Mage's Wand|qid=1952|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
turnin|Mage's Wand|qid=1952|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1|note=Mage's Wand
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_MANAWEAVE_ROBE|title=Manaweave Robe|bracket=10-20|faction=Alliance|levels=15-17|zone=Stormwind City|confidence=external|source=polestar|classes=MAGE
level|15|race=Human,Skyborne|note=Zaldimar Wefhellt is the Goldshire mage trainer, upstairs in the Lion's Pride Inn.
accept|Report to Jennea|qid=1919|npc=Zaldimar Wefhellt|map=Elwynn Forest|mapid=1429|x=43.3|y=66.2|race=Human,Skyborne
level|15|race=Gnome|note=Dink teaches mages in Ironforge's Mystic Ward. Take the Deeprun Tram from Tinker Town to Stormwind afterwards.
accept|Report to Jennea|qid=1919|npc=Dink|map=Ironforge|mapid=1455|x=26.9|y=8.4|race=Gnome
turnin|Report to Jennea|qid=1919|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86|note=Jennea Cannon stands at the top of the Wizard's Sanctum, the violet tower of the Mage Quarter: climb the spiral ramp and take the portal near the top. The Chest of Containment Coffers and the Cantation of Manifestation lie on the table behind her (both come back 5 minutes after someone takes them). You hand both in at the end, so keep them.
accept|Investigate the Blue Recluse|qid=1920|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86.2
complete|Investigate the Blue Recluse|qid=1920|map=Stormwind|mapid=1453|x=49.5|y=86.1|note=Collect Chest of Containment Coffers; Collect Cantation of Manifestation
level|16|note=The Blue Recluse is the tavern in the Mage Quarter. Read the Cantation of Manifestation inside to make the invisible Rift Spawns (level 16-17) show: in the basement it brings out one, on the balcony or in the kitchen two, in the main room or by the door three, so read it downstairs. They hit hard and break out of Frost Nova fast. Beat one down: it does not die but sits stunned with a spiral over its head; use the Chest of Containment Coffers on it while it is stunned, then click the Filled Containment Coffer it leaves on the floor (clicking before it appears wastes a charge). You need three, and the cantation works only once every 5 minutes (logging out does not reset it), so plan on three rounds.
complete|Investigate the Blue Recluse|qid=1920|map=Stormwind|mapid=1453|x=51.3|y=93.3|note=Collect 3 Filled Containment Coffer
turnin|Investigate the Blue Recluse|qid=1920|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86.2
accept|Gathering Materials|qid=1921|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86.2
complete|Gathering Materials|qid=1921|map=Stormwind|mapid=1453|x=61.2|y=71.3|note=Any humanoid drops Linen Cloth, and the Tunnel Rats in the Silver Stream Mine drop it while you gather the gems; the Auction House in the Trade District sells it. You hand in ten. Collect 10 Linen Cloth from Old Town Thug: Linen Cloth: humanoids, or the Auction House
complete|Gathering Materials|qid=1921|map=Loch Modan|mapid=1432|x=35.5|y=24.1|era=1|note=Take the Deeprun Tram to Ironforge, then the road east through the South Gate tunnel into Loch Modan. The Silver Stream Mine is at the north end of the loch, north of Thelsamar; Tunnel Rat kobolds hold it. The gems come only from the tall stacked Miners' League Crates (the cursor shows a cog over them; single boxes hold nothing): every crate gives one, there are fourteen and they come back after 3 to 5 minutes. You may have to go as deep as the end chamber for six. The same crates serve the dwarves' Filthy Paws quest. Collect 6 Charged Rift Gem from Miners' League Crates: Charged Rift Gem: Miners' League Crates
turnin|Gathering Materials|qid=1921|npc=Wynne Larson|map=Stormwind|mapid=1453|x=52|y=83.6|note=Back to Stormwind by the tram. Wynne Larson works at Larson Clothiers in the Mage Quarter.
accept|Manaweave Robe|qid=1941|npc=Wynne Larson|map=Stormwind|mapid=1453|x=52.1|y=83.5
turnin|Manaweave Robe|qid=1941|npc=Wynne Larson|map=Stormwind|mapid=1453|x=52.1|y=83.5|note=Wynne Larson: Manaweave Robe
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_NETHER_LACE_GARMENT|title=Nether-lace Garment|bracket=20-30|faction=Horde|levels=26-30|zone=Orgrimmar|confidence=external|source=polestar|races=Orc,Scourge,Troll|classes=MAGE
level|26|note=Anastasia Hartwell stands in the Undercity's Magic Quarter. Orcs and Trolls use Teleport: Undercity or take the zeppelin from Orgrimmar to Tirisfal Glades for her.
accept|Speak with Deino|qid=1943|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=85|y=10.3
turnin|Speak with Deino|qid=1943|npc=Deino|map=Orgrimmar|mapid=1454|x=38.4|y=86|note=Take the zeppelin to Orgrimmar (or use Teleport: Orgrimmar, which lands you on the upper floor of Darkbriar Lodge). Deino stands with the mage trainers on the lower floor of Darkbriar Lodge in the Valley of Spirits. She hands you Deino's Flask.
accept|Waters of Xavian|qid=1944|npc=Deino|map=Orgrimmar|mapid=1454|x=38.3|y=86
complete|Waters of Xavian|qid=1944|map=Ashenvale|mapid=1440|x=76.3|y=41.5|era=1|note=Fly to Splintertree Post and swim north up the river past the big lake to its far northern end, where the zone text reads Xavian; satyrs hold the ruins around it and a few river beasts are in the way. Swim right in under the highest waterfall until you touch the rock wall, then use the flask (you can stay in the water). The waterfalls on the western Falfarren fork do not work. Use Deino's Flask: Deino's Flask, under the falls; Collect Xavian Water Sample from Xavian Waterfall
turnin|Waters of Xavian|qid=1944|npc=Deino|map=Orgrimmar|mapid=1454|x=38.4|y=86
accept|Laughing Sisters|qid=1945|npc=Deino|map=Orgrimmar|mapid=1454|x=38.3|y=86
complete|Laughing Sisters|qid=1945|map=Ashenvale|mapid=1440|x=59.9|y=54.4|era=1|note=The Laughing Sisters, dryads of level 24-25, roam around the Raynewood Retreat in central Ashenvale; every one drops a hair and they come back after 5 minutes. They often resist fire (and some frost and shadow): arcane spells land best. Each runs for help at low health. Keep clear of the guards by the white tower of the retreat, who hit hard. Collect 12 Laughing Sister's Hair from Laughing Sister
turnin|Laughing Sisters|qid=1945|npc=Kil'hala|map=Barrens|mapid=1413|x=52.2|y=31.8|note=Kil'hala, a troll tailor, works at the Crossroads. The robe gives intellect, stamina and spirit; the tunic more intellect and stamina but no spirit.
accept|Nether-lace Garment|qid=1946|npc=Kil'hala|map=Barrens|mapid=1413|x=52.2|y=31.8
turnin|Nether-lace Garment|qid=1946|npc=Kil'hala|map=Barrens|mapid=1413|x=52.2|y=31.8|note=Nether-lace Garment
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_POLYMORPH_PIG|title=Polymorph: Pig|bracket=60|faction=Both|levels=60-60|zone=Azshara|confidence=external|source=polestar|classes=MAGE
level|60|note=Fly to Talrendis Point (Alliance) or Valormok (Horde). Sanath Lim-yo camps below Archmage Xylem's tower, a short way east of Valormok: from the fork of Azshara's main road at the Ruins of Eldarath, head straight north to the cliffs. Dismount, and he teleports you up; a trail climbs to the Archmage at the top of the tower.
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30
accept|Warlord Krellian|qid=9362|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
complete|Warlord Krellian|qid=9362|map=Azshara|mapid=1447|x=41|y=53|era=1|note=Warlord Krellian (level 55, not elite, Strike and Demoralizing Roar) hides behind his Spitelash guards in the Temple of Zin-Malor, the biggest building in the middle of the Ruins of Eldarath. He always drops the Prismatic Shell and is back 5 1/2 minutes after a kill. Leave any raid group first: a raid gets no credit, a party is fine. Collect Prismatic Shell from Warlord Krellian: Prismatic Shell: Warlord Krellian
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30|note=Back to Sanath Lim-yo and up to the tower. Xylem hands the shell back with the next quest: keep it in your bags.
turnin|Warlord Krellian|qid=9362|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
accept|Fragmented Magic|qid=9364|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
complete|Fragmented Magic|qid=9364|map=Azshara|mapid=1447|x=29.9|y=53.5|era=1|note=Back to the Ruins of Eldarath, full of Spitelash naga. Cast your sheep Polymorph (the turtle one does nothing) on a naga and wait a few seconds: it splits into two to six Polymorph Clones of about 150 health that run off fast. Stand next to the sheep and hit them the moment they appear with Frost Nova and Arcane Explosion. Fifty clones are needed, so it takes a while; not in a raid group. Kill 50 Polymorph Clone
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30|note=Back to Sanath Lim-yo and up to the tower.
turnin|Fragmented Magic|qid=9364|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3|note=Archmage Xylem: Polymorph (pig)
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_SPELLFIRE_ROBES|title=Spellfire Robes|bracket=10-20|faction=Horde|levels=15-18|zone=Undercity|confidence=external|source=polestar|classes=MAGE
level|15|race=Orc,Troll|note=Uthel'nay is one of Orgrimmar's mage trainers, in Darkbriar Lodge in the Valley of Spirits. Then take the zeppelin to Tirisfal Glades from the tower outside Orgrimmar's main gate.
accept|Report to Anastasia|qid=1959|npc=Uthel'nay|map=Orgrimmar|mapid=1454|x=38.9|y=86.1|race=Orc,Troll
level|15|race=Scourge|note=Cain Firesong is the Brill mage trainer, upstairs in the Gallows' End Tavern: take the stairs inside, the arrow cannot tell the floors apart.
accept|Report to Anastasia|qid=1959|npc=Cain Firesong|map=Tirisfal Glades|mapid=1420|x=61.9|y=52.5|race=Scourge
turnin|Report to Anastasia|qid=1959|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=85|y=10.3|note=Anastasia Hartwell stands in the Magic Quarter. The Chest of Containment Coffers and the Cantation of Manifestation lie on the ledge behind her (both come back 5 minutes after someone takes them). You hand both in at the end, so keep them.
accept|Investigate the Alchemist Shop|qid=1960|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=85|y=10.5
complete|Investigate the Alchemist Shop|qid=1960|map=Undercity|mapid=1458|x=85|y=10.4|era=1|note=Collect Chest of Containment Coffers; Collect Cantation of Manifestation
level|16|note=Algernon's alchemist shop is in the Apothecarium. Stand on the steps or the bridge outside the shop and read the Cantation of Manifestation: up to four invisible Rift Spawns (level 16-17) appear and attack at once, and the city guards do not help. Hit one with a single-target spell and back off over the bridge: the others give up and fade, the one you hit follows. Beat it down on the shop's half of the bridge (past halfway the coffer will not work on it) until it stops fighting and sits stunned under a spiral, use the Chest of Containment Coffers on it, then click the Filled Containment Coffer once it appears on the floor (clicking too early wastes a charge). Three are needed.
complete|Investigate the Alchemist Shop|qid=1960|map=Undercity|mapid=1458|x=53.2|y=74.5|era=1|note=Collect 3 Filled Containment Coffer
turnin|Investigate the Alchemist Shop|qid=1960|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=84.7|y=10.4
accept|Gathering Materials|qid=1961|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=84.7|y=10.4
level|17|note=Leave the Undercity and follow the road south through Silverpine Forest. Every Dalaran human drops a Dalaran Mana Gem four times in five, and Linen Cloth too: the easiest are the Dalaran Apprentices (level 13-14, Frostbolt) on the hills south-east of the Sepulcher, either side of the road south; deeper in, the walled town of Ambermill in south-east Silverpine has Watchers (18-19, Fire Shield and Flamestrike) and Wizards (19-20, Frost Nova) that come back every 4 1/2 minutes and run for help at low health, so pull at the edge. Ten Linen Cloth also come from any humanoid or the Undercity Auction House.
complete|Gathering Materials|qid=1961|map=Silverpine Forest|mapid=1421|x=52.2|y=64.5|era=1|note=Collect 6 Dalaran Mana Gem from Dalaran Apprentice; Collect 10 Linen Cloth from Dalaran Apprentice
turnin|Gathering Materials|qid=1961|npc=Josef Gregorian|map=Undercity|mapid=1458|x=70.5|y=30.4|note=Back to the Undercity. Josef Gregorian, Victor Ward and Rhiannon Davis keep the tailor's shop in the Magic Quarter. Hand the gems and cloth to Josef Gregorian and let the three of them talk for a moment; then Josef Gregorian offers Spellfire Robes: take it and hand it straight back to him for the robe.
accept|Spellfire Robes|qid=1962|npc=Josef Gregorian|map=Undercity|mapid=1458|x=70.5|y=30.4
turnin|Spellfire Robes|qid=1962|npc=Josef Gregorian|map=Undercity|mapid=1458|x=70.5|y=30.4|note=Lesser Spellfire Robes
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_STAFF_OR_ORB_ALLIANCE|title=Ley or Arcane Staff or Orb (Alliance)|bracket=10-20|faction=Alliance|levels=10-15|zone=Elwynn Forest|confidence=external|source=polestar|classes=MAGE
level|10|race=Skyborne|note=At 10 Anathamaas Aetherwind, the Valanaar mage trainer, sends you to Belann Windwood, the staff merchant a few steps away in the same town.
accept|Speak with Belann|qid=93791|npc=Anathamaas Aetherwind|map=Zephras Isle|mapid=2521|x=65.9|y=80.6|race=Skyborne
turnin|Speak with Belann|qid=93791|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|race=Skyborne
accept|Boughs in the Wind|qid=93797|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|race=Skyborne
complete|Boughs in the Wind|qid=93797|map=Zephras Isle|mapid=2521|x=48.6|y=67.6|note=The bough lies on the ground among the Windstone Formations, the wind shrine on the rise west of Fillion's camp, south of Falaath Village. It does not sparkle, so look at the ground by the stones; there are two spots for it. Collect Wind-Infused Bough|race=Skyborne
turnin|Boughs in the Wind|qid=93797|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|note=Belann Windwood: Windbough Wand|race=Skyborne
note|Mirror Lake (the next steps) waits for you with Jennea Cannon in Stormwind, at about 15.|race=Skyborne
level|10|race=Human|note=At 10 Zaldimar Wefhellt, the Goldshire mage trainer, upstairs in the Lion's Pride Inn, sends you to Jennea Cannon in Stormwind. Taking it shuts out Speak with Bink, the Kharanos trainer's errand; Mirror Lake and Bink's Gizmonitor shut out each other, so you get one staff or orb.
accept|Speak with Jennea|qid=1860|npc=Zaldimar Wefhellt|map=Elwynn Forest|mapid=1429|x=43.3|y=66.2|race=Human
level|10|race=Gnome|note=At 10 Magis Sparkmantle, the Kharanos mage trainer in the Thunderbrew Distillery, sends you to Bink in Ironforge. Taking it shuts out Speak with Jennea, the Goldshire trainer's errand; Bink's Gizmonitor and Jennea Cannon's Mirror Lake shut out each other, so you get one staff or orb. (A Gnome who took Zaldimar Wefhellt's quest in Goldshire instead follows the Mirror Lake steps; a Human who took this one, the Gizmonitor steps.)
accept|Speak with Bink|qid=1879|npc=Magis Sparkmantle|map=Dun Morogh|mapid=1426|x=47.4|y=52|race=Gnome
turnin|Speak with Jennea|qid=1860|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86|race=Human,Gnome|note=Follow the road north into Stormwind and west to the Mage Quarter. Jennea Cannon stands at the top of the Wizard's Sanctum, the tall violet tower: climb the spiral ramp and step into the portal near the top, which puts you beside her. She hands you Jennea's Flask. Skyborne mages take Mirror Lake from her when they first reach Stormwind, at about 15.
accept|Mirror Lake|qid=1861|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86.2|race=Human,Gnome,Skyborne
complete|Mirror Lake|qid=1861|map=Elwynn Forest|mapid=1429|x=28.6|y=61.4|era=1|note=Leave Stormwind by the main gate and head south-west to the waterfall that feeds Mirror Lake. Wade in under the falling water to the rock behind it and use Jennea's Flask there (a 5 second cast); it fails anywhere else. Level 10 Defias casters stand on the rocks either side of the falls and shoot from range: pull them one at a time or fill the flask from the water. Use Jennea's Flask: Jennea's Flask, under the falls; Collect Mirror Lake Water Sample from Mirror Lake Waterwall|race=Human,Gnome,Skyborne
turnin|Mirror Lake|qid=1861|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.5|y=86|note=Back up the Wizard's Sanctum and through the portal. The orb is an off-hand for a one-hand weapon; the staff is a two-hander. Jennea Cannon: Ley Orb or Ley Staff|race=Human,Gnome,Skyborne
turnin|Speak with Bink|qid=1879|npc=Bink|map=Ironforge|mapid=1455|x=26.9|y=8.3|race=Human,Gnome|note=Bink teaches mages in the Mystic Ward, at the back of Ironforge past the Hall of Mysteries.
accept|Mage-tastic Gizmonitor|qid=1880|npc=Bink|map=Ironforge|mapid=1455|x=26.9|y=8.4|race=Human,Gnome
note|Click Bink's Toolbox|map=Dun Morogh|mapid=1426|x=27.7|y=36.4|era=1|race=Human,Gnome|note=Head west along the road to Gnomeregan. Just north of its entrance stand two huts; the toolbox is in the taller, eastern one, the hut with the lift: a small grey box on the ground floor, half under the table beside the lift. Leper Gnomes (level 8) guard the huts: pull them singly. There is only one toolbox and it takes 15 minutes to come back after someone opens it, so wait nearby if it is gone.
complete|Mage-tastic Gizmonitor|qid=1880|map=Dun Morogh|mapid=1426|x=27.7|y=36.4|era=1|note=Collect Mage-tastic Gizmonitor from Bink's Toolbox|race=Human,Gnome
turnin|Mage-tastic Gizmonitor|qid=1880|npc=Bink|map=Ironforge|mapid=1455|x=26.9|y=8.3|note=Bink: Arcane Orb or Arcane Staff|race=Human,Gnome
accept|Speak with Belann|qid=93791|npc=Anathamaas Aetherwind|map=Zephras Isle|mapid=2521|x=65.9|y=80.6|race=Human,Gnome|note=Belann Windwood's quest is open to Human and Gnome mages too, if you ever visit Valanaar on Zephras Isle, the Skyborne home: Anathamaas Aetherwind, the town's mage trainer, sends you to Belann Windwood next door, who wants a Wind-Infused Bough from the ground by the Windstone Formations south of Falaath Village, for the Windbough Wand. It does not shut out the staff or the orb.
turnin|Speak with Belann|qid=93791|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|race=Human,Gnome
accept|Boughs in the Wind|qid=93797|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|race=Human,Gnome
complete|Boughs in the Wind|qid=93797|map=Zephras Isle|mapid=2521|x=48.6|y=67.6|note=Collect Wind-Infused Bough|race=Human,Gnome
turnin|Boughs in the Wind|qid=93797|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|note=Belann Windwood: Windbough Wand|race=Human,Gnome
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_TELEPORTS_ALLIANCE|title=Teleports and Portals (Alliance)|bracket=20-30|faction=Alliance|levels=20-50|zone=Stormwind City|confidence=external|source=polestar|classes=MAGE
level|20|note=At 20 go to the Wizard's Sanctum, the violet tower of Stormwind's Mage Quarter. Larimaine Purdue, the portal trainer, stands at the very top: climb the spiral ramp and take the portal near the top. She teaches Teleport: Stormwind for 20 silver. Every teleport burns one Rune of Teleportation (10 silver at any reagent vendor; Owen Vaughn sells them at the foot of the tower), so carry a few.
note|Teleport: Stormwind
train|Train at your class trainer|npc=Larimaine Purdue|map=Stormwind|mapid=1453|x=50.2|y=86|note=Larimaine Purdue: Teleport: Stormwind
note|Buy 5 Rune of Teleportation|map=Stormwind|mapid=1453|x=47.5|y=82.2|note=Rune of Teleportation, 10s each
note|Teleport: Ironforge|note=Take the Deeprun Tram from Stormwind's Dwarven District to Ironforge. Milstaff Stormeye, the portal trainer, stands with the mage trainers in the Mystic Ward at the back of the city: Teleport: Ironforge, 20 silver.
train|Train at your class trainer|npc=Milstaff Stormeye|map=Ironforge|mapid=1455|x=25.6|y=7.5|note=Milstaff Stormeye: Teleport: Ironforge
level|30|note=At 30. Take the boat from Stormwind Harbor to Auberdine in Darkshore, then the boat to Rut'theran Village and the pink portal up into Darnassus. Elissa Dumas, the portal trainer, teaches Teleport: Darnassus for 80 silver.
note|Teleport: Darnassus
train|Train at your class trainer|npc=Elissa Dumas|map=Darnassus|mapid=1457|x=40.4|y=82.2|note=Elissa Dumas: Teleport: Darnassus
level|40|note=At 40 the portal trainers teach the portals: a gateway your whole group can step through, for 1 gold 50 silver each. Each portal burns one Rune of Portals (20 silver at any reagent vendor). Larimaine Purdue has Portal: Stormwind at the top of the Wizard's Sanctum; then the tram to Milstaff Stormeye in Ironforge's Mystic Ward for Portal: Ironforge.
note|Portals to Stormwind and Ironforge
train|Train at your class trainer|npc=Larimaine Purdue|map=Stormwind|mapid=1453|x=50.2|y=86|note=Larimaine Purdue: Portal: Stormwind
note|Buy 5 Rune of Portals|map=Stormwind|mapid=1453|x=47.5|y=82.2|note=Rune of Portals, 20s each
train|Train at your class trainer|npc=Milstaff Stormeye|map=Ironforge|mapid=1455|x=25.6|y=7.5|note=Milstaff Stormeye, Ironforge: Portal: Ironforge
level|50|note=At 50 Elissa Dumas in Darnassus teaches the last one, Portal: Darnassus, for 3 gold 20 silver. Teleport: Darnassus gets there.
note|Portal: Darnassus
train|Train at your class trainer|npc=Elissa Dumas|map=Darnassus|mapid=1457|x=40.4|y=82.2|note=Elissa Dumas: Portal: Darnassus
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_TELEPORTS_HORDE|title=Teleports and Portals (Horde)|bracket=20-30|faction=Horde|levels=20-50|zone=Orgrimmar|confidence=external|source=polestar|classes=MAGE
level|20|note=At 20 go to Darkbriar Lodge in Orgrimmar's Valley of Spirits, where the mage trainers live. Thuul, the portal trainer, stands on the upper floor and teaches Teleport: Orgrimmar for 20 silver. Every teleport burns one Rune of Teleportation (10 silver at any reagent vendor), so carry a few.
note|Teleport: Orgrimmar
train|Train at your class trainer|npc=Thuul|map=Orgrimmar|mapid=1454|x=38.5|y=85.4|note=Thuul: Teleport: Orgrimmar
note|Buy 5 Rune of Teleportation|map=Orgrimmar|mapid=1454|x=38|y=64.2|note=Rune of Teleportation, 10s each
note|Teleport: Undercity|note=Take the zeppelin from the tower outside Orgrimmar's gate to Tirisfal Glades and walk into the Undercity. Lexington Mortaim, the portal trainer, stands in the Magic Quarter with the mage trainers: Teleport: Undercity, 20 silver. Hannah Akeley beside him sells the runes.
train|Train at your class trainer|npc=Lexington Mortaim|map=Undercity|mapid=1458|x=84.1|y=15.8|note=Lexington Mortaim: Teleport: Undercity
level|30|note=At 30. Thunder Bluff is in Mulgore: fly there from Orgrimmar or the Crossroads. Birgitte Cranston, the portal trainer, stands with the mage trainers in the Pools of Vision, the cave under Spirit Rise: go down inside, the arrow cannot tell the floors apart. She teaches Teleport: Thunder Bluff for 80 silver.
note|Teleport: Thunder Bluff
train|Train at your class trainer|npc=Birgitte Cranston|map=Thunder Bluff|mapid=1456|x=22.3|y=16.9|note=Birgitte Cranston: Teleport: Thunder Bluff
level|40|note=At 40 the portal trainers teach the portals: a gateway your whole group can step through, for 1 gold 50 silver each. Each portal burns one Rune of Portals (20 silver at any reagent vendor). Thuul in Darkbriar Lodge has Portal: Orgrimmar; teleport to the Undercity for Lexington Mortaim's Portal: Undercity.
note|Portals to Orgrimmar and the Undercity
train|Train at your class trainer|npc=Thuul|map=Orgrimmar|mapid=1454|x=38.5|y=85.4|note=Thuul: Portal: Orgrimmar
note|Buy 5 Rune of Portals|map=Orgrimmar|mapid=1454|x=38|y=64.2|note=Rune of Portals, 20s each
train|Train at your class trainer|npc=Lexington Mortaim|map=Undercity|mapid=1458|x=84.1|y=15.8|note=Lexington Mortaim, Undercity: Portal: Undercity
level|50|note=At 50 Birgitte Cranston, down in the Pools of Vision under Spirit Rise in Thunder Bluff, teaches the last one, Portal: Thunder Bluff, for 3 gold 20 silver. Teleport: Thunder Bluff gets there.
note|Portal: Thunder Bluff
train|Train at your class trainer|npc=Birgitte Cranston|map=Thunder Bluff|mapid=1456|x=22.3|y=16.9|note=Birgitte Cranston: Portal: Thunder Bluff
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PALADIN_CLOAK_OF_THE_DIVINE_STORM|title=Cloak of the Divine Storm|bracket=20-30|faction=Alliance|levels=22-30|zone=Darkshore|confidence=external|source=polestar|classes=PALADIN
level|22|note=The Strange Orb is at the top of the Tower of Althalaxx in northern Darkshore. The Dark Strand Fanatics around it are easy (level 16-17), but four Dark Strand Voidcallers (level 28-29) stand in the tower on the way to the orb: each calls a voidwalker and casts Shadow Bolt from range. At 22-25 a friend or two helps, and a wall to step behind makes them come to you. The Strange Orb's Althalaxx Orb starts the quest, and three later quests need it, up to the Spear of Mannoroth.
accept|A Strange Artifact|qid=78088|npc=Strange Orb|map=Darkshore|mapid=1439|x=56.2|y=26.5|era=1|why=Starts at an object: Strange Orb|note=Strange Orb atop the Tower of Althalaxx: right-click the Althalaxx Orb it gives
turnin|A Strange Artifact|qid=78088|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7|note=Delgren the Purifier stands at Maestra's Post in western Ashenvale, south of the Darkshore road. He sends you to Stormwind with the orb.
accept|Advice From Stormwind|qid=78089|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7
turnin|Advice From Stormwind|qid=78089|npc=Katherine the Pure|map=Stormwind|mapid=1453|x=48.6|y=49.1|note=Katherine the Pure stands in the Cathedral of Light; she sends you to a warlock for a second opinion.
accept|A Second Opinion|qid=78090|npc=Katherine the Pure|map=Stormwind|mapid=1453|x=48.5|y=49.2
level|29|note=Ursula Deline, the warlock trainer, is in the Mage Quarter's warlock sanctum, down in the Slaughtered Lamb's cellar. She wants 14 Summoner's Salt to read the orb.
turnin|A Second Opinion|qid=78090|npc=Ursula Deline|map=Stormwind|mapid=1453|x=39.9|y=84.2
accept|Earning Your Salt|qid=78091|npc=Ursula Deline|map=Stormwind|mapid=1453|x=39.9|y=84.2
level|30|note=The Blackrock Summoners, Champions and Trackers (level 22-25, not elite) camp in the north-west of Redridge and drop the Summoner's Salt; you need 14. Two elite Blackrock Shadowcasters (22-23) stand at the cave mouth at the camp's east end: pull around them. The Blackrock camps east of Lakeshire drop the salt too, but their Shadowcasters, Sentries and Hunters are elite (level 21-24), and so is Gath'Ilzogg (26): stay in the north-west.
complete|Earning Your Salt|qid=78091|map=Redridge Mountains|mapid=1433|x=23.5|y=12|note=Collect 14 Summoner's Salt from Blackrock Summoner
level|29
turnin|Earning Your Salt|qid=78091|npc=Ursula Deline|map=Stormwind|mapid=1453|x=39.8|y=84.3
accept|It Must Be Destroyed|qid=78092|npc=Ursula Deline|map=Stormwind|mapid=1453|x=39.9|y=84.2
level|30|note=Demon Fall Canyon is in south-east Ashenvale, east of Splintertree Post (a Horde camp: go round it). The Mannoroc Lashers, Searing Infernals, Felguards and Legion Hounds (level 29-30, not elite) drop the Motes of Mannoroth; you need 12. Below about 27 they are hard alone: come with a second player or later. Felguards knock you down, Lashers cast Shadow Bolt and Immolate, Infernals keep a fire shield up. They respawn in five minutes.
complete|It Must Be Destroyed|qid=78092|map=Ashenvale|mapid=1440|x=81.2|y=79.9|era=1|note=Collect 12 Mote of Mannoroth from Mannoroc Lasher
turnin|It Must Be Destroyed|qid=78092|npc=Spear of Mannoroth|map=Ashenvale|mapid=1440|x=89.3|y=77|note=The Spear of Mannoroth stands at the east end of Demon Fall Canyon. Hand in the motes at the spear with the Althalaxx Orb in your bags: the orb shatters, and the Shattered Orb beside it starts the last quest.
accept|Return to Delgren|qid=78093|npc=Shattered Orb|map=Ashenvale|mapid=1440|x=89.4|y=77|era=1|why=Starts at an object: Shattered Orb|note=from the Shattered Orb
turnin|Return to Delgren|qid=78093|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7|note=Back to Delgren the Purifier at Maestra's Post in western Ashenvale, across the whole zone. Delgren the Purifier: Cloak of the Divine Storm
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PALADIN_DUNGEON_SET_2|title=Soulforge Armor (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=PALADIN
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight Lightforge Armor pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=84150|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight Lightforge Armor pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=97411|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=84150|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=97411|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Lightforge Bracers: a rare drop from the mobs of Scholomance and Stratholme, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84150|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Lightforge Bracers|factionOnly=Alliance
turnin|An Earnest Proposition|qid=84150|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Lightforge Bracers: a rare drop from the mobs of Scholomance and Stratholme, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=97411|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Lightforge Bracers|factionOnly=Horde
turnin|An Earnest Proposition|qid=97411|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|59|factionOnly=Alliance|note=Just Compensation takes your Lightforge Belt: a rare drop from the mobs of Stratholme, or the auction house, and your Lightforge Gauntlets: Timmy the Cruel in Stratholme (about 13%), or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=84166|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=84166|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Lightforge Belt from Crimson Elite; Collect Lightforge Gauntlets|factionOnly=Alliance
turnin|Just Compensation|qid=84166|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Just Compensation takes your Lightforge Belt: a rare drop from the mobs of Stratholme, or the auction house, and your Lightforge Gauntlets: Timmy the Cruel in Stratholme (about 13%), or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=97412|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=97412|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Lightforge Belt from Crimson Elite; Collect Lightforge Gauntlets|factionOnly=Horde
turnin|Just Compensation|qid=97412|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Lightforge Legplates you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Lightforge Boots: Balnazzar in Stratholme (about 19%), your Lightforge Legplates: Baron Rivendare in Stratholme (about 6%), and your Lightforge Spaulders: The Beast in Upper Blackrock Spire (about 18%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=84182|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=97413|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=84182|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Lightforge Boots; Collect Lightforge Legplates; Collect Lightforge Spaulders|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=84182|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=97413|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Lightforge Boots; Collect Lightforge Legplates; Collect Lightforge Spaulders|factionOnly=Horde
turnin|Anthion's Parting Words|qid=97413|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8965|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Purgation Isle, the island off the south coast of the Hillsbrad Foothills, the Condemned and Cursed undead (level 57-60 elites), thickest by the tower on the hill drop the Soul Ashes of the Banished (usually 5 to 15 kills; they stun, so a healer or dispeller helps). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8965|map=Hillsbrad Foothills|mapid=1424|x=19|y=77.4|era=1|note=Collect Soul Ashes of the Banished from Condemned Acolyte
turnin|Components of Importance|qid=8965|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8969|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Kormok to Ras Frostwhisper's room in Scholomance: clear the room first. Use the brazier there, kill Kormok and loot the piece. He is an elite ogre spirit who keeps raising skeletons: dispel or purge his Bone Shield and burn him down. After a wipe he stays up: come back without summoning again. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Kormok|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2
complete|The Left Piece of Lord Valthalak's Amulet|qid=8969|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|note=Kill Kormok; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8969|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8986|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Hive'Regal, the silithid hive in south-eastern Silithus, the Hive'Regal silithid (level 59-61 elites) drop the Druidical Remains (players report anything from 5 to 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8986|map=Silithus|mapid=1451|x=59|y=86.1|era=1|note=Collect Druidical Remains from Hive'Regal Ambusher
turnin|More Components of Importance|qid=8986|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8989|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Mor Grayhoof to War Master Voone's room in Lower Blackrock Spire, in Blackrock Mountain: clear the room and Voone first. Use the brazier there, kill Mor Grayhoof and loot the piece. He is an elite druid spirit: interrupt his heals and step out of his storm. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Mor Grayhoof|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Right Piece of Lord Valthalak's Amulet|qid=8989|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Mor Grayhoof; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8989|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Lightforge Helm: Darkmaster Gandling in Scholomance (about 6%), and your Lightforge Breastplate: General Drakkisath in Upper Blackrock Spire (about 7%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=84198|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=84198|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Lightforge Helm; Collect Lightforge Breastplate|factionOnly=Alliance
turnin|Saving the Best for Last|qid=84198|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Lightforge Helm: Darkmaster Gandling in Scholomance (about 6%), and your Lightforge Breastplate: General Drakkisath in Upper Blackrock Spire (about 7%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=97414|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=97414|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Lightforge Helm; Collect Lightforge Breastplate|factionOnly=Horde
turnin|Saving the Best for Last|qid=97414|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PALADIN_HOLY_MIGHTSTONE|title=Holy Mightstone|bracket=50-60|faction=Alliance|levels=50-56|zone=Stormwind City|confidence=external|source=polestar|races=Human,Dwarf|classes=PALADIN
level|50|race=Human|note=At 50 Lord Grayson Shadowbreaker, the paladin trainer in the Cathedral of Light, sends you to Chillwind Camp in the Western Plaguelands. Brandur Ironhammer in Ironforge gives the same quest.
accept|Chillwind Point|qid=8415|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.4|y=50.1|race=Human
level|50|race=Dwarf|note=At 50 Brandur Ironhammer, the paladin trainer in the Mystic Ward, sends you to Chillwind Camp in the Western Plaguelands. Lord Grayson Shadowbreaker in Stormwind gives the same quest.
accept|Chillwind Point|qid=8415|npc=Brandur Ironhammer|map=Ironforge|mapid=1455|x=23.4|y=6.3|race=Dwarf
level|51|note=Chillwind Camp is the Alliance camp at the south end of the Western Plaguelands, north of the Alterac foothills. Commander Ashlam Valorfist commands it; Argent Officer Pureheart stands in the same camp.
turnin|Chillwind Point|qid=8415|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
accept|Dispelling Evil|qid=8414|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
accept|Argent Dawn Commission|qid=5401|npc=Argent Officer Pureheart|map=Western Plaguelands|mapid=1422|x=42.9|y=83.6|note=The Scourge drop no Scourgestones unless an Argent Dawn Commission is worn. Argent Officer Pureheart gives one through her quest, Argent Dawn Commission, handed in straight away (one from Light's Hope Chapel works the same). It shows as a buff that never runs out, and it stays on until the 20 stones are in. Argent Officer Pureheart: Argent Dawn Commission
turnin|Argent Dawn Commission|qid=5401|npc=Argent Officer Pureheart|map=Western Plaguelands|mapid=1422|x=42.9|y=83.6|note=the Argent Dawn Commission trinket: equip it
note|Equip Argent Dawn Commission
level|55|note=Kill the Scourge of the Western Plaguelands with the Commission on: skeletons, ghouls and cultists (level 50-58) drop a Minion's Scourgestone about two kills in five. Sorrow Hill, just east of Chillwind Camp around Uther's Tomb, is the closest farm. Avoid the Flesh Golems that patrol the fields; Skeletal Guardians cast Cone of Cold and Arcane Explosion up close, Dark Summoners run for help at low health.
complete|Dispelling Evil|qid=8414|map=Western Plaguelands|mapid=1422|x=47.4|y=84.3|era=1|note=Collect 20 Minion's Scourgestone from Skeletal Flayer: Minion's Scourgestone x20
turnin|Dispelling Evil|qid=8414|npc=High Priest Thel'danis|map=Western Plaguelands|mapid=1422|x=52|y=83.3|note=High Priest Thel'danis keeps watch at Uther's Tomb on Sorrow Hill, east of the camp. He turns your 20 stones into one Inert Scourgestone: keep it.
accept|Inert Scourgestones|qid=8416|npc=High Priest Thel'danis|map=Western Plaguelands|mapid=1422|x=52|y=83.3
level|51|note=Back to Chillwind Camp. Ashlam needs the voodoo of the Sunken Temple's trolls for the stone.
turnin|Inert Scourgestones|qid=8416|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
accept|Forging the Mightstone|qid=8418|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
level|51|note=The Temple of Atal'Hakkar, the Sunken Temple, lies in the Pool of Tears in eastern Swamp of Sorrows: go up the ruin's stairs, dive into the flooded hall and follow the stairs down to the portal. It is a dungeon for a group of five at about 50-55. Six elite troll minibosses (level 51-52) stand on the balconies around the temple's great round room, each behind a pack of elites on its side path. Each drops its feather every time: Gasher and Zul'Lor the Amber, Hukku and Mijan the Blue, Zolo and Loro the Green; you need all six. Hukku calls guardians and throws Shadow Bolt Volleys, Mijan heals: kill them first.
goto|The Temple of Atal'Hakkar|map=Swamp of Sorrows|mapid=1435|x=69.9|y=53.6|era=1|radius=30
complete|Forging the Mightstone|qid=8418|map=Swamp of Sorrows|mapid=1435|x=69.9|y=53.6|era=1|note=Collect 2 Amber Voodoo Feather: Amber Voodoo Feather x2: Gasher, Zul'Lor; Collect 2 Blue Voodoo Feather: Blue Voodoo Feather x2: Hukku, Mijan; Collect 2 Green Voodoo Feather: Green Voodoo Feather x2: Zolo, Loro
turnin|Forging the Mightstone|qid=8418|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9|note=Back to Ashlam in Chillwind Camp: he forges the Holy Mightstone. Classic also offered the Chivalrous Signet, the Lightforged Blade or the Sanctified Orb, and Forever's notes say that choice may be gone. The stone is for a fight against undead (Stratholme, Scholomance): it lasts ten minutes and is gone after one use. Commander Ashlam Valorfist: Holy Mightstone
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PALADIN_LUMINA_WINDSINGER|title=Moonsilver Blade and Wolfsbane (Forsaken)|bracket=10-20|faction=Horde|levels=18-26|zone=Tirisfal Glades|confidence=external|source=polestar|races=Scourge|classes=PALADIN
level|18|note=At 18 Danitha Morr, inside Bandarion Keep on the bluffs north-west of the Solliden Farmstead, sends you south to the Sepulcher in Silverpine Forest.
accept|Diplomatic Incident|qid=91858|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7
level|21|note=Trevan Rol stands in the lower part of the Sepulcher, below the surface; Deathguard Baldren keeps watch near the town's entrance.
turnin|Diplomatic Incident|qid=91858|npc=Trevan Rol|map=Silverpine Forest|mapid=1421|x=43.3|y=41
accept|A Curious Pair|qid=91859|npc=Trevan Rol|map=Silverpine Forest|mapid=1421|x=43.3|y=41
turnin|A Curious Pair|qid=91859|npc=Deathguard Baldren|map=Silverpine Forest|mapid=1421|x=45.7|y=41.8
accept|A Grim Fate|qid=91860|npc=Deathguard Baldren|map=Silverpine Forest|mapid=1421|x=45.7|y=41.8
turnin|A Grim Fate|qid=91860|npc=Charred Remains|map=Silverpine Forest|mapid=1421|x=64.9|y=34.4|note=Fenris Isle lies in the lake north-east of the Sepulcher. The gnolls' pyre, with the Charred Remains, is on its shore: click the remains to hand in, and click them again for the next quest. The body is a tauren's, not the elf's.
accept|Into Fenris Keep|qid=91861|npc=Charred Remains|map=Silverpine Forest|mapid=1421|x=64.9|y=34.4|why=Starts at an object: Charred Remains|note=from the Charred Remains
level|22|note=Lumina Windsinger is caged in the basement of Fenris Keep, at the north end of the isle. The Rot Hide gnolls (level 18-19) fill the keep: they pull in big groups across floors and players report very fast respawns, so clear a path and keep moving. Any of them can carry the Fenris Isle Key (often the first kill); the rare Rot Hide Bruiser (22) and Snarlmane (23) can too. If her cage is empty, another player is escorting her: wait for her to come back.
turnin|Into Fenris Keep|qid=91861|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=65.6|y=23.5
accept|Lumina Windsinger|qid=91862|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=65.6|y=23.5
complete|Lumina Windsinger|qid=91862|map=Silverpine Forest|mapid=1421|x=65.6|y=23.3|era=1|note=Collect Fenris Isle Key from Rot Hide Savage: Fenris Isle Key, from the Rot Hide gnolls
level|21|note=The key goes in first: starting the escort before that gives the key quest no credit. Once she is out of her cage, Lumina Windsinger walks out through the keep and its courtyard while the gnolls attack, then runs for the dock and makes her own way back to the Sepulcher. If she dies, the quest can be taken again when she is back in her cage.
turnin|Lumina Windsinger|qid=91862|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=65.6|y=23.5
accept|The Windshaper's Wrath|qid=96204|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=65.6|y=23.5
complete|The Windshaper's Wrath|qid=96204|map=Silverpine Forest|mapid=1421|x=65.6|y=23.5|note=Talk to Lumina Windsinger; Lumina Windsinger; Escort Lumina Windsinger to safety
level|23|note=Lumina waits beside Trevan Rol in the Sepulcher (a different Lumina from the one you escorted). For The Debt, click through every line of her story.
turnin|The Windshaper's Wrath|qid=96204|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=43.3|y=41|note=Lumina Windsinger, the Sepulcher
accept|The Debt|qid=95034|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=43.3|y=41
complete|The Debt|qid=95034|map=Silverpine Forest|mapid=1421|x=43.3|y=41|note=Talk to Lumina Windsinger: Lumina Windsinger: hear her story to the end
turnin|The Debt|qid=95034|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=43.3|y=41
level|24|note=At 20 Lumina Windsinger asks for a blade that can kill Old Fire-Eye. Talk to Trevan Rol beside her for his Weapon Notes, which list the parts, and keep them: he wants them back with the parts. Three parts, in any order: two from dungeons (a group of five each) and a gem from elite naga outside a third.
accept|A Moon-Kissed Blade|qid=95036|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=43.3|y=41
note|Collect Trevan's Weapon Notes: Trevan's Weapon Notes: talk to Trevan Rol|map=Silverpine Forest|mapid=1421|x=43.3|y=41
level|25|note=Shadowfang Keep is the dungeon in south Silverpine, for a group of five in the low to mid 20s. The ingot sits on the table next to Archmage Arugal at the very end. A friend's cleared instance works: walk in and run to the table.
goto|Shadowfang Keep|map=Silverpine Forest|mapid=1421|x=44.8|y=67.8|radius=30
complete|A Moon-Kissed Blade|qid=95036|map=Silverpine Forest|mapid=1421|x=44.8|y=67.8|note=Collect Enchanted Silver Ingot: Enchanted Silver Ingot, on Arugal's table
level|25|note=The Deadmines lies under Moonbrook in Westfall, Alliance land: a group of five at about 17-24. From the Undercity take the zeppelin to Grom'gol in Stranglethorn Vale and go north through Duskwood into Westfall. The way in is the Moonbrook mine. The Goblin Woodcarvers (elite, level 18-19) in Sneed's mast room drop the lumber every time.
goto|The Deadmines, in the Moonbrook mine|map=Westfall|mapid=1436|x=42.5|y=71.7|radius=30
complete|A Moon-Kissed Blade|qid=95036|map=Westfall|mapid=1436|x=42.5|y=71.7|note=Collect Whitestone Oak Lumber: Goblin Woodcarvers, inside
level|24|note=Ulric Frostveil waits at Zoram'gar Outpost on Ashenvale's west coast: take the zeppelin from Grom'gol (or the Undercity) to Orgrimmar, then go north through the Barrens into Ashenvale and west along the road. Andruk, the outpost's wind rider master, saves you the walk next time. Take Ulric Frostveil's quest before you hunt the naga: the Kor Gem only drops while you have it.
accept|Seeking the Kor Gem|qid=95042|npc=Ulric Frostveil|map=Ashenvale|mapid=1440|x=11.8|y=34.5|note=Ulric Frostveil, Zoram'gar Outpost
level|25|note=The naga's flooded ruins lie just past the north end of the Zoram Strand. The arrow cannot find its own way down into them, so it leads you to the water's edge first: from there swim north into the ruins.
goto|The north end of the Zoram Strand|map=Ashenvale|mapid=1440|x=14.6|y=13.7|era=1|radius=30
level|25|note=The naga stand in the flooded ruins and passages around the Blackfathom Deeps entrance, just north of Zoram'gar: you do not need to enter the instance (its first naga drop the gem too). Tide Priestesses (level 20-21), Oracles (21-22) and Sea Witches (23-24) drop the Corrupted Kor Gem, one in two. All are elite: grouping up is encouraged. Players solo them one at a time, with difficulty; a group of three makes it easy. They heal themselves, run for help at low health, and the Sea Witches cast Frost Nova up close. Some players report no drop while in a raid group.
complete|Seeking the Kor Gem|qid=95042|map=Ashenvale|mapid=1440|x=13.6|y=12.1|era=1|note=Collect Corrupted Kor Gem from Blackfathom Tide Priestess
turnin|Seeking the Kor Gem|qid=95042|npc=Ulric Frostveil|map=Ashenvale|mapid=1440|x=11.8|y=34.5|note=Back to Ulric Frostveil at Zoram'gar: he cleanses the gem. Keep the Purified Kor Gem for Trevan Rol. Ulric Frostveil: Purified Kor Gem
turnin|A Moon-Kissed Blade|qid=95036|npc=Trevan Rol|map=Silverpine Forest|mapid=1421|x=43.3|y=41|note=Bring the lumber, the ingot and the gem to Trevan Rol in the Sepulcher. He gives you a Bundle of Blacksmithing Materials for a smith in Tarren Mill: keep it in your bags.
accept|An Underrated Talent|qid=95111|npc=Trevan Rol|map=Silverpine Forest|mapid=1421|x=43.3|y=41
turnin|An Underrated Talent|qid=95111|npc=Ott|map=Hillsbrad Foothills|mapid=1424|x=60.4|y=26.3|note=Ott, the weaponsmith, stands just south of Tarren Mill in Hillsbrad Foothills. Accepting Ott's Masterwork starts the forging: step back and wait near him until he is done. Ott, Tarren Mill
level|24
accept|Ott's Masterwork|qid=95125|npc=Ott|map=Hillsbrad Foothills|mapid=1424|x=60.3|y=26.1
complete|Ott's Masterwork|qid=95125|note=Watch Ott craft the blade: Watch Ott forge the blade
turnin|Ott's Masterwork|qid=95125|npc=Ott|map=Hillsbrad Foothills|mapid=1424|x=60.3|y=26.1
accept|The Moonsilver Blade|qid=95126|npc=Ott|map=Hillsbrad Foothills|mapid=1424|x=60.3|y=26.1|note=Ott gives you Ott's Masterwork
turnin|The Moonsilver Blade|qid=95126|npc=Trevan Rol|map=Silverpine Forest|mapid=1421|x=43.3|y=41|note=Back to Trevan Rol in the Sepulcher's lower part: he hands you the Moonsilver Blade, a two-handed sword. Trevan Rol: Moonsilver Blade
note|Two-Handed Swords|note=The blade is a two-handed sword, and you need the skill to hit a level 25 elite with it. Archibald, the weapon master in the Undercity's War Quarter, teaches Two-Handed Swords for a small fee; then swing it on easy mobs until the skill is near its cap (five points per level).
accept|Old Fire-Eye|qid=95140|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=43.3|y=41|note=Old Fire-Eye, the great worgen, roams the woods south of the Sepulcher toward the gates of Gilneas. He is elite (level 25): players have killed him from 22 up, one needed a second, another soloed him at 25. A purple shield guards him until the first swing with the Moonsilver Blade lands, and a message says when it breaks. Lumina Windsinger, the Sepulcher
level|25
note|Equip Moonsilver Blade
complete|Old Fire-Eye|qid=95140|map=Silverpine Forest|mapid=1421|x=49.7|y=88|era=1|note=Kill Old Fire-Eye: Old Fire-Eye, with the Moonsilver Blade equipped
turnin|Old Fire-Eye|qid=95140|npc=Lumina Windsinger|map=Silverpine Forest|mapid=1421|x=43.3|y=41|note=Back to Lumina Windsinger in the Sepulcher with the Moonsilver Blade (the quest asks for it): she takes it and blesses it with the magic of her people into Wolfsbane. Lumina Windsinger: Wolfsbane
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PALADIN_TOME_OF_DIVINITY|title=Redemption (Alliance)|bracket=10-20|faction=Alliance|levels=12-14|zone=Stormwind City|confidence=external|source=polestar|races=Human,Dwarf|classes=PALADIN
level|12|race=Human|note=At 12 Brother Wilhelm, the paladin trainer in Goldshire, sends you to Duthorian Rall in Stormwind's Cathedral of Light. The errand is optional, a little XP: Brandur Ironhammer in Ironforge gives the same one (taking one closes the other), and Duthorian Rall starts the chain without it.
accept|Tome of Divinity|qid=2998|npc=Brother Wilhelm|map=Elwynn Forest|mapid=1429|x=41|y=66|note=Brother Wilhelm, Goldshire|race=Human
level|12|race=Dwarf|note=At 12 Brandur Ironhammer, the paladin trainer in Ironforge's Mystic Ward, sends you upstairs to Tiza Battleforge. The errand is optional, a little XP: Azar Stronghammer in Kharanos and Lord Grayson Shadowbreaker in Stormwind give the same one (taking one closes the others), and Tiza Battleforge starts the chain without it.
accept|Tome of Divinity|qid=2999|npc=Brandur Ironhammer|map=Ironforge|mapid=1455|x=23.4|y=6.3|note=Brandur Ironhammer, Ironforge|race=Dwarf
turnin|Tome of Divinity|qid=2998|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.5|y=47.4|note=Duthorian Rall, Cathedral of Light|race=Human
turnin|Tome of Divinity|qid=3681|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|note=Duthorian Rall, Cathedral of Light|race=Human
turnin|The Tome of Divinity|qid=1641|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|race=Human|note=Duthorian Rall stands inside the Cathedral of Light. He hands you the Tome of Divinity: right-click it in your bags to start the next quest. If the book says the quest is already done, destroy it and ask Duthorian Rall for a new copy. Bring 10 Linen Cloth for the next step if you have it.
accept|The Tome of Divinity|qid=1642|note=Right-click the Tome of Divinity|race=Human
turnin|The Tome of Divinity|qid=1642|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|race=Human
accept|The Tome of Divinity|qid=1643|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|race=Human
turnin|The Tome of Divinity|qid=1643|npc=Stephanie Turner|map=Stormwind|mapid=1453|x=63.5|y=72|race=Human|note=Stephanie Turner stands at a corner in the middle of the Trade District, outside a general goods store. She wants 10 Linen Cloth: humanoids drop it (Riverpaw gnolls in Westfall about every other kill, Defias and kobolds a little less), or buy it at the Auction House a few steps away in the Trade District.
accept|The Tome of Divinity|qid=1644|npc=Stephanie Turner|map=Stormwind|mapid=1453|x=63.5|y=72|race=Human
complete|The Tome of Divinity|qid=1644|map=Stormwind|mapid=1453|x=61.2|y=71.3|note=Collect 10 Linen Cloth from Old Town Thug: Linen Cloth x10: humanoids, or the Auction House|race=Human
turnin|The Tome of Divinity|qid=1644|npc=Stephanie Turner|map=Stormwind|mapid=1453|x=63.5|y=72|race=Human
accept|The Tome of Divinity|qid=1780|npc=Stephanie Turner|map=Stormwind|mapid=1453|x=63.5|y=72|race=Human
turnin|The Tome of Divinity|qid=1780|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.6|race=Human|note=Back to the Cathedral. Duthorian Rall gives you the Symbol of Life; Gazin Tenorm lies wounded by the altar of the same hall. Keep the symbol: you need it on Henze Faulk. If you lose it, Duthorian Rall gives you another (The Symbol of Life).
accept|The Tome of Divinity|qid=1781|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.6|race=Human
turnin|The Tome of Divinity|qid=1781|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human
accept|The Tome of Divinity|qid=1786|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human
complete|The Tome of Divinity|qid=1786|map=Elwynn Forest|mapid=1429|x=72.6|y=51.4|era=1|note=Henze Faulk lies dead on Heroes' Vigil, the island in Stone Cairn Lake in eastern Elwynn, on top of one of the mounds around the stone circle. Target his body and use the Symbol of Life to raise him, then speak to him. If another paladin just raised him, his body is back within about three minutes. The Defias Rogue Wizards on the island (level 9-10) cast Frostbolt from far off: they stand apart, so pull one at a time. Use Symbol of Life: Symbol of Life on Henze Faulk's body|race=Human
turnin|The Tome of Divinity|qid=1786|npc=Henze Faulk|map=Elwynn Forest|mapid=1429|x=72.5|y=51.4|race=Human
accept|The Tome of Divinity|qid=1787|npc=Henze Faulk|map=Elwynn Forest|mapid=1429|x=72.5|y=51.4|race=Human
level|13|race=Human|note=The Defias Rogue Wizards around the big stone tablet east of Henze Faulk carry the Defias Script: about one kill in two drops it, but some players need many kills. They respawn in three minutes.
complete|The Tome of Divinity|qid=1787|map=Elwynn Forest|mapid=1429|x=74.2|y=52|era=1|note=Collect Defias Script from Defias Bodyguard: Defias Script: Defias Rogue Wizards|race=Human
turnin|The Tome of Divinity|qid=1787|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.6|y=45.1|race=Human|note=Back to the Cathedral of Light: Gazin Tenorm takes the script, Duthorian Rall teaches you Redemption.
accept|The Tome of Divinity|qid=1788|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human
turnin|The Tome of Divinity|qid=1788|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.4|y=47.1|note=Duthorian Rall: Redemption|race=Human
turnin|Tome of Divinity|qid=2997|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.3|y=12.1|note=Tiza Battleforge, upstairs in the Hall of Mysteries|race=Dwarf
turnin|Tome of Divinity|qid=2999|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.5|y=12|note=Tiza Battleforge, upstairs in the Hall of Mysteries|race=Dwarf
turnin|Tome of Divinity|qid=3000|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.5|y=12|note=Tiza Battleforge, upstairs in the Hall of Mysteries|race=Dwarf
turnin|The Tome of Divinity|qid=1645|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.5|y=12|race=Dwarf|note=Tiza Battleforge stands upstairs in the Hall of Mysteries, in the Mystic Ward: take the ramp at the back of the hall. She hands you the Tome of Divinity: right-click it in your bags to start the next quest. If the book says the quest is already done, destroy it and ask Tiza Battleforge for a new copy. Bring 10 Linen Cloth for the next step if you have it.
accept|The Tome of Divinity|qid=1646|note=Right-click the Tome of Divinity|race=Dwarf
turnin|The Tome of Divinity|qid=1646|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.5|y=12|race=Dwarf
accept|The Tome of Divinity|qid=1647|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.5|y=12|race=Dwarf
turnin|The Tome of Divinity|qid=1647|npc=John Turner|map=Ironforge|mapid=1455|x=23.6|y=63.4|race=Dwarf|note=John Turner walks the outer ring of the Commons, past the front gate, the bank and the Auction House. He wants 10 Linen Cloth: humanoids drop it (in Loch Modan the Dark Iron Ambushers, Tunnel Rat kobolds and Stonesplinter troggs about two kills in five), or buy it at the Auction House on his ring.
accept|The Tome of Divinity|qid=1648|npc=John Turner|map=Ironforge|mapid=1455|x=23.6|y=63.4|race=Dwarf
complete|The Tome of Divinity|qid=1648|map=Ironforge|mapid=1455|x=24.2|y=74.7|era=1|note=Collect 10 Linen Cloth: Linen Cloth x10: humanoids, or the Auction House|race=Dwarf
turnin|The Tome of Divinity|qid=1648|npc=John Turner|map=Ironforge|mapid=1455|x=27|y=70.8|race=Dwarf
accept|The Tome of Divinity|qid=1778|npc=John Turner|map=Ironforge|mapid=1455|x=27|y=70.8|race=Dwarf
turnin|The Tome of Divinity|qid=1778|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|race=Dwarf|note=Back upstairs in the Hall of Mysteries. Tiza Battleforge gives you the Symbol of Life; her husband Muiredon Battleforge rests on the same floor. Keep the symbol: you need it on Narm Faulk. If you lose it, Tiza Battleforge gives you another (The Symbol of Life).
accept|The Tome of Divinity|qid=1779|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|race=Dwarf
turnin|The Tome of Divinity|qid=1779|npc=Muiredon Battleforge|map=Ironforge|mapid=1455|x=23.7|y=8.7|race=Dwarf
accept|The Tome of Divinity|qid=1783|npc=Muiredon Battleforge|map=Ironforge|mapid=1455|x=23.7|y=8.7|race=Dwarf
complete|The Tome of Divinity|qid=1783|map=Dun Morogh|mapid=1426|x=78.3|y=58.1|era=1|note=Narm Faulk lies dead in Dun Morogh, not Loch Modan: east past Kharanos, north-east of Ironband's compound, on the smallest of three little hills between Helm's Bed Lake and the Dark Iron camp. Target his body and use the Symbol of Life to raise him, then speak to him. If another paladin just raised him, his body is back within about three minutes. Use Symbol of Life: Symbol of Life on Narm Faulk's body|race=Dwarf
turnin|The Tome of Divinity|qid=1783|npc=Narm Faulk|map=Dun Morogh|mapid=1426|x=78.2|y=58.1|race=Dwarf
accept|The Tome of Divinity|qid=1784|npc=Narm Faulk|map=Dun Morogh|mapid=1426|x=78.2|y=58.1|race=Dwarf
complete|The Tome of Divinity|qid=1784|map=Dun Morogh|mapid=1426|x=77.5|y=61.2|era=1|note=The Dark Iron Spies (level 9-11, twelve of them) sneak around the little house below the lake, just south of Narm; you see them from his hill. About one kill in two drops the Dark Iron Script. They run for help at low health: finish them or step back. They respawn in three minutes. Collect Dark Iron Script from Dark Iron Spy: Dark Iron Script: Dark Iron Spies|race=Dwarf
turnin|The Tome of Divinity|qid=1784|npc=Muiredon Battleforge|map=Ironforge|mapid=1455|x=23.6|y=8.8|race=Dwarf|note=Back up to the Hall of Mysteries: Muiredon Battleforge takes the script, Tiza Battleforge teaches you Redemption.
accept|The Tome of Divinity|qid=1785|npc=Muiredon Battleforge|map=Ironforge|mapid=1455|x=23.7|y=8.7|race=Dwarf
turnin|The Tome of Divinity|qid=1785|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|note=Tiza Battleforge: Redemption|race=Dwarf
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PALADIN_TYRS_WATCH|title=Tyr's Watch and Redemption (Forsaken)|bracket=1-10|faction=Horde|levels=1-13|zone=Tirisfal Glades|confidence=external|source=polestar|races=Scourge|classes=PALADIN
accept|A Difficult Path|qid=98601|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Shadow Priest Sarvis's Consecrated Scroll, after The Mindless Ones, goes to Aramis Hammerhand by the church, who wants five Injured Deathguard around Deathknell healed. Holy Light hurts a Forsaken paladin a little each time.
turnin|A Difficult Path|qid=98601|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3
level|2
accept|Rediscovering the Light|qid=90902|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3
complete|Rediscovering the Light|qid=90902|map=Tirisfal Glades|mapid=1420|x=31.6|y=65.8|era=1|note=Heal 5 Injured Deathguard: Heal 5 Injured Deathguard with Holy Light
turnin|Rediscovering the Light|qid=90902|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3
level|4|note=At 4 Aramis Hammerhand sends you after a Frightened Paladin who fled into the hills west of the church, just south of the bat cave. Talk to her to offer aid: she turns on you, and you have to put her down (level 3, easy).
accept|Coming to Terms|qid=91208|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3
accept|Continue Your Training|qid=91209|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3
complete|Coming to Terms|qid=91208|map=Tirisfal Glades|mapid=1420|x=27.7|y=63.9|note=Kill Frightened Paladin: Talk to the Frightened Paladin, then defeat her
turnin|Coming to Terms|qid=91208|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3
turnin|Continue Your Training|qid=91209|npc=Shari Stilwell|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6|note=Follow the road east out of Deathknell to Brill. Shari Stilwell, the paladin trainer, stands in town; she trains you from here on. Shari Stilwell, Brill
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6
level|8|note=At 8 Shari Stilwell in Brill sends you to the order's keep on the west coast. The Tarnished in Shadowvale and the crypt under it hit hard at 8-9: come at 10 or later.
accept|A Second Home|qid=91282|npc=Shari Stilwell|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6|note=Shari Stilwell, Brill
level|11|note=Bandarion Keep stands on the bluffs north-west of the Solliden Farmstead (the road west starts near 29,46). Breton Samuels waits at the gate. Hilda the Breaker, the keep's trainer, and Ephram Barbaro, its stable master, stand at the forest's edge just south of him. They only have work for you from level 10 and after A Righteous Cause from Leonid at the keep, the end of Hadric Harlson's chain that starts south-east of Brill; take their quests when you see them.
turnin|A Second Home|qid=91282|npc=Breton Samuels|map=Tirisfal Glades|mapid=1420|x=21.8|y=45.4
accept|Murlocs at the Gates|qid=91285|npc=Breton Samuels|map=Tirisfal Glades|mapid=1420|x=21.8|y=45.4
accept|As Above, So Below|qid=99152|npc=Hilda the Breaker|map=Tirisfal Glades|mapid=1420|x=21.8|y=47.1|note=Hilda the Breaker: As Above, So Below
accept|The One That Got Away|qid=99153|npc=Ephram Barbaro|map=Tirisfal Glades|mapid=1420|x=20.1|y=46.6|note=Ephram Barbaro: The One That Got Away
level|11|note=The Vile Fin murlocs (level 9-11) lurk on the bluffs along the road east of the keep and in the camps around the lake to the south-west, on the way down to Shadowvale.
complete|Murlocs at the Gates|qid=91285|map=Tirisfal Glades|mapid=1420|x=16.4|y=51.2|era=1|note=Kill 8 Vile Fin Attacker: Vile Fin Attackers x8; Kill 8 Vile Fin Seer: Vile Fin Seers x8
level|10|note=Breton Samuels gives you a weapon, then sends you round the keep to speak with four of its people: Hilda the Breaker just south of the gate, Ander Solliden, the lookout, who walks the road south-east of the keep, then Jorin Croge and Danitha Morr inside the keep. Pick the conversation option with each.
turnin|Murlocs at the Gates|qid=91285|npc=Breton Samuels|map=Tirisfal Glades|mapid=1420|x=21.8|y=45.4|note=Breton Samuels: Skullthumper or Driftwood Smasher
accept|Touring the Grounds|qid=91294|npc=Breton Samuels|map=Tirisfal Glades|mapid=1420|x=21.8|y=45.4
complete|Touring the Grounds|qid=91294|map=Tirisfal Glades|mapid=1420|x=21.8|y=47.1|note=Talk to Hilda the Breaker; Talk to Ander Solliden; Talk to Jorin Croge; Talk to Danitha Morr
turnin|Touring the Grounds|qid=91294|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7|note=Danitha Morr leads the order from inside the keep; Jorin Croge stands beside it. The Tarnished need level 9.
level|11
accept|The Tarnished|qid=91317|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7
accept|Making Repairs|qid=91316|npc=Jorin Croge|map=Tirisfal Glades|mapid=1420|x=22.6|y=44.8
level|12|note=The Tarnished (level 8-9) hold the ruined village of Shadowvale in the Whispering Forest, south-west of the keep. Commander Rudolph Gelhardt (level 10) stands on the upper floor of a house, with Drudges below him: clear the ground floor first.
complete|The Tarnished|qid=91317|map=Tirisfal Glades|mapid=1420|x=20.4|y=60.2|era=1|note=Kill 8 Tarnished Drudge: Tarnished Drudges x8; Kill 6 Tarnished Zealot: Tarnished Zealots x6; Collect Rudolph Gelhardt's Head from Rudolph Gelhardt
level|12|note=The cellar is under the village, not on the surface: the way down is inside a burned-out house, where the arrow points. Twelve Lumber Piles (stacked beams) lie in the cellar, each good for one Sturdy Lumber. Whispering Horror, an elite (level 11-13), sits at the far end: leave it alone.
complete|Making Repairs|qid=91316|map=Tirisfal Glades|mapid=1420|x=12.9|y=65.7|era=1|note=Collect 12 Sturdy Lumber from Lumber Pile: Lumber Piles, in the cellar: the way down is here
level|12|note=The Shadowvale Lurchers and Mystics (level 8-10) in the crypt drop the Faintly Glowing Bones: about one in two from Lurchers, more from one kind of Mystic, less from the other.
complete|As Above, So Below|qid=99152|map=Tirisfal Glades|mapid=1420|x=9.9|y=66.4|era=1|note=Collect 6 Faintly Glowing Bone from Shadowvale Lurcher: Faintly Glowing Bones x6
level|12|note=The Glowing Crystal Fragment, a green crystal, lies on the floor in the left-hand part of the crypt.
complete|The One That Got Away|qid=99153|map=Tirisfal Glades|mapid=1420|x=9.8|y=69.3|era=1|note=Collect Glowing Crystal Fragment
turnin|Making Repairs|qid=91316|npc=Jorin Croge|map=Tirisfal Glades|mapid=1420|x=22.6|y=44.8|note=Danitha Morr hands you Rudolph Gelhardt's head for Sylvanas: keep it in your bags, it is what you hand in. Jorin Croge: Salvaged Wooden Tower Shield
turnin|The Tarnished|qid=91317|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7
accept|A Token of Good Faith|qid=95803|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7
turnin|As Above, So Below|qid=99152|npc=Hilda the Breaker|map=Tirisfal Glades|mapid=1420|x=21.8|y=47.1|note=Hilda the Breaker and Ephram Barbaro wait at the forest's edge south of the gate.
turnin|The One That Got Away|qid=99153|npc=Ephram Barbaro|map=Tirisfal Glades|mapid=1420|x=20.1|y=46.6|note=Ephram Barbaro waits at the forest's edge south of the gate, a few steps west of Hilda the Breaker.
level|12|note=Danitha Morr offers the first Lesson in Divinity at level 12. Bring 10 Linen Cloth if you have it: the Undercity asks for it next.
accept|A Lesson in Divinity|qid=94427|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7
level|11|note=Walk south from Brill to the Ruins of Lordaeron and down into the Undercity. Lady Sylvanas Windrunner holds court in the Royal Quarter; Tanis Alderwood begs in the Trade Quarter.
turnin|A Token of Good Faith|qid=95803|npc=Lady Sylvanas Windrunner|map=Undercity|mapid=1458|x=58|y=91.8|era=1
turnin|A Lesson in Divinity|qid=94427|npc=Tanis Alderwood|map=Undercity|mapid=1458|x=65.2|y=37.9
accept|A Lesson in Divinity|qid=94434|npc=Tanis Alderwood|map=Undercity|mapid=1458|x=65.2|y=37.9
level|11|note=Tanis Alderwood needs 10 Linen Cloth. Humanoids drop it: the Scarlet Zealots and Friars of the glades about three kills in ten. The Undercity Auction House sells it too.
complete|A Lesson in Divinity|qid=94434|map=Tirisfal Glades|mapid=1420|x=54.4|y=75.1|note=Collect 10 Linen Cloth from Astor Hadren: Linen Cloth x10
turnin|A Lesson in Divinity|qid=94434|npc=Tanis Alderwood|map=Undercity|mapid=1458|x=65.4|y=37.9
accept|A Lesson in Divinity|qid=94435|npc=Tanis Alderwood|map=Undercity|mapid=1458|x=65.4|y=37.7
turnin|A Lesson in Divinity|qid=94435|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7|note=Back to Bandarion Keep. Danitha Morr gives you the Symbol of Life; Deathguard Billmuth waits downstairs in the keep. If you lose the symbol, Danitha Morr gives you another.
accept|A Lesson in Divinity|qid=94436|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7
turnin|A Lesson in Divinity|qid=94436|npc=Deathguard Billmuth|map=Tirisfal Glades|mapid=1420|x=21.9|y=44.5|note=Deathguard Billmuth, downstairs
accept|A Lesson in Divinity|qid=94438|npc=Deathguard Billmuth|map=Tirisfal Glades|mapid=1420|x=21.9|y=44.5
level|11|note=Venomweb Vale is at the far east end of the glades, a long walk. Falgan lies dead among the Scarlet Crusaders there. Raised with the Symbol of Life, he does not stay alive long, and another player may have raised him already.
note|Use Symbol of Life|map=Tirisfal Glades|mapid=1420|x=86.7|y=47.8|era=1
turnin|A Lesson in Divinity|qid=94438|npc=Deathguard Falgan|map=Tirisfal Glades|mapid=1420|x=86.7|y=47.8
accept|A Lesson in Divinity|qid=94440|npc=Deathguard Falgan|map=Tirisfal Glades|mapid=1420|x=86.7|y=47.8
level|12|note=The Scarlet Zealots (level 8-9), Friars (9-10) and Tarnished around Venomweb Vale carry the attack plans. They run for help at low health and respawn in five minutes.
complete|A Lesson in Divinity|qid=94440|map=Tirisfal Glades|mapid=1420|x=86.6|y=44.9|era=1|note=Collect Scarlet Crusade Attack Plans from Scarlet Friar
turnin|A Lesson in Divinity|qid=94440|npc=Deathguard Billmuth|map=Tirisfal Glades|mapid=1420|x=21.9|y=44.5|note=Back to Bandarion Keep, across the whole glades: Billmuth downstairs takes the plans, then Danitha Morr, back upstairs in the keep, teaches you Redemption. Deathguard Billmuth, downstairs
accept|A Lesson in Divinity|qid=94441|npc=Deathguard Billmuth|map=Tirisfal Glades|mapid=1420|x=21.9|y=44.5
turnin|A Lesson in Divinity|qid=94441|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7|note=Danitha Morr, back upstairs: Redemption
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PALADIN_VERIGANS_FIST|title=Verigan's Fist|bracket=20-30|faction=Alliance|levels=20-30|zone=Stormwind City|confidence=external|source=polestar|races=Human,Dwarf|classes=PALADIN
level|20|race=Dwarf|note=At 20 Tiza Battleforge, upstairs in the Hall of Mysteries in the Mystic Ward, gives the Tome of Valor, which sends you to Duthorian Rall in Stormwind's Cathedral of Light, by the Deeprun Tram.
turnin|The Tome of Valor|qid=1794|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.3|y=12.1|race=Dwarf
level|20|note=Duthorian Rall stands in the Cathedral of Light. Humans get the Tome of Valor from him. Right-click the book to start its quest and hand it straight back to him.
turnin|The Tome of Valor|qid=1793|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.5|y=47.4|race=Human
accept|The Tome of Valor|qid=1649|note=Right-click the Tome of Valor
turnin|The Tome of Valor|qid=1649|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4
accept|The Tome of Valor|qid=1650|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4
turnin|The Tome of Valor|qid=1650|npc=Daphne Stilwell|map=Westfall|mapid=1436|x=41.5|y=88.8|note=Daphne Stilwell's farmhouse stands on the south-west coast of Westfall, south of Moonbrook: take the path that runs south beside the Deadmines' back exit. When you take her quest, she walks from her orchard to the house and three waves of Defias Raiders (level 17-18) attack: three, then four, then five. Fight close to her so they do not swarm her, and heal her when she drops. You get time to eat and drink between waves, and she heals to full. If you or Daphne Stilwell die, the quest fails: abandon it and take it again from her (she is back five minutes after dying). Players find it hard alone before about 24.
level|24
accept|The Tome of Valor|qid=1651|npc=Daphne Stilwell|map=Westfall|mapid=1436|x=41.5|y=88.6
complete|The Tome of Valor|qid=1651|note=Protect Daphne Stilwell: Protect Daphne Stilwell: three waves
turnin|The Tome of Valor|qid=1651|npc=Daphne Stilwell|map=Westfall|mapid=1436|x=41.5|y=88.6
accept|The Tome of Valor|qid=1652|npc=Daphne Stilwell|map=Westfall|mapid=1436|x=41.5|y=88.6
turnin|The Tome of Valor|qid=1652|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.5|y=47.4|note=Back to the Cathedral of Light: Duthorian Rall gives you the Bastion of Stormwind shield and teaches you Sense Undead. Duthorian Rall: Bastion of Stormwind, Sense Undead
accept|The Test of Righteousness|qid=1653|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4
level|21|note=Jordan Stilwell works outside the gates of Ironforge, not inside. He gives you Jordan's Weapon Notes: four parts, in any order. Keep the notes.
turnin|The Test of Righteousness|qid=1653|npc=Jordan Stilwell|map=Dun Morogh|mapid=1426|x=52.5|y=36.8
accept|The Test of Righteousness|qid=1654|npc=Jordan Stilwell|map=Dun Morogh|mapid=1426|x=52.5|y=36.8
level|21|note=Bailor Stonehand is downstairs in the house of Thelsamar that has a tailoring merchant outside. His quest only opens once you hold Jordan's.
accept|Bailor's Ore Shipment|qid=1655|npc=Bailor Stonehand|map=Loch Modan|mapid=1432|x=36|y=45
level|21|note=The crate of ore sits outdoors in the middle of the Mo'grosh ogre camp in north-east Loch Modan, beside a big tree and a broken wagon, between the caves. The camp holds about fifteen Mo'grosh ogres, elite (level 18-19), who knock you down and come back after five minutes: grouping up is encouraged; at 20-22 it needs a group of about three. The crate is back two seconds after each loot, so every paladin in the group gets one.
complete|Bailor's Ore Shipment|qid=1655|map=Loch Modan|mapid=1432|x=71.5|y=21.4|era=1|note=Collect Jordan's Ore Shipment from Bailor's Ore: Bailor's Ore crate
level|21|note=Bailor Stonehand turns the ore into Jordan's Refined Ore Shipment, the part Jordan wants.
turnin|Bailor's Ore Shipment|qid=1655|npc=Bailor Stonehand|map=Loch Modan|mapid=1432|x=36|y=45
complete|The Test of Righteousness|qid=1654|map=Loch Modan|mapid=1432|x=36|y=45|note=Collect Jordan's Refined Ore Shipment from Bailor Stonehand
level|22|note=Deadmines is a group of five under Moonbrook; the instance portal is at the bottom of the Moonbrook mine. The Goblin Woodcarvers (elite, level 18-19) in the mast room with Sneed drop the lumber every time.
goto|Deadmines, in the Moonbrook mine|map=Westfall|mapid=1436|x=42.5|y=71.7|radius=30
complete|The Test of Righteousness|qid=1654|map=Westfall|mapid=1436|x=42.5|y=71.7|note=Collect Whitestone Oak Lumber: Goblin Woodcarvers, inside
level|22|note=Shadowfang Keep is a dungeon for a group of five in the low to mid 20s, in southern Silverpine Forest, Horde land: a long trip for the Alliance, through the Wetlands, Arathi and Hillsbrad. The hammer lies on a crate across from the horses in the stables, early in the dungeon, at the far end of the courtyard before the ramp up; it is back five minutes after someone takes it.
goto|Shadowfang Keep|map=Silverpine Forest|mapid=1421|x=44.8|y=67.8|radius=30
complete|The Test of Righteousness|qid=1654|map=Silverpine Forest|mapid=1421|x=44.8|y=67.8|note=Collect Jordan's Smithing Hammer: Jordan's Hammer, inside
level|21|note=Thundris Windweaver is in Auberdine. Take his quest before you hunt naga: the Kor Gem never drops without it.
accept|Seeking the Kor Gem|qid=1442|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
level|22|note=The naga's flooded ruins lie just past the north end of the Zoram Strand, south of Darkshore along the coast. The arrow cannot find its own way down into them, so it leads you to the water's edge first: from there swim north into the ruins.
goto|The north end of the Zoram Strand|map=Ashenvale|mapid=1440|x=14.6|y=13.7|era=1|radius=30
level|22|note=The Blackfathom naga in the flooded passages around the Blackfathom Deeps entrance, on Ashenvale's north-west coast, drop the Corrupted Kor Gem: Tide Priestesses (level 20-21), Oracles (21-22) and Sea Witches (23-24), one in two. You do not need to enter the instance. All are elite: grouping up is encouraged; players solo them one at a time, with difficulty. They heal themselves, run for help at low health, satyrs stand near some, and the Sea Witches cast Frost Nova up close. Some players report no drop while in a raid group.
complete|Seeking the Kor Gem|qid=1442|map=Ashenvale|mapid=1440|x=13.6|y=12.1|era=1|note=Collect Corrupted Kor Gem from Blackfathom Tide Priestess
level|21|note=Back to Thundris Windweaver in Auberdine: he purifies the gem.
turnin|Seeking the Kor Gem|qid=1442|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
complete|The Test of Righteousness|qid=1654|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Collect Purified Kor Gem from Thundris Windweaver
turnin|The Test of Righteousness|qid=1654|npc=Jordan Stilwell|map=Dun Morogh|mapid=1426|x=52.5|y=36.8|note=Bring the four parts to Jordan Stilwell outside Ironforge. Accept his last quest and wait by him while he forges the mace at his anvil.
accept|The Test of Righteousness|qid=1806|npc=Jordan Stilwell|map=Dun Morogh|mapid=1426|x=52.5|y=36.8
turnin|The Test of Righteousness|qid=1806|npc=Jordan Stilwell|map=Dun Morogh|mapid=1426|x=52.5|y=36.8|note=Verigan's Fist
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_COLLECTIBLES_MOUNTS_ALLIANCE_PALADIN_CHARGER|title=Paladin Charger|bracket=60|faction=Alliance|levels=60-60|zone=Stormwind City|confidence=external|source=polestar|races=Human,Dwarf|classes=PALADIN
level|60|race=Dwarf|note=At 60 Brandur Ironhammer in the Mystic Ward sends you to Lord Grayson Shadowbreaker in Stormwind's Cathedral of Light.
accept|Lord Grayson Shadowbreaker|qid=7670|npc=Brandur Ironhammer|map=Ironforge|mapid=1455|x=23.4|y=6.3|race=Dwarf
level|60|note=The Summon Charger chain is long: Stratholme, Dire Maul West and Scholomance with a group, 350 gold in donations, and materials worth several hundred more (6 Arcanite Bars, 40 Runecloth, 10 Arthas' Tears, two diamonds). Start saving early. Lord Grayson stands in the Cathedral of Light, Duthorian Rall nearby.
accept|Lord Grayson Shadowbreaker|qid=7638|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.5|y=47.4|note=Duthorian Rall, Cathedral of Light|race=Human
turnin|Lord Grayson Shadowbreaker|qid=7638|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.6|y=49.8|race=Human
turnin|Lord Grayson Shadowbreaker|qid=7670|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.6|y=49.8|race=Dwarf
accept|Emphasis on Sacrifice|qid=7637|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.6|y=49.8
note|High Priest Rohan|note=High Priest Rohan, the priest trainer, walks about the Hall of Mysteries in Ironforge's Mystic Ward. He gives you his censer for a donation of 150 gold, taken at the hand-in. Keep the censer.
turnin|Emphasis on Sacrifice|qid=7637|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.9|y=7.5|note=High Priest Rohan: 150 gold
accept|To Show Due Judgment|qid=7639|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9
turnin|To Show Due Judgment|qid=7639|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.4|y=50.1|note=Lord Grayson blesses the censer into the Exorcism Censer for Terrordale.
accept|Exorcising Terrordale|qid=7640|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.3|y=50
note|Use Exorcism Censer: Exorcism Censer, inside a green patch|map=Eastern Plaguelands|mapid=1423|x=14.5|y=25.5|era=1|note=Terrordale lies in the far north-west of the Eastern Plaguelands, west of the Stratholme gates. Stand inside a green glowing patch on the ground (a Terrordale Haunting Spirit; some are inside the ruined houses) and use the Exorcism Censer: up to three Terrordale Spirits (level 59-60) rise and attack. Their Wailing Dead lowers all your stats by 30%: fight them one at a time and use Turn Undead. The patches come back quickly; several paladins can work side by side.
complete|Exorcising Terrordale|qid=7640|map=Eastern Plaguelands|mapid=1423|x=14.6|y=25.6|note=Kill 25 Terrordale Spirit: Terrordale Spirits x25
turnin|Exorcising Terrordale|qid=7640|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.4|y=50.1|note=Lord Grayson takes the censer back.
accept|The Work of Grimand Elmore|qid=7641|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.3|y=50
turnin|The Work of Grimand Elmore|qid=7641|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.7|y=34.4|note=Grimand Elmore works in Stormwind's Dwarven District. He forges the Arcanite Barding from your materials and 150 gold.
accept|Collection of Goods|qid=7642|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.7|y=34.4
complete|Collection of Goods|qid=7642|map=Stormwind|mapid=1453|x=61.2|y=71.3|note=Runecloth drops from humanoids of level 50 and up (Everlook's Bruisers, the Scarlet Crusade in the Plaguelands, the Dire Maul ogres). Arthas' Tears is a Plaguelands herb (Herbalism 220), common around Chillwind Camp. An Arcanite Bar is an alchemist's transmute from a Thorium Bar and an Arcane Crystal, once every two days per alchemist: ask a guild alchemist early, or buy the bars. The Auction House sells all three. Collect 40 Runecloth: Runecloth x40; Collect 10 Arthas' Tears: Arthas' Tears x10; Collect 6 Arcanite Bar: Arcanite Bars x6: an alchemist, or the Trade District Auction House
goto|Stratholme|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|radius=30|note=Stratholme is a dungeon for a group of five at 58-60, at the north end of the Eastern Plaguelands. Stratholme Supply Crates along the streets of both halves hold the Holy Water, one to three each; they come back after three minutes. Some crates let out a swarm of plagued rats or maggots: be ready. The main gate (the Scarlet half) needs no key.
complete|Collection of Goods|qid=7642|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Collect 5 Stratholme Holy Water: Stratholme Supply Crates, inside
note|Grimand Elmore|note=Bring the materials and 150 gold, taken at the hand-in. Grimand Elmore walks to his forge and hands you the Arcanite Barding.
turnin|Collection of Goods|qid=7642|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.6|y=34|note=Grimand Elmore: 150 gold
accept|Grimand's Finest Work|qid=7648|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.5|y=34
turnin|Grimand's Finest Work|qid=7648|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.6|y=49.8|note=Lord Grayson keeps the barding for now: you get it back with the next quest. Lord Grayson Shadowbreaker: the Arcanite Barding
accept|Ancient Equine Spirit|qid=7643|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.6|y=49.8
note|Buy 20 Enriched Manna Biscuit from Argent Quartermaster Lightspark|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters sell Enriched Manna Biscuits, five for 60 silver, once the Argent Dawn is Friendly with you: Argent Quartermaster Lightspark at Chillwind Camp or Quartermaster Miranda Breechlock at Light's Hope Chapel. Scourgestones and the Plaguelands quests raise the standing. Enriched Manna Biscuits: Argent Quartermaster Lightspark, Chillwind Camp
note|Merideth Carlson|note=Merideth Carlson breeds horses in Southshore's stable. She makes the Manna-Enriched Horse Feed from the 20 biscuits and 50 gold, taken at the hand-in.
accept|Manna-Enriched Horse Feed|qid=7645|npc=Merideth Carlson|map=Hillsbrad Foothills|mapid=1424|x=52.1|y=55.6
note|Buy 20 Enriched Manna Biscuit from Argent Quartermaster Lightspark|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=Enriched Manna Biscuits: Argent Quartermaster Lightspark, Chillwind Camp
turnin|Manna-Enriched Horse Feed|qid=7645|npc=Merideth Carlson|map=Hillsbrad Foothills|mapid=1424|x=52.1|y=55.6|note=Manna-Enriched Horse Feed
goto|Dire Maul West's door|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1|radius=30|note=Dire Maul lies in central Feralas. From the gate at the foot of the ruins, walk up through the outer courtyards to the West wing's door at their north end; it needs a Crescent Key (from Pusillin in Dire Maul East) or a rogue's lockpicking. Tendris Warpwood (level 60 elite) stands at the far end of the West wing's first courtyard. Once attacked he calls every Ironbark Protector still alive in the courtyard: kill them first. His death frees the Ancient Equine Spirit: talk to it to give it the horse feed and the Arcanite Barding, and it blesses the barding. A group of five at 60.
note|Kill Tendris Warpwood: Tendris Warpwood, inside the West wing|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1
turnin|Ancient Equine Spirit|qid=7643|npc=Ancient Equine Spirit|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1
accept|Blessed Arcanite Barding|qid=7644|npc=Ancient Equine Spirit|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1
turnin|Blessed Arcanite Barding|qid=7644|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.4|y=50.1
accept|The Divination Scryer|qid=7646|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.3|y=50
complete|The Divination Scryer|qid=7646|map=Feralas|mapid=1444|x=54.4|y=66.4|era=1|note=An Azerothian Diamond comes from Thorium veins and obsidian, about one vein in a hundred; a Pristine Black Diamond drops rarely from elites of level 59 and up (Revanchion and Lord Blackwood about one kill in nine and one in a hundred). The Auction House is the usual source of both. Collect Azerothian Diamond; Collect Pristine Black Diamond from Cursed Justicar
turnin|The Divination Scryer|qid=7646|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.4|y=50.1|note=Lord Grayson hands you Lord Grayson's Satchel: open it for the Divination Scryer and the Blessed Arcanite Barding. Keep both.
accept|Judgment and Redemption|qid=7647|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.3|y=50
complete|Judgment and Redemption|qid=7647|map=Stormwind|mapid=1453|x=48.4|y=50.2|note=Use Lord Grayson's Satchel; Collect Blessed Arcanite Barding: Blessed Arcanite Barding, from the satchel
goto|Scholomance|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|era=1|radius=30|note=Scholomance lies under Caer Darrow, the island town in the south-east of the Western Plaguelands; the door needs the Skeleton Key (The Key to Scholomance). Clear the The Great Ossuary, Rattlegore's room in the basement, then use the Divination Scryer at its centre. Four waves of spirits come, each ending with an Aspect: players judge them with Seal of Wisdom, Justice, Righteousness and then Light, which stuns them. Death Knight Darkreaver (level 62 elite) comes after the last; he mind-controls players. Loot the Charger's Lost Soul, use it inside the Ossuary to redeem it, and give it and the Blessed Arcanite Barding to Darkreaver's Fallen Charger. If the group wipes, the gates lock and the scryer is gone: abandon the quest and take it again from Lord Grayson for a new satchel. A group of five at 60. Again Into the The Great Ossuary, after the mount, lets you fight him again.
note|Collect Charger's Lost Soul: Charger's Lost Soul: Death Knight Darkreaver|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|era=1
complete|Judgment and Redemption|qid=7647|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|era=1|note=Use Charger's Lost Soul: Charger's Lost Soul, inside the The Great Ossuary; Collect Charger's Redeemed Soul
turnin|Judgment and Redemption|qid=7647|npc=Darkreaver's Fallen Charger|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|era=1|note=Darkreaver's Fallen Charger: Summon Charger
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_COLLECTIBLES_MOUNTS_ALLIANCE_PALADIN_WARHORSE|title=Paladin Warhorse|bracket=40-50|faction=Alliance|levels=40-60|zone=Stormwind City|confidence=external|source=polestar|races=Human,Dwarf|classes=PALADIN
level|40|race=Dwarf|note=At 40 Tiza Battleforge, upstairs in the Hall of Mysteries, sends you to Duthorian Rall in Stormwind (Brandur Ironhammer downstairs gives the same errand; take one). Take the Deeprun Tram to Stormwind.
accept|The Tome of Nobility|qid=4485|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.3|y=12.1|race=Dwarf
turnin|The Tome of Nobility|qid=4485|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.5|y=47.4
turnin|The Tome of Nobility|qid=4486|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4
level|40|note=Duthorian Rall stands in the Cathedral of Light. At 40 he offers The Tome of Nobility: accept it and hand it straight back to learn Summon Warhorse. Paladins do not buy a horse.
accept|The Tome of Nobility|qid=1661|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4
turnin|The Tome of Nobility|qid=1661|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|note=Duthorian Rall: Summon Warhorse
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_COLLECTIBLES_MOUNTS_HORDE_PALADIN_WARHORSE|title=Paladin Warhorse (Forsaken)|bracket=40-50|faction=Horde|levels=40-60|zone=Undercity|confidence=external|source=polestar|races=Scourge|classes=PALADIN
level|40|note=At 40 Garen Largo, the paladin trainer in the Undercity, sends you to Danitha Morr at Bandarion Keep. Train your new spells with him while you are there. Already at Bandarion Keep? Skip this step: Danitha Morr gives you the mount quest without it.
accept|Report to Danitha|qid=97022|npc=Garen Largo|map=Undercity|mapid=1458|x=47.4|y=15.1
goto|Bandarion Keep's south gate|map=Tirisfal Glades|mapid=1420|x=22|y=49.4|radius=30|note=Bandarion Keep stands on the bluffs in western Tirisfal, north-west of the Solliden Farmstead: leave the Undercity and follow the road west past Brill. Danitha Morr is inside the keep, upstairs.
turnin|Report to Danitha|qid=97022|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7
level|40|note=Danitha Morr, upstairs in Bandarion Keep, offers A Paladin's Steed at 40: accept it and hand it straight back. It teaches you Summon Warhorse and Apprentice Riding together, so you need no horse and no riding trainer.
accept|A Paladin's Steed|qid=94971|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7
turnin|A Paladin's Steed|qid=94971|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7|note=Danitha Morr: Summon Warhorse
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_MAGE_ATIESH|title=Atiesh, Greatstaff of the Guardian|bracket=60|faction=Both|levels=60-60|zone=Tanaris|confidence=external|source=polestar|classes=PRIEST,MAGE,WARLOCK,DRUID
level|60|note=Forty Splinters of Atiesh drop in Naxxramas, the 40-player raid in the necropolis over the Plaguewood in Eastern Plaguelands: each of its twelve bosses before Sapphiron and Kel'Thuzad, and the Four Horsemen's chest, drops one about a third of the time, and the raid shares them out. It takes many weeks of clears. Keep every splinter in one stack.
note|Collect 40 Splinter of Atiesh
note|Use Splinter of Atiesh: Forming Frame of Atiesh: forty splinters become the Frame of Atiesh
accept|Frame of Atiesh|qid=9250|note=Right-click the Frame of Atiesh to start the quest, then take it to Anachronos, the bronze dragon in elf form who stands outside the Caverns of Time in eastern Tanaris. Fly to Gadgetzan and ride east.
turnin|Frame of Atiesh|qid=9250|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1
accept|Atiesh, the Befouled Greatstaff|qid=9251|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1
complete|Atiesh, the Befouled Greatstaff|qid=9251|note=Two more raid bosses, a full 40-player raid each, both pieces always drop: the Staff Head of Atiesh from Kel'Thuzad on his throne at the top of Naxxramas, the Base of Atiesh from C'Thun at the bottom of the Temple of Ahn'Qiraj, behind the Gates of Ahn'Qiraj in southern Silithus. Each boss comes back once a week. Collect Staff Head of Atiesh: Staff Head of Atiesh: Kel'Thuzad, Naxxramas; Collect Base of Atiesh: Base of Atiesh: C'Thun, Temple of Ahn'Qiraj, past the Gate of Ahn'Qiraj|map=Silithus|mapid=1451|x=29.1|y=93.6|era=1
turnin|Atiesh, the Befouled Greatstaff|qid=9251|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1
accept|Atiesh, Greatstaff of the Guardian|qid=9270|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1|note=your class's Atiesh quest; he hands you the befouled staff|class=MAGE
accept|Atiesh, Greatstaff of the Guardian|qid=9257|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1|class=PRIEST
accept|Atiesh, Greatstaff of the Guardian|qid=9271|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1|class=WARLOCK
accept|Atiesh, Greatstaff of the Guardian|qid=9269|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1|class=DRUID
note|Use Atiesh, Greatstaff of the Guardian: the befouled staff, on the Consecrated Earth inside Stratholme|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.1|era=1|note=Take the befouled staff to Stratholme, the dungeon at the north end of Eastern Plaguelands, through the main gate. On Festival Lane find the patch of Consecrated Earth with a small white flame on it, stand on it and use the staff: Atiesh, Hand of Sargeras (level 63 boss) steps out. Bring a strong group: his Unholy Aura hurts everyone and cannot be dispelled (shadow resistance helps), his Breath of Sargeras curse must be removed at once, and a warrior's Disarm makes him drop his sword, which a melee player can pick up and use against him. He stays up to two and a half hours, so you can regroup.
complete|Atiesh, Greatstaff of the Guardian|qid=9270|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.1|era=1|note=Kill Atiesh: Atiesh, Hand of Sargeras|class=MAGE
complete|Atiesh, Greatstaff of the Guardian|qid=9257|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.1|era=1|note=Kill Atiesh|class=PRIEST
complete|Atiesh, Greatstaff of the Guardian|qid=9271|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.1|era=1|note=Kill Atiesh|class=WARLOCK
complete|Atiesh, Greatstaff of the Guardian|qid=9269|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.1|era=1|note=Kill Atiesh|class=DRUID
turnin|Atiesh, Greatstaff of the Guardian|qid=9270|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1|note=Back to Anachronos at the Caverns of Time. Anachronos: Atiesh, Greatstaff of the Guardian|class=MAGE
turnin|Atiesh, Greatstaff of the Guardian|qid=9257|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1|class=PRIEST
turnin|Atiesh, Greatstaff of the Guardian|qid=9271|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1|class=WARLOCK
turnin|Atiesh, Greatstaff of the Guardian|qid=9269|npc=Anachronos|map=Tanaris|mapid=1446|x=65.3|y=50|era=1|class=DRUID
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_BENEDICTION|title=Benediction and Anathema|bracket=60|faction=Both|levels=60-60|zone=Eastern Plaguelands|confidence=external|source=polestar|classes=PRIEST
note|Collect The Eye of Divinity: The Eye of Divinity: Molten Core, through Blackrock Mountain|map=Burning Steppes|mapid=1428|x=26.4|y=24.5|era=1|note=The Eye of Divinity comes from the Cache of the Firelord, the chest that appears when Majordomo Executus yields in Molten Core, a 40-player raid (it is in the cache about half the time). Molten Core's portal is at the bottom of Blackrock Depths; once you have done Attunement to the Core (a Core Fragment from beside that portal), Lothos Riftwaker inside Blackrock Mountain ports you straight in. Nothing in this chain starts without the Eye: Eris Havenfire is invisible until you equip it.
level|60|note=Eris Havenfire is a ghost on the hillside in the north-west of the Eastern Plaguelands, west of Stratholme's gate, seen only with The Eye of Divinity worn; if she does not show, wearing it again helps. A Warning is only talk; The Balance of Light and Shadow starts the moment it is accepted, so the preparation comes first: full mana, Major Mana Potions, Demonic or Dark Runes, mana food or Nightfin Soup, and a stack of Oil of Immolation or Stratholme Holy Water for the skeletons.
note|Equip The Eye of Divinity
accept|A Warning|qid=7621|npc=Eris Havenfire|map=Eastern Plaguelands|mapid=1423|x=17.2|y=12.8
turnin|A Warning|qid=7621|npc=Eris Havenfire|map=Eastern Plaguelands|mapid=1423|x=17.2|y=12.8
accept|The Balance of Light and Shadow|qid=7622|npc=Eris Havenfire|map=Eastern Plaguelands|mapid=1423|x=17.2|y=12.8
complete|The Balance of Light and Shadow|qid=7622|map=Eastern Plaguelands|mapid=1423|x=17.4|y=12.2|note=Save 50 peasants before 15 die (the Death Post by the path counts the dead). They walk from the cave towards Eris Havenfire in waves, catch diseases and draw skeletons and skeleton archers. Cure the purple-glowing diseases first (Abolish Disease), keep Renew on the hurt ones, Flash Heal the nearly dead, and kill skeletons as they spawn: one Holy Nova of rank 3 or more kills them, oil takes two ticks while they hit you. Shield yourself at the start of each wave; friendly nameplates make the hurt peasants easy to pick out. Friends may buff you before you accept and may heal or cure peasants, but they must not heal or buff you, attack a skeleton or bring a pet once it starts, or a demon appears and kills everyone. After a failure Eris Havenfire is gone for a while (players report anything from 15 minutes to two hours), and the quest is hers again when she is back. The Balance of Light and Shadow: beside Eris Havenfire, where the peasants walk to
turnin|The Balance of Light and Shadow|qid=7622|npc=Eris Havenfire|map=Eastern Plaguelands|mapid=1423|x=17.2|y=12.8|note=Eris Havenfire: Splinter of Nordrassil
note|Collect The Eye of Shadow from Lord Kazzak|map=Blasted Lands|mapid=1419|x=35.5|y=75|era=1|note=The splinter needs The Eye of Shadow as well. Lord Kazzak, a world boss in the Blasted Lands (a raid), always drops it; Manahounds and Doomguard Commanders there drop it rarely (about 3% and 2%), the Hederine of Winterspring hardly ever. It can be traded: check the Auction House first.
note|Use the Splinter of Nordrassil with both Eyes in your bags: Benediction|note=With the Splinter of Nordrassil, The Eye of Divinity and The Eye of Shadow in your bags, use the splinter wherever you are: it becomes Benediction. Use Benediction to turn it into Anathema, the shadow staff, and back (a 30-minute cooldown).
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_BLOOD_OF_MORPHAZ|title=Blood of Morphaz|bracket=50-60|faction=Both|levels=50-52|zone=Azshara|confidence=external|source=polestar|classes=PRIEST
level|50|factionOnly=Alliance|note=At 50 in Ironforge, High Priest Rohan in the Hall of Mysteries (Mystic Ward) offers Cenarion Aid. Before you leave a city, buy an Ichor of Undeath at the Auction House (a few silver): the third quest asks for one and it drops rarely.
accept|Cenarion Aid|qid=8254|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.9|y=7.5|factionOnly=Alliance
level|50|factionOnly=Alliance|note=At 50, Brother Joshua at the altar of Stormwind's Cathedral of Light offers Cenarion Aid (High Priest Rohan in Ironforge has it too). Before you leave, buy an Ichor of Undeath at the Auction House in the Trade District (a few silver): the third quest asks for one and it drops rarely.
accept|Cenarion Aid|qid=8254|npc=Brother Joshua|map=Stormwind|mapid=1453|x=49.5|y=45.1|factionOnly=Alliance
level|50|factionOnly=Horde|note=At 50, Ur'kyo in Orgrimmar's Valley of Spirits offers Cenarion Aid. Before you leave, buy an Ichor of Undeath at the Auction House (a few silver): the third quest asks for one and it drops rarely.
accept|Cenarion Aid|qid=8254|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.5|factionOnly=Horde
level|51|note=Ogtinc, a furbolg, lives on the clifftop north-east of the Ruins of Eldarath. Alliance: fly to Talrendis Point; Horde: fly to Valormok. Ride east and leave the road at the fork before the ruins, then follow the northern cliff edge east to him: the naga ruins and the beach below are walled in by cliffs with no way up.
note|Get the flight path at Talrendis Point|npc=Jarrodenus|map=Azshara|mapid=1447|x=11.8|y=77.5|factionOnly=Alliance
note|Get the flight path at Valormok|npc=Kroum|map=Azshara|mapid=1447|x=21.9|y=49.7|factionOnly=Horde
turnin|Cenarion Aid|qid=8254|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
accept|Of Coursers We Know|qid=8255|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
level|53|note=Mosshoof Coursers (level 52-53, not elite) graze all over Azshara, thickest north-east of Ogtinc and south of the mountains; about one in three drops a Healthy Courser Gland, so plan on a dozen kills for four. They enrage at 30% health: finish them fast. Killing them costs no Cenarion Circle reputation. Keep any Ichor of Undeath you loot.
complete|Of Coursers We Know|qid=8255|map=Azshara|mapid=1447|x=52.1|y=35.4|era=1|note=Collect 4 Healthy Courser Gland from Mosshoof Courser
level|51
turnin|Of Coursers We Know|qid=8255|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
accept|The Ichor of Undeath|qid=8256|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
level|52|note=Carrying an Ichor of Undeath already? It counts at once. Otherwise any undead may drop one, rarely: the Lingering Highborne (level 48) in the Ruins of Eldarath below Ogtinc's cliff drop it about one kill in ten, the highborne ghosts on Azshara's border with Ashenvale (level 45-46) a little less, the Anguished and Suffering Highborne in Winterspring (54-55) about one in eight. The Auction House is usually quicker.
complete|The Ichor of Undeath|qid=8256|map=Azshara|mapid=1447|x=40.3|y=46.1|era=1|note=Collect Ichor of Undeath from Lingering Highborne
level|51
turnin|The Ichor of Undeath|qid=8256|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
accept|Blood of Morphaz|qid=8257|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6
level|51|note=Morphaz is a level 52 elite green dragon inside the Sunken Temple, a five-player dungeon: bring a group of five (a level 60 group clears it with ease). Horde: fly to Stonard; Alliance: fly to Nethergarde Keep in the Blasted Lands and ride north. The temple stands in the middle of the Pool of Tears: climb the steps on its south side, swim down through the flooded hall and take the stairs to the portal. Inside, Morphaz only appears late: kill the six troll minibosses on the upper balconies, then Jammal'an the Prophet below them; that wakes the drakes Weaver and Dreamscythe in the Pit of Sacrifice, and killing both brings Morphaz and Hazzas. The pair patrols together and cannot be split: pull them into a hallway and have the tank face them away from the group (breath and a knockback). Loot him in a party, not a raid group: the blood always drops.
complete|Blood of Morphaz|qid=8257|map=Swamp of Sorrows|mapid=1435|x=69|y=54|era=1|note=Collect Blood of Morphaz: Blood of Morphaz: the Sunken Temple entrance
turnin|Blood of Morphaz|qid=8257|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2|note=Greta Mosshoof is at the Emerald Sanctuary in southern Felwood. Horde: fly to Bloodvenom Post and ride south-east; Alliance: fly to Astranaar in Ashenvale and ride north into Felwood. She takes the blood for experience and gold. Look at the reward window before you hand in: Classic let you pick Blessed Prayer Beads, Circle of Hope or Woestave, and Forever's notes say that choice may be gone.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_CONFOUNDING_FLASH_AND_CONTINGENCY_PLAN|title=Confounding Flash and Contingency Plan|bracket=10-20|faction=Alliance|levels=10-20|zone=Ironforge|confidence=external|source=polestar|races=Gnome|classes=PRIEST
level|10|note=At 10, Maxan Anvol, the priest trainer inside the Thunderbrew Distillery in Kharanos, hands you a Confounding Flash letter for High Priestess Mims in Ironforge. Kharanos is on the road up to the city.
note|Talk to Maxan Anvol: Maxan Anvol: take his Confounding Flash letter|map=Dun Morogh|mapid=1426|x=47.3|y=52.2
level|10|note=At 10 in Elwynn Forest, Priestess Josetta, upstairs in the Lion's Pride Inn in Goldshire, hands you a Confounding Flash letter for High Priestess Mims in Ironforge.
note|Talk to Priestess Josetta: Priestess Josetta: take her Confounding Flash letter|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7
level|10|note=At 10 in Stormwind, High Priestess Laurena at the altar of the Cathedral of Light hands you a Confounding Flash letter for High Priestess Mims in Ironforge (the Deeprun Tram from the Dwarven District).
note|Talk to High Priestess Laurena: High Priestess Laurena: take her Confounding Flash letter|map=Stormwind|mapid=1453|x=49.5|y=44.7
level|10|note=At 10, go to High Priestess Mims in the Hall of Mysteries, Ironforge's Mystic Ward (north-west of the city), right beside High Priest Rohan: she gives Confounding Flash and takes it back at once. No letter needed. Confounding Flash confuses up to five enemies around you for 3 seconds (any damage wakes them) on a 2-minute cooldown: time to step back and heal, or to run.
accept|Confounding Flash|qid=94817|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.9|y=9.8
turnin|Confounding Flash|qid=94817|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=High Priestess Mims: Confounding Flash
turnin|Confounding Flash|qid=94824|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=Follow the road up from Kharanos into Ironforge and to the Mystic Ward: High Priestess Mims in the Hall of Mysteries takes the letter and teaches Confounding Flash. High Priestess Mims: Confounding Flash
turnin|Confounding Flash|qid=94822|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=Hand the letter to High Priestess Mims in the Hall of Mysteries, Ironforge's Mystic Ward: the Deeprun Tram from Stormwind's Dwarven District. High Priestess Mims: Confounding Flash
turnin|Confounding Flash|qid=94821|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=Hand the letter to High Priestess Mims in the Hall of Mysteries, Ironforge's Mystic Ward: the Deeprun Tram from Stormwind's Dwarven District. High Priestess Mims: Confounding Flash
turnin|Confounding Flash|qid=94823|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=Any Confounding Flash letter goes to High Priestess Mims in the Hall of Mysteries, Ironforge's Mystic Ward. High Priestess Mims: Confounding Flash
turnin|Confounding Flash|qid=94825|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=Any Confounding Flash letter goes to High Priestess Mims in the Hall of Mysteries, Ironforge's Mystic Ward. High Priestess Mims: Confounding Flash
turnin|Confounding Flash|qid=94826|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=Any Confounding Flash letter goes to High Priestess Mims in the Hall of Mysteries, Ironforge's Mystic Ward. High Priestess Mims: Confounding Flash
level|20|note=At 20 in Stormwind, High Priestess Laurena at the altar of the Cathedral of Light hands you a Contingency Plan letter for High Priestess Mims in Ironforge (the Deeprun Tram from the Dwarven District).
note|Talk to High Priestess Laurena: High Priestess Laurena: take her Contingency Plan letter|map=Stormwind|mapid=1453|x=49.5|y=44.7
level|20|note=At 20, High Priestess Mims in the Hall of Mysteries teaches Contingency Plan with a quest she gives and takes back at once. Contingency Plan wards a friend for 30 seconds: if they drop below 35% health, they get a shield and a heal over time at once (it stacks with Renew and Power Word: Shield). 5-minute cooldown.
accept|Contingency Plan|qid=94818|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.9|y=9.8
turnin|Contingency Plan|qid=94818|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=High Priestess Mims: Contingency Plan
turnin|Contingency Plan|qid=94819|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=Hand Laurena's letter to High Priestess Mims in the Hall of Mysteries, Ironforge's Mystic Ward: the Deeprun Tram from Stormwind's Dwarven District. High Priestess Mims: Contingency Plan
turnin|Contingency Plan|qid=94820|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=24.8|y=9.8|note=Any Contingency Plan letter goes to High Priestess Mims in the Hall of Mysteries, Ironforge's Mystic Ward. High Priestess Mims: Contingency Plan
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_DESPERATE_PRAYER_AND_CHASTISE|title=Desperate Prayer and Chastise|bracket=10-20|faction=Alliance|levels=10-20|zone=Ironforge|confidence=external|source=polestar|races=Dwarf|classes=PRIEST
level|10|note=At 10, Maxan Anvol, the priest trainer inside the Thunderbrew Distillery in Kharanos, hands you a Desperate Prayer letter for High Priest Rohan. Kharanos is on the road up to Ironforge.
note|Talk to Maxan Anvol: Maxan Anvol: take his Desperate Prayer letter|map=Dun Morogh|mapid=1426|x=47.3|y=52.2
level|10|note=At 10 in Elwynn Forest, Priestess Josetta, upstairs in the Lion's Pride Inn in Goldshire, hands you a Desperate Prayer letter for High Priest Rohan in Ironforge (the Deeprun Tram from Stormwind's Dwarven District).
note|Talk to Priestess Josetta: Priestess Josetta: take her Desperate Prayer letter|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7
level|10|note=At 10 in Stormwind, Nara Meideros, the priest trainer in the Park (the night elf quarter on the city's west side), hands you a Desperate Prayer letter for High Priest Rohan in Ironforge. High Priestess Laurena in the Cathedral has none for Dwarves.
note|Talk to Nara Meideros: Nara Meideros: take her Desperate Prayer letter|map=Stormwind|mapid=1453|x=35.8|y=63.3
level|10|note=At 10 in Teldrassil, Laurna Morninglight, in the building at the north edge of Dolanaar, hands you a Desperate Prayer letter for High Priest Rohan in Ironforge.
note|Talk to Laurna Morninglight: Laurna Morninglight: take her Desperate Prayer letter|map=Teldrassil|mapid=1438|x=55.5|y=56.7
level|10|note=At 10 in Darnassus, Priestess Alathea, on the upper balcony of the Temple of the Moon beside Tyrande Whisperwind, hands you a Desperate Prayer letter for High Priest Rohan in Ironforge.
note|Talk to Priestess Alathea: Priestess Alathea: take her Desperate Prayer letter|map=Darnassus|mapid=1457|x=39.3|y=81
level|10|note=At 10, go to High Priest Rohan in the Hall of Mysteries, in Ironforge's Mystic Ward (north-west of the city): he gives Desperate Prayer and takes it back at once. No letter needed. Desperate Prayer heals you instantly, costs no mana and has a long cooldown: keep it for emergencies.
accept|Desperate Prayer|qid=5639|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.9|y=7.5
turnin|Desperate Prayer|qid=5639|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=High Priest Rohan: Desperate Prayer
turnin|Desperate Prayer|qid=5637|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=Follow the road up from Kharanos into Ironforge and west to the Mystic Ward: High Priest Rohan in the Hall of Mysteries takes the letter and teaches Desperate Prayer. The letter tells you to head to Stormwind, but the one who wants you is Rohan in Ironforge. High Priest Rohan: Desperate Prayer
turnin|Desperate Prayer|qid=5635|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=Hand the letter to High Priest Rohan in the Hall of Mysteries, Ironforge's Mystic Ward: the Deeprun Tram from Stormwind's Dwarven District. High Priest Rohan: Desperate Prayer
turnin|Desperate Prayer|qid=5638|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=Hand the letter to High Priest Rohan in the Hall of Mysteries, Ironforge's Mystic Ward: the Deeprun Tram from Stormwind's Dwarven District. High Priest Rohan: Desperate Prayer
turnin|Desperate Prayer|qid=5636|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=Hand the letter to High Priest Rohan in the Hall of Mysteries, Ironforge's Mystic Ward: from Teldrassil, the boat from Rut'theran Village to Auberdine, the boat to Menethil Harbor and the road north through the Wetlands and Loch Modan (or the boat to Stormwind Harbor and the Deeprun Tram). High Priest Rohan: Desperate Prayer
turnin|Desperate Prayer|qid=5640|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=Hand the letter to High Priest Rohan in the Hall of Mysteries, Ironforge's Mystic Ward: its text says Stormwind, but Rohan is in Ironforge. From Darnassus, the portal down to Rut'theran Village, the boat to Auberdine, then Menethil Harbor and the road north (or Stormwind Harbor and the Deeprun Tram). High Priest Rohan: Desperate Prayer
turnin|Desperate Prayer|qid=5634|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=This letter also goes to High Priest Rohan in the Hall of Mysteries, Ironforge's Mystic Ward. High Priest Rohan: Desperate Prayer
level|20|note=At 20 in Stormwind, High Priestess Laurena at the altar of the Cathedral of Light hands you a Chastise letter for High Priest Rohan in Ironforge (the Deeprun Tram from the Dwarven District).
note|Talk to High Priestess Laurena: High Priestess Laurena: take her Chastise letter|map=Stormwind|mapid=1453|x=49.5|y=44.7
level|20|note=At 20 in Darnassus, Priestess Alathea, on the upper balcony of the Temple of the Moon beside Tyrande Whisperwind, hands you a Chastise letter for High Priest Rohan in Ironforge.
note|Talk to Priestess Alathea: Priestess Alathea: take her Chastise letter|map=Darnassus|mapid=1457|x=39.3|y=81
level|20|note=At 20, High Priest Rohan in the Hall of Mysteries teaches Chastise with a quest he gives and takes back at once. Forever renamed it from A Lack of Fear: Chastise damages a humanoid and roots it for 2 seconds (instant, 2-minute cooldown), and every priest now trains Fear Ward.
accept|Chastise|qid=5641|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.9|y=7.5
turnin|Chastise|qid=5641|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=High Priest Rohan: Chastise
turnin|Chastise|qid=5645|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=Hand Laurena's letter to High Priest Rohan in the Hall of Mysteries, Ironforge's Mystic Ward: he teaches Chastise. High Priest Rohan: Chastise
turnin|Chastise|qid=5647|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=24.7|y=7.9|note=Hand Alathea's letter to High Priest Rohan in the Hall of Mysteries, Ironforge's Mystic Ward: from Darnassus, the boats via Rut'theran Village and Auberdine to Menethil Harbor, then the road north through the Wetlands and Loch Modan (or the boat to Stormwind Harbor and the Deeprun Tram). High Priest Rohan: Chastise
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_DIVINE_GRACE_AND_FEEDBACK|title=Divine Grace and Feedback|bracket=10-20|faction=Alliance|levels=10-20|zone=Stormwind City|confidence=external|source=polestar|races=Human|classes=PRIEST
level|10|note=At 10, Priestess Josetta, upstairs in the Lion's Pride Inn in Goldshire, hands you a letter for High Priestess Laurena. Goldshire is on the road north to Stormwind, so it costs no detour.
note|Talk to Priestess Josetta: Priestess Josetta: take her Divine Grace letter|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7
level|10|note=A Human priest in Teldrassil at 10: Laurna Morninglight, in the building at the north edge of Dolanaar, hands you a letter for High Priestess Laurena in Stormwind.
note|Talk to Laurna Morninglight: Laurna Morninglight: take her Divine Grace letter|map=Teldrassil|mapid=1438|x=55.5|y=56.7
level|10|note=At 10, go to High Priestess Laurena at the altar of the Cathedral of Light, in Stormwind's Cathedral Square, and take her quest: she teaches Divine Grace on the spot. No letter needed; one from another trainer works too (next steps). Divine Grace instantly heals a friend below half health and clears Weakened Soul, so you can shield them again (5-minute cooldown); it does not work on yourself. Human priests do not get Desperate Prayer in Forever: this is their spell instead.
accept|Divine Grace|qid=94773|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.5|y=44.7
turnin|Divine Grace|qid=94773|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=High Priestess Laurena: Divine Grace
turnin|Divine Grace|qid=94774|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=Hand Josetta's letter to High Priestess Laurena at the altar of the Cathedral of Light: she teaches Divine Grace. High Priestess Laurena: Divine Grace
turnin|Divine Grace|qid=94775|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=Hand Laurna Morninglight's letter to High Priestess Laurena at the altar of Stormwind's Cathedral of Light (from Teldrassil: the boat from Rut'theran Village to Auberdine, then the boat to Stormwind Harbor): she teaches Divine Grace. High Priestess Laurena: Divine Grace
turnin|Divine Grace|qid=94776|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=Any Divine Grace letter goes to High Priestess Laurena at the altar of the Cathedral of Light. High Priestess Laurena: Divine Grace
turnin|Divine Grace|qid=94777|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=Any Divine Grace letter goes to High Priestess Laurena at the altar of the Cathedral of Light. High Priestess Laurena: Divine Grace
turnin|Divine Grace|qid=94778|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=Any Divine Grace letter goes to High Priestess Laurena at the altar of the Cathedral of Light. High Priestess Laurena: Divine Grace
turnin|Divine Grace|qid=94779|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=Any Divine Grace letter goes to High Priestess Laurena at the altar of the Cathedral of Light. High Priestess Laurena: Divine Grace
level|20|note=At 20 in Ironforge, High Priest Rohan in the Hall of Mysteries (Mystic Ward) hands you a letter for High Priestess Laurena in Stormwind. The Deeprun Tram from Tinker Town takes you there.
note|Talk to High Priest Rohan: High Priest Rohan: take his Arcane Feedback letter|map=Ironforge|mapid=1455|x=24.9|y=7.5
level|20|note=At 20 in Darnassus, Priestess Alathea, on the upper balcony of the Temple of the Moon beside Tyrande Whisperwind, hands you a letter for High Priestess Laurena in Stormwind.
note|Talk to Priestess Alathea: Priestess Alathea: take her Arcane Feedback letter|map=Darnassus|mapid=1457|x=39.3|y=81
level|20|note=At 20, High Priestess Laurena at the altar of the Cathedral of Light teaches Feedback with a quest she gives and takes back at once.
accept|Arcane Feedback|qid=5676|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.5|y=44.7
turnin|Arcane Feedback|qid=5676|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=High Priestess Laurena: Feedback
turnin|Arcane Feedback|qid=5677|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=Hand Rohan's letter to High Priestess Laurena at the altar of Stormwind's Cathedral of Light (the Deeprun Tram from Tinker Town in Ironforge): she teaches Feedback. High Priestess Laurena: Feedback
turnin|Arcane Feedback|qid=5678|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=Hand Alathea's letter to High Priestess Laurena at the altar of Stormwind's Cathedral of Light (from Darnassus: the portal down to Rut'theran Village, the boat to Auberdine, then the boat to Stormwind Harbor): she teaches Feedback. High Priestess Laurena: Feedback
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_DUNGEON_SET_2|title=Vestments of the Virtuous (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=PRIEST
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight Vestments of the Devout pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=84151|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight Vestments of the Devout pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=84158|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=84151|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=84158|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Devout Bracers: a rare drop from the mobs of Stratholme, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84151|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Devout Bracers|factionOnly=Alliance
turnin|An Earnest Proposition|qid=84151|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Devout Bracers: a rare drop from the mobs of Stratholme, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84158|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Devout Bracers|factionOnly=Horde
turnin|An Earnest Proposition|qid=84158|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|59|factionOnly=Alliance|note=Just Compensation takes your Devout Belt: a rare drop from the mobs of Blackrock Spire, or the auction house, and your Devout Gloves: Archivist Galford in Stratholme (about 18%), or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=84167|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=84167|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Devout Belt; Collect Devout Gloves|factionOnly=Alliance
turnin|Just Compensation|qid=84167|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Just Compensation takes your Devout Belt: a rare drop from the mobs of Blackrock Spire, or the auction house, and your Devout Gloves: Archivist Galford in Stratholme (about 18%), or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=84174|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=84174|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Devout Belt; Collect Devout Gloves|factionOnly=Horde
turnin|Just Compensation|qid=84174|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Devout Skirt you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Devout Sandals: Maleki the Pallid in Stratholme (about 18%), your Devout Skirt: Baron Rivendare in Stratholme (about 10%), and your Devout Mantle: Solakar Flamewreath in Upper Blackrock Spire (about 18%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=84183|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=84190|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=84183|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Devout Sandals; Collect Devout Skirt; Collect Devout Mantle|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=84183|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=84190|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Devout Sandals; Collect Devout Skirt; Collect Devout Mantle|factionOnly=Horde
turnin|Anthion's Parting Words|qid=84190|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8965|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Purgation Isle, the island off the south coast of the Hillsbrad Foothills, the Condemned and Cursed undead (level 57-60 elites), thickest by the tower on the hill drop the Soul Ashes of the Banished (usually 5 to 15 kills; they stun, so a healer or dispeller helps). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8965|map=Hillsbrad Foothills|mapid=1424|x=19|y=77.4|era=1|note=Collect Soul Ashes of the Banished from Condemned Acolyte
turnin|Components of Importance|qid=8965|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8969|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Kormok to Ras Frostwhisper's room in Scholomance: clear the room first. Use the brazier there, kill Kormok and loot the piece. He is an elite ogre spirit who keeps raising skeletons: dispel or purge his Bone Shield and burn him down. After a wipe he stays up: come back without summoning again. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Kormok|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2
complete|The Left Piece of Lord Valthalak's Amulet|qid=8969|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|note=Kill Kormok; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8969|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8987|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Tyr's Hand, the Scarlet town in the south-east of the Eastern Plaguelands, the Scarlet Praetorians (level 56-57 elites) of its upper courtyard drop the Brilliant Sword of Zealotry (a rare drop: up to about 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8987|map=Eastern Plaguelands|mapid=1423|x=75.8|y=72.1|note=Collect Brilliant Sword of Zealotry from Scarlet Praetorian
turnin|More Components of Importance|qid=8987|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8991|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Jarien and Sothos to Balnazzar's chamber at the end of Stratholme's Scarlet side, through the main gate: clear to it first. Use the brazier there, kill Jarien and Sothos and loot the piece. Both are elites: Jarien cleaves, so tank him facing away; Sothos fears. When one falls the other's spirit fights on. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Jarien and Sothos|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4
complete|The Right Piece of Lord Valthalak's Amulet|qid=8991|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Kill Jarien; Kill Sothos; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8991|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Devout Crown: Darkmaster Gandling in Scholomance (about 12%), and your Devout Robe: General Drakkisath in Upper Blackrock Spire (about 11%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=84199|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=84199|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Devout Crown; Collect Devout Robe|factionOnly=Alliance
turnin|Saving the Best for Last|qid=84199|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Devout Crown: Darkmaster Gandling in Scholomance (about 12%), and your Devout Robe: General Drakkisath in Upper Blackrock Spire (about 11%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=84206|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=84206|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Devout Crown; Collect Devout Robe|factionOnly=Horde
turnin|Saving the Best for Last|qid=84206|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_HEX_OF_WEAKNESS_AND_SHADOWGUARD|title=Hex of Weakness and Shadowguard|bracket=10-20|faction=Horde|levels=10-20|zone=Orgrimmar|confidence=external|source=polestar|races=Troll|classes=PRIEST
level|10|note=At 10, Tai'jin, the priest trainer inside the barracks of Razor Hill (the first building on the right as you come up the road from the Valley of Trials), hands you a Hex of Weakness letter for Ur'kyo in Orgrimmar. Razor Hill is on the road north to the city.
note|Talk to Tai'jin: Tai'jin: take his Hex of Weakness letter|map=Durotar|mapid=1411|x=54.2|y=43
level|10|note=At 10 in Mulgore, Var'jun, just south-west of Bloodhoof Village, hands you a Hex of Weakness letter for Ur'kyo in Orgrimmar.
note|Talk to Var'jun: Var'jun: take the Hex of Weakness letter|map=Mulgore|mapid=1412|x=46.2|y=62.3
level|10|note=At 10 in Thunder Bluff, Miles Welsh, the priest trainer in the cave under Spirit Rise, hands you a Hex of Weakness letter for Ur'kyo in Orgrimmar.
note|Talk to Miles Welsh: Miles Welsh: take his Hex of Weakness letter|map=Thunder Bluff|mapid=1456|x=25.4|y=15.4
level|10|note=At 10 in the Undercity, Aelthalyste, the priest trainer in the War Quarter, hands you a Hex of Weakness letter for Ur'kyo in Orgrimmar (the zeppelin from the tower outside the Undercity).
note|Talk to Aelthalyste: Aelthalyste: take her Hex of Weakness letter|map=Undercity|mapid=1458|x=49.1|y=18.3
level|10|note=At 10, go to Ur'kyo, the priest trainer in a hut in the Valley of Spirits, Orgrimmar's south-west corner: he gives Hex of Weakness and takes it back at once. No letter needed.
accept|Hex of Weakness|qid=5652|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.5
turnin|Hex of Weakness|qid=5652|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.8|note=Ur'kyo: Hex of Weakness
turnin|Hex of Weakness|qid=5654|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.8|note=Follow the road north from Razor Hill into Orgrimmar and west to the Valley of Spirits: Ur'kyo takes the letter and teaches Hex of Weakness. Ur'kyo: Hex of Weakness
turnin|Hex of Weakness|qid=5655|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.8|note=Hand the letter to Ur'kyo in the Valley of Spirits, Orgrimmar (from Mulgore: north through the Barrens and east into Durotar, or fly from Thunder Bluff once you know Orgrimmar's flight path). Ur'kyo: Hex of Weakness
turnin|Hex of Weakness|qid=5656|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.8|note=Hand the letter to Ur'kyo in the Valley of Spirits, Orgrimmar (from Mulgore: north through the Barrens and east into Durotar, or fly from Thunder Bluff once you know Orgrimmar's flight path). Ur'kyo: Hex of Weakness
turnin|Hex of Weakness|qid=5657|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.8|note=Hand the letter to Ur'kyo in the Valley of Spirits, Orgrimmar (the zeppelin from Tirisfal Glades lands outside Orgrimmar). Ur'kyo: Hex of Weakness
level|20|note=At 20 in Thunder Bluff, Miles Welsh in the cave under Spirit Rise hands you a Shadowguard letter for Ur'kyo in Orgrimmar.
note|Talk to Miles Welsh: Miles Welsh: take his Shadowguard letter|map=Thunder Bluff|mapid=1456|x=25.4|y=15.4
level|20|note=At 20 in the Undercity, Aelthalyste in the War Quarter hands you a Shadowguard letter for Ur'kyo in Orgrimmar.
note|Talk to Aelthalyste: Aelthalyste: take her Shadowguard letter|map=Undercity|mapid=1458|x=49.1|y=18.3
level|20|note=At 20, Ur'kyo in the Valley of Spirits teaches Shadowguard with a quest he gives and takes back at once.
accept|Shadowguard|qid=5680|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.5
turnin|Shadowguard|qid=5680|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.8|note=Ur'kyo: Shadowguard
turnin|Shadowguard|qid=5642|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.8|note=Hand the letter to Ur'kyo in the Valley of Spirits, Orgrimmar (from Mulgore: north through the Barrens and east into Durotar, or fly from Thunder Bluff once you know Orgrimmar's flight path). Ur'kyo: Shadowguard
turnin|Shadowguard|qid=5643|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.5|y=87.8|note=Hand the letter to Ur'kyo in the Valley of Spirits, Orgrimmar (the zeppelin from Tirisfal Glades lands outside Orgrimmar). Ur'kyo: Shadowguard
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_PRIEST_ROBES_ALLIANCE|title=Priest Robes at 5 (Alliance)|bracket=1-10|faction=Alliance|levels=5-6|zone=Elwynn Forest|confidence=external|source=polestar|races=Human,Dwarf,Gnome,NightElf|classes=PRIEST
level|5|race=Human|note=At 5, Priestess Anetta, the priest trainer inside Northshire Abbey, sends you to Priestess Josetta in Goldshire. Train Lesser Heal (Rank 2) from Anetta while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank.
accept|In Favor of the Light|qid=5623|npc=Priestess Anetta|map=Elwynn Forest|mapid=1429|x=49.7|y=39.5|race=Human
turnin|In Favor of the Light|qid=5623|npc=Priestess Josetta|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|race=Human|note=Follow the road south out of Northshire Valley to Goldshire. Priestess Josetta is upstairs in the Lion's Pride Inn.
accept|Garments of the Light|qid=5624|npc=Priestess Josetta|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|race=Human
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|note=Lesser Heal (Rank 2), if Anetta did not teach it yet|race=Human
complete|Garments of the Light|qid=5624|map=Elwynn Forest|mapid=1429|x=48.1|y=68|era=1|note=Guard Roberts kneels by a tree on the lake shore east of Goldshire, off the road: walk along the shore, the minimap misses him from the road. Cast Lesser Heal (Rank 2) on him first, then Power Word: Fortitude. Rank 1 of Lesser Heal does not count; drag Rank 2 onto your bar from the spellbook (or cast both from the spellbook if an action bar addon gets in the way). He walks off once both land and is back in about 3 minutes. Kill Guard Roberts: Heal and fortify Guard Roberts|race=Human
turnin|Garments of the Light|qid=5624|npc=Priestess Josetta|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|race=Human|note=Back upstairs in the Lion's Pride Inn: Josetta gives you Friar's Robes of the Light.
level|5|race=Dwarf,Gnome|note=At 5, Branstock Khalder, the priest trainer inside Anvilmar in Coldridge Valley, sends you to Maxan Anvol in Kharanos. Train Lesser Heal (Rank 2) from him while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank.
accept|In Favor of the Light|qid=5626|npc=Branstock Khalder|map=Dun Morogh|mapid=1426|x=28.6|y=66.4|race=Dwarf,Gnome
turnin|In Favor of the Light|qid=5626|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|race=Dwarf,Gnome|note=Take the tunnel north-east out of Coldridge Valley and follow the road east to Kharanos. Maxan Anvol is inside the Thunderbrew Distillery.
accept|Garments of the Light|qid=5625|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|race=Dwarf,Gnome
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Lesser Heal (Rank 2), if Branstock Khalder did not teach it yet|race=Dwarf,Gnome
complete|Garments of the Light|qid=5625|map=Dun Morogh|mapid=1426|x=45.8|y=54.6|era=1|note=Mountaineer Dolf kneels on a ridge between two low walls just south of Kharanos, across the road from the hunter pet trainer: if the road starts going downhill, you have passed him. Cast Lesser Heal (Rank 2) on him first, then Power Word: Fortitude; he speaks after each spell. Rank 1 of Lesser Heal does not count. Kill Mountaineer Dolf: Heal and fortify Mountaineer Dolf|race=Dwarf,Gnome
turnin|Garments of the Light|qid=5625|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|race=Dwarf,Gnome|note=Back inside the Thunderbrew Distillery: Maxan Anvol gives you Friar's Robes of the Light.
level|5|race=NightElf|note=At 5, Shanda, the priest trainer on the second level of Aldrassil, the great tree in Shadowglen, sends you to Laurna Morninglight in Dolanaar. Train Lesser Heal (Rank 2) from her while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank.
accept|In Favor of Elune|qid=5622|npc=Shanda|map=Teldrassil|mapid=1438|x=59.1|y=40.5|race=NightElf
turnin|In Favor of Elune|qid=5622|npc=Laurna Morninglight|map=Teldrassil|mapid=1438|x=55.5|y=56.7|race=NightElf|note=Leave Shadowglen by the ramp and follow the road south-west to Dolanaar. Laurna Morninglight is in the building at the north edge of the village.
accept|Garments of the Moon|qid=5621|npc=Laurna Morninglight|map=Teldrassil|mapid=1438|x=55.5|y=56.7|race=NightElf
train|Train at your class trainer|map=Teldrassil|mapid=1438|x=55.5|y=56.7|note=Lesser Heal (Rank 2), if Shanda did not teach it yet|race=NightElf
complete|Garments of the Moon|qid=5621|map=Teldrassil|mapid=1438|x=57.2|y=63.5|era=1|note=Sentinel Shaya kneels on the rocks at the edge of Lake Al'Ameth, about 100 yards south of Dolanaar, with no quest mark over her. Cast Lesser Heal (Rank 2) on her first, then Power Word: Fortitude; she runs off toward the lake once both land and is back in about 5 minutes. Rank 1 of Lesser Heal does not count. Kill Sentinel Shaya: Heal and fortify Sentinel Shaya|race=NightElf
turnin|Garments of the Moon|qid=5621|npc=Laurna Morninglight|map=Teldrassil|mapid=1438|x=55.5|y=56.7|race=NightElf|note=Back at the north edge of Dolanaar: Laurna Morninglight gives you the Moon Robes of Elune.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_PRIEST_ROBES_HORDE|title=Priest Robes at 5 (Horde)|bracket=1-10|faction=Horde|levels=5-6|zone=Durotar|confidence=external|source=polestar|races=Troll,Scourge|classes=PRIEST
level|5|race=Troll|note=At 5, Ken'jai, the priest trainer in the Den in the middle of the Valley of Trials, sends you to Tai'jin in Razor Hill. Train Lesser Heal (Rank 2) from him while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank.
accept|In Favor of Spirituality|qid=5649|npc=Ken'jai|map=Durotar|mapid=1411|x=42.4|y=68.8|race=Troll
turnin|In Favor of Spirituality|qid=5649|npc=Tai'jin|map=Durotar|mapid=1411|x=54.2|y=43|race=Troll|note=Follow the road out of the Valley of Trials north-east to Razor Hill. Tai'jin is inside the barracks, the first building on the right as you come into town.
accept|Garments of Spirituality|qid=5648|npc=Tai'jin|map=Durotar|mapid=1411|x=54.2|y=43|race=Troll
train|Train at your class trainer|map=Durotar|mapid=1411|x=54.2|y=43|note=Lesser Heal (Rank 2), if Ken'jai did not teach it yet|race=Troll
complete|Garments of Spirituality|qid=5648|map=Durotar|mapid=1411|x=53.1|y=46.5|era=1|note=Grunt Kor'ja kneels behind a group of rocks just off the road, a short walk south of Razor Hill. Cast Lesser Heal (Rank 2) on her first, then Power Word: Fortitude. Rank 1 of Lesser Heal does not count; drag Rank 2 onto your bar from the spellbook. She leaves once both land and is back in about 5 minutes. Kill Grunt Kor'ja: Heal and fortify Grunt Kor'ja|race=Troll
turnin|Garments of Spirituality|qid=5648|npc=Tai'jin|map=Durotar|mapid=1411|x=54.2|y=43|race=Troll|note=Back in the Razor Hill barracks: Tai'jin gives you the Juju Hex Robes.
level|5|race=Scourge|note=At 5, Dark Cleric Duesten, the priest trainer in the chapel of Deathknell, sends you to Dark Cleric Beryl in Brill. Train Lesser Heal (Rank 2) from him while you are here: it opens at level 4 for 1 silver, and the next quest needs exactly that rank.
accept|In Favor of Darkness|qid=5651|npc=Dark Cleric Duesten|map=Tirisfal Glades|mapid=1420|x=31|y=66.1|race=Scourge
turnin|In Favor of Darkness|qid=5651|npc=Dark Cleric Beryl|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.1|race=Scourge|note=Follow the road east out of Deathknell to Brill. Dark Cleric Beryl is upstairs in the inn, Gallows' End Tavern.
accept|Garments of Darkness|qid=5650|npc=Dark Cleric Beryl|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.1|race=Scourge
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.1|note=Lesser Heal (Rank 2), if Duesten did not teach it yet|race=Scourge
complete|Garments of Darkness|qid=5650|map=Tirisfal Glades|mapid=1420|x=59.2|y=46.5|era=1|note=Deathguard Kel kneels, half-dead, beside the north gate of Brill's graveyard, a short walk north of the inn. Cast Lesser Heal (Rank 2) on him first, then Power Word: Fortitude: Fortitude first does not count, nor does Rank 1 of Lesser Heal. If an addon gets in the way, cast both from the spellbook. Kill Deathguard Kel: Heal and fortify Deathguard Kel|race=Scourge
turnin|Garments of Darkness|qid=5650|npc=Dark Cleric Beryl|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.1|race=Scourge|note=Back upstairs in the Brill inn: Beryl gives you the Acolyte's Sacrificial Robes.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_STARSHARDS_AND_ELUNES_GRACE|title=Starshards and Elune's Grace|bracket=10-20|faction=Alliance|levels=10-20|zone=Darnassus|confidence=external|source=polestar|races=NightElf|classes=PRIEST
level|10|note=At 10, Laurna Morninglight, the priest trainer in the building at the north edge of Dolanaar, hands you Returning Home, a letter for Priestess Alathea in Darnassus. Dolanaar is on the road west to Darnassus.
note|Talk to Laurna Morninglight: Laurna Morninglight: take Returning Home|map=Teldrassil|mapid=1438|x=55.5|y=56.7
level|10|note=At 10 in Elwynn Forest, Priestess Josetta, upstairs in the Lion's Pride Inn in Goldshire, hands you Returning Home, a letter for Priestess Alathea in Darnassus.
note|Talk to Priestess Josetta: Priestess Josetta: take Returning Home|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7
level|10|note=At 10 in Dun Morogh, Maxan Anvol, the priest trainer inside the Thunderbrew Distillery in Kharanos, hands you Returning Home, a letter for Priestess Alathea in Darnassus.
note|Talk to Maxan Anvol: Maxan Anvol: take Returning Home|map=Dun Morogh|mapid=1426|x=47.3|y=52.2
level|10|note=At 10 in Stormwind, Brother Joshua at the altar of the Cathedral of Light hands you Returning Home, a letter for Priestess Alathea in Darnassus. Nara Meideros in the Park has the same letter.
note|Talk to Brother Joshua: Brother Joshua: take Returning Home|map=Stormwind|mapid=1453|x=49.5|y=45.1
level|10|note=At 10 in Ironforge, Braenna Flintcrag in the Hall of Mysteries (Mystic Ward) hands you Returning Home, a letter for Priestess Alathea in Darnassus.
note|Talk to Braenna Flintcrag: Braenna Flintcrag: take Returning Home|map=Ironforge|mapid=1455|x=24.8|y=9.1
level|10|note=At 10, go to Priestess Alathea on the upper balcony of the Temple of the Moon, at the south end of Darnassus: take the ramp up from the temple floor; she stands beside Tyrande Whisperwind. Stars of Elune is given and taken back at once and teaches Starshards. No letter needed. Forever made Starshards hit much harder, on a 30-second cooldown.
accept|Stars of Elune|qid=5627|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=81
turnin|Stars of Elune|qid=5627|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Priestess Alathea: Starshards
turnin|Returning Home|qid=5629|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Take the road west from Dolanaar into Darnassus and go up to the upper balcony of the Temple of the Moon, beside Tyrande Whisperwind: Priestess Alathea takes Returning Home and teaches Starshards. Priestess Alathea: Starshards
turnin|Returning Home|qid=5628|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Returning Home goes to Priestess Alathea, on the upper balcony of the Temple of the Moon in Darnassus, beside Tyrande Whisperwind: take the boat from Stormwind Harbor (or Menethil Harbor) to Auberdine, the boat on to Rut'theran Village, then the portal up into Darnassus. Priestess Alathea: Starshards
turnin|Returning Home|qid=5630|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Returning Home goes to Priestess Alathea, on the upper balcony of the Temple of the Moon in Darnassus, beside Tyrande Whisperwind: take the boat from Stormwind Harbor (or Menethil Harbor) to Auberdine, the boat on to Rut'theran Village, then the portal up into Darnassus. Priestess Alathea: Starshards
turnin|Returning Home|qid=5631|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Returning Home goes to Priestess Alathea, on the upper balcony of the Temple of the Moon in Darnassus, beside Tyrande Whisperwind: take the boat from Stormwind Harbor (or Menethil Harbor) to Auberdine, the boat on to Rut'theran Village, then the portal up into Darnassus. Priestess Alathea: Starshards
turnin|Returning Home|qid=5632|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Returning Home goes to Priestess Alathea, on the upper balcony of the Temple of the Moon in Darnassus, beside Tyrande Whisperwind: take the boat from Stormwind Harbor (or Menethil Harbor) to Auberdine, the boat on to Rut'theran Village, then the portal up into Darnassus. Priestess Alathea: Starshards
turnin|Returning Home|qid=5633|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Returning Home goes to Priestess Alathea, on the upper balcony of the Temple of the Moon in Darnassus, beside Tyrande Whisperwind: take the boat from Stormwind Harbor (or Menethil Harbor) to Auberdine, the boat on to Rut'theran Village, then the portal up into Darnassus. Priestess Alathea: Starshards
level|20|note=At 20 in Stormwind, High Priestess Laurena at the altar of the Cathedral of Light hands you an Elune's Grace letter for Priestess Alathea in Darnassus. Nara Meideros in the Park has the same letter.
note|Talk to High Priestess Laurena: High Priestess Laurena: take her Elune's Grace letter|map=Stormwind|mapid=1453|x=49.5|y=44.7
level|20|note=At 20 in Ironforge, High Priest Rohan in the Hall of Mysteries (Mystic Ward) hands you an Elune's Grace letter for Priestess Alathea in Darnassus.
note|Talk to High Priest Rohan: High Priest Rohan: take his Elune's Grace letter|map=Ironforge|mapid=1455|x=24.9|y=7.5
level|20|note=At 20, Priestess Alathea on the upper balcony of the Temple of the Moon, beside Tyrande Whisperwind, teaches Elune's Grace with a quest she gives and takes back at once. In Forever, Elune's Grace halves the chance for melee and ranged attacks to hit you for 15 seconds or until three attacks miss.
accept|Elune's Grace|qid=5672|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=81
turnin|Elune's Grace|qid=5672|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Priestess Alathea: Elune's Grace
turnin|Elune's Grace|qid=5673|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Hand Laurena's letter to Priestess Alathea, on the upper balcony of the Temple of the Moon in Darnassus, beside Tyrande Whisperwind: the boat from Stormwind Harbor (or Menethil Harbor) to Auberdine, the boat on to Rut'theran Village, then the portal up into Darnassus. Priestess Alathea: Elune's Grace
turnin|Elune's Grace|qid=5674|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Hand Nara's letter to Priestess Alathea, on the upper balcony of the Temple of the Moon in Darnassus, beside Tyrande Whisperwind: the boat from Stormwind Harbor (or Menethil Harbor) to Auberdine, the boat on to Rut'theran Village, then the portal up into Darnassus. Priestess Alathea: Elune's Grace
turnin|Elune's Grace|qid=5675|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Hand Rohan's letter to Priestess Alathea, on the upper balcony of the Temple of the Moon in Darnassus, beside Tyrande Whisperwind: the boat from Stormwind Harbor (or Menethil Harbor) to Auberdine, the boat on to Rut'theran Village, then the portal up into Darnassus. Priestess Alathea: Elune's Grace
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_PRIEST_TOUCH_OF_WEAKNESS_AND_DARK_SACRIFICE|title=Touch of Weakness and Dark Sacrifice|bracket=10-20|faction=Horde|levels=10-20|zone=Undercity|confidence=external|source=polestar|races=Scourge|classes=PRIEST
level|10|note=At 10 in Durotar, Tai'jin, the priest trainer inside the barracks of Razor Hill, hands you a Touch of Weakness letter for Aelthalyste in the Undercity.
note|Talk to Tai'jin: Tai'jin: take his Touch of Weakness letter|map=Durotar|mapid=1411|x=54.2|y=43
level|10|note=At 10 in Orgrimmar, Ur'kyo in the Valley of Spirits hands you a Touch of Weakness letter for Aelthalyste in the Undercity. The zeppelin to Tirisfal Glades leaves from the tower outside Orgrimmar's front gate.
note|Talk to Ur'kyo: Ur'kyo: take his Touch of Weakness letter|map=Orgrimmar|mapid=1454|x=35.5|y=87.5
level|10|note=At 10 in Mulgore, Var'jun, just south-west of Bloodhoof Village, hands you a Touch of Weakness letter for Aelthalyste in the Undercity.
note|Talk to Var'jun: Var'jun: take the Touch of Weakness letter|map=Mulgore|mapid=1412|x=46.2|y=62.3
level|10|note=At 10 in Thunder Bluff, Miles Welsh, the priest trainer in the cave under Spirit Rise, hands you a Touch of Weakness letter for Aelthalyste in the Undercity.
note|Talk to Miles Welsh: Miles Welsh: take his Touch of Weakness letter|map=Thunder Bluff|mapid=1456|x=25.4|y=15.4
level|10|note=At 10, go to Aelthalyste, the priest trainer in the Undercity's War Quarter: she gives Touch of Weakness and takes it back at once. No letter needed. From Brill, follow the road south to the ruined city of Lordaeron; the Undercity's lifts are at the back of the throne room. Touch of Weakness strikes the next melee attacker for Shadow damage and lowers its melee attack power for 2 minutes.
accept|Touch of Weakness|qid=5658|npc=Aelthalyste|map=Undercity|mapid=1458|x=49.1|y=18.3
turnin|Touch of Weakness|qid=5658|npc=Aelthalyste|map=Undercity|mapid=1458|x=49|y=18.3|note=Aelthalyste: Touch of Weakness
turnin|Touch of Weakness|qid=5660|npc=Aelthalyste|map=Undercity|mapid=1458|x=49|y=18.3|note=Hand the letter to Aelthalyste in the Undercity's War Quarter: the zeppelin from the tower outside Orgrimmar lands in Tirisfal Glades, a short walk from the Undercity. Aelthalyste: Touch of Weakness
turnin|Touch of Weakness|qid=5661|npc=Aelthalyste|map=Undercity|mapid=1458|x=49|y=18.3|note=Hand the letter to Aelthalyste in the Undercity's War Quarter: travel to Orgrimmar and take the zeppelin to Tirisfal Glades. Aelthalyste: Touch of Weakness
turnin|Touch of Weakness|qid=5662|npc=Aelthalyste|map=Undercity|mapid=1458|x=49|y=18.3|note=Hand the letter to Aelthalyste in the Undercity's War Quarter: the zeppelin from the tower outside Orgrimmar lands in Tirisfal Glades. Aelthalyste: Touch of Weakness
turnin|Touch of Weakness|qid=5663|npc=Aelthalyste|map=Undercity|mapid=1458|x=49|y=18.3|note=Hand the letter to Aelthalyste in the Undercity's War Quarter: travel to Orgrimmar and take the zeppelin to Tirisfal Glades. Aelthalyste: Touch of Weakness
level|20|note=At 20 in Orgrimmar, Ur'kyo in the Valley of Spirits hands you a Dark Sacrifice letter for Aelthalyste in the Undercity.
note|Talk to Ur'kyo: Ur'kyo: take his Dark Sacrifice letter|map=Orgrimmar|mapid=1454|x=35.5|y=87.5
level|20|note=At 20 in Thunder Bluff, Miles Welsh in the cave under Spirit Rise hands you a Dark Sacrifice letter for Aelthalyste in the Undercity.
note|Talk to Miles Welsh: Miles Welsh: take his Dark Sacrifice letter|map=Thunder Bluff|mapid=1456|x=25.4|y=15.4
level|20|note=At 20, Aelthalyste in the War Quarter teaches Dark Sacrifice with a quest she gives and takes back at once (its text still speaks of Devouring Plague, which every priest now learns from the trainer).
accept|Dark Sacrifice|qid=5679|npc=Aelthalyste|map=Undercity|mapid=1458|x=49.1|y=18.3
turnin|Dark Sacrifice|qid=5679|npc=Aelthalyste|map=Undercity|mapid=1458|x=49|y=18.3|note=Aelthalyste: Dark Sacrifice
turnin|Dark Sacrifice|qid=5646|npc=Aelthalyste|map=Undercity|mapid=1458|x=49|y=18.3|note=Hand the letter to Aelthalyste in the Undercity's War Quarter: the zeppelin from the tower outside Orgrimmar lands in Tirisfal Glades. Aelthalyste: Dark Sacrifice
turnin|Dark Sacrifice|qid=5644|npc=Aelthalyste|map=Undercity|mapid=1458|x=49|y=18.3|note=Hand the letter to Aelthalyste in the Undercity's War Quarter: travel to Orgrimmar and take the zeppelin to Tirisfal Glades. Aelthalyste: Dark Sacrifice
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_BLADE_OF_CUNNING_ALLIANCE|title=Blade of Cunning (Alliance)|bracket=10-20|faction=Alliance|levels=10-12|zone=Elwynn Forest|confidence=external|source=polestar|classes=ROGUE
level|10|race=Human,Skyborne|note=At 10 Keryn Sylvius, the rogue trainer upstairs in the Lion's Pride Inn in Goldshire, gives you a package for Master Mathias Shaw in Stormwind. Train Pick Pocket if you lack it: this chain needs it.
accept|Seek out SI: 7|qid=2205|npc=Keryn Sylvius|map=Elwynn Forest|mapid=1429|x=43.8|y=65.9|race=Human,Skyborne
turnin|Seek out SI: 7|qid=2205|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.9|race=Human,Skyborne|note=Head north to Stormwind. Shaw stands upstairs in the SI:7 building in Old Town (the quest says the Barracks; it means SI:7).
accept|Snatch and Grab|qid=2206|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=71|race=Human,Skyborne
complete|Snatch and Grab|qid=2206|map=Elwynn Forest|mapid=1429|x=48.1|y=87|era=1|note=The Defias Dockmaster (level 10, a goblin) works in the dock house at Jerod's Landing, on the river at Elwynn's southern edge, south of Goldshire. Stealth in and Pick Pocket him from behind: the schedule never drops from his corpse. Do not open with Sap or a fight: he calls in three waves of bodyguards. Keep away from the fireplaces in the house; they burn you out of stealth. He is back 2 to 5 minutes after a death. Collect Defias Shipping Schedule from Defias Dockmaster: Pick Pocket the Defias Dockmaster for the Defias Shipping Schedule|race=Human,Skyborne
turnin|Snatch and Grab|qid=2206|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.9|note=Master Mathias Shaw, SI:7|race=Human,Skyborne
level|10|race=Dwarf,Gnome|note=At 10 Hogral Bakkan, the rogue trainer in the Thunderbrew Distillery in Kharanos, sends you to Hulfdan Blackbeard in Ironforge.
accept|Road to Salvation|qid=2218|npc=Hogral Bakkan|map=Dun Morogh|mapid=1426|x=47.5|y=52.5|race=Dwarf,Gnome
turnin|Road to Salvation|qid=2218|npc=Hulfdan Blackbeard|map=Ironforge|mapid=1455|x=51.5|y=14.7|race=Dwarf,Gnome|note=Hulfdan Blackbeard is in the Forlorn Cavern, the rogue quarter in the north of Ironforge: go into the building with a shady dealer outside and down the stairs.
accept|Simple Subterfugin'|qid=2238|npc=Hulfdan Blackbeard|map=Ironforge|mapid=1455|x=51.7|y=14.7|race=Dwarf,Gnome
turnin|Simple Subterfugin'|qid=2238|npc=Onin MacHammar|map=Dun Morogh|mapid=1426|x=25.1|y=44.5|race=Dwarf,Gnome|note=Head west to Gnomeregan. Beside the road to its entrance stands a wooden spiral tower: Onin MacHammar waits stealthed on the top platform, next to a level 10 Leper Gnome, so you only see him up close.
accept|Onin's Report|qid=2239|npc=Onin MacHammar|map=Dun Morogh|mapid=1426|x=25.1|y=44.5|race=Dwarf,Gnome
turnin|Onin's Report|qid=2239|npc=Hulfdan Blackbeard|map=Ironforge|mapid=1455|x=51.5|y=14.7|note=Hulfdan Blackbeard, Ironforge|race=Dwarf,Gnome
level|10|race=NightElf|note=At 10 Jannok Breezesong, the rogue trainer in the Dolanaar inn, gives you a rose for Syurna in Darnassus. If you lose the rose, abandon the quest and take it again.
accept|The Apple Falls|qid=2241|npc=Jannok Breezesong|map=Teldrassil|mapid=1438|x=56.3|y=60.1|race=NightElf
turnin|The Apple Falls|qid=2241|npc=Syurna|map=Darnassus|mapid=1457|x=36.7|y=21.8|race=NightElf|note=Head west to Darnassus. Syurna is below ground in the Cenarion Enclave: the way down is the opening at the foot of the split tree left of the Arch Druid's tree, near the nightsaber trainer. Her map marker shows above ground.
accept|Destiny Calls|qid=2242|npc=Syurna|map=Darnassus|mapid=1457|x=36.8|y=21.9|race=NightElf
level|12|race=NightElf|note=Sethir the Ancient (level 12 satyr) lives out on a great branch north of the Oracle Glade: go through the V-shaped gap in the wall north of the glade and out along the branch. Pick his pocket for the journal; killing him does not give it, and a fight brings out three Minions of Sethir. He walks between the main branch and a side branch: wait stealthed at the far end of the main branch and pick him from behind when he comes back. Then Sprint away. He is back 8 1/2 minutes after a death.
complete|Destiny Calls|qid=2242|map=Teldrassil|mapid=1438|x=37.1|y=22.8|era=1|note=Collect Sethir's Journal from Sethir the Ancient: Pick Pocket Sethir the Ancient for Sethir's Journal|race=NightElf
turnin|Destiny Calls|qid=2242|npc=Syurna|map=Darnassus|mapid=1457|x=36.7|y=21.8|note=Syurna, Darnassus|race=NightElf
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_BLADE_OF_CUNNING_HORDE|title=Blade of Cunning (Horde)|bracket=10-20|faction=Horde|levels=10-13|zone=Durotar|confidence=external|source=polestar|classes=ROGUE
level|10|race=Orc|note=At 10 Kaplak, the rogue trainer in Razor Hill, sends you to Therzok in Orgrimmar. It is only a pointer: an Orc already in Orgrimmar can skip it and take The Shattered Hand from Therzok straight away.
accept|Therzok|qid=1859|npc=Kaplak|map=Durotar|mapid=1411|x=51.9|y=43.7|race=Orc
level|12|race=Orc,Troll|note=Therzok stands in the Cleft of Shadow, the canyon under the Valley of Strength. Trolls: take The Shattered Hand from him at 10.
turnin|Therzok|qid=1859|npc=Therzok|map=Orgrimmar|mapid=1454|x=42.8|y=53.4|race=Orc
accept|The Shattered Hand|qid=1963|npc=Therzok|map=Orgrimmar|mapid=1454|x=42.8|y=53.4|race=Orc,Troll
level|12|race=Orc,Troll|note=Tazan (level 13, not elite) is a troll pirate on the Merchant Coast south of Ratchet: he walks the fenced hill path between the lower pirate camp by the beached ship and the upper camp by a big tree. Fight him at the foot of the hill, away from the camps. He always drops his satchel and is back 4 1/2 minutes after a death; one satchel per kill, so two rogues need two kills. Hand the satchel in unopened: picking its lock now destroys it and you must kill him again.
complete|The Shattered Hand|qid=1963|map=Barrens|mapid=1413|x=63.1|y=44.3|era=1|note=Collect Tazan's Satchel from Tazan: Tazan's Satchel: Tazan|race=Orc,Troll
level|12|race=Orc,Troll
turnin|The Shattered Hand|qid=1963|npc=Therzok|map=Orgrimmar|mapid=1454|x=42.8|y=53.4|note=Therzok, Cleft of Shadow|race=Orc,Troll
accept|The Shattered Hand|qid=1858|npc=Therzok|map=Orgrimmar|mapid=1454|x=42.8|y=53.4|race=Orc,Troll
level|12|race=Orc,Troll|note=Therzok hands the satchel back: now open it. Gamon (level 12) kneels by the innkeeper in the inn in the Valley of Strength; stealth up and pick his pocket for Tazan's Key (do not kill him: the key almost never drops). Players often kill him, so you may wait up to 5 minutes for him. Then use the key on Tazan's Satchel in your bags. If you have trained Pick Lock, you can pick the satchel's lock instead.
note|Collect Tazan's Key from Gamon: Pick Pocket Gamon for Tazan's Key|map=Orgrimmar|mapid=1454|x=54|y=68|era=1|race=Orc,Troll
complete|The Shattered Hand|qid=1858|map=Orgrimmar|mapid=1454|x=54|y=68|era=1|note=Use Tazan's Satchel: Tazan's Satchel, once you have the key; Collect Tazan's Logbook: Tazan's Logbook, from the satchel|race=Orc,Troll
turnin|The Shattered Hand|qid=1858|npc=Therzok|map=Orgrimmar|mapid=1454|x=42.8|y=53.4|note=Therzok, Cleft of Shadow|race=Orc,Troll
level|10|race=Scourge|note=At 10 Marion Call, the rogue trainer upstairs in the Gallows' End Tavern in Brill, sends you to Mennet Carkad in the Undercity.
accept|Mennet Carkad|qid=1885|npc=Marion Call|map=Tirisfal Glades|mapid=1420|x=61.7|y=52|race=Scourge
level|12|race=Scourge|note=Mennet Carkad stands in the Rogues' Quarter.
turnin|Mennet Carkad|qid=1885|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.3|y=68.9|race=Scourge
accept|The Deathstalkers|qid=1886|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.2|y=69|race=Scourge
level|12|race=Scourge|note=Astor Hadren (level 13) walks the road between the Sepulcher and the Undercity, north of the Sepulcher. He looks like a friendly traveller with no quest mark, and both of his answers turn him hostile. His letter always drops, but guards nearby can take the kill and leave no loot; only one rogue per kill gets the letter. He is back 5 minutes after a death.
note|Talk to Astor Hadren|map=Silverpine Forest|mapid=1421|x=51.2|y=28.4|race=Scourge
complete|The Deathstalkers|qid=1886|map=Silverpine Forest|mapid=1421|x=49.8|y=27.9|note=Collect Astor's Letter of Introduction from Astor Hadren: Astor's Letter of Introduction: Astor Hadren|race=Scourge
turnin|The Deathstalkers|qid=1886|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.3|y=68.9|note=Mennet Carkad, Rogues' Quarter|race=Scourge
accept|The Deathstalkers|qid=1898|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.2|y=69|race=Scourge
level|12|race=Scourge|note=Andron Gant is in the Apothecarium, in its biggest room, where two huge guards watch a small bridge. His ledger is on the bookshelf in the back room behind him, not the shelf on the wall next to him.
turnin|The Deathstalkers|qid=1898|npc=Andron Gant|map=Undercity|mapid=1458|x=55.2|y=76.2|race=Scourge
accept|The Deathstalkers|qid=1899|npc=Andron Gant|map=Undercity|mapid=1458|x=55.2|y=76.2|race=Scourge
complete|The Deathstalkers|qid=1899|map=Undercity|mapid=1458|x=55.1|y=76.5|era=1|note=Collect Andron's Ledger from Andron's Bookshelf: Andron's Ledger: Andron's Bookshelf|race=Scourge
turnin|The Deathstalkers|qid=1899|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83|y=69.3|note=Mennet Carkad sends the ledger on to Varimathras, the big demon in the middle of the Hall of the Dark Lady in the Royal Quarter, past its elite guards; the way in is the passage off the Apothecarium. If you lose the ledger, take another from Andron Gant's bookshelf. Mennet Carkad, Rogues' Quarter|race=Scourge
accept|The Deathstalkers|qid=1978|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83|y=69.3|race=Scourge
turnin|The Deathstalkers|qid=1978|npc=Varimathras|map=Undercity|mapid=1458|x=56.6|y=91.7|note=Varimathras, Royal Quarter|race=Scourge
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_CERTIFICATE_OF_THIEVERY|title=Certificate of Thievery|bracket=10-20|faction=Alliance|levels=16-20|zone=Stormwind City|confidence=external|source=polestar|classes=ROGUE
level|16|race=Human,Skyborne|note=At 16 Keryn Sylvius, the rogue trainer upstairs in the Lion's Pride Inn in Goldshire, sends you to Renzik "The Shiv" in Stormwind. Taking it shuts out the other towns' breadcrumbs.
accept|SI:7|qid=2300|npc=Keryn Sylvius|map=Elwynn Forest|mapid=1429|x=43.8|y=65.9|race=Human,Skyborne
level|16|race=Dwarf,Gnome|note=At 16 Hogral Bakkan in the Thunderbrew Distillery in Kharanos sends you to Hulfdan Blackbeard in Ironforge's Forlorn Cavern.
accept|To Hulfdan!|qid=2299|npc=Hogral Bakkan|map=Dun Morogh|mapid=1426|x=47.5|y=52.5|race=Dwarf,Gnome
turnin|To Hulfdan!|qid=2299|npc=Hulfdan Blackbeard|map=Ironforge|mapid=1455|x=51.5|y=14.7|race=Dwarf,Gnome|note=Hulfdan Blackbeard is in the house with a shady dealer outside, in the Forlorn Cavern, down the stairs. Then fly or take the Deeprun Tram to Stormwind.
accept|Kingly Shakedown|qid=2298|npc=Hulfdan Blackbeard|map=Ironforge|mapid=1455|x=51.7|y=14.7|race=Dwarf,Gnome
level|16|race=NightElf|note=At 16 Jannok Breezesong in the Dolanaar inn sends you to Erion Shadewhisper in Darnassus.
accept|Erion Shadewhisper|qid=2259|npc=Jannok Breezesong|map=Teldrassil|mapid=1438|x=56.3|y=60.1|race=NightElf
turnin|Erion Shadewhisper|qid=2259|npc=Erion Shadewhisper|map=Darnassus|mapid=1457|x=34.6|y=25.6|note=Erion Shadewhisper stands in the Cenarion Enclave. Then the boat from Rut'theran Village to Auberdine, and the boat from Auberdine to Stormwind Harbor. Erion Shadewhisper, Darnassus|race=NightElf
accept|Erion's Behest|qid=2260|npc=Erion Shadewhisper|map=Darnassus|mapid=1457|x=34.6|y=25.6|race=NightElf
turnin|SI:7|qid=2300|npc=Renzik "The Shiv"|map=Stormwind|mapid=1453|x=78.3|y=71|race=Human,Skyborne|note=Renzik "The Shiv" stands upstairs in the SI:7 building in Old Town, behind the rogue trainers. Before you leave: if you lack Pick Lock, Lord Tony Romano in the SI:7 building teaches it; Lockpicking is the test of the next quest.
turnin|Kingly Shakedown|qid=2298|npc=Renzik "The Shiv"|map=Stormwind|mapid=1453|x=78.3|y=71|race=Dwarf,Gnome
turnin|Erion's Behest|qid=2260|npc=Renzik "The Shiv"|map=Stormwind|mapid=1453|x=78.3|y=71|race=NightElf
accept|Redridge Rendezvous|qid=2281|npc=Renzik "The Shiv"|map=Stormwind|mapid=1453|x=78.3|y=71
level|19|note=Head east through Elwynn Forest into Redridge, or fly to Lakeshire. Lucius stands on a crate on one of the Lakeshire docks, south of town; he gives you Thieves' Tools with the job (Gerald Crawley in Lakeshire sells more). Pick Lock does not work without the tools in your bags.
turnin|Redridge Rendezvous|qid=2281|npc=Lucius|map=Redridge Mountains|mapid=1433|x=23|y=52.1
accept|Alther's Mill|qid=2282|npc=Lucius|map=Redridge Mountains|mapid=1433|x=23|y=52.1
level|20|note=Alther's Mill stands east of Lakeshire, up off the road; Blackrock orcs roam near it. Inside, the Practice Lockboxes come back almost at once: pick them until Lucius's Lockbox opens for you (about 25 Lockpicking). Your Lockpicking cap rises 5 per level, so a low character may stall. Some boxes are trapped (a frost trap, for one); the skill still goes up. On Forever level 20 spiders wander near the boxes: clear them first or bring a friend. The lockbox always holds the token and is back two seconds after use. Practise on while it still gives skill: the next class quest needs about 75.
complete|Alther's Mill|qid=2282|map=Redridge Mountains|mapid=1433|x=46.7|y=44.8|note=Collect Token of Thievery from Lucius's Lockbox: Token of Thievery: Lucius's Lockbox
turnin|Alther's Mill|qid=2282|npc=Lucius|map=Redridge Mountains|mapid=1433|x=23|y=52.1|note=Lucius: Certificate of Thievery
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_DUNGEON_SET_2|title=Darkmantle Armor (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=ROGUE
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight Shadowcraft Armor pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=84152|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight Shadowcraft Armor pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=84159|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=84152|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=84159|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Shadowcraft Bracers: a rare drop from the mobs of Scholomance, Stratholme and Blackrock Spire, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84152|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Shadowcraft Bracers from Dark Shade|factionOnly=Alliance
turnin|An Earnest Proposition|qid=84152|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Shadowcraft Bracers: a rare drop from the mobs of Scholomance, Stratholme and Blackrock Spire, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84159|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Shadowcraft Bracers from Dark Shade|factionOnly=Horde
turnin|An Earnest Proposition|qid=84159|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|59|factionOnly=Alliance|note=Just Compensation takes your Shadowcraft Belt: a rare drop from the mobs of Blackrock Spire, or the auction house, and your Shadowcraft Gloves: Shadow Hunter Vosh'gajin in Lower Blackrock Spire (about 18%), or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=84168|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=84168|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Shadowcraft Belt from Scarshield Quartermaster; Collect Shadowcraft Gloves|factionOnly=Alliance
turnin|Just Compensation|qid=84168|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Just Compensation takes your Shadowcraft Belt: a rare drop from the mobs of Blackrock Spire, or the auction house, and your Shadowcraft Gloves: Shadow Hunter Vosh'gajin in Lower Blackrock Spire (about 18%), or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=84175|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=84175|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Shadowcraft Belt from Scarshield Quartermaster; Collect Shadowcraft Gloves|factionOnly=Horde
turnin|Just Compensation|qid=84175|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Shadowcraft Pants you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Shadowcraft Boots: Rattlegore in Scholomance (about 18%), your Shadowcraft Pants: Baron Rivendare in Stratholme (about 11%), and your Shadowcraft Spaulders: Cannon Master Willey in Stratholme (about 16%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=84184|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=84191|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=84184|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Shadowcraft Boots; Collect Shadowcraft Pants; Collect Shadowcraft Spaulders|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=84184|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=84191|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Shadowcraft Boots; Collect Shadowcraft Pants; Collect Shadowcraft Spaulders|factionOnly=Horde
turnin|Anthion's Parting Words|qid=84191|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8964|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Tyr's Hand, the Scarlet town in the south-east of the Eastern Plaguelands, the Scarlet Praetorians (level 56-57 elites) of its upper courtyard drop the Brilliant Sword of Zealotry (a rare drop: up to about 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8964|map=Eastern Plaguelands|mapid=1423|x=75.8|y=72.1|note=Collect Brilliant Sword of Zealotry from Scarlet Praetorian
turnin|Components of Importance|qid=8964|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8968|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Jarien and Sothos to Balnazzar's chamber at the end of Stratholme's Scarlet side, through the main gate: clear to it first. Use the brazier there, kill Jarien and Sothos and loot the piece. Both are elites: Jarien cleaves, so tank him facing away; Sothos fears. When one falls the other's spirit fights on. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Jarien and Sothos|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4
complete|The Left Piece of Lord Valthalak's Amulet|qid=8968|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Kill Jarien; Kill Sothos; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8968|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8985|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At the Frostmaul giants' gorge in southern Winterspring, south of Everlook, Frostmaul Giants and Frostmaul Preservers (level 59-60 elites) drop the Starbreeze Village Relic (a rare drop: it can take dozens of kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8985|map=Winterspring|mapid=1452|x=61.8|y=68.6|era=1|note=Collect Starbreeze Village Relic from Frostmaul Giant
turnin|More Components of Importance|qid=8985|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8990|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Isalien to the shrine by Alzzin the Wildshaper at the end of Dire Maul East: clear the area first. Use the brazier there, kill Isalien and loot the piece. She is an elite priestess spirit with a hippogryph at her side and strong heals: interrupt her or drain her mana. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Isalien|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Right Piece of Lord Valthalak's Amulet|qid=8990|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Kill Isalien; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Feralas|mapid=1444|x=59.2|y=45.1
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8990|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Shadowcraft Cap: Darkmaster Gandling in Scholomance (about 11%), and your Shadowcraft Tunic: General Drakkisath in Upper Blackrock Spire (about 10%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=84200|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=84200|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Shadowcraft Cap; Collect Shadowcraft Tunic|factionOnly=Alliance
turnin|Saving the Best for Last|qid=84200|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Shadowcraft Cap: Darkmaster Gandling in Scholomance (about 11%), and your Shadowcraft Tunic: General Drakkisath in Upper Blackrock Spire (about 10%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=84207|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=84207|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Shadowcraft Cap; Collect Shadowcraft Tunic|factionOnly=Horde
turnin|Saving the Best for Last|qid=84207|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_PLUNDERING_THE_PLUNDERERS|title=Plundering the Plunderers|bracket=10-20|faction=Horde|levels=16-20|zone=Orgrimmar|confidence=external|source=polestar|classes=ROGUE
level|16|race=Orc,Troll,Skyborne|note=At 16 Kaplak, the rogue trainer in Razor Hill, sends you to Shenthul in Orgrimmar.
accept|To Orgrimmar!|qid=2380|npc=Kaplak|map=Durotar|mapid=1411|x=51.9|y=43.7|race=Orc,Troll,Skyborne
level|16|race=Scourge|note=At 16 Mennet Carkad in the Rogues' Quarter sends you to Shenthul in Orgrimmar. Take Fenwick Thatros from him too; it is done in Silverpine Forest at the end of this guide.
accept|Find the Shattered Hand|qid=2378|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.3|y=68.9|race=Scourge
accept|Fenwick Thatros|qid=1998|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.2|y=69|race=Scourge
turnin|To Orgrimmar!|qid=2380|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43|y=53.5|race=Orc,Troll,Skyborne|note=Undead take the zeppelin from the towers outside the Undercity to Durotar. Shenthul and Zando'zan stand in the Cleft of Shadow, the canyon under the Valley of Strength. Train Pick Lock from Shenthul (or any rogue trainer) now if you lack it: this job is a lockpicking test.
turnin|Find the Shattered Hand|qid=2378|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43|y=53.3|race=Scourge
accept|Zando'zan|qid=2379|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43|y=53.3
turnin|Zando'zan|qid=2379|npc=Zando'zan|map=Orgrimmar|mapid=1454|x=43|y=52.9
accept|Wrenix of Ratchet|qid=2382|npc=Zando'zan|map=Orgrimmar|mapid=1454|x=43|y=52.9
level|17|note=Fly or walk to Ratchet on the Barrens coast. Wrenix the Wretched stands in a small shed near the bank, up the hill to the left before the docks. His Gizmotronic Apparatus beside him hands out what the job needs: take an E.C.A.C. and Thieves' Tools (Pick Lock does not work without the tools in your bags).
turnin|Wrenix of Ratchet|qid=2382|npc=Wrenix the Wretched|map=Barrens|mapid=1413|x=63|y=36.4
accept|Plundering the Plunderers|qid=2381|npc=Wrenix the Wretched|map=Barrens|mapid=1413|x=63|y=36.4
note|Buy E.C.A.C. from Wrenix's Gizmotronic Apparatus|map=Barrens|mapid=1413|x=63.1|y=36.3|note=E.C.A.C.: Wrenix's Gizmotronic Apparatus
note|Buy Thieves' Tools from Wrenix's Gizmotronic Apparatus|map=Barrens|mapid=1413|x=63.1|y=36.3
level|18|note=Follow the coast south from Ratchet to the first beached pirate ship, the Tide Razor, and climb aboard up its bow. On the middle deck the Buccaneer's Strongboxes come back fast: pick them until your Lockpicking is about 30 (a few are trapped with a frost nova or turn you into a rat; picking still works as a rat). Keep picking while they still give skill: the poisons job at 20 ends at a lockbox that needs about 75, and these boxes are the closest practice. Then go down to the bottom hold and pick the lock of The Jewel of the Southsea: it is empty, but opening it calls a giant level 50 Polly into the next room. The E.C.A.C., used on Polly from stealth, shrinks the parrot to level 18, and it drops the Southsea Treasure.
complete|Plundering the Plunderers|qid=2381|note=Use E.C.A.C.; Collect Southsea Treasure from Polly: Southsea Treasure: Polly, after the E.C.A.C.|map=Barrens|mapid=1413|x=64.8|y=45.5|era=1
turnin|Plundering the Plunderers|qid=2381|npc=Wrenix the Wretched|map=Barrens|mapid=1413|x=63|y=36.4|note=Wrenix the Wretched: ten Thistle Tea
complete|Fenwick Thatros|qid=1998|map=Silverpine Forest|mapid=1421|x=59.6|y=33.9|era=1|note=Take the zeppelin from Orgrimmar to the Undercity and head south into Silverpine. Fenwick Thatros (level 16) stands alone on the old ferry dock on Lordamere Lake, north-east of the Sepulcher. His Uppercut knocks you back, so do not fight him at the dock's edge. He always drops his head and is back 4 1/2 minutes after a death. Collect Fenwick's Head from Fenwick Thatros: Fenwick's Head: Fenwick Thatros|race=Scourge
level|19|race=Scourge|note=If you have no Thieves' Tools left, ask Estelle Gendry, the outfitter in the Rogues' Quarter.
turnin|Fenwick Thatros|qid=1998|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.3|y=68.9|note=Mennet Carkad, Rogues' Quarter|race=Scourge
accept|Tools of the Trade|qid=1999|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.2|y=69|race=Scourge
level|20|race=Scourge|note=The Kirin Tor keep their reports in walled Ambermill, in south-east Silverpine. Facing the town hall, take the building on the right: the Ambermill Strongbox is in a corner room upstairs (any Lockpicking opens it; the Thieves' Tools must be in your bags). Three casters of level 19-20 guard that floor and see through stealth, one walking in and out of the strongbox room: time it or fight them one at a time.
complete|Tools of the Trade|qid=1999|map=Silverpine Forest|mapid=1421|x=63.7|y=65.2|era=1|note=Collect Dalaran Status Report from Ambermill Strongbox: Dalaran Status Report: Ambermill Strongbox|race=Scourge
turnin|Tools of the Trade|qid=1999|npc=Mennet Carkad|map=Undercity|mapid=1458|x=83.3|y=68.9|note=Mennet Carkad, Rogues' Quarter|race=Scourge
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_POISONS_ALLIANCE|title=Poisons (Alliance)|bracket=20-30|faction=Alliance|levels=20-24|zone=Stormwind City|confidence=external|source=polestar|classes=ROGUE
level|20|note=At 20 Master Mathias Shaw, upstairs in the SI:7 building in Old Town, sends you to Agent Kearnen in Westfall. This chain is how you learn Poisons on Forever, so do not skip it.
accept|Mathias and the Defias|qid=2360|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.9
turnin|Mathias and the Defias|qid=2360|npc=Agent Kearnen|map=Westfall|mapid=1436|x=68.4|y=70.1|note=Kearnen hides stealthed against the west side of a big tree with two small trees in front of it, just north of Klaven Mortwake's Defias tower in the far east of Westfall, by the Duskwood border. Kearnen's Journal describes the tower's layout.
accept|Klaven's Tower|qid=2359|npc=Agent Kearnen|map=Westfall|mapid=1436|x=68.4|y=70.1
complete|Klaven's Tower|qid=2359|map=Westfall|mapid=1436|x=69.5|y=74|era=1|note=Klaven Mortwake on the top floor is a level 26 elite: easier at 24 or with a friend. Get the key first: the Malformed Defias Drone (level 23, the spiky-haired one trailing yellow sparkles) walks a loop around the tower; stealth up and Pick Pocket it from behind. Then up the tower past the Defias Tower Patrollers (23) and Sentries (24) to the Duskwood Chest beside Klaven's desk (Lockpicking about 70-75). Opening it poisons you with the Touch of Zanzil, which stops your stealth for a while. Collect Defias Tower Key from Malformed Defias Drone: Pick Pocket the Malformed Defias Drone for the Defias Tower Key; Collect Klaven Mortwake's Journal from Duskwood Chest: Klaven Mortwake's Journal: the Duskwood Chest, top floor
level|24|note=Get the key first. The Malformed Defias Drone (level 23, not elite) starts at the tower entrance and walks a loop around the outside; it is the spiky-haired one trailing yellow sparkles. Stealth up and Pick Pocket it from behind: it always has the key. It hits hard: if stealth breaks, Sprint away. Watch for the pair of Defias Drones that also patrol. Then sneak up the tower. Defias Tower Patrollers (23) and Sentries (24) guard the floors; an Ambush with a dagger kills them outright if you would rather clear them. Klaven Mortwake, a level 26 elite, waits on the top floor: Sap him, or bring a friend. The Duskwood Chest beside his desk needs Lockpicking of about 70-75 (practise on the boxes at Alther's Mill in Redridge first). A trick: while the Sentries are away, jump from the chair to the lamp to the bookshelf above the chest, step out of stealth and open the chest from there. Opening it poisons you with the Touch of Zanzil, which stops your stealth for a while and lets the drone see you; that is why the key comes first. Then get out.
complete|Klaven's Tower|qid=2359|map=Westfall|mapid=1436|x=69.5|y=74|era=1|note=Collect Defias Tower Key from Malformed Defias Drone: Pick Pocket the Malformed Defias Drone for the Defias Tower Key; Collect Klaven Mortwake's Journal from Duskwood Chest: Klaven Mortwake's Journal: the Duskwood Chest, top floor
turnin|Klaven's Tower|qid=2359|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.9|note=Mathias Shaw is upstairs in SI:7, north through Elwynn in Stormwind. He teaches Poisons and gives the Thistle Tea recipe. Poisons are made, not bought: each batch of Instant Poison takes a Dust of Decay and an Empty Vial, which Jasper Fel and Sloan McCoy sell in Old Town next to SI:7. A poison from the Poisons window then goes on the weapon. Master Mathias Shaw: Poisons
accept|The Touch of Zanzil|qid=2607|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=71
turnin|The Touch of Zanzil|qid=2607|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=79.9|y=69.9|note=The Touch of Zanzil still sits on you. Doc Mixilpixil works in the cellar of the SI:7 building: the stairs down are under the stairs to the upper floor, behind Jasper Fel. Target him and type /lay (nothing after it) to be examined, then wait. If he does nothing, abandon the quest, take it again and wait until he asks you to lie down.
accept|The Touch of Zanzil|qid=2608|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=79.9|y=69.9
complete|The Touch of Zanzil|qid=2608|map=Stormwind|mapid=1453|x=80.1|y=69.9|note=Diagnosis Complete: /lay with the Doc targeted
turnin|The Touch of Zanzil|qid=2608|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=80.1|y=70.2
accept|The Touch of Zanzil|qid=2609|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=80.1|y=70.2
note|Buy Simple Wildflowers|map=Stormwind|mapid=1453|x=69.4|y=71.6|note=All four are in Stormwind. Simple Wildflowers: Bernard or Felicia Gump's flower shop by the Trade District canal. A Leaded Vial: many general goods and alchemy vendors (Keldric Boucher, Jasper Fel and others). A Bronze Tube: the Auction House in the Trade District; the engineering suppliers keep only one and are nearly always sold out, and an engineer can make one. The Spool of Light Chartreuse Silk Thread lies on the floor beside the left end of the counter in The Finest Thread, the tailor's shop on the canals; you can only pick it up with this quest. If you skip the cure, an Anti-Venom (First Aid) or a druid's Cure Poison also clears the Touch of Zanzil.
note|Buy Leaded Vial|map=Stormwind|mapid=1453|x=80|y=70
note|Collect Bronze Tube: Bronze Tube: the Auction House|map=Stormwind|mapid=1453|x=61.2|y=71.3
complete|The Touch of Zanzil|qid=2609|map=Stormwind|mapid=1453|x=50.6|y=60.1|note=Collect Spool of Light Chartreuse Silk Thread
turnin|The Touch of Zanzil|qid=2609|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=79.9|y=69.9|note=Doc Mixilpixil: Eau de Mixilpixil
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_POISONS_HORDE|title=Poisons (Horde)|bracket=20-30|faction=Horde|levels=20-26|zone=Orgrimmar|confidence=external|source=polestar|classes=ROGUE
level|20|note=Gallywix's Lockbox at the end of the tower job needs Lockpicking of about 70-75. Train Pick Lock from Gest or Shenthul in the Cleft of Shadow if you lack it, carry Thieves' Tools, and pick the Buccaneer's Strongboxes on the middle deck of the Tide Razor, the beached pirate ship south of Ratchet: they come back fast. Your cap rises 5 per level.
goto|Tide Razor|map=Barrens|mapid=1413|x=64.4|y=45.4|era=1|radius=30
accept|The Shattered Salute|qid=2460|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43|y=53.5|note=Shenthul stands in the Cleft of Shadow, the canyon under the Valley of Strength. Take the quest and wait: he speaks three lines and salutes you. After his third line, target him and type /salute. If it does not count, abandon the quest and take it again. The tower job ahead is built around Ambush, which needs a dagger: if you have none, Kareth, the blade merchant in the Cleft of Shadow, sells a Jambiya.
complete|The Shattered Salute|qid=2460|map=Orgrimmar|mapid=1454|x=43|y=53.7|era=1|note=Shenthul: /salute Shenthul
turnin|The Shattered Salute|qid=2460|npc=Shenthul|map=Orgrimmar|mapid=1454|x=42.9|y=53.6
accept|Deep Cover|qid=2458|npc=Shenthul|map=Orgrimmar|mapid=1454|x=42.9|y=53.6|note=Deep Cover: keep the Flare Gun
note|Use Flare Gun: Flare Gun, twice, at Fizzule|map=Barrens|mapid=1413|x=55.4|y=5.6|era=1|note=The Venture Co. tower is above the Sludge Fen, north of the Crossroads. Fizzule stands under a tree east of the tower, outside it, and is hostile until signalled. The Flare Gun, fired twice at him from about 50 yards, then a /salute in front of him, is the signal: in any other order he attacks. Shenthul gives a new Flare Gun when the quest is taken again.
turnin|Deep Cover|qid=2458|npc=Taskmaster Fizzule|map=Barrens|mapid=1413|x=55.4|y=5.4|note=Taskmaster Fizzule: Fizzule's Whistle
accept|Mission: Possible But Not Probable|qid=2478|npc=Taskmaster Fizzule|map=Barrens|mapid=1413|x=55.4|y=5.4
complete|Mission: Possible But Not Probable|qid=2478|map=Barrens|mapid=1413|x=54.8|y=6|era=1|note=Grand Foreman Puzik Gallywix on the top floor is a level 23 elite: easier at 23 or with a friend. Fizzule turns hostile at every approach unless his whistle is used on him. First Pick Pocket Silixiz's Tower Key from Foreman Silixiz (level 22), who walks by the tower: stealth up behind him (killing him does not give it). Then clear the tower floor by floor (everything comes back after 4 1/2 minutes): Mutated Venture Co. Drones (25) on the ground floor, Patrollers on the second, Lookouts on the open third, Gallywix on top, back 10 minutes after a kill. Pick Gallywix's Lockbox beside him for the cache: it poisons you with the Touch of Zanzil, which weakens your stealth and agility until Serge Hinott cures it. Collect Silixiz's Tower Key from Foreman Silixiz: Pick Pocket Foreman Silixiz for Silixiz's Tower Key; Kill 2 Mutated Venture Co. Drone; Kill 2 Venture Co. Patroller; Kill 2 Venture Co. Lookout; Collect Gallywix's Head from Grand Foreman Puzik Gallywix: Gallywix's Head: Grand Foreman Puzik Gallywix (elite); Collect Cache of Zanzil's Altered Mixture from Gallywix's Lockbox: Cache of Zanzil's Altered Mixture: Gallywix's Lockbox
level|25|note=Fizzule turns hostile at every approach unless his whistle is used on him. Foreman Silixiz (level 22) walks by the tower: hug the wall, stealth up behind him and Pick Pocket the key. Killing him does not give it; if his pockets are empty, kill him and wait 4 1/2 minutes for him to come back. Inside, floor by floor (everything comes back after 4 1/2 minutes): the Mutated Venture Co. Drones (level 25) on the ground floor die to one Ambush with a dagger; the Patrollers on the second floor take half their health from a one-point Rupture; the Lookouts on the open third floor from a one-point Eviscerate. Grand Foreman Puzik Gallywix waits on the top floor: a level 23 elite, back 10 minutes after a kill. Open with Ambush (about half his health), then Gouge, Evasion, a healing potion and Thistle Tea; a friend makes it easy. One head per kill. Then pick Gallywix's Lockbox beside him for the cache: it poisons you with the Touch of Zanzil, which weakens your stealth and agility until Serge Hinott cures it.
complete|Mission: Possible But Not Probable|qid=2478|map=Barrens|mapid=1413|x=54.8|y=6|era=1|note=Collect Silixiz's Tower Key from Foreman Silixiz: Pick Pocket Foreman Silixiz for Silixiz's Tower Key; Kill 2 Mutated Venture Co. Drone; Kill 2 Venture Co. Patroller; Kill 2 Venture Co. Lookout; Collect Gallywix's Head from Grand Foreman Puzik Gallywix: Gallywix's Head: Grand Foreman Puzik Gallywix (elite); Collect Cache of Zanzil's Altered Mixture from Gallywix's Lockbox: Cache of Zanzil's Altered Mixture: Gallywix's Lockbox
turnin|Mission: Possible But Not Probable|qid=2478|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43|y=53.5|note=Fly back to Orgrimmar (Ratchet or the Crossroads; dying at the tower and taking the spirit healer's way back to the Crossroads is quicker). Keep Silixiz's Tower Key afterwards. Before you leave the Cleft, buy Dust of Decay and Empty Vials from Rekkul: once Hinott teaches Poisons, each batch of Instant Poison takes one of each. Shenthul: Recipe: Thistle Tea
accept|Hinott's Assistance|qid=2479|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43|y=53.3
turnin|Hinott's Assistance|qid=2479|npc=Serge Hinott|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=19.1|note=Take the zeppelin from Orgrimmar to the Undercity and follow the road south through Silverpine Forest into Hillsbrad, to Tarren Mill. Serge Hinott works in the building next to the flight path, beside Apothecary Lydon, a wagon outside. If you lost the Sample of Zanzil's Mixture, abandon and retake from Shenthul. Stay beside him for about a minute while he brews the cure; if it never finishes, abandon and retake from him. Then open Poisons from your spellbook to make Instant Poison from Rekkul's dust and vials, and use it on your weapon.
accept|Hinott's Assistance|qid=2480|npc=Serge Hinott|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=19.1
complete|Hinott's Assistance|qid=2480|note=Cure Completed: Wait for the cure
turnin|Hinott's Assistance|qid=2480|npc=Serge Hinott|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=19.1|note=Serge Hinott: Poisons
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_RAVENHOLDT|title=Ravenholdt|bracket=20-30|faction=Both|levels=24-36|zone=Hillsbrad Foothills|confidence=external|source=polestar|classes=ROGUE
level|24|note=At 24 any capital's rogue trainer (Master Mathias Shaw or Osborne the Night Man in Stormwind, Gest or Ormok in Orgrimmar, and the others) has an Elegant Letter from Ravenholdt for you: ask for it in their talk window. Open it: the quest gives you the Seal of Ravenholdt for Fahrad. Learn Detect Traps from your trainer first if you have not; the way in is a test of it.
accept|The Manor, Ravenholdt|qid=6681
complete|The Manor, Ravenholdt|qid=6681|map=Hillsbrad Foothills|mapid=1424|x=78.6|y=17.8|era=1|note=Horde fly to Tarren Mill, Alliance to Southshore. The trail to the manor is hard to see: it starts behind the plateau north of Durnholde Keep, east of Tarren Mill, climbs into the hills and bends twice to a small tunnel. A chest sits in the tunnel: do not open it. Cast Detect Traps near it and walk up close; that is the Rite of Cunning (it comes back after 5 minutes). Opening the chest calls Milton, an elite rogue of about level 32. Through the tunnel lies Ravenholdt Manor: Fahrad is upstairs inside. Do not attack anyone at the manor: it costs Ravenholdt reputation. Kill Ravenholdt: Rite of Cunning: Detect Traps beside the tunnel chest
turnin|The Manor, Ravenholdt|qid=6681|npc=Fahrad|map=Alterac Mountains|mapid=1416|x=84.5|y=80.3
accept|Syndicate Sabotage|qid=96779|npc=Myrokos Silentform|map=Alterac Mountains|mapid=1416|x=84.9|y=80.5
complete|Syndicate Sabotage|qid=96779|map=Hillsbrad Foothills|mapid=1424|x=79.6|y=45.4|era=1|note=Lord Tomas is inside Durnholde Keep, the Syndicate fortress south of the manor; he can stand in any of fifteen spots in the keep, so search. Quick and quiet, says Myrokos Silentform. Pick the pockets of the level 20-21 Syndicate Rogues, Shadow Mages and Watchmen on your way: they carry Syndicate Emblems for the guards' repeatable reputation quest. Kill Lord Tomas
turnin|Syndicate Sabotage|qid=96779|npc=Myrokos Silentform|map=Alterac Mountains|mapid=1416|x=84.9|y=80.5
turnin|Syndicate Emblems|qid=6701|npc=Ravenholdt Guard|map=Alterac Mountains|mapid=1416|x=85.2|y=79.4|note=Ravenholdt Guard: one emblem each time, 100 reputation
level|36|note=In your mid 30s Myrokos Silentform has two more jobs; take both. Barton leads a Syndicate scouting party at Strahnbrad, in the east of the Alterac Mountains, inside one of the houses with stealthed Syndicate around him. Pick his pocket for the report and do not kill him: he does not drop it. If you are lower than him he sees through stealth; Master of Deception helps, or Distract him, Vanish and come in from behind. Pick Pocket can miss several times in a row.
accept|What's the Big Idea?|qid=96781|npc=Myrokos Silentform|map=Alterac Mountains|mapid=1416|x=84.9|y=80.5
accept|A Way In|qid=96783|npc=Myrokos Silentform|map=Alterac Mountains|mapid=1416|x=84.9|y=80.5
complete|What's the Big Idea?|qid=96781|map=Alterac Mountains|mapid=1416|x=62.6|y=46.9|era=1|note=Collect Barton's Scouting Report from Barton: Pick Pocket Barton for Barton's Scouting Report
level|36|note=Back to Myrokos Silentform; the report sends you after the Perenolde heirlooms. Two towers stand among the Ruins of Alterac, in the middle of the Alterac Mountains, held by ogres: the shield lies in the northern tower, the sword in the southern one, which elite ogres ring and watch from far off. Stay stealthed; nothing guards the heirlooms inside.
turnin|What's the Big Idea?|qid=96781|npc=Myrokos Silentform|map=Alterac Mountains|mapid=1416|x=84.9|y=80.5
accept|Covert Extraction|qid=96782|npc=Myrokos Silentform|map=Alterac Mountains|mapid=1416|x=84.9|y=80.5
complete|Covert Extraction|qid=96782|map=Alterac Mountains|mapid=1416|x=41.4|y=40.2|era=1|note=Collect Royal Aegis of Perenolde: Royal Aegis of Perenolde, in the northern tower; Collect Blade of House Perenolde: Blade of House Perenolde, in the southern tower
turnin|Covert Extraction|qid=96782|npc=Myrokos Silentform|map=Alterac Mountains|mapid=1416|x=84.9|y=80.5
turnin|A Way In|qid=96783|npc=Syndicate Footlocker|map=Arathi Highlands|mapid=1417|x=32.3|y=26.6|era=1|note=Stromgarde Keep in western Arathi is a Syndicate stronghold; to get in you need a uniform. Northfold Manor, in north-western Arathi, is held by Syndicate Highwaymen, Pathstalkers and Mercenaries (level 30-32): find the Syndicate Footlocker there and take the uniform; that ends A Way In. Syndicate Footlocker, Northfold Manor
accept|Master of Disguise|qid=96784|npc=Syndicate Footlocker|map=Arathi Highlands|mapid=1417|x=32.3|y=26.6|era=1|why=Starts at an object: Syndicate Footlocker|note=Master of Disguise: the Syndicate Uniform|factionOnly=Horde
level|35|note=Stromgarde's Syndicate Prowlers and Conjurors are elite (level 35-36): a rogue of 36 can slip past them, but fighting one alone is hard, so stay hidden or bring a friend. Put on the Syndicate Uniform (Master of Disguise hands it to you at the footlocker) to pass as one of them; stealth or suspicious acts can break it. If the footlocker gave you no uniform, Anastasia hands you one with Ain't No Telling. Anastasia Miller is not inside the keep: she stands on a ledge on the outside of the castle wall. Jump across to it from the roof of the house beside the ledge.
turnin|Master of Disguise|qid=96784|npc=Anastasia Miller|map=Arathi Highlands|mapid=1417|x=26.8|y=64.4|era=1|factionOnly=Horde
accept|Ain't No Telling|qid=96785|npc=Anastasia Miller|map=Arathi Highlands|mapid=1417|x=26.8|y=64.4|era=1|note=Ain't No Telling
level|36|note=She will not talk without something to bargain with. Her stash is upstairs in a house close to the keep: take the Stolen Funds. If it is already open, wait for it to come back.
complete|Ain't No Telling|qid=96785|map=Arathi Highlands|mapid=1417|x=29.5|y=65.1|era=1|note=Collect Stolen Funds from Anastasia's Stash: Stolen Funds: Anastasia's Stash
turnin|Ain't No Telling|qid=96785|npc=Anastasia Miller|map=Arathi Highlands|mapid=1417|x=26.8|y=64.4|era=1
accept|The Syndicate Sting|qid=96786|npc=Anastasia Miller|map=Arathi Highlands|mapid=1417|x=26.8|y=64.4|era=1|note=The Syndicate Sting
level|35|note=Falconcrest's men make the handoff at the southern end of Thoradin's Wall, the old wall between Arathi and Hillsbrad. Kill the two guarding the box and take the Intercepted Shipment. Keep the Syndicate Uniform: Myrokos Silentform wants it back with the shipment.
complete|The Syndicate Sting|qid=96786|map=Arathi Highlands|mapid=1417|x=15.5|y=43|era=1|note=Collect Intercepted Shipment from Secret Shipment
turnin|The Syndicate Sting|qid=96786|npc=Myrokos Silentform|map=Alterac Mountains|mapid=1416|x=84.9|y=80.5|note=Myrokos Silentform: 70 silver, 300 Ravenholdt reputation
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_THE_AZURE_KEY|title=The Azure Key|bracket=50-60|faction=Both|levels=50-52|zone=Alterac Mountains|confidence=external|source=polestar|classes=ROGUE
level|50|factionOnly=Alliance|note=At 50 Osborne the Night Man in Stormwind's Old Town has it; so do Syurna in Darnassus and Hulfdan Blackbeard in Ironforge.
accept|A Simple Request|qid=8233|npc=Osborne the Night Man|map=Stormwind|mapid=1453|x=77.2|y=65.3|factionOnly=Alliance
level|50|factionOnly=Horde|note=At 50 Ormok in the Cleft of Shadow has it; so does Miles Dexter in the Undercity's Rogues' Quarter.
accept|A Simple Request|qid=8233|npc=Ormok|map=Orgrimmar|mapid=1454|x=43.9|y=54.6|factionOnly=Horde
level|51|note=Ravenholdt Manor hides in the hills east of Tarren Mill. Horde fly to Tarren Mill, Alliance to Southshore. The trail starts behind the plateau north of Durnholde Keep, climbs into the hills and runs through a small tunnel into the Alterac Mountains; Lord Jorach is inside the manor. Do not attack anyone at the manor: lost Ravenholdt reputation makes him refuse to speak to you.
turnin|A Simple Request|qid=8233|npc=Lord Jorach Ravenholdt|map=Alterac Mountains|mapid=1416|x=86.1|y=79
accept|Sealed Azure Bag|qid=8234|npc=Lord Jorach Ravenholdt|map=Alterac Mountains|mapid=1416|x=86.1|y=79
level|52|note=Alliance fly to Talrendis Point, Horde to Valormok. Only the level 50-51 Timbermaw Shamans in the furbolg hills of northern Azshara carry the bag (the level 47-49 furbolgs further south do not): about one kill in thirty drops it. Pick Pocket them instead and you lose no Timbermaw reputation; if you are Unfriendly or better with Timbermaw Hold, mark them At War in your reputation panel first. They cast Lightning Bolt and Lightning Cloud, heal each other and run at low health.
note|Get the flight path at Talrendis Point|npc=Jarrodenus|map=Azshara|mapid=1447|x=11.8|y=77.5|factionOnly=Alliance
note|Get the flight path at Valormok|npc=Kroum|map=Azshara|mapid=1447|x=21.9|y=49.7|factionOnly=Horde
complete|Sealed Azure Bag|qid=8234|map=Azshara|mapid=1447|x=42.5|y=28.9|era=1|note=Collect Sealed Azure Bag from Blackmaw Shaman: Sealed Azure Bag: Timbermaw Shaman
level|51|note=Sanath Lim-yo, camped below the cliffs just east of Valormok, teleports you up (dismount first); a trail leads to Xylem's tower.
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30
turnin|Sealed Azure Bag|qid=8234|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
accept|Encoded Fragments|qid=8235|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
level|53|note=The Forest Oozes (level 52-53, Diseased Slime up close) drop a fragment four times in five: the biggest group, seven of them, is in the Bitter Reaches hills of north-eastern Azshara, four more south-east of Valormok. Pick their pockets before the kill for an extra fragment or two. Killing the Mistwing Ravagers and hippogryphs that share their spots makes more oozes appear.
complete|Encoded Fragments|qid=8235|map=Azshara|mapid=1447|x=36.2|y=67.9|era=1|note=Collect 10 Encoded Fragment from Forest Ooze: Encoded Fragment: Forest Ooze
level|51|note=Back to Sanath Lim-yo and up to the tower.
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30
turnin|Encoded Fragments|qid=8235|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
accept|The Azure Key|qid=8236|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
level|51|note=Morphaz, a level 52 elite green drake, lives deep in the Sunken Temple: a group of five, level 50-54. The temple stands in the Pool of Tears; climb into the sunken building, swim down through it and follow the passage to the portal. Horde: fly to Stonard; Alliance: fly to Nethergarde Keep and ride on. He is not there when you arrive: first kill the six troll guardians (elites of 50-52) on the platforms around the upper ring, which opens the way down (the left-hand ramp from the entrance) to Jammal'an the Prophet in the Pit of Sacrifice. Jammal'an's death brings out two drakes, Weaver and Dreamscythe; when both are dead, Morphaz and Hazzas appear together and fight as a pair. Their Acid Breath is nature damage: nature protection potions help; poisons and Blind do not work on them. The key always drops. Hunters, Priests and Mages of 50 need Morphaz too: one clear serves them all.
complete|The Azure Key|qid=8236|map=Swamp of Sorrows|mapid=1435|x=69.9|y=53.6|era=1|note=Collect Azure Key: Azure Key: Morphaz, inside the temple
turnin|The Azure Key|qid=8236|npc=Lord Jorach Ravenholdt|map=Alterac Mountains|mapid=1416|x=86.1|y=79|note=Look at the reward window before you hand in: Classic offered the Duskbat Drape, the Ebon Mask or the Whisperwalk Boots, and Forever's notes say the choice may be gone.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_THE_EYE_OF_BHOSSCA|title=The Eye of Bhossca|bracket=30-40|faction=Both|levels=30-35|zone=Silverpine Forest|confidence=external|source=polestar|classes=ROGUE
level|34|note=C's next job comes by letter: once you are level 30 and have done the horn job (The Horn of Xelthos, its payment from this Dead Drop handed in), visit any capital city and C's letter arrives in the mailbox; only then does the Dead Drop near Pyrewood Village, in southern Silverpine just south of Shadowfang Keep, offer it. The quest data lists a minimum of 25, but players get the letter, and the job, at 30.
accept|The Eye of Bhossca|qid=78676|npc=Dead Drop|map=Silverpine Forest|mapid=1421|x=47.1|y=71|why=Starts at an object: Dead Drop
level|35|note=The monastery stands in the far north-east of Tirisfal Glades. It is done alone, out of any group. The Scarlet Initiate's Uniform comes from the Supply Locker in the stables behind the monastery; stealth and suspicious actions remove it, so each wing change needs it again. In the Graveyard, in the Chamber of Atonement (the first big room), Pick Pocket a Scarlet Scryer or Scarlet Crier for the Scryer's Key. In the Library, the key opens the Personal Letterbox in the Athenaeum, which holds the Confidential Message. It sends you back to sit on both benches between the two statues in the Graveyard. Watch for the mechanism's messages, then take the Reliquary Key from the stone coffer: an elite stands by the coffer with a patrol behind it, but from beside the northern mausoleum you can turn the camera until the box shows and click it through the wall (an interact key works too). An elite ghost walks near the mausoleum; the broken piece at its edge keeps you out of its path. Then return to the Library for the locked reliquary and the eye. Avoid fighting through the instance.
note|Equip Scarlet Initiate's Uniform
goto|Scarlet Monastery|map=Tirisfal Glades|mapid=1420|x=82.6|y=33.8|radius=30
note|Solo route: Graveyard key, Library letter, Graveyard benches and coffer, then Library reliquary for the eye. Read the letter before the bench puzzle; check the disguise each time you change wings.
complete|The Eye of Bhossca|qid=78676|map=Tirisfal Glades|mapid=1420|x=82.6|y=33.8|note=Collect Eye of Bhossca: the locked reliquary in the Library
turnin|The Eye of Bhossca|qid=78676|npc=Dead Drop|map=Silverpine Forest|mapid=1421|x=47.1|y=71|note=The Dead Drop near Pyrewood takes the eye. C's payment letter comes by mail, to a capital mailbox on the next planned city visit, before the reward quest here. The payment may not be available immediately; do not repeat the infiltration just because the reward has not appeared.
accept|The Eye of Bhossca|qid=78699|npc=Dead Drop|map=Silverpine Forest|mapid=1421|x=47.1|y=71|why=Starts at an object: Dead Drop
turnin|The Eye of Bhossca|qid=78699|npc=Dead Drop|map=Silverpine Forest|mapid=1421|x=47.1|y=71|note=Ruby-Adorned Blade
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_ROGUE_THE_HORN_OF_XELTHOS|title=The Horn of Xelthos|bracket=20-30|faction=Both|levels=23-26|zone=Silverpine Forest|confidence=external|source=polestar|classes=ROGUE
level|23|note=The Dead Drop is a chest in a house just outside Pyrewood Village in southern Silverpine, south of Shadowfang Keep. C's note in it says the job has to be done alone, out of any group.
accept|The Horn of Xelthos|qid=78261|npc=Dead Drop|map=Silverpine Forest|mapid=1421|x=47.1|y=71|why=Starts at an object: Dead Drop
note|Collect Venture Co. Work Order from Venture Co. Operator: Pick Pocket a Venture Co. Logger for a Venture Co. Work Order|map=Stonetalon Mountains|mapid=1442|x=69.3|y=51.2|era=1|note=Veenix, a goblin friendly to both factions, stands among the Venture Co. in the Windshear Crag, east Stonetalon, a short way north-east of Sun Rock Retreat. Horde fly to Sun Rock Retreat; Alliance to Stonetalon Peak. He wants a Venture Co. Work Order before he hands over explosives: the Venture Co. Loggers (level 18) working around him carry them in their pockets. Stealth up behind one and Pick Pocket it; killing them does not give it. Then talk to Veenix: Goblin Lockpicks never goes into your quest log, you hand the Work Order in at once, and he takes it only while The Horn of Xelthos is in your quest log: if you dropped it, take it again from C's Dead Drop by Pyrewood first.
note|Talk to Veenix|map=Stonetalon Mountains|mapid=1442|x=58.2|y=51.7
turnin|Goblin Lockpicks|qid=78270|npc=Veenix|map=Stonetalon Mountains|mapid=1442|x=58.2|y=51.7
complete|The Horn of Xelthos|qid=78261|note=It is done alone, and the Breaching Charge opens the courtyard gate. Players also report a freed prisoner opening the courtyard door for you: if you die while he is opening it, stay dead until it is open; it stays open once you release. If you know Vanish, bring Flash Powder and check its cooldown before entering; keep it ready for a failed approach. Pickpocket the sister in the dining hall for the Sister's Half-Key, then the brother in the room reached by turning right at the top of the stairs for the Brother's Half-Key (a level 20 rogue without Vanish may need ranks in Master of Deception to reach the second one unseen). Combining them breaks stealth, so a safe spot matters. Free a bag slot first: opening the chest with full bags can use up the key without giving the horn. The combined key opens the chest in the courtyard stables, which holds the horn. Stay clear of the nearby elites; the minimum quest level does not guarantee a safe approach. Use Breaching Charge; Use Sister's Half-Key; Use Twin Key; Collect Horn of Xelthos: Horn of Xelthos, inside Shadowfang Keep|map=Silverpine Forest|mapid=1421|x=44.8|y=67.8
turnin|The Horn of Xelthos|qid=78261|npc=Dead Drop|map=Silverpine Forest|mapid=1421|x=47.1|y=71|note=Open the Dead Drop again, the chest outside Pyrewood you took the job from, and hand in the horn there. C's payment is a second hand-in at the same chest, with nothing to accept first, and it may not be there right away: players have waited from a quarter of an hour to two hours. Check a capital mailbox for C's follow-up letter on your next planned city visit, then return to this chest for it. Do not repeat the dungeon just because the payment is not yet offered.
turnin|The Horn of Xelthos|qid=78307|npc=Dead Drop|map=Silverpine Forest|mapid=1421|x=47.1|y=71|note=Pyrewood Signet Ring
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_CALL_OF_AIR_ALLIANCE|title=Call of Air and the Tempest's Weapons (Alliance)|bracket=30-40|faction=Alliance|levels=30-40|zone=Ironforge|confidence=external|source=polestar|classes=SHAMAN
level|30|note=At 30 Eldrun Stormbreaker, the shaman trainer in Ironforge, sends you to Veyric Thunderhame in Arathi Highlands. Your level 30 air totems (Grounding, Nature Resistance) need the Air Totem he gives.
accept|Call of Air|qid=94789|npc=Eldrun Stormbreaker|map=Ironforge|mapid=1455|x=47.2|y=13.6
level|30|note=Veyric Thunderhame camps in the hills just west of Hammerfall, the Horde town in the north-east of Arathi: mind its guards. Fly to Refuge Pointe and head north-east.
turnin|Call of Air|qid=94789|npc=Veyric Thunderhame|map=Arathi Highlands|mapid=1417|x=59.7|y=27.6|note=Veyric Thunderhame: your Air Totem
level|32|note=Elemental Aid sends you to Charlga Razorflank, a level 33 elite at the end of Razorfen Kraul: Veyric Thunderhame's next quest waits for 32.
accept|Elemental Aid|qid=96264|npc=Veyric Thunderhame|map=Arathi Highlands|mapid=1417|x=59.7|y=27.6
level|33|note=Razorfen Kraul is a five-player dungeon at the southern edge of the Barrens (the arrow points at its entrance); Charlga Razorflank (level 33 elite) is its last boss. She casts Chain Bolt, Renew on her allies and Purity; the Tattered Note drops only from her.
complete|Elemental Aid|qid=96264|map=Barrens|mapid=1413|x=42.9|y=90.2|note=Collect Tattered Note: Tattered Note, from Charlga Razorflank
level|42
turnin|Elemental Aid|qid=96264|npc=Veyric Thunderhame|map=Arathi Highlands|mapid=1417|x=59.7|y=27.6
accept|Storm, Earth, and Fire|qid=79358|npc=Veyric Thunderhame|map=Arathi Highlands|mapid=1417|x=59.7|y=27.6
level|43|note=Five Twisted Fire Totems. The Stonevault troggs (Skullthumpers, Bonesnappers and Shamans, level 37-41) south of Angor Fortress in the Badlands carry them; the Shamans drop Fire Nova Totems and a Healing Ward, the Bonesnappers run for help when hurt. Respawn about five minutes.
complete|Storm, Earth, and Fire|qid=79358|map=Badlands|mapid=1418|x=66.2|y=23.3|era=1|note=Collect 5 Twisted Fire Totem from Dustbelcher Warrior
level|43|note=Five Twisted Earth Totems. The Lost Ones (murlocs, level 34-39) north and north-east of Stonard in the Swamp of Sorrows carry them; most run for help when hurt.
complete|Storm, Earth, and Fire|qid=79358|map=Swamp of Sorrows|mapid=1435|x=65.1|y=22|era=1|note=Collect 5 Twisted Earth Totem from Ongeku
level|43|note=Five Twisted Water Totems. The Mirefin murlocs (level 35-38) north-east of Brackenwall Village in northern Dustwallow Marsh carry them.
complete|Storm, Earth, and Fire|qid=79358|map=Dustwallow Marsh|mapid=1445|x=56.5|y=15.6|era=1|note=Collect 5 Twisted Water Totem from Mirefin Coastrunner
level|43|note=Five Twisted Air Totems. The Maraudine centaurs (level 36-40) north and north-east of Shadowprey Village in western Desolace carry them; the Scouts drop one nearly every other kill. Wranglers Net and Disarm, Windchasers heal, Stormers throw Jumping Lightning: pull one at a time. Respawn about five minutes.
complete|Storm, Earth, and Fire|qid=79358|map=Desolace|mapid=1443|x=28.8|y=59.4|era=1|note=Collect 5 Twisted Air Totem from Maraudine Marauder
level|39
turnin|Storm, Earth, and Fire|qid=79358|npc=Veyric Thunderhame|map=Arathi Highlands|mapid=1417|x=59.7|y=27.6
accept|Heed My Call|qid=96135|npc=Veyric Thunderhame|map=Arathi Highlands|mapid=1417|x=59.7|y=27.6
level|40|note=Veyric Thunderhame hands over the Corrupted Totems. Thousand Needles is far: the boat to Theramore and the road west, or the flight to Thalanaar on the Feralas border and east into the canyon. The totems at the steam pools north-west of Freewind Post call the corrupted elementals and then the Ravaging Tempest; Razormane quilboar join the fight while the ritual runs. A group quest: one or two friends at least. The Eye of the Tempest drops about every other kill, and every group member can loot it.
complete|Heed My Call|qid=96135|note=Use Corrupted Totems; Collect Eye of the Tempest from Ravaging Tempest: Eye of the Tempest, from the Ravaging Tempest|map=Thousand Needles|mapid=1441|x=37.4|y=40.9|era=1
turnin|Heed My Call|qid=96135|npc=Veyric Thunderhame|map=Arathi Highlands|mapid=1417|x=59.7|y=27.6
accept|The Tempest's Weapons|qid=96016|npc=Veyric Thunderhame|map=Arathi Highlands|mapid=1417|x=59.7|y=27.6
turnin|The Tempest's Weapons|qid=96016|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9|note=Bath'rah the Windwatcher camps in the ruins in the east of Alterac Mountains: from Tarren Mill follow the river east of town north into the hills. Pick your weapon: Lightning's Grasp, Tidebringer's Claw or Rage of the Storm. Bath'rah the Windwatcher: the Elementalist's Guard and your weapon
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_CALL_OF_AIR_HORDE|title=Call of Air and the Tempest's Weapons (Horde)|bracket=30-40|faction=Horde|levels=30-40|zone=Orgrimmar|confidence=external|source=polestar|classes=SHAMAN
level|30|race=Orc,Troll|note=At 30 Searn Firewarder in the Valley of Wisdom sends you to Prate Cloudseer in Thousand Needles. Your level 30 air totems (Grounding, Nature Resistance) need the Air Totem she gives.
accept|Call of Air|qid=1531|npc=Searn Firewarder|map=Orgrimmar|mapid=1454|x=38|y=37.5|race=Orc,Troll
level|30|race=Skyborne|note=At 30 Skyborne shamans get their own Call of Air. Alaana Stormwalker waits where the airship from Zephras Isle lands, in northern Mulgore beside Thunder Bluff. Your level 30 air totems need the Air Totem Prate Cloudseer gives. If she has nothing for you, head up to Xanis Flameweaver in Thunder Bluff (next step): the trainers' Call of Air is open to Skyborne and gives the same totem.
accept|Call of Air|qid=96136|npc=Alaana Stormwalker|map=Mulgore|mapid=1412|x=33.3|y=22.5|race=Skyborne
level|30|race=Tauren,Skyborne|note=At 30 Xanis Flameweaver, a shaman trainer on Spirit Rise in Thunder Bluff, sends you to Prate Cloudseer in Thousand Needles. Your level 30 air totems (Grounding, Nature Resistance) need the Air Totem Prate gives. Already carry Searn Firewarder's Call of Air from Orgrimmar? It goes to Prate Cloudseer too: skip Xanis Flameweaver.
accept|Call of Air|qid=1532|npc=Xanis Flameweaver|map=Thunder Bluff|mapid=1456|x=25.2|y=21|race=Tauren,Skyborne
level|43|note=Fly to Freewind Post. Prate Cloudseer stands on a ledge above a cave mouth in the canyon wall north-east of the post, not inside the cave: climb the slope beside it. She also gives you an hour of faster attacks and running.
goto|Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.6|era=1|radius=30
turnin|Call of Air|qid=1531|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7|note=Prate Cloudseer: your Air Totem
turnin|Call of Air|qid=1532|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7|note=Prate Cloudseer: your Air Totem
turnin|Call of Air|qid=96136|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7|note=Prate Cloudseer: your Air Totem
level|43
accept|Elemental Aid|qid=79360|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7
level|33|note=Razorfen Kraul is a five-player dungeon at the southern edge of the Barrens (the arrow points at its entrance); Charlga Razorflank (level 33 elite) is its last boss. She casts Chain Bolt, Renew on her allies and Purity; the Tattered Note drops only from her.
complete|Elemental Aid|qid=79360|map=Barrens|mapid=1413|x=42.9|y=90.2|note=Collect Tattered Note: Tattered Note, from Charlga Razorflank
level|42|note=Rau Cliffrunner stands at Freewind Post.
turnin|Elemental Aid|qid=79360|npc=Rau Cliffrunner|map=Thousand Needles|mapid=1441|x=46.1|y=51.6
accept|Eyes on the Sky|qid=79364|npc=Rau Cliffrunner|map=Thousand Needles|mapid=1441|x=46.1|y=51.6
level|43
turnin|Eyes on the Sky|qid=79364|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7
accept|Storm, Earth, and Fire|qid=79361|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7
level|43|note=Five Twisted Air Totems. The Maraudine centaurs (level 36-40) north and north-east of Shadowprey Village in western Desolace carry them; the Scouts drop one nearly every other kill. Wranglers Net and Disarm, Windchasers heal, Stormers throw Jumping Lightning: pull one at a time. Respawn about five minutes.
complete|Storm, Earth, and Fire|qid=79361|map=Desolace|mapid=1443|x=28.8|y=59.4|era=1|note=Collect 5 Twisted Air Totem from Maraudine Marauder
level|42|note=Five Twisted Water Totems. The Mirefin murlocs (level 35-38) north-east of Brackenwall Village in northern Dustwallow Marsh carry them.
complete|Storm, Earth, and Fire|qid=79361|map=Dustwallow Marsh|mapid=1445|x=57|y=21.8|era=1|note=Collect 5 Twisted Water Totem from Mirefin Coastrunner
level|42|note=Five Twisted Fire Totems. The Stonevault troggs (Skullthumpers, Bonesnappers and Shamans, level 37-41) south of Angor Fortress in the Badlands carry them; the Shamans drop Fire Nova Totems and a Healing Ward, the Bonesnappers run for help when hurt. Respawn about five minutes.
complete|Storm, Earth, and Fire|qid=79361|map=Badlands|mapid=1418|x=66.2|y=23.3|era=1|note=Collect 5 Twisted Fire Totem from Dustbelcher Warrior
level|43|note=Five Twisted Earth Totems. The Lost Ones (murlocs, level 34-39) north and north-east of Stonard in the Swamp of Sorrows carry them; most run for help when hurt.
complete|Storm, Earth, and Fire|qid=79361|map=Swamp of Sorrows|mapid=1435|x=57.8|y=26.3|era=1|note=Collect 5 Twisted Earth Totem from Ongeku
level|43
turnin|Storm, Earth, and Fire|qid=79361|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7
accept|Heed My Call|qid=79366|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7
level|43|note=Prate Cloudseer hands over the Corrupted Totems. The totems at the steam pools north-west of Freewind Post call the corrupted elementals and then the Ravaging Tempest; Razormane quilboar join the fight while the ritual runs. A group quest: one or two friends at least. The Eye of the Tempest drops about every other kill, and every group member can loot it.
note|Use Corrupted Totems
note|Collect Eye of the Tempest from Ravaging Tempest: Eye of the Tempest, from the Ravaging Tempest|map=Thousand Needles|mapid=1441|x=41.9|y=37.6|era=1
level|42
turnin|Heed My Call|qid=79366|npc=Rau Cliffrunner|map=Thousand Needles|mapid=1441|x=46.1|y=51.6
accept|The Tempest's Weapons|qid=79442|npc=Rau Cliffrunner|map=Thousand Needles|mapid=1441|x=46.1|y=51.6
turnin|The Tempest's Weapons|qid=79442|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9|note=Bath'rah the Windwatcher camps in the ruins in the east of Alterac Mountains: from Tarren Mill follow the river east of town north into the hills. Pick your weapon: Lightning's Grasp, Tidebringer's Claw or Rage of the Storm; the Elementalist's Guard shield comes with it. Bath'rah the Windwatcher: the Elementalist's Guard and your weapon
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_CALL_OF_EARTH_ALLIANCE|title=Call of Earth (Alliance)|bracket=1-10|faction=Alliance|levels=4-5|zone=Dun Morogh|confidence=external|source=polestar|classes=SHAMAN
accept|Archaic Rune|qid=98581|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Teo's Call of Earth needs the Archaic Rune handed in first: Sten Stoutarm, where you entered Coldridge Valley, gives it to Dwarf shamans after his Dwarven Outfitters. Bring it up the road to Teo Hammerstorm inside Anvilmar.
turnin|Archaic Rune|qid=98581|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2
level|4|note=Teo Hammerstorm trains shamans inside Anvilmar, the hall at the south end of Coldridge Valley. The quest opens at level 4. Never took it and now 10 or more? Eldrun Stormbreaker in Ironforge or Ingrid Dunwald in Kharanos gives you Call of Earth, a pointer back to Teo: take it for the experience on the way.
accept|Call of Earth|qid=94373|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2
complete|Call of Earth|qid=94373|map=Dun Morogh|mapid=1426|x=27.7|y=78.8|era=1|note=The Frostmane Troll Whelps (level 3-4) hold the snowy slopes west and south-west of Anvilmar, and the Frostmane Novices (level 3-4, they throw Frostbolts from range) camp south of it. Both carry the pendants; they respawn in about three minutes. Collect 2 Iceclaw Bear Pendant from Frostmane Troll Whelp
turnin|Call of Earth|qid=94373|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Back to Teo inside Anvilmar. He hands you the Earth Sapta: do not drink it yet.
accept|Call of Earth|qid=94374|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2
turnin|Earth Sapta|qid=94472|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Only if the Earth Sapta is gone from your bags (drunk away from the stone, or sold): Teo gives you another. Teo Hammerstorm: a new Earth Sapta
note|Use Earth Sapta: Earth Sapta, beside the Spirit Stone|map=Dun Morogh|mapid=1426|x=24.8|y=61.8|era=1|note=The Spirit Stone stands on a snowy ridge north-west of Anvilmar. The trail is easy to miss: it climbs the hill from the valley floor; at the small camp near the top turn left and the stone comes into view. Stand beside it, drink the Earth Sapta and speak to the Minor Manifestation of Earth before it fades.
turnin|Call of Earth|qid=94374|npc=Minor Manifestation of Earth|map=Dun Morogh|mapid=1426|x=24.8|y=61.8|era=1
accept|Call of Earth|qid=94375|npc=Minor Manifestation of Earth|map=Dun Morogh|mapid=1426|x=24.8|y=61.8|era=1|note=it hands you the Rough Quartz: keep it
turnin|Call of Earth|qid=94375|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Bring the Rough Quartz back to Teo inside Anvilmar. Keep the Earth Totem in your bags for good: every earth totem needs it. Teo Hammerstorm: Stoneskin Totem and your Earth Totem
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=the level 4 shaman spells
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_CALL_OF_EARTH_HORDE|title=Call of Earth (Horde)|bracket=1-10|faction=Horde|levels=4-5|zone=Durotar|confidence=external|source=polestar|classes=SHAMAN
level|4|race=Orc,Troll|note=Canaga Earthcaller stands just outside the Den, the cave in the middle of the Valley of Trials. The quest opens at level 4.
accept|Call of Earth|qid=1516|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|race=Orc,Troll
complete|Call of Earth|qid=1516|map=Durotar|mapid=1411|x=43|y=55.3|era=1|note=Felstalkers (level 3-4) prowl the slope below the Burning Blade Coven, the cave in the north of the valley, and just inside its mouth among the Vile Familiars. Nearly every Felstalker drops a hoof (four kills in five); they respawn in a little over three minutes. Collect 2 Felstalker Hoof from Felstalker|race=Orc,Troll
turnin|Call of Earth|qid=1516|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|race=Orc,Troll|note=Back to Canaga Earthcaller outside the Den. She hands you the Earth Sapta: do not drink it yet.
accept|Call of Earth|qid=1517|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|race=Orc,Troll
turnin|Earth Sapta|qid=1463|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|note=Only if the Earth Sapta is gone from your bags (drunk away from the rock, or sold): Canaga Earthcaller gives you another. Canaga Earthcaller: a new Earth Sapta|race=Orc,Troll
note|Use Earth Sapta: Earth Sapta, beside Spirit Rock|map=Durotar|mapid=1411|x=44.1|y=76.4|era=1|race=Orc,Troll|note=Spirit Rock sits on a ledge in the hills just south of the Den. The Hidden Path up starts at the foot of the hills south-west of the Den, between two idle peons; it climbs south-west into the hills, then bends back east to the rock. Stand right beside the stone and drink the Earth Sapta: the Minor Manifestation of Earth appears for a short while, so speak to it at once (walk almost under it if it does not answer). Coming back, you can drop down the ledge towards the Den instead of walking the path.
turnin|Call of Earth|qid=1517|npc=Minor Manifestation of Earth|map=Durotar|mapid=1411|x=44|y=76.1|race=Orc,Troll
accept|Call of Earth|qid=1518|npc=Minor Manifestation of Earth|map=Durotar|mapid=1411|x=44|y=76.1|note=it hands you the Rough Quartz: keep it|race=Orc,Troll
turnin|Call of Earth|qid=1518|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|note=Bring the Rough Quartz back to Canaga Earthcaller outside the Den. Keep the Earth Totem she gives you in your bags for good: every earth totem needs it. Canaga Earthcaller: Stoneskin Totem and your Earth Totem|race=Orc,Troll
train|Train at your class trainer|map=Durotar|mapid=1411|x=42.4|y=68.9|note=the level 4 shaman spells|race=Orc,Troll
level|4|race=Tauren|note=Seer Ravenfeather stands in Camp Narache. She may show no quest mark over her head: speak to her anyway. The quest opens at level 4.
accept|Call of Earth|qid=1519|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|race=Tauren
complete|Call of Earth|qid=1519|map=Mulgore|mapid=1412|x=56.6|y=78.3|note=The Bristleback Shamans (level 3-4) stand among the quilboar huts of Brambleblade Ravine, east of the camp, and throw the odd Lightning Bolt. Four kills in five drop a salve; they respawn in about four minutes. Collect 2 Ritual Salve from Bristleback Shaman|race=Tauren
turnin|Call of Earth|qid=1519|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|race=Tauren|note=Back to the Seer in Camp Narache. She hands you the Earth Sapta: do not drink it yet.
accept|Call of Earth|qid=1520|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|race=Tauren
turnin|Earth Sapta|qid=1462|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|note=Only if the Earth Sapta is gone from your bags: the Seer gives you another. Seer Ravenfeather: a new Earth Sapta|race=Tauren
note|Use Earth Sapta: Earth Sapta, beside Kodo Rock|map=Mulgore|mapid=1412|x=51.9|y=80.3|race=Tauren|note=Kodo Rock is a small pillar on a low mound due east of Greatmother Hawkwind's well, east of the camp; it only shows from about fifteen yards away, and hostile boars graze around it. Stand beside it and drink the Earth Sapta, then speak to the Minor Manifestation of Earth before it fades (drink again if it does).
turnin|Call of Earth|qid=1520|npc=Minor Manifestation of Earth|map=Mulgore|mapid=1412|x=51.9|y=80.3|race=Tauren
accept|Call of Earth|qid=1521|npc=Minor Manifestation of Earth|map=Mulgore|mapid=1412|x=51.9|y=80.3|note=it hands you the Rough Quartz: keep it|race=Tauren
turnin|Call of Earth|qid=1521|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|note=Bring the Rough Quartz back to the Seer. Keep the Earth Totem in your bags for good: every earth totem needs it. Seer Ravenfeather: Stoneskin Totem and your Earth Totem|race=Tauren
train|Train at your class trainer|map=Mulgore|mapid=1412|x=44.6|y=76.6|note=the level 4 shaman spells|race=Tauren
level|3|race=Skyborne|note=Windshaper Boro, the shaman trainer, stands in Thendal Village. The quest opens at level 3.
accept|Call of Earth|qid=92466|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|race=Skyborne
complete|Call of Earth|qid=92466|map=Zephras Isle|mapid=2521|x=43.8|y=24.1|note=Any Al'Aketh cultist can carry the Signet of Akir: the Converts (level 2-3) around the standing stones just east of the village, or the Brutes and Neophytes (level 4) in the camp beyond Hanaa Nightwind, south-west of the village. Keep killing until one drops it. Collect Signet of Akir from Al'Aketh Convert|race=Skyborne
turnin|Call of Earth|qid=92466|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|race=Skyborne|note=Back to Boro in Thendal Village. He hands you the Earth Sapta: do not drink it yet.
accept|Call of Earth|qid=92467|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|race=Skyborne
note|Use Earth Sapta: Earth Sapta, beside the shrine|map=Zephras Isle|mapid=2521|x=49.7|y=23.8|race=Skyborne|note=The Rise of Spirits is the hilltop shrine north-east of Boro: the path up starts on the hill just above the clearing where the flies were. Drink the Earth Sapta beside the shrine and speak to the Minor Manifestation of Earth before it fades.
turnin|Call of Earth|qid=92467|npc=Minor Manifestation of Earth|map=Zephras Isle|mapid=2521|x=49.7|y=23.9|race=Skyborne
accept|Call of Earth|qid=92468|npc=Minor Manifestation of Earth|map=Zephras Isle|mapid=2521|x=49.7|y=23.9|note=it hands you the Rough Quartz: keep it|race=Skyborne
turnin|Call of Earth|qid=92468|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|note=Bring the Rough Quartz back to Boro. Keep the Earth Totem in your bags for good: every earth totem needs it. Windshaper Boro: Stoneskin Totem and your Earth Totem|race=Skyborne
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|race=Skyborne
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_CALL_OF_FIRE_ALLIANCE|title=Call of Fire (Alliance)|bracket=10-20|faction=Alliance|levels=10-14|zone=Dun Morogh|confidence=external|source=polestar|classes=SHAMAN
level|10|note=At 10 Ingrid Dunwald, the shaman trainer in Kharanos, or Eldrun Stormbreaker, the shaman trainer in Ironforge, sends you to Bruegs Kindleborn.
accept|Call of Fire|qid=94449|npc=Ingrid Dunwald|map=Dun Morogh|mapid=1426|x=47.5|y=52|note=Ingrid Dunwald, Kharanos; or Eldrun Stormbreaker, Ironforge
turnin|Call of Fire|qid=94449|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7|note=Follow the road east to the tunnel towards South Gate Outpost. Out of the first tunnel, keep left past Mountaineer Barleybrew and the tower: a slim trail, hard to see but shown on the minimap, winds up the mountain to Bruegs Kindleborn' cave above the farm. He hands you the Torch of the Dormant Flame: keep it until the end of the chain.
accept|Call of Fire|qid=94465|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7
level|13|note=From Bruegs Kindleborn' ledge you can drop carefully down the mountain into Loch Modan, or walk back through the tunnel. Braldir Ashmantle keeps the shrine on the peak just south of Thelsamar: a hidden trail along a cliff ledge, marked by stone totems, climbs to it from the road north of the peak.
turnin|Call of Fire|qid=94465|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.1|y=66
accept|Call of Fire|qid=94466|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=65.9
level|14|note=The Stonesplinter Seers (level 13-14) stand among the troggs of Stonesplinter Valley in the south of the loch, and in the trogg camps north-east of Thelsamar. They throw Lightning Bolts from 40 yards and run for help when hurt: pull one at a time. Respawn about five minutes.
complete|Call of Fire|qid=94466|map=Loch Modan|mapid=1432|x=36.8|y=77.8|era=1|note=Collect Reagent Pouch from Stonesplinter Seer
level|14|note=The Tunnel Rat Geomancers (level 12-13) work only inside the Silver Stream Mine at the north end of the loch, past Thelsamar. They cast Fire Blast behind a Fire Shield and run for help at low health.
complete|Call of Fire|qid=94466|map=Loch Modan|mapid=1432|x=35.5|y=27.9|era=1|note=Collect Fire Tar from Tunnel Rat Geomancer
level|13|note=Back up the trail to Braldir Ashmantle. He makes the Fire Sapta from the tar and the pouch: keep it with the torch.
turnin|Call of Fire|qid=94466|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=65.9
accept|Call of Fire|qid=94467|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=65.9
turnin|Fire Sapta|qid=94473|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=65.9|note=Only if the Fire Sapta is gone from your bags: Braldir Ashmantle gives you another. Braldir Ashmantle: a new Fire Sapta
level|14|note=Climb on past Braldir Ashmantle to the peak. Drink the Fire Sapta beside the rock statue there to see the Minor Manifestation of Fire (level 12): it waits until you strike, but grows stronger the longer it is left, and it is immune to fire. Open at once with Rockbiter Weapon and Earth Shock. Its Glowing Ember drops every time.
complete|Call of Fire|qid=94467|map=Loch Modan|mapid=1432|x=31.9|y=64.5|era=1|note=Use Fire Sapta: Fire Sapta, beside the statue; Collect Glowing Ember from Minor Manifestation of Fire: Glowing Ember: Minor Manifestation of Fire
turnin|Call of Fire|qid=94467|npc=Brazier of the Dormant Flame|map=Loch Modan|mapid=1432|x=31.8|y=64.6|note=The Brazier of the Dormant Flame is atop the shrine and takes the ember with the torch in the bags, and a second click gives the next quest: the lit Torch of Eternal Flame.
accept|Call of Fire|qid=94468|npc=Brazier of the Dormant Flame|map=Loch Modan|mapid=1432|x=31.8|y=64.6|why=Starts at an object: Brazier of the Dormant Flame
turnin|Call of Fire|qid=94468|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7|note=Back through the South Gate tunnel and up the trail to Bruegs Kindleborn' cave. Keep the Fire Totem in your bags for good: every fire totem needs it. Bruegs Kindleborn: Searing Totem, your Fire Totem and the Totem of Charged Flames
train|Train at your class trainer|map=Ironforge|mapid=1455|x=47.2|y=13.7
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_CALL_OF_FIRE_HORDE|title=Call of Fire (Horde)|bracket=10-20|faction=Horde|levels=10-13|zone=The Barrens|confidence=external|source=polestar|classes=SHAMAN
level|10|race=Orc,Troll|note=At 10 Swart, the shaman trainer on the east side of Razor Hill, sends you to Kranal Fiss in the Barrens. Already carry Searn Firewarder's letter from Orgrimmar? It goes to Kranal Fiss too: skip Swart.
accept|Call of Fire|qid=2983|npc=Swart|map=Durotar|mapid=1411|x=54.4|y=42.5|note=Swart, Razor Hill|race=Orc,Troll
level|10|race=Tauren|note=At 10 Narm Skychaser, the shaman trainer in Bloodhoof Village, sends you to Kranal Fiss in the Barrens. Already carry Xanis Flameweaver's letter from Thunder Bluff? It goes to Kranal Fiss too: skip Narm.
accept|Call of Fire|qid=2984|npc=Narm Skychaser|map=Mulgore|mapid=1412|x=47.4|y=62.6|note=Narm Skychaser, Bloodhoof Village|race=Tauren
goto|Kranal Fiss|map=Barrens|mapid=1413|x=56|y=19.9|era=1|radius=30|race=Orc,Troll,Tauren|note=Kranal Fiss is not in the Crossroads: take the road north from the Crossroads and fork east towards Durotar; past Grol'dom Farm he paces by a tall tower east of the road (from Durotar: over the Southfury bridge, past Far Watch Post). If you reach Ashenvale you went too far.
turnin|Call of Fire|qid=2983|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|note=Kranal Fiss: Swart's letter|race=Orc,Troll,Tauren
turnin|Call of Fire|qid=1522|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|note=Kranal Fiss: Searn Firewarder's letter|race=Orc,Troll,Tauren
turnin|Call of Fire|qid=2984|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|note=Kranal Fiss: Narm Skychaser's letter|race=Orc,Troll,Tauren
turnin|Call of Fire|qid=1523|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|note=Kranal Fiss: Xanis Flameweaver's letter|race=Orc,Troll,Tauren
accept|Call of Fire|qid=1524|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|race=Orc,Troll,Tauren|note=Kranal Fiss hands you the Torch of the Dormant Flame: keep it until the end of the chain.
level|11|race=Orc,Troll,Tauren|note=Back east over the bridge, then south along the Durotar bank of the river to where the mountains meet the water. The trail up starts at the foot of the mountain beside a small dark stone carved with symbols, near the quilboar camp; it is narrow, and a slip costs fall damage. Telf Joolam keeps the shrine at the top.
turnin|Call of Fire|qid=1524|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|race=Orc,Troll,Tauren
accept|Call of Fire|qid=1525|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|race=Orc,Troll,Tauren
level|12|race=Orc,Troll,Tauren|note=The Razormane casters north-east of the Crossroads drop the Fire Tar three times in four: Water Seekers and Thornweavers (level 10-11), Geomancers (level 12-13, they throw Fireballs and run for help when hurt) and Mystics (level 13-14, they heal themselves at low health). Pull them one at a time.
complete|Call of Fire|qid=1525|map=Barrens|mapid=1413|x=54.6|y=25.9|era=1|note=Collect Fire Tar from Razormane Water Seeker|race=Orc,Troll,Tauren
level|11|race=Orc,Troll,Tauren|note=The Burning Blade Cultists (level 10-11, they call imps and cast Immolate) live deep in Dustwind Cave north of Razor Hill: climb the ramp just north-east of town and stay on the high ground above the ravines. The orcs at the cave mouth are not cultists; the cultists are further in, off to the left. Three kills in four drop a pouch. Skull Rock by Orgrimmar is the wrong cave.
complete|Call of Fire|qid=1525|map=Durotar|mapid=1411|x=52.4|y=25.5|era=1|note=Collect Reagent Pouch from Burning Blade Cultist|race=Orc,Troll,Tauren
level|12|race=Orc,Troll,Tauren|note=Back up the trail to Telf Joolam. He makes the Fire Sapta from the tar and the pouch and hands it to you with the torch: keep both.
turnin|Call of Fire|qid=1525|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|race=Orc,Troll,Tauren
accept|Call of Fire|qid=1526|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|race=Orc,Troll,Tauren
turnin|Fire Sapta|qid=1464|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|note=Only if the Fire Sapta is gone from your bags: Telf Joolam gives you another. Telf Joolam: a new Fire Sapta|race=Orc,Troll,Tauren
level|13|race=Orc,Troll,Tauren|note=Drink the Fire Sapta beside the Shaman Shrine, the big grey stone just below the summit, then climb to the plateau. Of the fire elementals there only the one in the middle can be attacked: it is level 12, immune to fire and grows stronger the longer the fight lasts, so open at once with Rockbiter Weapon and Earth Shock and leave the others alone. Its Glowing Ember drops every time.
complete|Call of Fire|qid=1526|map=Durotar|mapid=1411|x=38.1|y=58.5|era=1|note=Use Fire Sapta: Fire Sapta, beside the Shaman Shrine; Collect Glowing Ember from Minor Manifestation of Fire: Glowing Ember: Minor Manifestation of Fire|race=Orc,Troll,Tauren
level|11|race=Orc,Troll,Tauren|note=The Brazier of the Dormant Flame on the plateau takes the ember with the torch in the bags. The next quest, the lit Torch of Eternal Flame, does not open by itself: it takes a second click.
turnin|Call of Fire|qid=1526|npc=Brazier of the Dormant Flame|map=Durotar|mapid=1411|x=38.9|y=58.2|race=Orc,Troll,Tauren
accept|Call of Fire|qid=1527|npc=Brazier of the Dormant Flame|map=Durotar|mapid=1411|x=38.9|y=58.2|why=Starts at an object: Brazier of the Dormant Flame|race=Orc,Troll,Tauren
turnin|Call of Fire|qid=1527|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|note=Down the trail, back over the bridge to Kranal Fiss by his tower. Keep the Fire Totem in your bags for good: every fire totem needs it. Kranal Fiss: Searing Totem, your Fire Totem and the Totem of Charged Flames|race=Orc,Troll,Tauren
level|10|race=Skyborne|note=At 10 Sessaria Skystride, the shaman trainer beside Ayessa Dawnsinger in Valanaar, hands you the Torch of the Dormant Flame (Aarnor Galestrike offers the same quest). Already left the isle? A Call of Fire sends you back to them: take the skycutter from the cliffs south of Skywatcher Plateau, north of Thunder Bluff. Learn Flame Shock from her now: Kuramaa, later in the chain, only takes fire damage.
accept|Call of Fire|qid=97243|npc=Sessaria Skystride|map=Zephras Isle|mapid=2521|x=58.2|y=78.6|race=Skyborne
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=58.2|y=78.6|race=Skyborne
level|13|race=Skyborne|note=The Shrine of Flames hides on the island's outer rim south-west of Valanaar, just south-east of Windfield Orchard: Olariaan Swiftburn keeps it.
turnin|Call of Fire|qid=97243|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|race=Skyborne
accept|Call of Fire|qid=97244|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|race=Skyborne
complete|Call of Fire|qid=97244|map=Zephras Isle|mapid=2521|x=64.4|y=63.7|note=Skypriest Faladiel (level 10, a turncoat Windshaper with a single spawn) holds the farm north-east past Valanaar, just south of the Shrine of Akir, on the hill west of the falls north of the East Pylon Watchtower. Kill him and take his heart. Collect Faladiel's Heart from Skypriest Faladiel|race=Skyborne
level|13|race=Skyborne|note=Back to Olariaan Swiftburn at the Shrine of Flames.
turnin|Call of Fire|qid=97244|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|race=Skyborne
accept|Call of Fire|qid=97245|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|race=Skyborne
note|Click Kuramaa's Stump: Kuramaa's Stump: knock on the bark|map=Zephras Isle|mapid=2521|x=42.4|y=68.8|race=Skyborne|note=Kuramaa's Stump is the twisted stump on the hilltop by the Shen'dar Highlands Anchor Pylon, west of Valanaar, in the hills south of the Windsong Crawlers' lakes. Knock on it to call Kuramaa (level 10). The spirit shrugs off most magic: only fire hurts it, so keep Flame Shock on it. Take its wooden mask.
complete|Call of Fire|qid=97245|map=Zephras Isle|mapid=2521|x=42.4|y=68.8|note=Collect Kuramaa's Mask from Kuramaa|race=Skyborne
turnin|Call of Fire|qid=97245|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|race=Skyborne|note=Once taken, the Eternal Flame lasts six minutes, so the walk to the Brazier of Eternal Flame beside Sessaria Skystride in Valanaar has no room for detours. If it runs out, the quest can be taken again from Olariaan Swiftburn.
accept|Call of Fire|qid=97257|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|race=Skyborne
goto|Brazier of Offering|map=Zephras Isle|mapid=2521|x=51.2|y=85.9|radius=30|race=Skyborne
complete|Call of Fire|qid=97257|map=Zephras Isle|mapid=2521|x=58.4|y=78.8|note=Use Torch of Eternal Flame; Brazier of Offering; Brazier of Eternal Flame: the ritual, then the Brazier of Eternal Flame in Valanaar|race=Skyborne
turnin|Call of Fire|qid=97257|npc=Sessaria Skystride|map=Zephras Isle|mapid=2521|x=58.2|y=78.6|note=Keep the Fire Totem in your bags for good: every fire totem needs it. Sessaria Skystride: Searing Totem, your Fire Totem and the Totem of Charged Flames|race=Skyborne
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_CALL_OF_WATER_ALLIANCE|title=Call of Water (Alliance)|bracket=20-30|faction=Alliance|levels=20-23|zone=Ironforge|confidence=external|source=polestar|classes=SHAMAN
level|20|note=At 20 Eldrun Stormbreaker, the shaman trainer in Ironforge's Mystic Ward, sends you to Norric Lochthane in Loch Modan.
accept|Call of Water|qid=94494|npc=Eldrun Stormbreaker|map=Ironforge|mapid=1455|x=47.2|y=13.6
turnin|Call of Water|qid=94494|npc=Norric Lochthane|map=Loch Modan|mapid=1432|x=41.8|y=19.1|note=Norric Lochthane's burrow hut stands on the north-western shore of the loch, below Stonewrought Dam, north of Thelsamar.
accept|Call of Water|qid=94495|npc=Norric Lochthane|map=Loch Modan|mapid=1432|x=41.9|y=19.2
level|21|note=Hervdana Saegrund's family lives in a cave beneath the southern falls of the Wetlands, east of Dun Algaz: not in a town. Through the Algaz tunnel north of Loch Modan, then east off the road.
turnin|Call of Water|qid=94495|npc=Hervdana Saegrund|map=Wetlands|mapid=1437|x=65.7|y=76.4
accept|Call of Water|qid=94497|npc=Hervdana Saegrund|map=Wetlands|mapid=1437|x=65.7|y=76.4
level|22|note=The water source is at the bottom of the waterfalls below Hervdana Saegrund's cave, where the fresh water meets the brackish. Dark Iron dwarves roam near the falls.
complete|Call of Water|qid=94497|map=Wetlands|mapid=1437|x=65.8|y=76.5|era=1|note=Use Unfilled Brown Waterskin; Collect Full Brown Waterskin
level|21
turnin|Call of Water|qid=94497|npc=Hervdana Saegrund|map=Wetlands|mapid=1437|x=65.7|y=76.4
accept|Call of Water|qid=94499|npc=Hervdana Saegrund|map=Wetlands|mapid=1437|x=65.7|y=76.4
level|22|note=Stonewatch Falls pours out of Lake Everstill at the east end of Redridge, and Murloc Nightcrawlers gather at its foot. If the skin vanishes without counting, Hervdana Saegrund gives a new one when the quest is taken again.
complete|Call of Water|qid=94499|map=Redridge Mountains|mapid=1433|x=71.9|y=60.3|era=1|note=Use Unfilled Red Waterskin; Collect Full Red Waterskin
level|22
turnin|Call of Water|qid=94499|npc=Hervdana Saegrund|map=Wetlands|mapid=1437|x=65.7|y=76.4
accept|Call of Water|qid=94500|npc=Hervdana Saegrund|map=Wetlands|mapid=1437|x=65.7|y=76.4
level|22|note=The boat from Menethil Harbor goes to Auberdine in Darkshore, north of Ashenvale.
complete|Call of Water|qid=94500|map=Ashenvale|mapid=1440|x=34.5|y=48|era=1|note=Use Unfilled Blue Waterskin; Collect Full Blue Waterskin
turnin|Call of Water|qid=94500|npc=Hervdana Saegrund|map=Wetlands|mapid=1437|x=65.7|y=76.4
accept|Call of Water|qid=94501|npc=Hervdana Saegrund|map=Wetlands|mapid=1437|x=65.7|y=76.4|note=the Vial of Purest Water, for Norric Lochthane
level|22|note=Back to Norric Lochthane by Stonewrought Dam with the Vial of Purest Water. He hands you the Water Sapta and the Remaining Drops of Purest Water: keep both for Westfall.
turnin|Call of Water|qid=94501|npc=Norric Lochthane|map=Loch Modan|mapid=1432|x=41.8|y=19.1|note=Norric Lochthane: your Water Sapta
accept|Call of Water|qid=94502|npc=Norric Lochthane|map=Loch Modan|mapid=1432|x=41.9|y=19.2
accept|Water Sapta|qid=94616|npc=Norric Lochthane|map=Loch Modan|mapid=1432|x=41.9|y=19.2|note=Only if the Water Sapta is gone from your bags: Norric Lochthane gives you another before you leave for Westfall.
turnin|Water Sapta|qid=94616|npc=Norric Lochthane|map=Loch Modan|mapid=1432|x=41.9|y=19.2|note=Norric Lochthane: a new Water Sapta
level|23|note=Fly to Sentinel Hill and head south to Moonbrook: Stendel's Pond and the Forgotten Shrine lie just north of it. Drink the Water Sapta by the shrine to see the Corrupt Minor Manifestation of Water (level 22, Frost Shock and Frost Nova; one spawn, back three minutes after a kill), defeat it for its bracers (always dropped), then place them and the Remaining Drops of Purest Water on the Forgotten Shrine (this, not Norric Lochthane, ends the quest). Click the shrine again: the Minor Manifestation of Water rises beside it; speak to it before you walk off (if it is gone, abandon and take the quest again at the shrine). It gives you the Shard of Water.
complete|Call of Water|qid=94502|map=Westfall|mapid=1436|x=45.6|y=59.9|era=1|note=Use Water Sapta; Collect Corrupt Manifestation's Bracers from Corrupt Minor Manifestation of Water
turnin|Call of Water|qid=94502|npc=Forgotten Shrine|map=Westfall|mapid=1436|x=45.5|y=60
accept|Call of Water|qid=94503|npc=Forgotten Shrine|map=Westfall|mapid=1436|x=45.5|y=60|why=Starts at an object: Forgotten Shrine
turnin|Call of Water|qid=94503|npc=Minor Manifestation of Water|map=Westfall|mapid=1436|x=46.4|y=59.2|era=1|note=Minor Manifestation of Water, beside the shrine
accept|Call of Water|qid=94505|npc=Minor Manifestation of Water|map=Westfall|mapid=1436|x=46.4|y=59.2|era=1
turnin|Call of Water|qid=94505|npc=Norric Lochthane|map=Loch Modan|mapid=1432|x=41.8|y=19.1|note=Back to Norric Lochthane with the Shard of Water. Keep the Water Totem in your bags for good: every water totem needs it. Norric Lochthane: Healing Stream Totem and your Water Totem
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_CALL_OF_WATER_HORDE|title=Call of Water (Horde)|bracket=20-30|faction=Horde|levels=20-23|zone=Orgrimmar|confidence=external|source=polestar|classes=SHAMAN
level|20|race=Orc,Troll|note=At 20 Searn Firewarder in the Valley of Wisdom sends you to Islen Waterseer in the Barrens. (Swart in Razor Hill gives the same letter: carry either.)
accept|Call of Water|qid=1528|npc=Searn Firewarder|map=Orgrimmar|mapid=1454|x=38|y=37.5|race=Orc,Troll
level|20|race=Tauren,Skyborne|note=At 20 Xanis Flameweaver, a shaman trainer on Spirit Rise in Thunder Bluff, sends you to Islen Waterseer in the Barrens. (Narm Skychaser in Bloodhoof Village gives the same letter: carry either.)
accept|Call of Water|qid=1529|npc=Xanis Flameweaver|map=Thunder Bluff|mapid=1456|x=25.2|y=21|race=Tauren,Skyborne
level|22|note=Islen Waterseer is not in Ratchet: take the small coast road south from Ratchet past the pirate camp and over a low hill; her fishing hut, with a shark strung up outside, stands by the water before the pirate ship. If you reach the ship you went too far.
goto|Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|era=1|radius=30
level|22
turnin|Call of Water|qid=1528|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer: Searn Firewarder's letter
level|22
turnin|Call of Water|qid=1529|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer: Xanis Flameweaver' letter
level|22
turnin|Call of Water|qid=2985|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer: Swart's letter
level|22
turnin|Call of Water|qid=2986|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer: Narm's letter
level|22
accept|Call of Water|qid=1530|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8
level|21|note=Brine lives in the southern Barrens, south of Camp Taurajo: her hut sits on a hilltop of Blackthorn Ridge with a spinning windmill beside it, and the way up is the ridge by the lone tree. Quilboar camp all around the hill; Stormhides, thunderhawks and hyenas roam the plains on the way.
turnin|Call of Water|qid=1530|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5
accept|Call of Water|qid=1535|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5
level|22|note=The muddy pond below Brine's hut. Step right into the puddle before you use the Empty Brown Waterskin (too far away and it refuses). Filling it calls a hostile Razormane Pathfinder (level 20): kill it, and watch for the quilboar hunter by the pond, who may start shooting afterwards.
complete|Call of Water|qid=1535|map=Barrens|mapid=1413|x=44.3|y=76.8|era=1|note=Use Empty Brown Waterskin: Empty Brown Waterskin, standing in the puddle; Collect Filled Brown Waterskin from Quilboar Watering Hole
level|21
turnin|Call of Water|qid=1535|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5
accept|Call of Water|qid=1536|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5
level|21|note=The Spring Well stands in the middle of Tarren Mill, just outside the church. From the Barrens: the zeppelin from Orgrimmar to Tirisfal Glades, then south past the Undercity and through Silverpine Forest (or fly once you have the Tarren Mill flight path). Hillsbrad is contested: Alliance players may attack. Stand beside the well and use the Empty Red Waterskin.
complete|Call of Water|qid=1536|map=Hillsbrad Foothills|mapid=1424|x=62.2|y=20.8|era=1|note=Use Empty Red Waterskin: Empty Red Waterskin, beside the well; Collect Filled Red Waterskin from Spring Well
level|22
turnin|Call of Water|qid=1536|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5
accept|Call of Water|qid=1534|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5
level|22|note=The right fountain stands in a ring of standing stones on the island of the small green lake south of Astranaar, west of Lake Mystral (not the island in Lake Mystral itself). From the Barrens take the road north through the Mor'shan Rampart and on west. Water elementals and walking treants guard the lake and root you in place; an elite Wandering Protector roams Ashenvale and can pass close by. Use the Empty Blue Waterskin beside the fountain.
complete|Call of Water|qid=1534|map=Ashenvale|mapid=1440|x=33.6|y=67.5|era=1|note=Use Empty Blue Waterskin: Empty Blue Waterskin, beside the fountain; Collect Filled Blue Waterskin from Ruins of Stardust Fountain
turnin|Call of Water|qid=1534|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5|note=Back to Brine. She gives you the Vial of Purest Water for Islen Waterseer.
accept|Call of Water|qid=220|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5|note=the Vial of Purest Water, for Islen Waterseer
level|22|note=Islen Waterseer hands you the Water Sapta and the Remaining Drops of Purest Water: take everything she offers before you leave for Silverpine, or you will be back for more.
turnin|Call of Water|qid=220|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer: your Water Sapta
accept|Call of Water|qid=63|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8
turnin|Water Sapta|qid=972|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Only if the Water Sapta is gone from your bags: Islen Waterseer gives you another. Islen Waterseer: a new Water Sapta
level|22|note=Fly to the Sepulcher. The shrine lies in a hollow just south-west of it: go round the back of the crypt to the thick tree between the two hills, hop past it onto the rocks and drop west down the slope to the pool (each drop costs a little health). Drink the Water Sapta beside the tall standing stone by the pool: several water elementals appear, and only the corrupt one near the middle can be attacked (Tab picks it). The Corrupt Minor Manifestation of Water is level 22 and casts Frost Shock and Frost Nova; if someone just killed it, it is back in about three minutes. Its bracers always drop.
complete|Call of Water|qid=63|map=Silverpine Forest|mapid=1421|x=38.3|y=44.6|era=1|note=Use Water Sapta: Water Sapta, beside the standing stone; Collect Corrupt Manifestation's Bracers from Corrupt Minor Manifestation of Water
turnin|Call of Water|qid=63|npc=Brazier of Everfount|map=Silverpine Forest|mapid=1421|x=38.1|y=44.6|note=The Brazier of Everfount takes the bracers and the drops. A few seconds later the pure Minor Manifestation of Water rises on the stone in the middle of the pool: seen only while the Sapta Sight lasts, and it gives the Shard of Water for Islen Waterseer. If it is gone first, Islen Waterseer's Call of Water gives a fresh Water Sapta for Tiev Mordune, just west of the shrine, who calls the spirit back.
accept|Call of Water|qid=100|npc=Brazier of Everfount|map=Silverpine Forest|mapid=1421|x=38.1|y=44.6|why=Starts at an object: Brazier of Everfount
note|Use Water Sapta
turnin|Call of Water|qid=100|npc=Minor Manifestation of Water|map=Silverpine Forest|mapid=1421|x=38.6|y=44.5
accept|Call of Water|qid=96|npc=Minor Manifestation of Water|map=Silverpine Forest|mapid=1421|x=38.6|y=44.5
level|22|note=Back to Islen Waterseer south of Ratchet. Keep the Water Totem in your bags for good: every water totem needs it.
turnin|Call of Water|qid=96|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer: Healing Stream Totem and your Water Totem
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_DARKREAVER|title=The Darkreaver Menace|bracket=50-60|faction=Horde|levels=58-60|zone=Orgrimmar|confidence=external|source=polestar|classes=SHAMAN
level|59|note=At 58 Sagorne Creststrider, the shaman trainer in the Valley of Wisdom, asks for two rare diamonds; every Horde shaman goes to him. Skyborne: Forever's quest page lists this quest for Orcs, Tauren and Trolls only: ask before you buy the diamonds.
accept|Material Assistance|qid=7667|npc=Sagorne Creststrider|map=Orgrimmar|mapid=1454|x=38.6|y=36.1
level|60|note=Both diamonds are rare: the auction house is the quick way. Miners find the Azerothian Diamond in about one Thorium vein in a hundred (the Small Thorium Veins north of Morgan's Vigil in the Burning Steppes respawn every five minutes). The Pristine Black Diamond drops from high-level elites at about one in a hundred, best from the rare elite Revanchion (about one in nine).
complete|Material Assistance|qid=7667|map=Western Plaguelands|mapid=1422|x=54.2|y=41.4|era=1|note=Collect Azerothian Diamond; Collect Pristine Black Diamond from Crimson Elite
turnin|Material Assistance|qid=7667|npc=Sagorne Creststrider|map=Orgrimmar|mapid=1454|x=38.6|y=36.1|note=The Darkreaver Menace needs level 60.
level|60
accept|The Darkreaver Menace|qid=8258|npc=Sagorne Creststrider|map=Orgrimmar|mapid=1454|x=38.5|y=36.3|note=he hands you the Divination Scryer
level|60|note=A five-player dungeon event: Scholomance lies under Caer Darrow, the island town in the south-east of the Western Plaguelands. The Divination Scryer goes in the centre of the The Great Ossuary's basement once every mob in the room is dead, and four waves of spirits follow, each closing with an Aspect mini-boss (the first wave weak and slow, the rest elite). A corner keeps other mobs out, and it is long. Then Death Knight Darkreaver (level 62 elite) appears: he Cleaves, casts Shadow Bolt and Blood Leech, and Dominates a player's mind against the group. His head always drops.
complete|The Darkreaver Menace|qid=8258|map=Western Plaguelands|mapid=1422|x=68.9|y=75.2|era=1|note=Use Divination Scryer; Collect Darkreaver's Head
turnin|The Darkreaver Menace|qid=8258|npc=Sagorne Creststrider|map=Orgrimmar|mapid=1454|x=38.6|y=36.1|note=Sagorne Creststrider: 200 Horde reputation; the Skyfury Helm may be gone
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_DUNGEON_SET_2|title=The Five Thunders (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=SHAMAN
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight The Elements pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=97447|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight The Elements pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=84160|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=97447|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=84160|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Bindings of Elements: a rare drop from the mobs of Stratholme and Scholomance, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=97447|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Bindings of Elements|factionOnly=Alliance
turnin|An Earnest Proposition|qid=97447|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Bindings of Elements: a rare drop from the mobs of Stratholme and Scholomance, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84160|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Bindings of Elements|factionOnly=Horde
turnin|An Earnest Proposition|qid=84160|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|59|factionOnly=Alliance|note=Just Compensation takes your Cord of Elements: a rare drop from the mobs of Blackrock Spire, or the auction house, and your Gauntlets of Elements: Pyroguard Emberseer in Upper Blackrock Spire (about 18%), or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=97448|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=97448|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Cord of Elements from Scarshield Quartermaster; Collect Gauntlets of Elements|factionOnly=Alliance
turnin|Just Compensation|qid=97448|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Just Compensation takes your Cord of Elements: a rare drop from the mobs of Blackrock Spire, or the auction house, and your Gauntlets of Elements: Pyroguard Emberseer in Upper Blackrock Spire (about 18%), or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=84176|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=84176|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Cord of Elements from Scarshield Quartermaster; Collect Gauntlets of Elements|factionOnly=Horde
turnin|Just Compensation|qid=84176|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Kilt of Elements you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Boots of Elements: Highlord Omokk in Lower Blackrock Spire (about 11%), your Kilt of Elements: Baron Rivendare in Stratholme (about 5%), and your Pauldrons of Elements: Gyth in Upper Blackrock Spire (about 19%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=97449|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=84192|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=97449|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Boots of Elements; Collect Kilt of Elements; Collect Pauldrons of Elements|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=97449|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=84192|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Boots of Elements; Collect Kilt of Elements; Collect Pauldrons of Elements|factionOnly=Horde
turnin|Anthion's Parting Words|qid=84192|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8965|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Purgation Isle, the island off the south coast of the Hillsbrad Foothills, the Condemned and Cursed undead (level 57-60 elites), thickest by the tower on the hill drop the Soul Ashes of the Banished (usually 5 to 15 kills; they stun, so a healer or dispeller helps). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8965|map=Hillsbrad Foothills|mapid=1424|x=19|y=77.4|era=1|note=Collect Soul Ashes of the Banished from Condemned Acolyte
turnin|Components of Importance|qid=8965|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8969|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Kormok to Ras Frostwhisper's room in Scholomance: clear the room first. Use the brazier there, kill Kormok and loot the piece. He is an elite ogre spirit who keeps raising skeletons: dispel or purge his Bone Shield and burn him down. After a wipe he stays up: come back without summoning again. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Kormok|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2
complete|The Left Piece of Lord Valthalak's Amulet|qid=8969|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|note=Kill Kormok; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8969|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8986|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Hive'Regal, the silithid hive in south-eastern Silithus, the Hive'Regal silithid (level 59-61 elites) drop the Druidical Remains (players report anything from 5 to 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8986|map=Silithus|mapid=1451|x=59|y=86.1|era=1|note=Collect Druidical Remains from Hive'Regal Ambusher
turnin|More Components of Importance|qid=8986|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8989|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Mor Grayhoof to War Master Voone's room in Lower Blackrock Spire, in Blackrock Mountain: clear the room and Voone first. Use the brazier there, kill Mor Grayhoof and loot the piece. He is an elite druid spirit: interrupt his heals and step out of his storm. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Mor Grayhoof|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Right Piece of Lord Valthalak's Amulet|qid=8989|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Mor Grayhoof; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8989|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Coif of Elements: Darkmaster Gandling in Scholomance (about 5%), and your Vest of Elements: General Drakkisath in Upper Blackrock Spire (about 5%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=97450|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=97450|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Coif of Elements; Collect Vest of Elements|factionOnly=Alliance
turnin|Saving the Best for Last|qid=97450|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Coif of Elements: Darkmaster Gandling in Scholomance (about 5%), and your Vest of Elements: General Drakkisath in Upper Blackrock Spire (about 5%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=84208|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=84208|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Coif of Elements; Collect Vest of Elements|factionOnly=Horde
turnin|Saving the Best for Last|qid=84208|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_SHAMAN_SPIRIT_TOTEM|title=Spirit Totem and Da Voodoo|bracket=50-60|faction=Horde|levels=50-52|zone=Orgrimmar|confidence=external|source=polestar|classes=SHAMAN
level|50|race=Orc,Troll|note=At 50 Sagorne Creststrider, the shaman trainer in the Valley of Wisdom, asks for the four elements for Bath'rah the Windwatcher.
accept|Elemental Mastery|qid=8410|npc=Sagorne Creststrider|map=Orgrimmar|mapid=1454|x=38.6|y=36.1|race=Orc,Troll
level|50|race=Tauren,Skyborne|note=At 50 Beram Skychaser, a shaman trainer on Spirit Rise in Thunder Bluff, asks for the four elements for Bath'rah the Windwatcher. Skyborne: Forever's quest page lists Elemental Mastery and Spirit Totem for Orcs, Tauren and Trolls only; if Beram Skychaser has nothing for you, Bath'rah the Windwatcher's own Mastering the Elements is open to every Horde race, but Spirit Totem after it may still turn you away.
accept|Elemental Mastery|qid=8410|npc=Beram Skychaser|map=Thunder Bluff|mapid=1456|x=22.2|y=19.1|race=Tauren,Skyborne
complete|Elemental Mastery|qid=8410|map=Arathi Highlands|mapid=1417|x=51.9|y=50.6|era=1|note=One each of Elemental Air, Fire, Earth and Water; all four trade, so the auction house is quickest. To farm them, Arathi Highlands has the exiles at its stone circles (level 38-39, respawn under seven minutes): Thundering Exiles south-east of Refuge Pointe (air), Rumbling Exiles south-west of it (earth) and Burning Exiles far to the north-west (fire), about one kill in eight to ten each, and Cresting Exiles at the Circle of East Binding in the north-east (water, in about one in five of the corpses you can loot). Leave the Summoned Guardian in the south-west alone: it is elite. Water also comes from the Patches of Elemental Water in Azshara (two in five) or Seeker Aqualon by Lakeshire in Redridge. Collect Elemental Air from Thundering Exile: Elemental Air: Thundering Exiles; Collect Elemental Fire from Burning Exile: Elemental Fire: Burning Exiles; Collect Elemental Earth from Rumbling Exile: Elemental Earth: Rumbling Exiles; Collect Elemental Water: Elemental Water: Cresting Exiles, or Azshara's water patches
level|51|note=Bath'rah the Windwatcher camps in the ruins of the east of Alterac Mountains: from Tarren Mill follow the river east of town north into the hills.
turnin|Elemental Mastery|qid=8410|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
accept|Spirit Totem|qid=8412|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
level|52|note=Eight of each. Fly or ride to the Bulwark and on to the west edge of the Western Plaguelands, north-west of Chillwind Camp: the Venom Mist Lurkers (level 50-51, they poison) give the Bloodshot Spider Eye and the Diseased Black Bears (level 51-52, Infected Wound) the Thick Black Claw, one kill in five each; the two Carrion Vultures there drop either. The bigger Diseased Grizzlies and Plague Lurkers further east almost never drop them. A few bears and lurkers also roam south-east of Brill in Tirisfal.
complete|Spirit Totem|qid=8412|map=Western Plaguelands|mapid=1422|x=31.1|y=58.5|era=1|note=Collect 8 Bloodshot Spider Eye from Carrion Vulture; Collect 8 Thick Black Claw from Diseased Black Bear
level|51
turnin|Spirit Totem|qid=8412|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
accept|Da Voodoo|qid=8413|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
level|51|note=A five-player dungeon: needs a group of five, about level 50-55. Fly to Stonard and ride east. The Sunken Temple (Temple of Atal'Hakkar) stands in the middle of the Pool of Tears: climb the stairs on the ruin's south side, dive into the flooded hall, swim down through it and follow the stairs and passages down to the portal. Two feathers of each colour, one from each of six elite troll mini-bosses (level 51-52) on the balconies around the temple's great round room, every kill, and each player on the quest loots their own: Gasher and Zul'Lor the Amber, Hukku and Mijan the Blue, Zolo and Loro the Green. Mijan heals the others (Renew, a Healing Ward): kill him first; Hukku summons guardians and throws Shadow Bolt Volleys.
complete|Da Voodoo|qid=8413|map=Swamp of Sorrows|mapid=1435|x=69.9|y=53.6|era=1|note=Collect 2 Amber Voodoo Feather: Amber Voodoo Feather: Gasher, Zul'Lor; Collect 2 Blue Voodoo Feather: Blue Voodoo Feather: Hukku, Mijan; Collect 2 Green Voodoo Feather: Green Voodoo Feather: Zolo, Loro
turnin|Da Voodoo|qid=8413|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9|note=Bath'rah the Windwatcher: the old item choice may be gone, count on the experience
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_DREAD_MAGE_HAT|title=Dread Mage Hat|bracket=20-30|faction=Alliance|levels=25-30|zone=Stormwind City|confidence=external|source=polestar|races=Human,Gnome|classes=WARLOCK
level|29|note=At 25 Zardeth of the Black Claw, in the cellar of the Slaughtered Lamb in the Mage Quarter (beside the warlock trainers), wants two ingredients for a brew. Do it when your leveling takes you to Duskwood and the Wetlands.
accept|A Noble Brew|qid=335|npc=Zardeth of the Black Claw|map=Stormwind|mapid=1453|x=40|y=85.2
level|29|note=Manor Mistmantle stands in the north-east of Duskwood, north of Darkshire. The Tear of Tilloa is a small white flower low in the grass of the fenced garden beside Stalvan's house: hard to see, so sweep the garden with your mouse. Fetid Corpses (level 29) wander the grounds and come quickly: at 25, send your voidwalker at the nearest one, grab the flower and leave. Stalvan Mistmantle (32) is inside the house; leave him alone.
complete|A Noble Brew|qid=335|map=Duskwood|mapid=1431|x=78.3|y=36|era=1|note=Collect Tear of Tilloa
level|30|note=The root grows at the water's edge in the pool below the small falls east of Dun Algaz, beside the Dark Iron cave below the Stonewrought Dam: a tall, spiky wooden root, not at the foot of the dam itself.
complete|A Noble Brew|qid=335|map=Wetlands|mapid=1437|x=64.7|y=75.2|era=1|note=Collect Musquash Root
turnin|A Noble Brew|qid=335|npc=Zardeth of the Black Claw|map=Stormwind|mapid=1453|x=40|y=85.2|note=Back to Zardeth. He brews the Black Claw Stout and gives it to you for Lord Baurles K. Wishock in the Hall of Petitioners, the first hall on the right inside Stormwind Keep.
accept|A Noble Brew|qid=336|npc=Zardeth of the Black Claw|map=Stormwind|mapid=1453|x=39.9|y=85.3
turnin|A Noble Brew|qid=336|npc=Lord Baurles K. Wishock|map=Stormwind|mapid=1453|x=77.8|y=48.7|note=Lord Baurles K. Wishock, Stormwind Keep
accept|You Have Served Us Well|qid=397|npc=Zardeth of the Black Claw|map=Stormwind|mapid=1453|x=40.1|y=85.1|note=Back to Zardeth once more: he offers warlocks a reward, which his imp Zggi, standing beside him, hands over.
turnin|You Have Served Us Well|qid=397|npc=Zggi|map=Stormwind|mapid=1453|x=40.1|y=85.2|note=Zggi: Dread Mage Hat
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_DUNGEON_SET_2|title=Deathmist Raiment (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=WARLOCK
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight Dreadmist Raiment pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=84153|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight Dreadmist Raiment pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=84161|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=84153|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=84161|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Dreadmist Bracers: a rare drop from the mobs of Blackrock Spire, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84153|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Dreadmist Bracers from Scarshield Quartermaster|factionOnly=Alliance
turnin|An Earnest Proposition|qid=84153|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Dreadmist Bracers: a rare drop from the mobs of Blackrock Spire, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84161|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Dreadmist Bracers from Scarshield Quartermaster|factionOnly=Horde
turnin|An Earnest Proposition|qid=84161|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|59|factionOnly=Alliance|note=Just Compensation takes your Dreadmist Belt: a rare drop from the mobs of Stratholme and Scholomance, or the auction house, and your Dreadmist Wraps: Lorekeeper Polkelt in Scholomance (about 8%), or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=84169|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=84169|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Dreadmist Belt; Collect Dreadmist Wraps|factionOnly=Alliance
turnin|Just Compensation|qid=84169|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Just Compensation takes your Dreadmist Belt: a rare drop from the mobs of Stratholme and Scholomance, or the auction house, and your Dreadmist Wraps: Lorekeeper Polkelt in Scholomance (about 8%), or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=84177|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=84177|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Dreadmist Belt; Collect Dreadmist Wraps|factionOnly=Horde
turnin|Just Compensation|qid=84177|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Dreadmist Leggings you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Dreadmist Sandals: Baroness Anastari in Stratholme (about 18%), your Dreadmist Leggings: Baron Rivendare in Stratholme (about 10%), and your Dreadmist Mantle: Jandice Barov in Scholomance (about 17%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=84185|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=84193|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=84185|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Dreadmist Sandals; Collect Dreadmist Leggings; Collect Dreadmist Mantle|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=84185|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=84193|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Dreadmist Sandals; Collect Dreadmist Leggings; Collect Dreadmist Mantle|factionOnly=Horde
turnin|Anthion's Parting Words|qid=84193|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8963|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At the Frostmaul giants' gorge in southern Winterspring, south of Everlook, Frostmaul Giants and Frostmaul Preservers (level 59-60 elites) drop the Starbreeze Village Relic (a rare drop: it can take dozens of kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8963|map=Winterspring|mapid=1452|x=61.8|y=68.6|era=1|note=Collect Starbreeze Village Relic from Frostmaul Giant
turnin|Components of Importance|qid=8963|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8967|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Isalien to the shrine by Alzzin the Wildshaper at the end of Dire Maul East: clear the area first. Use the brazier there, kill Isalien and loot the piece. She is an elite priestess spirit with a hippogryph at her side and strong heals: interrupt her or drain her mana. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Isalien|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Left Piece of Lord Valthalak's Amulet|qid=8967|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Kill Isalien; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8967|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8988|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Purgation Isle, the island off the south coast of the Hillsbrad Foothills, the Condemned and Cursed undead (level 57-60 elites), thickest by the tower on the hill drop the Soul Ashes of the Banished (usually 5 to 15 kills; they stun, so a healer or dispeller helps). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8988|map=Hillsbrad Foothills|mapid=1424|x=19|y=77.4|era=1|note=Collect Soul Ashes of the Banished from Condemned Acolyte
turnin|More Components of Importance|qid=8988|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8992|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Kormok to Ras Frostwhisper's room in Scholomance: clear the room first. Use the brazier there, kill Kormok and loot the piece. He is an elite ogre spirit who keeps raising skeletons: dispel or purge his Bone Shield and burn him down. After a wipe he stays up: come back without summoning again. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Kormok|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2
complete|The Right Piece of Lord Valthalak's Amulet|qid=8992|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|note=Kill Kormok; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8992|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Dreadmist Mask: Darkmaster Gandling in Scholomance (about 12%), and your Dreadmist Robe: General Drakkisath in Upper Blackrock Spire (about 12%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=84201|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=84201|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Dreadmist Mask; Collect Dreadmist Robe|factionOnly=Alliance
turnin|Saving the Best for Last|qid=84201|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Dreadmist Mask: Darkmaster Gandling in Scholomance (about 12%), and your Dreadmist Robe: General Drakkisath in Upper Blackrock Spire (about 12%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=84209|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=84209|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Dreadmist Mask; Collect Dreadmist Robe|factionOnly=Horde
turnin|Saving the Best for Last|qid=84209|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_ENCHANTED_GOLD_BLOODROBE|title=Enchanted Gold Bloodrobe|bracket=30-40|faction=Both|levels=31-38|zone=The Barrens|confidence=external|source=polestar|classes=WARLOCK
level|31|race=Human|note=At 31 Demisette Cloyce in the Slaughtered Lamb, in the Mage Quarter, sends you to Menara Voidrender in Ratchet. Buy a Robes of Arcana and a Gold Bar first (next steps) to save a trip.
accept|In Search of Menara Voidrender|qid=4738|npc=Demisette Cloyce|map=Stormwind|mapid=1453|x=39.3|y=84.9|race=Human
level|31|race=Gnome|note=At 31 Briarthorn in Ironforge sends you to Menara Voidrender in Ratchet. Buy a Robes of Arcana and a Gold Bar first (next steps) to save a trip.
accept|In Search of Menara Voidrender|qid=4736|npc=Briarthorn|map=Ironforge|mapid=1455|x=50.3|y=5.9|race=Gnome
level|31|race=Orc,Troll|note=At 31 Zevrost in the Cleft of Shadow sends you to Menara Voidrender in Ratchet. Buy a Robes of Arcana and a Gold Bar first (next steps) to save a trip.
accept|In Search of Menara Voidrender|qid=4737|npc=Zevrost|map=Orgrimmar|mapid=1454|x=48.2|y=45.7|race=Orc,Troll
level|31|race=Scourge|note=At 31 Kaal Soulreaper in the Magic Quarter sends you to Menara Voidrender in Ratchet; the zeppelin from Tirisfal Glades flies to Durotar. Buy a Robes of Arcana and a Gold Bar first (next steps) to save a trip.
accept|In Search of Menara Voidrender|qid=4739|npc=Kaal Soulreaper|map=Undercity|mapid=1458|x=86|y=15.7|race=Scourge
note|Collect Robes of Arcana: Robes of Arcana: the Auction House|map=Stormwind|mapid=1453|x=61.2|y=71.3|factionOnly=Alliance|note=Tailors sew the Robes of Arcana from a rare pattern; miners smelt Gold Bars from Gold Ore. Everyone else buys both at the Auction House. If you wear the robe, take it off: Menara Voidrender keeps it.
note|Collect Robes of Arcana: Robes of Arcana: the Auction House|map=Orgrimmar|mapid=1454|x=55.9|y=62.7|era=1|factionOnly=Horde
note|Collect Gold Bar: Gold Bar: the Auction House|map=Stormwind|mapid=1453|x=61.2|y=71.3|factionOnly=Alliance
note|Collect Gold Bar: Gold Bar: the Auction House|map=Orgrimmar|mapid=1454|x=55.9|y=62.7|era=1|factionOnly=Horde
level|33|note=Menara Voidrender stands by Strahad Farsan's tower on the hill above Ratchet, behind the engineers' hut. She takes the robe, then sends the gold bar to Xizk Goodstitch in Booty Bay.
turnin|In Search of Menara Voidrender|qid=4738|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|race=Human
turnin|In Search of Menara Voidrender|qid=4736|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|race=Gnome
turnin|In Search of Menara Voidrender|qid=4737|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|race=Orc,Troll
turnin|In Search of Menara Voidrender|qid=4739|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|race=Scourge
accept|Components for the Enchanted Gold Bloodrobe|qid=1796|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
turnin|Components for the Enchanted Gold Bloodrobe|qid=1796|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
accept|Components for the Enchanted Gold Bloodrobe|qid=4781|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
turnin|Components for the Enchanted Gold Bloodrobe|qid=4781|npc=Xizk Goodstitch|map=Stranglethorn Vale|mapid=1434|x=28.7|y=76.8|note=The boat from Ratchet sails to Booty Bay. Xizk Goodstitch runs A Tailor to Cities on an upper level of the town. Give him the Gold Bar; he will spin the thread later.
accept|Components for the Enchanted Gold Bloodrobe|qid=4782|npc=Xizk Goodstitch|map=Stranglethorn Vale|mapid=1434|x=28.7|y=76.8
level|36|note=You need no thread yet: Menara Voidrender wants demon parts from Desolace next.
turnin|Components for the Enchanted Gold Bloodrobe|qid=4782|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
accept|Components for the Enchanted Gold Bloodrobe|qid=4783|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
level|37|note=The Hatefury satyrs (level 31-32) hold Sargeron in the far north-east of Desolace, past Nijel's Point: two kills in five give a vial, so plan on about 25.
complete|Components for the Enchanted Gold Bloodrobe|qid=4783|map=Desolace|mapid=1443|x=76.4|y=21|era=1|note=Collect 10 Vial of Hatefury Blood from Hatefury Trickster: Vials of Hatefury Blood
level|39|note=The Lesser Infernals (36-37) and Demon Portal Guardians (38) of Mannoroc Coven, in the south of Desolace, drop the stone half the time. The guide waits for level 39 first: at 31 they are too strong to solo. They resist fire, so use Shadow Bolt and Corruption.
complete|Components for the Enchanted Gold Bloodrobe|qid=4783|map=Desolace|mapid=1443|x=56.8|y=71.1|era=1|note=Collect Lesser Infernal Stone from Lesser Infernal
level|36
turnin|Components for the Enchanted Gold Bloodrobe|qid=4783|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
accept|Components for the Enchanted Gold Bloodrobe|qid=4784|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
level|36|note=Back to Xizk Goodstitch in Booty Bay: he offers Fine Gold Thread as a quest you hand straight back to him. He may show no quest marker; talk to him anyway.
turnin|Fine Gold Thread|qid=4785|npc=Xizk Goodstitch|map=Stranglethorn Vale|mapid=1434|x=28.7|y=76.8|note=Xizk Goodstitch: Fine Gold Thread, handed straight back
complete|Components for the Enchanted Gold Bloodrobe|qid=4784|map=Stranglethorn Vale|mapid=1434|x=28.7|y=76.8|note=Collect Fine Gold Thread from Xizk Goodstitch
level|39|note=The Burning Exiles (level 38-39), fire elementals at the Circle of West Binding in western Arathi Highlands, drop the coal about one time in three. The guide waits for level 39 first: below it they hit too hard to solo. They resist fire: Shadow Bolt and Corruption. The Cresting Charms from the Cresting Exiles near Hammerfall finish one off once you have hurt it. Make a Soul Shard with Drain Soul on the way.
complete|Components for the Enchanted Gold Bloodrobe|qid=4784|map=Arathi Highlands|mapid=1417|x=25.6|y=30.4|era=1|note=Collect 2 Smoldering Coal from Burning Exile; Collect Soul Shard: Soul Shard: Drain Soul on an Exile as it dies
level|38|note=Back to Menara Voidrender with the thread, the coals and a Soul Shard. Then wait beside her while she works the robe (do not attack her: the quest log calls it a kill), and speak to her again.
turnin|Components for the Enchanted Gold Bloodrobe|qid=4784|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
accept|The Completed Robe|qid=4786|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
complete|The Completed Robe|qid=4786|map=Barrens|mapid=1413|x=62.5|y=35.4|era=1|note=Menara Voidrender: Wait beside Menara Voidrender while she finishes the robe
turnin|The Completed Robe|qid=4786|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|note=Menara Voidrender: Enchanted Gold Bloodrobe
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_FELHUNTER_ALLIANCE|title=Felhunter (Alliance)|bracket=30-40|faction=Alliance|levels=30-33|zone=The Barrens|confidence=external|source=polestar|classes=WARLOCK
level|30|race=Human|note=At 30 Gakin the Darkbinder, in the cellar of the Slaughtered Lamb in the Mage Quarter, sends you to Strahad Farsan in Ratchet.
accept|Seeking Strahad|qid=1798|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.3|race=Human
level|30|race=Gnome|note=At 30 Lago Blackwrench, in the Forlorn Cavern, sends you to Strahad Farsan in Ratchet.
accept|Seeking Strahad|qid=1798|npc=Lago Blackwrench|map=Ironforge|mapid=1455|x=47.8|y=9.7|race=Gnome
turnin|Seeking Strahad|qid=1798|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|note=Ratchet is a neutral goblin port on the Barrens coast: the boat from Booty Bay docks there. Strahad Farsan stands on the hill above the town, behind the engineers' hut, by his little tower; Menara Voidrender and two acolytes are with him. He sends you to Krom Stoutarm in Ironforge.
accept|Tome of the Cabal|qid=1758|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3
turnin|Tome of the Cabal|qid=1758|npc=Krom Stoutarm|map=Ironforge|mapid=1455|x=74.4|y=9.7|note=Krom Stoutarm is in the library of the Hall of Explorers. He wants two lost pieces of the Tome of the Cabal: one on the Hillsbrad coast, one in Thousand Needles.
accept|Tome of the Cabal|qid=1802|npc=Krom Stoutarm|map=Ironforge|mapid=1455|x=74.3|y=9.7
complete|Tome of the Cabal|qid=1802|map=Hillsbrad Foothills|mapid=1424|x=27.8|y=72.8|era=1|note=The tome is a small grey-blue book lying in the sand of a murloc camp on the shore south-west of Southshore, near the water's edge. Six or seven murlocs guard it and more lurk underwater: they come in groups, so Fear one and keep your voidwalker on the rest. Walk down to the water to click it; from the hillside the crates block the cursor. Collect Moldy Tome from Tome of the Cabal: Moldy Tome, from the Tome of the Cabal on the sand
complete|Tome of the Cabal|qid=1802|map=Thousand Needles|mapid=1441|x=43.4|y=32.6|era=1|note=The centaur cave opens in the cliffs north of Freewind Post, a Horde town: keep clear of its guards. Inside, keep right at each fork, cross the pool by the small waterfall, and open the small dark box against the wall beside a larger chest: the larger one is the wrong one. You can open it only while on the quest. The centaurs respawn behind you on the way out. Collect Tattered Manuscript from Damaged Chest: Tattered Manuscript, in the Damaged Chest
turnin|Tome of the Cabal|qid=1802|npc=Krom Stoutarm|map=Ironforge|mapid=1455|x=74.4|y=9.7|note=Krom Stoutarm pieces the tome together and gives you the Reconstructed Tome: keep it, Strahad Farsan takes it with the rods.
accept|Tome of the Cabal|qid=1804|npc=Krom Stoutarm|map=Ironforge|mapid=1455|x=74.3|y=9.7
complete|Tome of the Cabal|qid=1804|map=Wetlands|mapid=1437|x=52.4|y=52.6|era=1|note=The Dragonmaw hold Angerfang Encampment in the hills east of the road from Menethil Harbor to Dun Algaz. Only the casters drop the rods, four kills in five: the Bonewarders (level 27, with skeleton pets) and Shadowwarders (28). A steep path north of the central spirit healer leads up into the camp past most of the warriors. Collect 3 Rod of Channeling from Dragonmaw Shadowwarder: Rods of Channeling, from the Dragonmaw casters
turnin|Tome of the Cabal|qid=1804|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|note=Back to Strahad Farsan in Ratchet. When you accept, he draws the summoning circle and his acolytes channel a greater circle over it: wait inside the tower until both are done. Then use the Tome of the Cabal on the circle. The felhunter (level 30, not elite) silences and eats mana, and it vanishes after two minutes: have your voidwalker out, open with your damage over time at once and let the voidwalker tank. If you die or it wins, abandon The Binding and take it again from Strahad Farsan. Keep the tome: Strahad Farsan takes it back.
accept|The Binding|qid=1795|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3
note|Use Tome of the Cabal: Tome of the Cabal, on the circle|map=Barrens|mapid=1413|x=62.6|y=35.3|era=1
complete|The Binding|qid=1795|map=Barrens|mapid=1413|x=62.6|y=35.3|era=1|note=Kill Summoned Felhunter
turnin|The Binding|qid=1795|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|note=Strahad Farsan: Summon Felhunter
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_FELHUNTER_HORDE|title=Felhunter (Horde)|bracket=30-40|faction=Horde|levels=30-33|zone=The Barrens|confidence=external|source=polestar|classes=WARLOCK
level|30|race=Orc,Troll|note=At 30 Gan'rul Bloodeye, in the Cleft of Shadow under the Valley of Strength, sends you to Strahad Farsan in Ratchet.
accept|Seeking Strahad|qid=2996|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.5|race=Orc,Troll
level|30|race=Scourge|note=At 30 Carendin Halgar, in the Magic Quarter, sends you to Strahad Farsan in Ratchet. The zeppelin from Tirisfal Glades flies to Durotar. Take only one Seeking Strahad: if Strahad Farsan offers nothing, drop the duplicate from your log.
accept|Seeking Strahad|qid=3001|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26|race=Scourge
turnin|Seeking Strahad|qid=2996|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|race=Orc,Troll|note=Ratchet's flight point is a short flight from Orgrimmar's. Strahad Farsan stands on the hill above the town, behind the engineers' hut, by his little tower; Menara Voidrender and two acolytes are with him. He sends you to Jorah Annison in the Undercity.
turnin|Seeking Strahad|qid=3001|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|race=Scourge
accept|Tome of the Cabal|qid=1801|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3
turnin|Tome of the Cabal|qid=1801|npc=Jorah Annison|map=Undercity|mapid=1458|x=76.1|y=37.5|note=Jorah Annison is in the Magic Quarter of the Undercity. He wants two lost pieces of the Tome of the Cabal: one on the Hillsbrad coast, one in Thousand Needles.
accept|Tome of the Cabal|qid=1803|npc=Jorah Annison|map=Undercity|mapid=1458|x=76|y=37.4
complete|Tome of the Cabal|qid=1803|map=Hillsbrad Foothills|mapid=1424|x=27.8|y=72.8|era=1|note=The tome is a small grey-blue book lying in the sand of a murloc camp on the shore south-west of Southshore, near the water's edge. Six or seven murlocs guard it and more lurk underwater: they come in groups, so Fear one and keep your voidwalker on the rest. Walk down to the water to click it; from the hillside the crates block the cursor. Collect Moldy Tome from Tome of the Cabal: Moldy Tome, from the Tome of the Cabal on the sand
complete|Tome of the Cabal|qid=1803|map=Thousand Needles|mapid=1441|x=43.4|y=32.6|era=1|note=The centaur cave opens in the cliffs north of Freewind Post. Inside, keep right at each fork, cross the pool by the small waterfall, and open the small dark box against the wall beside a larger chest: the larger one is the wrong one. You can open it only while on the quest. The centaurs respawn behind you on the way out. Collect Tattered Manuscript from Damaged Chest: Tattered Manuscript, in the Damaged Chest
turnin|Tome of the Cabal|qid=1803|npc=Jorah Annison|map=Undercity|mapid=1458|x=76.1|y=37.5|note=Jorah Annison pieces the tome together and gives you the Reconstructed Tome: keep it, Strahad Farsan takes it with the rods.
accept|Tome of the Cabal|qid=1805|npc=Jorah Annison|map=Undercity|mapid=1458|x=76|y=37.4
complete|Tome of the Cabal|qid=1805|map=Wetlands|mapid=1437|x=52.4|y=52.6|era=1|note=The Dragonmaw hold Angerfang Encampment in the hills east of the road through the Wetlands, south of the Thandol Span you cross from Arathi Highlands. Only the casters drop the rods, four kills in five: the Bonewarders (level 27, with skeleton pets) and Shadowwarders (28). A steep path north of the central spirit healer leads up into the camp past most of the warriors. Collect 3 Rod of Channeling from Dragonmaw Shadowwarder: Rods of Channeling, from the Dragonmaw casters
turnin|Tome of the Cabal|qid=1805|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|note=Back to Strahad Farsan in Ratchet. When you accept, he draws the summoning circle and his acolytes channel a greater circle over it: wait inside the tower until both are done. Then use the Tome of the Cabal on the circle. The felhunter (level 30, not elite) silences and eats mana, and it vanishes after two minutes: have your voidwalker out, open with your damage over time at once and let the voidwalker tank. If you die or it wins, abandon The Binding and take it again from Strahad Farsan. Keep the tome: Strahad Farsan takes it back.
accept|The Binding|qid=1795|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3
note|Use Tome of the Cabal: Tome of the Cabal, on the circle|map=Barrens|mapid=1413|x=62.6|y=35.3|era=1
complete|The Binding|qid=1795|map=Barrens|mapid=1413|x=62.6|y=35.3|era=1|note=Kill Summoned Felhunter
turnin|The Binding|qid=1795|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|note=Strahad Farsan: Summon Felhunter
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_IMP_ALLIANCE|title=Imp (Alliance)|bracket=1-10|faction=Alliance|levels=1-4|zone=Elwynn Forest|confidence=external|source=polestar|classes=WARLOCK
level|3|race=Human|note=Your first letter (Tainted Letter, from Marshal McBride after Kobold Camp Cleanup) points you to Drusilla La Salle, the warlock trainer in the little graveyard beside Northshire Abbey. She asks for a book the Defias stole.
accept|The Stolen Tome|qid=1598|npc=Drusilla La Salle|map=Elwynn Forest|mapid=1429|x=49.8|y=42.7|race=Human
level|4|race=Human|note=The Defias tent stands in the vineyard east of the Abbey. The book is small: it lies on the ground just right of the tent's opening, beside a blue jug. Three Defias Thugs (level 3-4) guard the tent; pull them one at a time, or step inside the tent and click the book, where they cannot reach you. The book respawns three minutes after someone takes it.
complete|The Stolen Tome|qid=1598|map=Elwynn Forest|mapid=1429|x=56.6|y=44|era=1|note=Collect Powers of the Void from Stolen Books: Powers of the Void, from the Stolen Books|race=Human
turnin|The Stolen Tome|qid=1598|npc=Drusilla La Salle|map=Elwynn Forest|mapid=1429|x=49.8|y=42.7|note=Drusilla La Salle teaches you Summon Imp at the hand-in: summon it right away, it costs nothing and fights beside you. Drusilla La Salle: Summon Imp|race=Human
level|3|race=Gnome|note=Your first letter (Tainted Memorandum, from Sten Stoutarm after Dwarven Outfitters) points you to Alamar Grimm, the warlock trainer upstairs inside Anvilmar. He asks for three Feather Charms.
accept|Beginnings|qid=1599|npc=Alamar Grimm|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|race=Gnome
level|4|race=Gnome|note=The Frostmane Novices (level 3-4) sit at the back of the troll cave south of Anvilmar, near Grek'nir the Cold by the icy pool: take the left tunnel past the entrance. Four kills in five drop a charm, but only two or three novices spawn, so you may wait out their three-minute respawn. They throw frostbolts from range; the Troll Whelps at the cave mouth jump anyone who passes. With the charms, your hearthstone takes you straight back: a new character's is set to Coldridge Valley.
complete|Beginnings|qid=1599|map=Dun Morogh|mapid=1426|x=30.5|y=79.5|era=1|note=Collect 3 Feather Charm from Frostmane Novice: Feather Charms|race=Gnome
turnin|Beginnings|qid=1599|npc=Alamar Grimm|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Alamar Grimm teaches you Summon Imp at the hand-in: summon it right away, it costs nothing and fights beside you. Alamar Grimm: Summon Imp|race=Gnome
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_IMP_HORDE|title=Imp (Horde)|bracket=1-10|faction=Horde|levels=1-4|zone=Durotar|confidence=external|source=polestar|classes=WARLOCK
level|3|race=Orc,Troll|note=Your first letter (Tainted Parchment for Orcs, Tainted Tablet for Trolls, from Gornek after Cutting Teeth) points you to Nartok, the warlock trainer in the Den. Ruzan stands just outside the Den in the Valley of Trials and asks for six Vile Familiar Heads.
accept|Vile Familiars|qid=1485|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|race=Orc,Troll
level|4|race=Orc,Troll|note=The Vile Familiars (level 3-4) swarm the Burning Blade Coven, the cave north of the Den, inside and around its mouth. Almost every kill drops a head (80%), so about eight kills does it; they throw small fireballs, so pull them one at a time. They respawn in just over three minutes. Other classes hunt the same imps for their own Vile Familiars quest.
complete|Vile Familiars|qid=1485|map=Durotar|mapid=1411|x=43.8|y=58.3|era=1|note=Collect 6 Vile Familiar Head from Vile Familiar: Vile Familiar Heads|race=Orc,Troll
turnin|Vile Familiars|qid=1485|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|note=Ruzan teaches you Summon Imp when you hand in the heads: summon it right away, it costs nothing and fights beside you. Then speak with Zureetha Fargaze a few steps away for a starter weapon. Ruzan: Summon Imp|race=Orc,Troll
accept|Vile Familiars|qid=1499|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|race=Orc,Troll
turnin|Vile Familiars|qid=1499|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1|race=Orc,Troll
level|2|race=Scourge|note=Your first letter (Tainted Scroll, from Shadow Priest Sarvis after The Mindless Ones) points you to Maximillion, the warlock trainer in Deathknell. Venya Marthand waits inside the building beside him and asks for three Rattlecage Skulls.
accept|Piercing the Veil|qid=1470|npc=Venya Marthand|map=Tirisfal Glades|mapid=1420|x=30.9|y=66.3|race=Scourge
level|3|race=Scourge|note=The Rattlecage Skeletons (level 2-3) stand around the old smithy buildings just north of Deathknell, often right against the walls. Four kills in five drop a skull, so plan on about five; twenty of them spawn there and each comes back after five minutes.
complete|Piercing the Veil|qid=1470|map=Tirisfal Glades|mapid=1420|x=33|y=63|era=1|note=Collect 3 Rattlecage Skull from Rattlecage Skeleton: Rattlecage Skulls|race=Scourge
turnin|Piercing the Veil|qid=1470|npc=Venya Marthand|map=Tirisfal Glades|mapid=1420|x=30.9|y=66.3|note=Venya Marthand teaches you Summon Imp when you hand in the skulls: summon it right away, it costs nothing and fights beside you. Venya Marthand: Summon Imp|race=Scourge
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_IMPSYS_REQUEST|title=An Imp's Request|bracket=50-60|faction=Both|levels=50-54|zone=Felwood|confidence=external|source=polestar|classes=WARLOCK
level|51|race=Human|note=At 50 Demisette Cloyce in the Slaughtered Lamb, in the Mage Quarter, sends you to Impsy in Felwood with a piece of Felcloth.
accept|An Imp's Request|qid=8419|npc=Demisette Cloyce|map=Stormwind|mapid=1453|x=39.3|y=84.9|race=Human
level|51|race=Gnome|note=At 50 Briarthorn in Ironforge sends you to Impsy in Felwood with a piece of Felcloth.
accept|An Imp's Request|qid=8419|npc=Briarthorn|map=Ironforge|mapid=1455|x=50.3|y=5.9|race=Gnome
level|51|race=Orc,Troll|note=At 50 Zevrost in the Cleft of Shadow sends you to Impsy in Felwood with a piece of Felcloth.
accept|An Imp's Request|qid=8419|npc=Zevrost|map=Orgrimmar|mapid=1454|x=48.2|y=45.7|race=Orc,Troll
level|51|race=Scourge|note=At 50 Kaal Soulreaper in the Magic Quarter sends you to Impsy in Felwood with a piece of Felcloth.
accept|An Imp's Request|qid=8419|npc=Kaal Soulreaper|map=Undercity|mapid=1458|x=86|y=15.7|race=Scourge
note|Collect Felcloth from Xavathras|map=Felwood|mapid=1448|x=32.2|y=67.1|era=1|note=One Felcloth: the Jadefire satyrs of Felwood drop it about one kill in fourteen, and so do the Legashi satyrs and the Felguard Sentries you hunt for Niby's essences. Quicker: buy one at the Auction House. You need it for the trainer's An Imp's Request or for Impsy's own Hot and Itchy, the same errand: whichever you hold.
turnin|An Imp's Request|qid=8419|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1|note=Impsy waits beside Niby the Almighty on a rise just north-east of Bloodvenom Post: coming north over the Bloodvenom Falls bridge, they stand off the road to the east, past a few oozes. Hand him the trainer's An Imp's Request with the cloth. Next he wants ten Rotting Wood and four Bloodvenom Essence.
level|51|note=Impsy waits beside Niby the Almighty on a rise just north-east of Bloodvenom Post: coming north over the Bloodvenom Falls bridge, they stand off the road to the east, past a few oozes. Take his own Hot and Itchy and hand him the cloth at once. Next he wants ten Rotting Wood and four Bloodvenom Essence.
accept|Hot and Itchy|qid=8420|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1|note=Impsy: Hot and Itchy
turnin|Hot and Itchy|qid=8420|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1
level|53|note=The Irontree treants (level 52) of Irontree Woods, in northern Felwood west of Talonbranch Glade, drop Rotting Wood one time in four; the big Withered Protector (55) often drops three at once but hits hard and dazes. The Tainted Oozes (51) around Impsy and along the Bloodvenom drop the essence one time in five.
accept|The Wrong Stuff|qid=8421|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1|note=Impsy: The Wrong Stuff
complete|The Wrong Stuff|qid=8421|map=Felwood|mapid=1448|x=48.5|y=29.8|era=1|note=Collect 10 Rotting Wood from Irontree Stomper; Collect 4 Bloodvenom Essence from Tainted Ooze
level|51|note=Impsy now wants six Voodoo Feathers from the Sunken Temple: a dungeon run.
turnin|The Wrong Stuff|qid=8421|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1
accept|Trolls of a Feather|qid=8422|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1
level|51|note=The Sunken Temple (Temple of Atal'Hakkar, level 50-56, a group of five) stands in the middle of the Pool of Tears: swim down into the temple and take the stairs to the entrance. The six troll guardians (level 51-52, elite) stand on the balconies around the central pit, each with adds; each drops his feather every time: Gasher and Zul'Lor the Amber, Hukku and Mijan the Blue, Zolo and Loro the Green. Not soloable at 52.
complete|Trolls of a Feather|qid=8422|map=Swamp of Sorrows|mapid=1435|x=69|y=54|era=1|note=Collect 2 Amber Voodoo Feather: Amber Voodoo Feathers: Gasher, Zul'Lor; Collect 2 Blue Voodoo Feather: Blue Voodoo Feathers: Hukku, Mijan; Collect 2 Green Voodoo Feather: Green Voodoo Feathers: Zolo, Loro
turnin|Trolls of a Feather|qid=8422|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1|note=Choose the Soul Harvester (staff), the Abyss Shard (off-hand) or the Robes of Servitude.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_INCUBUS_ALLIANCE|title=Succubus and Incubus (Alliance)|bracket=20-30|faction=Alliance|levels=20-25|zone=Stormwind City|confidence=external|source=polestar|classes=WARLOCK
level|20|race=Gnome|note=At 20 Lago Blackwrench, the warlock trainer in Ironforge's Forlorn Cavern, sends you to Gakin the Darkbinder in Stormwind. Take the Deeprun Tram.
accept|Gakin's Summons|qid=1717|npc=Lago Blackwrench|map=Ironforge|mapid=1455|x=47.8|y=9.7|race=Gnome
level|20|note=At 20 Gakin the Darkbinder, in the cellar of the Slaughtered Lamb in the Mage Quarter, sends you to Takar the Seer in the Barrens: a long trip for the Alliance. Take the boat from Menethil Harbor to Theramore and head west through Dustwallow Marsh, or the boat from Booty Bay to Ratchet.
turnin|Gakin's Summons|qid=1717|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.3|race=Gnome
accept|Devourer of Souls|qid=1716|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4
turnin|Devourer of Souls|qid=1716|npc=Takar the Seer|map=Barrens|mapid=1413|x=49.3|y=57|note=Takar the Seer camps at a tent with a campfire just north-east of Camp Taurajo, by a fork in the road: Horde ground, so come in from the east and keep clear of the Taurajo guards. Doan Karhan beside him starts the Orb of Soran'ruk. Takar offers both branches: take both.
accept|Heartswood|qid=1738|npc=Takar the Seer|map=Barrens|mapid=1413|x=49.3|y=57|note=the succubus
accept|What Is Love?|qid=65602|npc=Takar the Seer|map=Barrens|mapid=1413|x=49.3|y=57|note=the incubus
complete|Heartswood|qid=1738|map=Ashenvale|mapid=1440|x=31.3|y=31.5|era=1|note=Ordil'Aran lies in north-west Ashenvale, north of Astranaar along the road toward Darkshore. About twenty Dark Strand cultists hold the ruins around the great tree: keep to the outer wall, and click the Heartswood from as far away as it lets you. It is turned in to Gakin the Darkbinder, not to Takar. Collect Heartswood
complete|What Is Love?|qid=65602|note=The house stands alone in the trees of north-western Ashenvale, north-west of Ordil'Aran and well north of Maestra's Post: on the same trip as the Heartswood. The Unlit Torch from the table outside lights at a campfire (a Basic Campfire of your own, or Talen's fire on Zoram Strand), and the Burning Torch burns out after five minutes, so a fire of your own beside the house is quickest. On the archaeologist's cart outside, the lit torch draws the figure in the house away from the figurine upstairs. Use Unlit Torch; Use Burning Torch; Collect Wooden Figurine: Wooden Figurine, upstairs|map=Ashenvale|mapid=1440|x=26.6|y=22|era=1
turnin|Heartswood|qid=1738|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.3|note=Back to Gakin the Darkbinder with the Heartswood. He hands you the Heartswood Core: take the stairs behind him down to the crypt; part way along the lowest corridor a side stair on the left leads to the room with the purple circle. Stand on it and use the core. Summon your voidwalker first and keep the succubus (level 20, not elite) on the circle, or the guards may kill her and the kill does not count. If she wins, use the core again; keep it, Gakin the Darkbinder takes it back.
accept|The Binding|qid=1739|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4
note|Use Heartswood Core: Heartswood Core, on the circle in the crypt|map=Stormwind|mapid=1453|x=39.1|y=84.4
complete|The Binding|qid=1739|map=Stormwind|mapid=1453|x=39.1|y=84.4|note=Kill Summoned Succubus
turnin|The Binding|qid=1739|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Gakin the Darkbinder: Summon Succubus
turnin|What Is Love?|qid=65602|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=The incubus is level 20 and not elite, but it can charm you. Gakin the Darkbinder takes the figurine back afterward.
accept|The Binding|qid=65603|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1
complete|The Binding|qid=65603|map=Stormwind|mapid=1453|x=39.1|y=84.4|note=Use Wooden Figurine; Kill Summoned Incubus: Summoned Incubus, at the circle in the crypt
turnin|The Binding|qid=65603|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Gakin the Darkbinder: Summon Incubus
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_INCUBUS_HORDE|title=Succubus and Incubus (Horde)|bracket=20-30|faction=Horde|levels=20-28|zone=Orgrimmar|confidence=external|source=polestar|classes=WARLOCK
level|20|note=At 20 Gan'rul Bloodeye, in the Cleft of Shadow under the Valley of Strength, sends you to Cazul a few steps away. Two trainers start these demons, Gan'rul Bloodeye here and Carendin Halgar in the Undercity, and you can take only one; this guide follows whichever Devourer of Souls you took. Cazul offers both of Orgrimmar's branches: take both.
accept|Devourer of Souls|qid=1507|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.5
turnin|Devourer of Souls|qid=1507|npc=Cazul|map=Orgrimmar|mapid=1454|x=47.4|y=46.6
accept|Blind Cazul|qid=1508|npc=Cazul|map=Orgrimmar|mapid=1454|x=47.4|y=46.6|note=the succubus
accept|Love Hurts|qid=65601|npc=Cazul|map=Orgrimmar|mapid=1454|x=47.4|y=46.6|note=the incubus
turnin|Blind Cazul|qid=1508|npc=Zankaja|map=Orgrimmar|mapid=1454|x=37.1|y=59.4|note=Zankaja lives in a hut up on the cliffs on the west side of the city, above the Valley of Strength: climb the wind rider tower, cross the bridge at its top to the west and turn right off it. She sends you to the Crossroads.
accept|News of Dogran|qid=1509|npc=Zankaja|map=Orgrimmar|mapid=1454|x=37.1|y=59.4
level|26|note=Magar keeps Magar's Cloth Goods on the main street east of the Cleft of Shadow. He asks you to look for his mate Krilge in Ashenvale.
turnin|Love Hurts|qid=65601|npc=Magar|map=Orgrimmar|mapid=1454|x=63.3|y=50
accept|Wish You Were Here|qid=65610|npc=Magar|map=Orgrimmar|mapid=1454|x=63.3|y=50
turnin|News of Dogran|qid=1509|npc=Gazrog|map=Barrens|mapid=1413|x=51.9|y=30.3|note=Gazrog waits in front of the inn at the Crossroads. He sends you on to Ken'zigla at Malaka'jin, in Stonetalon Mountains.
accept|News of Dogran|qid=1510|npc=Gazrog|map=Barrens|mapid=1413|x=51.9|y=30.3
turnin|News of Dogran|qid=1510|npc=Ken'zigla|map=Stonetalon Mountains|mapid=1442|x=73.2|y=95.1|note=Take the road west from the Crossroads into Stonetalon Mountains and, just past the border, the faint trail up to the left (south): Malaka'jin cannot be reached from the main road. Ken'zigla hands you her draught for Grunt Logmar. Ken'zigla, Malaka'jin
accept|Ken'zigla's Draught|qid=1511|npc=Ken'zigla|map=Stonetalon Mountains|mapid=1442|x=73.2|y=95.1
turnin|Ken'zigla's Draught|qid=1511|npc=Grunt Logmar|map=Barrens|mapid=1413|x=44.6|y=59.2|note=Grunt Logmar stands at Camp Taurajo, south down the road from the Crossroads. He sends you north to the quilboar camp where Dogran is held: the camp with two huts side by side, north-west of a decoy camp whose huts stand apart. A rare level 22 elite quilboar sometimes guards the huts: send your voidwalker in, sacrifice it if you must, and talk to Dogran. He gives you a pendant for Gan'rul Bloodeye. Keep it. Grunt Logmar, Camp Taurajo
accept|Dogran's Captivity|qid=1515|npc=Grunt Logmar|map=Barrens|mapid=1413|x=44.6|y=59.2
turnin|Dogran's Captivity|qid=1515|npc=Grunt Dogran|map=Barrens|mapid=1413|x=43.3|y=47.9
accept|Love's Gift|qid=1512|npc=Grunt Dogran|map=Barrens|mapid=1413|x=43.3|y=47.9
turnin|Love's Gift|qid=1512|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.5|note=Back to Gan'rul Bloodeye with the pendant. He hands you Dogran's Pendant: take it across the Cleft of Shadow to Neeru Fireblade's tent, stand on the purple circle and use it. Summon your voidwalker first and let it tank: the succubus (level 20, not elite) charms and lashes; keep your damage over time on her. If she wins, use the pendant again. Keep the pendant: Gan'rul Bloodeye takes it back.
accept|The Binding|qid=1513|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3
note|Use Dogran's Pendant: Dogran's Pendant, on the circle in Neeru's tent|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1
complete|The Binding|qid=1513|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1|note=Kill Summoned Succubus
turnin|The Binding|qid=1513|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|note=Gan'rul Bloodeye: Summon Succubus
level|27|note=Fallen Sky Lake lies in southern Ashenvale, south-west of Splintertree Post. The Shadethicket Stone Movers and Bark Rippers (level 25-27) around the lake drop the Withered Scarf about one time in twenty, and the lone Shadethicket Oracle (30) can drop it too: plan on a good number of kills, so the guide waits for level 27 first (Forever made this quest level 27); with the succubus already bound you can leave it for your 20s leveling in Ashenvale. They respawn in five minutes.
complete|Wish You Were Here|qid=65610|map=Ashenvale|mapid=1440|x=72.4|y=68.1|era=1|note=Collect Withered Scarf from Shadethicket Stone Mover
turnin|Wish You Were Here|qid=65610|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.5|note=The incubus is level 20 and not elite. Gan'rul Bloodeye takes the scarf back afterward.
accept|The Binding|qid=65604|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3
complete|The Binding|qid=65604|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1|note=Use Withered Scarf; Kill Summoned Incubus: Summoned Incubus, at the circle in Neeru's tent
turnin|The Binding|qid=65604|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|note=Gan'rul Bloodeye: Summon Incubus
level|20|note=The Undercity's version, for warlocks who took Carendin Halgar's Devourer of Souls instead of Gan'rul Bloodeye's. At 20 Carendin Halgar, in the Magic Quarter, sends you to Godrick Farsan close by. Godrick Farsan shows you an image of each quarry and offers both branches: take both.
accept|Devourer of Souls|qid=1472|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26
turnin|Devourer of Souls|qid=1472|npc=Godrick Farsan|map=Undercity|mapid=1458|x=84.9|y=15
accept|Hearts of the Pure|qid=1476|npc=Godrick Farsan|map=Undercity|mapid=1458|x=84.9|y=15|note=the succubus
accept|Hearts of the Lovers|qid=65593|npc=Godrick Farsan|map=Undercity|mapid=1458|x=84.9|y=15|note=the incubus
level|22|note=Avelina Lilly (level 22) works as a tailor for the Dalaran wizards at Ambermill, in eastern Silverpine: the wizards around her are hostile. Dalin Forgewright (level 20, not elite) patrols near the Greymane Wall in the far south. Both are Alliance-friendly humans: attacking them can flag you for PvP. Each drops her or his heart.
complete|Hearts of the Lovers|qid=65593|map=Silverpine Forest|mapid=1421|x=62.5|y=64.9|era=1|note=Collect Avelina's Heart from Avelina Lilly
complete|Hearts of the Pure|qid=1476|map=Silverpine Forest|mapid=1421|x=45.6|y=84.9|era=1|note=Collect Dalin's Heart from Dalin Forgewright
level|22|note=Corma Villard (level 22, not elite; Comar in older records) wanders the north of the Wetlands just past the Thandol Span, to the right as you come off the bridge. From the Undercity head through Hillsbrad and Arathi Highlands, where the mobs are 30 and up. Attacking her flags you for PvP.
complete|Hearts of the Pure|qid=1476|map=Wetlands|mapid=1437|x=49.9|y=12.6|era=1|note=Collect Corma's Heart from Comar Villard
turnin|Hearts of the Pure|qid=1476|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26|note=Back to Carendin Halgar with Dalin's and Corma's hearts. He hands you the Pure Hearts: go down to the summoning circle below him, stand on it and use them. Summon your voidwalker first and keep the fight on the circle, or the guards may kill her and the kill does not count. If she wins, use the hearts again; keep them, Carendin Halgar takes them back.
accept|The Binding|qid=1474|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26.2
note|Use Pure Hearts: Pure Hearts, on the circle below Carendin Halgar|map=Undercity|mapid=1458|x=86.6|y=27.1|era=1
complete|The Binding|qid=1474|map=Undercity|mapid=1458|x=86.6|y=27.1|era=1|note=Kill Summoned Succubus
turnin|The Binding|qid=1474|npc=Carendin Halgar|map=Undercity|mapid=1458|x=85.2|y=26.1|note=Carendin Halgar: Summon Succubus
level|22|note=Isaac Pearson (level 22) works in Ratchet, on the Barrens coast, at one of two spots in town: take the zeppelin to Durotar and head south, or fly from Orgrimmar. He is an Alliance-friendly human: attacking him can flag you for PvP.
complete|Hearts of the Lovers|qid=65593|map=Barrens|mapid=1413|x=62|y=38.3|era=1|note=Collect Isaac's Heart from Isaac Pearson
turnin|Hearts of the Lovers|qid=65593|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26|note=The incubus is level 20 and not elite, but it can charm you. Carendin Halgar takes the hearts back at turn-in.
accept|The Binding|qid=65597|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26.2
complete|The Binding|qid=65597|map=Undercity|mapid=1458|x=86.6|y=27.1|era=1|note=Use Lovers' Hearts; Kill Summoned Incubus: Summoned Incubus, at the circle below Carendin Halgar
turnin|The Binding|qid=65597|npc=Carendin Halgar|map=Undercity|mapid=1458|x=85.2|y=26.1|note=Carendin Halgar: Summon Incubus
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_ORB_OF_ORAHIL|title=Orb of Orahil|bracket=30-40|faction=Both|levels=35-40|zone=The Barrens|confidence=external|source=polestar|classes=WARLOCK
level|35|race=Human|note=At 35 Demisette Cloyce in the Slaughtered Lamb, in the Mage Quarter, sends you to Menara Voidrender in Ratchet.
accept|Knowledge of the Orb of Orahil|qid=4968|npc=Demisette Cloyce|map=Stormwind|mapid=1453|x=39.3|y=84.9|race=Human
level|35|race=Gnome|note=At 35 Briarthorn in Ironforge sends you to Menara Voidrender in Ratchet.
accept|Knowledge of the Orb of Orahil|qid=4965|npc=Briarthorn|map=Ironforge|mapid=1455|x=50.3|y=5.9|race=Gnome
level|35|race=Orc,Troll|note=At 35 Zevrost in the Cleft of Shadow sends you to Menara Voidrender in Ratchet.
accept|Knowledge of the Orb of Orahil|qid=4967|npc=Zevrost|map=Orgrimmar|mapid=1454|x=48.2|y=45.7|race=Orc,Troll
level|35|race=Scourge|note=At 35 Kaal Soulreaper in the Magic Quarter sends you to Menara Voidrender in Ratchet. The zeppelin from Tirisfal Glades flies to Durotar.
accept|Knowledge of the Orb of Orahil|qid=4969|npc=Kaal Soulreaper|map=Undercity|mapid=1458|x=86|y=15.7|race=Scourge
level|39|note=Menara Voidrender and her two acolytes stand in Strahad Farsan's tower on the hill above Ratchet.
turnin|Knowledge of the Orb of Orahil|qid=4968|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|race=Human
turnin|Knowledge of the Orb of Orahil|qid=4965|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|race=Gnome
turnin|Knowledge of the Orb of Orahil|qid=4967|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|race=Orc,Troll
turnin|Knowledge of the Orb of Orahil|qid=4969|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|race=Scourge
accept|Fragments of the Orb of Orahil|qid=1799|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
level|39|note=Pick one acolyte: you can take only one of their quests. Acolyte Wytula's felhound path ends with the Orb or Staff of Dar'Orahil, the shadow versions; Acolyte Magaz's infernal path with the Orb or Staff of Noh'Orahil, much the same items on the fire side. Most warlocks lean on shadow, but compare the four in their tooltips first. The guide follows the one you take. Keep the ruby or the emerald: it is handed back.
accept|Shard of a Felhound|qid=4962|npc=Acolyte Wytula|map=Barrens|mapid=1413|x=62.6|y=35.3|note=Acolyte Wytula: she gives you the Felhas Ruby
accept|Shard of an Infernal|qid=4963|npc=Acolyte Magaz|map=Barrens|mapid=1413|x=62.6|y=35.2|note=Acolyte Magaz: he gives you the Infus Emerald
level|40|note=Burning Blade Summoners (38-39, warlocks with imps) always drop the Infernal Orb. The gems do no damage, so the demon has to die while the channel runs. The ruby works on felhounds: Mana Eaters (37-38) in the north, Mage Hunters (38) and Ley Hunters (39) further south. The emerald works on Lesser Infernals (36-37, fire-resistant).
complete|Fragments of the Orb of Orahil|qid=1799|map=Desolace|mapid=1443|x=66.5|y=77.9|era=1|note=Collect Infernal Orb from Burning Blade Summoner: Infernal Orb, from the Burning Blade Summoners
complete|Shard of a Felhound|qid=4962|map=Desolace|mapid=1443|x=52.9|y=68.1|era=1|note=Use Felhas Ruby; Collect Imprisoned Felhound Spirit from Mana Eater: Imprisoned Felhound Spirit, from a Mana Eater, Mage Hunter or Ley Hunter
complete|Shard of an Infernal|qid=4963|map=Desolace|mapid=1443|x=54.3|y=71.1|era=1|note=Use Infus Emerald; Collect Imprisoned Infernal Spirit from Lesser Infernal: Imprisoned Infernal Spirit, from a Lesser Infernal
turnin|Shard of a Felhound|qid=4962|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5|note=Back to Menara Voidrender in the tower above Ratchet with the spirit and the gem first: her orb follows from it.
turnin|Shard of an Infernal|qid=4963|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
turnin|Fragments of the Orb of Orahil|qid=1799|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.9|y=57.1|note=Tabetha lives at her farm in the middle of Dustwallow Marsh, south of the road from the Barrens and south-west of Theramore; a spirit healer stands beside it. Deadmire, a level 45 crocolisk, patrols the creeks just north-east. Hand in the orb now; Cleansing waits for level 40. Before you accept it, clear the spiders and crocolisks around her paddock. Accepting starts a 3-minute timer: she walks to the paddock and lets the Demon of the Orb out. It is elite (level 40): grouping up is encouraged; a warlock of about 40 can solo it with Fear or Banish and damage over time, a level 38 one brings a friend. The timer keeps running after the kill, so hand in at once. If time runs out, abandon the quest and take it from Tabetha again.
level|40
accept|Cleansing of the Orb of Orahil|qid=4961|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
complete|Cleansing of the Orb of Orahil|qid=4961|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57|era=1|note=Kill Demon of the Orb
turnin|Cleansing of the Orb of Orahil|qid=4961|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
accept|Returning the Cleansed Orb|qid=4976|npc=Tabetha|map=Dustwallow Marsh|mapid=1445|x=45.8|y=57.1
level|40|note=Back to Menara Voidrender in the tower above Ratchet with the cleansed orb. On the felhound path, accept her last quest and wait beside her while she completes the Orb of Dar'Orahil (do not attack her: the quest log calls it a kill), then speak to her again and pick the off-hand orb or the staff.
turnin|Returning the Cleansed Orb|qid=4976|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
accept|The Completed Orb of Dar'Orahil|qid=4964|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
complete|The Completed Orb of Dar'Orahil|qid=4964|map=Barrens|mapid=1413|x=62.5|y=35.4|era=1|note=Menara Voidrender: Wait beside Menara Voidrender while she makes the orb
turnin|The Completed Orb of Dar'Orahil|qid=4964|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
level|40|note=On the infernal path, accept her last quest and wait beside Menara Voidrender while she completes the Orb of Noh'Orahil, then speak to her again and pick the off-hand orb or the staff.
accept|The Completed Orb of Noh'Orahil|qid=4975|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
complete|The Completed Orb of Noh'Orahil|qid=4975|map=Barrens|mapid=1413|x=62.5|y=35.4|era=1|note=Menara Voidrender: Wait beside Menara Voidrender while she makes the orb
turnin|The Completed Orb of Noh'Orahil|qid=4975|npc=Menara Voidrender|map=Barrens|mapid=1413|x=62.5|y=35.5
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_ORB_OF_SORANRUK|title=Orb of Soran'ruk|bracket=20-30|faction=Both|levels=22-30|zone=The Barrens|confidence=external|source=polestar|classes=WARLOCK
level|24|note=Doan Karhan camps beside Takar the Seer, at a tent just north-east of Camp Taurajo in the southern Barrens. Alliance warlocks reach him from Ratchet or Theramore; Horde ones head south from the Crossroads. He wants fragments from two dungeons: take the quest before your Blackfathom Deeps and Shadowfang Keep runs.
accept|The Orb of Soran'ruk|qid=1740|npc=Doan Karhan|map=Barrens|mapid=1413|x=49.3|y=57.2
level|25|note=Blackfathom Deeps (level 24-32, a group of five) opens in the ruins on the north-west coast of Ashenvale, under the water at Zoram Strand. The Twilight Acolytes (level 24-25, elite, healers) stand in the last halls, around Twilight Lord Kelris and the altar before Aku'mai; each one drops a fragment, but only three spawn in a run and they do not come back for two hours, so one run covers one warlock: kill them first, before they heal the rest.
complete|The Orb of Soran'ruk|qid=1740|map=Ashenvale|mapid=1440|x=14.5|y=14.2|note=Collect 3 Soran'ruk Fragment: Soran'ruk Fragments, from the Twilight Acolytes inside
level|25|note=Shadowfang Keep (level 22-30, a group of five) stands on the hill south of the Sepulcher. Free the prisoner in the cells right of the entrance and he opens the way into the courtyard. The Shadowfang Darksouls (level 20-21, elite) are not in the courtyard: they walk the halls past it, up the ramp that curves left and in the building after. About twelve stand in a run and one in five drops the Large Fragment, so clear every Darksoul and run it again if it does not drop.
complete|The Orb of Soran'ruk|qid=1740|map=Silverpine Forest|mapid=1421|x=44.8|y=67.8|note=Collect Large Soran'ruk Fragment: Large Soran'ruk Fragment, from the Shadowfang Darksouls inside
turnin|The Orb of Soran'ruk|qid=1740|npc=Doan Karhan|map=Barrens|mapid=1413|x=49.3|y=57.2|note=Choose the off-hand Orb of Soran'ruk or the two-handed Staff of Soran'ruk.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_SHARD_OF_THE_GREEN_FLAME|title=Shard of the Green Flame|bracket=50-60|faction=Both|levels=50-56|zone=Felwood|confidence=external|source=polestar|classes=WARLOCK
level|54|note=At 50 Niby the Almighty and his imp Impsy wait on a rise in central Felwood just north-east of Bloodvenom Post: coming north over the Bloodvenom Falls bridge, they stand off the road to the east, past a few oozes. Niby the Almighty sends you to Impsy, beside him, who wants three Flawless Fel Essences from three places.
accept|What Niby Commands|qid=7601|npc=Niby the Almighty|map=Felwood|mapid=1448|x=41.5|y=45.1
turnin|What Niby Commands|qid=7601|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1
accept|Flawless Fel Essence|qid=7602|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1
level|54|note=The Legashi satyrs (level 51-53) hold the Legash Encampment on Azshara's northern coast. Every kind drops the essence three times in four; the satyrs burn mana and the Hellcallers rain fire, so pull them singly.
complete|Flawless Fel Essence|qid=7602|map=Azshara|mapid=1447|x=61.4|y=20.9|era=1|note=Collect Flawless Fel Essence (Azshara) from Legashi Satyr
level|54|note=Jaedenar lies just south of Bloodvenom Post, west of the road. The guide waits for level 54 first: its Legionnaires are 55. Of its two caves, Shadow Hold is the northern one, further up the hill; the other has no Legionnaires. Shadow Hold's tunnels run north under the hills, and the Jaedenar Legionnaires (level 55) stand in its deeper halls, from the first ramps on toward Lord Banehollow's chamber; they Uppercut anyone in melee. Three kills in four give the essence, but only about eleven spawn: clear your way in and wait out a five-minute respawn if you must. The cultists of Jaedenar and Shadow Hold are all hostile.
complete|Flawless Fel Essence|qid=7602|map=Felwood|mapid=1448|x=37.6|y=50.2|era=1|note=Collect Flawless Fel Essence (Jaedenar) from Jaedenar Legionnaire
level|55|note=The Felguard Sentries (level 54) walk around the The Dark Portal in the south of the Blasted Lands, each with a felhunter. Leave the level 57 Servants of Razelikh alone: they cannot be killed without their own quest.
complete|Flawless Fel Essence|qid=7602|map=Blasted Lands|mapid=1419|x=58.5|y=51.2|era=1|note=Collect Flawless Fel Essence (Dark Portal) from Felguard Sentry
level|54|note=Back to Impsy. He hands you the Fel Fire: keep it, it wakes the infernal Kroshius.
turnin|Flawless Fel Essence|qid=7602|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1
accept|Kroshius' Infernal Core|qid=7603|npc=Impsy|map=Felwood|mapid=1448|x=41.4|y=45|era=1
level|54|note=Kroshius' remains lie in Shatter Scar Vale, the burnt crater north of Niby the Almighty: follow the road north from his camp; the remains lie a little east of it. Use the Fel Fire beside them and wait for him to rise. Kroshius is elite (level 55): grouping up is encouraged; a warlock of 55 or more can solo him with Fear and damage over time, or with Enslave Demon, but fire spells do nothing to him and he knocks you back. If you die he heals to full; he rises again three minutes after he dies. An elite infernal patrols the pool south of the remains: pull Kroshius away from it. He always drops his core. Lost the Fel Fire? Abandon the quest and take it again from Impsy.
note|Use Fel Fire: Fel Fire, at Kroshius' Remains|map=Felwood|mapid=1448|x=45.7|y=34.8|era=1
complete|Kroshius' Infernal Core|qid=7603|map=Felwood|mapid=1448|x=45.7|y=34.8|era=1|note=Kill Kroshius; Collect Kroshius' Infernal Core from Kroshius
turnin|Kroshius' Infernal Core|qid=7603|npc=Niby the Almighty|map=Felwood|mapid=1448|x=41.6|y=45|note=Niby the Almighty: Shard of the Green Flame
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_TOME_OF_SACRIFICE|title=Tome of Sacrifice|bracket=60|faction=Both|levels=60-60|zone=Blasted Lands|confidence=external|source=polestar|classes=WARLOCK
level|60|note=At 60 Daio the Decrepit waits in the Tainted Scar, the demon-filled hollow in the west of the Blasted Lands. The Scar is full of hard-hitting elites: Soulstone yourself first, then keep to the right-hand wall going in, or ride through mounted. Daio the Decrepit gives you two errands at once.
accept|The Prison's Bindings|qid=7581|npc=Daio the Decrepit|map=Blasted Lands|mapid=1419|x=34.1|y=50.1|era=1
accept|The Prison's Casing|qid=7582|npc=Daio the Decrepit|map=Blasted Lands|mapid=1419|x=34.1|y=50.1|era=1
complete|The Prison's Bindings|qid=7581|map=Feralas|mapid=1444|x=59.2|y=45.1|era=1|note=The Wildspawn satyrs (level 55-57, elite) fill the Warpwood Quarter, Dire Maul's eastern wing: bring a group of five. Four in five drop a blood, but they do not come back for two hours and one full clear may come up short of fifteen; reset and run it again. The back door at Lariss Pavilion needs the Crescent Key, which drops inside this wing; until someone has it, go in by Dire Maul's main gate in central Feralas. Collect 15 Satyr Blood: Satyr Blood, from the Wildspawn inside
complete|The Prison's Casing|qid=7582|map=Winterspring|mapid=1452|x=58.3|y=82.2|era=1|note=The Hederine demons (level 57-60, elite) hold Darkwhisper Gorge in the far south of Winterspring: grouping up is encouraged. Two Slayers guard the gorge past the bridge; the western tunnel leads to more Initiates, the easiest of them (watch for their Dominate Mind). A warlock can solo them one at a time with Fear or Banish and damage over time, but slowly. Any of them can drop the Tears, four kills in five. Collect 5 Tears of the Hederine from Hederine Initiate
turnin|The Prison's Bindings|qid=7581|npc=Daio the Decrepit|map=Blasted Lands|mapid=1419|x=34.1|y=50.1|era=1|note=Hand both in to Daio the Decrepit and take the Glowing Crystal Prison. Find a Doomguard Commander (level 61, elite) standing alone in the Tainted Scar, open from about 30 yards with your voidwalker on him, and channel the prison on him for about 20 seconds: he attacks you to break free, and his War Stomp can interrupt the channel, so sacrifice the voidwalker for its shield if you must. Grouping up is encouraged: a second player to tank makes it easy. When the channel finishes he becomes the Imprisoned Doomguard: click it. If the channel breaks, kill him or run, and try another.
turnin|The Prison's Casing|qid=7582|npc=Daio the Decrepit|map=Blasted Lands|mapid=1419|x=34.1|y=50.1|era=1
accept|Suppression|qid=7583|npc=Daio the Decrepit|map=Blasted Lands|mapid=1419|x=34.1|y=50.1|era=1
complete|Suppression|qid=7583|map=Blasted Lands|mapid=1419|x=34.5|y=63.7|era=1|note=Use Glowing Crystal Prison: Glowing Crystal Prison, on a Doomguard Commander; Collect Imprisoned Doomguard: Imprisoned Doomguard, click it
turnin|Suppression|qid=7583|npc=Daio the Decrepit|map=Blasted Lands|mapid=1419|x=34.1|y=50.1|era=1|note=Daio the Decrepit: Tome of Sacrifice
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_VOIDWALKER_ALLIANCE|title=Voidwalker (Alliance)|bracket=10-20|faction=Alliance|levels=10-12|zone=Elwynn Forest|confidence=external|source=polestar|classes=WARLOCK
level|10|race=Human|note=At 10 Remen Marcot, in the cellar of the Lion's Pride Inn in Goldshire (the stairs down are in the back room past the butcher's table), sends you to Gakin the Darkbinder in Stormwind.
accept|Gakin's Summons|qid=1685|npc=Remen Marcot|map=Elwynn Forest|mapid=1429|x=44.4|y=66.1|note=Remen Marcot, Lion's Pride Inn cellar|race=Human
level|10|race=Gnome|note=At 10 Lago Blackwrench, the warlock trainer in Ironforge's Forlorn Cavern, sends you to Gakin the Darkbinder in Stormwind. Take the Deeprun Tram from Tinker Town. If Lago Blackwrench does not offer it, go to Gakin the Darkbinder anyway: he still gives you the next quest.
accept|The Slaughtered Lamb|qid=1715|npc=Lago Blackwrench|map=Ironforge|mapid=1455|x=47.8|y=9.7|note=Lago Blackwrench, Forlorn Cavern|race=Gnome
turnin|Gakin's Summons|qid=1685|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.3|race=Human|note=The Slaughtered Lamb is the tavern in the Mage Quarter; Gakin the Darkbinder is in its cellar, down the stairs inside.
turnin|The Slaughtered Lamb|qid=1715|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4|race=Gnome
accept|Surena Caledon|qid=1688|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4
complete|Surena Caledon|qid=1688|map=Elwynn Forest|mapid=1429|x=71|y=80.8|era=1|note=Surena Caledon (level 9) is inside the farmhouse at the Brackwell Pumpkin Patch, south-east Elwynn near the Redridge road. Morgan the Collector (level 10) and a warrior stand with her and join the fight; Morgan gouges and goes for your imp, so keep him Feared. Put your damage over time on Surena Caledon first, Fear the others, and loot her choker before you finish them: it stays yours even if you die after. She throws fireballs from range and is back three minutes after she dies. Have the quest before you kill her, or the choker does not drop. Collect Surena's Choker from Surena Caledon
turnin|Surena Caledon|qid=1688|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.3|note=Back to Gakin the Darkbinder. He hands you the Bloodstone Choker. The circle is hard to find: take the stairs behind Gakin the Darkbinder down; part way along the lowest corridor a side stair on the left leads into a room with a glowing purple circle in the middle. Stand on it and use the choker. The voidwalker (level 10, not elite) gets dangerous below 30% health: Curse of Agony, Corruption and Immolate with your imp on it, Fear when it gets close. If it beats you, use the choker again. Keep the choker: Gakin the Darkbinder takes it back.
accept|The Binding|qid=1689|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4
note|Use Bloodstone Choker: Bloodstone Choker, on the circle in the crypt|map=Stormwind|mapid=1453|x=39.1|y=84.4
complete|The Binding|qid=1689|map=Stormwind|mapid=1453|x=39.1|y=84.4|note=Kill Summoned Voidwalker
turnin|The Binding|qid=1689|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Gakin the Darkbinder: Summon Voidwalker
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARLOCK_VOIDWALKER_HORDE|title=Voidwalker (Horde)|bracket=10-20|faction=Horde|levels=10-12|zone=Durotar|confidence=external|source=polestar|classes=WARLOCK
level|10|race=Orc,Troll|note=At 10 Ophek sends you to Gan'rul Bloodeye. He stands outside at the back of Razor Hill's barracks, the big building on the east side of town (not the inn), a few steps from Dhugru Gorelust, the warlock trainer. Gan'rul Bloodeye stands with the senior warlocks in the Cleft of Shadow, the cavern under Orgrimmar's Valley of Strength. An Orc or Troll leveling in Tirisfal Glades can take the Undercity version from Ageron Kargal in Brill instead (the Undercity steps below): you can do only one of the two.
accept|Gan'rul's Summons|qid=1506|npc=Ophek|map=Durotar|mapid=1411|x=54.4|y=41.3|era=1|race=Orc,Troll
turnin|Gan'rul's Summons|qid=1506|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.5|note=Gan'rul Bloodeye, Cleft of Shadow|race=Orc,Troll
accept|Creature of the Void|qid=1501|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3|race=Orc,Troll
level|11|race=Orc,Troll|note=Skull Rock is the cave in the cliffs just east of Orgrimmar's gate. Inside, take the right-hand ramp up and follow it to the top: the Burning Blade Stash sits on that upper ledge, which cannot be reached from the lower floor. The cave is packed with Burning Blade Apprentices and Fanatics (level 9-11, many with voidwalkers) that respawn quickly, and Gazz'uz, a level 14 Burning Blade warlock, stands near the stash. Old notes call him elite; Forever's data lists him as normal. At 10 it is hard alone: pull one pack at a time and Fear the extra, wait for 11, or go with a friend. The stash always holds the tablet.
complete|Creature of the Void|qid=1501|map=Durotar|mapid=1411|x=51.6|y=9.7|era=1|note=Collect Tablet of Verga from Burning Blade Stash: Tablet of Verga, in the Burning Blade Stash|race=Orc,Troll
turnin|Creature of the Void|qid=1501|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.5|race=Orc,Troll|note=Back to Gan'rul Bloodeye. He hands you the Glyphs of Summoning: take them across the Cleft of Shadow to Neeru Fireblade's tent, stand on the purple circle on its floor and use them. The voidwalker (level 10, not elite) hits hard at 30% health and leaves after three minutes, so start at once: Curse of Agony, Corruption and Immolate, send your imp in, and Fear it when you need a breather. If it beats you or leaves, the glyphs are not used up: use them again on the circle. Keep the glyphs: Gan'rul Bloodeye takes them back.
accept|The Binding|qid=1504|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3|race=Orc,Troll
note|Use Glyphs of Summoning: Glyphs of Summoning, on the circle in Neeru's tent|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1|race=Orc,Troll
complete|The Binding|qid=1504|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1|note=Kill Summoned Voidwalker|race=Orc,Troll
turnin|The Binding|qid=1504|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|note=Gan'rul Bloodeye: Summon Voidwalker|race=Orc,Troll
level|10|race=Orc,Troll,Scourge|note=At 10 Ageron Kargal, upstairs in the Gallows' End Tavern in Brill, sends you to Carendin Halgar: the version for the Undead, and for Orcs and Trolls who level in Tirisfal Glades instead of taking Gan'rul Bloodeye's. Carendin Halgar stands in the Undercity's Magic Quarter, by the Temple of the Damned.
accept|Halgar's Summons|qid=1478|npc=Ageron Kargal|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.7|note=Ageron Kargal, upstairs in the Brill inn|race=Orc,Troll,Scourge
turnin|Halgar's Summons|qid=1478|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26|note=Carendin Halgar, Magic Quarter|race=Orc,Troll,Scourge
accept|Creature of the Void|qid=1473|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26.2|race=Orc,Troll,Scourge
complete|Creature of the Void|qid=1473|map=Tirisfal Glades|mapid=1420|x=51.1|y=67.6|era=1|note=The Scarlet tower stands in the fields west of the Undercity's ruins (not the tower near Deathknell). The grimoire is in the small chest on the ground floor, under the stairs; ignore the chest upstairs. Captain Perrine (level 9) and a Scarlet Zealot guard it: kill them, or Fear the zealot while you deal with Perrine. Scarlet Missionaries and Zealots (level 7-9) walk the fields around the tower. The chest is back three seconds after anyone opens it. Collect Egalin's Grimoire from Perrine's Chest: Egalin's Grimoire, in Perrine's Chest|race=Orc,Troll,Scourge
turnin|Creature of the Void|qid=1473|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26|race=Orc,Troll,Scourge|note=Back to Carendin Halgar. He hands you the Runes of Summoning: go down the stairs from him to the summoning circle and use them while standing on it. Fight the voidwalker (level 10, not elite) on the circle: if it wanders off, the city guards may kill it and the kill does not count. Curse of Agony, Corruption and Immolate with your imp tanking bring it down; it hits harder below 30%. If you lose, use the runes again. Keep the runes: Carendin Halgar takes them back.
accept|The Binding|qid=1471|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.9|y=26.2|race=Orc,Troll,Scourge
note|Use Runes of Summoning: Runes of Summoning, on the circle below Carendin Halgar|map=Undercity|mapid=1458|x=86.6|y=27.1|era=1|race=Orc,Troll,Scourge
complete|The Binding|qid=1471|map=Undercity|mapid=1458|x=86.6|y=27.1|era=1|note=Kill Summoned Voidwalker|race=Orc,Troll,Scourge
turnin|The Binding|qid=1471|npc=Carendin Halgar|map=Undercity|mapid=1458|x=85.2|y=26.1|note=Carendin Halgar: Summon Voidwalker|race=Orc,Troll,Scourge
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_COLLECTIBLES_MOUNTS_NEUTRAL_WARLOCK_DREADSTEED|title=Warlock Dreadsteed|bracket=60|faction=Both|levels=60-60|zone=Burning Steppes|confidence=external|source=polestar|classes=WARLOCK
level|60|race=Human|note=At 60 Spackle Thornberry, the demon trainer in the Slaughtered Lamb, sends you to Mor'zul Bloodbringer in the Burning Steppes.
accept|Mor'zul Bloodbringer|qid=7562|npc=Spackle Thornberry|map=Stormwind|mapid=1453|x=39.6|y=84.5|race=Human
level|60|race=Gnome|note=At 60 Jubahl Corpseseeker, the demon trainer in Ironforge, sends you to Mor'zul Bloodbringer in the Burning Steppes.
accept|Mor'zul Bloodbringer|qid=7562|npc=Jubahl Corpseseeker|map=Ironforge|mapid=1455|x=53|y=6.2|race=Gnome
level|60|race=Orc,Troll|note=At 60 Kurgul, the demon trainer in the Cleft of Shadow, sends you to Mor'zul Bloodbringer in the Burning Steppes.
accept|Mor'zul Bloodbringer|qid=7562|npc=Kurgul|map=Orgrimmar|mapid=1454|x=47.6|y=46.9|race=Orc,Troll
level|60|race=Scourge|note=At 60 Martha Strain, the demon trainer in the Magic Quarter, sends you to Mor'zul Bloodbringer in the Burning Steppes.
accept|Mor'zul Bloodbringer|qid=7562|npc=Martha Strain|map=Undercity|mapid=1458|x=85.7|y=15.7|race=Scourge
turnin|Mor'zul Bloodbringer|qid=7562|npc=Mor'zul Bloodbringer|map=Burning Steppes|mapid=1428|x=12.7|y=31.6|era=1|note=Mor'zul Bloodbringer and his goblin Gorzeeki Wildeyes camp on the hill across the road from the Altar of Storms, in the far north-west of the Burning Steppes, west of Blackrock Mountain. The chain is long: about 420 gold in Gorzeeki Wildeyes's and Ur'dan's goods, a pile of crafted materials, the Scholomance and Dire Maul. Start buying or gathering the materials of the next steps now.
accept|Rage of Blood|qid=7563|npc=Mor'zul Bloodbringer|map=Burning Steppes|mapid=1428|x=12.7|y=31.6|era=1
complete|Rage of Blood|qid=7563|map=Winterspring|mapid=1452|x=43.2|y=39.4|era=1|note=Every owlbeast of Winterspring (level 53-58, none elite) drops the blood about one time in three: about ninety kills for thirty. Owl Wing Thicket, in the north-east, and the Hidden Grove's surroundings are packed with them, and they respawn in five and a half minutes. Collect 30 Raging Beast's Blood from Ragged Owlbeast
turnin|Rage of Blood|qid=7563|npc=Mor'zul Bloodbringer|map=Burning Steppes|mapid=1428|x=12.7|y=31.6|era=1|note=Back to Mor'zul Bloodbringer: he gives you the Case of Blood for Gorzeeki Wildeyes beside him. Then Mor'zul Bloodbringer asks for the bell, the wheel and the candle, and Gorzeeki Wildeyes sends you to Lord Banehollow in Jaedenar: buy three Shadowy Potions from him for that trip (6 gold each: one to walk in, one after Ulathek, and a spare in case one runs out) and bring 150 gold for the stardust.
accept|Wildeyes|qid=7564|npc=Mor'zul Bloodbringer|map=Burning Steppes|mapid=1428|x=12.7|y=31.6|era=1|note=he gives you the Case of Blood
turnin|Wildeyes|qid=7564|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1
accept|Bell of Dethmoora|qid=7626|npc=Mor'zul Bloodbringer|map=Burning Steppes|mapid=1428|x=12.7|y=31.6|era=1|note=Mor'zul Bloodbringer: Bell of Dethmoora
accept|Wheel of the Black March|qid=7627|npc=Mor'zul Bloodbringer|map=Burning Steppes|mapid=1428|x=12.7|y=31.6|era=1|note=Mor'zul Bloodbringer: Wheel of the Black March
accept|Doomsday Candle|qid=7628|npc=Mor'zul Bloodbringer|map=Burning Steppes|mapid=1428|x=12.7|y=31.6|era=1|note=Mor'zul Bloodbringer: Doomsday Candle
accept|Lord Banehollow|qid=7623|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1|note=Gorzeeki Wildeyes: Lord Banehollow
note|Buy 3 Shadowy Potion from Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1|note=Shadowy Potion, from Gorzeeki Wildeyes
complete|Bell of Dethmoora|qid=7626|map=Stormwind|mapid=1453|x=61.2|y=71.3|note=Gorzeeki Wildeyes wants 10 Elixirs of Shadow Power (Alchemy: 3 Ghost Mushrooms and a Crystal Vial each), 6 Large Brilliant Shards (Enchanting: disenchant level 51+ blue items), 25 Dark Iron Ore (Mining 230: the Dark Iron Deposits of the Burning Steppes and Blackrock Depths) and 35 Black Dragonscales (Skinning: the black dragonkin of the Burning Steppes, a few percent a kill, best from the Flamescale Wyrmkin). Make or gather what your professions allow and buy the rest at the Auction House; it can take a while to find 35 scales. Collect 10 Elixir of Shadow Power: Elixir of Shadow Power: the Auction House|factionOnly=Alliance
complete|Wheel of the Black March|qid=7627|map=Stormwind|mapid=1453|x=61.2|y=71.3|note=Collect 6 Large Brilliant Shard: Large Brilliant Shard: the Auction House; Collect 25 Dark Iron Ore from Dark Iron Deposit|factionOnly=Alliance
complete|Doomsday Candle|qid=7628|map=Burning Steppes|mapid=1428|x=56.3|y=60.6|era=1|note=Collect 35 Black Dragonscale from Black Dragonspawn
turnin|Bell of Dethmoora|qid=7626|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1|note=Hand the three pieces to Gorzeeki Wildeyes. He then wants 3 Arcanite Bars for the Black Lodestone: alchemists transmute them (an Arcane Crystal and a Thorium Bar each, on a long cooldown); everyone else buys them.
turnin|Wheel of the Black March|qid=7627|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1
turnin|Doomsday Candle|qid=7628|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1
accept|Arcanite|qid=7630|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1
complete|Arcanite|qid=7630|map=Stormwind|mapid=1453|x=61.2|y=71.3|note=Collect 3 Arcanite Bar: Arcanite Bar: the Auction House|factionOnly=Alliance
turnin|Arcanite|qid=7630|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1
goto|Shadow Hold|map=Felwood|mapid=1448|x=35.4|y=58.6|era=1|radius=30|note=Jaedenar lies just south of Bloodvenom Post in western Felwood, west of the road; of its two caves, Shadow Hold is the northern one, further up the hill. A Shadowy Potion makes the Shadow Council there treat you as one of their own for 20 minutes (Taint of Shadow), and Lord Banehollow talks only while it lasts. The oozes in the red pool and the succubus Rakaiah beyond them still attack. Banehollow, a great winged dreadlord, is at the back: past the second, red pool, up the ramp and across two bridges.
note|Use Shadowy Potion|map=Felwood|mapid=1448|x=35.4|y=58.6|era=1
turnin|Lord Banehollow|qid=7623|npc=Lord Banehollow|map=Felwood|mapid=1448|x=35.9|y=44.4|era=1
accept|Ulathek the Traitor|qid=7624|npc=Lord Banehollow|map=Felwood|mapid=1448|x=35.9|y=44.4|era=1
complete|Ulathek the Traitor|qid=7624|map=Felwood|mapid=1448|x=40.8|y=48.4|era=1|note=Ulathek waits in a small side room up a bridge you passed on the way down. Speak to him and he and four guards attack (all level 57, none elite): let your voidwalker hold the guards and burn Ulathek, sacrificing it if you must. Or click off your Taint of Shadow aura to start the fight, kill Ulathek, then drink another potion: the guards stop at once. Take his heart back to Lord Banehollow with a potion active. Collect The Traitor's Heart from Ulathek
turnin|Ulathek the Traitor|qid=7624|npc=Lord Banehollow|map=Felwood|mapid=1448|x=35.9|y=44.4|era=1
accept|Xorothian Stardust|qid=7625|npc=Lord Banehollow|map=Felwood|mapid=1448|x=35.9|y=44.4|era=1
note|Buy Xorothian Stardust from Ur'dan|map=Felwood|mapid=1448|x=36.2|y=44.5|era=1|note=Ur'dan, beside Lord Banehollow, sells the Xorothian Stardust for 150 gold. He deals with you only while a Shadowy Potion is active. Xorothian Stardust, from Ur'dan
note|Buy Xorothian Stardust from Ur'dan|map=Felwood|mapid=1448|x=36.2|y=44.5|era=1|note=Back to Gorzeeki Wildeyes with the stardust; with the Arcanite also done he gives you the Imp in a Jar for the Scholomance. Put a group of five together now: a party, not a raid group. Xorothian Stardust, from Ur'dan
turnin|Xorothian Stardust|qid=7625|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1
accept|Imp Delivery|qid=7629|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1
note|Use Imp in a Jar|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|era=1|note=The Scholomance (level 58-60, a group of five) lies under Caer Darrow, the island town in the south-east of the Western Plaguelands, and its door needs the Skeleton Key or a rogue. The alchemy lab tables are to the right in Ras Frostwhisper's room, where the Imp in a Jar lets J'eevee make the parchment; Ras need not die, but it only counts at this lab and only in a party.
complete|Imp Delivery|qid=7629|map=Western Plaguelands|mapid=1422|x=69.7|y=73.2|era=1|note=J'eevee: Use the Imp in a Jar at the alchemy lab inside
turnin|Imp Delivery|qid=7629|npc=Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1|note=Back to Gorzeeki Wildeyes, then Mor'zul Bloodbringer hands you his instructions. Buy J'eevee's Jar (150 gold), the Black Lodestone (50) and the Xorothian Glyphs (50) from Gorzeeki Wildeyes; a warlock friend who owns them can bring theirs instead. Every other warlock who will recharge the nodes needs a Lodestone of their own. Carry 15 or more Soul Shards.
accept|Dreadsteed of Xoroth|qid=7631|npc=Mor'zul Bloodbringer|map=Burning Steppes|mapid=1428|x=12.7|y=31.6|era=1
note|Buy J'eevee's Jar from Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1|note=J'eevee's Jar, 150 gold
note|Buy Black Lodestone from Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1|note=Black Lodestone, 50 gold
note|Buy Xorothian Glyphs from Gorzeeki Wildeyes|map=Burning Steppes|mapid=1428|x=12.4|y=31.6|era=1|note=Xorothian Glyphs, 50 gold
note|Kill Immol'thar: Immol'thar, inside the west wing|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1|note=Dire Maul stands in the ruins of central Feralas: from the gate at the foot of the ruins, walk up through the outer courtyards to the west wing's door at the north end. That door and an inner door need the Crescent Key (it drops from Pusillin in Dire Maul East) or a rogue with 300 Lockpicking. Bring a party of five. Lower Immol'thar's shield by killing the guardians of the five pylons (two stand in his own room), then kill Immol'thar: his dais is the summoning circle. Rest and rebuff before you start.
note|Use J'eevee's Jar: J'eevee's Jar, on Immol'thar's dais|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1|note=Stand on the dais and use J'eevee's Jar: J'eevee sets out the Bell, the Wheel and the Candle. The Bell heals warlocks, the Wheel shields the party, the Candle burns the imps: ignore the imps and kill the Dread Guards (elite felguards, about ten, sometimes two at once); Banish or Enslave helps. Give one player each node to watch: when one sags, tilts and sounds, a warlock with a Lodestone recharges it, a 3-second cast that any hit breaks (a Soul Shard each), so keep attackers off them. If all three fail, the ritual ends and you start again; while one stands it survives even a wipe. After about six minutes nine symbols glow and a red vortex closes the circle: walk out and the remaining demons vanish at its edge. Rest, then use the Xorothian Glyphs. Kill the Xorothian Dreadsteed (level 62, elite); at half health Lord Hel'nurath joins, a hard hitter who knocks you back. Speak to the Dreadsteed Spirit: every warlock in the party who is on this quest can bind it.
note|Use Xorothian Glyphs: Xorothian Glyphs, once the circle is complete|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1
complete|Dreadsteed of Xoroth|qid=7631|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1|note=Kill Xorothian Dreadsteed
turnin|Dreadsteed of Xoroth|qid=7631|npc=Dreadsteed Spirit|map=Feralas|mapid=1444|x=60.3|y=30.2|era=1|note=Dreadsteed Spirit: Summon Dreadsteed
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_COLLECTIBLES_MOUNTS_NEUTRAL_WARLOCK_FELSTEED|title=Warlock Felsteed|bracket=40-50|faction=Both|levels=40-60|zone=The Barrens|confidence=external|source=polestar|classes=WARLOCK
level|40|race=Human|note=At 40 Demisette Cloyce, in the cellar of the Slaughtered Lamb in the Mage Quarter, sends you to Strahad Farsan in Ratchet. No quest offered? Finish the felhunter chain first: players report the mount comes after it.
accept|Summon Felsteed|qid=4488|npc=Demisette Cloyce|map=Stormwind|mapid=1453|x=39.3|y=84.9|race=Human
level|40|race=Gnome|note=At 40 Briarthorn, by the warlock trainers in Ironforge, sends you to Strahad Farsan in Ratchet. No quest offered? Finish the felhunter chain first: players report the mount comes after it.
accept|Summon Felsteed|qid=4487|npc=Briarthorn|map=Ironforge|mapid=1455|x=50.3|y=5.9|race=Gnome
level|40|race=Orc,Troll|note=At 40 Zevrost, in the Cleft of Shadow, sends you to Strahad Farsan in Ratchet. No quest offered? Finish the felhunter chain first: players report the mount comes after it.
accept|Summon Felsteed|qid=3631|npc=Zevrost|map=Orgrimmar|mapid=1454|x=48.2|y=45.7|race=Orc,Troll
level|40|race=Scourge|note=At 40 Kaal Soulreaper, in the Magic Quarter, sends you to Strahad Farsan in Ratchet. The zeppelin from Tirisfal Glades flies to Durotar; Ratchet is a short flight from Orgrimmar. No quest offered? Finish the felhunter chain first: players report the mount comes after it.
accept|Summon Felsteed|qid=4489|npc=Kaal Soulreaper|map=Undercity|mapid=1458|x=86|y=15.7|race=Scourge
turnin|Summon Felsteed|qid=4488|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|race=Human|note=Ratchet is the goblin port on the Barrens coast, east of the Crossroads; from the Alliance side take the boat from Booty Bay. Strahad Farsan stands by his small tower on the hill above the town, not down at the docks. Hand in, then take his own Summon Felsteed and hand it straight back: that teaches you the mount. No fight, and the quests ask for nothing.
turnin|Summon Felsteed|qid=4487|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|race=Gnome
turnin|Summon Felsteed|qid=3631|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|race=Orc,Troll
turnin|Summon Felsteed|qid=4489|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|race=Scourge
accept|Summon Felsteed|qid=4490|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3
turnin|Summon Felsteed|qid=4490|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|note=Strahad Farsan: Summon Felsteed
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARRIOR_BRUTAL_ARMOR|title=Brutal Armor|bracket=20-30|faction=Horde|levels=20-32|zone=The Barrens|confidence=external|source=polestar|classes=WARRIOR
level|20|race=Orc,Troll,Skyborne|note=At 20, Sorek in the Valley of Honor sends you to Ruga Ragetotem in Camp Taurajo.
accept|Speak with Ruga|qid=1823|npc=Sorek|map=Orgrimmar|mapid=1454|x=80.3|y=32.3|race=Orc,Troll,Skyborne
level|20|race=Tauren|note=At 20, Torm Ragetotem, the warrior trainer of Thunder Bluff, sends you to Ruga Ragetotem in Camp Taurajo.
accept|Speak with Ruga|qid=1823|npc=Torm Ragetotem|map=Thunder Bluff|mapid=1456|x=57.7|y=87.3|race=Tauren
level|20|race=Scourge|note=At 20, Baltus Fowler, a warrior trainer of the Undercity, sends you to Ruga Ragetotem in Camp Taurajo.
accept|Speak with Ruga|qid=1823|npc=Baltus Fowler|map=Undercity|mapid=1458|x=47.2|y=17.1|race=Scourge
turnin|Speak with Ruga|qid=1823|npc=Ruga Ragetotem|map=Barrens|mapid=1413|x=44.7|y=59.4|note=Fly to Camp Taurajo. Ruga Ragetotem stands in the hut with the leatherworking and tailoring trainers.
level|21
accept|Trial at the Field of Giants|qid=1824|npc=Ruga Ragetotem|map=Barrens|mapid=1413|x=44.7|y=59.4
complete|Trial at the Field of Giants|qid=1824|map=Barrens|mapid=1413|x=45.1|y=69|era=1|note=You have 30 minutes, and each Twitching Antenna rots 15 minutes after you loot it, so take the quest only when ready (logging out does not stop the clock). The Silithid Mounds dot the Field of Giants south of Camp Taurajo; every silithid drops an antenna. Creepers (level 20-21) and Grubs are the easiest: Swarmers (21-22) call small swarms and Creepers lay eggs that hatch adds. The eastern part of the field has plenty of Creepers. Ruga's Bulwark, a shield, is the reward. Collect 5 Twitching Antenna from Silithid Creeper: Twitching Antenna, from the silithid
turnin|Trial at the Field of Giants|qid=1824|npc=Ruga Ragetotem|map=Barrens|mapid=1413|x=44.7|y=59.4|note=Ruga Ragetotem: Ruga's Bulwark
accept|Speak with Thun'grim|qid=1825|npc=Ruga Ragetotem|map=Barrens|mapid=1413|x=44.7|y=59.4
level|29|note=Thun'grim Firegaze's hut sits on top of Thorn Hill, east of the Crossroads: climb the broad ridge on the north or east side. Brutal Armor is a level 30 quest, so the guide waits for level 29 before you take it. Thun'grim's Instructions list where each material comes from.
turnin|Speak with Thun'grim|qid=1825|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3
accept|Brutal Armor|qid=1838|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3
level|30|note=You need 15 Smoky Iron Ingots. The Windshear Mine lies at the east end of Windshear Crag, east of Sun Rock Retreat; every Windshear kobold (level 19-23) drops an ingot four kills in five. Stonecutters, Geomancers and Overlords run for help when low; Geomancers cast Frostbolt.
complete|Brutal Armor|qid=1838|map=Stonetalon Mountains|mapid=1442|x=71.8|y=60.3|era=1|note=Collect 15 Smoky Iron Ingot from Windshear Vermin: Smoky Iron Ingot, from the Windshear kobolds
level|30|note=You need 10 Powdered Azurite. The guide waits for level 30 first (Brutal Armor is a level 30 quest). The Hillsbrad Miners (level 26-27) work the mine in the hills west of Southshore and drop the azurite four kills in five; they fight in Defensive Stance, sunder your armor and run for help at 30% health. Fly to Tarren Mill and head south-west.
complete|Brutal Armor|qid=1838|map=Hillsbrad Foothills|mapid=1424|x=30|y=55|era=1|note=Collect 10 Powdered Azurite from Hillsbrad Miner: Powdered Azurite, from the Hillsbrad Miners
level|30|note=Roogug is an elite quilboar (level 28) inside Razorfen Kraul, the dungeon at the south end of the Barrens; a five-player dungeon: needs a group of five, his guards come with him. The guide waits for level 30 first. Inside take the left path at the first fork, cross the vine bridge over the pig pens, go past the room with the big cauldron: he waits in the room on the right. He casts Lightning Bolt and calls Earth Rumblers. The vial always drops.
complete|Brutal Armor|qid=1838|map=Barrens|mapid=1413|x=42.9|y=90.2|note=Collect Vial of Phlogiston: Vial of Phlogiston, from Roogug
level|29|note=You need 10 Iron Bars. Miners smelt them from Iron Ore (one ore a bar, Smelt Iron at Mining 125); everyone else buys them at the auction house in Orgrimmar.
complete|Brutal Armor|qid=1838|map=Orgrimmar|mapid=1454|x=55.9|y=62.7|era=1|note=Collect 10 Iron Bar: Iron Bars: Auctioneer Thathung
turnin|Brutal Armor|qid=1838|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3|note=Back to Thun'grim Firegaze on Thorn Hill. Brutal Hauberk is the first piece; he then sends you to three crafters, one per piece: take all three.
accept|Brutal Hauberk|qid=1848|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3
turnin|Brutal Hauberk|qid=1848|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3
accept|Ula'elek and the Brutal Gauntlets|qid=1839|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3
accept|Orm Stonehoof and the Brutal Helm|qid=1840|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3
accept|Velora Nitely and the Brutal Legguards|qid=1841|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3
level|29|note=Ula'elek is in Sen'jin Village on the Durotar coast. He wants 7 Uncloven Satyr Hooves.
turnin|Ula'elek and the Brutal Gauntlets|qid=1839|npc=Ula'elek|map=Durotar|mapid=1411|x=56.3|y=74.3|era=1
accept|Satyr Hooves|qid=1842|npc=Ula'elek|map=Durotar|mapid=1411|x=56.3|y=74.3|era=1
level|30|note=The satyrs of Satyrnaar, north-east of Splintertree Post (Xavian, level 28-30), and the Felmusk satyrs north-west of the post (25-27) drop a hoof four kills in five. A Xavian satyr at 15% health may cast Gift of the Xavian and heal to full: finish it fast or stun it. Hellcallers throw Fireballs from 40 yards; Felmusk satyrs reek in melee and run for help at 15%.
complete|Satyr Hooves|qid=1842|map=Ashenvale|mapid=1440|x=78.3|y=45.3|era=1|note=Collect 7 Uncloven Satyr Hoof from Xavian Rogue
turnin|Satyr Hooves|qid=1842|npc=Ula'elek|map=Durotar|mapid=1411|x=56.3|y=74.3|era=1|note=Ula'elek, Sen'jin Village
accept|Brutal Gauntlets|qid=1843|npc=Ula'elek|map=Durotar|mapid=1411|x=56.3|y=74.3|era=1
turnin|Brutal Gauntlets|qid=1843|npc=Ula'elek|map=Durotar|mapid=1411|x=56.3|y=74.3|era=1
level|29|note=Orm Stonehoof works on Thunder Bluff's lowest level, close to the blacksmith.
turnin|Orm Stonehoof and the Brutal Helm|qid=1840|npc=Orm Stonehoof|map=Thunder Bluff|mapid=1456|x=39|y=56|era=1
accept|Chimaeric Horn|qid=1844|npc=Orm Stonehoof|map=Thunder Bluff|mapid=1456|x=39|y=56|era=1
level|29|note=The Chimaera Matriarch (level 28, not elite, larger than the young ones around her) roams the south edge of the Charred Vale in south-west Stonetalon, near the road to Desolace. She is the only one: she returns 5 minutes after dying and drops the Galvanized Horn four kills in five. She spits Corrosive Poison from 30 yards.
complete|Chimaeric Horn|qid=1844|map=Stonetalon Mountains|mapid=1442|x=33.6|y=74.7|era=1|note=Collect Galvanized Horn from Chimaera Matriarch: Galvanized Horn, from the Chimaera Matriarch
turnin|Chimaeric Horn|qid=1844|npc=Orm Stonehoof|map=Thunder Bluff|mapid=1456|x=39|y=56|era=1
accept|Brutal Helm|qid=1845|npc=Orm Stonehoof|map=Thunder Bluff|mapid=1456|x=39|y=56|era=1
turnin|Brutal Helm|qid=1845|npc=Orm Stonehoof|map=Thunder Bluff|mapid=1456|x=39|y=56|era=1
level|29|note=Take the zeppelin from Orgrimmar to Tirisfal Glades; Velora Nitely works in the Undercity's Trade Quarter. She wants 8 Sturdy Dragonmaw Shinbones.
turnin|Velora Nitely and the Brutal Legguards|qid=1841|npc=Velora Nitely|map=Undercity|mapid=1458|x=62.1|y=39.1|era=1
accept|Dragonmaw Shinbones|qid=1846|npc=Velora Nitely|map=Undercity|mapid=1458|x=62.1|y=39.1|era=1
level|29|note=Shinbones drop only while the quest is in your log, and only about one in four tests sturdy, so 8 can take 30 or more kills. The Dragonmaw (26-30) run for help at 15%: Raiders net, Centurions shield-bash, Shadowwarders cast Shadow Bolt and Bonewarders raise skeletons. Menethil Harbor is Alliance.
complete|Dragonmaw Shinbones|qid=1846|map=Wetlands|mapid=1437|x=45.8|y=45.1|era=1|note=Use Dragonmaw Shinbone; Collect 8 Sturdy Dragonmaw Shinbone from Dragonmaw Raider
turnin|Dragonmaw Shinbones|qid=1846|npc=Velora Nitely|map=Undercity|mapid=1458|x=62.1|y=39.1|era=1
accept|Brutal Legguards|qid=1847|npc=Velora Nitely|map=Undercity|mapid=1458|x=62.1|y=39.1|era=1
turnin|Brutal Legguards|qid=1847|npc=Velora Nitely|map=Undercity|mapid=1458|x=62.1|y=39.1|era=1
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARRIOR_DUNGEON_SET_2|title=Battlegear of Heroism (Dungeon Set 2)|bracket=50-60|faction=Both|levels=58-60|zone=Ironforge|confidence=external|source=polestar|classes=WARRIOR
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Alliance|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Deliana stands in the High Seat, King Magni's throne room.
note|Your eight Battlegear of Valor pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Alliance
level|59|factionOnly=Alliance
accept|An Earnest Proposition|qid=84154|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
note|Before you start, gather what can be bought or crafted, so you never ride back for it: a Delicate Arcanite Converter (engineers make it), 4 Greater Eternal Essence, 10 Stonescale Oil (alchemists make it), a stack of Goblin Rocket Fuel, 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a Flask of Supreme Power. Gold: 20, then 40, then 40 for the Fel Elemental Rod, and about 120-133 for the Hallowed Brazier, which needs Honored with the Argent Dawn.|factionOnly=Horde|note=What the chain asks, so you can plan: about 30 quests from Tanaris to Blackrock Mountain. The first part is solo (Gadgetzan, the Burning Steppes, Silithus, Winterspring, the Eastern Plaguelands). Then come runs of Stratholme, Dire Maul, Blackrock Depths, Lower and Upper Blackrock Spire and Scholomance, a summoned Duke in Silithus, two bosses your class's brazier calls, Lord Valthalak, and elites in the open world: that part needs a group, and the guide asks before each quest of it. Mokvar stands in Grommash Hold, in the Valley of Wisdom.
note|Your eight Battlegear of Valor pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play.|factionOnly=Horde
level|59|factionOnly=Horde
accept|An Earnest Proposition|qid=84162|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
level|59|factionOnly=Alliance|note=The Frostsabers and Shardtooth bears of northern Winterspring, north of Everlook, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to Everlook.
complete|An Earnest Proposition|qid=84154|map=Winterspring|mapid=1452|x=51.1|y=11.9|era=1|note=Collect 15 Winterspring Blood Sample from Frostsaber Cub|factionOnly=Alliance
level|59|factionOnly=Horde|note=The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to Cenarion Hold.
complete|An Earnest Proposition|qid=84162|map=Silithus|mapid=1451|x=54.9|y=29|era=1|note=Collect 15 Silithus Venom Sample from Stonelash Scorpid|factionOnly=Horde
level|59|factionOnly=Alliance|note=Bring the samples, 20 gold and your Bracers of Valor: a rare drop from the mobs of Blackrock Spire, or the auction house. She gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84154|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Bracers of Valor|factionOnly=Alliance
turnin|An Earnest Proposition|qid=84154|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|A Supernatural Device|qid=8922|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|59|factionOnly=Horde|note=Bring the samples, 20 gold and your Bracers of Valor: a rare drop from the mobs of Blackrock Spire, or the auction house. He gives you a Sealed Blood Container for Mux in Gadgetzan.
complete|An Earnest Proposition|qid=84162|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Bracers of Valor|factionOnly=Horde
turnin|An Earnest Proposition|qid=84162|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|A Supernatural Device|qid=8923|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
level|59|note=Mux works in the north-eastern hut of Gadgetzan, the engineers' hut. He builds the Ectoplasmic Distiller for 40 gold and the parts on your shopping list, plus 25 Volcanic Ash from the Burning Steppes.
turnin|A Supernatural Device|qid=8922|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
turnin|A Supernatural Device|qid=8923|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
accept|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Click the ash piles along the lava river in the west and centre of the Burning Steppes: each gives a few. They only drop while you have the quest.
complete|The Ectoplasmic Distiller|qid=8921|map=Burning Steppes|mapid=1428|x=57.2|y=45.7|era=1|note=Collect 25 Volcanic Ash
level|59|note=Hand in the parts and pay 40 gold: Mux pays you with Mux's Quality Goods, a bag holding 8 Goblin Rocket Fuel, and Hunting for Ectoplasm hands you the Ectoplasmic Distiller. Each placement of the distiller uses one fuel, so carry spares.
complete|The Ectoplasmic Distiller|qid=8921|map=Tanaris|mapid=1446|x=52.4|y=27.3|note=Collect Delicate Arcanite Converter; Collect 4 Greater Eternal Essence; Collect 10 Stonescale Oil
turnin|The Ectoplasmic Distiller|qid=8921|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Tortured Druids and Sentinels (level 55-57, not elite) haunt Southwind Village, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes.
complete|Hunting for Ectoplasm|qid=8924|map=Silithus|mapid=1451|x=62.8|y=53.2|era=1|note=Use Ectoplasmic Distiller; Collect 12 Scorched Ectoplasm from Tortured Sentinel
level|59|note=The Suffering and Anguished Highborne around Lake Kel'Theril are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. Vi'el sells the rod (40 gold) in the cave at the mouth of Darkwhisper Gorge, with elite demons in the gorge behind. A Shifty Merchant asks for the rod later, so buying it now saves a trip back.
complete|Hunting for Ectoplasm|qid=8924|map=Winterspring|mapid=1452|x=52.9|y=42.8|era=1|note=Use Ectoplasmic Distiller; Collect 12 Frozen Ectoplasm from Suffering Highborne
note|Buy Fel Elemental Rod from Vi'el|map=Winterspring|mapid=1452|x=58.9|y=78.4|era=1
level|59|note=Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around Northdale in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it.
complete|Hunting for Ectoplasm|qid=8924|map=Eastern Plaguelands|mapid=1423|x=45.5|y=46.7|note=Use Ectoplasmic Distiller; Collect 12 Stable Ectoplasm from Unseen Servant
level|59|note=Bring the distiller back with the ectoplasm: it is handed in too.
turnin|Hunting for Ectoplasm|qid=8924|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
level|59|note=Magma Lord Bokk (level 58-60, not elite) stands in a lava pool in the south-west of the Burning Steppes. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby.
note|Kill Magma Lord Bokk|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1
complete|A Portable Power Source|qid=8925|map=Burning Steppes|mapid=1428|x=35.4|y=57.8|era=1|note=Collect Magma Core from Magma Lord Bokk
level|59|note=Mux takes the Magma Core, then asks for the Fel Elemental Rod you already have, and gives you the Extra-Dimensional Ghost Revealer. Keep the Revealer to the end: it is the only way to see Anthion Harmon and Bodley.
turnin|A Portable Power Source|qid=8925|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
turnin|A Shifty Merchant|qid=8928|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3
accept|Return to Deliana|qid=8977|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Alliance
accept|Return to Mokvar|qid=8978|npc=Mux Manascrambler|map=Tanaris|mapid=1446|x=52.4|y=27.3|factionOnly=Horde
level|60|factionOnly=Alliance|note=Just Compensation takes your Belt of Valor: a rare drop from the mobs of Stratholme and Blackrock Spire, or the auction house, and your Gauntlets of Valor: Ramstein the Gorger in Stratholme (about 17%), or the auction house.
turnin|Return to Deliana|qid=8977|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Just Compensation|qid=84170|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Just Compensation|qid=84170|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Belt of Valor; Collect Gauntlets of Valor|factionOnly=Alliance
turnin|Just Compensation|qid=84170|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|In Search of Anthion|qid=8929|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Just Compensation takes your Belt of Valor: a rare drop from the mobs of Stratholme and Blackrock Spire, or the auction house, and your Gauntlets of Valor: Ramstein the Gorger in Stratholme (about 17%), or the auction house.
turnin|Return to Mokvar|qid=8978|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Just Compensation|qid=84178|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Just Compensation|qid=84178|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Belt of Valor; Collect Gauntlets of Valor|factionOnly=Horde
turnin|Just Compensation|qid=84178|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|In Search of Anthion|qid=8930|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon's ghost is on the bridge before Stratholme's main gate, and only the Extra-Dimensional Ghost Revealer shows him.
turnin|In Search of Anthion|qid=8929|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
turnin|In Search of Anthion|qid=8930|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|59|note=From here the chain is group content. Dead Man's Plea: save Anthion Harmon's wife Ysida Harmon from Baron Rivendare in Stratholme with a group of five.
accept|Dead Man's Plea|qid=8945|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
level|59|note=Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with Baron Rivendare before the clock runs out (you only need to pull him in time). Then Ysida Harmon stands free in his room: talk to her there. The Baron also drops the Legplates of Valor you need later.
complete|Dead Man's Plea|qid=8945|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Freed
turnin|Dead Man's Plea|qid=8945|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=Ysida Harmon, in the Baron's room
accept|Proof of Life|qid=8946|npc=Ysida Harmon|map=Eastern Plaguelands|mapid=1423|x=26.5|y=10.4|note=she gives you her locket
note|Buy 20 Enchanted Leather from Lhara|map=Elwynn Forest|mapid=1429|x=41.2|y=69.7|factionOnly=Alliance|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
note|Buy 20 Enchanted Leather from Lhara|map=Mulgore|mapid=1412|x=37.4|y=44.9|factionOnly=Horde|note=Anthion's Strange Request takes 20 Enchanted Leather. Enchanters make it and the auction house has it; Lhara sells it at the Darkmoon Faire, which stands in Elwynn Forest or Mulgore in turn: go to the one where it is now.
level|59|note=Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 Enchanted Leather, 3 Mooncloth and 4 Cured Rugged Hides; Lhara at the Darkmoon Faire sells Enchanted Leather.
turnin|Proof of Life|qid=8946|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
complete|Anthion's Strange Request|qid=8947|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Collect 3 Dark Iron Bar; Collect 20 Enchanted Leather; Collect 3 Mooncloth; Collect 4 Cured Rugged Hide
turnin|Anthion's Strange Request|qid=8947|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Old Friend|qid=8948|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|note=Anthion Harmon sends his incomplete Banner of Provocation to Falrin Treeshaper in the Athenaeum of Dire Maul West, a dungeon for a group of five.
turnin|Anthion's Old Friend|qid=8948|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Dire Maul is in the High Wilderness of central Feralas. Falrin Treeshaper waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the Crescent Key (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. Falrin's Vendetta: 25 Ogre Warbeads from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest. Falrin Treeshaper, in the Athenaeum
level|59
accept|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=A Dire Maul North run with a group of five: kill every Gordok ogre on the way to King Gordok.
complete|Falrin's Vendetta|qid=8949|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect 25 Ogre Warbeads
turnin|Falrin's Vendetta|qid=8949|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Falrin Treeshaper: choose your reward
level|59|note=Falrin Treeshaper wants a Jeering Spectre's Essence (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around Immol'thar's prison), 4 Dark Runes (the necromancers and summoners of Scholomance, whose gate opens to a Skeleton Key: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house).
accept|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Instigator's Enchantment|qid=8950|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Collect Jeering Spectre's Essence; Collect 4 Dark Rune; Collect 8 Large Brilliant Shard
turnin|The Instigator's Enchantment|qid=8950|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Falrin Treeshaper finishes the Banner of Provocation, for the Ring of Law in Blackrock Depths.
accept|The Challenge|qid=9015|npc=Falrin Treeshaper|map=Feralas|mapid=1444|x=59.2|y=45.1
level|59|note=Blackrock Depths is the dungeon inside Blackrock Mountain, between the Searing Gorge and the Burning Steppes; a group of five. Walk into the Ring of Law so High Justice Grimstone sentences you, and while he reads the sentence plant the Banner of Provocation in the middle of the ring. After the first wave, Theldren and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; Theldren drops the Top Piece of Lord Valthalak's Amulet.
note|Use Banner of Provocation: Banner of Provocation, in the ring|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Challenge|qid=9015|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Theldren; Collect Top Piece of Lord Valthalak's Amulet
level|59|note=Back to Anthion Harmon at Stratholme's gate (Ghost Revealer). Anthion's Parting Words takes your Boots of Valor: Kirtonos the Herald in Scholomance (about 19%), your Legplates of Valor: Baron Rivendare in Stratholme (about 11%), and your Spaulders of Valor: Warchief Rend Blackhand in Upper Blackrock Spire (about 19%).
turnin|The Challenge|qid=9015|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3
accept|Anthion's Parting Words|qid=84186|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Alliance
accept|Anthion's Parting Words|qid=84194|npc=Anthion Harmon|map=Eastern Plaguelands|mapid=1423|x=26.1|y=11.3|factionOnly=Horde
level|60|factionOnly=Alliance
complete|Anthion's Parting Words|qid=84186|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Boots of Valor; Collect Legplates of Valor; Collect Spaulders of Valor|factionOnly=Alliance
turnin|Anthion's Parting Words|qid=84186|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Bodley's Unfortunate Fate|qid=8960|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde
complete|Anthion's Parting Words|qid=84194|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Boots of Valor; Collect Legplates of Valor; Collect Spaulders of Valor|factionOnly=Horde
turnin|Anthion's Parting Words|qid=84194|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
accept|Bodley's Unfortunate Fate|qid=9032|npc=Mokvar|map=Orgrimmar|mapid=1454|x=35|y=38.3|era=1|factionOnly=Horde
note|Use Extra-Dimensional Ghost Revealer|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Bodley's ghost stands on the ledge before the Blackrock Spire portal, high inside Blackrock Mountain, and only the Ghost Revealer shows him. Three Kings of Flame needs the Incendicite of Incendius (Lord Incendius, Blackrock Depths), the Ember of Emberseer (Pyroguard Emberseer, Upper Blackrock Spire), the Cinder of Cynders (the Duke of Cynders, Silithus) and a Hallowed Brazier from the Argent Dawn.
turnin|Bodley's Unfortunate Fate|qid=8960|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
turnin|Bodley's Unfortunate Fate|qid=9032|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|59
accept|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
note|Reach 6 with Argent Dawn|note=The Hallowed Brazier is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the Argent Dawn Commission is worn. Every Scourge kill in the Plaguelands counts, Stratholme and Scholomance undead give 5 each up to Honored, and Light's Hope Chapel's dungeon quests give 100-200 each.
note|Buy Hallowed Brazier|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8|note=The Argent Dawn quartermasters (Light's Hope Chapel, Chillwind Camp, the Bulwark) sell it: 133 gold 33 silver, less with your reputation discount.
level|59|note=Lord Incendius guards the Black Anvil in Blackrock Depths (a group of five). Pyroguard Emberseer is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own.
note|Kill Lord Incendius: Lord Incendius, Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Three Kings of Flame|qid=8961|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Collect Incendicite of Incendius; Collect Ember of Emberseer
note|Kill Pyroguard Emberseer: Pyroguard Emberseer, Upper Blackrock Spire|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
level|60|note=The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in Silithus: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the Silithus camps), carries a Twilight Cultist Medallion of Station (Aurel Goldleaf at Cenarion Hold: three Abyssal Crests from summoned Templars and a Large Brilliant Shard) and a Signet of Beckoning: Fire, which calls the Duke of Cynders rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder.
note|Kill The Duke of Cynders|map=Silithus|mapid=1451|x=26.5|y=54.1|era=1
complete|Three Kings of Flame|qid=8961|map=Silithus|mapid=1451|x=37.6|y=44.8|era=1|note=Collect Cinder of Cynders from The Duke of Cynders
level|59|note=Bodley's next task depends on your class: the piece the summoning brazier needs.
complete|Three Kings of Flame|qid=8961|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Collect Hallowed Brazier from Argent Quartermaster Hasana
turnin|Three Kings of Flame|qid=8961|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Components of Importance|qid=8962|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At Hive'Regal, the silithid hive in south-eastern Silithus, the Hive'Regal silithid (level 59-61 elites) drop the Druidical Remains (players report anything from 5 to 50 kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|Components of Importance|qid=8962|map=Silithus|mapid=1451|x=59|y=86.1|era=1|note=Collect Druidical Remains from Hive'Regal Ambusher
turnin|Components of Importance|qid=8962|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=Bodley gives you a Brazier of Beckoning.
accept|The Left Piece of Lord Valthalak's Amulet|qid=8966|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Mor Grayhoof to War Master Voone's room in Lower Blackrock Spire, in Blackrock Mountain: clear the room and Voone first. Use the brazier there, kill Mor Grayhoof and loot the piece. He is an elite druid spirit: interrupt his heals and step out of his storm. Keep the brazier: Bodley wants it back with the piece.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Mor Grayhoof|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|The Left Piece of Lord Valthalak's Amulet|qid=8966|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Mor Grayhoof; Collect Left Piece of Lord Valthalak's Amulet
turnin|The Left Piece of Lord Valthalak's Amulet|qid=8966|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=The Strashaz naga of Alcaz Island, off the north-east coast of Dustwallow Marsh, carry it (level 59-61 elites, and Tidelord Rrurgaz at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water.
complete|I See Alcaz Island In Your Future...|qid=8970|map=Dustwallow Marsh|mapid=1445|x=76|y=18.9|era=1|note=Collect 20 Bloodkelp from Basket of Bloodkelp
turnin|I See Alcaz Island In Your Future...|qid=8970|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|More Components of Importance|qid=8985|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=At the Frostmaul giants' gorge in southern Winterspring, south of Everlook, Frostmaul Giants and Frostmaul Preservers (level 59-60 elites) drop the Starbreeze Village Relic (a rare drop: it can take dozens of kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one.
complete|More Components of Importance|qid=8985|map=Winterspring|mapid=1452|x=61.8|y=68.6|era=1|note=Collect Starbreeze Village Relic from Frostmaul Giant
turnin|More Components of Importance|qid=8985|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|The Right Piece of Lord Valthalak's Amulet|qid=8990|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=A dungeon run for a group of five. Bodley's Brazier of Beckoning calls Isalien to the shrine by Alzzin the Wildshaper at the end of Dire Maul East: clear the area first. Use the brazier there, kill Isalien and loot the piece. She is an elite priestess spirit with a hippogryph at her side and strong heals: interrupt her or drain her mana. Keep the brazier: Bodley wants it back with the piece. Then use the Left Piece of Lord Valthalak's Amulet (Bodley gave it back to you) to join the pieces into Lord Valthalak's Amulet.
note|Use Brazier of Beckoning: Brazier of Beckoning: summons Isalien|map=Feralas|mapid=1444|x=59.2|y=45.1
complete|The Right Piece of Lord Valthalak's Amulet|qid=8990|map=Feralas|mapid=1444|x=59.2|y=45.1|note=Kill Isalien; Use Left Piece of Lord Valthalak's Amulet: Left Piece of Lord Valthalak's Amulet: joins the pieces; Collect Lord Valthalak's Amulet
note|Collect Right Piece of Lord Valthalak's Amulet|map=Feralas|mapid=1444|x=59.2|y=45.1
turnin|The Right Piece of Lord Valthalak's Amulet|qid=8990|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59|note=40 Blackrock Bracers from the Blackrock orcs of Blackrock Spire (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper Blackrock Spire's orcs better than Lower's), only while you have the quest, and a Flask of Supreme Power (alchemists make it at an alchemy lab; or the auction house).
accept|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
complete|Final Preparations|qid=8994|map=Burning Steppes|mapid=1428|x=33.4|y=26.6|era=1|note=Collect 40 Blackrock Bracer from Scarshield Grunt; Collect Flask of Supreme Power
turnin|Final Preparations|qid=8994|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|59
accept|Mea Culpa, Lord Valthalak|qid=8995|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1
level|60|note=A raid of up to ten in Upper Blackrock Spire. Clear to The Beast's room and kill The Beast, then use the Brazier of Beckoning there to call Lord Valthalak (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use Lord Valthalak's Amulet on his corpse: his spirit appears. Give him the amulet, then take Return to Bodley from him.
note|Use Brazier of Beckoning: Brazier of Beckoning, in The Beast's room|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
complete|Mea Culpa, Lord Valthalak|qid=8995|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|note=Kill Lord Valthalak
note|Use Lord Valthalak's Amulet: Lord Valthalak's Amulet, on his corpse|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Mea Culpa, Lord Valthalak|qid=8995|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
accept|Return to Bodley|qid=8996|npc=Spirit of Lord Valthalak|map=Searing Gorge|mapid=1427|x=34.8|y=85.3
turnin|Return to Bodley|qid=8996|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|note=Hand Bodley the Brazier of Beckoning.
accept|Back to the Beginning|qid=8997|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Alliance
accept|Back to the Beginning|qid=8998|npc=Bodley|map=Burning Steppes|mapid=1428|x=32.2|y=25.8|era=1|factionOnly=Horde
level|60|factionOnly=Alliance|note=Saving the Best for Last takes your Helm of Valor: Darkmaster Gandling in Scholomance (about 12%), and your Breastplate of Valor: General Drakkisath in Upper Blackrock Spire (about 12%).
turnin|Back to the Beginning|qid=8997|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
accept|Saving the Best for Last|qid=84202|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
complete|Saving the Best for Last|qid=84202|map=Ironforge|mapid=1455|x=43.6|y=52.7|era=1|note=Collect Helm of Valor; Collect Breastplate of Valor|factionOnly=Alliance
turnin|Saving the Best for Last|qid=84202|npc=Deliana|map=Ironforge|mapid=1455|x=43.6|y=52.6|era=1|factionOnly=Alliance
level|60|factionOnly=Horde|note=Saving the Best for Last takes your Helm of Valor: Darkmaster Gandling in Scholomance (about 12%), and your Breastplate of Valor: General Drakkisath in Upper Blackrock Spire (about 12%).
turnin|Back to the Beginning|qid=8998|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.8|y=38|factionOnly=Horde
accept|Saving the Best for Last|qid=84210|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
complete|Saving the Best for Last|qid=84210|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|note=Collect Helm of Valor; Collect Breastplate of Valor|factionOnly=Horde
turnin|Saving the Best for Last|qid=84210|npc=Mokvar|map=Orgrimmar|mapid=1454|x=34.7|y=38.1|factionOnly=Horde
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARRIOR_FIRE_HARDENED_ARMOR|title=Fire Hardened Armor|bracket=20-30|faction=Alliance|levels=20-30|zone=Redridge Mountains|confidence=external|source=polestar|classes=WARRIOR
level|20|race=Human,Skyborne|note=At 20, Wu Shen, beside Ilsa Corbin in the warrior trainers' building of Old Town, sends you to Yorus Barleybrew in Redridge.
accept|Yorus Barleybrew|qid=1698|npc=Wu Shen|map=Stormwind|mapid=1453|x=80.5|y=59.8|race=Human,Skyborne
level|20|race=Dwarf,Gnome|note=At 20, Kelv Sternhammer, the warrior trainer of Ironforge, sends you to Yorus Barleybrew in Redridge.
accept|Yorus Barleybrew|qid=1698|npc=Kelv Sternhammer|map=Ironforge|mapid=1455|x=70.2|y=90.8|race=Dwarf,Gnome
level|20|race=NightElf|note=At 20, Darnath Bladesinger, the warrior trainer of Darnassus, sends you to Yorus Barleybrew in Redridge.
accept|Yorus Barleybrew|qid=1698|npc=Darnath Bladesinger|map=Darnassus|mapid=1457|x=58.8|y=35.3|race=NightElf
turnin|Yorus Barleybrew|qid=1698|npc=Yorus Barleybrew|map=Redridge Mountains|mapid=1433|x=21.5|y=44.7|note=Yorus Barleybrew sits in the inn at Lakeshire. His test is timed, and it is a level 22 quest, so the guide waits for level 21 before you take it: before that, clear the Redridge gnolls on the path to the Rethban Caverns in the hills north-west of Lakeshire, including the two on the rock by the cave mouth (climb it from its right side).
level|21
accept|The Rethban Gauntlet|qid=1699|npc=Yorus Barleybrew|map=Redridge Mountains|mapid=1433|x=21.5|y=44.7
goto|The Rethban Caverns|map=Redridge Mountains|mapid=1433|x=15|y=27.3|radius=30|note=You have one hour, and Yorus Barleybrew's Barleybrew Scalder leaves you drunk for 8-10 minutes. Run north-west into the Rethban Caverns, keeping close to the cliff wall to miss most gnoll packs, and go in as far as the first fork; then come back to Yorus Barleybrew (from the ridge you can jump down into Lakeshire). Dying and releasing your spirit fails the quest: abandon it and Yorus Barleybrew gives it again.
complete|The Rethban Gauntlet|qid=1699|map=Redridge Mountains|mapid=1433|x=14.2|y=25.3|note=Enter the Rethban Caverns: Enter the Rethban Caverns and come back; below ground, at the first fork
turnin|The Rethban Gauntlet|qid=1699|npc=Yorus Barleybrew|map=Redridge Mountains|mapid=1433|x=21.5|y=44.7
accept|The Shieldsmith|qid=1702|npc=Yorus Barleybrew|map=Redridge Mountains|mapid=1433|x=21.5|y=44.7
turnin|The Shieldsmith|qid=1702|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.5|y=37.5|note=Furen Longbeard works in the Dwarven District of Stormwind. He takes the Cask of Scalder (lost it? abandon the quest and Yorus Barleybrew gives a new one) and gives you Furen's Favor, a shield.
level|27|note=Furen Longbeard's next task, Fire Hardened Mail, is a level 28 quest: its chimaeras and Roogug are level 28, so the guide waits for level 27 before you take it. Come back to Furen Longbeard in the Dwarven District then; Furen's Instructions list what it needs.
accept|Fire Hardened Mail|qid=1701|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.7|y=37.5
level|28|note=You need 50 fangs. The Leech Stalkers and Cave Stalkers (level 21-22) crawl in the middle of the Wetlands, north of Dun Algaz; every one drops a fang, but the Highland Horrors and Lurkers (elites, 28-29) roam the same ground, so the guide waits for level 28. The spiders poison; back in 5 minutes.
complete|Fire Hardened Mail|qid=1701|map=Wetlands|mapid=1437|x=52.6|y=63.1|era=1|note=Collect 50 Scorched Spider Fang from Leech Stalker
level|28|note=The chimaeras live south-west of Sun Rock Retreat in the Charred Vale; the guide waits for level 28 first. You need 12 Charred Horns from the Fledgling (level 25-27) and Young Chimaeras (23-25), four kills in five, and the Galvanized Horn from the Chimaera Matriarch (28, the big one), also four in five. Only three Fledglings, two Young and one Matriarch live there, each back in 5 minutes, so expect to wait. Fledglings and the Matriarch spit Corrosive Poison, the Young cast Lightning Bolt. Alliance: fly to Stonetalon Peak and head south.
complete|Fire Hardened Mail|qid=1701|map=Stonetalon Mountains|mapid=1442|x=33|y=72.1|era=1|note=Collect 12 Charred Horn from Fledgling Chimaera: Charred Horn, from the young chimaeras; Collect Galvanized Horn from Chimaera Matriarch: Galvanized Horn, from the Chimaera Matriarch
level|28|note=Roogug is an elite quilboar (level 28) inside Razorfen Kraul, the dungeon at the south end of the Barrens; a five-player dungeon: needs a group of five, and his guards come with him. The guide waits for level 28 first. Inside take the left path at the first fork, cross the root bridge, go past the big empty cauldron: he is in a dead end on the right, with about ten elites on the way. He casts Lightning Bolt and calls Earth Rumblers. The vial always drops.
complete|Fire Hardened Mail|qid=1701|map=Barrens|mapid=1413|x=42.9|y=90.2|note=Collect Vial of Phlogiston: Vial of Phlogiston, from Roogug
turnin|Fire Hardened Mail|qid=1701|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.5|y=37.5|note=Back to Furen Longbeard in the Dwarven District for the hauberk. He then sends you to the smith of your race; the other two smiths' pieces are open to you as well: talk to them directly.
accept|Furen's Armor|qid=1782|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.7|y=37.5
turnin|Furen's Armor|qid=1782|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.7|y=37.5
accept|Grimand Elmore|qid=1700|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.7|y=37.5|race=Human
accept|Mathiel|qid=1703|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.7|y=37.5|race=NightElf
accept|Klockmort Spannerspan|qid=1704|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.7|y=37.5|race=Dwarf,Gnome
turnin|Grimand Elmore|qid=1700|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.7|y=34.4|race=Human|note=Grimand Elmore keeps the weapon shop in the north-west of the Dwarven District, a short walk from Furen Longbeard. He wants 20 Burning Blood and the Burning Rock.
level|27|race=Human,Skyborne
accept|Burning Blood|qid=1705|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.7|y=34.4|race=Human,Skyborne
level|28|race=Human,Skyborne|note=The Nightbane worgen of Duskwood (Dark Runners, Vile Fangs, Shadow Weavers, Worgen and Tainted Ones, level 26-31) south and west of Darkshire drop the Burning Blood four kills in five; the guide waits for level 28 first. The Tainted Ones poison and howl; Vile Fangs cause Infected Wound.
complete|Burning Blood|qid=1705|map=Duskwood|mapid=1431|x=64|y=58.9|era=1|note=Collect 20 Burning Blood from Nightbane Dark Runner: Burning Blood, from the Nightbane worgen|race=Human,Skyborne
level|32|race=Human,Skyborne|note=Gutspill (level 32, not elite) carries the Burning Rock, four kills in five; the guide waits for level 32 first. He walks between the inside and the mouth of the Roland's Doom mine south-east of Darkshire, so wait at the entrance and pull him outside. He poisons and howls.
complete|Burning Blood|qid=1705|map=Duskwood|mapid=1431|x=73.9|y=77.2|era=1|note=Collect Burning Rock from Gutspill: Burning Rock, from Gutspill|race=Human,Skyborne
turnin|Burning Blood|qid=1705|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.6|y=34|race=Human,Skyborne
accept|Grimand's Armor|qid=1706|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.5|y=34|race=Human,Skyborne
turnin|Grimand's Armor|qid=1706|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.5|y=34|race=Human,Skyborne
turnin|Mathiel|qid=1703|npc=Mathiel|map=Darnassus|mapid=1457|x=59.2|y=45.5|race=NightElf|note=Mathiel works on the south side of the Warrior's Terrace in Darnassus. He wants 20 Sunscorched Shells.
level|29|race=NightElf
accept|Sunscorched Shells|qid=1710|npc=Mathiel|map=Darnassus|mapid=1457|x=59.3|y=45.3|race=NightElf
level|30|race=NightElf|note=The shells lie on the ground under the wyvern nests at Highperch in western Thousand Needles, deeper into the gorge. Only nine exist and each returns 3 minutes after you pick it, so you will wait; some shell-like things there cannot be looted. Highperch Wyverns (level 28-31) guard them and sometimes come several at once: the guide waits for level 30 first.
complete|Sunscorched Shells|qid=1710|map=Thousand Needles|mapid=1441|x=12.1|y=37.1|era=1|note=Collect 20 Sunscorched Shell|race=NightElf
turnin|Sunscorched Shells|qid=1710|npc=Mathiel|map=Darnassus|mapid=1457|x=59.2|y=45.5|race=NightElf
accept|Mathiel's Armor|qid=1711|npc=Mathiel|map=Darnassus|mapid=1457|x=59.3|y=45.3|race=NightElf
turnin|Mathiel's Armor|qid=1711|npc=Mathiel|map=Darnassus|mapid=1457|x=59.3|y=45.3|race=NightElf
turnin|Klockmort Spannerspan|qid=1704|npc=Klockmort Spannerspan|map=Ironforge|mapid=1455|x=68.1|y=46.3|race=Dwarf,Gnome|note=Ride the Deeprun Tram from Stormwind to Ironforge. Klockmort Spannerspan, a gnome smith, works in Tinker Town near the engineering trainers. He wants 20 Searing Coral.
level|28|race=Dwarf,Gnome
accept|Iron Coral|qid=1708|npc=Klockmort Spannerspan|map=Ironforge|mapid=1455|x=68|y=46.3|race=Dwarf,Gnome
level|28|race=Dwarf,Gnome|note=The Iron Coral grows on the sea floor just south of Menethil Harbor, by the murloc huts and a wrecked boat: eight there and two south-east of the harbor, each back in 3 minutes, so you will wait for respawns to reach 20. The murlocs can net you underwater: watch your breath, and a Draught of Water Breathing removes the risk.
complete|Iron Coral|qid=1708|map=Wetlands|mapid=1437|x=9.3|y=69.1|era=1|note=Collect 20 Searing Coral from Iron Coral: Searing Coral, from Iron Coral|race=Dwarf,Gnome
turnin|Iron Coral|qid=1708|npc=Klockmort Spannerspan|map=Ironforge|mapid=1455|x=68.1|y=46.3|race=Dwarf,Gnome
accept|Klockmort's Creation|qid=1709|npc=Klockmort Spannerspan|map=Ironforge|mapid=1455|x=68|y=46.3|race=Dwarf,Gnome
turnin|Klockmort's Creation|qid=1709|npc=Klockmort Spannerspan|map=Ironforge|mapid=1455|x=68|y=46.3|race=Dwarf,Gnome
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARRIOR_HAGGARDS_WEAPONS|title=Defensive Stance and a Weapon (Alliance)|bracket=10-20|faction=Alliance|levels=10-11|zone=Elwynn Forest|confidence=external|source=polestar|classes=WARRIOR
level|10|race=Skyborne|note=At 10, Seena Skybreaker stands with the trainers by Valanaar's west gate. A cultist, Zaal Stormshield, holds her family's shield at the Shrine of Akir.
accept|The Skybreaker Bulwark|qid=94003|npc=Seena Skybreaker|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|race=Skyborne
note|Kill Zaal Stormshield|map=Zephras Isle|mapid=2521|x=56.7|y=50.4|race=Skyborne|note=Head north-west from Valanaar to the Shrine of Akir. Zaal Stormshield stands west of the shrine's approach, among the cult's Guardians, Spiritcallers and Blademasters: pull them one at a time before you take him. He drops the Skybreaker Bulwark.
complete|The Skybreaker Bulwark|qid=94003|map=Zephras Isle|mapid=2521|x=56.7|y=50.4|note=Collect Skybreaker Bulwark from Zaal Stormshield: Skybreaker Bulwark, from Zaal Stormshield|race=Skyborne
turnin|The Skybreaker Bulwark|qid=94003|npc=Seena Skybreaker|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|note=Back to Seena Skybreaker in Valanaar. She teaches Defensive Stance and gives you the Stormforged Protector, a shield to use it with. Bartleby's road below still gives a weapon, once you reach Stormwind. Seena Skybreaker: Defensive Stance|race=Skyborne
level|10|race=Dwarf,Gnome|note=At 10, Granis Swiftaxe, the warrior trainer in Kharanos, sends you to Muren Stormpike in Ironforge. Any Alliance warrior may take one of the three roads, never two: in Stormwind at 10 anyway? Ilsa Corbin's A Warrior's Training is the quickest stance (one fight in a tavern), with a Haggard's weapon after it.
accept|Muren Stormpike|qid=1679|npc=Granis Swiftaxe|map=Dun Morogh|mapid=1426|x=47.3|y=52.6|race=Dwarf,Gnome
turnin|Muren Stormpike|qid=1679|npc=Muren Stormpike|map=Ironforge|mapid=1455|x=70.7|y=90.3|race=Dwarf,Gnome|note=Muren Stormpike stands in the Hall of Arms in the Military Ward.
accept|Vejrek|qid=1678|npc=Muren Stormpike|map=Ironforge|mapid=1455|x=70.8|y=90|race=Dwarf,Gnome
complete|Vejrek|qid=1678|map=Dun Morogh|mapid=1426|x=27.8|y=58|era=1|note=Vejrek (level 11, a lone troll) waits at his hut on a hill south of Frostmane Hold, near the mountains at the top of a short ramp, with no other trolls around; the hut at the front of Frostmane Hold is the wrong one. He fights in Defensive Stance and sunders your armor; Thunder Clap slows him. His head always drops; he returns about 8 minutes after dying. Collect Vejrek's Head from Vejrek|race=Dwarf,Gnome
turnin|Vejrek|qid=1678|npc=Muren Stormpike|map=Ironforge|mapid=1455|x=70.7|y=90.3|note=Back to Muren Stormpike for Defensive Stance, then to Tormus Deepforge at the Great Forge in the middle of Ironforge. Muren Stormpike: Defensive Stance|race=Dwarf,Gnome
accept|Tormus Deepforge|qid=1680|npc=Muren Stormpike|map=Ironforge|mapid=1455|x=70.8|y=90|race=Dwarf,Gnome
turnin|Tormus Deepforge|qid=1680|npc=Tormus Deepforge|map=Ironforge|mapid=1455|x=48.6|y=43.4|race=Dwarf,Gnome
accept|Ironband's Compound|qid=1681|npc=Tormus Deepforge|map=Ironforge|mapid=1455|x=48.6|y=43.4|race=Dwarf,Gnome
level|11|race=Dwarf,Gnome|note=Ironband's Compound lies in eastern Dun Morogh, below Helm's Bed Lake on its south side. Dark Iron Spies (level 8-10) stand along the way, far enough apart to pull one at a time. Ironband's Strongbox is in the basement of the southernmost house; Captain Beld (level 11) stands by it and charges on sight. The box always holds the ore and refills 15 minutes after opening.
complete|Ironband's Compound|qid=1681|map=Dun Morogh|mapid=1426|x=77.9|y=62.3|era=1|note=Collect Umbral Ore from Ironband's Strongbox: Umbral Ore, from Ironband's Strongbox|race=Dwarf,Gnome
turnin|Ironband's Compound|qid=1681|npc=Tormus Deepforge|map=Ironforge|mapid=1455|x=48.6|y=43|race=Dwarf,Gnome
accept|Grey Iron Weapons|qid=1682|npc=Tormus Deepforge|map=Ironforge|mapid=1455|x=48.7|y=43|race=Dwarf,Gnome
turnin|Grey Iron Weapons|qid=1682|npc=Tormus Deepforge|map=Ironforge|mapid=1455|x=48.7|y=43|race=Dwarf,Gnome
level|10|race=NightElf|note=At 10, Kyra Windblade, the warrior trainer in Dolanaar, or Moon Priestess Amara, who patrols the road west of Dolanaar, sends you to Elanaria on the Warrior's Terrace in Darnassus. Any Alliance warrior may take one of the three roads, never two: in Stormwind at 10 anyway? Ilsa Corbin's A Warrior's Training teaches the same stance after one fight in a tavern.
accept|Elanaria|qid=1684|npc=Kyra Windblade|map=Teldrassil|mapid=1438|x=56.1|y=59.3|race=NightElf
turnin|Elanaria|qid=1684|npc=Elanaria|map=Darnassus|mapid=1457|x=57.4|y=35|race=NightElf|note=Elanaria stands on the Warrior's Terrace.
accept|Vorlus Vilehoof|qid=1683|npc=Elanaria|map=Darnassus|mapid=1457|x=57.3|y=34.8|race=NightElf
complete|Vorlus Vilehoof|qid=1683|map=Teldrassil|mapid=1438|x=47.2|y=63.6|era=1|note=Vorlus Vilehoof (level 10, a satyr) stands at a hidden moonwell up a hillside west of Dolanaar. The trail is hard to spot: it starts behind a Gnarlpine camp and climbs in switchbacks lined with lamp posts. The furbolgs below can come in groups. His horn always drops; he returns 5 minutes after dying. Collect Horn of Vorlus from Vorlus Vilehoof|race=NightElf
turnin|Vorlus Vilehoof|qid=1683|npc=Elanaria|map=Darnassus|mapid=1457|x=57.4|y=35|note=Elanaria: Defensive Stance|race=NightElf
accept|The Shade of Elura|qid=1686|npc=Elanaria|map=Darnassus|mapid=1457|x=57.3|y=34.8|race=NightElf
complete|The Shade of Elura|qid=1686|map=Darkshore|mapid=1439|x=32.5|y=44.5|era=1|note=Take the boat from Rut'theran Village to Auberdine. The wreck lies underwater just south of Auberdine's southern pier, where the Menethil boat docks. Open Crates of Elunite on the sea floor around the wreck, by a huge sunken turtle, toward the beach and under the pier until you have eight; every crate holds ore and comes back in 3-5 minutes. The grey Shade of Elura (level 11) drifts around the middle of the wreck and always drops the medallion: target it when you see it, so you can find it after surfacing for air. Watch your breath; Threshers can join in. Collect 8 Elunite Ore from Crate of Elunite: Elunite Ore, from Crates of Elunite; Collect Elura's Medallion from Shade of Elura: Elura's Medallion, from the Shade of Elura|race=NightElf
turnin|The Shade of Elura|qid=1686|npc=Elanaria|map=Darnassus|mapid=1457|x=57.4|y=35|race=NightElf|note=Back on the Warrior's Terrace: Elanaria hands you the Case of Elunite; Mathiel works on the far, south side of the same terrace, easy to miss.
accept|Smith Mathiel|qid=1692|npc=Elanaria|map=Darnassus|mapid=1457|x=57.3|y=34.8|race=NightElf
turnin|Smith Mathiel|qid=1692|npc=Mathiel|map=Darnassus|mapid=1457|x=59|y=45.2|race=NightElf
accept|Weapons of Elunite|qid=1693|npc=Mathiel|map=Darnassus|mapid=1457|x=59|y=45.2|race=NightElf
turnin|Weapons of Elunite|qid=1693|npc=Mathiel|map=Darnassus|mapid=1457|x=59|y=45.2|race=NightElf
level|10|race=Human,Skyborne|note=At 10, Lyria Du Lac, the warrior trainer by the inn in Goldshire, sends you to Harry Burlguard in Stormwind; Ilsa Corbin, the warrior trainer in Stormwind's Old Town, offers it too.
accept|A Warrior's Training|qid=1638|npc=Lyria Du Lac|map=Elwynn Forest|mapid=1429|x=41|y=65.9|race=Human,Skyborne
turnin|A Warrior's Training|qid=1638|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|note=Harry Burlguard and Bartleby are in the Pig and Whistle tavern in Old Town; Bartleby is the drunk at the far end of the bar. Bartleby (level 10) hits harder than his level, so start at full health; he gives up at low health instead of dying. If he wins, he disappears for about three minutes: keep the quest and talk to him again when he is back. A Dwarf, Gnome or Night Elf who took A Warrior's Training from Ilsa Corbin instead of their home road is led through Stormwind from here.
accept|Bartleby the Drunk|qid=1639|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3
turnin|Bartleby the Drunk|qid=1639|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8
accept|Beat Bartleby|qid=1640|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8
complete|Beat Bartleby|qid=1640|map=Stormwind|mapid=1453|x=76.6|y=52.8|note=Kill Bartleby: Beat Bartleby
turnin|Beat Bartleby|qid=1640|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8
accept|Bartleby's Mug|qid=1665|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8
turnin|Bartleby's Mug|qid=1665|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|note=Harry Burlguard: Defensive Stance
accept|Marshal Haggard|qid=1666|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3
turnin|Marshal Haggard|qid=1666|npc=Marshal Haggard|map=Elwynn Forest|mapid=1429|x=84.5|y=69.3|note=Marshal Haggard's manor stands at the south-east edge of the Eastvale Logging Camp in eastern Elwynn, at the end of a short road that does not join the main one.
accept|Dead-tooth Jack|qid=1667|npc=Marshal Haggard|map=Elwynn Forest|mapid=1429|x=84.5|y=69.3
note|Collect Dead-tooth's Key from Dead-Tooth Jack|map=Elwynn Forest|mapid=1429|x=89.4|y=79|era=1|note=Dead-Tooth Jack (level 11) camps in the far south-east of Elwynn. A guard stands beside him and Defias and wolves are spread around the camp (now and then a rarer guard too): clear them one at a time, then kill Jack. He always drops Dead-tooth's Key; open Dead-tooth's Strongbox in the crates by him for Marshal Haggard's Badge. Jack returns 3 minutes after dying, the box 1 minute after opening.
complete|Dead-tooth Jack|qid=1667|map=Elwynn Forest|mapid=1429|x=89.3|y=78.8|era=1|note=Collect Marshal Haggard's Badge from Dead-tooth's Strongbox: Marshal Haggard's Badge, from Dead-tooth's Strongbox
turnin|Dead-tooth Jack|qid=1667|npc=Marshal Haggard|map=Elwynn Forest|mapid=1429|x=84.5|y=69.3
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARRIOR_HEIRLOOM_WEAPON|title=Defensive Stance and a Weapon (Horde)|bracket=10-20|faction=Horde|levels=10-11|zone=The Barrens|confidence=external|source=polestar|classes=WARRIOR
level|10|race=Skyborne|note=At 10, Seena Skybreaker stands with the trainers by Valanaar's west gate. A cultist, Zaal Stormshield, holds her family's shield at the Shrine of Akir.
accept|The Skybreaker Bulwark|qid=94003|npc=Seena Skybreaker|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|race=Skyborne
note|Kill Zaal Stormshield|map=Zephras Isle|mapid=2521|x=56.7|y=50.4|race=Skyborne|note=Head north-west from Valanaar to the Shrine of Akir. Zaal Stormshield stands west of the shrine's approach, among the cult's Guardians, Spiritcallers and Blademasters: pull them one at a time before you take him. He drops the Skybreaker Bulwark.
complete|The Skybreaker Bulwark|qid=94003|map=Zephras Isle|mapid=2521|x=56.7|y=50.4|note=Collect Skybreaker Bulwark from Zaal Stormshield: Skybreaker Bulwark, from Zaal Stormshield|race=Skyborne
turnin|The Skybreaker Bulwark|qid=94003|npc=Seena Skybreaker|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|note=Back to Seena Skybreaker in Valanaar. She teaches Defensive Stance and gives you the Stormforged Protector, a shield to use it with. Uzzek's road below still gives a weapon later, once you reach Kalimdor. Seena Skybreaker: Defensive Stance|race=Skyborne
level|10|race=Orc,Troll,Skyborne|note=At 10, Tarshaw Jaggedscar, the warrior trainer in the barracks of Razor Hill, sends you to Uzzek in the Barrens. Sorek in Orgrimmar's Valley of Honor offers it too. Any Horde warrior may take one of the two roads, never both: heading to Tirisfal Glades at 10 anyway? Austil de Mon in Brill's inn offers the other: one fight by Brill's graveyard for the same stance, then the Agamand crypt for an heirloom weapon.
accept|Veteran Uzzek|qid=1505|npc=Tarshaw Jaggedscar|map=Durotar|mapid=1411|x=54.1|y=42.4|race=Orc,Troll,Skyborne
level|10|race=Tauren|note=At 10, Krang Stonehoof, the warrior trainer of Bloodhoof Village, sends you to Uzzek in the Barrens. Torm Ragetotem in Thunder Bluff offers it too.
accept|Veteran Uzzek|qid=1505|npc=Krang Stonehoof|map=Mulgore|mapid=1412|x=48.2|y=63.8|race=Tauren
turnin|Veteran Uzzek|qid=1505|npc=Uzzek|map=Barrens|mapid=1413|x=61.4|y=21.1|race=Orc,Troll,Tauren,Skyborne|note=Uzzek is easy to miss: he stands under a small canopy by a large tree just west of Far Watch Post, below the road's south side, with the post in sight to his east. Going straight south from the post does not lead to him. From Durotar cross the bridge west; from Mulgore head north past the Crossroads.
accept|Path of Defense|qid=1498|npc=Uzzek|map=Barrens|mapid=1413|x=61.4|y=21.1|race=Orc,Troll,Tauren,Skyborne
complete|Path of Defense|qid=1498|map=Durotar|mapid=1411|x=41.3|y=24.4|era=1|note=You need five Singed Scales. Thunder Lizards (level 9-10) and Lightning Hides (10-11) live down in the Thunder Ridge crevasse in north-west Durotar, south of Orgrimmar: from the Barrens bridge turn left and follow the river north into it. Both drop a scale about four kills in five; both cast Lizard Bolt. Collect 5 Singed Scale from Lightning Hide: Singed Scale, from the lizards|race=Orc,Troll,Tauren,Skyborne
turnin|Path of Defense|qid=1498|npc=Uzzek|map=Barrens|mapid=1413|x=61.4|y=21.1|note=Back to Uzzek under his tree west of Far Watch Post. Uzzek: Defensive Stance|race=Orc,Troll,Tauren,Skyborne
accept|Thun'grim Firegaze|qid=1502|npc=Uzzek|map=Barrens|mapid=1413|x=61.4|y=21.1|race=Orc,Troll,Tauren,Skyborne
turnin|Thun'grim Firegaze|qid=1502|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3|race=Orc,Troll,Tauren,Skyborne|note=Thun'grim Firegaze's hut sits on top of Thorn Hill, east of the Crossroads. Most slopes are too steep: climb the broad ridge on the north or east side.
accept|Forged Steel|qid=1503|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3|race=Orc,Troll,Tauren,Skyborne
complete|Forged Steel|qid=1503|map=Barrens|mapid=1413|x=55|y=26.6|era=1|note=The Stolen Iron Chest stands by a broken wagon in the Razormane camp north-west of Thun'grim Firegaze, north-east of the Crossroads. Two Razormanes guard it and their hunters pull more quilboar: clear them one at a time, then open the chest (it refills within seconds, so a friend can loot it too). Collect Forged Steel Bars from Stolen Iron Chest: Forged Steel Bars, from the Stolen Iron Chest|race=Orc,Troll,Tauren,Skyborne
turnin|Forged Steel|qid=1503|npc=Thun'grim Firegaze|map=Barrens|mapid=1413|x=57.2|y=30.3|race=Orc,Troll,Tauren,Skyborne
level|10|race=Scourge|note=At 10, Austil de Mon, the warrior trainer inside the inn of Brill, sends you to Deathguard Dillinger by the graveyard on Brill's west edge. This road and Uzzek's exclude each other: drop Veteran Uzzek or Path of Defense from your log if you hold one.
accept|Speak with Dillinger|qid=1818|npc=Austil de Mon|map=Tirisfal Glades|mapid=1420|x=61.8|y=52.4|race=Scourge
turnin|Speak with Dillinger|qid=1818|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5|note=Dillinger stands by the graveyard on Brill's west edge. An Orc, Troll, Tauren or Skyborne who took Speak with Dillinger from Austil de Mon instead of Uzzek's road is led through Brill from here.
accept|Ulag the Cleaver|qid=1819|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5
complete|Ulag the Cleaver|qid=1819|map=Tirisfal Glades|mapid=1420|x=59.5|y=48.3|era=1|note=Ulag the Cleaver sleeps in the mausoleum in the graveyard just north of Dillinger. To wake him, click the flat skull plaque on the ground, left of the path to the mausoleum door; the seal lifts and Ulag the Cleaver (level 11, not elite) walks out. Start at full health. Kill Ulag the Cleaver
turnin|Ulag the Cleaver|qid=1819|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5|note=Deathguard Dillinger: Defensive Stance
accept|Speak with Coleman|qid=1820|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5
turnin|Speak with Coleman|qid=1820|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3|note=Coleman Farthing is in the Gallows' End Tavern, the inn on Brill's east side.
accept|Agamand Heirlooms|qid=1821|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3
level|11|note=The four Agamand Weapon Racks are inside the Agamand Family Crypt at the north end of Agamand Mills, north of Brill, one rack per room: one in the lowest room, two in the pair of rooms up the stairs, one in the room above those. The axe rack stands in a dark corner. The crypt's undead come in packs of three or more and return quickly; the ones in the top room are not linked. The axe, dagger and mace racks take 15 minutes to refill after someone loots them.
complete|Agamand Heirlooms|qid=1821|map=Tirisfal Glades|mapid=1420|x=51.7|y=25.7|era=1|note=Collect Agamand Family Axe from Agamand Weapon Rack; Collect Agamand Family Dagger from Agamand Weapon Rack; Collect Agamand Family Mace from Agamand Weapon Rack; Collect Agamand Family Sword from Agamand Weapon Rack
turnin|Agamand Heirlooms|qid=1821|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3
accept|Heirloom Weapon|qid=1822|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3
turnin|Heirloom Weapon|qid=1822|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARRIOR_QUELSERRAR|title=Quel'Serrar|bracket=60|faction=Both|levels=60-60|zone=Feralas|confidence=external|source=polestar|classes=WARRIOR,PALADIN
accept|Foror's Compendium|qid=7507|note=The book is a rare random drop from the bosses of all three Dire Maul wings (Alzzin, Hydrospawn and the rest of the East, Tendris, Illyanna, Kalendris, Immol'thar and the West, King Gordok and the North's guards) and very rarely from the tribute chest; it can be traded, so the auction house may have one. Dire Maul is a five-player dungeon in the ruins of central Feralas: needs a group of five. Right-click the book to start the quest; it stays in your bags. from Nostro's Compendium of Dragon Slaying
turnin|Foror's Compendium|qid=7507|npc=Lorekeeper Lydros|map=Feralas|mapid=1444|x=59.2|y=45.1|era=1|note=Lorekeeper Lydros stands in the Athenaeum, the library at the far end of Dire Maul West, past the Court of the Highborne and the Prison of Immol'thar. The West door needs the Crescent Key, which Pusillin drops in Dire Maul East (he runs; chase him), or a rogue to pick it. Clearing to the library needs your group of five. He takes the book, hands you A Dull and Flat Elven Blade to give straight back, then the Unfired Ancient Blade. Keep that blade: lose it, and you must abandon the quest and take it again. Lorekeeper Lydros, in the Athenaeum
accept|The Forging of Quel'Serrar|qid=7508|npc=Lorekeeper Lydros|map=Feralas|mapid=1444|x=59.2|y=45.1|era=1
turnin|The Forging of Quel'Serrar|qid=7508|npc=Lorekeeper Lydros|map=Feralas|mapid=1444|x=59.2|y=45.1|era=1|note=Lorekeeper Lydros: hand back the Dull and Flat Elven Blade
accept|The Forging of Quel'Serrar|qid=7509|npc=Lorekeeper Lydros|map=Feralas|mapid=1444|x=59.2|y=45.1|era=1
note|Use Unfired Ancient Blade: Unfired Ancient Blade: plant it in her breath|map=Dustwallow Marsh|mapid=1445|x=52.1|y=75.8|era=1|note=Onyxia is the 40-player raid boss of Onyxia's Lair, a cave in the Wyrmbog of southern Dustwallow Marsh; she returns once a week. Tell the raid first. Late in the fight (around 10-15% health, when she has landed again) use the Unfired Ancient Blade to plant it in the path of her fire breath, usually by the main tank's feet. When her breath has heated it, click the Ancient Heated Blade to take the Heated Ancient Blade: from then you have 20 minutes. Her breath can kill you while you plant or pick up the blade; if you die and nobody brings you back before she dies, wait for next week. Planted in the wrong place? Abandon the quest, take it again from Lydros for a new blade.
note|Collect Heated Ancient Blade: click the heated blade on the ground|map=Dustwallow Marsh|mapid=1445|x=52.1|y=75.8|era=1
note|Kill Onyxia|map=Dustwallow Marsh|mapid=1445|x=52.1|y=75.8|era=1|note=Kill Onyxia, then target her corpse and use the Heated Ancient Blade on it before the 20 minutes run out. It becomes the Treated Ancient Blade, with no time limit.
complete|The Forging of Quel'Serrar|qid=7509|map=Dustwallow Marsh|mapid=1445|x=52.1|y=75.8|era=1|note=Use Heated Ancient Blade: Heated Ancient Blade, on her corpse; Collect Treated Ancient Blade
turnin|The Forging of Quel'Serrar|qid=7509|npc=Lorekeeper Lydros|map=Feralas|mapid=1444|x=59.2|y=45.1|era=1|note=Back to Lorekeeper Lydros in the Athenaeum of Dire Maul West: through the West door with the Crescent Key again, and a group to reach the library. Lorekeeper Lydros: Quel'Serrar
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARRIOR_VOODOO_FEATHERS|title=Voodoo Feathers|bracket=50-60|faction=Both|levels=50-52|zone=Swamp of Sorrows|confidence=external|source=polestar|classes=WARRIOR
level|50|factionOnly=Alliance|race=Human,Skyborne|note=At 50, Wu Shen, beside Ilsa Corbin in the warrior trainers' building of Old Town, sends you to the Fallen Hero of the Horde in the Swamp of Sorrows.
accept|A Troubled Spirit|qid=8417|npc=Wu Shen|map=Stormwind|mapid=1453|x=80.5|y=59.8|factionOnly=Alliance|race=Human,Skyborne
level|50|race=Dwarf,Gnome|note=At 50, Kelv Sternhammer, the warrior trainer of Ironforge, sends you to the Fallen Hero of the Horde in the Swamp of Sorrows.
accept|A Troubled Spirit|qid=8417|npc=Kelv Sternhammer|map=Ironforge|mapid=1455|x=70.2|y=90.8|race=Dwarf,Gnome
level|50|race=NightElf|note=At 50, Darnath Bladesinger, the warrior trainer of Darnassus, sends you to the Fallen Hero of the Horde in the Swamp of Sorrows.
accept|A Troubled Spirit|qid=8417|npc=Darnath Bladesinger|map=Darnassus|mapid=1457|x=58.8|y=35.3|race=NightElf
level|50|factionOnly=Horde|race=Orc,Troll,Skyborne|note=At 50, Sorek in the Valley of Honor sends you to the Fallen Hero of the Horde in the Swamp of Sorrows.
accept|A Troubled Spirit|qid=8417|npc=Sorek|map=Orgrimmar|mapid=1454|x=80.3|y=32.3|factionOnly=Horde|race=Orc,Troll,Skyborne
level|50|race=Tauren|note=At 50, Torm Ragetotem, the warrior trainer of Thunder Bluff, sends you to the Fallen Hero of the Horde in the Swamp of Sorrows.
accept|A Troubled Spirit|qid=8417|npc=Torm Ragetotem|map=Thunder Bluff|mapid=1456|x=57.7|y=87.3|race=Tauren
level|50|race=Scourge|note=At 50, Christoph Walker, a warrior trainer of the Undercity, sends you to the Fallen Hero of the Horde in the Swamp of Sorrows.
accept|A Troubled Spirit|qid=8417|npc=Christoph Walker|map=Undercity|mapid=1458|x=47|y=15.4|race=Scourge
level|51|note=The Fallen Hero of the Horde, a ghost, stands in the south-west of the Swamp of Sorrows, at the pass into the Blasted Lands, a short ride south-west of Stonard. Horde: fly to Stonard. Alliance: fly to Nethergarde Keep in the Blasted Lands and ride north through the pass. High-level beasts roam the way.
turnin|A Troubled Spirit|qid=8417|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.2|y=66
accept|Warrior Kinship|qid=8423|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1
level|53|note=Seven Helboars (level 52-53, not elite) roam the north-west of the Blasted Lands, south-west of Nethergarde Keep; some stand near the ogres on the mountainside by the road. They charge from 25 yards and cast Fire Nova. They share spawn points with the Felbeasts and scorpids: if no boars are around, kill those and boars may appear instead. Back in 5 minutes.
complete|Warrior Kinship|qid=8423|map=Blasted Lands|mapid=1419|x=49.8|y=42.7|era=1|note=Kill 7 Helboar
level|51
turnin|Warrior Kinship|qid=8423|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.2|y=66
accept|War on the Shadowsworn|qid=8424|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1
level|53|note=The Shadowsworn camp around the mouth of the Serpent's Coil cave, south of Nethergarde Keep on the way to the Dark Portal. You need 20 Adepts (level 52-53, they leech blood and heal hurt allies: kill them first), 10 Cultists (51-52, they throw from range, so close in) and 20 Thugs (52-53, Thrash and Kick). Thugs can run short before the others: kill every Shadowsworn you pass.
complete|War on the Shadowsworn|qid=8424|map=Blasted Lands|mapid=1419|x=65|y=38.2|era=1|note=Kill 20 Shadowsworn Adept; Kill 10 Shadowsworn Cultist; Kill 20 Shadowsworn Thug
level|51
turnin|War on the Shadowsworn|qid=8424|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.2|y=66
accept|Voodoo Feathers|qid=8425|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1
level|51|note=You need two feathers of each colour from the six Atal'ai troll guardians (level 51-52, elite) on the Sunken Temple's balcony, who hold the barrier in front of Jammal'an the Prophet: Gasher and Zul'Lor drop the amber, Hukku and Mijan the blue, Zolo and Loro the green, every kill; each player on the quest loots their own set. The Sunken Temple is a five-player dungeon: needs a group of five. It lies in the Pool of Tears in eastern Swamp of Sorrows: climb the temple's outer steps, dive into the flooded hall and follow the stairs down to the entrance. Inside, reach the balcony by the stairs or the path on the right, not the spiral stairs. Hukku calls guardians and casts Shadow Bolt Volley and Curse of Blood; Mijan heals the others (Renew, a Healing Ward, Healing Wave below half health): kill her or her ward fast; Zul'Lor cleaves.
complete|Voodoo Feathers|qid=8425|map=Swamp of Sorrows|mapid=1435|x=69.9|y=53.6|era=1|note=Collect 2 Amber Voodoo Feather: Amber Voodoo Feather, from Gasher and Zul'Lor; Collect 2 Blue Voodoo Feather: Blue Voodoo Feather, from Hukku and Mijan; Collect 2 Green Voodoo Feather: Green Voodoo Feather, from Zolo and Loro
turnin|Voodoo Feathers|qid=8425|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1|note=In Classic the Fallen Hero let you choose the Diamond Flask, the Fury Visor or the Razorsteel Shoulders here. Forever's change notes say the choice is gone, though its quest page still lists three unnamed rewards: look at the reward window before you hand in.
]==], "builtin")

J:RegisterText([==[
#guide|id=CS_CLASS_WARRIOR_WHIRLWIND_WEAPON|title=Whirlwind Weapon|bracket=30-40|faction=Both|levels=30-40|zone=The Barrens|confidence=external|source=polestar|classes=WARRIOR
level|30|factionOnly=Alliance|race=Human,NightElf,Skyborne|note=At 30, Wu Shen, beside Ilsa Corbin in the warrior trainers' building of Old Town, sends you to Klannoc Macleod on Fray Island in the Barrens.
accept|The Islander|qid=1718|npc=Wu Shen|map=Stormwind|mapid=1453|x=80.5|y=59.8|factionOnly=Alliance|race=Human,NightElf,Skyborne
level|30|race=Dwarf,Gnome|note=At 30, Kelv Sternhammer, the warrior trainer of Ironforge, sends you to Klannoc Macleod on Fray Island in the Barrens.
accept|The Islander|qid=1718|npc=Kelv Sternhammer|map=Ironforge|mapid=1455|x=70.2|y=90.8|race=Dwarf,Gnome
level|30|factionOnly=Horde|race=Orc,Troll,Skyborne|note=At 30, Sorek in the Valley of Honor sends you to Klannoc Macleod on Fray Island in the Barrens.
accept|The Islander|qid=1718|npc=Sorek|map=Orgrimmar|mapid=1454|x=80.3|y=32.3|factionOnly=Horde|race=Orc,Troll,Skyborne
level|30|race=Tauren|note=At 30, Torm Ragetotem, the warrior trainer of Thunder Bluff, sends you to Klannoc Macleod on Fray Island in the Barrens.
accept|The Islander|qid=1718|npc=Torm Ragetotem|map=Thunder Bluff|mapid=1456|x=57.7|y=87.3|race=Tauren
level|30|race=Scourge|note=At 30, Baltus Fowler, a warrior trainer of the Undercity, sends you to Klannoc Macleod on Fray Island in the Barrens.
accept|The Islander|qid=1718|npc=Baltus Fowler|map=Undercity|mapid=1458|x=47.2|y=17.1|race=Scourge
turnin|The Islander|qid=1718|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1|note=Fly to Ratchet and go south along the Merchant Coast. Fray Island lies offshore to the south-east: wade across on the shallow sand bar; off it the water is deep and fatigue sets in. Klannoc Macleod stands by the arena.
level|32
accept|The Affray|qid=1719|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1
goto|the grate|map=Barrens|mapid=1413|x=68.6|y=48.7|era=1|radius=30|note=There are 10 minutes, and the grate in the middle of the crowd starts it: Twiggy Flathead announces the challengers (level 26-27), who come one at a time, 15-20 seconds apart, and only while you stand near the grate. Off the grate between kills there is time to eat or bandage. Six of them, then Big Will (level 33, not elite) walks out; he stays neutral until attacked. Demoralizing Shout sends the challengers running and more of them pile in at once. If nothing starts, stepping off and on the grate again, or taking the quest again, restarts it.
complete|The Affray|qid=1719|map=Barrens|mapid=1413|x=68.6|y=48.7|era=1|note=Kill Big Will
turnin|The Affray|qid=1719|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1|note=Klannoc Macleod: Berserker Stance
accept|The Windwatcher|qid=1791|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1
level|39|note=Bath'rah the Windwatcher camps by ruins on the east bank of the river that runs past Tarren Mill, a short walk north-east of the town, just over the border in Alterac Mountains; his cauldron stands beside him. Horde: fly to Tarren Mill. Alliance: fly to Southshore and go north along the river; Tarren Mill's guards are level 42 elites, so keep away from the town. Accepting Cyclonian gives you Bath'rah's Parchment, the list of what he needs: 8 Liferoot, 30 Bloodscalp Tusks and the Essence of the Exile from his cauldron. The cauldron's Essence of the Exile is not a quest you take: it never shows in your quest log. Come back with its charms and hand them in at the cauldron.
turnin|The Windwatcher|qid=1791|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
accept|Cyclonian|qid=1712|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
level|40|note=You need 8 Liferoot. Herbalists pick it by rivers and lakes in the Wetlands, Arathi Highlands and Stranglethorn Vale; otherwise the auction house. Herb vendors keep only one at a time and restock every two hours: Bernard Gump and Maria Lumere in Stormwind, Antonio Perelli on the road in eastern Elwynn, Jeeda at Sun Rock Retreat in Stonetalon, Montarr in Thousand Needles. Kurzen Medicine Men in northern Stranglethorn drop one about one kill in twelve.
complete|Cyclonian|qid=1712|map=Alterac Mountains|mapid=1416|x=79.8|y=61.5|era=1|note=Collect 8 Liferoot
level|40|note=You need 30 tusks. Every Bloodscalp troll (level 33-37) of north-west Stranglethorn drops one about one kill in three, so plan on some 80 kills: the camps and ruins north and north-west of Grom'gol Base Camp and around the Bal'lal Ruins on the coast. They enrage below 30% health and the Warriors disarm; back in 5 minutes.
complete|Cyclonian|qid=1712|map=Stranglethorn Vale|mapid=1434|x=31.8|y=12.9|era=1|note=Collect 30 Bloodscalp Tusk from Bloodscalp Scavenger
level|38|note=The cauldron wants 8 of each charm, 24 in all, and each exile drops its charm about one kill in three, so plan on some 70 kills. All are level 38-39, not elite: the guide waits for level 38 first, and a friend helps. Burning Exiles (fire) by the Circle of West Binding in the north-west, north-west of Refuge Pointe; Thundering Exiles (air) by the Circle of Outer Binding south-east of Refuge Pointe, casting Lightning Bolt from 40 yards; Cresting Exiles (water) by the Circle of East Binding, north-west of Hammerfall, with Frost Nova. About a dozen of each, back in under 7 minutes. The charms trade and sell on the auction house; using one banishes another kind of exile for a while (Burning on Thundering, Thundering on Cresting, Cresting on Burning).
note|Collect 8 Burning Charm from Burning Exile: Burning Charm, from Burning Exiles|map=Arathi Highlands|mapid=1417|x=25.6|y=30.4|era=1
note|Collect 8 Thundering Charm from Thundering Exile: Thundering Charm, from Thundering Exiles|map=Arathi Highlands|mapid=1417|x=50.4|y=50.8|era=1
note|Collect 8 Cresting Charm from Cresting Exile: Cresting Charm, from Cresting Exiles|map=Arathi Highlands|mapid=1417|x=65.4|y=31|era=1
level|39|note=Click Bath'rah's Cauldron with the 24 charms in your bags and Cyclonian in your log. Its window asks for the charms straight away, with nothing to accept: Continue, then Complete, and it hands you the Essence of the Exile.
turnin|Essence of the Exile|qid=1714|npc=Bath'rah's Cauldron|map=Alterac Mountains|mapid=1416|x=79.3|y=66.8|era=1|note=Bath'rah's Cauldron: Essence of the Exile
complete|Cyclonian|qid=1712|map=Alterac Mountains|mapid=1416|x=80.5|y=66.9|era=1|note=Collect Essence of the Exile: Essence of the Exile, from the cauldron by Bath'rah the Windwatcher
turnin|Cyclonian|qid=1712|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9|note=Back to Bath'rah the Windwatcher. Accepting The Summoning starts his ritual, and Cyclonian appears just north of his camp. Cyclonian is elite (level 40): grouping up is encouraged; it needs a group of two or three around level 40. It deals nature damage (a Nature Protection Potion soaks it), whirls, and Knock Away throws you far while it heals itself as you run back: fight with your back to a slope or rock. The Whirlwind Heart always drops. If the fight fails Bath'rah the Windwatcher stops answering: abandon The Summoning and take it again for a new summon; the earlier items are not needed again.
level|39
accept|The Summoning|qid=1713|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
note|Kill Cyclonian|map=Alterac Mountains|mapid=1416|x=80.3|y=62.1|era=1
complete|The Summoning|qid=1713|map=Alterac Mountains|mapid=1416|x=80.3|y=62.1|era=1|note=Collect Whirlwind Heart from Cyclonian: Whirlwind Heart, from Cyclonian
turnin|The Summoning|qid=1713|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
accept|Whirlwind Weapon|qid=1792|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9
turnin|Whirlwind Weapon|qid=1792|npc=Bath'rah the Windwatcher|map=Alterac Mountains|mapid=1416|x=80.3|y=66.9|note=Bath'rah the Windwatcher: Whirlwind Axe, Sword or Warhammer
]==], "builtin")

