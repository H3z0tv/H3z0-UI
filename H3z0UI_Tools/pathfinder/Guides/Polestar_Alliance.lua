-- Generated from Polestar 0.4.4.2 (https://github.com/fitzforge/polestar), GPL-3.0: route order, steps, tips, quest IDs, NPCs and
-- coordinates (its data folders' notices: EG Link CC BY 4.0, CMaNGOS, VMaNGOS/pfQuest, ForeverTDB, QuestieDB and the game's tables).
-- Converted to Pathfinder's guide format. Do not edit by hand: convert the next Polestar release again.

local J = H3z0UI_SB.Journey

J:RegisterText([==[
#guide|id=AP_ALLIANCE_DWARF_01_DUN_MOROGH|title=Dun Morogh|bracket=1-10|faction=Alliance|levels=1-14|zone=Dun Morogh|confidence=external|source=polestar|races=Dwarf|next=AP_ALLIANCE_02_WESTFALL
accept|Dwarven Outfitters|qid=179|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=You start in front of Anvilmar, the stone hall at the north end of the valley. Sten Stoutarm waits outside the door.
complete|Dwarven Outfitters|qid=179|map=Dun Morogh|mapid=1426|x=28.6|y=72.2|era=1|note=Ragged Young Wolves roam the snow just south of Anvilmar. Collect 8 Tough Wolf Meat from Ragged Young Wolf
turnin|Dwarven Outfitters|qid=179|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2
accept|Coldridge Valley Mail Delivery|qid=233|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2
accept|Simple Rune|qid=3106|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Simple Rune|race=Dwarf|class=WARRIOR
accept|Consecrated Rune|qid=3107|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Consecrated Rune|class=PALADIN
accept|Etched Rune|qid=3108|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: a rune for Thorgas Grimson|class=HUNTER
accept|Encrypted Rune|qid=3109|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Encrypted Rune|race=Dwarf|class=ROGUE
accept|Hallowed Rune|qid=3110|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Hallowed Rune|race=Dwarf|class=PRIEST
accept|Archaic Rune|qid=98581|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: read the Archaic Rune|class=SHAMAN
accept|A New Threat|qid=170|npc=Balir Frosthammer|map=Dun Morogh|mapid=1426|x=29.6|y=71.3|note=Balir Frosthammer, next to Sten Stoutarm
turnin|Simple Rune|qid=3106|npc=Thran Khorman|map=Dun Morogh|mapid=1426|x=28.8|y=67.3|note=Thran Khorman, the warrior trainer; inside|race=Dwarf|class=WARRIOR
turnin|Consecrated Rune|qid=3107|npc=Bromos Grummner|map=Dun Morogh|mapid=1426|x=28.8|y=68.3|note=Bromos Grummner, the paladin trainer|class=PALADIN
turnin|Etched Rune|qid=3108|npc=Thorgas Grimson|map=Dun Morogh|mapid=1426|x=29.1|y=67.4|note=Thorgas Grimson, the hunter trainer|class=HUNTER
turnin|Encrypted Rune|qid=3109|npc=Solm Hargrin|map=Dun Morogh|mapid=1426|x=28.4|y=67.5|note=Solm Hargrin, the rogue trainer|race=Dwarf|class=ROGUE
turnin|Hallowed Rune|qid=3110|npc=Branstock Khalder|map=Dun Morogh|mapid=1426|x=28.6|y=66.4|note=Branstock Khalder, the priest trainer|race=Dwarf|class=PRIEST
turnin|Archaic Rune|qid=98581|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Teo Hammerstorm, inside Anvilmar|class=SHAMAN
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Inside Anvilmar
accept|Beginnings|qid=1599|npc=Alamar Grimm|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Alamar Grimm, inside Anvilmar|class=WARLOCK
complete|A New Threat|qid=170|map=Dun Morogh|mapid=1426|x=24.3|y=71|era=1|note=Rockjaw Troggs and Burly Rockjaw Troggs dig all over the valley floor south of Anvilmar. Kill 6 Rockjaw Trogg; Kill 6 Burly Rockjaw Trogg
turnin|A New Threat|qid=170|npc=Balir Frosthammer|map=Dun Morogh|mapid=1426|x=29.6|y=71.3
accept|A Refugee's Quandary|qid=3361|npc=Felix Whindlebolt|map=Dun Morogh|mapid=1426|x=28.4|y=67.6|note=Felix Whindlebolt, by the door of Anvilmar; inside
turnin|Coldridge Valley Mail Delivery|qid=233|npc=Talin Keeneye|map=Dun Morogh|mapid=1426|x=22.6|y=71.4|note=Talin Keeneye's camp is at the west end of the valley. Felix's Box lies in the snow south of it, his Chest by the troll cave and his Bucket of Bolts east of the cave: grab them as you pass.
accept|The Boar Hunter|qid=183|npc=Talin Keeneye|map=Dun Morogh|mapid=1426|x=22.6|y=71.4
accept|Coldridge Valley Mail Delivery|qid=234|npc=Talin Keeneye|map=Dun Morogh|mapid=1426|x=22.6|y=71.4
complete|The Boar Hunter|qid=183|map=Dun Morogh|mapid=1426|x=22.7|y=72.4|era=1|note=Small Crag Boars graze around Talin Keeneye's camp and along the west side of the valley. Kill 12 Small Crag Boar
turnin|The Boar Hunter|qid=183|npc=Talin Keeneye|map=Dun Morogh|mapid=1426|x=22.6|y=71.4
turnin|Coldridge Valley Mail Delivery|qid=234|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7|note=Grelin Whitebeard and Nori Pridedrift camp at the south-west edge of the valley, below the troll cave.
accept|The Troll Cave|qid=182|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
complete|The Troll Cave|qid=182|map=Dun Morogh|mapid=1426|x=25.9|y=78.3|era=1|note=Frostmane Troll Whelps fill the slopes south and east of Grelin Whitebeard's camp. Kill 14 Frostmane Troll Whelp
complete|A Refugee's Quandary|qid=3361|map=Dun Morogh|mapid=1426|x=26.3|y=79.3|era=1|note=Collect Felix's Bucket of Bolts; Collect Felix's Chest; Collect Felix's Box
complete|Beginnings|qid=1599|map=Dun Morogh|mapid=1426|x=29.1|y=81.2|era=1|note=Collect 3 Feather Charm from Frostmane Novice: Feather Charms, from the Frostmane Novices|class=WARLOCK
turnin|The Troll Cave|qid=182|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
accept|The Stolen Journal|qid=218|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
accept|Scalding Mornbrew Delivery|qid=3364|npc=Nori Pridedrift|map=Dun Morogh|mapid=1426|x=24.9|y=75.9|note=Nori Pridedrift: timed, five minutes to reach Durnan Furcutter in Anvilmar
turnin|Scalding Mornbrew Delivery|qid=3364|npc=Durnan Furcutter|map=Dun Morogh|mapid=1426|x=28.7|y=66.5|note=The Scalding Mornbrew lasts five minutes: go straight north to Durnan Furcutter inside Anvilmar. Durnan Furcutter, inside Anvilmar; below ground
accept|Bring Back the Mug|qid=3365|npc=Durnan Furcutter|map=Dun Morogh|mapid=1426|x=28.7|y=66.5
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.7|y=66.4|note=Level 4 spells
turnin|Beginnings|qid=1599|npc=Alamar Grimm|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Alamar Grimm: Summon Imp|class=WARLOCK
accept|Call of Earth|qid=94373|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Teo Hammerstorm, inside Anvilmar|class=SHAMAN
turnin|A Refugee's Quandary|qid=3361|npc=Felix Whindlebolt|map=Dun Morogh|mapid=1426|x=28.4|y=67.6|note=Felix Whindlebolt, at the door on the way out; inside
goto|The troll cave|map=Dun Morogh|mapid=1426|x=26.9|y=80|radius=30
complete|The Stolen Journal|qid=218|map=Dun Morogh|mapid=1426|x=30.5|y=80.2|era=1|note=Grik'nir the Cold is inside the troll cave east of Grelin Whitebeard's camp, not on the hill above it: go in at the mouth and follow the tunnel to the back. Collect Grelin Whitebeard's Journal from Grik'nir the Cold: Grelin Whitebeard's Journal; below ground
turnin|Bring Back the Mug|qid=3365|npc=Nori Pridedrift|map=Dun Morogh|mapid=1426|x=24.9|y=75.9|note=Nori Pridedrift, next to him
complete|Call of Earth|qid=94373|map=Dun Morogh|mapid=1426|x=25.9|y=78.3|era=1|note=Collect 2 Iceclaw Bear Pendant from Frostmane Troll Whelp: Iceclaw Bear Pendants, from the Frostmane Troll Whelps on the slopes above the camp|class=SHAMAN
turnin|The Stolen Journal|qid=218|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
accept|Senir's Observations|qid=282|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
accept|Grund and Gozwin|qid=97277|npc=Grund Drokda|map=Dun Morogh|mapid=1426|x=28.6|y=67.6|era=1|note=Back north to Anvilmar on the way to the tunnel: Grund Drokda stands by Felix Whindlebolt at its door. Gozwin's camp is in the hills just north-west; the Snow Leopard Prowler (level 6) prowls around it. Grund Drokda, inside
complete|Grund and Gozwin|qid=97277|map=Dun Morogh|mapid=1426|x=27.2|y=62.8|era=1|note=Collect Gozwin's Mechanic's Log: Gozwin's Mechanic's Log, in the camp; Kill Snow Leopard Prowler
turnin|Grund and Gozwin|qid=97277|npc=Grund Drokda|map=Dun Morogh|mapid=1426|x=28.6|y=67.4|era=1
accept|In Favor of the Light|qid=5626|npc=Branstock Khalder|map=Dun Morogh|mapid=1426|x=28.6|y=66.4|note=Anvilmar is on the way north from Grelin Whitebeard's camp to the tunnel: Branstock Khalder, the priest trainer inside, sends priests of level 5 to Maxan Anvol in Kharanos. Branstock Khalder, inside Anvilmar|class=PRIEST
turnin|Call of Earth|qid=94373|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|class=SHAMAN|note=Back to Teo Hammerstorm in Anvilmar. He gives you the Earth Sapta: take the rubble-marked path that climbs west from the south of the valley to the Spirit Stone on the ridge, drink the Sapta beside it and speak to the Minor Manifestation of Earth, then bring its Rough Quartz back to Teo.
accept|Call of Earth|qid=94374|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|class=SHAMAN
note|Use Earth Sapta: Earth Sapta, beside the Spirit Stone|map=Dun Morogh|mapid=1426|x=25|y=62.4|era=1|class=SHAMAN
turnin|Call of Earth|qid=94374|npc=Minor Manifestation of Earth|map=Dun Morogh|mapid=1426|x=24.8|y=61.8|era=1|class=SHAMAN
accept|Call of Earth|qid=94375|npc=Minor Manifestation of Earth|map=Dun Morogh|mapid=1426|x=24.8|y=61.8|era=1|class=SHAMAN
turnin|Call of Earth|qid=94375|npc=Teo Hammerstorm|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Teo Hammerstorm: Stoneskin Totem and your Earth Totem|class=SHAMAN
turnin|Senir's Observations|qid=282|npc=Mountaineer Thalos|map=Dun Morogh|mapid=1426|x=33.4|y=71.9|note=Mountaineer Thalos guards the tunnel out of the valley, east of Anvilmar; Hands Springsprocket stands beside him at its mouth.
accept|Senir's Observations|qid=420|npc=Mountaineer Thalos|map=Dun Morogh|mapid=1426|x=33.4|y=71.9
accept|The Adventurer|qid=96628|npc=Mountaineer Thalos|map=Dun Morogh|mapid=1426|x=33.4|y=71.9
accept|Supplies to Tannok|qid=2160|npc=Hands Springsprocket|map=Dun Morogh|mapid=1426|x=33.8|y=72.2
turnin|Senir's Observations|qid=420|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8|note=Follow the road through the tunnel and north-east to Kharanos. Start outside: Senir Whitebeard and Eric's campfire are in front of the Thunderbrew Distillery.
accept|Secure the Mountain|qid=98322|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8
turnin|The Adventurer|qid=96628|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Sit by Eric's campfire (type /sit) and wait for the buff. With a profession learned, Eric also offers its Camping 101, which its trainer takes: blacksmithing with Tognus Flintfire and First Aid with Thamner Pol in Kharanos, mining and engineering at Steelgrill's Depot, fishing with Paxton Ganter by Brewnall Village, herbalism, skinning, leatherworking and tailoring in Ironforge. In Ironforge the alchemy and enchanting trainers give their own. Eric Brighthammer: The Adventurer
accept|The Great Outdoors|qid=96608|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9
complete|The Great Outdoors|qid=96608|note=Sit near the campfire (Optional); Gain the Boosted Rest buff
turnin|The Great Outdoors|qid=96608|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9
accept|Camping 101: Cooking|qid=96629|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9
accept|Camping 101: First Aid|qid=96047|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Thamner Pol takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Thamner Pol in the Thunderbrew Distillery
accept|Camping 101: Mining|qid=96046|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Yarr Hammerstone takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Yarr Hammerstone at Steelgrill's Depot
accept|Camping 101: Engineering|qid=96058|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Bronk Guzzlegear takes it once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Bronk Guzzlegear at Steelgrill's Depot
accept|Camping 101: Herbalism|qid=96055|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Reyna Stonebranch takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Reyna Stonebranch in Ironforge
accept|Camping 101: Skinning|qid=96056|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Balthus Stoneflayer takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Balthus Stoneflayer in Ironforge
accept|Camping 101: Leatherworking|qid=96031|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Gretta Finespindle takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Gretta Finespindle in Ironforge
accept|Camping 101: Tailoring|qid=96057|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Uthrar Threx takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Uthrar Threx in Ironforge
accept|Camping 101: Fishing|qid=96050|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Paxton Ganter takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Paxton Ganter by Brewnall Village
accept|Flintfire's Shipment|qid=98321|npc=Tognus Flintfire|map=Dun Morogh|mapid=1426|x=45.2|y=51.9|note=Tharek Blackstone works the forge west of the distillery. Then go in: Tannok Frosthammer, the innkeeper, Maxan Anvol and Ragnar Thunderbrew. Gremlock Pilsnor's Cooking lesson waits for the return with the ribs, when the copper is there for it. Tognus Flintfire, below ground
accept|Tools for Steelgrill|qid=400|npc=Tharek Blackstone|map=Dun Morogh|mapid=1426|x=46|y=51.8
accept|Beer Basted Boar Ribs|qid=384|npc=Ragnar Thunderbrew|map=Dun Morogh|mapid=1426|x=46.7|y=52.4
turnin|Supplies to Tannok|qid=2160|npc=Tannok Frosthammer|map=Dun Morogh|mapid=1426|x=47.2|y=52.1|note=Tannok Frosthammer, inside
accept|Dawn in the Mountains|qid=99158|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Maxan Anvol, upstairs
turnin|In Favor of the Light|qid=5626|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Maxan Anvol, upstairs|class=PRIEST
accept|Garments of the Light|qid=5625|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Maxan Anvol: heal Mountaineer Dolf south of Kharanos|class=PRIEST
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Last: some classes' trainers stand outside
accept|Camping 101: Blacksmithing|qid=96044|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Tognus Flintfire takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Tognus Flintfire, in the cellar west of the distillery
complete|Camping 101: Blacksmithing|qid=96044|map=Dun Morogh|mapid=1426|x=45.3|y=51.9|era=1|note=Raise your blacksmithing skill to 20: talk to the trainer
turnin|Camping 101: Blacksmithing|qid=96044|npc=Tognus Flintfire|map=Dun Morogh|mapid=1426|x=45.2|y=51.9|note=Tognus Flintfire, below ground
complete|Camping 101: First Aid|qid=96047|map=Dun Morogh|mapid=1426|x=47.2|y=52.6|era=1|note=Raise your first aid skill to 20: talk to the trainer
turnin|Camping 101: First Aid|qid=96047|npc=Thamner Pol|map=Dun Morogh|mapid=1426|x=47.2|y=52.5|note=Thamner Pol, inside the distillery
accept|Stocking Jetsteam|qid=317|npc=Pilot Bellowfiz|map=Dun Morogh|mapid=1426|x=49.3|y=48.4|note=Follow the road north-east from Kharanos to the depot below the Ironforge road.
accept|The Grizzled Den|qid=313|npc=Pilot Stonegear|map=Dun Morogh|mapid=1426|x=49.5|y=48.5
turnin|Tools for Steelgrill|qid=400|npc=Beldin Steelgrill|map=Dun Morogh|mapid=1426|x=50.4|y=49
accept|Ammo for Rumbleshot|qid=5541|npc=Loslor Rudge|map=Dun Morogh|mapid=1426|x=50|y=49.4|note=Loslor Rudge, beside him
complete|Camping 101: Mining|qid=96046|map=Dun Morogh|mapid=1426|x=50|y=50.3|era=1|note=Raise your mining skill to 20: talk to the trainer
turnin|Camping 101: Mining|qid=96046|npc=Yarr Hammerstone|map=Dun Morogh|mapid=1426|x=50|y=50.3|note=Yarr Hammerstone, at the depot
complete|Camping 101: Engineering|qid=96058|map=Dun Morogh|mapid=1426|x=50.2|y=50.4|era=1|note=Raise your engineering skill to 20: talk to the trainer
turnin|Camping 101: Engineering|qid=96058|npc=Bronk Guzzlegear|map=Dun Morogh|mapid=1426|x=50.1|y=50.4|note=Bronk Guzzlegear, beside Yarr Hammerstone
turnin|Secure the Mountain|qid=98322|npc=Mountaineer Gretchen|map=Dun Morogh|mapid=1426|x=44|y=57|note=Gretchen camps just outside the Grizzled Den, the wendigo cave south-west of Kharanos. The den comes after Brewnall Village, once its level 8 Elder Wendigos and Shamans are no longer above you.
accept|Secure the Mountain|qid=98319|npc=Mountaineer Gretchen|map=Dun Morogh|mapid=1426|x=44|y=57
complete|Ammo for Rumbleshot|qid=5541|map=Dun Morogh|mapid=1426|x=44.1|y=57|era=1|note=The Ammo Crate sits next to Mountaineer Gretchen, south of the Grizzled Den. Collect Rumbleshot's Ammo from Ammo Crate: Rumbleshot's Ammo: the Ammo Crate
turnin|Ammo for Rumbleshot|qid=5541|npc=Hegnar Rumbleshot|map=Dun Morogh|mapid=1426|x=40.6|y=65.1|note=Hegnar Rumbleshot camps south-west of it, by the road to Coldridge.
complete|Stocking Jetsteam|qid=317|map=Dun Morogh|mapid=1426|x=41.9|y=66.8|era=1|note=Crag Boars and Young Black Bears roam the fields from Rumbleshot's camp north-east to Kharanos and the depot: kill them on the walk back. Collect 2 Thick Bear Fur from Young Black Bear; Collect 4 Chunk of Boar Meat from Crag Boar
complete|Beer Basted Boar Ribs|qid=384|map=Dun Morogh|mapid=1426|x=42.4|y=65.4|era=1|note=Collect 6 Crag Boar Rib from Crag Boar
complete|Garments of the Light|qid=5625|map=Dun Morogh|mapid=1426|x=45.8|y=54.6|era=1|note=Mountaineer Dolf kneels wounded on the ridge between two low walls just south of Kharanos, across the road from the hunter pet trainer, on the walk back from Rumbleshot's camp. Cast Lesser Heal (Rank 2) on him, then Power Word: Fortitude: Rank 1 of Lesser Heal does not count. Kill Mountaineer Dolf: Heal and fortify Mountaineer Dolf|class=PRIEST
note|Buy Rhapsody Malt from Innkeeper Belm|map=Dun Morogh|mapid=1426|x=47.3|y=52.4|note=Kill the Crag Boars on the way: their ribs drop before you have Ragnar Thunderbrew's quest and count toward it. Back in the distillery: Gremlock Pilsnor teaches Cooking, then the ribs go to Ragnar Thunderbrew. Rhapsody Malt, from Innkeeper Belm; upstairs
train|Train at your class trainer|npc=Gremlock Pilsnor|map=Dun Morogh|mapid=1426|x=47.6|y=52.4|note=Gremlock Pilsnor: Camping 101 asks you to learn it; below ground
complete|Camping 101: Cooking|qid=96629|map=Dun Morogh|mapid=1426|x=47.7|y=52.3|era=1|note=Gremlock Pilsnor
turnin|Camping 101: Cooking|qid=96629|npc=Gremlock Pilsnor|map=Dun Morogh|mapid=1426|x=47.6|y=52.4
turnin|Beer Basted Boar Ribs|qid=384|npc=Ragnar Thunderbrew|map=Dun Morogh|mapid=1426|x=46.7|y=52.4
turnin|Garments of the Light|qid=5625|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Maxan Anvol, upstairs: Friar's Robes of the Light|class=PRIEST
home|Thunderbrew Distillery|npc=Innkeeper Belm|map=Dun Morogh|mapid=1426|x=47.3|y=52.4|note=Upstairs
turnin|Stocking Jetsteam|qid=317|npc=Pilot Bellowfiz|map=Dun Morogh|mapid=1426|x=49.3|y=48.4|note=The pilots stand at the depot; Razzle Sprysprocket is on the road back west, north of Kharanos.
accept|Evershine|qid=318|npc=Pilot Bellowfiz|map=Dun Morogh|mapid=1426|x=49.3|y=48.4
accept|Operation Recombobulation|qid=412|npc=Razzle Sprysprocket|map=Dun Morogh|mapid=1426|x=45.8|y=49.3|note=Razzle Sprysprocket, on the way back; below ground
accept|Frosthowl|qid=98326|npc=Gretta Ganter|map=Dun Morogh|mapid=1426|x=31.4|y=44.7|note=Brewnall Village sits on the lake west of Kharanos. Gretta Ganter's dock is the first stop; Rejold Barleybrew and Marleth Barleybrew are in the village beyond it. Gretta Ganter, on the dock
accept|Bitter Rivals|qid=310|npc=Marleth Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.5
turnin|Evershine|qid=318|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
accept|The Perfect Stout|qid=315|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
accept|A Favor for Evershine|qid=319|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
complete|A Favor for Evershine|qid=319|map=Dun Morogh|mapid=1426|x=30.2|y=42.3|era=1|note=Ice Claw Bears, Elder Crag Boars and Snow Leopards roam the hills around the lake and Brewnall Village. Kill 6 Ice Claw Bear; Kill 8 Elder Crag Boar; Kill 8 Snow Leopard
turnin|A Favor for Evershine|qid=319|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
accept|Return to Bellowfiz|qid=320|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
goto|Grizzled Den|map=Dun Morogh|mapid=1426|x=42.6|y=54.7|radius=30|note=Back to the Grizzled Den, the wendigo cave south-west of Kharanos where Mountaineer Gretchen camps. Flintfire's shipments lie on the cave floor, Mountaineer Cornelius is missing deep inside, and Frosthowl (level 9) keeps the Sack of Fish at the back. Careful: Wendigos, Elder Wendigos and Wendigo Shamans (up to level 8) stand close together inside the cave, so fights easily pull several at once; drawing them out one at a time with ranged attacks avoids this.
complete|Flintfire's Shipment|qid=98321|map=Dun Morogh|mapid=1426|x=41.7|y=52.9|era=1|note=Collect 8 Flintfire's Shipment
complete|Frosthowl|qid=98326|map=Dun Morogh|mapid=1426|x=39.3|y=48.8|era=1|note=Collect Sack of Fish from Frosthowl: Sack of Fish: Frosthowl, at the back
complete|The Grizzled Den|qid=313|map=Dun Morogh|mapid=1426|x=39.3|y=48.8|era=1|note=Collect 8 Wendigo Mane from Frosthowl
goto|Mountaineer Cornelius|map=Dun Morogh|mapid=1426|x=42.9|y=49.6|era=1|radius=30
complete|Secure the Mountain|qid=98319|note=Mountaineer Cornelius found
turnin|Secure the Mountain|qid=98319|npc=Mountaineer Gretchen|map=Dun Morogh|mapid=1426|x=44|y=57
accept|Secure the Mountain|qid=98323|npc=Mountaineer Gretchen|map=Dun Morogh|mapid=1426|x=44|y=57
turnin|Secure the Mountain|qid=98323|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8|note=Senir Whitebeard stands by Eric's campfire in front of the Thunderbrew Distillery; Tognus Flintfire is in the cellar west of it. Jarven Thunderbrew guards the Thunder Ale barrels in the distillery basement. Buy a Thunder Ale from Innkeeper Belm, click the guarded barrel, then hand the ale to Jarven Thunderbrew from his quest window (there is no quest to accept); after that, the unguarded barrel takes the Barleybrew Scalder.
accept|Frostmane Hold|qid=287|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8
turnin|Flintfire's Shipment|qid=98321|npc=Tognus Flintfire|map=Dun Morogh|mapid=1426|x=45.2|y=51.9|note=Tognus Flintfire, below ground
note|Buy Thunder Ale from Innkeeper Belm|map=Dun Morogh|mapid=1426|x=47.3|y=52.4|note=Thunder Ale, from Innkeeper Belm in the distillery; upstairs
turnin|Guarded Thunderbrew Barrel|qid=403|npc=Guarded Thunder Ale Barrel|map=Dun Morogh|mapid=1426|x=47.6|y=52.6|note=The Guarded Thunder Ale Barrel in the basement
turnin|Distracting Jarven|qid=308|npc=Jarven Thunderbrew|map=Dun Morogh|mapid=1426|x=47.6|y=52.6|note=Jarven Thunderbrew, beside the barrel; below ground
turnin|Bitter Rivals|qid=310|npc=Unguarded Thunder Ale Barrel|map=Dun Morogh|mapid=1426|x=47.6|y=52.6|note=The Unguarded Thunder Ale Barrel in the distillery; below ground
accept|Return to Marleth|qid=311|npc=Unguarded Thunder Ale Barrel|map=Dun Morogh|mapid=1426|x=47.6|y=52.6|why=Starts at an object: Unguarded Thunder Ale Barrel
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=47.5|y=52.5
complete|The Perfect Stout|qid=315|map=Dun Morogh|mapid=1426|x=41.6|y=44.3|era=1|note=The Shimmerweed grows in baskets up on Shimmer Ridge, the snowy slope north of the road between Kharanos and Brewnall: climb from the road west of Kharanos. The Frostmane Seers camped on the ridge drop it too. Collect 6 Shimmerweed from Shimmerweed Basket
turnin|The Perfect Stout|qid=315|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
accept|Shimmer Stout|qid=413|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
turnin|Return to Marleth|qid=311|npc=Marleth Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.5
turnin|Frosthowl|qid=98326|npc=Gretta Ganter|map=Dun Morogh|mapid=1426|x=31.4|y=44.7
complete|Camping 101: Fishing|qid=96050|map=Dun Morogh|mapid=1426|x=35.4|y=40.1|era=1|note=Raise your fishing skill to 20: talk to the trainer
turnin|Camping 101: Fishing|qid=96050|npc=Paxton Ganter|map=Dun Morogh|mapid=1426|x=35.4|y=40.1|note=Paxton Ganter: Camping 101: Fishing
complete|Operation Recombobulation|qid=412|map=Dun Morogh|mapid=1426|x=28.1|y=36.7|era=1|note=Leper Gnomes wander the Gnomeregan road north of Brewnall Village and carry the cogs and gears. Frostmane Hold comes next, in the hills south-west of the village. Careful: the Leper Gnomes (8-10) walk the road in twos and threes, and many players died here: pull them one at a time. Collect 8 Restabilization Cog from Leper Gnome: Restabilization Cog: Leper Gnomes; Collect 8 Gyromechanic Gear from Leper Gnome: Gyromechanic Gear: Leper Gnomes
goto|Frostmane Hold|map=Dun Morogh|mapid=1426|x=25.1|y=50.9|radius=30
complete|Frostmane Hold|qid=287|map=Dun Morogh|mapid=1426|x=25.5|y=50.9|era=1|note=Frostmane Hold is the troll cave in the hills south-west of Brewnall Village. Kill Headhunters at its mouth, then walk through the cave to its far end: Fully explore Frostmane Hold ticks only in there, not on the hill above it. Careful: the Frostmane Hideskinners inside the Hold are level 9-10 and stand in pairs: pull them one at a time back to the mouth. Kill 5 Frostmane Headhunter: Frostmane Headhunter, below ground; Frostmane Headhunter; Fully explore Frostmane Hold
goto|Frostmane Hold|map=Dun Morogh|mapid=1426|x=21.3|y=54.2|era=1|radius=30
accept|Tundra MacGrann's Stolen Stash|qid=312|npc=Tundra MacGrann|map=Dun Morogh|mapid=1426|x=34.6|y=51.6|note=Tundra MacGrann camps in Chill Breeze Valley, south of the road back east from Brewnall to Kharanos. His meats are in the locker in Old Icebeard's cave, east of his camp. Old Icebeard is an elite yeti: wait out of sight until he wanders off on his patrol, then take the meats and leave before he comes back. You don't need to fight him.
complete|Tundra MacGrann's Stolen Stash|qid=312|map=Dun Morogh|mapid=1426|x=38.4|y=54|era=1|note=Collect MacGrann's Dried Meats from MacGrann's Meat Locker: MacGrann's Dried Meats: the meat locker; below ground
turnin|Tundra MacGrann's Stolen Stash|qid=312|npc=Tundra MacGrann|map=Dun Morogh|mapid=1426|x=34.6|y=51.6
turnin|Frostmane Hold|qid=287|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8|note=Back east through Kharanos: Senir Whitebeard by Eric's campfire takes the Frostmane Hold report, and Razzle Sprysprocket the cogs and gears. The Shaman quest here waits for level 10: a Shaman still short of it finishes on the Ice Claw Bears (7-8), Snow Leopards and Large Crag Boars in the fields just south of Kharanos.
accept|The Reports|qid=291|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8|note=Senir Whitebeard: Senator Barin Redstone in Ironforge takes it
turnin|Operation Recombobulation|qid=412|npc=Razzle Sprysprocket|map=Dun Morogh|mapid=1426|x=45.8|y=49.3|note=Razzle Sprysprocket, below ground
level|10|class=SHAMAN
accept|Call of Fire|qid=94449|npc=Ingrid Dunwald|map=Dun Morogh|mapid=1426|x=47.5|y=52|note=Ingrid Dunwald: Bruegs Kindleborn by the South Gate takes it|class=SHAMAN
turnin|Return to Bellowfiz|qid=320|npc=Pilot Bellowfiz|map=Dun Morogh|mapid=1426|x=49.3|y=48.4|note=Follow the road north-east from Kharanos to the depot: the whole east of Dun Morogh is one sweep from here.
turnin|The Grizzled Den|qid=313|npc=Pilot Stonegear|map=Dun Morogh|mapid=1426|x=49.5|y=48.5|note=Pilot Stonegear, beside him
accept|A Visitor to Dun Morogh|qid=96408|npc=Beldin Steelgrill|map=Dun Morogh|mapid=1426|x=50.4|y=49
turnin|Dawn in the Mountains|qid=99158|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8|note=Follow the road east past the depot to Misty Pine Refuge.
accept|Finding Warmth|qid=99159|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
complete|Finding Warmth|qid=99159|map=Dun Morogh|mapid=1426|x=57.3|y=46.4|era=1|note=The firewood lies in the snow around the frozen lake by the refuge. Collect 14 Mostly Dry Firewood from Fallen Log
turnin|Finding Warmth|qid=99159|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
accept|Rime's Wrath|qid=99160|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
accept|Treacherous Cold|qid=99162|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
complete|Rime's Wrath|qid=99160|map=Dun Morogh|mapid=1426|x=57|y=44.6|era=1|note=Kill 10 Minor Ice Elemental: Minor Ice Elemental along the way to Father Gavin
complete|Treacherous Cold|qid=99162|map=Dun Morogh|mapid=1426|x=59.8|y=50.1|era=1|note=The three rifles lie in the snow around the frozen lake by the refuge. Minor Ice Elementals drift around the lake and along the way: kill them as you go for Rime's Wrath. Finish off the Minor Ice Elementals around the small lake just west of the refuge if you are still short. Collect Sunhammer's Rifle; Collect Coalbeard's Rifle; Collect Stoneanvil's Rifle
complete|Rime's Wrath|qid=99160|map=Dun Morogh|mapid=1426|x=56.4|y=44.7|note=Kill 10 Minor Ice Elemental: Minor Ice Elemental, around the small lake
turnin|Treacherous Cold|qid=99162|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
turnin|Rime's Wrath|qid=99160|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
accept|Rime's Wrath|qid=99161|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
complete|Rime's Wrath|qid=99161|map=Dun Morogh|mapid=1426|x=58.3|y=42.1|era=1|note=Avala's Core is by the frozen lake, among the ice elementals. Collect Avala's Core from Avala
turnin|Rime's Wrath|qid=99161|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
goto|Kharanos|map=Dun Morogh|mapid=1426|x=45.8|y=53|era=1|radius=30|class=HUNTER
accept|Taming the Beast|qid=6064|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|note=Each of Grif Wildheart's quests comes with a Taming Rod for the beast he names, and the rod goes back to him at the Kharanos smithy. Large Crag Boars, Snow Leopards and Ice Claw Bears all roam the fields just south and east of Kharanos. Grif Wildheart, at the smithy|class=HUNTER
complete|Taming the Beast|qid=6064|note=Use Taming Rod; Kill Large Crag Boar: Large Crag Boar: tame it with the Taming Rod|class=HUNTER|map=Dun Morogh|mapid=1426|x=49.2|y=54.8|era=1
turnin|Taming the Beast|qid=6064|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|class=HUNTER
accept|Taming the Beast|qid=6084|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|class=HUNTER
complete|Taming the Beast|qid=6084|note=Use Taming Rod; Kill Snow Leopard: Snow Leopard: tame it with the Taming Rod|class=HUNTER|map=Dun Morogh|mapid=1426|x=48.3|y=56.5|era=1
turnin|Taming the Beast|qid=6084|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|class=HUNTER
accept|Taming the Beast|qid=6085|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|class=HUNTER
complete|Taming the Beast|qid=6085|note=Use Taming Rod; Kill Ice Claw Bear: Ice Claw Bear: tame it with the Taming Rod|class=HUNTER|map=Dun Morogh|mapid=1426|x=50.3|y=53.8|era=1
turnin|Taming the Beast|qid=6085|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|note=Tame Beast|class=HUNTER
accept|Training the Beast|qid=6086|npc=Grif Wildheart|map=Dun Morogh|mapid=1426|x=45.8|y=53|note=Belia Thundergranite in Ironforge takes it|class=HUNTER
accept|Never Saddle on Quality|qid=95212|npc=Rudra Amberstill|map=Dun Morogh|mapid=1426|x=63|y=50
accept|Protecting the Herd|qid=314|npc=Rudra Amberstill|map=Dun Morogh|mapid=1426|x=63|y=50
turnin|A Visitor to Dun Morogh|qid=96408|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4|note=Farsen camps on the ridge overlooking the Gol'Bolar Quarry from the west. Talk to him for his farsight.
accept|Farsen's Watch|qid=96392|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
complete|Farsen's Watch|qid=96392|map=Dun Morogh|mapid=1426|x=64.9|y=58.5|era=1|note=Talk to Earthseer Farsen
turnin|Farsen's Watch|qid=96392|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
accept|Nip 'Em in the Bud|qid=96390|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
accept|The Public Servant|qid=433|npc=Senator Mehr Stonehallow|map=Dun Morogh|mapid=1426|x=68.6|y=55.9|note=The quarry lies just east of Farsen's ridge. Senator Mehr Stonehallow, in the quarry
accept|The Quarry's Smith|qid=95217|npc=Frast Dokner|map=Dun Morogh|mapid=1426|x=68.8|y=55.9|note=Frast Dokner: blacksmiths only
accept|Those Blasted Troggs!|qid=432|npc=Foreman Stonebrow|map=Dun Morogh|mapid=1426|x=69|y=56.3
complete|Those Blasted Troggs!|qid=432|map=Dun Morogh|mapid=1426|x=69.7|y=57.1|era=1|note=Rockjaw Skullthumpers, Bonesnappers and Ambushers share the quarry and the slopes north of it; the Ambushers drop the Empty Powder Keg. Kill 6 Rockjaw Skullthumper
complete|The Public Servant|qid=433|map=Dun Morogh|mapid=1426|x=70.7|y=56.6|era=1|note=Kill 10 Rockjaw Bonesnapper
accept|Stolen Blasting Powder|qid=95213
turnin|Those Blasted Troggs!|qid=432|npc=Foreman Stonebrow|map=Dun Morogh|mapid=1426|x=69|y=56.3
turnin|The Public Servant|qid=433|npc=Senator Mehr Stonehallow|map=Dun Morogh|mapid=1426|x=68.6|y=55.9
turnin|Stolen Blasting Powder|qid=95213|npc=Quarrymaster Thesten|map=Dun Morogh|mapid=1426|x=69.1|y=54.8
accept|Stolen Blasting Powder|qid=95214|npc=Quarrymaster Thesten|map=Dun Morogh|mapid=1426|x=69.1|y=54.8
complete|Stolen Blasting Powder|qid=95214|map=Dun Morogh|mapid=1426|x=70.8|y=53.1|era=1|note=Rockjaw Ambushers by Helm's Bed Lake, north of the quarry, and Rockjaw Backbreakers further east drop the Stolen Blasting Powder. Dark Iron Spies sneak around the lake shore east of the quarry; one of them drops the Dark Iron Map. Collect 16 Stolen Blasting Powder from Rockjaw Backbreaker
complete|Nip 'Em in the Bud|qid=96390|map=Dun Morogh|mapid=1426|x=76.9|y=60|era=1|note=Kill 10 Dark Iron Spy
accept|Underground Map|qid=96391
complete|Never Saddle on Quality|qid=95212|map=Dun Morogh|mapid=1426|x=77.7|y=59.4|era=1|note=Snow Leopards and boars roam the snow between the ranch and the quarry. Blacksmiths: Copper Bars come from smelting Copper Ore or the trade vendors. Collect 6 Pristine Leopard Pelt from Elder Snow Leopard
complete|The Quarry's Smith|qid=95217|map=Dun Morogh|mapid=1426|x=78.7|y=59.3|era=1|note=Collect 4 Toughened Boar Hide from Scarred Crag Boar
turnin|Stolen Blasting Powder|qid=95214|npc=Quarrymaster Thesten|map=Dun Morogh|mapid=1426|x=69.1|y=54.8
turnin|The Quarry's Smith|qid=95217|npc=Frast Dokner|map=Dun Morogh|mapid=1426|x=68.8|y=55.9
turnin|Nip 'Em in the Bud|qid=96390|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
turnin|Underground Map|qid=96391|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
complete|Protecting the Herd|qid=314|map=Dun Morogh|mapid=1426|x=62.6|y=46|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Vagash is a level 12 elite: take him on with a group. Alone, skip it: the Loch Modan quests ahead make up the experience. Collect Fang of Vagash from Vagash: Below ground
turnin|Never Saddle on Quality|qid=95212|npc=Rudra Amberstill|map=Dun Morogh|mapid=1426|x=63|y=50|note=On the road back west to Ironforge.
turnin|Protecting the Herd|qid=314|npc=Rudra Amberstill|map=Dun Morogh|mapid=1426|x=63|y=50
accept|The Lost Pilot|qid=419|npc=Pilot Hammerfoot|map=Dun Morogh|mapid=1426|x=83.8|y=39.3|note=Follow the road east and take its northern fork to the North Gate Outpost: Pilot Hammerfoot waits there, and the dwarven corpse lies up the pass to the west of him. The South Gate and its tunnel into Loch Modan come next, down the road to the south.
turnin|The Lost Pilot|qid=419|npc=A Dwarven Corpse|map=Dun Morogh|mapid=1426|x=79.7|y=36.2
accept|A Pilot's Revenge|qid=417|npc=A Dwarven Corpse|map=Dun Morogh|mapid=1426|x=79.7|y=36.2|why=Starts at an object: A Dwarven Corpse
complete|A Pilot's Revenge|qid=417|map=Dun Morogh|mapid=1426|x=78.3|y=37.8|era=1|note=Collect Mangy Claw from Mangeclaw: Mangy Claw: Mangeclaw
turnin|A Pilot's Revenge|qid=417|npc=Pilot Hammerfoot|map=Dun Morogh|mapid=1426|x=83.8|y=39.3
turnin|Shimmer Stout|qid=413|npc=Mountaineer Barleybrew|map=Dun Morogh|mapid=1426|x=86.2|y=48.9|note=Back south down the road to the South Gate Outpost at the Loch Modan tunnel.
accept|Stout to Kadrell|qid=414|npc=Mountaineer Barleybrew|map=Dun Morogh|mapid=1426|x=86.2|y=48.9
turnin|Call of Fire|qid=94449|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7|class=SHAMAN|note=Bruegs Kindleborn waits in a cave above the farm north-west of the South Gate Outpost; the path up starts behind the farm.
accept|Call of Fire|qid=94465|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7|class=SHAMAN
goto|Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=66|era=1|radius=30|class=SHAMAN
turnin|Call of Fire|qid=94465|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=65.9|class=SHAMAN|note=Go through the tunnel into Loch Modan. Just past it, a path marked by stones climbs the hills on the right of the road north to Braldir Ashmantle's camp.
accept|Call of Fire|qid=94466|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=65.9|class=SHAMAN
goto|Loch Modan|map=Loch Modan|mapid=1432|x=22|y=73|radius=30|note=East through the South Gate tunnel into Loch Modan. Mountaineer Cobbleflint and Captain Rugelfuss stand at the dwarven post just past it.
accept|In Defense of the King's Lands|qid=224|npc=Mountaineer Cobbleflint|map=Loch Modan|mapid=1432|x=22|y=73
accept|The Trogg Threat|qid=267|npc=Captain Rugelfuss|map=Loch Modan|mapid=1432|x=23.1|y=73.8
complete|In Defense of the King's Lands|qid=224|map=Loch Modan|mapid=1432|x=29.6|y=72.9|era=1|note=North of the post, west of the road: the Stonesplinter troggs and scouts camp in the hills. Both drop the Trogg Stone Teeth. Careful: pull the Stonesplinter Scouts and Troggs one at a time. Stay at the north edge of the valley; Headsplitter patrols the deeper camps. Kill 10 Stonesplinter Trogg; Kill 10 Stonesplinter Scout
complete|The Trogg Threat|qid=267|map=Loch Modan|mapid=1432|x=29.6|y=72.9|era=1|note=Collect 8 Trogg Stone Tooth from Stonesplinter Trogg
note|Collect 10 Linen Cloth from Stonesplinter Trogg|map=Loch Modan|mapid=1432|x=29.6|y=72.9|era=1|class=PALADIN|note=Keep ten Linen Cloth for John Turner in Ironforge. Finish your stack here on the same Stonesplinter Troggs and Scouts; stay in the north camps.
turnin|In Defense of the King's Lands|qid=224|npc=Mountaineer Cobbleflint|map=Loch Modan|mapid=1432|x=22|y=73.3
turnin|The Trogg Threat|qid=267|npc=Captain Rugelfuss|map=Loch Modan|mapid=1432|x=23.1|y=73.8
turnin|Stout to Kadrell|qid=414|npc=Mountaineer Kadrell|map=Loch Modan|mapid=1432|x=33.8|y=48.3|era=1|note=North up the road to Thelsamar. Mountaineer Kadrell walks the road through town, Vidra Hearthstove stands outside the Stoutlager Inn, Brock Stoneseeker on the east side of town; Thorgrum Borrelson keeps the gryphons.
accept|Rat Catching|qid=416|npc=Mountaineer Kadrell|map=Loch Modan|mapid=1432|x=33.8|y=48.3|era=1
accept|Mountaineer Stormpike's Task|qid=1339|npc=Mountaineer Kadrell|map=Loch Modan|mapid=1432|x=33.8|y=48.3|era=1
accept|Thelsamar Blood Sausages|qid=418|npc=Vidra Hearthstove|map=Loch Modan|mapid=1432|x=34.8|y=49.1
accept|Honor Students|qid=6387|npc=Brock Stoneseeker|map=Loch Modan|mapid=1432|x=37|y=47.9
turnin|Honor Students|qid=6387|npc=Thorgrum Borrelson|map=Loch Modan|mapid=1432|x=33.9|y=50.7|note=Thorgrum Borrelson, the gryphon master
accept|Ride to Ironforge|qid=6391|npc=Thorgrum Borrelson|map=Loch Modan|mapid=1432|x=33.9|y=50.7|note=Thorgrum Borrelson: for Golnir Bouldertoe in Ironforge
note|Get the flight path at Thelsamar|npc=Thorgrum Borrelson|map=Loch Modan|mapid=1432|x=33.9|y=50.7
complete|Rat Catching|qid=416|map=Loch Modan|mapid=1432|x=27.4|y=44.6|era=1|note=North through the hills west of the road to Mountaineer Stormpike at the Algaz Station. The Tunnel Rat kobolds dig in the hills on the way; Elder Black Bears, Mountain Boars and Forest Lurkers roam the same ground. Collect 12 Tunnel Rat Ear from Tunnel Rat Vermin: Tunnel Rat Ear: Tunnel Rat kobolds
complete|Thelsamar Blood Sausages|qid=418|map=Loch Modan|mapid=1432|x=29.9|y=46.8|era=1|note=Collect 3 Boar Intestines from Mountain Boar: Boar Intestines: Mountain Boars; Collect 3 Bear Meat from Elder Black Bear: Bear Meat: Elder Black Bears; Collect 3 Spider Ichor from Forest Lurker: Spider Ichor: Forest Lurkers
turnin|Mountaineer Stormpike's Task|qid=1339|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.6|y=18.5
accept|Filthy Paws|qid=307|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.6|y=18.5
accept|Stormpike's Order|qid=1338|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.6|y=18.5|note=Furen Longbeard in Stormwind takes it
complete|Filthy Paws|qid=307|map=Loch Modan|mapid=1432|x=34.8|y=23.4|era=1|note=East along the hills to the mine at the north end of the loch: the Miners' League crates sit in its tunnels, among more Tunnel Rats. Shamans: the Tunnel Rat Geomancers (level 12-13) here carry the Fire Tar. Careful: the Tunnel Rat Geomancers (12-13) cast from range in the narrow tunnels: pull them one at a time. Collect 4 Miners' Gear from Miners' League Crates: Miners' Gear, from the crates
complete|Call of Fire|qid=94466|map=Loch Modan|mapid=1432|x=35.1|y=23.9|era=1|note=Collect Fire Tar from Tunnel Rat Geomancer: Fire Tar: Tunnel Rat Geomancers|class=SHAMAN
turnin|Filthy Paws|qid=307|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.6|y=18.5
turnin|Rat Catching|qid=416|npc=Mountaineer Kadrell|map=Loch Modan|mapid=1432|x=33.8|y=48.3|era=1|note=South down the road to Thelsamar, finishing the ears, meat and ichor on the way. Mountaineer Kadrell walks the road through town.
turnin|Thelsamar Blood Sausages|qid=418|npc=Vidra Hearthstove|map=Loch Modan|mapid=1432|x=34.8|y=49.1
fly|Ironforge|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
complete|Call of Fire|qid=94466|map=Loch Modan|mapid=1432|x=36.8|y=77.8|era=1|note=South down the road past the tunnel post into Stonesplinter Valley: the Stonesplinter Seers (level 13-14) stand among the troggs in its middle. Stay out of the far south end, where Shamans and Bonesnappers (level 15-16) camp, and keep clear of Headsplitter (15) on his walk. The Seers come with other troggs and cast from range: pull one at a time. Collect Reagent Pouch from Stonesplinter Seer: Reagent Pouch: Stonesplinter Seers|class=SHAMAN
turnin|Call of Fire|qid=94466|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32|y=66.1|class=SHAMAN|note=Back north to Braldir Ashmantle's camp above the tunnel. Braldir Ashmantle gives you the Fire Sapta. Climb to the peak above his camp, drink the Sapta beside the Spirit Stone and defeat the Minor Manifestation of Fire, then place its Glowing Ember in the Brazier of the Dormant Flame, atop the Shrine of Eternal Flame.
accept|Call of Fire|qid=94467|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32|y=66.1|class=SHAMAN
complete|Call of Fire|qid=94467|map=Loch Modan|mapid=1432|x=31.9|y=64.5|era=1|note=Use Fire Sapta: Fire Sapta, beside the Spirit Stone; Collect Glowing Ember from Minor Manifestation of Fire: Glowing Ember: Minor Manifestation of Fire|class=SHAMAN
turnin|Call of Fire|qid=94467|npc=Brazier of the Dormant Flame|map=Loch Modan|mapid=1432|x=31.9|y=64.5|era=1|class=SHAMAN
accept|Call of Fire|qid=94468|npc=Brazier of the Dormant Flame|map=Loch Modan|mapid=1432|x=31.9|y=64.5|era=1|why=Starts at an object: Brazier of the Dormant Flame|class=SHAMAN
turnin|Call of Fire|qid=94468|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7|note=Back through the tunnel to Bruegs Kindleborn' cave above the farm, then west along the road to Ironforge. Bruegs Kindleborn: Searing Totem, your Fire Totem and the Totem of Charged Flames|class=SHAMAN
goto|Ironforge|map=Ironforge|mapid=1455|x=21.6|y=77.8|era=1|radius=30|note=Golnir Bouldertoe works at the Great Forge's north end, and Gryth Thurden keeps the gryphons in the Great Forge, where the flight from Thelsamar lands.
turnin|Ride to Ironforge|qid=6391|npc=Golnir Bouldertoe|map=Ironforge|mapid=1455|x=50.9|y=26.4|note=Golnir Bouldertoe, in the Great Forge
accept|Gryth Thurden|qid=6388|npc=Golnir Bouldertoe|map=Ironforge|mapid=1455|x=50.9|y=26.4
turnin|Gryth Thurden|qid=6388|npc=Gryth Thurden|map=Ironforge|mapid=1455|x=55.7|y=47.2|note=Gryth Thurden, the gryphon master in the Great Forge
note|Get the flight path at Ironforge|npc=Gryth Thurden|map=Ironforge|mapid=1455|x=55.7|y=47.2
complete|Camping 101: Herbalism|qid=96055|map=Ironforge|mapid=1455|x=55.4|y=58.8|era=1|note=Raise your herbalism skill to 20: talk to the trainer
turnin|Camping 101: Herbalism|qid=96055|npc=Reyna Stonebranch|map=Ironforge|mapid=1455|x=55.4|y=58.8|note=Reyna Stonebranch: Camping 101: Herbalism
complete|Camping 101: Skinning|qid=96056|map=Ironforge|mapid=1455|x=39.3|y=32.6|era=1|note=Raise your skinning skill to 20: talk to the trainer
turnin|Camping 101: Skinning|qid=96056|npc=Balthus Stoneflayer|map=Ironforge|mapid=1455|x=39.3|y=32.6|note=Balthus Stoneflayer: Camping 101: Skinning
complete|Camping 101: Leatherworking|qid=96031|map=Ironforge|mapid=1455|x=38.9|y=32.5|era=1|note=Raise your leatherworking skill to 20: talk to the trainer
turnin|Camping 101: Leatherworking|qid=96031|npc=Gretta Finespindle|map=Ironforge|mapid=1455|x=38.9|y=32.5|note=Gretta Finespindle, beside Balthus Stoneflayer: Camping 101: Leatherworking
complete|Camping 101: Tailoring|qid=96057|map=Ironforge|mapid=1455|x=43.3|y=28.4|era=1|note=Raise your tailoring skill to 20: talk to the trainer
turnin|Camping 101: Tailoring|qid=96057|npc=Uthrar Threx|map=Ironforge|mapid=1455|x=43.3|y=28.4|note=Uthrar Threx: Camping 101: Tailoring
accept|Camping 101: Alchemy|qid=96045|npc=Vosur Brakthel|map=Ironforge|mapid=1455|x=66.3|y=54.8|note=Vosur Brakthel gives it and takes it back once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile.
complete|Camping 101: Alchemy|qid=96045|map=Ironforge|mapid=1455|x=66.2|y=55.2|era=1|note=Raise your alchemy skill to 20: talk to the trainer
turnin|Camping 101: Alchemy|qid=96045|npc=Vosur Brakthel|map=Ironforge|mapid=1455|x=66.2|y=55.2|note=Vosur Brakthel, who gave it
accept|Camping 101: Enchanting|qid=96059|npc=Thonys Pillarstone|map=Ironforge|mapid=1455|x=60.3|y=45.2|note=Thonys Pillarstone gives it and takes it back once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile.
complete|Camping 101: Enchanting|qid=96059|map=Ironforge|mapid=1455|x=60.1|y=44.9|era=1|note=Raise your enchanting skill to 20: talk to the trainer
turnin|Camping 101: Enchanting|qid=96059|npc=Thonys Pillarstone|map=Ironforge|mapid=1455|x=60.1|y=44.9|note=Thonys Pillarstone, who gave it
accept|Your Package Has Arrived|qid=97263|npc=Misplaced Packages|map=Ironforge|mapid=1455|x=72|y=49.3|why=Starts at an object: Misplaced Packages|note=East from the Great Forge into Tinker Town: the Misplaced Packages lie by its mailbox. From here the guide goes once round the city: north to the Forlorn Cavern, west to the Mystic Ward, south through the Commons to the High Seat, east through the Military Ward and back to Tinker Town for the tram. Misplaced Packages, by the mailbox in Tinker Town
turnin|Your Package Has Arrived|qid=97263|npc=Eldrun Stormbreaker|map=Ironforge|mapid=1455|x=47.8|y=13.7|note=North of the Great Forge: Eldrun Stormbreaker, the shaman trainer, stands at the south end of the Forlorn Cavern, the rogue and warlock trainers and Lago Blackwrench just north of him.
accept|The Slaughtered Lamb|qid=1715|npc=Lago Blackwrench|map=Ironforge|mapid=1455|x=47.7|y=10|note=Lago Blackwrench: Gakin the Darkbinder in Stormwind takes it|class=WARLOCK
train|Train at your class trainer|map=Ironforge|mapid=1455|x=47.2|y=13.7|class=ROGUE,SHAMAN,WARLOCK
level|12|class=PALADIN|note=West from the Forlorn Cavern into the Mystic Ward: Brandur Ironhammer, Tiza Battleforge and Muiredon Battleforge are in the Hall of Mysteries, Tiza Battleforge and Muiredon Battleforge on its upper floor: the stairs up start just north-east of Brandur Ironhammer. John Turner, a beggar, wanders the city. John needs ten Linen Cloth. Bring what you have; if you’re short, Rockjaw Skullthumpers at Gol’Bolar Quarry drop it.
accept|Tome of Divinity|qid=2999|npc=Brandur Ironhammer|map=Ironforge|mapid=1455|x=23.5|y=6.7|class=PALADIN
turnin|Tome of Divinity|qid=2999|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|class=PALADIN
accept|The Tome of Divinity|qid=1646|note=From the Tome of Divinity she gives you|class=PALADIN
turnin|The Tome of Divinity|qid=1646|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|class=PALADIN
accept|The Tome of Divinity|qid=1647|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|class=PALADIN
turnin|The Tome of Divinity|qid=1647|npc=John Turner|map=Ironforge|mapid=1455|x=23.6|y=63.4|class=PALADIN
accept|The Tome of Divinity|qid=1648|npc=John Turner|map=Ironforge|mapid=1455|x=23.6|y=63.4|class=PALADIN
goto|Dun Morogh|map=Ironforge|mapid=1455|x=21.6|y=77.8|era=1|radius=30|class=PALADIN|note=If you're short on cloth, leave Ironforge through the Commons and follow the road down the mountain, then east to Gol'Bolar Quarry. Kill Rockjaw Skullthumpers on the quarry's western edge. If the missing cloth is affordable at the Auction House, you can buy it instead.
complete|The Tome of Divinity|qid=1648|map=Dun Morogh|mapid=1426|x=67.2|y=58.6|era=1|note=Collect 10 Linen Cloth from Rockjaw Skullthumper|class=PALADIN
goto|Ironforge|map=Ironforge|mapid=1455|x=21.6|y=77.8|era=1|radius=30|class=PALADIN|note=Follow the road back to Ironforge if you left the city. John Turner walks through the Commons.
turnin|The Tome of Divinity|qid=1648|npc=John Turner|map=Ironforge|mapid=1455|x=27|y=70.8|class=PALADIN
accept|The Tome of Divinity|qid=1778|npc=John Turner|map=Ironforge|mapid=1455|x=27|y=70.8|class=PALADIN
turnin|The Tome of Divinity|qid=1778|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|class=PALADIN
accept|The Tome of Divinity|qid=1779|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|class=PALADIN
turnin|The Tome of Divinity|qid=1779|npc=Muiredon Battleforge|map=Ironforge|mapid=1455|x=23.7|y=8.7|class=PALADIN
accept|The Tome of Divinity|qid=1783|npc=Muiredon Battleforge|map=Ironforge|mapid=1455|x=23.7|y=8.7|class=PALADIN
level|12|class=PALADIN|note=Head back out of Ironforge and east along the road to Helm's Bed Lake. Narm Faulk lies dead by its shore: use the Symbol of Life on him. The Dark Iron Spies sneaking around the lake carry the script.
goto|Helm's Bed Lake|map=Dun Morogh|mapid=1426|x=78.3|y=58.1|era=1|radius=30|class=PALADIN
complete|The Tome of Divinity|qid=1783|map=Dun Morogh|mapid=1426|x=78.3|y=58.1|era=1|note=Use Symbol of Life: Use the Symbol of Life on Narm Faulk|class=PALADIN
turnin|The Tome of Divinity|qid=1783|npc=Narm Faulk|map=Dun Morogh|mapid=1426|x=78.2|y=58.1|class=PALADIN
accept|The Tome of Divinity|qid=1784|npc=Narm Faulk|map=Dun Morogh|mapid=1426|x=78.2|y=58.1|class=PALADIN
complete|The Tome of Divinity|qid=1784|map=Dun Morogh|mapid=1426|x=77.4|y=59.3|era=1|note=Collect Dark Iron Script from Dark Iron Spy: Dark Iron Script: Dark Iron Spies|class=PALADIN
goto|Ironforge|map=Ironforge|mapid=1455|x=21.6|y=77.8|era=1|radius=30|class=PALADIN
turnin|The Tome of Divinity|qid=1784|npc=Muiredon Battleforge|map=Ironforge|mapid=1455|x=23.5|y=9|class=PALADIN
level|12|class=PALADIN
accept|The Tome of Divinity|qid=1785|npc=Muiredon Battleforge|map=Ironforge|mapid=1455|x=23.5|y=9|class=PALADIN
turnin|The Tome of Divinity|qid=1785|npc=Tiza Battleforge|map=Ironforge|mapid=1455|x=27.2|y=12.2|note=Tiza Battleforge: Redemption|class=PALADIN
accept|Desperate Prayer|qid=5639|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=26.9|y=8|note=The paladin, priest and mage trainers are in the Hall of Mysteries, in the Mystic Ward. High Priest Rohan: Desperate Prayer, his own copy of the letter|race=Dwarf|class=PRIEST
turnin|Desperate Prayer|qid=5639|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=26.9|y=8|race=Dwarf|class=PRIEST
train|Train at your class trainer|map=Ironforge|mapid=1455|x=26.9|y=8.3|class=PALADIN,PRIEST,MAGE
turnin|The Reports|qid=291|npc=Senator Barin Redstone|map=Ironforge|mapid=1455|x=39.4|y=56.8|note=South through the Commons: Senator Barin Redstone stands in the High Seat with King Magni. Senator Barin Redstone, in the High Seat with King Magni
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.2|y=89.1|class=PALADIN|note=While you're here: learn Two-Handed Axes from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Paladin fastest.
turnin|Training the Beast|qid=6086|npc=Belia Thundergranite|map=Ironforge|mapid=1455|x=70.5|y=85.3|note=East to the Military Ward: the warrior trainers and Buliwyf Stonehand in the Hall of Arms, the hunter trainers beside it. Belia Thundergranite: Beast Training|class=HUNTER
train|Train at your class trainer|map=Ironforge|mapid=1455|x=70.5|y=83.9|class=WARRIOR,HUNTER
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.8|y=89.5|class=WARRIOR|note=While you're here: learn Two-Handed Axes from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.8|y=89.5|class=WARRIOR|note=While you're here: learn Two-Handed Maces from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=36|y=64.2|note=Theridran in Stormwind; Dun Morogh has no druid trainer|class=DRUID
goto|Deeprun Tram|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30|note=East back into Tinker Town: the Deeprun Tram leaves from its east end. Ride it to Stormwind.
goto|Deeprun Tram|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30|note=Monty is on the Ironforge platform of the Deeprun Tram, and his brother Nipsy is at the Stormwind end. The tram has no map inside, so the city markers show the entrances, not the brothers.
accept|Deeprun Rat Roundup|qid=6661|npc=Monty|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|note=Monty, on the Ironforge platform
complete|Deeprun Rat Roundup|qid=6661|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|note=Use Rat Catcher's Flute; Kill 5 Deeprun Rat: Deeprun Rat: use the Rat Catcher's Flute
turnin|Deeprun Rat Roundup|qid=6661|npc=Monty|map=Ironforge|mapid=1455|x=78|y=51.4|era=1
accept|Me Brother, Nipsy|qid=6662|npc=Monty|map=Ironforge|mapid=1455|x=78|y=51.4|era=1
turnin|Me Brother, Nipsy|qid=6662|npc=Nipsy|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|note=Ride the tram to Stormwind: Nipsy waits on the Stormwind platform. Furen Longbeard stands in the Dwarven District, just outside the tram. Nipsy, on the Stormwind platform
goto|Stormwind City|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30
turnin|Stormpike's Order|qid=1338|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.4|y=37.4
accept|Humble Beginnings|qid=399|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=From the Dwarven District south-west to Cathedral Square: Baros Alexston's compass is in his old house in Westfall, on the way. The flight master and the Trade District are south of the square.
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30
note|Get the flight path at Stormwind|npc=Dungar Longdrink|map=Stormwind|mapid=1453|x=71.2|y=72.2
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|class=PALADIN|note=While you're here: learn Two-Handed Swords from Woo Ping (Trade District, 10 silver); two-handers level a Paladin fastest.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|class=HUNTER|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|class=ROGUE|note=While you're here: learn Swords from Woo Ping (Trade District, 10 silver); a sword in the main hand levels a Rogue steadily.
accept|A Warrior's Training|qid=1638|npc=Ilsa Corbin|map=Stormwind|mapid=1453|x=80.5|y=59.7|class=WARRIOR|note=Ilsa Corbin trains warriors in Old Town, near Osric's shop; the tram from Ironforge arrives in the Dwarven District, north of it. Harry Burlguard and Bartleby stand together by the Pig and Whistle Tavern there. Bartleby fights you for his mug. If Ilsa Corbin doesn't offer A Warrior's Training, go straight to Harry Burlguard: he gives Bartleby the Drunk without it.
turnin|A Warrior's Training|qid=1638|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|class=WARRIOR
accept|Bartleby the Drunk|qid=1639|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|class=WARRIOR
turnin|Bartleby the Drunk|qid=1639|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|class=WARRIOR
accept|Beat Bartleby|qid=1640|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|class=WARRIOR
complete|Beat Bartleby|qid=1640|map=Stormwind|mapid=1453|x=76.6|y=52.8|note=Kill Bartleby: Beat Bartleby|class=WARRIOR
turnin|Beat Bartleby|qid=1640|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|class=WARRIOR
accept|Bartleby's Mug|qid=1665|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|class=WARRIOR
turnin|Bartleby's Mug|qid=1665|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|note=Harry Burlguard: Defensive Stance|class=WARRIOR
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|class=WARRIOR|note=While you're here: learn Two-Handed Swords from Woo Ping (Trade District, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|race=Dwarf|class=PRIEST|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a staff carries more spell stats than a one-hander while you level.
turnin|The Slaughtered Lamb|qid=1715|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|class=WARLOCK|note=Gakin the Darkbinder waits in the cellar of the Slaughtered Lamb, in the Mage Quarter.
accept|Surena Caledon|qid=1688|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Surena Caledon: her choker and The Binding are on Westfall's east-Elwynn loop|class=WARLOCK
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=WARLOCK|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a staff carries more spell stats than a one-hander while you level.
goto|Goldshire|map=Elwynn Forest|mapid=1429|x=42.1|y=65.9|era=1|radius=30|note=Leave Stormwind by the main gate and follow the road south to Goldshire: east Elwynn comes before Westfall.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_GNOME_01_DUN_MOROGH|title=Dun Morogh|bracket=1-10|faction=Alliance|levels=1-14|zone=Dun Morogh|confidence=external|source=polestar|races=Gnome|next=AP_ALLIANCE_02_WESTFALL
accept|Dwarven Outfitters|qid=179|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=You start in front of Anvilmar, the stone hall at the north end of the valley. Sten Stoutarm waits outside the door.
complete|Dwarven Outfitters|qid=179|map=Dun Morogh|mapid=1426|x=28.6|y=72.2|era=1|note=Ragged Young Wolves roam the snow just south of Anvilmar. Collect 8 Tough Wolf Meat from Ragged Young Wolf
turnin|Dwarven Outfitters|qid=179|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2
accept|Coldridge Valley Mail Delivery|qid=233|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2
accept|Simple Memorandum|qid=3112|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Simple Memorandum|race=Gnome|class=WARRIOR
accept|Encrypted Memorandum|qid=3113|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Encrypted Memorandum|race=Gnome|class=ROGUE
accept|Hallowed Memorandum|qid=98574|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Hallowed Memorandum|race=Gnome|class=PRIEST
accept|Glyphic Memorandum|qid=3114|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Glyphic Memorandum|class=MAGE
accept|Tainted Memorandum|qid=3115|npc=Sten Stoutarm|map=Dun Morogh|mapid=1426|x=29.8|y=71.2|note=Sten Stoutarm: Tainted Memorandum|class=WARLOCK
accept|A New Threat|qid=170|npc=Balir Frosthammer|map=Dun Morogh|mapid=1426|x=29.6|y=71.3|note=Balir Frosthammer, next to Sten Stoutarm
turnin|Simple Memorandum|qid=3112|npc=Thran Khorman|map=Dun Morogh|mapid=1426|x=28.8|y=67.3|note=Thran Khorman, the warrior trainer|race=Gnome|class=WARRIOR
turnin|Encrypted Memorandum|qid=3113|npc=Solm Hargrin|map=Dun Morogh|mapid=1426|x=28.4|y=67.5|note=Solm Hargrin, the rogue trainer|race=Gnome|class=ROGUE
turnin|Hallowed Memorandum|qid=98574|npc=Branstock Khalder|map=Dun Morogh|mapid=1426|x=28.6|y=66.4|note=Branstock Khalder, the priest trainer|race=Gnome|class=PRIEST
turnin|Glyphic Memorandum|qid=3114|npc=Marryk Nurribit|map=Dun Morogh|mapid=1426|x=28.7|y=66.4|note=Marryk Nurribit, the mage trainer, inside Anvilmar|class=MAGE
turnin|Tainted Memorandum|qid=3115|npc=Alamar Grimm|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Alamar Grimm, inside Anvilmar|class=WARLOCK
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Inside Anvilmar
accept|Beginnings|qid=1599|npc=Alamar Grimm|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Alamar Grimm, inside Anvilmar|class=WARLOCK
complete|A New Threat|qid=170|map=Dun Morogh|mapid=1426|x=24.3|y=71|era=1|note=Rockjaw Troggs and Burly Rockjaw Troggs dig all over the valley floor south of Anvilmar. Kill 6 Rockjaw Trogg; Kill 6 Burly Rockjaw Trogg
turnin|A New Threat|qid=170|npc=Balir Frosthammer|map=Dun Morogh|mapid=1426|x=29.6|y=71.3
accept|A Refugee's Quandary|qid=3361|npc=Felix Whindlebolt|map=Dun Morogh|mapid=1426|x=28.4|y=67.6|note=Felix Whindlebolt, by the door of Anvilmar; inside
turnin|Coldridge Valley Mail Delivery|qid=233|npc=Talin Keeneye|map=Dun Morogh|mapid=1426|x=22.6|y=71.4|note=Talin Keeneye's camp is at the west end of the valley. Felix's Box lies in the snow south of it, his Chest by the troll cave and his Bucket of Bolts east of the cave: grab them as you pass.
accept|The Boar Hunter|qid=183|npc=Talin Keeneye|map=Dun Morogh|mapid=1426|x=22.6|y=71.4
accept|Coldridge Valley Mail Delivery|qid=234|npc=Talin Keeneye|map=Dun Morogh|mapid=1426|x=22.6|y=71.4
complete|The Boar Hunter|qid=183|map=Dun Morogh|mapid=1426|x=22.7|y=72.4|era=1|note=Small Crag Boars graze around Talin Keeneye's camp and along the west side of the valley. Kill 12 Small Crag Boar
turnin|The Boar Hunter|qid=183|npc=Talin Keeneye|map=Dun Morogh|mapid=1426|x=22.6|y=71.4
turnin|Coldridge Valley Mail Delivery|qid=234|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7|note=Grelin Whitebeard and Nori Pridedrift camp at the south-west edge of the valley, below the troll cave.
accept|The Troll Cave|qid=182|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
complete|The Troll Cave|qid=182|map=Dun Morogh|mapid=1426|x=25.9|y=78.3|era=1|note=Frostmane Troll Whelps fill the slopes south and east of Grelin Whitebeard's camp. Kill 14 Frostmane Troll Whelp
complete|A Refugee's Quandary|qid=3361|map=Dun Morogh|mapid=1426|x=26.3|y=79.3|era=1|note=Collect Felix's Bucket of Bolts; Collect Felix's Chest; Collect Felix's Box
complete|Beginnings|qid=1599|map=Dun Morogh|mapid=1426|x=29.1|y=81.2|era=1|note=Collect 3 Feather Charm from Frostmane Novice: Feather Charms, from the Frostmane Novices|class=WARLOCK
turnin|The Troll Cave|qid=182|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
accept|The Stolen Journal|qid=218|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
accept|Scalding Mornbrew Delivery|qid=3364|npc=Nori Pridedrift|map=Dun Morogh|mapid=1426|x=24.9|y=75.9|note=Nori Pridedrift: timed, five minutes to reach Durnan Furcutter in Anvilmar
turnin|Scalding Mornbrew Delivery|qid=3364|npc=Durnan Furcutter|map=Dun Morogh|mapid=1426|x=28.7|y=66.5|note=The Scalding Mornbrew lasts five minutes: go straight north to Durnan Furcutter inside Anvilmar. Durnan Furcutter, inside Anvilmar; below ground
accept|Bring Back the Mug|qid=3365|npc=Durnan Furcutter|map=Dun Morogh|mapid=1426|x=28.7|y=66.5
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.7|y=66.4|note=Level 4 spells
turnin|Beginnings|qid=1599|npc=Alamar Grimm|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Alamar Grimm: Summon Imp|class=WARLOCK
turnin|A Refugee's Quandary|qid=3361|npc=Felix Whindlebolt|map=Dun Morogh|mapid=1426|x=28.4|y=67.6|note=Felix Whindlebolt, at the door on the way out; inside
goto|The troll cave|map=Dun Morogh|mapid=1426|x=26.9|y=80|radius=30
complete|The Stolen Journal|qid=218|map=Dun Morogh|mapid=1426|x=30.5|y=80.2|era=1|note=Grik'nir the Cold is inside the troll cave east of Grelin Whitebeard's camp, not on the hill above it: go in at the mouth and follow the tunnel to the back. Collect Grelin Whitebeard's Journal from Grik'nir the Cold: Grelin Whitebeard's Journal; below ground
turnin|Bring Back the Mug|qid=3365|npc=Nori Pridedrift|map=Dun Morogh|mapid=1426|x=24.9|y=75.9|note=Nori Pridedrift, next to him
turnin|The Stolen Journal|qid=218|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
accept|Senir's Observations|qid=282|npc=Grelin Whitebeard|map=Dun Morogh|mapid=1426|x=25|y=75.7
accept|Grund and Gozwin|qid=97277|npc=Grund Drokda|map=Dun Morogh|mapid=1426|x=28.6|y=67.6|era=1|note=Back north to Anvilmar on the way to the tunnel: Grund Drokda stands by Felix Whindlebolt at its door. Gozwin's camp is in the hills just north-west; the Snow Leopard Prowler (level 6) prowls around it. Grund Drokda, inside
complete|Grund and Gozwin|qid=97277|map=Dun Morogh|mapid=1426|x=27.2|y=62.8|era=1|note=Collect Gozwin's Mechanic's Log: Gozwin's Mechanic's Log, in the camp; Kill Snow Leopard Prowler
turnin|Grund and Gozwin|qid=97277|npc=Grund Drokda|map=Dun Morogh|mapid=1426|x=28.6|y=67.4|era=1
accept|In Favor of the Light|qid=5626|npc=Branstock Khalder|map=Dun Morogh|mapid=1426|x=28.6|y=66.4|note=Anvilmar is on the way north from Grelin Whitebeard's camp to the tunnel: Branstock Khalder, the priest trainer inside, sends priests of level 5 to Maxan Anvol in Kharanos. Branstock Khalder, inside Anvilmar|class=PRIEST
turnin|Senir's Observations|qid=282|npc=Mountaineer Thalos|map=Dun Morogh|mapid=1426|x=33.4|y=71.9|note=Mountaineer Thalos guards the tunnel out of the valley, east of Anvilmar; Hands Springsprocket stands beside him at its mouth.
accept|Senir's Observations|qid=420|npc=Mountaineer Thalos|map=Dun Morogh|mapid=1426|x=33.4|y=71.9
accept|The Adventurer|qid=96628|npc=Mountaineer Thalos|map=Dun Morogh|mapid=1426|x=33.4|y=71.9
accept|Supplies to Tannok|qid=2160|npc=Hands Springsprocket|map=Dun Morogh|mapid=1426|x=33.8|y=72.2
turnin|The Adventurer|qid=96628|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Sit by Eric's campfire (type /sit) and wait for the buff. With a profession learned, Eric also offers its Camping 101, which its trainer takes: blacksmithing with Tognus Flintfire and First Aid with Thamner Pol in Kharanos, mining and engineering at Steelgrill's Depot, fishing with Paxton Ganter by Brewnall Village, herbalism, skinning, leatherworking and tailoring in Ironforge. In Ironforge the alchemy and enchanting trainers give their own. Eric Brighthammer: The Adventurer
accept|The Great Outdoors|qid=96608|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9
complete|The Great Outdoors|qid=96608|note=Sit near the campfire (Optional); Gain the Boosted Rest buff
turnin|The Great Outdoors|qid=96608|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9
accept|Camping 101: Cooking|qid=96629|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9
accept|Camping 101: First Aid|qid=96047|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Thamner Pol takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Thamner Pol in the Thunderbrew Distillery
accept|Camping 101: Mining|qid=96046|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Yarr Hammerstone takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Yarr Hammerstone at Steelgrill's Depot
accept|Camping 101: Engineering|qid=96058|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Bronk Guzzlegear takes it once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Bronk Guzzlegear at Steelgrill's Depot
accept|Camping 101: Herbalism|qid=96055|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Reyna Stonebranch takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Reyna Stonebranch in Ironforge
accept|Camping 101: Skinning|qid=96056|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Balthus Stoneflayer takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Balthus Stoneflayer in Ironforge
accept|Camping 101: Leatherworking|qid=96031|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Gretta Finespindle takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Gretta Finespindle in Ironforge
accept|Camping 101: Tailoring|qid=96057|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Uthrar Threx takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Uthrar Threx in Ironforge
accept|Camping 101: Fishing|qid=96050|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Paxton Ganter takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Paxton Ganter by Brewnall Village
turnin|Senir's Observations|qid=420|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8|note=Follow the road through the tunnel and north-east to Kharanos. Start outside: Senir Whitebeard and Eric's campfire are in front of the Thunderbrew Distillery. Tharek Blackstone works the forge west of the distillery. Then go in: Tannok Frosthammer, the innkeeper, Maxan Anvol and Ragnar Thunderbrew. Gremlock Pilsnor's Cooking lesson waits for the return with the ribs, when the copper is there for it.
accept|Secure the Mountain|qid=98322|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8
accept|Flintfire's Shipment|qid=98321|npc=Tognus Flintfire|map=Dun Morogh|mapid=1426|x=45.2|y=51.9|note=Tognus Flintfire, below ground
accept|Tools for Steelgrill|qid=400|npc=Tharek Blackstone|map=Dun Morogh|mapid=1426|x=46|y=51.8
accept|Beer Basted Boar Ribs|qid=384|npc=Ragnar Thunderbrew|map=Dun Morogh|mapid=1426|x=46.7|y=52.4
turnin|Supplies to Tannok|qid=2160|npc=Tannok Frosthammer|map=Dun Morogh|mapid=1426|x=47.2|y=52.1|note=Tannok Frosthammer, inside
accept|Dawn in the Mountains|qid=99158|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Maxan Anvol, upstairs
turnin|In Favor of the Light|qid=5626|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Maxan Anvol, upstairs|class=PRIEST
accept|Garments of the Light|qid=5625|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Maxan Anvol: heal Mountaineer Dolf south of Kharanos|class=PRIEST
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Last: some classes' trainers stand outside
accept|Camping 101: Blacksmithing|qid=96044|npc=Eric Brighthammer|map=Dun Morogh|mapid=1426|x=46.6|y=53.9|note=Tognus Flintfire takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile. Eric Brighthammer: for Tognus Flintfire, in the cellar west of the distillery
complete|Camping 101: First Aid|qid=96047|map=Dun Morogh|mapid=1426|x=47.2|y=52.6|era=1|note=Raise your first aid skill to 20: talk to the trainer
turnin|Camping 101: First Aid|qid=96047|npc=Thamner Pol|map=Dun Morogh|mapid=1426|x=47.2|y=52.5|note=Thamner Pol, inside the distillery
complete|Camping 101: Blacksmithing|qid=96044|map=Dun Morogh|mapid=1426|x=45.3|y=51.9|era=1|note=Raise your blacksmithing skill to 20: talk to the trainer
turnin|Camping 101: Blacksmithing|qid=96044|npc=Tognus Flintfire|map=Dun Morogh|mapid=1426|x=45.2|y=51.9|note=Tognus Flintfire, in the cellar west of the distillery
accept|Stocking Jetsteam|qid=317|npc=Pilot Bellowfiz|map=Dun Morogh|mapid=1426|x=49.3|y=48.4|note=Follow the road north-east from Kharanos to the depot below the Ironforge road.
accept|The Grizzled Den|qid=313|npc=Pilot Stonegear|map=Dun Morogh|mapid=1426|x=49.5|y=48.5
turnin|Tools for Steelgrill|qid=400|npc=Beldin Steelgrill|map=Dun Morogh|mapid=1426|x=50.4|y=49
accept|Ammo for Rumbleshot|qid=5541|npc=Loslor Rudge|map=Dun Morogh|mapid=1426|x=50|y=49.4|note=Loslor Rudge, beside him
complete|Camping 101: Mining|qid=96046|map=Dun Morogh|mapid=1426|x=50|y=50.3|era=1|note=Raise your mining skill to 20: talk to the trainer
turnin|Camping 101: Mining|qid=96046|npc=Yarr Hammerstone|map=Dun Morogh|mapid=1426|x=50|y=50.3|note=Yarr Hammerstone, at the depot
complete|Camping 101: Engineering|qid=96058|map=Dun Morogh|mapid=1426|x=50.2|y=50.4|era=1|note=Raise your engineering skill to 20: talk to the trainer
turnin|Camping 101: Engineering|qid=96058|npc=Bronk Guzzlegear|map=Dun Morogh|mapid=1426|x=50.1|y=50.4|note=Bronk Guzzlegear, beside Yarr Hammerstone
complete|Ammo for Rumbleshot|qid=5541|map=Dun Morogh|mapid=1426|x=44.1|y=57|era=1|note=The Ammo Crate sits next to Mountaineer Gretchen, south of the Grizzled Den. Collect Rumbleshot's Ammo from Ammo Crate: Rumbleshot's Ammo: the Ammo Crate
turnin|Secure the Mountain|qid=98322|npc=Mountaineer Gretchen|map=Dun Morogh|mapid=1426|x=44|y=57|note=Gretchen camps just outside the Grizzled Den, the wendigo cave south-west of Kharanos. The den comes after Brewnall Village, once its level 8 Elder Wendigos and Shamans are no longer above you.
accept|Secure the Mountain|qid=98319|npc=Mountaineer Gretchen|map=Dun Morogh|mapid=1426|x=44|y=57
turnin|Ammo for Rumbleshot|qid=5541|npc=Hegnar Rumbleshot|map=Dun Morogh|mapid=1426|x=40.6|y=65.1|note=Hegnar Rumbleshot camps south-west of it, by the road to Coldridge.
complete|Stocking Jetsteam|qid=317|map=Dun Morogh|mapid=1426|x=41.9|y=66.8|era=1|note=Crag Boars and Young Black Bears roam the fields from Rumbleshot's camp north-east to Kharanos and the depot: kill them on the walk back. Collect 2 Thick Bear Fur from Young Black Bear; Collect 4 Chunk of Boar Meat from Crag Boar
complete|Beer Basted Boar Ribs|qid=384|map=Dun Morogh|mapid=1426|x=42.4|y=65.4|era=1|note=Collect 6 Crag Boar Rib from Crag Boar
complete|Garments of the Light|qid=5625|map=Dun Morogh|mapid=1426|x=45.8|y=54.6|era=1|note=Mountaineer Dolf kneels wounded on the ridge between two low walls just south of Kharanos, across the road from the hunter pet trainer, on the walk back from Rumbleshot's camp. Cast Lesser Heal (Rank 2) on him, then Power Word: Fortitude: Rank 1 of Lesser Heal does not count. Kill Mountaineer Dolf: Heal and fortify Mountaineer Dolf|class=PRIEST
note|Buy Rhapsody Malt from Innkeeper Belm|map=Dun Morogh|mapid=1426|x=47.3|y=52.4|note=Kill the Crag Boars on the way: their ribs drop before you have Ragnar Thunderbrew's quest and count toward it. Back in the distillery: Gremlock Pilsnor teaches Cooking, then the ribs go to Ragnar Thunderbrew. Rhapsody Malt, from Innkeeper Belm; upstairs
train|Train at your class trainer|npc=Gremlock Pilsnor|map=Dun Morogh|mapid=1426|x=47.6|y=52.4|note=Gremlock Pilsnor: Camping 101 asks you to learn it; below ground
complete|Camping 101: Cooking|qid=96629|map=Dun Morogh|mapid=1426|x=47.7|y=52.3|era=1|note=Gremlock Pilsnor
turnin|Camping 101: Cooking|qid=96629|npc=Gremlock Pilsnor|map=Dun Morogh|mapid=1426|x=47.6|y=52.4
turnin|Beer Basted Boar Ribs|qid=384|npc=Ragnar Thunderbrew|map=Dun Morogh|mapid=1426|x=46.7|y=52.4
turnin|Garments of the Light|qid=5625|npc=Maxan Anvol|map=Dun Morogh|mapid=1426|x=47.3|y=52.2|note=Maxan Anvol, upstairs: Friar's Robes of the Light|class=PRIEST
home|Thunderbrew Distillery|npc=Innkeeper Belm|map=Dun Morogh|mapid=1426|x=47.3|y=52.4|note=Upstairs
turnin|Stocking Jetsteam|qid=317|npc=Pilot Bellowfiz|map=Dun Morogh|mapid=1426|x=49.3|y=48.4|note=The pilots stand at the depot; Razzle Sprysprocket is on the road back west, north of Kharanos.
accept|Evershine|qid=318|npc=Pilot Bellowfiz|map=Dun Morogh|mapid=1426|x=49.3|y=48.4
accept|Operation Recombobulation|qid=412|npc=Razzle Sprysprocket|map=Dun Morogh|mapid=1426|x=45.8|y=49.3|note=Razzle Sprysprocket, on the way back; below ground
accept|Frosthowl|qid=98326|npc=Gretta Ganter|map=Dun Morogh|mapid=1426|x=31.4|y=44.7|note=Brewnall Village sits on the lake west of Kharanos. Gretta Ganter's dock is the first stop; Rejold Barleybrew and Marleth Barleybrew are in the village beyond it. Gretta Ganter, on the dock
accept|Bitter Rivals|qid=310|npc=Marleth Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.5
turnin|Evershine|qid=318|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
accept|The Perfect Stout|qid=315|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
accept|A Favor for Evershine|qid=319|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
complete|A Favor for Evershine|qid=319|map=Dun Morogh|mapid=1426|x=30.2|y=42.3|era=1|note=Ice Claw Bears, Elder Crag Boars and Snow Leopards roam the hills around the lake and Brewnall Village. Kill 6 Ice Claw Bear; Kill 8 Elder Crag Boar; Kill 8 Snow Leopard
turnin|A Favor for Evershine|qid=319|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
accept|Return to Bellowfiz|qid=320|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
goto|Grizzled Den|map=Dun Morogh|mapid=1426|x=42.6|y=54.7|radius=30|note=Back to the Grizzled Den, the wendigo cave south-west of Kharanos where Mountaineer Gretchen camps. Flintfire's shipments lie on the cave floor, Mountaineer Cornelius is missing deep inside, and Frosthowl (level 9) keeps the Sack of Fish at the back. Careful: Wendigos, Elder Wendigos and Wendigo Shamans (up to level 8) stand close together inside the cave, so fights easily pull several at once; drawing them out one at a time with ranged attacks avoids this.
complete|Flintfire's Shipment|qid=98321|map=Dun Morogh|mapid=1426|x=41.7|y=52.9|era=1|note=Collect 8 Flintfire's Shipment
complete|Frosthowl|qid=98326|map=Dun Morogh|mapid=1426|x=39.3|y=48.8|era=1|note=Collect Sack of Fish from Frosthowl: Sack of Fish: Frosthowl, at the back
complete|The Grizzled Den|qid=313|map=Dun Morogh|mapid=1426|x=39.3|y=48.8|era=1|note=Collect 8 Wendigo Mane from Frosthowl
goto|Mountaineer Cornelius|map=Dun Morogh|mapid=1426|x=42.9|y=49.6|era=1|radius=30
complete|Secure the Mountain|qid=98319|note=Mountaineer Cornelius found
turnin|Secure the Mountain|qid=98319|npc=Mountaineer Gretchen|map=Dun Morogh|mapid=1426|x=44|y=57
accept|Secure the Mountain|qid=98323|npc=Mountaineer Gretchen|map=Dun Morogh|mapid=1426|x=44|y=57
turnin|Secure the Mountain|qid=98323|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8|note=Senir Whitebeard stands by Eric's campfire in front of the Thunderbrew Distillery; Tognus Flintfire is in the cellar west of it. Jarven Thunderbrew guards the Thunder Ale barrels in the distillery basement. Buy a Thunder Ale from Innkeeper Belm, click the guarded barrel, then hand the ale to Jarven Thunderbrew from his quest window (there is no quest to accept); after that, the unguarded barrel takes the Barleybrew Scalder.
accept|Frostmane Hold|qid=287|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8
turnin|Flintfire's Shipment|qid=98321|npc=Tognus Flintfire|map=Dun Morogh|mapid=1426|x=45.2|y=51.9|note=Tognus Flintfire, below ground
note|Buy Thunder Ale from Innkeeper Belm|map=Dun Morogh|mapid=1426|x=47.3|y=52.4|note=Thunder Ale, from Innkeeper Belm in the distillery; upstairs
turnin|Guarded Thunderbrew Barrel|qid=403|npc=Guarded Thunder Ale Barrel|map=Dun Morogh|mapid=1426|x=47.6|y=52.6|note=The Guarded Thunder Ale Barrel in the basement
turnin|Distracting Jarven|qid=308|npc=Jarven Thunderbrew|map=Dun Morogh|mapid=1426|x=47.6|y=52.6|note=Jarven Thunderbrew, beside the barrel; below ground
turnin|Bitter Rivals|qid=310|npc=Unguarded Thunder Ale Barrel|map=Dun Morogh|mapid=1426|x=47.6|y=52.6|note=The Unguarded Thunder Ale Barrel in the distillery; below ground
accept|Return to Marleth|qid=311|npc=Unguarded Thunder Ale Barrel|map=Dun Morogh|mapid=1426|x=47.6|y=52.6|why=Starts at an object: Unguarded Thunder Ale Barrel
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=47.5|y=52.5
complete|The Perfect Stout|qid=315|map=Dun Morogh|mapid=1426|x=41.6|y=44.3|era=1|note=The Shimmerweed grows in baskets up on Shimmer Ridge, the snowy slope north of the road between Kharanos and Brewnall: climb from the road west of Kharanos. The Frostmane Seers camped on the ridge drop it too. Collect 6 Shimmerweed from Shimmerweed Basket
turnin|The Perfect Stout|qid=315|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
accept|Shimmer Stout|qid=413|npc=Rejold Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.8
turnin|Return to Marleth|qid=311|npc=Marleth Barleybrew|map=Dun Morogh|mapid=1426|x=30.1|y=45.5
turnin|Frosthowl|qid=98326|npc=Gretta Ganter|map=Dun Morogh|mapid=1426|x=31.4|y=44.7
complete|Camping 101: Fishing|qid=96050|map=Dun Morogh|mapid=1426|x=35.4|y=40.1|era=1|note=Raise your fishing skill to 20: talk to the trainer
turnin|Camping 101: Fishing|qid=96050|npc=Paxton Ganter|map=Dun Morogh|mapid=1426|x=35.4|y=40.1|note=Paxton Ganter: Camping 101: Fishing
complete|Operation Recombobulation|qid=412|map=Dun Morogh|mapid=1426|x=28.1|y=36.7|era=1|note=Leper Gnomes wander the Gnomeregan road north of Brewnall Village and carry the cogs and gears. Frostmane Hold comes next, in the hills south-west of the village. Careful: the Leper Gnomes (8-10) walk the road in twos and threes, and many players died here: pull them one at a time. Collect 8 Restabilization Cog from Leper Gnome: Restabilization Cog: Leper Gnomes; Collect 8 Gyromechanic Gear from Leper Gnome: Gyromechanic Gear: Leper Gnomes
goto|Frostmane Hold|map=Dun Morogh|mapid=1426|x=25.1|y=50.9|radius=30
complete|Frostmane Hold|qid=287|map=Dun Morogh|mapid=1426|x=25.5|y=50.9|era=1|note=Frostmane Hold is the troll cave in the hills south-west of Brewnall Village. Kill Headhunters at its mouth, then walk through the cave to its far end: Fully explore Frostmane Hold ticks only in there, not on the hill above it. Careful: the Frostmane Hideskinners inside the Hold are level 9-10 and stand in pairs: pull them one at a time back to the mouth. Kill 5 Frostmane Headhunter: Frostmane Headhunter, below ground; Frostmane Headhunter; Fully explore Frostmane Hold
goto|Frostmane Hold|map=Dun Morogh|mapid=1426|x=21.3|y=54.2|era=1|radius=30
accept|Tundra MacGrann's Stolen Stash|qid=312|npc=Tundra MacGrann|map=Dun Morogh|mapid=1426|x=34.6|y=51.6|note=Tundra MacGrann camps in Chill Breeze Valley, south of the road back east from Brewnall to Kharanos. His meats are in the locker in Old Icebeard's cave, east of his camp. Old Icebeard is an elite yeti: wait out of sight until he wanders off on his patrol, then take the meats and leave before he comes back. You don't need to fight him.
complete|Tundra MacGrann's Stolen Stash|qid=312|map=Dun Morogh|mapid=1426|x=38.4|y=54|era=1|note=Collect MacGrann's Dried Meats from MacGrann's Meat Locker: MacGrann's Dried Meats: the meat locker; below ground
turnin|Tundra MacGrann's Stolen Stash|qid=312|npc=Tundra MacGrann|map=Dun Morogh|mapid=1426|x=34.6|y=51.6
turnin|Frostmane Hold|qid=287|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8|note=Back east through Kharanos: Senir Whitebeard by Eric's campfire takes the Frostmane Hold report, and Razzle Sprysprocket the cogs and gears. The Shaman quest here waits for level 10: a Shaman still short of it finishes on the Ice Claw Bears (7-8), Snow Leopards and Large Crag Boars in the fields just south of Kharanos.
accept|The Reports|qid=291|npc=Senir Whitebeard|map=Dun Morogh|mapid=1426|x=46.7|y=53.8|note=Senir Whitebeard: Senator Barin Redstone in Ironforge takes it
turnin|Operation Recombobulation|qid=412|npc=Razzle Sprysprocket|map=Dun Morogh|mapid=1426|x=45.8|y=49.3|note=Razzle Sprysprocket, below ground
level|10|class=SHAMAN
accept|Call of Fire|qid=94449|npc=Ingrid Dunwald|map=Dun Morogh|mapid=1426|x=47.5|y=52|note=Ingrid Dunwald: Bruegs Kindleborn by the South Gate takes it|class=SHAMAN
turnin|Return to Bellowfiz|qid=320|npc=Pilot Bellowfiz|map=Dun Morogh|mapid=1426|x=49.3|y=48.4|note=Follow the road north-east from Kharanos to the depot: the whole east of Dun Morogh is one sweep from here.
turnin|The Grizzled Den|qid=313|npc=Pilot Stonegear|map=Dun Morogh|mapid=1426|x=49.5|y=48.5|note=Pilot Stonegear, beside him
accept|A Visitor to Dun Morogh|qid=96408|npc=Beldin Steelgrill|map=Dun Morogh|mapid=1426|x=50.4|y=49
turnin|Dawn in the Mountains|qid=99158|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8|note=Follow the road east past the depot to Misty Pine Refuge.
accept|Finding Warmth|qid=99159|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
complete|Finding Warmth|qid=99159|map=Dun Morogh|mapid=1426|x=57.3|y=46.4|era=1|note=The firewood lies in the snow around the frozen lake by the refuge. Collect 14 Mostly Dry Firewood from Fallen Log
turnin|Finding Warmth|qid=99159|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
accept|Rime's Wrath|qid=99160|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
accept|Treacherous Cold|qid=99162|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
complete|Rime's Wrath|qid=99160|map=Dun Morogh|mapid=1426|x=57|y=44.6|era=1|note=Kill 10 Minor Ice Elemental: Minor Ice Elemental along the way to Father Gavin
complete|Treacherous Cold|qid=99162|map=Dun Morogh|mapid=1426|x=59.8|y=50.1|era=1|note=The three rifles lie in the snow around the frozen lake by the refuge. Minor Ice Elementals drift around the lake and along the way: kill them as you go for Rime's Wrath. Finish off the Minor Ice Elementals around the small lake just west of the refuge if you are still short. Collect Sunhammer's Rifle; Collect Coalbeard's Rifle; Collect Stoneanvil's Rifle
complete|Rime's Wrath|qid=99160|map=Dun Morogh|mapid=1426|x=56.4|y=44.7|note=Kill 10 Minor Ice Elemental: Minor Ice Elemental, around the small lake
turnin|Treacherous Cold|qid=99162|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
turnin|Rime's Wrath|qid=99160|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
accept|Rime's Wrath|qid=99161|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
complete|Rime's Wrath|qid=99161|map=Dun Morogh|mapid=1426|x=58.3|y=42.1|era=1|note=Avala's Core is by the frozen lake, among the ice elementals. Collect Avala's Core from Avala
turnin|Rime's Wrath|qid=99161|npc=Father Gavin|map=Dun Morogh|mapid=1426|x=57.6|y=44.8
goto|Kharanos|map=Dun Morogh|mapid=1426|x=45.8|y=53|era=1|radius=30|class=HUNTER
accept|Never Saddle on Quality|qid=95212|npc=Rudra Amberstill|map=Dun Morogh|mapid=1426|x=63|y=50
accept|Protecting the Herd|qid=314|npc=Rudra Amberstill|map=Dun Morogh|mapid=1426|x=63|y=50
turnin|A Visitor to Dun Morogh|qid=96408|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4|note=Farsen camps on the ridge overlooking the Gol'Bolar Quarry from the west. Talk to him for his farsight.
accept|Farsen's Watch|qid=96392|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
complete|Farsen's Watch|qid=96392|map=Dun Morogh|mapid=1426|x=64.9|y=58.5|era=1|note=Talk to Earthseer Farsen
turnin|Farsen's Watch|qid=96392|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
accept|Nip 'Em in the Bud|qid=96390|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
accept|The Public Servant|qid=433|npc=Senator Mehr Stonehallow|map=Dun Morogh|mapid=1426|x=68.6|y=55.9|note=The quarry lies just east of Farsen's ridge. Senator Mehr Stonehallow, in the quarry
accept|The Quarry's Smith|qid=95217|npc=Frast Dokner|map=Dun Morogh|mapid=1426|x=68.8|y=55.9|note=Frast Dokner: blacksmiths only
accept|Those Blasted Troggs!|qid=432|npc=Foreman Stonebrow|map=Dun Morogh|mapid=1426|x=69|y=56.3
complete|Those Blasted Troggs!|qid=432|map=Dun Morogh|mapid=1426|x=69.7|y=57.1|era=1|note=Rockjaw Skullthumpers, Bonesnappers and Ambushers share the quarry and the slopes north of it; the Ambushers drop the Empty Powder Keg. Kill 6 Rockjaw Skullthumper
complete|The Public Servant|qid=433|map=Dun Morogh|mapid=1426|x=70.7|y=56.6|era=1|note=Kill 10 Rockjaw Bonesnapper
accept|Stolen Blasting Powder|qid=95213
turnin|Those Blasted Troggs!|qid=432|npc=Foreman Stonebrow|map=Dun Morogh|mapid=1426|x=69|y=56.3
turnin|The Public Servant|qid=433|npc=Senator Mehr Stonehallow|map=Dun Morogh|mapid=1426|x=68.6|y=55.9
turnin|Stolen Blasting Powder|qid=95213|npc=Quarrymaster Thesten|map=Dun Morogh|mapid=1426|x=69.1|y=54.8
accept|Stolen Blasting Powder|qid=95214|npc=Quarrymaster Thesten|map=Dun Morogh|mapid=1426|x=69.1|y=54.8
complete|Stolen Blasting Powder|qid=95214|map=Dun Morogh|mapid=1426|x=70.8|y=53.1|era=1|note=Rockjaw Ambushers by Helm's Bed Lake, north of the quarry, and Rockjaw Backbreakers further east drop the Stolen Blasting Powder. Dark Iron Spies sneak around the lake shore east of the quarry; one of them drops the Dark Iron Map. Collect 16 Stolen Blasting Powder from Rockjaw Backbreaker
complete|Nip 'Em in the Bud|qid=96390|map=Dun Morogh|mapid=1426|x=76.9|y=60|era=1|note=Kill 10 Dark Iron Spy
accept|Underground Map|qid=96391
complete|Never Saddle on Quality|qid=95212|map=Dun Morogh|mapid=1426|x=77.7|y=59.4|era=1|note=Snow Leopards and boars roam the snow between the ranch and the quarry. Blacksmiths: Copper Bars come from smelting Copper Ore or the trade vendors. Collect 6 Pristine Leopard Pelt from Elder Snow Leopard
complete|The Quarry's Smith|qid=95217|map=Dun Morogh|mapid=1426|x=78.7|y=59.3|era=1|note=Collect 4 Toughened Boar Hide from Scarred Crag Boar
turnin|Stolen Blasting Powder|qid=95214|npc=Quarrymaster Thesten|map=Dun Morogh|mapid=1426|x=69.1|y=54.8
turnin|The Quarry's Smith|qid=95217|npc=Frast Dokner|map=Dun Morogh|mapid=1426|x=68.8|y=55.9
complete|Protecting the Herd|qid=314|map=Dun Morogh|mapid=1426|x=62.6|y=46|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Vagash is a level 12 elite: take him on with a group. Alone, skip it: the Loch Modan quests ahead make up the experience. Collect Fang of Vagash from Vagash: Below ground
turnin|Never Saddle on Quality|qid=95212|npc=Rudra Amberstill|map=Dun Morogh|mapid=1426|x=63|y=50|note=On the road back west to Ironforge.
turnin|Protecting the Herd|qid=314|npc=Rudra Amberstill|map=Dun Morogh|mapid=1426|x=63|y=50
turnin|Nip 'Em in the Bud|qid=96390|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
turnin|Underground Map|qid=96391|npc=Earthseer Farsen|map=Dun Morogh|mapid=1426|x=64.8|y=58.4
accept|The Lost Pilot|qid=419|npc=Pilot Hammerfoot|map=Dun Morogh|mapid=1426|x=83.8|y=39.3|note=Follow the road east and take its northern fork to the North Gate Outpost: Pilot Hammerfoot waits there, and the dwarven corpse lies up the pass to the west of him. The South Gate and its tunnel into Loch Modan come next, down the road to the south.
turnin|The Lost Pilot|qid=419|npc=A Dwarven Corpse|map=Dun Morogh|mapid=1426|x=79.7|y=36.2
accept|A Pilot's Revenge|qid=417|npc=A Dwarven Corpse|map=Dun Morogh|mapid=1426|x=79.7|y=36.2|why=Starts at an object: A Dwarven Corpse
complete|A Pilot's Revenge|qid=417|map=Dun Morogh|mapid=1426|x=78.3|y=37.8|era=1|note=Collect Mangy Claw from Mangeclaw: Mangy Claw: Mangeclaw
turnin|A Pilot's Revenge|qid=417|npc=Pilot Hammerfoot|map=Dun Morogh|mapid=1426|x=83.8|y=39.3
turnin|Shimmer Stout|qid=413|npc=Mountaineer Barleybrew|map=Dun Morogh|mapid=1426|x=86.2|y=48.9|note=Back south down the road to the South Gate Outpost at the Loch Modan tunnel.
accept|Stout to Kadrell|qid=414|npc=Mountaineer Barleybrew|map=Dun Morogh|mapid=1426|x=86.2|y=48.9
turnin|Call of Fire|qid=94449|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7|class=SHAMAN|note=Bruegs Kindleborn waits in a cave above the farm north-west of the South Gate Outpost; the path up starts behind the farm.
accept|Call of Fire|qid=94465|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7|class=SHAMAN
goto|Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=66|era=1|radius=30|class=SHAMAN
turnin|Call of Fire|qid=94465|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=65.9|class=SHAMAN|note=Go through the tunnel into Loch Modan. Just past it, a path marked by stones climbs the hills on the right of the road north to Braldir Ashmantle's camp.
accept|Call of Fire|qid=94466|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32.2|y=65.9|class=SHAMAN
goto|Loch Modan|map=Loch Modan|mapid=1432|x=22|y=73|radius=30|note=East through the South Gate tunnel into Loch Modan. Mountaineer Cobbleflint and Captain Rugelfuss stand at the dwarven post just past it.
accept|In Defense of the King's Lands|qid=224|npc=Mountaineer Cobbleflint|map=Loch Modan|mapid=1432|x=22|y=73
accept|The Trogg Threat|qid=267|npc=Captain Rugelfuss|map=Loch Modan|mapid=1432|x=23.1|y=73.8
complete|In Defense of the King's Lands|qid=224|map=Loch Modan|mapid=1432|x=29.6|y=72.9|era=1|note=North of the post, west of the road: the Stonesplinter troggs and scouts camp in the hills. Both drop the Trogg Stone Teeth. Careful: pull the Stonesplinter Scouts and Troggs one at a time. Stay at the north edge of the valley; Headsplitter patrols the deeper camps. Kill 10 Stonesplinter Trogg; Kill 10 Stonesplinter Scout
complete|The Trogg Threat|qid=267|map=Loch Modan|mapid=1432|x=29.6|y=72.9|era=1|note=Collect 8 Trogg Stone Tooth from Stonesplinter Trogg
turnin|In Defense of the King's Lands|qid=224|npc=Mountaineer Cobbleflint|map=Loch Modan|mapid=1432|x=22|y=73.3
turnin|The Trogg Threat|qid=267|npc=Captain Rugelfuss|map=Loch Modan|mapid=1432|x=23.1|y=73.8
turnin|Stout to Kadrell|qid=414|npc=Mountaineer Kadrell|map=Loch Modan|mapid=1432|x=33.8|y=48.3|era=1|note=North up the road to Thelsamar. Mountaineer Kadrell walks the road through town, Vidra Hearthstove stands outside the Stoutlager Inn, Brock Stoneseeker on the east side of town; Thorgrum Borrelson keeps the gryphons.
accept|Rat Catching|qid=416|npc=Mountaineer Kadrell|map=Loch Modan|mapid=1432|x=33.8|y=48.3|era=1
accept|Mountaineer Stormpike's Task|qid=1339|npc=Mountaineer Kadrell|map=Loch Modan|mapid=1432|x=33.8|y=48.3|era=1
accept|Thelsamar Blood Sausages|qid=418|npc=Vidra Hearthstove|map=Loch Modan|mapid=1432|x=34.8|y=49.1
accept|Honor Students|qid=6387|npc=Brock Stoneseeker|map=Loch Modan|mapid=1432|x=37|y=47.9
turnin|Honor Students|qid=6387|npc=Thorgrum Borrelson|map=Loch Modan|mapid=1432|x=33.9|y=50.7|note=Thorgrum Borrelson, the gryphon master
accept|Ride to Ironforge|qid=6391|npc=Thorgrum Borrelson|map=Loch Modan|mapid=1432|x=33.9|y=50.7|note=Thorgrum Borrelson: for Golnir Bouldertoe in Ironforge
note|Get the flight path at Thelsamar|npc=Thorgrum Borrelson|map=Loch Modan|mapid=1432|x=33.9|y=50.7
complete|Rat Catching|qid=416|map=Loch Modan|mapid=1432|x=27.4|y=44.6|era=1|note=North through the hills west of the road to Mountaineer Stormpike at the Algaz Station. The Tunnel Rat kobolds dig in the hills on the way; Elder Black Bears, Mountain Boars and Forest Lurkers roam the same ground. Collect 12 Tunnel Rat Ear from Tunnel Rat Vermin: Tunnel Rat Ear: Tunnel Rat kobolds
complete|Thelsamar Blood Sausages|qid=418|map=Loch Modan|mapid=1432|x=29.9|y=46.8|era=1|note=Collect 3 Boar Intestines from Mountain Boar: Boar Intestines: Mountain Boars; Collect 3 Bear Meat from Elder Black Bear: Bear Meat: Elder Black Bears; Collect 3 Spider Ichor from Forest Lurker: Spider Ichor: Forest Lurkers
turnin|Mountaineer Stormpike's Task|qid=1339|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.6|y=18.5
accept|Filthy Paws|qid=307|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.6|y=18.5
accept|Stormpike's Order|qid=1338|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.6|y=18.5|note=Furen Longbeard in Stormwind takes it
complete|Filthy Paws|qid=307|map=Loch Modan|mapid=1432|x=34.8|y=23.4|era=1|note=East along the hills to the mine at the north end of the loch: the Miners' League crates sit in its tunnels, among more Tunnel Rats. Shamans: the Tunnel Rat Geomancers (level 12-13) here carry the Fire Tar. Careful: the Tunnel Rat Geomancers (12-13) cast from range in the narrow tunnels: pull them one at a time. Collect 4 Miners' Gear from Miners' League Crates: Miners' Gear, from the crates
complete|Call of Fire|qid=94466|map=Loch Modan|mapid=1432|x=35.1|y=23.9|era=1|note=Collect Fire Tar from Tunnel Rat Geomancer: Fire Tar: Tunnel Rat Geomancers|class=SHAMAN
turnin|Filthy Paws|qid=307|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.6|y=18.5
turnin|Rat Catching|qid=416|npc=Mountaineer Kadrell|map=Loch Modan|mapid=1432|x=33.8|y=48.3|era=1|note=South down the road to Thelsamar, finishing the ears, meat and ichor on the way. Mountaineer Kadrell walks the road through town.
turnin|Thelsamar Blood Sausages|qid=418|npc=Vidra Hearthstove|map=Loch Modan|mapid=1432|x=34.8|y=49.1
fly|Ironforge|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
complete|Call of Fire|qid=94466|map=Loch Modan|mapid=1432|x=36.8|y=77.8|era=1|note=South down the road past the tunnel post into Stonesplinter Valley: the Stonesplinter Seers (level 13-14) stand among the troggs in its middle. Stay out of the far south end, where Shamans and Bonesnappers (level 15-16) camp, and keep clear of Headsplitter (15) on his walk. The Seers come with other troggs and cast from range: pull one at a time. Collect Reagent Pouch from Stonesplinter Seer: Reagent Pouch: Stonesplinter Seers|class=SHAMAN
turnin|Call of Fire|qid=94466|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32|y=66.1|class=SHAMAN|note=Back north to Braldir Ashmantle's camp above the tunnel. Braldir Ashmantle gives you the Fire Sapta. Climb to the peak above his camp, drink the Sapta beside the Spirit Stone and defeat the Minor Manifestation of Fire, then place its Glowing Ember in the Brazier of the Dormant Flame, atop the Shrine of Eternal Flame.
accept|Call of Fire|qid=94467|npc=Braldir Ashmantle|map=Loch Modan|mapid=1432|x=32|y=66.1|class=SHAMAN
complete|Call of Fire|qid=94467|map=Loch Modan|mapid=1432|x=31.9|y=64.5|era=1|note=Use Fire Sapta: Fire Sapta, beside the Spirit Stone; Collect Glowing Ember from Minor Manifestation of Fire: Glowing Ember: Minor Manifestation of Fire|class=SHAMAN
turnin|Call of Fire|qid=94467|npc=Brazier of the Dormant Flame|map=Loch Modan|mapid=1432|x=31.9|y=64.5|era=1|class=SHAMAN
accept|Call of Fire|qid=94468|npc=Brazier of the Dormant Flame|map=Loch Modan|mapid=1432|x=31.9|y=64.5|era=1|why=Starts at an object: Brazier of the Dormant Flame|class=SHAMAN
turnin|Call of Fire|qid=94468|npc=Bruegs Kindleborn|map=Dun Morogh|mapid=1426|x=87.6|y=43.7|note=Back through the tunnel to Bruegs Kindleborn' cave above the farm, then west along the road to Ironforge. Bruegs Kindleborn: Searing Totem, your Fire Totem and the Totem of Charged Flames|class=SHAMAN
goto|Ironforge|map=Ironforge|mapid=1455|x=21.6|y=77.8|era=1|radius=30|note=Golnir Bouldertoe works at the Great Forge's north end, and Gryth Thurden keeps the gryphons in the Great Forge, where the flight from Thelsamar lands.
turnin|Ride to Ironforge|qid=6391|npc=Golnir Bouldertoe|map=Ironforge|mapid=1455|x=50.9|y=26.4|note=Golnir Bouldertoe, in the Great Forge
accept|Gryth Thurden|qid=6388|npc=Golnir Bouldertoe|map=Ironforge|mapid=1455|x=50.9|y=26.4
turnin|Gryth Thurden|qid=6388|npc=Gryth Thurden|map=Ironforge|mapid=1455|x=55.7|y=47.2|note=Gryth Thurden, the gryphon master in the Great Forge
note|Get the flight path at Ironforge|npc=Gryth Thurden|map=Ironforge|mapid=1455|x=55.7|y=47.2
complete|Camping 101: Herbalism|qid=96055|map=Ironforge|mapid=1455|x=55.4|y=58.8|era=1|note=Raise your herbalism skill to 20: talk to the trainer
turnin|Camping 101: Herbalism|qid=96055|npc=Reyna Stonebranch|map=Ironforge|mapid=1455|x=55.4|y=58.8|note=Reyna Stonebranch: Camping 101: Herbalism
complete|Camping 101: Skinning|qid=96056|map=Ironforge|mapid=1455|x=39.3|y=32.6|era=1|note=Raise your skinning skill to 20: talk to the trainer
turnin|Camping 101: Skinning|qid=96056|npc=Balthus Stoneflayer|map=Ironforge|mapid=1455|x=39.3|y=32.6|note=Balthus Stoneflayer: Camping 101: Skinning
complete|Camping 101: Leatherworking|qid=96031|map=Ironforge|mapid=1455|x=38.9|y=32.5|era=1|note=Raise your leatherworking skill to 20: talk to the trainer
turnin|Camping 101: Leatherworking|qid=96031|npc=Gretta Finespindle|map=Ironforge|mapid=1455|x=38.9|y=32.5|note=Gretta Finespindle, beside Balthus Stoneflayer: Camping 101: Leatherworking
complete|Camping 101: Tailoring|qid=96057|map=Ironforge|mapid=1455|x=43.3|y=28.4|era=1|note=Raise your tailoring skill to 20: talk to the trainer
turnin|Camping 101: Tailoring|qid=96057|npc=Uthrar Threx|map=Ironforge|mapid=1455|x=43.3|y=28.4|note=Uthrar Threx: Camping 101: Tailoring
accept|Camping 101: Alchemy|qid=96045|npc=Vosur Brakthel|map=Ironforge|mapid=1455|x=66.3|y=54.8|note=Vosur Brakthel gives it and takes it back once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile.
complete|Camping 101: Alchemy|qid=96045|map=Ironforge|mapid=1455|x=66.2|y=55.2|era=1|note=Raise your alchemy skill to 20: talk to the trainer
turnin|Camping 101: Alchemy|qid=96045|npc=Vosur Brakthel|map=Ironforge|mapid=1455|x=66.2|y=55.2|note=Vosur Brakthel, who gave it
accept|Camping 101: Enchanting|qid=96059|npc=Thonys Pillarstone|map=Ironforge|mapid=1455|x=60.3|y=45.2|note=Thonys Pillarstone gives it and takes it back once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile.
complete|Camping 101: Enchanting|qid=96059|map=Ironforge|mapid=1455|x=60.1|y=44.9|era=1|note=Raise your enchanting skill to 20: talk to the trainer
turnin|Camping 101: Enchanting|qid=96059|npc=Thonys Pillarstone|map=Ironforge|mapid=1455|x=60.1|y=44.9|note=Thonys Pillarstone, who gave it
accept|Your Package Has Arrived|qid=97263|npc=Misplaced Packages|map=Ironforge|mapid=1455|x=72|y=49.3|why=Starts at an object: Misplaced Packages|note=East from the Great Forge into Tinker Town: the Misplaced Packages lie by its mailbox. From here the guide goes once round the city: north to the Forlorn Cavern, west to the Mystic Ward, south through the Commons to the High Seat, east through the Military Ward and back to Tinker Town for the tram. Misplaced Packages, by the mailbox in Tinker Town
turnin|Your Package Has Arrived|qid=97263|npc=Eldrun Stormbreaker|map=Ironforge|mapid=1455|x=47.8|y=13.7|note=North of the Great Forge: Eldrun Stormbreaker, the shaman trainer, stands at the south end of the Forlorn Cavern, the rogue and warlock trainers and Lago Blackwrench just north of him.
accept|The Slaughtered Lamb|qid=1715|npc=Lago Blackwrench|map=Ironforge|mapid=1455|x=47.7|y=10|note=Lago Blackwrench: Gakin the Darkbinder in Stormwind takes it|class=WARLOCK
train|Train at your class trainer|map=Ironforge|mapid=1455|x=47.2|y=13.7|class=ROGUE,SHAMAN,WARLOCK
level|12|class=PALADIN|note=West from the Forlorn Cavern into the Mystic Ward: Brandur Ironhammer, Tiza Battleforge and Muiredon Battleforge are in the Hall of Mysteries, Tiza and Muiredon on its upper floor: the stairs up start just north-east of Brandur Ironhammer. John Turner, a beggar, wanders the city. He asks for ten Linen Cloth: the troggs and trolls of Dun Morogh drop it, and the Auction House sells it.
level|12|class=PALADIN|note=Narm Faulk lies dead by the shore of Helm's Bed Lake, east along the road out of Ironforge, and the Symbol of Life raises him. The Dark Iron Spies sneaking around the lake carry the script.
level|12|class=PALADIN
accept|Confounding Flash|qid=94817|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=25.1|y=9.8|note=The paladin, priest and mage trainers are in the Hall of Mysteries, in the Mystic Ward. High Priestess Mims: Confounding Flash, her own copy of the letter|race=Gnome|class=PRIEST
turnin|Confounding Flash|qid=94817|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=25.1|y=9.8|race=Gnome|class=PRIEST
train|Train at your class trainer|map=Ironforge|mapid=1455|x=25.1|y=10.2|class=PALADIN,PRIEST,MAGE
turnin|The Reports|qid=291|npc=Senator Barin Redstone|map=Ironforge|mapid=1455|x=39.4|y=56.8|note=South through the Commons: Senator Barin Redstone stands in the High Seat with King Magni. Senator Barin Redstone, in the High Seat with King Magni
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.2|y=89.1|class=PALADIN|note=While you're here: learn Two-Handed Axes from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Paladin fastest.
train|Train at your class trainer|map=Ironforge|mapid=1455|x=66.1|y=88.2|class=WARRIOR,HUNTER|note=East to the Military Ward: the warrior trainers and Buliwyf Stonehand in the Hall of Arms, the hunter trainers beside it.
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.2|y=89.1|class=WARRIOR|note=While you're here: learn Two-Handed Axes from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.2|y=89.1|class=WARRIOR|note=While you're here: learn Two-Handed Maces from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=36|y=64.2|note=Theridran in Stormwind; Dun Morogh has no druid trainer|class=DRUID
goto|Deeprun Tram|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30|note=East back into Tinker Town: the Deeprun Tram leaves from its east end. Ride it to Stormwind.
goto|Deeprun Tram|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30|note=Monty is on the Ironforge platform of the Deeprun Tram, and his brother Nipsy is at the Stormwind end. The tram has no map inside, so the city markers show the entrances, not the brothers.
accept|Deeprun Rat Roundup|qid=6661|npc=Monty|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|note=Monty, on the Ironforge platform
complete|Deeprun Rat Roundup|qid=6661|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|note=Use Rat Catcher's Flute; Kill 5 Deeprun Rat: Deeprun Rat: use the Rat Catcher's Flute
turnin|Deeprun Rat Roundup|qid=6661|npc=Monty|map=Ironforge|mapid=1455|x=78|y=51.4|era=1
accept|Me Brother, Nipsy|qid=6662|npc=Monty|map=Ironforge|mapid=1455|x=78|y=51.4|era=1
turnin|Me Brother, Nipsy|qid=6662|npc=Nipsy|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|note=Ride the tram to Stormwind: Nipsy waits on the Stormwind platform. Furen Longbeard stands in the Dwarven District, just outside the tram. Nipsy, on the Stormwind platform
goto|Stormwind City|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30
turnin|Stormpike's Order|qid=1338|npc=Furen Longbeard|map=Stormwind|mapid=1453|x=64.4|y=37.4
accept|Humble Beginnings|qid=399|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=From the Dwarven District south-west to Cathedral Square: Baros Alexston's compass is in his old house in Westfall, on the way. The flight master and the Trade District are south of the square.
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30
note|Get the flight path at Stormwind|npc=Dungar Longdrink|map=Stormwind|mapid=1453|x=71.2|y=72.2
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|class=PALADIN|note=While you're here: learn Two-Handed Swords from Woo Ping (Trade District, 10 silver); two-handers level a Paladin fastest.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|class=HUNTER|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|class=ROGUE|note=While you're here: learn Swords from Woo Ping (Trade District, 10 silver); a sword in the main hand levels a Rogue steadily.
accept|A Warrior's Training|qid=1638|npc=Ilsa Corbin|map=Stormwind|mapid=1453|x=80.5|y=59.7|class=WARRIOR|note=Ilsa Corbin trains warriors in Old Town, near Osric's shop; the tram from Ironforge arrives in the Dwarven District, north of it. Harry Burlguard and Bartleby stand together by the Pig and Whistle Tavern there. Bartleby fights you for his mug. If Ilsa Corbin doesn't offer A Warrior's Training, go straight to Harry Burlguard: he gives Bartleby the Drunk without it.
turnin|A Warrior's Training|qid=1638|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|class=WARRIOR
accept|Bartleby the Drunk|qid=1639|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|class=WARRIOR
turnin|Bartleby the Drunk|qid=1639|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|class=WARRIOR
accept|Beat Bartleby|qid=1640|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|class=WARRIOR
complete|Beat Bartleby|qid=1640|map=Stormwind|mapid=1453|x=76.6|y=52.8|note=Kill Bartleby: Beat Bartleby|class=WARRIOR
turnin|Beat Bartleby|qid=1640|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|class=WARRIOR
accept|Bartleby's Mug|qid=1665|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|class=WARRIOR
turnin|Bartleby's Mug|qid=1665|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|note=Harry Burlguard: Defensive Stance|class=WARRIOR
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=64|y=68.8|class=WARRIOR|note=While you're here: learn Two-Handed Swords from Woo Ping (Trade District, 10 silver); two-handers level a Warrior fastest.
turnin|The Slaughtered Lamb|qid=1715|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|class=WARLOCK|note=Gakin the Darkbinder waits in the cellar of the Slaughtered Lamb, in the Mage Quarter.
accept|Surena Caledon|qid=1688|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Surena Caledon: her choker and The Binding are on Westfall's east-Elwynn loop|class=WARLOCK
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=WARLOCK|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a staff carries more spell stats than a one-hander while you level.
accept|Mirror Lake|qid=1861|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.7|y=85.9|class=MAGE|note=Jennea Cannon stands in the Wizard's Sanctum, the tower of the Mage Quarter; she gives you a flask for the Mirror Lake waterfall.
complete|Mirror Lake|qid=1861|map=Elwynn Forest|mapid=1429|x=28.6|y=61.4|era=1|note=The Mirror Lake waterfall is south-west of Stormwind's main gate, on the way west to Westfall. Use Jennea's Flask; Collect Mirror Lake Water Sample from Mirror Lake Waterwall|class=MAGE
goto|Goldshire|map=Elwynn Forest|mapid=1429|x=42.1|y=65.9|era=1|radius=30|note=Leave Stormwind by the main gate and follow the road south to Goldshire: east Elwynn comes before Westfall.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_HUMAN_01_ELWYNN_FOREST|title=Elwynn Forest|bracket=1-10|faction=Alliance|levels=1-11|zone=Elwynn Forest|confidence=external|source=polestar|races=Human|next=AP_ALLIANCE_02_WESTFALL
accept|A Threat Within|qid=783|npc=Deputy Willem|map=Elwynn Forest|mapid=1429|x=48|y=42.9|note=You start in front of the Abbey. Deputy Willem stands at the foot of the steps, Marshal McBride inside the hall, Brother Paxton and Daniel in the library to the right, Eagan Peltskinner outside the north-west corner.
turnin|A Threat Within|qid=783|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=48.8|y=41.6|note=Marshal McBride, inside
accept|Kobold Camp Cleanup|qid=7|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=48.8|y=41.6
accept|Eagan Peltskinner|qid=5261|npc=Deputy Willem|map=Elwynn Forest|mapid=1429|x=48|y=42.9
turnin|Eagan Peltskinner|qid=5261|npc=Eagan Peltskinner|map=Elwynn Forest|mapid=1429|x=48.8|y=40.1
accept|Wolves Across the Border|qid=33|npc=Eagan Peltskinner|map=Elwynn Forest|mapid=1429|x=48.8|y=40.1
accept|The Stolen Tome|qid=1598|npc=Drusilla La Salle|map=Elwynn Forest|mapid=1429|x=49.8|y=42.7|note=Drusilla La Salle, outside the Abbey|class=WARLOCK
complete|Wolves Across the Border|qid=33|map=Elwynn Forest|mapid=1429|x=50.9|y=44.4|era=1|note=Young Wolves and Timber Wolves roam the fields right around the Abbey. Collect 8 Tough Wolf Meat from Timber Wolf
accept|Brotherhood of Thieves|qid=18|npc=Deputy Willem|map=Elwynn Forest|mapid=1429|x=48|y=42.9|note=Mages: Khelden Bremen, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart. Deputy Willem, back at the Abbey steps
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=49.8|y=42.7
complete|Kobold Camp Cleanup|qid=7|map=Elwynn Forest|mapid=1429|x=48.1|y=37|era=1|note=Kobold Vermin dig in the vineyards north-east of the Abbey. Now and then one drops a Nibbled-On Book: right-click it. Kill 10 Kobold Vermin
accept|Nibbled-On Book|qid=91741
turnin|Nibbled-On Book|qid=91741|npc=Brother Paxton|map=Elwynn Forest|mapid=1429|x=49.5|y=40.4
accept|Book Inventory|qid=92124|npc=Brother Paxton|map=Elwynn Forest|mapid=1429|x=49.5|y=40.4|note=Inside
turnin|Book Inventory|qid=92124|npc=Daniel|map=Elwynn Forest|mapid=1429|x=49.4|y=40.5|note=Daniel, in the library; inside
accept|Rascally Rodents|qid=91743|npc=Brother Paxton|map=Elwynn Forest|mapid=1429|x=49.5|y=40.4
turnin|Kobold Camp Cleanup|qid=7|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Marshal McBride, inside
accept|Investigate Echo Ridge|qid=15|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2
accept|Simple Letter|qid=3100|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Marshal McBride: Simple Letter|class=WARRIOR
accept|Consecrated Letter|qid=3101|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Marshal McBride: Consecrated Letter|class=PALADIN
accept|A Scribbled Letter|qid=92479|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Marshal McBride: A Scribbled Letter|class=HUNTER
accept|Encrypted Letter|qid=3102|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Marshal McBride: Encrypted Letter|class=ROGUE
accept|Hallowed Letter|qid=3103|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Marshal McBride: Hallowed Letter|class=PRIEST
accept|Glyphic Letter|qid=3104|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Marshal McBride: Glyphic Letter|class=MAGE
accept|Tainted Letter|qid=3105|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Marshal McBride: Tainted Letter|class=WARLOCK
turnin|Wolves Across the Border|qid=33|npc=Eagan Peltskinner|map=Elwynn Forest|mapid=1429|x=48.8|y=40.1
complete|Rascally Rodents|qid=91743|map=Elwynn Forest|mapid=1429|x=49.3|y=37|era=1|note=Follow the path north to the mine. Kobold Workers swarm outside it; every kobold in the valley can drop the Stolen Books. Now and then a kobold here drops a Nibbled-On Book: right-click it and hand it to Brother Paxton on your next Abbey stop. Collect 8 Stolen Book from Kobold Vermin: Stolen Books
complete|Investigate Echo Ridge|qid=15|map=Elwynn Forest|mapid=1429|x=48.8|y=35.6|era=1|note=Kill 10 Kobold Worker
accept|Nibbled-On Book|qid=91741
turnin|Investigate Echo Ridge|qid=15|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2|note=Tordrin Sternblade stands behind the Abbey, by the stables. Khelden Bremen, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart. Marshal McBride, inside
accept|Skirmish at Echo Ridge|qid=21|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2
turnin|Nibbled-On Book|qid=91741|npc=Brother Paxton|map=Elwynn Forest|mapid=1429|x=49.5|y=40.4
turnin|Rascally Rodents|qid=91743|npc=Brother Paxton|map=Elwynn Forest|mapid=1429|x=49.5|y=40.4
accept|Mining Consultant|qid=91745|npc=Brother Paxton|map=Elwynn Forest|mapid=1429|x=49.5|y=40.4|note=Inside
turnin|Simple Letter|qid=3100|npc=Llane Beshere|map=Elwynn Forest|mapid=1429|x=50.1|y=42.2|note=Llane Beshere, the warrior trainer; inside|class=WARRIOR
turnin|Consecrated Letter|qid=3101|npc=Brother Sammuel|map=Elwynn Forest|mapid=1429|x=50.3|y=42.1|note=Brother Sammuel, the paladin trainer|class=PALADIN
turnin|A Scribbled Letter|qid=92479|npc=Tordrin Sternblade|map=Elwynn Forest|mapid=1429|x=51.2|y=41|note=Tordrin Sternblade, by the Abbey|class=HUNTER
turnin|Encrypted Letter|qid=3102|npc=Jorik Kerridan|map=Elwynn Forest|mapid=1429|x=50.3|y=39.9|note=Jorik Kerridan, the rogue trainer|class=ROGUE
turnin|Hallowed Letter|qid=3103|npc=Priestess Anetta|map=Elwynn Forest|mapid=1429|x=49.7|y=39.5|note=Priestess Anetta, the priest trainer|class=PRIEST
turnin|Glyphic Letter|qid=3104|npc=Khelden Bremen|map=Elwynn Forest|mapid=1429|x=49.6|y=39.5|note=Khelden Bremen, the mage trainer, inside the Abbey|class=MAGE
turnin|Tainted Letter|qid=3105|npc=Drusilla La Salle|map=Elwynn Forest|mapid=1429|x=49.8|y=42.7|note=Drusilla La Salle, outside the Abbey|class=WARLOCK
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=49.8|y=42.7
complete|Brotherhood of Thieves|qid=18|map=Elwynn Forest|mapid=1429|x=51.8|y=47.4|era=1|note=Defias Thugs camp in the clearing east of the Abbey and along the valley's east side. Collect 12 Red Burlap Bandana from Defias Thug: Red Burlap Bandanas
complete|The Stolen Tome|qid=1598|map=Elwynn Forest|mapid=1429|x=56.6|y=44|era=1|note=Collect Powers of the Void from Stolen Books: Powers of the Void: the Stolen Books in the Defias camp|class=WARLOCK
turnin|Brotherhood of Thieves|qid=18|npc=Deputy Willem|map=Elwynn Forest|mapid=1429|x=48|y=42.9|note=She stands by her cart at the vineyard east of the Abbey.
accept|Bounty on Garrick Padfoot|qid=6|npc=Deputy Willem|map=Elwynn Forest|mapid=1429|x=48|y=42.9
accept|Milly Osworth|qid=3903|npc=Deputy Willem|map=Elwynn Forest|mapid=1429|x=48|y=42.9
turnin|The Stolen Tome|qid=1598|npc=Drusilla La Salle|map=Elwynn Forest|mapid=1429|x=49.8|y=42.7|note=Drusilla La Salle: Summon Imp|class=WARLOCK
turnin|Milly Osworth|qid=3903|npc=Milly Osworth|map=Elwynn Forest|mapid=1429|x=50.8|y=39.5
accept|Milly's Harvest|qid=3904|npc=Milly Osworth|map=Elwynn Forest|mapid=1429|x=50.8|y=39.5
complete|Milly's Harvest|qid=3904|map=Elwynn Forest|mapid=1429|x=53.9|y=46.9|era=1|note=The crates of grapes lie in the vineyards behind the Defias. Garrick Padfoot waits by the cabin at the east end of the valley. Collect 8 Milly's Harvest
complete|Bounty on Garrick Padfoot|qid=6|map=Elwynn Forest|mapid=1429|x=57.5|y=48.2|era=1|note=Collect Garrick's Head from Garrick Padfoot: Garrick's Head: Garrick Padfoot
turnin|Milly's Harvest|qid=3904|npc=Milly Osworth|map=Elwynn Forest|mapid=1429|x=50.8|y=39.5
accept|Grape Manifest|qid=3905|npc=Milly Osworth|map=Elwynn Forest|mapid=1429|x=50.8|y=39.5
turnin|Mining Consultant|qid=91745|npc=Kelsey Fargo|map=Elwynn Forest|mapid=1429|x=47|y=32.3|note=She stands outside the mine entrance. Her next errand, The Big Picture, sends you after Shinyfinder Narf inside, a level 3 elite: the guide gives it from level 5, when he is two levels under you.
accept|The Big Picture|qid=91752|npc=Kelsey Fargo|map=Elwynn Forest|mapid=1429|x=47|y=32.3|note=From level 5: Kelsey's The Big Picture. Shinyfinder Narf (3, elite) is two levels under you then. Kelsey Fargo, outside the mine
complete|Skirmish at Echo Ridge|qid=21|map=Elwynn Forest|mapid=1429|x=47.8|y=31.6|era=1|note=Kobold Laborers work the tunnels inside the mine. Shinyfinder Narf waits down the second turn on the right. Now and then a Laborer drops a Nibbled-On Book: right-click it and hand it to Brother Paxton at the Abbey after the mine. Careful: Shinyfinder Narf (3) is elite: below level 5, leave him be. Kill 12 Kobold Laborer: Kobold Laborer walks around Echo Ridge Mine: look inside the circle on the map
accept|Nibbled-On Book|qid=91741
complete|The Big Picture|qid=91752|map=Elwynn Forest|mapid=1429|x=49.2|y=28|era=1|note=From level 5 Shinyfinder Narf, a level 3 elite, is two levels under you: he waits down the second turn on the right inside the mine. Careful: clear the Laborers around him first and fight him at full health. Collect Sack of "Picture" Books from Shinyfinder Narf
turnin|Bounty on Garrick Padfoot|qid=6|npc=Deputy Willem|map=Elwynn Forest|mapid=1429|x=48|y=42.9|note=Mages: Khelden Bremen, the mage trainer, stands upstairs in the Abbey: take the stairs inside, the arrow cannot tell the floors apart. Deputy Willem, at the Abbey steps
turnin|Skirmish at Echo Ridge|qid=21|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=48.8|y=41.6|note=Marshal McBride, inside
turnin|Nibbled-On Book|qid=91741|npc=Brother Paxton|map=Elwynn Forest|mapid=1429|x=49.5|y=40.4
accept|Report to Goldshire|qid=54|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2
accept|The Adventurer|qid=96627|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=50.1|y=42.2
accept|In Favor of the Light|qid=5623|npc=Priestess Anetta|map=Elwynn Forest|mapid=1429|x=49.7|y=39.5|note=Priestess Anetta, the priest trainer: Priestess Josetta in Goldshire takes it|class=PRIEST
turnin|Grape Manifest|qid=3905|npc=Brother Neals|map=Elwynn Forest|mapid=1429|x=49.4|y=41.4|note=Brother Neals, upstairs
turnin|The Big Picture|qid=91752|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2
accept|Follow That Kobold!|qid=91758|npc=Marshal McBride|map=Elwynn Forest|mapid=1429|x=49.6|y=41.2
turnin|Follow That Kobold!|qid=91758|npc=Tordrin Sternblade|map=Elwynn Forest|mapid=1429|x=51.1|y=40.6
accept|Shhh! We're Hunting Kobolds|qid=91772|npc=Tordrin Sternblade|map=Elwynn Forest|mapid=1429|x=51.1|y=40.6|note=his kobold tracker shows the kobolds to click on the road to Goldshire
accept|Rest and Relaxation|qid=2158|npc=Falkhaan Isenstrider|map=Elwynn Forest|mapid=1429|x=45.5|y=47.7|note=Falkhaan Isenstrider, by the stables south of the Abbey
complete|Shhh! We're Hunting Kobolds|qid=91772|map=Elwynn Forest|mapid=1429|x=45.4|y=51|era=1|note=Click Kobold Tracks
accept|Rest and Relaxation|qid=2158|npc=Falkhaan Isenstrider|map=Elwynn Forest|mapid=1429|x=45.5|y=47.7|note=Falkhaan Isenstrider, by the stables south of the Abbey
turnin|Report to Goldshire|qid=54|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.1|y=65.7|note=Follow the road south out of the valley to Goldshire. Marshal Dughan stands outside the smithy on the west side of the road, Remy "Two Times" by the road south of it, and Innkeeper Farley and William Pestle in the Lion's Pride Inn across the road. Priests: Garments of the Light counts only Lesser Heal (Rank 2). Priestess Josetta trains priests too: learn it from her now if you have not yet.
accept|The Fargodeep Mine|qid=62|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.1|y=65.7
accept|Gold Dust Exchange|qid=47|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2
turnin|Rest and Relaxation|qid=2158|npc=Innkeeper Farley|map=Elwynn Forest|mapid=1429|x=43.7|y=65.8|note=Innkeeper Farley, inside
home|Goldshire|npc=Innkeeper Farley|map=Elwynn Forest|mapid=1429|x=43.7|y=65.8
accept|Kobold Candles|qid=60|npc=William Pestle|map=Elwynn Forest|mapid=1429|x=43.3|y=66|note=William Pestle, inside
turnin|In Favor of the Light|qid=5623|npc=Priestess Josetta|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|note=Priestess Josetta, upstairs|class=PRIEST
accept|Garments of the Light|qid=5624|npc=Priestess Josetta|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|note=Priestess Josetta: heal Guard Roberts at Crystal Lake|class=PRIEST
turnin|Shhh! We're Hunting Kobolds|qid=91772|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.3|y=66
accept|Book Return|qid=91775|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.3|y=66
turnin|The Adventurer|qid=96627|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=44.8|y=63.4|note=Sam Sarsaparilla camps north-east of the inn. With a profession learned, he also offers its Camping 101, which its trainer takes: skinning, leatherworking and fishing on the lake shore, First Aid and blacksmithing in Goldshire, herbalism and alchemy back in Northshire Abbey, tailoring at the Eastvale Logging Camp, mining, engineering and enchanting in Stormwind.
accept|The Great Outdoors|qid=95998|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=44.8|y=63.4
complete|The Great Outdoors|qid=95998|map=Elwynn Forest|mapid=1429|x=44.9|y=63.2|era=1|note=Sit near the campfire (Optional); Gain the Boosted Rest buff: Sit (/sit) by his campfire until you have Boosted Rest
turnin|The Great Outdoors|qid=95998|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2
accept|Camping 101: Cooking|qid=96626|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2
accept|Camping 101: Skinning|qid=97924|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Helene Peltskinner takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Helene Peltskinner on the lake shore
accept|Camping 101: Leatherworking|qid=97922|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Adele Fielder takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Adele Fielder on the lake shore
accept|Camping 101: Fishing|qid=97920|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Lee Brown takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Lee Brown on the lake shore
accept|Camping 101: First Aid|qid=97919|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Michelle Belle takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Michelle Belle in the Lion's Pride Inn
accept|Camping 101: Blacksmithing|qid=97916|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Smith Argus takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Smith Argus at the Goldshire smithy
accept|Camping 101: Herbalism|qid=97921|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Herbalist Pomeroy takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Herbalist Pomeroy in Northshire Abbey
accept|Camping 101: Alchemy|qid=97915|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Alchemist Mallory takes it once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Alchemist Mallory in Northshire Abbey
accept|Camping 101: Tailoring|qid=97925|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Eldrin takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Eldrin at the Eastvale Logging Camp
accept|Camping 101: Mining|qid=97923|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Gelman Stonehand takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Gelman Stonehand in Stormwind's Dwarven District
accept|Camping 101: Engineering|qid=97918|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Sprite Jumpsprocket takes it once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Sprite Jumpsprocket in Stormwind's Dwarven District
accept|Camping 101: Enchanting|qid=97917|npc=Sam Sarsaparilla|map=Elwynn Forest|mapid=1429|x=45|y=63.2|note=Betty Quin takes it once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile. Sam Sarsaparilla: for Betty Quin in Stormwind
complete|Camping 101: Skinning|qid=97924|map=Elwynn Forest|mapid=1429|x=46.2|y=62.2|era=1|note=Raise your skinning skill to 20: talk to the trainer
turnin|Camping 101: Skinning|qid=97924|npc=Helene Peltskinner|map=Elwynn Forest|mapid=1429|x=46.2|y=62.3|note=Helene Peltskinner, on the lake shore east of town; inside
complete|Camping 101: Leatherworking|qid=97922|map=Elwynn Forest|mapid=1429|x=46.4|y=62|era=1|note=Raise your leatherworking skill to 20: talk to the trainer
turnin|Camping 101: Leatherworking|qid=97922|npc=Adele Fielder|map=Elwynn Forest|mapid=1429|x=46.3|y=62.2|note=Adele Fielder, beside Helene Peltskinner
accept|Rough Wolf Pelts|qid=91751|npc=Helene Peltskinner|map=Elwynn Forest|mapid=1429|x=46.2|y=62.3|note=Helene Peltskinner, Jason Mathers and Lee Brown stand on the shore of Crystal Lake east of town. Helene Peltskinner: skinners only, the pelts are skinned; inside
accept|A Net Disaster|qid=99127|npc=Jason Mathers|map=Elwynn Forest|mapid=1429|x=47.3|y=62.2
accept|Bottles and Baubles|qid=99143|npc=Lee Brown|map=Elwynn Forest|mapid=1429|x=47.4|y=62.2
complete|Camping 101: Fishing|qid=97920|map=Elwynn Forest|mapid=1429|x=47.6|y=62.3|era=1|note=Raise your fishing skill to 20: talk to the trainer
turnin|Camping 101: Fishing|qid=97920|npc=Lee Brown|map=Elwynn Forest|mapid=1429|x=47.5|y=62.5
complete|A Net Disaster|qid=99127|map=Elwynn Forest|mapid=1429|x=47.6|y=63.8|era=1|note=The Fishing Traps sit along the west shore of the lake. Collect 7 Half-Eaten Fish from Fishing Trap
complete|Garments of the Light|qid=5624|map=Elwynn Forest|mapid=1429|x=48.1|y=68|era=1|note=Guard Roberts kneels wounded by a tree on the west shore of Crystal Lake, among the Fishing Traps. Cast Lesser Heal (Rank 2) on him, then Power Word: Fortitude: Rank 1 of Lesser Heal does not count. He walks off once both land and is back in about 3 minutes. Kill Guard Roberts: Heal and fortify Guard Roberts|class=PRIEST
turnin|A Net Disaster|qid=99127|npc=Jason Mathers|map=Elwynn Forest|mapid=1429|x=47.5|y=62.4
accept|Slimy Menace|qid=99128|npc=Jason Mathers|map=Elwynn Forest|mapid=1429|x=47.5|y=62.4
complete|Slimy Menace|qid=99128|map=Elwynn Forest|mapid=1429|x=50.5|y=62.3|era=1|note=Murlocs and Murloc Streamrunners hold the east shore; the Junk Piles lie in their camp. Careful: the murlocs stand close together, so a fight easily pulls two or three at once: pull them one at a time from the edge of the camp, and don't chase one into the next group. Kill 4 Murloc Streamrunner; Kill 7 Murloc
complete|Bottles and Baubles|qid=99143|map=Elwynn Forest|mapid=1429|x=53.9|y=66.8|era=1|note=Collect 6 Shiny Junk from Junk Pile
turnin|Bottles and Baubles|qid=99143|npc=Lee Brown|map=Elwynn Forest|mapid=1429|x=47.5|y=62.5
turnin|Slimy Menace|qid=99128|npc=Jason Mathers|map=Elwynn Forest|mapid=1429|x=47.5|y=62.4
accept|A Man About a Murloc|qid=99129|npc=Jason Mathers|map=Elwynn Forest|mapid=1429|x=47.5|y=62.4
train|Train at your class trainer|npc=Tomas|map=Elwynn Forest|mapid=1429|x=44.2|y=66|note=Tomas cooks in the inn's kitchen. Priestess Josetta (priests), Zaldimar Wefhellt (mages) and Keryn Sylvius (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart. Tomas: Camping 101 asks you to learn it; below ground
complete|Camping 101: Cooking|qid=96626|map=Elwynn Forest|mapid=1429|x=44.4|y=66|era=1|note=Tomas
turnin|Camping 101: Cooking|qid=96626|npc=Tomas|map=Elwynn Forest|mapid=1429|x=44.2|y=66
turnin|A Man About a Murloc|qid=99129|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2
accept|An Enticing Offer|qid=99130|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=41|y=66.2
turnin|Garments of the Light|qid=5624|npc=Priestess Josetta|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|note=Priestess Josetta, upstairs: Friar's Robes of the Light|class=PRIEST
complete|Camping 101: First Aid|qid=97919|map=Elwynn Forest|mapid=1429|x=43.4|y=65.5|era=1|note=Raise your first aid skill to 20: talk to the trainer
turnin|Camping 101: First Aid|qid=97919|npc=Michelle Belle|map=Elwynn Forest|mapid=1429|x=43.3|y=65.5|note=Michelle Belle, in the Lion's Pride Inn
complete|Camping 101: Blacksmithing|qid=97916|map=Elwynn Forest|mapid=1429|x=41.7|y=65.5|era=1|note=Raise your blacksmithing skill to 20: talk to the trainer
turnin|Camping 101: Blacksmithing|qid=97916|npc=Smith Argus|map=Elwynn Forest|mapid=1429|x=41.6|y=65.6|note=Smith Argus, at the smithy across the road
complete|Camping 101: Herbalism|qid=97921|map=Elwynn Forest|mapid=1429|x=39.8|y=48.4|era=1|note=Raise your herbalism skill to 20: talk to the trainer
turnin|Camping 101: Herbalism|qid=97921|npc=Herbalist Pomeroy|map=Elwynn Forest|mapid=1429|x=39.8|y=48.4|note=Herbalist Pomeroy, north of Goldshire
complete|Camping 101: Alchemy|qid=97915|map=Elwynn Forest|mapid=1429|x=39.8|y=48.4|era=1|note=Raise your alchemy skill to 20: talk to the trainer
turnin|Camping 101: Alchemy|qid=97915|npc=Alchemist Mallory|map=Elwynn Forest|mapid=1429|x=39.8|y=48.4|note=Alchemist Mallory, beside Herbalist Pomeroy
accept|Young Lovers|qid=106|npc=Maybell Maclure|map=Elwynn Forest|mapid=1429|x=43|y=89.6|note=Follow the road south out of Goldshire to the Maclure Vineyards. Maybell Maclure waits by the house. Inside
turnin|Young Lovers|qid=106|npc=Tommy Joe Stonefield|map=Elwynn Forest|mapid=1429|x=29.8|y=86.1|note=He stands by the river west of the farm.
accept|Speak with Gramma|qid=111|npc=Tommy Joe Stonefield|map=Elwynn Forest|mapid=1429|x=29.8|y=86.1
accept|Lost Necklace|qid=85|npc="Auntie" Bernice Stonefield|map=Elwynn Forest|mapid=1429|x=34.4|y=84.2|note=The Stonefield farm is west of the mine. Ma and "Auntie" Bernice stand by the house. She sits inside the farmhouse.
accept|Princess Must Die!|qid=88|npc=Ma Stonefield|map=Elwynn Forest|mapid=1429|x=34.5|y=84.5
turnin|Speak with Gramma|qid=111|npc=Gramma Stonefield|map=Elwynn Forest|mapid=1429|x=34.9|y=84|note=Inside
accept|Note to William|qid=107|npc=Gramma Stonefield|map=Elwynn Forest|mapid=1429|x=34.9|y=84
turnin|Lost Necklace|qid=85|npc=Billy Maclure|map=Elwynn Forest|mapid=1429|x=43|y=85.7|note=Billy plays in the Maclure Vineyards, east of the mine.
accept|Pie for Billy|qid=86|npc=Billy Maclure|map=Elwynn Forest|mapid=1429|x=43|y=85.7
complete|An Enticing Offer|qid=99130|map=Elwynn Forest|mapid=1429|x=45.4|y=86.4|era=1|note=Overgrown Duskweed grows in the fields around the vineyards and the Stonefield farm; Stonetusk Boars around them give the blood. Stonetusk Boars graze between the vineyards and the farm. Collect 6 Vial of Animal Blood from Young Forest Bear: Vial of Animal Blood: Stonetusk Boars; Collect 18 Duskweed Petal from Overgrown Duskweed
complete|Pie for Billy|qid=86|map=Elwynn Forest|mapid=1429|x=42.9|y=86.6|era=1|note=Collect 4 Chunk of Boar Meat from Stonetusk Boar: Chunks of Boar Meat
turnin|Pie for Billy|qid=86|npc="Auntie" Bernice Stonefield|map=Elwynn Forest|mapid=1429|x=34.4|y=84.2
accept|Back to Billy|qid=84|npc="Auntie" Bernice Stonefield|map=Elwynn Forest|mapid=1429|x=34.4|y=84.2
turnin|Back to Billy|qid=84|npc=Billy Maclure|map=Elwynn Forest|mapid=1429|x=43|y=85.7
accept|Goldtooth|qid=87|npc=Billy Maclure|map=Elwynn Forest|mapid=1429|x=43|y=85.7
complete|An Enticing Offer|qid=99130|map=Elwynn Forest|mapid=1429|x=42.6|y=86.8|era=1|note=The mine is west of the vineyards. Kobold Miners and Tunnelers fill both levels; Nimsy, a named kobold, holds the picture book in the lower tunnels. Nimsy is elite: grouping up is advised. Collect 18 Duskweed Petal from Overgrown Duskweed
complete|The Fargodeep Mine|qid=62|map=Elwynn Forest|mapid=1429|x=40.6|y=82.3|era=1|note=Scout through the Fargodeep Mine: Walk through the mine
complete|Kobold Candles|qid=60|map=Elwynn Forest|mapid=1429|x=40.3|y=82.5|era=1|note=Collect 8 Large Candle from Kobold Tunneler: Large Candles
complete|Gold Dust Exchange|qid=47|map=Elwynn Forest|mapid=1429|x=40.3|y=82.5|era=1|note=Collect 10 Gold Dust from Kobold Tunneler
complete|Book Return|qid=91775|map=Elwynn Forest|mapid=1429|x=40.3|y=82.5|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Nimsy (level 6 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back. Collect 6 Lost Book from Kobold Tunneler: Lost Books: Kobold Miners and Tunnelers; Collect Picture Book: Fun with Elementals from Nimsy: Fun with Elementals: Nimsy
goto|Fargodeep Mine|map=Elwynn Forest|mapid=1429|x=39.5|y=82.4|era=1|radius=30|note=Goldtooth is inside the Fargodeep Mine, not on the hill above it: go in at the mouth and keep left to the back of the mine floor; don't take the stairs up. Defias Bandits around the vineyards drop a Westfall Deed now and then: right-click it. Careful: Nimsy (6), a kobold deep in the mine, is elite, and Narg the Taskmaster (10, rare) walks the tunnels: pull the kobolds one at a time.
complete|Goldtooth|qid=87|map=Elwynn Forest|mapid=1429|x=41.7|y=78|era=1|note=Collect Bernice's Necklace from Goldtooth: Bernice's Necklace; below ground
accept|Furlbrow's Deed|qid=184
turnin|Gold Dust Exchange|qid=47|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2|note=Priestess Josetta (priests), Zaldimar Wefhellt (mages) and Keryn Sylvius (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart.
turnin|An Enticing Offer|qid=99130|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2
accept|Baited for Success|qid=99131|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2
accept|A Fishy Peril|qid=40|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2
turnin|A Fishy Peril|qid=40|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42|y=66
accept|Further Concerns|qid=35|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42|y=66
turnin|The Fargodeep Mine|qid=62|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42|y=66
accept|The Jasperlode Mine|qid=76|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42|y=66
turnin|Kobold Candles|qid=60|npc=William Pestle|map=Elwynn Forest|mapid=1429|x=43.3|y=65.6|note=William Pestle, inside
accept|Shipment to Stormwind|qid=61|npc=William Pestle|map=Elwynn Forest|mapid=1429|x=43.3|y=65.6|note=Morgan Pestle in Stormwind takes it (the Westfall guide)
turnin|Note to William|qid=107|npc=William Pestle|map=Elwynn Forest|mapid=1429|x=43.3|y=65.6
accept|Collecting Kelp|qid=112|npc=William Pestle|map=Elwynn Forest|mapid=1429|x=43.3|y=65.6
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7
turnin|Book Return|qid=91775|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.3|y=66
goto|Kobold Miner|map=Elwynn Forest|mapid=1429|x=39.3|y=83.2|era=1|radius=30|note=If you skipped Book Return, grind here to level 8.39 to stay on the route's plan.
level|8|note=grind on Kobold Miner
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=41|y=66.2|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Teo Hammerstorm in Dun Morogh; Goldshire has no shaman trainer|class=SHAMAN
train|Train at your class trainer|map=Stormwind|mapid=1453|x=35.9|y=67.6|note=Sheldras Moontree in Stormwind; Goldshire has no druid trainer|class=DRUID
turnin|Baited for Success|qid=99131|npc=Jason Mathers|map=Elwynn Forest|mapid=1429|x=47.5|y=62.4|note=Head east out of Goldshire along the lake shore. Jason Mathers stands on the shore north-east of town.
complete|Collecting Kelp|qid=112|map=Elwynn Forest|mapid=1429|x=50.5|y=62.3|era=1|note=The murlocs on the east shore drop the kelp. Skinners: Gray Forest Wolves roam the woods between the lake and the Tower of Azora; Prowlers further east give pelts too. Careful: Elder Finseer, a level 11 rare murloc, walks the river by Guard Thomas' bridge, east of the Prowlers' woods: leave him be. Collect 4 Crystal Kelp Frond from Murloc Streamrunner: Crystal Kelp Fronds
complete|Rough Wolf Pelts|qid=91751|map=Elwynn Forest|mapid=1429|x=58.4|y=62.1|era=1|note=Collect 7 Rough Wolf Pelt from Prowler: Rough Wolf Pelts
accept|Stolen Enchanting Supplies|qid=91725|npc=Blixie Fitzwink|map=Elwynn Forest|mapid=1429|x=63.2|y=72.4|note=Hamish Bergwort and Blixie Fitzwink stand at the foot of the tower.
accept|Delicate Instruments|qid=91723|npc=Hamish Bergwort|map=Elwynn Forest|mapid=1429|x=65|y=69.7
turnin|Further Concerns|qid=35|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=73.8|y=72.2|note=Guard Thomas guards the bridge on the road east; Ormin Pelford stands just across it.
accept|Find the Lost Guards|qid=37|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=73.8|y=72.2
accept|Protect the Frontier|qid=52|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=73.8|y=72.2
accept|Downstream|qid=91733|npc=Ormin Pelford|map=Elwynn Forest|mapid=1429|x=76.4|y=71.9
complete|Downstream|qid=91733|map=Elwynn Forest|mapid=1429|x=74.4|y=76.4|era=1|note=The Waterlogged Saw, Axe and Toolbox lie in the river south of the bridge. Princess, a big boar, roots in the Brackwell Pumpkin Patch west of the river with her Porcine Entourage: pull the piglets away first. Kill Young Forest Bears on the way; the Prowlers (level 9-10) wait for the walk back to Guard Thomas, after the logging camp and the mine. Careful: Croaky is a level 11 elite on the murloc shore. Only go for his head with a group; otherwise leave him: it's optional. Collect Waterlogged Saw; Collect Waterlogged Toolbox; Collect Waterlogged Axe
complete|Protect the Frontier|qid=52|map=Elwynn Forest|mapid=1429|x=73.4|y=80.4|era=1|note=Kill 5 Young Forest Bear
complete|Princess Must Die!|qid=88|map=Elwynn Forest|mapid=1429|x=69.7|y=79.2|era=1|note=Collect Brass Collar from Princess: Brass Collar: Princess
note|Collect Croaky's Head from Croaky: Croaky's Head: Croaky|map=Elwynn Forest|mapid=1429|x=76.3|y=83.3|era=1|note=Croaky is a level 11 elite on the murloc shore south of the bridge: grouping up is encouraged, look for people to do it with. Croaky's Head needs a group of 2. Skip it if you are alone: the route has you grind the XP back. Right-click the head for its quest.
accept|Croaky's Head|qid=91740
turnin|Croaky's Head|qid=91740|npc=Merell Ross|map=Elwynn Forest|mapid=1429|x=84.6|y=79.3
goto|Gray Forest Wolf|map=Elwynn Forest|mapid=1429|x=65.1|y=64.4|era=1|radius=30|note=If you skipped Croaky's Head, grind here to level 8.85 to stay on the route's plan.
level|8|note=grind on Gray Forest Wolf
turnin|Downstream|qid=91733|npc=Ormin Pelford|map=Elwynn Forest|mapid=1429|x=76.4|y=71.9
accept|Red Linen Goods|qid=83|npc=Sara Timberlain|map=Elwynn Forest|mapid=1429|x=79.3|y=68.6|note=The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it. Careful: Elmpaw, a level 12 elite gnoll, walks the woods and hills from the logging camp north to Stone Cairn Lake and the gnoll camps: keep clear of him when you see him coming. Sara Timberlain, inside
accept|A Bundle of Trouble|qid=5545|npc=Supervisor Raelen|map=Elwynn Forest|mapid=1429|x=81.2|y=66.2
accept|Good Steel|qid=91732|npc=Hagar Lowe|map=Elwynn Forest|mapid=1429|x=82.4|y=63.9
complete|A Bundle of Trouble|qid=5545|map=Elwynn Forest|mapid=1429|x=81.5|y=62.6|era=1|note=Collect 8 Bundle of Wood
turnin|A Bundle of Trouble|qid=5545|npc=Supervisor Raelen|map=Elwynn Forest|mapid=1429|x=81.2|y=66.2
turnin|Find the Lost Guards|qid=37|npc=A half-eaten body|map=Elwynn Forest|mapid=1429|x=72.6|y=60.6|note=It lies by the river north-west of the logging camp.
accept|Discover Rolf's Fate|qid=45|npc=A half-eaten body|map=Elwynn Forest|mapid=1429|x=72.6|y=60.6|why=Starts at an object: A half-eaten body
complete|Red Linen Goods|qid=83|map=Elwynn Forest|mapid=1429|x=72.5|y=56.4|era=1|note=Defias Rogue Wizards camp on the shores of Stone Cairn Lake; they drop the Red Linen Bandanas too. Rolf's corpse lies in the murloc village on the north-east shore. Careful: the Rogue Wizards cast from range and a Defias Bodyguard (10) walks the shore with them: pull them one at a time. Collect 6 Red Linen Bandana from Defias Rogue Wizard: Red Linen Bandanas
turnin|Discover Rolf's Fate|qid=45|npc=Rolf's corpse|map=Elwynn Forest|mapid=1429|x=79.7|y=55.4
accept|Report to Thomas|qid=71|npc=Rolf's corpse|map=Elwynn Forest|mapid=1429|x=79.7|y=55.4|why=Starts at an object: Rolf's corpse
complete|Stolen Enchanting Supplies|qid=91725|map=Elwynn Forest|mapid=1429|x=68.7|y=51|era=1|note=Riverpaw gnolls camp in the hills west of Stone Cairn Lake; the Stolen Enchanting Supplies lie in their camps. Collect 5 Stolen Enchanting Supplies
goto|Jasperlode Mine|map=Elwynn Forest|mapid=1429|x=61.6|y=54.1|era=1|radius=30
complete|Good Steel|qid=91732|map=Elwynn Forest|mapid=1429|x=61.6|y=53.4|era=1|note=The mine is south-west of the gnoll camps. Mining Tools lie near the entrance; Kobold Geomancers hold the tunnels. Careful: Mother Fang (7-10), the Mine Spiders (7-9) and Geosculptor Yip (7) are elites deep in the mine: pull the kobolds one at a time near the entrance and back out if an elite comes; they're easier with a friend. Collect 4 Mining Tools
complete|The Jasperlode Mine|qid=76|map=Elwynn Forest|mapid=1429|x=60.2|y=49.2|era=1|note=Scout through the Jasperlode Mine: Walk into the mine
complete|Delicate Instruments|qid=91723|map=Elwynn Forest|mapid=1429|x=61.1|y=49.3|era=1|note=Kill 8 Kobold Geomancer: Kobold Geomancer walks around Jasperlode Mine: look inside the circle on the map
turnin|Delicate Instruments|qid=91723|npc=Hamish Bergwort|map=Elwynn Forest|mapid=1429|x=65|y=69.7|note=Follow the hills south to the tower.
accept|Delicate Instruments|qid=91724|npc=Hamish Bergwort|map=Elwynn Forest|mapid=1429|x=65|y=69.7
turnin|Stolen Enchanting Supplies|qid=91725|npc=Blixie Fitzwink|map=Elwynn Forest|mapid=1429|x=63.2|y=72.4
turnin|Report to Thomas|qid=71|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=73.8|y=72.2|note=Follow the road east past the Tower of Azora to the bridge. Finish the Prowlers and Young Forest Bears around the river south of it.
accept|Deliver Thomas' Report|qid=39|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=73.8|y=72.2
complete|Protect the Frontier|qid=52|map=Elwynn Forest|mapid=1429|x=75.5|y=76.5|era=1|note=Kill 8 Prowler
turnin|Protect the Frontier|qid=52|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=74.1|y=72.1
turnin|Red Linen Goods|qid=83|npc=Sara Timberlain|map=Elwynn Forest|mapid=1429|x=79.3|y=68.6|note=Inside
turnin|Good Steel|qid=91732|npc=Hagar Lowe|map=Elwynn Forest|mapid=1429|x=82.4|y=63.9
complete|Camping 101: Tailoring|qid=97925|map=Elwynn Forest|mapid=1429|x=79.2|y=69.1|era=1|note=Raise your tailoring skill to 20: talk to the trainer
turnin|Camping 101: Tailoring|qid=97925|npc=Eldrin|map=Elwynn Forest|mapid=1429|x=79.2|y=69.1|note=Eldrin, at the logging camp
complete|Delicate Instruments|qid=91724|map=Elwynn Forest|mapid=1429|x=74|y=55.6|era=1|note=North-east of the logging camp. Defias Rogue Wizards camp on the shores of the lake. Careful: the Rogue Wizards cast from range and a Defias Bodyguard (10) walks the shore with them: pull them one at a time. Kill 8 Defias Rogue Wizard
turnin|Delicate Instruments|qid=91724|npc=Hamish Bergwort|map=Elwynn Forest|mapid=1429|x=65|y=69.7|note=Follow the hills south to the tower, on the road west.
turnin|Rough Wolf Pelts|qid=91751|npc=Helene Peltskinner|map=Elwynn Forest|mapid=1429|x=46.2|y=62.3|note=Follow the road west back to Goldshire; Helene Peltskinner stands on the lake shore before town. Priestess Josetta (priests), Zaldimar Wefhellt (mages) and Keryn Sylvius (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart. Helene Peltskinner, inside
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=44.4|y=66.2
turnin|Collecting Kelp|qid=112|npc=William Pestle|map=Elwynn Forest|mapid=1429|x=43.3|y=65.6|note=William Pestle, inside
turnin|Deliver Thomas' Report|qid=39|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.3|y=66|note=Marshal Dughan, while William brews
turnin|The Jasperlode Mine|qid=76|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.3|y=66
accept|Westbrook Garrison Needs Help!|qid=239|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.3|y=66
accept|Elmore's Task|qid=1097|npc=Smith Argus|map=Elwynn Forest|mapid=1429|x=42.1|y=65.9|note=Smith Argus, at the smithy beside Dughan: Grimand Elmore in Stormwind takes it (the Westfall guide)
accept|The Escape|qid=114|npc=William Pestle|map=Elwynn Forest|mapid=1429|x=43.3|y=65.6|note=William Pestle, back in the inn
accept|Divine Grace|qid=94774|npc=Priestess Josetta|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|note=Priestess Josetta: High Priestess Laurena in Stormwind takes it|class=PRIEST
accept|Speak with Jennea|qid=1860|npc=Zaldimar Wefhellt|map=Elwynn Forest|mapid=1429|x=43.3|y=66.2|note=Zaldimar Wefhellt: Jennea Cannon in Stormwind takes it|class=MAGE
accept|Taming the Beast|qid=94792|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|class=HUNTER
accept|Gakin's Summons|qid=1685|npc=Remen Marcot|map=Elwynn Forest|mapid=1429|x=44.4|y=66.1|note=Remen Marcot: Gakin the Darkbinder in Stormwind takes it|class=WARLOCK
goto|Jennea Cannon|map=Stormwind|mapid=1453|x=38.6|y=79.3|era=1|radius=30|class=MAGE
turnin|Speak with Jennea|qid=1860|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.4|y=85.9|class=MAGE|note=Follow the road north from Goldshire into Stormwind. Jennea Cannon stands in the Wizard's Sanctum, the tower of the Mage Quarter; she gives you a flask for the Mirror Lake waterfall.
accept|Mirror Lake|qid=1861|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.4|y=85.9|class=MAGE
goto|Gakin the Darkbinder|map=Stormwind|mapid=1453|x=25.3|y=78.6|era=1|radius=30|class=WARLOCK
turnin|Gakin's Summons|qid=1685|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.1|y=85.6|class=WARLOCK|note=Follow the road north from Goldshire into Stormwind. Gakin the Darkbinder waits in the cellar of the Slaughtered Lamb, in the Mage Quarter.
accept|Surena Caledon|qid=1688|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.1|y=85.6|class=WARLOCK
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=WARLOCK|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a staff carries more spell stats than a one-hander while you level.
complete|Mirror Lake|qid=1861|map=Elwynn Forest|mapid=1429|x=28.6|y=61.4|era=1|note=The Mirror Lake waterfall is south-west of Stormwind's main gate, on the way west to Westfall. Use Jennea's Flask; Collect Mirror Lake Water Sample from Mirror Lake Waterwall|class=MAGE
goto|Brackwell Pumpkin Patch|map=Elwynn Forest|mapid=1429|x=71|y=80.8|era=1|radius=30|class=WARLOCK|note=Head back out through Goldshire and east along the road to the Brackwell Pumpkin Patch. Surena Caledon (level 9) stands by its farmhouse.
complete|Surena Caledon|qid=1688|map=Elwynn Forest|mapid=1429|x=71|y=80.8|era=1|note=Collect Surena's Choker from Surena Caledon: Surena's Choker: Surena Caledon|class=WARLOCK
goto|Stormwind City|map=Stormwind|mapid=1453|x=69.5|y=85.5|era=1|radius=30|class=WARLOCK|note=Gakin the Darkbinder and the summoning circle are in the cellar of the Slaughtered Lamb, in Stormwind's Mage Quarter.
turnin|Surena Caledon|qid=1688|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4|class=WARLOCK
accept|The Binding|qid=1689|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4|class=WARLOCK
complete|The Binding|qid=1689|map=Stormwind|mapid=1453|x=39.2|y=84.4|note=Use Bloodstone Choker; Summoned Voidwalker: Subdue the voidwalker|class=WARLOCK
turnin|The Binding|qid=1689|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Summon Voidwalker|class=WARLOCK
goto|Goldshire|map=Elwynn Forest|mapid=1429|x=42.2|y=70.5|era=1|radius=30|class=MAGE,WARLOCK
complete|Taming the Beast|qid=94792|note=Josephine Carson stands with the Goldshire trainers. Each of her quests comes with a Taming Rod for the beast she names, and the rod goes back to her. Rockhide Boars and Young Forest Bears roam the hills south of the Maclure Vineyards, Gray Forest Wolves the woods east of Crystal Lake. Use Taming Rod; Kill Rockhide Boar: Rockhide Boar: tame it with the Taming Rod|class=HUNTER|map=Elwynn Forest|mapid=1429|x=43.3|y=77.9|era=1
turnin|Taming the Beast|qid=94792|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|class=HUNTER
accept|Taming the Beast|qid=94863|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|class=HUNTER
complete|Taming the Beast|qid=94863|note=Use Taming Rod; Kill Gray Forest Wolf: Gray Forest Wolf: tame it with the Taming Rod|class=HUNTER|map=Elwynn Forest|mapid=1429|x=58.4|y=62.1|era=1
turnin|Taming the Beast|qid=94863|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|class=HUNTER
accept|Taming the Beast|qid=94864|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|class=HUNTER
complete|Taming the Beast|qid=94864|note=Use Taming Rod; Kill Young Forest Bear: Young Forest Bear: tame it with the Taming Rod|class=HUNTER|map=Elwynn Forest|mapid=1429|x=43.4|y=80.4|era=1
turnin|Taming the Beast|qid=94864|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|note=Tame Beast|class=HUNTER
accept|Training the Beast|qid=94793|npc=Josephine Carson|map=Elwynn Forest|mapid=1429|x=41|y=66.2|class=HUNTER
turnin|Training the Beast|qid=94793|npc=Isaac Chan|map=Elwynn Forest|mapid=1429|x=41.7|y=66.3|note=Isaac Chan, beside her: Beast Training|class=HUNTER
turnin|The Escape|qid=114|npc=Maybell Maclure|map=Elwynn Forest|mapid=1429|x=43|y=89.6|note=South down the road to the Maclure Vineyards. Inside
turnin|Princess Must Die!|qid=88|npc=Ma Stonefield|map=Elwynn Forest|mapid=1429|x=34.8|y=84.5|note=Homer Stonefield sells the Shiny Red Apples for the Applejack Still. Apples looted from kobolds and crates count too: the purchase ticks itself once you have four.
turnin|Goldtooth|qid=87|npc="Auntie" Bernice Stonefield|map=Elwynn Forest|mapid=1429|x=34.4|y=84.2
note|Buy 4 Shiny Red Apple from Homer Stonefield|map=Elwynn Forest|mapid=1429|x=33.6|y=82.8|note=Shiny Red Apples, from Homer Stonefield, for the Applejack Still
turnin|Applejack Still|qid=91736|npc=Applejack Still|map=Elwynn Forest|mapid=1429|x=24.4|y=58.2|note=The Applejack Still stands north of the Westbrook Garrison. Click it with four Shiny Red Apples in your bags: it takes them and gives you a Thunder Applejack on the spot (the quest never shows in your quest log). Keep the Applejack for Sergeant De Vries: don't drink it.
note|Collect Thunder Applejack: Thunder Applejack, from the still|map=Elwynn Forest|mapid=1429|x=24.6|y=58|era=1
turnin|Westbrook Garrison Needs Help!|qid=239|npc=Deputy Rainer|map=Elwynn Forest|mapid=1429|x=24.2|y=74.6|note=Follow the road south to the Westbrook Garrison, on the way into Westfall. Deputy Rainer stands outside the barracks; Sergeant De Vries stands inside. He has An Apple Treat only while you carry the Thunder Applejack: talk to him and it goes straight to the hand-in.
accept|Report to Gryan Stoutmantle|qid=109|npc=Deputy Rainer|map=Elwynn Forest|mapid=1429|x=24.2|y=74.6|note=Deputy Rainer: for Gryan Stoutmantle at Sentinel Hill
accept|Riverpaw Gnoll Bounty|qid=11|npc=Deputy Rainer|map=Elwynn Forest|mapid=1429|x=24.2|y=74.6
turnin|An Apple Treat|qid=91738|npc=Sergeant De Vries|map=Elwynn Forest|mapid=1429|x=24|y=73.2|note=Sergeant De Vries: he wants your Thunder Applejack; inside
complete|Riverpaw Gnoll Bounty|qid=11|map=Elwynn Forest|mapid=1429|x=27.4|y=79.9|era=1|note=Riverpaw Runts and Outrunners hold the hills south of the garrison, along the Westfall border. Collect 8 Painted Gnoll Armband from Riverpaw Outrunner: Painted Gnoll Armbands
turnin|Riverpaw Gnoll Bounty|qid=11|npc=Deputy Rainer|map=Elwynn Forest|mapid=1429|x=24.2|y=74.6
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_NIGHTELF_01_TELDRASSIL|title=Teldrassil|bracket=1-10|faction=Alliance|levels=1-13|zone=Teldrassil|confidence=external|source=polestar|races=NightElf|next=AP_ALLIANCE_NIGHTELF_02_DARKSHORE
accept|The Balance of Nature|qid=456|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.7|y=44.8|note=You start at the foot of Aldrassil, the great tree of Shadowglen.
accept|The Woodland Protector|qid=458|npc=Melithar Staghelm|map=Teldrassil|mapid=1438|x=59.9|y=42.6|note=Melithar Staghelm, by the path
turnin|The Woodland Protector|qid=458|npc=Tarindrella|map=Teldrassil|mapid=1438|x=57.6|y=45|note=Tarindrella, south of the tree
accept|The Woodland Protector|qid=459|npc=Tarindrella|map=Teldrassil|mapid=1438|x=57.6|y=45
accept|Nature's Call|qid=97977|npc=Tarindrella|map=Teldrassil|mapid=1438|x=57.6|y=45
complete|The Balance of Nature|qid=456|map=Teldrassil|mapid=1438|x=57.9|y=44.7|era=1|note=Young Nightsabers and Young Thistle Boars (level 1-2) roam around Aldrassil: start with them. The Gnarlpine Totems stand in the woods west of the tree, where the Grells (2-3) roam: take them once the beasts are done. Kill 7 Young Nightsaber; Kill 4 Young Thistle Boar
complete|Nature's Call|qid=97977|map=Teldrassil|mapid=1438|x=56|y=46|era=1|note=Collect 4 Gnarlpine Totem
complete|The Woodland Protector|qid=459|map=Teldrassil|mapid=1438|x=56.2|y=45.8|era=1|note=Grells (level 2-3) carry Fel Moss in the woods west of the tree, by the totems. The Grellkin further north are level 3-4: the Grells by the totems are enough. Collect 8 Fel Moss from Grell
turnin|The Woodland Protector|qid=459|npc=Tarindrella|map=Teldrassil|mapid=1438|x=57.6|y=45|note=Shanda's quest, The Goddess Provides, asks for the two night elf racial spells, Elune's Light and Shadowmeld, once each; both are in the spellbook (P).
turnin|Nature's Call|qid=97977|npc=Tarindrella|map=Teldrassil|mapid=1438|x=57.6|y=45
turnin|The Balance of Nature|qid=456|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.6|y=44.3
accept|The Balance of Nature|qid=457|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.6|y=44.3
accept|Simple Sigil|qid=3116|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.6|y=44.3|note=Conservator Ilthalaine: Simple Sigil|class=WARRIOR
accept|Etched Sigil|qid=3117|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.6|y=44.3|note=Conservator Ilthalaine: a sigil for Ayanna Everstride|class=HUNTER
accept|Encrypted Sigil|qid=3118|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.6|y=44.3|note=Conservator Ilthalaine: Encrypted Sigil|class=ROGUE
accept|Hallowed Sigil|qid=3119|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.6|y=44.3|note=Conservator Ilthalaine: Hallowed Sigil|class=PRIEST
accept|Verdant Sigil|qid=3120|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.6|y=44.3|note=Conservator Ilthalaine: Verdant Sigil|class=DRUID
accept|Webwood Venom|qid=916|npc=Gilshalan Windwalker|map=Teldrassil|mapid=1438|x=57.7|y=41.7|note=Gilshalan Windwalker, on the tree's ramp
accept|The Goddess Provides|qid=97979|npc=Shanda|map=Teldrassil|mapid=1438|x=59.1|y=40.5|note=Shanda: in at the tree's front entrance and up the ramp; upstairs
note|Cast Elune's Light
note|Cast Shadowmeld
complete|The Goddess Provides|qid=97979|note=Elune's Light cast; Shadowmeld cast
note|The Goddess Provides: cast Elune's Light and Shadowmeld, then hand it back to Shanda
turnin|The Goddess Provides|qid=97979|npc=Shanda|map=Teldrassil|mapid=1438|x=59.1|y=40.5
accept|A Good Friend|qid=4495|npc=Dirania Silvershine|map=Teldrassil|mapid=1438|x=60.8|y=42|note=Dirania Silvershine, east of the tree
complete|The Balance of Nature|qid=457|map=Teldrassil|mapid=1438|x=61.2|y=39.1|era=1|note=Mangy Nightsabers and Thistle Boars roam north of Aldrassil, on the way to the cave. Githyiss the Vile sits deep inside. Iverron waits in the trees west of the cave mouth. Kill 7 Mangy Nightsaber; Kill 7 Thistle Boar
complete|Webwood Venom|qid=916|map=Teldrassil|mapid=1438|x=58.8|y=33.4|era=1|note=Collect 10 Webwood Venom Sac from Webwood Spider: Webwood Spiders; below ground
turnin|A Good Friend|qid=4495|npc=Iverron|map=Teldrassil|mapid=1438|x=54.5|y=33
accept|A Friend in Need|qid=3519|npc=Iverron|map=Teldrassil|mapid=1438|x=54.5|y=33
turnin|Webwood Venom|qid=916|npc=Gilshalan Windwalker|map=Teldrassil|mapid=1438|x=57.7|y=41.7|note=The trainers stand upstairs inside Aldrassil, along the ramp that winds up the tree: Alyissia and Frahun Shadewhisper on the first level, Shanda above them, Ayanna Everstride and Mardant Strongoak at the top. The arrow cannot tell the levels apart.
accept|Webwood Egg|qid=917|npc=Gilshalan Windwalker|map=Teldrassil|mapid=1438|x=57.7|y=41.7
turnin|The Balance of Nature|qid=457|npc=Conservator Ilthalaine|map=Teldrassil|mapid=1438|x=58.6|y=44.3
turnin|A Friend in Need|qid=3519|npc=Dirania Silvershine|map=Teldrassil|mapid=1438|x=60.8|y=42
accept|Iverron's Antidote|qid=3521|npc=Dirania Silvershine|map=Teldrassil|mapid=1438|x=60.8|y=42
turnin|Simple Sigil|qid=3116|npc=Alyissia|map=Teldrassil|mapid=1438|x=59.6|y=38.5|note=Alyissia, the warrior trainer; inside|class=WARRIOR
turnin|Etched Sigil|qid=3117|npc=Ayanna Everstride|map=Teldrassil|mapid=1438|x=58.6|y=40.5|note=Ayanna Everstride, the hunter trainer|class=HUNTER
turnin|Encrypted Sigil|qid=3118|npc=Frahun Shadewhisper|map=Teldrassil|mapid=1438|x=59.5|y=38.6|note=Frahun Shadewhisper, the rogue trainer|class=ROGUE
turnin|Hallowed Sigil|qid=3119|npc=Shanda|map=Teldrassil|mapid=1438|x=59.1|y=40.5|note=Shanda, the priest trainer: in at the tree's front entrance and up the ramp|class=PRIEST
turnin|Verdant Sigil|qid=3120|npc=Mardant Strongoak|map=Teldrassil|mapid=1438|x=58.6|y=40.4|note=Mardant Strongoak, the druid trainer at Aldrassil|class=DRUID
train|Train at your class trainer|map=Teldrassil|mapid=1438|x=58.6|y=40.4
complete|Iverron's Antidote|qid=3521|map=Teldrassil|mapid=1438|x=58.5|y=41.4|era=1|note=The Webwood Eggs lie at the back of Shadowthread Cave: take the central path, then left where it splits, up to the high ledge. Hyacinth Mushrooms drop from Grells, Moonpetal Lilies grow by the ponds north of Aldrassil. Collect 7 Hyacinth Mushroom: Grells; Collect 4 Moonpetal Lily
goto|Shadowthread Cave|map=Teldrassil|mapid=1438|x=56.7|y=31.3|era=1|radius=30
complete|Webwood Egg|qid=917|map=Teldrassil|mapid=1438|x=56.8|y=26.6|era=1|note=Collect Webwood Egg from Webwood Eggs: Below ground
accept|Fang of Githyiss|qid=97236
complete|Iverron's Antidote|qid=3521|map=Teldrassil|mapid=1438|x=56.9|y=26.3|era=1|note=Collect Webwood Ichor from Webwood Spider: Webwood Spiders; below ground; Collect 4 Moonpetal Lily
turnin|Fang of Githyiss|qid=97236|npc=Gilshalan Windwalker|map=Teldrassil|mapid=1438|x=57.7|y=41.7
turnin|Webwood Egg|qid=917|npc=Gilshalan Windwalker|map=Teldrassil|mapid=1438|x=57.7|y=41.7
accept|Tenaron's Summons|qid=920|npc=Gilshalan Windwalker|map=Teldrassil|mapid=1438|x=57.7|y=41.7
turnin|Iverron's Antidote|qid=3521|npc=Dirania Silvershine|map=Teldrassil|mapid=1438|x=60.8|y=42
turnin|Tenaron's Summons|qid=920|npc=Tenaron Stormgrip|map=Teldrassil|mapid=1438|x=59.1|y=39.4|note=Tenaron Stormgrip, at the top of the tree
accept|Crown of the Earth|qid=921|npc=Tenaron Stormgrip|map=Teldrassil|mapid=1438|x=59.1|y=39.4
complete|Crown of the Earth|qid=921|map=Teldrassil|mapid=1438|x=60|y=33|era=1|note=The moonwell sits north of Aldrassil. Use Crystal Phial; Collect Filled Crystal Phial from Shadowglen Moonwell: Use the Crystal Phial at the moonwell
turnin|Crown of the Earth|qid=921|npc=Tenaron Stormgrip|map=Teldrassil|mapid=1438|x=59.1|y=39.4|note=Back to the top of Aldrassil. The Lost Journal lies beside him. Upstairs
accept|Crown of the Earth|qid=928|npc=Tenaron Stormgrip|map=Teldrassil|mapid=1438|x=59.1|y=39.4
accept|The Adventurer|qid=96630|npc=Lost Journal|map=Teldrassil|mapid=1438|x=59.1|y=39.4|why=Starts at an object: Lost Journal|note=Lost Journal, upstairs
accept|In Favor of Elune|qid=5622|npc=Shanda|map=Teldrassil|mapid=1438|x=59.1|y=40.5|note=Shanda, the priest trainer, on the second level of Aldrassil on the way down: Laurna Morninglight in Dolanaar takes it|class=PRIEST
accept|Iverron's Antidote|qid=3522|npc=Dirania Silvershine|map=Teldrassil|mapid=1438|x=60.8|y=42|note=Take the antidote from Dirania Silvershine at the foot of Aldrassil only now, on the way down: it lasts five minutes. Iverron waits north-west, by the cave: go straight on to him.
turnin|Iverron's Antidote|qid=3522|npc=Iverron|map=Teldrassil|mapid=1438|x=54.5|y=33
accept|Dolanaar Delivery|qid=2159|npc=Porthannius|map=Teldrassil|mapid=1438|x=61.1|y=47.6|note=Leave Shadowglen by the path south-east of Aldrassil: Porthannius stands beside it, where it goes down towards the road to Dolanaar.
accept|Zenn's Bidding|qid=488|npc=Zenn Foulhoof|map=Teldrassil|mapid=1438|x=60.3|y=56.3|note=Follow the road south-west out of Shadowglen. Zenn Foulhoof sits beside it just east of Dolanaar.
turnin|The Adventurer|qid=96630|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Lyreena Duskblade, by the campfire
accept|The Great Outdoors|qid=96606|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7
complete|The Great Outdoors|qid=96606|map=Teldrassil|mapid=1438|x=57.7|y=56.7|era=1|note=With a profession learned, Lyreena Duskblade also offers its Camping 101, which its trainer takes: alchemy and herbalism beside Zarrin, First Aid with Byancie in the inn, skinning and leatherworking at the Maneweavers' camp on the road west, fishing and tailoring in Darnassus, enchanting north of the city, blacksmithing, mining and engineering in Auberdine. Sit near the campfire (Optional); Gain the Boosted Rest buff: /sit by Lyreena Duskblade's campfire until you get Boosted Rest
turnin|The Great Outdoors|qid=96606|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7
accept|Camping 101: Cooking|qid=96634|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7
accept|Camping 101: Alchemy|qid=97938|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Cyndra Kindwhisper takes it once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Cyndra Kindwhisper, beside Zarrin
accept|Camping 101: Herbalism|qid=97944|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Malorne Bladeleaf takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Malorne Bladeleaf, beside Zarrin
accept|Camping 101: First Aid|qid=97942|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Byancie takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Byancie in the inn
accept|Camping 101: Skinning|qid=97949|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Radnaal Maneweaver takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Radnaal Maneweaver, by the road west
accept|Camping 101: Leatherworking|qid=97946|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Nadyia Maneweaver takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Nadyia Maneweaver, by the road west
accept|Camping 101: Fishing|qid=97943|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Astaia takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Astaia in Darnassus
accept|Camping 101: Tailoring|qid=97950|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Trianna takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Trianna in Darnassus
accept|Camping 101: Enchanting|qid=97940|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Alanna Raveneye takes it once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Alanna Raveneye north of Darnassus
accept|Camping 101: Blacksmithing|qid=97939|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Elisa Steelhand takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Elisa Steelhand in Auberdine
accept|Camping 101: Mining|qid=97948|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Kurdram Stonehammer takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Kurdram Stonehammer in Auberdine
accept|Camping 101: Engineering|qid=97941|npc=Lyreena Duskblade|map=Teldrassil|mapid=1438|x=57.5|y=56.7|note=Jenna Lemkenilli takes it once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile. Lyreena Duskblade: for Jenna Lemkenilli in Auberdine
train|Train at your class trainer|npc=Zarrin|map=Teldrassil|mapid=1438|x=57|y=61.2|note=Zarrin, south of the inn: Camping 101 asks you to learn it
complete|Camping 101: Cooking|qid=96634|map=Teldrassil|mapid=1438|x=57.1|y=61.3|era=1|note=Zarrin
turnin|Camping 101: Cooking|qid=96634|npc=Zarrin|map=Teldrassil|mapid=1438|x=57|y=61.2
accept|Recipe of the Kaldorei|qid=4161|npc=Zarrin|map=Teldrassil|mapid=1438|x=57|y=61.2
complete|Camping 101: Alchemy|qid=97938|map=Teldrassil|mapid=1438|x=57.6|y=60.8|era=1|note=Raise your alchemy skill to 20: talk to the trainer
turnin|Camping 101: Alchemy|qid=97938|npc=Cyndra Kindwhisper|map=Teldrassil|mapid=1438|x=57.6|y=60.7|note=Cyndra Kindwhisper, beside Zarrin
complete|Camping 101: Herbalism|qid=97944|map=Teldrassil|mapid=1438|x=57.7|y=60.6|era=1|note=Raise your herbalism skill to 20: talk to the trainer
turnin|Camping 101: Herbalism|qid=97944|npc=Malorne Bladeleaf|map=Teldrassil|mapid=1438|x=57.6|y=60.6|note=Malorne Bladeleaf, beside Zarrin
complete|Camping 101: First Aid|qid=97942|map=Teldrassil|mapid=1438|x=55.3|y=56.8|era=1|note=Raise your first aid skill to 20: talk to the trainer
turnin|Camping 101: First Aid|qid=97942|npc=Byancie|map=Teldrassil|mapid=1438|x=55.3|y=56.8|note=Byancie, in the inn
turnin|Crown of the Earth|qid=928|npc=Corithras Moonrage|map=Teldrassil|mapid=1438|x=56.1|y=61.6|note=Priests: Garments of the Moon counts only Lesser Heal (Rank 2). Laurna Morninglight trains priests too: learn it from her now if you have not yet. Corithras Moonrage, south of the inn
accept|Crown of the Earth|qid=929|npc=Corithras Moonrage|map=Teldrassil|mapid=1438|x=56.1|y=61.6
home|Dolanaar|npc=Innkeeper Keldamyr|map=Teldrassil|mapid=1438|x=55.6|y=59.7
turnin|Dolanaar Delivery|qid=2159|npc=Innkeeper Keldamyr|map=Teldrassil|mapid=1438|x=55.6|y=59.7
accept|The Lost Runner|qid=99046|npc=Sentinel Kyra Starsong|map=Teldrassil|mapid=1438|x=56|y=59.6
train|Train at your class trainer|map=Teldrassil|mapid=1438|x=56.1|y=59.3
accept|Denalan's Earth|qid=997|npc=Syral Bladeleaf|map=Teldrassil|mapid=1438|x=56|y=57.7
accept|A Troubling Breeze|qid=475|npc=Athridas Bearmantle|map=Teldrassil|mapid=1438|x=55.9|y=57.3
accept|Soft Saber Pelts|qid=87288|npc=Aldia|map=Teldrassil|mapid=1438|x=55.4|y=57.2|note=Aldia, upstairs
accept|The Emerald Dreamcatcher|qid=2438|npc=Tallonkai Swiftroot|map=Teldrassil|mapid=1438|x=55.5|y=56.9|note=Upstairs
accept|Twisted Hatred|qid=932|npc=Tallonkai Swiftroot|map=Teldrassil|mapid=1438|x=55.5|y=56.9|note=Tallonkai Swiftroot, upstairs
accept|The Sisterhood of Elune|qid=98391|npc=Laurna Morninglight|map=Teldrassil|mapid=1438|x=55.5|y=56.7|note=Laurna Morninglight, inside
turnin|In Favor of Elune|qid=5622|npc=Laurna Morninglight|map=Teldrassil|mapid=1438|x=55.5|y=56.7|class=PRIEST
accept|Garments of the Moon|qid=5621|npc=Laurna Morninglight|map=Teldrassil|mapid=1438|x=55.5|y=56.7|note=Laurna Morninglight: heal Sentinel Shaya by Lake Al'Ameth|class=PRIEST
accept|The Road to Darnassus|qid=487|npc=Moon Priestess Amara|map=Teldrassil|mapid=1438|x=55.7|y=58.2|note=Moon Priestess Amara patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her. Moon Priestess Amara, on the road west of the village
complete|Zenn's Bidding|qid=488|map=Teldrassil|mapid=1438|x=53.6|y=55.6|era=1|note=Nightsabers, Strigid Owls and Webwood Lurkers roam all around Dolanaar and along the road east; the lurkers also drop the recipe's spider legs. The moonwell is at the west edge of Starbreeze Village. Careful: the Befouled Webwoods (10-11) in the woods north-west of Dolanaar, around 47-52,34-56, are over you now: take the silk from the Webwood Lurkers and leave the webwoods for Tallonkai Swiftroot's quest later. Duskstalker (9, a rare nightsaber) and Oakenscowl (9, elite) roam the woods south of Dolanaar, around 54-62,73-77: leave them be. Collect 3 Nightsaber Fang from Nightsaber; Collect 3 Strigid Owl Feather from Strigid Owl; Collect 3 Webwood Spider Silk from Webwood Lurker
complete|Soft Saber Pelts|qid=87288|map=Teldrassil|mapid=1438|x=53.6|y=55.6|era=1|note=Collect 6 Soft Nightsaber Pelt from Nightsaber: Nightsabers
complete|Recipe of the Kaldorei|qid=4161|map=Teldrassil|mapid=1438|x=52.2|y=55.7|era=1|note=Collect 7 Small Spider Leg from Webwood Lurker: Webwood Lurkers
turnin|Zenn's Bidding|qid=488|npc=Zenn Foulhoof|map=Teldrassil|mapid=1438|x=60.3|y=56.3|note=Zenn Foulhoof sits by the road just east of Dolanaar, between Dolanaar and Starbreeze Village.
complete|Crown of the Earth|qid=929|map=Teldrassil|mapid=1438|x=63.4|y=58.1|era=1|note=Gaerolas Talvethren stands upstairs in a house in the village, east of the moonwell: go up inside, the arrow cannot tell the floors apart. Tallonkai's Dresser is in the house on the hill at the east end of the village. Use Jade Phial; Collect Filled Jade Phial from Starbreeze Village Moonwell: Use the Jade Phial at the moonwell
turnin|A Troubling Breeze|qid=475|npc=Gaerolas Talvethren|map=Teldrassil|mapid=1438|x=66.2|y=58.6
accept|Gnarlpine Corruption|qid=476|npc=Gaerolas Talvethren|map=Teldrassil|mapid=1438|x=66.2|y=58.6
complete|The Emerald Dreamcatcher|qid=2438|map=Teldrassil|mapid=1438|x=68|y=59.6|era=1|note=Collect Emerald Dreamcatcher from Tallonkai's Dresser: Tallonkai's Dresser; inside
turnin|Denalan's Earth|qid=997|npc=Denalan|map=Teldrassil|mapid=1438|x=60.8|y=68.4|note=South-west of Starbreeze, south of Zenn Foulhoof. Denalan tends his saplings on the shore; Lasher Sproutlings and Timberlings wander around him, and the Timberling Sprouts grow among them.
accept|Timberling Seeds|qid=918|npc=Denalan|map=Teldrassil|mapid=1438|x=60.8|y=68.4
accept|Timberling Sprouts|qid=919|npc=Denalan|map=Teldrassil|mapid=1438|x=60.8|y=68.4
complete|Timberling Seeds|qid=918|map=Teldrassil|mapid=1438|x=61.5|y=69.3|era=1|note=Collect 8 Timberling Seed from Timberling
complete|Timberling Sprouts|qid=919|map=Teldrassil|mapid=1438|x=62.1|y=68.5|era=1|note=Collect 12 Timberling Sprout
turnin|Timberling Seeds|qid=918|npc=Denalan|map=Teldrassil|mapid=1438|x=60.8|y=68.4
accept|Rellian Greenspyre|qid=922|npc=Denalan|map=Teldrassil|mapid=1438|x=60.8|y=68.4|note=Denalan: Rellian Greenspyre in Darnassus takes it
turnin|Timberling Sprouts|qid=919|npc=Denalan|map=Teldrassil|mapid=1438|x=60.8|y=68.4
complete|Garments of the Moon|qid=5621|map=Teldrassil|mapid=1438|x=57.2|y=63.5|era=1|note=Sentinel Shaya kneels wounded on the rocks at the north edge of Lake Al'Ameth, on the walk back to Dolanaar, with no quest mark over her. Cast Lesser Heal (Rank 2) on her, then Power Word: Fortitude: Rank 1 of Lesser Heal does not count. She runs off once both land and is back in about 5 minutes. Kill Sentinel Shaya: Heal and fortify Sentinel Shaya|class=PRIEST
turnin|Recipe of the Kaldorei|qid=4161|npc=Zarrin|map=Teldrassil|mapid=1438|x=57|y=61.2
turnin|Crown of the Earth|qid=929|npc=Corithras Moonrage|map=Teldrassil|mapid=1438|x=56.1|y=61.6
accept|Crown of the Earth|qid=933|npc=Corithras Moonrage|map=Teldrassil|mapid=1438|x=56.1|y=61.6
accept|Seek Redemption!|qid=489|npc=Sentinel Kyra Starsong|map=Teldrassil|mapid=1438|x=56|y=59.6
turnin|Soft Saber Pelts|qid=87288|npc=Aldia|map=Teldrassil|mapid=1438|x=55.4|y=57.2|note=Aldia, upstairs
turnin|The Emerald Dreamcatcher|qid=2438|npc=Tallonkai Swiftroot|map=Teldrassil|mapid=1438|x=55.5|y=56.9|note=Tallonkai Swiftroot, upstairs
accept|Ferocitas the Dream Eater|qid=2459|npc=Tallonkai Swiftroot|map=Teldrassil|mapid=1438|x=55.5|y=56.9
turnin|Gnarlpine Corruption|qid=476|npc=Athridas Bearmantle|map=Teldrassil|mapid=1438|x=55.9|y=57.3
accept|The Relics of Wakening|qid=483|npc=Athridas Bearmantle|map=Teldrassil|mapid=1438|x=55.9|y=57.3
train|Train at your class trainer|map=Teldrassil|mapid=1438|x=55.5|y=56.7
turnin|Garments of the Moon|qid=5621|npc=Laurna Morninglight|map=Teldrassil|mapid=1438|x=55.5|y=56.7|note=Laurna Morninglight: Moon Robes of Elune|class=PRIEST
goto|Fel Rock|map=Teldrassil|mapid=1438|x=54.6|y=52.1|era=1|radius=30
complete|Twisted Hatred|qid=932|map=Teldrassil|mapid=1438|x=52.8|y=50.2|era=1|note=Lord Melenas waits inside the cave, at the bottom or up on the ledge; keep to the right. Collect Melenas' Head from Lord Melenas: Lord Melenas; below ground
complete|The Road to Darnassus|qid=487|map=Teldrassil|mapid=1438|x=48.3|y=53.5|era=1|note=Gnarlpine Ambushers hide along the road west of Fel Rock. Kill 6 Gnarlpine Ambusher
complete|Camping 101: Skinning|qid=97949|map=Teldrassil|mapid=1438|x=42.1|y=50|era=1|note=Raise your skinning skill to 20: talk to the trainer
turnin|Camping 101: Skinning|qid=97949|npc=Radnaal Maneweaver|map=Teldrassil|mapid=1438|x=42|y=50|note=Radnaal Maneweaver, camped beside the road before Shayla
complete|Camping 101: Leatherworking|qid=97946|map=Teldrassil|mapid=1438|x=41.9|y=49.4|era=1|note=Raise your leatherworking skill to 20: talk to the trainer
turnin|Camping 101: Leatherworking|qid=97946|npc=Nadyia Maneweaver|map=Teldrassil|mapid=1438|x=41.8|y=49.4|note=Nadyia Maneweaver, beside Radnaal Maneweaver
accept|Bounty: Gnarlpine Furbolg|qid=490|npc=Sentinel Shayla Nightbreeze|map=Teldrassil|mapid=1438|x=42.2|y=51.3|era=1|note=West along the road toward the city. Shayla walks this stretch of road, from the arrow south-west to the bend at about 38,54 and back: if she isn't at the arrow, follow the road south-west. Every Gnarlpine furbolg drops fangs: the ambushers on this road, the barrow's and Gnarlpine Hold's all count.
goto|Darnassus|map=Darnassus|mapid=1457|x=89.1|y=34.8|era=1|radius=30|note=Into the city through the gate. Rellian Greenspyre is just south of the Cenarion Enclave at the north end, Sister Aquinne in the west, Priestess A'moora and Sentinel Dalia Sunblade in the Temple of the Moon at the south end. On the way back out, use Dalia's Lunar Pendant at the bank and at the city gate; the other two owls wait for your last visit.
turnin|Rellian Greenspyre|qid=922|npc=Rellian Greenspyre|map=Darnassus|mapid=1457|x=38.5|y=21.5
accept|Tumors|qid=923|npc=Rellian Greenspyre|map=Darnassus|mapid=1457|x=38.5|y=21.5
turnin|The Sisterhood of Elune|qid=98391|npc=Sister Aquinne|map=Darnassus|mapid=1457|x=29.2|y=45.3
accept|The Temple of the Moon|qid=2519|npc=Sister Aquinne|map=Darnassus|mapid=1457|x=29.2|y=45.3
turnin|The Temple of the Moon|qid=2519|npc=Priestess A'moora|map=Darnassus|mapid=1457|x=36.4|y=85.5|note=Priestess A'moora, in the Temple of the Moon
accept|Tears of the Moon|qid=2518|npc=Priestess A'moora|map=Darnassus|mapid=1457|x=36.4|y=85.5
accept|Eyes of the Sentinels|qid=98067|npc=Sentinel Dalia Sunblade|map=Darnassus|mapid=1457|x=39.2|y=89.2|note=Sentinel Dalia Sunblade, beside her
complete|Eyes of the Sentinels|qid=98067|map=Darnassus|mapid=1457|x=41|y=43.5|era=1|note=Use Lunar Pendant: Lunar Pendant: the bank, on the way out; Use Lunar Pendant: the city gate
goto|Ban'ethil Barrow Den|map=Teldrassil|mapid=1438|x=44.3|y=57.9|radius=30
complete|Bounty: Gnarlpine Furbolg|qid=490|map=Teldrassil|mapid=1438|x=44.4|y=58.5|era=1|note=The barrow is south of the road. Sentinel Lynessa Duskblossom is held inside, Oben Rageclaw sleeps in its depths, and the four relic chests sit in the lower rooms. Its furbolgs drop Shayla's fangs. Careful: the barrow's Gnarlpine Defenders, Augurs and Shamans (7-9) stand in threes in the narrow tunnels: pull each group back toward the entrance before you go deeper. Collect 15 Gnarlpine Fang from Gnarlpine Shaman: Gnarlpine Fang: any Gnarlpine furbolg
complete|The Relics of Wakening|qid=483|map=Teldrassil|mapid=1438|x=45.6|y=57.4|era=1|note=Collect Raven Claw Talisman from Chest of the Raven Claw: Below ground; Collect Black Feather Quill from Chest of the Black Feather: Below ground; Collect Sapphire of Sky from Chest of the Sky: Below ground; Collect Rune of Nesting from Chest of Nesting: Below ground
accept|The Sleeping Druid|qid=2541|npc=Oben Rageclaw|map=Teldrassil|mapid=1438|x=44.9|y=61.5|note=Oben Rageclaw, below ground
complete|The Sleeping Druid|qid=2541|map=Teldrassil|mapid=1438|x=44.5|y=60.5|era=1|note=Collect Shaman Voodoo Charm from Gnarlpine Shaman: Gnarlpine Shamans
turnin|The Sleeping Druid|qid=2541|npc=Oben Rageclaw|map=Teldrassil|mapid=1438|x=44.9|y=61.5
accept|Druid of the Claw|qid=2561|npc=Oben Rageclaw|map=Teldrassil|mapid=1438|x=44.9|y=61.5
complete|Druid of the Claw|qid=2561|map=Teldrassil|mapid=1438|x=45.5|y=58.6|era=1|note=Rageclaw (level 10), Oben Rageclaw's soulless body, walks around Ban'ethil Hollow in the den: kill him, then use Oben Rageclaw's Voodoo Charm. Kill Rageclaw: Rageclaw, in the den; walks around Ban'ethil Hollow: look inside the circle on the map; Use Voodoo Charm
turnin|Druid of the Claw|qid=2561|npc=Oben Rageclaw|map=Teldrassil|mapid=1438|x=44.9|y=61.5
accept|Escaping Ban'ethil|qid=99053|npc=Sentinel Lynessa Duskblossom|map=Teldrassil|mapid=1438|x=44.6|y=58.9|note=Escort Sentinel Lynessa Duskblossom out of the barrow; Sentinel Kyra Starsong in Dolanaar takes the report.
goto|Ban'ethil Hollow, outside the barrow|map=Teldrassil|mapid=1438|x=46.4|y=57.3|era=1|radius=25|note=Walk Lynessa out and keep her alive
complete|Escaping Ban'ethil|qid=99053|note=Escort Lynessa Duskblossom out of Ban'ethil
complete|Crown of the Earth|qid=933|map=Teldrassil|mapid=1438|x=42.4|y=67.1|era=1|note=South-west of the barrow. The moonwell sits by the pools. Use Tourmaline Phial; Collect Filled Tourmaline Phial from Pools of Arlithrien Moonwell: Use the Tourmaline Phial at the moonwell
accept|The Glowing Fruit|qid=930|npc=Strange Fruited Plant|map=Teldrassil|mapid=1438|x=42.5|y=76|why=Starts at an object: Strange Fruited Plant|note=South of the pools. The Strange Fruited Plant grows by the Hold; the furbolgs around it drop the rest of the fangs. Careful: the Gnarlpine Avengers (9-10) and Augurs here stand close together and many players died at the Hold: pull them one at a time.
complete|Bounty: Gnarlpine Furbolg|qid=490|map=Teldrassil|mapid=1438|x=41.3|y=77|era=1|note=Collect 15 Gnarlpine Fang from Gnarlpine Avenger: Gnarlpine Fang: any Gnarlpine furbolg
turnin|The Road to Darnassus|qid=487|npc=Moon Priestess Amara|map=Teldrassil|mapid=1438|x=50.9|y=56.5|note=Moon Priestess Amara patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her.
turnin|Twisted Hatred|qid=932|npc=Tallonkai Swiftroot|map=Teldrassil|mapid=1438|x=55.5|y=56.9|note=Tallonkai Swiftroot, upstairs
turnin|The Relics of Wakening|qid=483|npc=Athridas Bearmantle|map=Teldrassil|mapid=1438|x=55.9|y=57.3
accept|Ursal the Mauler|qid=486|npc=Athridas Bearmantle|map=Teldrassil|mapid=1438|x=55.9|y=57.3
turnin|Escaping Ban'ethil|qid=99053|npc=Sentinel Kyra Starsong|map=Teldrassil|mapid=1438|x=56|y=59.6
turnin|Crown of the Earth|qid=933|npc=Corithras Moonrage|map=Teldrassil|mapid=1438|x=56.1|y=61.6
accept|Crown of the Earth|qid=7383|npc=Corithras Moonrage|map=Teldrassil|mapid=1438|x=56.1|y=61.6
complete|Seek Redemption!|qid=489|map=Teldrassil|mapid=1438|x=61.6|y=53.4|era=1|note=Fel Cones lie under the trees all around Dolanaar and Zenn Foulhoof: pick them up on the road east and hand them to Zenn Foulhoof on the way to Ferocitas the Dream Eater. Collect 3 Fel Cone
turnin|Seek Redemption!|qid=489|npc=Zenn Foulhoof|map=Teldrassil|mapid=1438|x=60.3|y=56.3
complete|Ferocitas the Dream Eater|qid=2459|map=Teldrassil|mapid=1438|x=68.3|y=52.2|era=1|note=Gnarlpine Mystics and Ferocitas the Dream Eater camp north-east of Starbreeze Village. Ferocitas the Dream Eater drops the Gnarlpine Necklace: open it for the jewel. Careful: Ferocitas the Dream Eater waits near the camp fire with mystics around him, so pulling him without adds is hard. Kill 7 Gnarlpine Mystic; Collect Tallonkai's Jewel
note|Collect Gnarlpine Necklace from Ferocitas the Dream Eater: Gnarlpine Necklace, from Ferocitas the Dream Eater|map=Teldrassil|mapid=1438|x=69.4|y=53.4|era=1
turnin|Ferocitas the Dream Eater|qid=2459|npc=Tallonkai Swiftroot|map=Teldrassil|mapid=1438|x=55.5|y=56.9|note=The road west to the Oracle Glade runs through Dolanaar: hand Tallonkai Swiftroot the jewel on the way. Tallonkai Swiftroot, upstairs
accept|Twisted Hatred|qid=98403|npc=Tallonkai Swiftroot|map=Teldrassil|mapid=1438|x=55.5|y=56.9|note=Tallonkai Swiftroot: Twisted Hatred's Befouled Webwoods and the elite Xethorr the Wicked's moss, on the walk to the Oracle Glade
complete|Twisted Hatred|qid=98403|map=Teldrassil|mapid=1438|x=51.5|y=56.5|era=1|note=North-west of Dolanaar, on the way to the Oracle Glade, Befouled Webwoods creep through the woods; Xethorr the Wicked prowls at their east edge and carries the Mature Fel Moss. Xethorr the Wicked is elite (level 12): grouping up is advised. Clear the webwoods around him first and pull him on his own. Kill 8 Befouled Webwood; Collect Mature Fel Moss from Xethorr the Wicked: Mature Fel Moss: Xethorr the Wicked
complete|Tumors|qid=923|map=Teldrassil|mapid=1438|x=43.9|y=42.7|era=1|note=West from the webwoods to the Wellspring River, then north along it to the glade: the timberlings along its banks drop the Mossy Tumors. Careful: Xethorr the Wicked, a level 12 elite, prowls the east edge of the Befouled Webwoods north-west of Dolanaar: if you are alone, keep clear of the webwoods and go round him. Collect 5 Mossy Tumor from Timberling Trampler: Mossy Tumor: timberlings
accept|The Enchanted Glade|qid=937|npc=Sentinel Arynia Cloudsbreak|map=Teldrassil|mapid=1438|x=38.2|y=34.4|note=The moonwell is in the middle of the glade. The Strange Fronded Plant grows at its north end. Sentinel Arynia Cloudsbreak, by the moonwell
complete|Crown of the Earth|qid=7383|map=Teldrassil|mapid=1438|x=38.4|y=34.1|era=1|note=Use Amethyst Phial; Collect Filled Amethyst Phial from Oracle Glade Moonwell: Use the Amethyst Phial at the moonwell
turnin|The Lost Runner|qid=99046|npc=Sentinel Eralya Leafshadow|map=Teldrassil|mapid=1438|x=37.5|y=36.7
accept|Not Dead Yet|qid=99047|npc=Sentinel Eralya Leafshadow|map=Teldrassil|mapid=1438|x=37.5|y=36.7
complete|The Enchanted Glade|qid=937|map=Teldrassil|mapid=1438|x=37.3|y=37.8|era=1|note=The Bloodfeather harpies nest on the slopes west and north of the glade. Mist, an injured sabercat, lies by the glade's west wall among them: lead her back to Sentinel Arynia at the moonwell before her time runs out. Careful: The harpies stand packed together, so extra ones often join a fight. Casters are mixed in among them. Collect 6 Bloodfeather Belt from Bloodfeather Rogue
accept|Mist|qid=938|npc=Mist|map=Teldrassil|mapid=1438|x=31.5|y=31.7|note=Mist, by the west wall
complete|Mist|qid=938|map=Teldrassil|mapid=1438|x=38.3|y=34.4|era=1|note=Lead Mist safely to Sentinel Arynia Cloudsbreak: Lead Mist to the moonwell
turnin|The Enchanted Glade|qid=937|npc=Sentinel Arynia Cloudsbreak|map=Teldrassil|mapid=1438|x=38.2|y=34.4|note=Back to the moonwell.
turnin|Mist|qid=938|npc=Sentinel Arynia Cloudsbreak|map=Teldrassil|mapid=1438|x=38.2|y=34.4
accept|Darkness in the Glade|qid=98392|npc=Sentinel Arynia Cloudsbreak|map=Teldrassil|mapid=1438|x=38.2|y=34.4
complete|Darkness in the Glade|qid=98392|map=Teldrassil|mapid=1438|x=35|y=39.3|era=1|note=Hatescreech and Windmistress Gaedress (level 10) fly just west of the moonwell. Witchmother Arysa (12) waits further north for the walk back from Lady Sathrah. Collect Hatescreech's Amulet from Hatescreech; Collect Windmistress Gaedress' Amulet from Windmistress Gaedress
accept|The Shimmering Frond|qid=931|npc=Strange Fronded Plant|map=Teldrassil|mapid=1438|x=34.5|y=29|why=Starts at an object: Strange Fronded Plant|note=The Strange Fronded Plant grows at the glade's north end, on the way: then north along the island's northern edge by Wellspring Lake, Lady Sathrah, a level 12 spider, lurks.
complete|Tears of the Moon|qid=2518|map=Teldrassil|mapid=1438|x=39.4|y=25.4|era=1|note=Collect Silvery Spinnerets from Lady Sathrah: Silvery Spinnerets: Lady Sathrah
complete|Darkness in the Glade|qid=98392|map=Teldrassil|mapid=1438|x=34.2|y=27.9|era=1|note=On the way back south to the glade: Witchmother Arysa (level 12) flies on the slopes north-west of the moonwell, among Bloodfeather Matriarchs (11). Pull the harpies around her first. Collect Witchmother Arysa's Amulet from Witchmother Arysa
turnin|Darkness in the Glade|qid=98392|npc=Sentinel Arynia Cloudsbreak|map=Teldrassil|mapid=1438|x=38.2|y=34.4
accept|The Oracle Tree|qid=98398|npc=Sentinel Arynia Cloudsbreak|map=Teldrassil|mapid=1438|x=38.2|y=34.4
turnin|The Oracle Tree|qid=98398|npc=Oracle Tree Bark|map=Teldrassil|mapid=1438|x=37|y=34.1|note=Oracle Tree Bark, just west of the moonwell
accept|Teldrassil|qid=940|npc=Oracle Tree Bark|map=Teldrassil|mapid=1438|x=37|y=34.1|why=Starts at an object: Oracle Tree Bark|note=the same Oracle Tree Bark: Fandral in Darnassus takes it
turnin|Bounty: Gnarlpine Furbolg|qid=490|npc=Sentinel Shayla Nightbreeze|map=Teldrassil|mapid=1438|x=42.2|y=51.3|era=1|note=South from the glade to the road: Shayla walks the road west of Dolanaar, from where the path down from the glade meets it south-west to the bend at about 38,54 and back.
turnin|Not Dead Yet|qid=99047|npc=Byancie|map=Teldrassil|mapid=1438|x=55.3|y=56.8|note=East along the road to Dolanaar. Byancie, inside
accept|The Great Tree Provides|qid=99050|npc=Byancie|map=Teldrassil|mapid=1438|x=55.3|y=56.8
note|Buy Empty Vial from Narret Shadowgrove|map=Teldrassil|mapid=1438|x=55.2|y=57|note=Empty Vial from Narret Shadowgrove, beside Byancie
accept|Returning Home|qid=5629|npc=Laurna Morninglight|map=Teldrassil|mapid=1438|x=55.5|y=56.7|note=Laurna Morninglight: Priestess Alathea in Darnassus takes it|class=PRIEST
train|Train at your class trainer|map=Teldrassil|mapid=1438|x=55.5|y=56.7
note|Buy Refreshing Spring Water from Innkeeper Keldamyr|map=Teldrassil|mapid=1438|x=55.6|y=59.7|note=Refreshing Spring Water from Innkeeper Keldamyr, for Byancie
accept|Taming the Beast|qid=6063|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|class=HUNTER
turnin|Crown of the Earth|qid=7383|npc=Corithras Moonrage|map=Teldrassil|mapid=1438|x=56.1|y=61.6
accept|Crown of the Earth|qid=935|npc=Corithras Moonrage|map=Teldrassil|mapid=1438|x=56.1|y=61.6|note=Fandral in Darnassus takes it
accept|Heeding the Call|qid=5925|npc=Kal|map=Teldrassil|mapid=1438|x=55.9|y=61.5|note=Kal: Mathrengyl Bearwalker in Darnassus takes it|class=DRUID
accept|Elanaria|qid=1684|npc=Kyra Windblade|map=Teldrassil|mapid=1438|x=56.1|y=59.3|note=Kyra Windblade, the warrior trainer: Elanaria in Darnassus takes it|class=WARRIOR
turnin|Twisted Hatred|qid=98403|npc=Tallonkai Swiftroot|map=Teldrassil|mapid=1438|x=55.5|y=56.9|note=Back upstairs to Tallonkai Swiftroot with the webwoods done and Xethorr the Wicked's moss. Tallonkai Swiftroot, upstairs
turnin|The Glowing Fruit|qid=930|npc=Denalan|map=Teldrassil|mapid=1438|x=60.8|y=68.4|note=South-east of Dolanaar, to Denalan. Lasher Sproutlings wander around him on the shore.
turnin|The Shimmering Frond|qid=931|npc=Denalan|map=Teldrassil|mapid=1438|x=60.8|y=68.4
turnin|The Sprouted Fronds|qid=2399|npc=Sprouted Frond|map=Teldrassil|mapid=1438|x=60.7|y=68.5
complete|The Great Tree Provides|qid=99050|map=Teldrassil|mapid=1438|x=60.4|y=70|era=1|note=Collect 6 Dewy Lasher Frond from Wrathvine
complete|Ursal the Mauler|qid=486|map=Teldrassil|mapid=1438|x=38.8|y=79.8|era=1|note=South-west from Lake Al'Ameth, past the Pools of Arlithrien: Ursal prowls the far south of the island. Careful: Gnarlpine of roughly level 9-11 crowd the camp and sit close together, so it is easy to pull several at once. Take them on singly before you engage Ursal. Kill Ursal the Mauler
turnin|Ursal the Mauler|qid=486|npc=Athridas Bearmantle|map=Teldrassil|mapid=1438|x=55.9|y=57.3|note=North-east from Ursal's den, back to Dolanaar. Byancie takes a Refreshing Spring Water with the fronds and the vial: if you drank yours, buy another from Innkeeper Keldamyr in this inn before you hand in.
turnin|The Great Tree Provides|qid=99050|npc=Byancie|map=Teldrassil|mapid=1438|x=55.3|y=56.8|note=Byancie, inside
accept|Easing Suffering|qid=99073|npc=Byancie|map=Teldrassil|mapid=1438|x=55.3|y=56.8
complete|Taming the Beast|qid=6063|note=Each of Dazalar's quests comes with a Taming Rod for the beast he names, and the rod goes back to him in Dolanaar. Webwood Lurkers creep around the village, Nightsaber Stalkers and Strigid Screechers roam the woods south of it. Use Taming Rod; Kill Webwood Lurker: Webwood Lurker: tame it with the Taming Rod|class=HUNTER|map=Teldrassil|mapid=1438|x=58.2|y=55.8|era=1
turnin|Taming the Beast|qid=6063|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|class=HUNTER
accept|Taming the Beast|qid=6101|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|class=HUNTER
complete|Taming the Beast|qid=6101|note=Use Taming Rod; Kill Nightsaber Stalker: Nightsaber Stalker: tame it with the Taming Rod|class=HUNTER|map=Teldrassil|mapid=1438|x=55.8|y=72.3|era=1
turnin|Taming the Beast|qid=6101|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|class=HUNTER
accept|Taming the Beast|qid=6102|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|class=HUNTER
complete|Taming the Beast|qid=6102|note=Use Taming Rod; Kill Strigid Screecher: Strigid Screecher: tame it with the Taming Rod|class=HUNTER|map=Teldrassil|mapid=1438|x=64.2|y=67.2|era=1
turnin|Taming the Beast|qid=6102|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|note=Tame Beast|class=HUNTER
accept|Training the Beast|qid=6103|npc=Dazalar|map=Teldrassil|mapid=1438|x=56.6|y=59.4|note=Jocaste in Darnassus takes it|class=HUNTER
turnin|Easing Suffering|qid=99073|npc=Sentinel Eralya Leafshadow|map=Teldrassil|mapid=1438|x=37.5|y=36.7|note=Take the road north-west from Dolanaar again; she still lies beside it, on the way to Darnassus.
goto|Darnassus|map=Darnassus|mapid=1457|x=89.1|y=34.8|era=1|radius=30|class=WARRIOR
accept|Nessa Shadowsong|qid=6344|npc=Mydrannul|map=Darnassus|mapid=1457|x=70.9|y=44.8|note=Mydrannul, on the Craftsmen's Terrace just inside the city|class=WARRIOR
goto|Elanaria|map=Darnassus|mapid=1457|x=57.3|y=34.6|era=1|radius=30|class=WARRIOR
turnin|Elanaria|qid=1684|npc=Elanaria|map=Darnassus|mapid=1457|x=57.3|y=34.8|class=WARRIOR|note=Elanaria stands on the Warrior's Terrace, just inside the city.
accept|Vorlus Vilehoof|qid=1683|npc=Elanaria|map=Darnassus|mapid=1457|x=57.3|y=34.8|class=WARRIOR
goto|East from the city gate to Ban'ethil Hollow|map=Teldrassil|mapid=1438|x=47.2|y=63.6|era=1|radius=30|class=WARRIOR|note=Back out of the city gate and east along the road: Vorlus Vilehoof stands south of it, by Ban'ethil Hollow. Bring his horn back to Elanaria.
complete|Vorlus Vilehoof|qid=1683|map=Teldrassil|mapid=1438|x=47.2|y=63.6|era=1|note=Collect Horn of Vorlus from Vorlus Vilehoof|class=WARRIOR
goto|Elanaria|map=Darnassus|mapid=1457|x=70.7|y=45.4|era=1|radius=30|class=WARRIOR
goto|Darnassus|map=Darnassus|mapid=1457|x=89.1|y=34.8|era=1|radius=30|class=PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK,DRUID|note=Follow the road west into Darnassus and use the Lunar Pendant at the inn on the Craftsmen's Terrace and at the tunnel mouth below Cenarion Hold for the last two owls. Mydrannul stands on the Craftsmen's Terrace just inside the city. Arch Druid Fandral Staghelm is in the Cenarion Enclave at the north end of the city, Rellian Greenspyre just south of it; Lariia, Tyrande Whisperwind, Priestess A'moora and Sentinel Dalia Sunblade are in the Temple of the Moon at the south end.
turnin|Vorlus Vilehoof|qid=1683|npc=Elanaria|map=Darnassus|mapid=1457|x=57.6|y=35.1|note=Elanaria, on the Warrior's Terrace: Defensive Stance|class=WARRIOR
accept|Nessa Shadowsong|qid=6344|npc=Mydrannul|map=Darnassus|mapid=1457|x=70.4|y=45|class=PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK,DRUID
complete|Eyes of the Sentinels|qid=98067|map=Darnassus|mapid=1457|x=66.5|y=15.3|era=1|note=Use Lunar Pendant: Lunar Pendant: the inn on the Craftsmen's Terrace
train|Train at your class trainer|map=Darnassus|mapid=1457|x=58.5|y=35|class=WARRIOR|note=Level 12 spells while you're on the Warrior's Terrace: the warrior trainers stand beside Elanaria.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30
turnin|Crown of the Earth|qid=935|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6|note=Arch Druid Fandral Staghelm, in the Cenarion Enclave
turnin|Teldrassil|qid=940|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6
accept|Grove of the Ancients|qid=952|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6
accept|Crown of the Earth|qid=98046|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6
turnin|Training the Beast|qid=6103|npc=Jocaste|map=Darnassus|mapid=1457|x=40.1|y=8.7|note=Jocaste, in the Cenarion Enclave: Beast Training|class=HUNTER
train|Train at your class trainer|map=Darnassus|mapid=1457|x=40.1|y=8.7|class=HUNTER,ROGUE,DRUID|note=Level 12 spells while you're in the Cenarion Enclave: the hunter, rogue and druid trainers all stand in it.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|class=DRUID
turnin|Heeding the Call|qid=5925|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker, in the Cenarion Enclave|class=DRUID
accept|Moonglade|qid=5921|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|class=DRUID
complete|Eyes of the Sentinels|qid=98067|map=Darnassus|mapid=1457|x=33.4|y=16.8|era=1|note=Use Lunar Pendant: the tunnel mouth below Cenarion Hold, on the way south
turnin|Tumors|qid=923|npc=Rellian Greenspyre|map=Darnassus|mapid=1457|x=38.1|y=21.1
turnin|Crown of the Earth|qid=98046|npc=Lariia|map=Darnassus|mapid=1457|x=40.1|y=88.1|note=Lariia, in the Temple of the Moon
accept|Crown of the Earth|qid=98065|npc=Lariia|map=Darnassus|mapid=1457|x=40.1|y=88.1
turnin|Crown of the Earth|qid=98065|npc=Tyrande Whisperwind|map=Darnassus|mapid=1457|x=39.2|y=81.4|note=Tyrande Whisperwind, above Lariia
turnin|Tears of the Moon|qid=2518|npc=Priestess A'moora|map=Darnassus|mapid=1457|x=36.4|y=85.5
accept|Sathrah's Sacrifice|qid=2520|npc=Priestess A'moora|map=Darnassus|mapid=1457|x=36.4|y=85.5
complete|Sathrah's Sacrifice|qid=2520|map=Darnassus|mapid=1457|x=39.2|y=85.6|era=1|note=Use Sathrah's Sacrifice: Sathrah's Sacrifice, standing in the temple's central fountain
turnin|Sathrah's Sacrifice|qid=2520|npc=Priestess A'moora|map=Darnassus|mapid=1457|x=36.5|y=86
turnin|Eyes of the Sentinels|qid=98067|npc=Sentinel Dalia Sunblade|map=Darnassus|mapid=1457|x=39.2|y=89.2
turnin|Returning Home|qid=5629|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.1|y=81.5|note=Priestess Alathea, in the Temple of the Moon: Starshards|class=PRIEST
train|Train at your class trainer|map=Darnassus|mapid=1457|x=39.1|y=81.1|class=PRIEST|note=Level 12 spells while you're in the Temple of the Moon: the priest trainers stand beside Priestess Alathea.
train|Train at your class trainer|npc=Ilyenia Moonfire|map=Darnassus|mapid=1457|x=57.6|y=46.9|class=HUNTER|note=While you're here: learn Staves from Ilyenia Moonfire (Warrior's Terrace, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
train|Train at your class trainer|npc=Ilyenia Moonfire|map=Darnassus|mapid=1457|x=57.6|y=46.9|class=PRIEST|note=While you're here: learn Staves from Ilyenia Moonfire (Warrior's Terrace, 10 silver); a staff carries more spell stats than a one-hander while you level.
complete|Camping 101: Fishing|qid=97943|map=Darnassus|mapid=1457|x=47.5|y=57|era=1|note=Raise your fishing skill to 20: talk to the trainer
turnin|Camping 101: Fishing|qid=97943|npc=Astaia|map=Darnassus|mapid=1457|x=47.5|y=57|note=Astaia: Camping 101: Fishing
complete|Camping 101: Tailoring|qid=97950|map=Darnassus|mapid=1457|x=63.3|y=21.6|era=1|note=Raise your tailoring skill to 20: talk to the trainer
turnin|Camping 101: Tailoring|qid=97950|npc=Trianna|map=Darnassus|mapid=1457|x=63.3|y=21.6|note=Trianna: Camping 101: Tailoring
complete|Camping 101: Enchanting|qid=97940|map=Teldrassil|mapid=1438|x=36.7|y=34.2|era=1|note=Raise your enchanting skill to 20: talk to the trainer
turnin|Camping 101: Enchanting|qid=97940|npc=Alanna Raveneye|map=Teldrassil|mapid=1438|x=36.7|y=34.2|note=Alanna Raveneye, north of the city: Camping 101: Enchanting
goto|Portal to Teldrassil|map=Darnassus|mapid=1457|x=29.1|y=41.2|era=1|radius=30
turnin|Nessa Shadowsong|qid=6344|npc=Nessa Shadowsong|map=Teldrassil|mapid=1438|x=56.2|y=92.5|note=Take the portal down to Rut'theran Village. Nessa Shadowsong stands on the dock, Vesprystus by the hippogryphs. Once you have Flight to Auberdine, talk to Vesprystus again and choose the flight to Auberdine: it is free and lands beside Laird. If the flight map opens instead, close it and talk to him again holding Shift.
accept|The Bounty of Teldrassil|qid=6341|npc=Nessa Shadowsong|map=Teldrassil|mapid=1438|x=56.2|y=92.5
note|Get the flight path at Rut'theran Village|npc=Vesprystus|map=Teldrassil|mapid=1438|x=58.1|y=94
turnin|The Bounty of Teldrassil|qid=6341|npc=Vesprystus|map=Teldrassil|mapid=1438|x=58.1|y=94
accept|Flight to Auberdine|qid=6342|npc=Vesprystus|map=Teldrassil|mapid=1438|x=58.1|y=94
fly|Auberdine|note=talk to Vesprystus again: free with Flight to Auberdine
turnin|Flight to Auberdine|qid=6342|npc=Laird|map=Darkshore|mapid=1439|x=36.7|y=44.2|note=Learn the flight path from Caylais Moonfeather where you land. Laird's fish stall is just north of her, by the docks. The boat docks west of the village. The flight master stands on the hill south of the inn; the quest givers are spread along the main street.
accept|Return to Nessa|qid=6343|npc=Laird|map=Darkshore|mapid=1439|x=36.7|y=44.2|note=Return to Nessa
accept|Washed Ashore|qid=3524|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
accept|WANTED: Jai'vhanel|qid=98025|npc=WANTED: Murkdeep!|map=Darkshore|mapid=1439|x=37.2|y=44.3|why=Starts at an object: WANTED: Murkdeep!|note=The WANTED poster outside the inn
accept|The Red Crystal|qid=4811|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4
accept|Buzzbox 827|qid=983|npc=Wizbang Cranktoggle|map=Darkshore|mapid=1439|x=36.9|y=44.1|note=Wizbang Cranktoggle, upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart
note|Get the flight path at Auberdine|npc=Caylais Moonfeather|map=Darkshore|mapid=1439|x=36.3|y=45.6
fly|Rut'theran Village|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Fly back to Rut'theran Village from Caylais Moonfeather, hand Laird's Response to Nessa Shadowsong on the dock, then fly back to Auberdine.
turnin|Return to Nessa|qid=6343|npc=Nessa Shadowsong|map=Teldrassil|mapid=1438|x=56.2|y=92.5|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
fly|Auberdine|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
complete|Washed Ashore|qid=3524|map=Darkshore|mapid=1439|x=36.4|y=50.9|era=1|note=Tide Crawlers scuttle along the shore below the village; Buzzbox 827 stands on the beach just south of the docks. Darkshore Threshers swim in the shallows. The Beached Sea Creature lies on the shore just south of the village. Collect Sea Creature Bones from Beached Sea Creature
complete|Buzzbox 827|qid=983|map=Darkshore|mapid=1439|x=35.6|y=47.1|era=1|note=Collect 6 Crawler Leg from Pygmy Tide Crawler: Crawler Legs: the Tide Crawlers
turnin|Buzzbox 827|qid=983|npc=Buzzbox 827|map=Darkshore|mapid=1439|x=36.6|y=46.3
accept|Buzzbox 411|qid=1001|npc=Buzzbox 827|map=Darkshore|mapid=1439|x=36.6|y=46.3|why=Starts at an object: Buzzbox 827|note=Buzzbox 827: Thresher Eyes, on the Darkshore guide's first beach stop
turnin|Washed Ashore|qid=3524|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
accept|Washed Ashore|qid=4681|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
accept|Bashal'Aran|qid=954|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver, north end of the village
accept|Tools of the Highborne|qid=958|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
accept|How Big a Threat?|qid=984|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5
accept|Plagued Lands|qid=2118|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4
accept|The Family and the Fishing Pole|qid=1141|npc=Gubber Blump|map=Darkshore|mapid=1439|x=36|y=45|note=Fishers only: Gubber Blump stands on the pier. His Darkshore Grouper is fished from the pier itself. Gubber Blump, on the pier
goto|Cast Teleport: Moonglade|map=Moonglade|mapid=1450|x=56.3|y=32.5|era=1|radius=30|class=DRUID|note=Cast Teleport: Moonglade. Dendrite Starblaze is in Nighthaven; the Great Bear Spirit sits in the woods to the north-west. Learn Moonglade's flight path from Sindrayl, south of the lake, for later trips. Then Silva Fil'naveth in Nighthaven flies Druids straight to Rut'theran Village from her gossip: hers is no flight path to learn. Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
turnin|Moonglade|qid=5921|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|class=DRUID
accept|Great Bear Spirit|qid=5929|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|class=DRUID
complete|Great Bear Spirit|qid=5929|map=Moonglade|mapid=1450|x=39.1|y=27.5|era=1|note=Seek out the Great Bear Spirit and learn what it has to share with you about the nature of the bear.: Speak with the Great Bear Spirit|class=DRUID
turnin|Great Bear Spirit|qid=5929|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|class=DRUID
accept|Back to Darnassus|qid=5931|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|class=DRUID
note|Get the flight path at Moonglade|npc=Sindrayl|map=Moonglade|mapid=1450|x=48.2|y=67.2|class=DRUID
fly|Rut'theran Village|class=DRUID
turnin|Return to Nessa|qid=6343|npc=Nessa Shadowsong|map=Teldrassil|mapid=1438|x=56.2|y=92.5|class=DRUID|note=Nessa Shadowsong stands on the Rut'theran dock where you land. Then take the portal up to Mathrengyl Bearwalker in the Cenarion Enclave.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|class=DRUID
turnin|Back to Darnassus|qid=5931|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|class=DRUID
accept|Body and Heart|qid=6001|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|class=DRUID
goto|Rut'theran Village flight master|map=Teldrassil|mapid=1438|x=58.4|y=93.9|era=1|radius=30|class=DRUID|note=Take the portal down from Darnassus to the hippogryphs.
fly|Auberdine|class=DRUID|note=The Moonkin Stone stands in the hills just east of Auberdine. The Cenarion Moondust calls Lunaclaw there, and her spirit appears once she is defeated.
note|Use Cenarion Moondust|map=Darkshore|mapid=1439|x=43.5|y=46|era=1|class=DRUID
complete|Body and Heart|qid=6001|map=Darkshore|mapid=1439|x=43.5|y=46.2|note=Talk to Lunaclaw Spirit|class=DRUID
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30|class=DRUID
fly|Rut'theran Village|class=DRUID|note=Fly to Rut'theran Village once more and take the portal up to Mathrengyl Bearwalker, then fly back to Auberdine.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|class=DRUID
turnin|Body and Heart|qid=6001|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker: Bear Form|class=DRUID
goto|Rut'theran Village flight master|map=Teldrassil|mapid=1438|x=58.4|y=93.9|era=1|radius=30|class=DRUID|note=Take the portal down to the hippogryphs at Rut'theran Village.
fly|Auberdine|class=DRUID
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_SKYBORNE_01_ZEPHRAS_ISLE|title=Zephras Isle|bracket=1-10|faction=Alliance|levels=1-15|zone=Zephras Isle|confidence=external|source=polestar|races=Skyborne|next=AP_ALLIANCE_02_WESTFALL
accept|Coming of Age|qid=92460|npc=Ailee Farheart|map=Zephras Isle|mapid=2521|x=42.8|y=23.5|note=You wake in Thendal Grove. Ailee Farheart stands beside you; Rorian the Dayseeker is a few steps west, Elatrell Featherlight by the south edge of the grove.
turnin|Coming of Age|qid=92460|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|Harmony in Balance|qid=92461|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|Infestation Investigation|qid=92462|npc=Elatrell Featherlight|map=Zephras Isle|mapid=2521|x=43.4|y=24.8
complete|Harmony in Balance|qid=92461|map=Zephras Isle|mapid=2521|x=43.2|y=25.2|note=Juvenile Vuldren and Pesky Cirrusflies roam the meadow just south-east of the grove. Kill 8 Juvenile Vuldren
complete|Infestation Investigation|qid=92462|map=Zephras Isle|mapid=2521|x=43.7|y=27|note=Kill 8 Pesky Cirrusfly
accept|The Anchors of Zephras|qid=94414|npc=Halaan Hawk-Eye|map=Zephras Isle|mapid=2521|x=43.7|y=24.1|note=Halaan Hawk-Eye and Myriaal Mistwake stand at the top of the watchtower, a few steps north-east of Elatrell Featherlight.
complete|The Anchors of Zephras|qid=94414|map=Zephras Isle|mapid=2521|x=43.8|y=24.1|note=Halaan Hawk-Eye: Listen to Halaan Hawk-Eye
turnin|The Anchors of Zephras|qid=94414|npc=Halaan Hawk-Eye|map=Zephras Isle|mapid=2521|x=43.7|y=24.1
accept|Falling With Style|qid=92474|npc=Myriaal Mistwake|map=Zephras Isle|mapid=2521|x=43.6|y=24.1
note|Cast Walk on Air|note=Walk on Air floats down from the top of the watchtower to Rorian the Dayseeker, west of the tower.
complete|Falling With Style|qid=92474|map=Zephras Isle|mapid=2521|x=43.7|y=24.1|note=Use Walk on Air
turnin|Harmony in Balance|qid=92461|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
turnin|Falling With Style|qid=92474|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|The Warrior's Path|qid=92532|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: the Crumpled Note|class=WARRIOR
accept|The Way of the Hunter|qid=92482|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: a note from your trainer|class=HUNTER
accept|At Home in the Shadows|qid=92483|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: read the Simple Note|class=ROGUE
accept|A Student of the Arcane|qid=92481|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: A Student of the Arcane|class=MAGE
accept|A Student of Nature|qid=92485|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: A Student of Nature|class=DRUID
accept|Elemental Unrest|qid=92464|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|Reading the Leylines|qid=92597|npc=Falorne Fallwind|map=Zephras Isle|mapid=2521|x=43.3|y=24.9
turnin|Infestation Investigation|qid=92462|npc=Elatrell Featherlight|map=Zephras Isle|mapid=2521|x=43.4|y=24.8
accept|The Cirrusfly Queen|qid=92463|npc=Elatrell Featherlight|map=Zephras Isle|mapid=2521|x=43.4|y=24.8
turnin|The Warrior's Path|qid=92532|npc=Blademaster Ren|map=Zephras Isle|mapid=2521|x=43.6|y=24.2|note=Blademaster Ren, in the watchtower|class=WARRIOR
turnin|The Way of the Hunter|qid=92482|npc=Tai'ree Farsight|map=Zephras Isle|mapid=2521|x=42.4|y=23.8|class=HUNTER
turnin|At Home in the Shadows|qid=92483|npc=Akeri Duskblade|map=Zephras Isle|mapid=2521|x=43.7|y=24.3|note=Akeri Duskblade, in the watchtower|class=ROGUE
turnin|A Student of the Arcane|qid=92481|npc=Dorii Brightwhisper|map=Zephras Isle|mapid=2521|x=41.6|y=23.7|note=Dorii Brightwhisper, the mage trainer: read the Glowing Recall Crystal first|class=MAGE
turnin|A Student of Nature|qid=92485|npc=Xyton Silverwind|map=Zephras Isle|mapid=2521|x=41.6|y=23.3|note=Xyton Silverwind, the druid trainer, on the ground floor of the tree behind Rorian the Dayseeker|class=DRUID
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=41.6|y=23.3|note=The class trainers stand together in the grove
accept|Harvesting Windstones|qid=93552|npc=Dalia the Collector|map=Zephras Isle|mapid=2521|x=43.3|y=24
complete|Harvesting Windstones|qid=93552|map=Zephras Isle|mapid=2521|x=43.4|y=23.8|note=The Raw Windstones glitter on the ground just south of the grove. The Cirrusfly Queen hovers over the meadow further east, on the way to Yala Windwatcher. Collect 15 Windstone Cluster from Raw Windstone
turnin|Harvesting Windstones|qid=93552|npc=Dalia the Collector|map=Zephras Isle|mapid=2521|x=43.3|y=24
complete|Reading the Leylines|qid=92597|map=Zephras Isle|mapid=2521|x=46.3|y=17.9|note=Yala Windwatcher keeps watch east of the grove. The Roiling Winds and Al'Aketh Converts gather just north of her; the Ley Line rises further north: cast your Read Leyline racial ability at it. Click Ley Line: Cast Read Leyline at the Ley Line
turnin|Elemental Unrest|qid=92464|npc=Yala Windwatcher|map=Zephras Isle|mapid=2521|x=47.2|y=21.9
accept|Agitators|qid=92465|npc=Yala Windwatcher|map=Zephras Isle|mapid=2521|x=47.2|y=21.9
complete|Agitators|qid=92465|map=Zephras Isle|mapid=2521|x=47.1|y=21.8|note=Kill 7 Al'Aketh Convert; Kill 6 Roiling Winds
turnin|Agitators|qid=92465|npc=Yala Windwatcher|map=Zephras Isle|mapid=2521|x=47.2|y=21.9
accept|Return to Rorian|qid=92469|npc=Yala Windwatcher|map=Zephras Isle|mapid=2521|x=47.2|y=21.9
complete|The Cirrusfly Queen|qid=92463|map=Zephras Isle|mapid=2521|x=47.2|y=28.4|note=Kill Cirrusfly Queen
turnin|Reading the Leylines|qid=92597|npc=Falorne Fallwind|map=Zephras Isle|mapid=2521|x=43.3|y=24.9
turnin|The Cirrusfly Queen|qid=92463|npc=Elatrell Featherlight|map=Zephras Isle|mapid=2521|x=43.4|y=24.8
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=43.7|y=24.3|note=Level 4 spells
turnin|Return to Rorian|qid=92469|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|Aetheen of the Gales|qid=92471|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
turnin|Aetheen of the Gales|qid=92471|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|Foul Matriarch|qid=92470|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|Aggressive Encroachment|qid=92473|npc=Valreaa Valewind|map=Zephras Isle|mapid=2521|x=42.3|y=25.1
complete|Foul Matriarch|qid=92470|map=Zephras Isle|mapid=2521|x=41.2|y=26.1|note=The Ursera Scavengers den west of the grove, with Urs'anah, the matriarch, at the back of the den; Scrawny Ursera prowl the woods between the den and the grove. Kill 8 Ursera Scavenger: Below ground; Collect Head of Urs'anah from Urs'anah: Head of Urs'anah; below ground
complete|Aggressive Encroachment|qid=92473|map=Zephras Isle|mapid=2521|x=41.4|y=26.4|note=Collect 6 Scrawny Ursera Claw from Scrawny Ursera
turnin|Aggressive Encroachment|qid=92473|npc=Valreaa Valewind|map=Zephras Isle|mapid=2521|x=42.3|y=25.1|note=Back east out of the den to the grove.
turnin|Foul Matriarch|qid=92470|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|The Next Step|qid=92472|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|The Adventurer|qid=96638|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=42.4|y=23.8
accept|Al'Aketh Thugs|qid=92544|npc=Hanaa Nightwind|map=Zephras Isle|mapid=2521|x=38.2|y=30.3|note=Hanaa Nightwind camps south-west of the grove, south of the Ursera den, on the way south to Shen'dar. The Al'Aketh thugs hold the camp south-west of her; Malduko Cloudcrush stands in its middle. Careful: Malduko Cloudcrush casts shocks; drag him clear of the other cultists before fighting so they don't join in.
complete|Al'Aketh Thugs|qid=92544|map=Zephras Isle|mapid=2521|x=38.1|y=30.8|note=Kill 6 Al'Aketh Brute; Kill 4 Al'Aketh Neophyte; Kill Malduko Cloudcrush
turnin|Al'Aketh Thugs|qid=92544|npc=Hanaa Nightwind|map=Zephras Isle|mapid=2521|x=38.2|y=30.3
turnin|The Next Step|qid=92472|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5|note=Follow the road south to Shen'dar Village. Raan Wildwind camps by the fire west of the village; Constable Aonda and Rathiril Sunlance stand in its middle.
accept|Welcome to Shen'dar Village|qid=93461|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|The High Order|qid=92596|npc=Rathiril Sunlance|map=Zephras Isle|mapid=2521|x=45|y=46.3
complete|The High Order|qid=92596|map=Zephras Isle|mapid=2521|x=45|y=46.3|note=Talk to Rathiril Sunlance
turnin|The High Order|qid=92596|npc=Rathiril Sunlance|map=Zephras Isle|mapid=2521|x=45|y=46.3
accept|A Magical Affront|qid=94413|npc=Rathiril Sunlance|map=Zephras Isle|mapid=2521|x=45|y=46.3
complete|Welcome to Shen'dar Village|qid=93461|map=Zephras Isle|mapid=2521|x=45|y=46.3|note=Talk to Rathiril Sunlance; Talk to Coriella Calmbreeze
turnin|The Adventurer|qid=96638|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7
accept|The Great Outdoors|qid=96101|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=With a profession learned, Raan Wildwind also offers its Camping 101, which its trainer in Shen'dar Village takes on the village round. The Strange Hermit has his own for engineers.
complete|The Great Outdoors|qid=96101|map=Zephras Isle|mapid=2521|x=41.7|y=44.8|note=Sit near the campfire (Optional); Gain the Boosted Rest buff: /sit by Raan Wildwind's campfire until you get Boosted Rest
turnin|The Great Outdoors|qid=96101|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7
accept|Camping 101: Cooking|qid=96646|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7
accept|Camping 101: Alchemy|qid=97963|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Nyassa Swiftdraught takes it once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Nyassa Swiftdraught
accept|Camping 101: Blacksmithing|qid=97964|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Aedi Thriceforged takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Aedi Thriceforged
accept|Camping 101: First Aid|qid=97965|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Naleeia Tattermend takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Naleeia Tattermend
accept|Camping 101: Fishing|qid=97967|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Fenn Fairweather takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Fenn Fairweather
accept|Camping 101: Leatherworking|qid=97969|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Indari Sunseam takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Indari Sunseam
accept|Camping 101: Mining|qid=97970|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Messana Crestwind takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Messana Crestwind
accept|Camping 101: Skinning|qid=97971|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Mendalass Tattermend takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Mendalass Tattermend
accept|Camping 101: Tailoring|qid=97973|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Taleen Shimmerthread takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Taleen Shimmerthread
accept|Camping 101: Enchanting|qid=98286|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Nasalanna Windsinger takes it once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Nasalanna Windsinger
accept|Camping 101: Herbalism|qid=97968|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Halassa Fernbreeze takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile. Raan Wildwind: for Halassa Fernbreeze
train|Train at your class trainer|npc=Zerril Softbreeze|map=Zephras Isle|mapid=2521|x=43.8|y=43.9|note=Zerril Softbreeze: Camping 101 asks you to learn it
complete|Camping 101: Cooking|qid=96646|map=Zephras Isle|mapid=2521|x=43.9|y=43.9|note=Zerril Softbreeze
turnin|Camping 101: Cooking|qid=96646|npc=Zerril Softbreeze|map=Zephras Isle|mapid=2521|x=43.8|y=43.9
turnin|Welcome to Shen'dar Village|qid=93461|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|The Criminal Element|qid=92517|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|The Problem With Prideclaws|qid=92515|npc=Indari Sunseam|map=Zephras Isle|mapid=2521|x=44.6|y=44.5
complete|Camping 101: Leatherworking|qid=97969|map=Zephras Isle|mapid=2521|x=44.6|y=44.5|note=Talk to Indari Sunseam
turnin|Camping 101: Leatherworking|qid=97969|npc=Indari Sunseam|map=Zephras Isle|mapid=2521|x=44.6|y=44.5
complete|Camping 101: Mining|qid=97970|map=Zephras Isle|mapid=2521|x=44.7|y=44.5|note=Talk to Messana Crestwind
turnin|Camping 101: Mining|qid=97970|npc=Messana Crestwind|map=Zephras Isle|mapid=2521|x=44.7|y=44.5|note=Messana Crestwind, beside Indari Sunseam
accept|A Little Beauty|qid=93951|npc=Taleen Shimmerthread|map=Zephras Isle|mapid=2521|x=44.8|y=44.2
complete|Camping 101: Tailoring|qid=97973|map=Zephras Isle|mapid=2521|x=44.8|y=44.2|note=Talk to Taleen Shimmerthread
turnin|Camping 101: Tailoring|qid=97973|npc=Taleen Shimmerthread|map=Zephras Isle|mapid=2521|x=44.8|y=44.2
complete|Camping 101: Blacksmithing|qid=97964|map=Zephras Isle|mapid=2521|x=44.8|y=44.4|note=Talk to Aedi Thriceforged
turnin|Camping 101: Blacksmithing|qid=97964|npc=Aedi Thriceforged|map=Zephras Isle|mapid=2521|x=44.8|y=44.4|note=Aedi Thriceforged, beside Taleen Shimmerthread
accept|Hippogryph Harassment|qid=92516|npc=Teeri Wellwind|map=Zephras Isle|mapid=2521|x=44.4|y=44.9
accept|Pilfered Windstones|qid=93319|npc=Teeri Wellwind|map=Zephras Isle|mapid=2521|x=44.4|y=44.9
accept|Restocking the Larders|qid=92553|npc=Zerril Softbreeze|map=Zephras Isle|mapid=2521|x=43.8|y=43.9
complete|Camping 101: Alchemy|qid=97963|map=Zephras Isle|mapid=2521|x=43.7|y=43.4|note=Talk to Nyassa Swiftdraught
turnin|Camping 101: Alchemy|qid=97963|npc=Nyassa Swiftdraught|map=Zephras Isle|mapid=2521|x=43.7|y=43.4|note=Nyassa Swiftdraught, west of Zerril Softbreeze
complete|Camping 101: Skinning|qid=97971|map=Zephras Isle|mapid=2521|x=43.2|y=43.5|note=Talk to Mendalass Tattermend
turnin|Camping 101: Skinning|qid=97971|npc=Mendalass Tattermend|map=Zephras Isle|mapid=2521|x=43.2|y=43.5
complete|Camping 101: Enchanting|qid=98286|map=Zephras Isle|mapid=2521|x=43.2|y=43.2|note=Talk to Nasalanna Windsinger
turnin|Camping 101: Enchanting|qid=98286|npc=Nasalanna Windsinger|map=Zephras Isle|mapid=2521|x=43.2|y=43.2
complete|Camping 101: First Aid|qid=97965|map=Zephras Isle|mapid=2521|x=43.1|y=46.3|note=Talk to Naleeia Tattermend
turnin|Camping 101: First Aid|qid=97965|npc=Naleeia Tattermend|map=Zephras Isle|mapid=2521|x=43.1|y=46.3|note=Naleeia Tattermend, at the south side of the village
complete|Camping 101: Fishing|qid=97967|map=Zephras Isle|mapid=2521|x=44.9|y=48.4|note=Talk to Fenn Fairweather
turnin|Camping 101: Fishing|qid=97967|npc=Fenn Fairweather|map=Zephras Isle|mapid=2521|x=44.9|y=48.4|note=Fenn Fairweather, on the south edge of the village
complete|Camping 101: Herbalism|qid=97968|map=Zephras Isle|mapid=2521|x=43|y=43.5|note=Talk to Halassa Fernbreeze
turnin|Camping 101: Herbalism|qid=97968|npc=Halassa Fernbreeze|map=Zephras Isle|mapid=2521|x=43|y=43.5|note=Halassa Fernbreeze, in the village
complete|Restocking the Larders|qid=92553|map=Zephras Isle|mapid=2521|x=42.1|y=39.4|note=Prideclaws and Galestriders roam the grasslands around the village. Galestriders drop both the eggs and the meat: most players get the eggs from the ones just west of the village. Collect 3 Small Egg from Hippogryph Protector; Collect 8 Strider Meat from Galestrider
complete|The Problem With Prideclaws|qid=92515|map=Zephras Isle|mapid=2521|x=41.4|y=42.4|note=Collect 10 Prideclaw Pelt from Prideclaw
accept|WANTED: Vulgara the Insatiable|qid=93318|npc=Bounty Available: Vulgara the Insatiable!|map=Zephras Isle|mapid=2521|x=43.3|y=45.9|why=Starts at an object: Bounty Available: Vulgara the Insatiable!|note=The bounty board
turnin|Restocking the Larders|qid=92553|npc=Zerril Softbreeze|map=Zephras Isle|mapid=2521|x=43.8|y=43.9
turnin|The Problem With Prideclaws|qid=92515|npc=Indari Sunseam|map=Zephras Isle|mapid=2521|x=44.6|y=44.5
complete|The Criminal Element|qid=92517|map=Zephras Isle|mapid=2521|x=46.8|y=40.6|note=The Highlands Bandits camp north-east of the village. "Badwind" Bennic waits at the far north end of their camp. Careful: the bandits stand in close groups and players often died in this camp: pull them one at a time from the edge. Kill 10 Highlands Bandit: Highlands Bandits; Kill "Badwind" Bennic: "Badwind" Bennic, below ground
complete|Pilfered Windstones|qid=93319|map=Zephras Isle|mapid=2521|x=46.8|y=40.6|note=Collect 10 Pilfered Windstone from Highlands Bandit
turnin|The Criminal Element|qid=92517|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Infiltrating the Cult|qid=93036|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
turnin|Infiltrating the Cult|qid=93036|npc=Sania Silverstream|map=Zephras Isle|mapid=2521|x=44.8|y=45.4
accept|Falaath Village|qid=92529|npc=Sania Silverstream|map=Zephras Isle|mapid=2521|x=44.8|y=45.4
turnin|Pilfered Windstones|qid=93319|npc=Teeri Wellwind|map=Zephras Isle|mapid=2521|x=44.4|y=44.9
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=44.9|y=45.1|class=WARRIOR,HUNTER,ROGUE,MAGE,DRUID
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=68.3|note=Beldruk Doombrow in Ironforge; Shen'dar Village has no paladin trainer|class=PALADIN
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.6|y=66.4|note=Lariia in Teldrassil; Shen'dar Village has no priest trainer|class=PRIEST
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Eldrun Stormbreaker in Ironforge; Shen'dar Village has no shaman trainer|class=SHAMAN
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Briarthorn in Ironforge; Shen'dar Village has no warlock trainer|class=WARLOCK
turnin|Falaath Village|qid=92529|npc=Missionary Jasaan|map=Zephras Isle|mapid=2521|x=46.8|y=56.2|note=Missionary Jasaan waits at the entrance to Falaath Village, south of Shen'dar. The Mark of Akir lets you walk in among the faithful.
accept|Among the Faithful|qid=92528|npc=Missionary Jasaan|map=Zephras Isle|mapid=2521|x=46.8|y=56.2
complete|Among the Faithful|qid=92528|map=Zephras Isle|mapid=2521|x=48.8|y=53.9|note=Wardrobe: Search the wardrobe
complete|WANTED: Vulgara the Insatiable|qid=93318|map=Zephras Isle|mapid=2521|x=42.7|y=52.8|note=Vulgara the Insatiable lurks in the hills south-west of the village, on the way back. Vulgara the Insatiable is elite: grouping up is advised. Collect Vulgara's Head from Vulgara the Insatiable
turnin|Among the Faithful|qid=92528|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Havoc in the Highlands|qid=92550|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|The Western Watch|qid=93926|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Stolen Supplies|qid=92551|npc=Danarii Bellowveil|map=Zephras Isle|mapid=2521|x=45.1|y=45.2
complete|Havoc in the Highlands|qid=92550|map=Zephras Isle|mapid=2521|x=47.9|y=53.6|note=Back in Falaath Village: Stormcallers and Living Lightning fill the village, the Stormcallers carry the stolen supplies, and Commander Cyclas stands at its south end. Kill 4 Living Lightning; Kill 6 Al'Aketh Stormcaller; Collect Commander Cyclas's Head from Commander Cyclas
complete|Stolen Supplies|qid=92551|map=Zephras Isle|mapid=2521|x=48.1|y=54.5|note=Collect 10 Stolen Shen'dar Supplies from Supply Cache
complete|The Western Watch|qid=93926|map=Zephras Isle|mapid=2521|x=42.3|y=62.1|note=Peacekeeper Vaaniel holds the western watch, south-west of Falaath. Skypriest Aanders and the fallen guards lie just south of her. Talk to Peacekeeper Vaaniel
turnin|The Western Watch|qid=93926|npc=Peacekeeper Vaaniel|map=Zephras Isle|mapid=2521|x=42.3|y=62.1
accept|A Last Request|qid=93927|npc=Peacekeeper Vaaniel|map=Zephras Isle|mapid=2521|x=42.3|y=62.1
complete|A Last Request|qid=93927|map=Zephras Isle|mapid=2521|x=42.4|y=62.1|note=Collect Bloody Note: The Bloody Note; Kill Skypriest Aanders; Collect Raani's Lucky Feather from Raani Windgazer; Collect Shadowsong Family Signet from Arvensus Shadowsong
complete|Hippogryph Harassment|qid=92516|map=Zephras Isle|mapid=2521|x=40.8|y=59.1|note=Head north-west to the hippogryph nests on the western cliffs. Hippogryph Down lies around the nests; the Matriarch patrols among them. The Novice Seers practise in the clearing west of Shen'dar, on the way back to the village. Kill 8 Hippogryph Youth; Kill 6 Hippogryph Protector; Kill Hippogryph Matriarch
complete|A Little Beauty|qid=93951|map=Zephras Isle|mapid=2521|x=37.6|y=58.2|note=Collect 8 Hippogryph Down
complete|A Magical Affront|qid=94413|map=Zephras Isle|mapid=2521|x=37.3|y=50.5|note=Kill 6 Windshaper Novice Seer
turnin|Hippogryph Harassment|qid=92516|npc=Teeri Wellwind|map=Zephras Isle|mapid=2521|x=44.4|y=44.9
turnin|A Little Beauty|qid=93951|npc=Taleen Shimmerthread|map=Zephras Isle|mapid=2521|x=44.8|y=44.2
turnin|Stolen Supplies|qid=92551|npc=Danarii Bellowveil|map=Zephras Isle|mapid=2521|x=45.1|y=45.2
turnin|Havoc in the Highlands|qid=92550|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
turnin|A Last Request|qid=93927|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|To Valanaar|qid=92701|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Deliver the Signet|qid=93948|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
turnin|A Magical Affront|qid=94413|npc=Rathiril Sunlance|map=Zephras Isle|mapid=2521|x=45|y=46.3
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=45|y=45.8
turnin|WANTED: Vulgara the Insatiable|qid=93318|npc=Danarii Bellowveil|map=Zephras Isle|mapid=2521|x=45.1|y=45.2
accept|Al'Aketh Assassins|qid=98512|npc=Fendaal Windstone|map=Zephras Isle|mapid=2521|x=56.7|y=61|note=On the road south-east to Valanaar, Fendaal Windstone watches the Al'Aketh Assassins just north of him. Careful: the Al'Aketh Assassins (9-10) stand close together: pull them one at a time.
complete|Al'Aketh Assassins|qid=98512|map=Zephras Isle|mapid=2521|x=57|y=60.8|note=Kill 10 Al'Aketh Assassin
turnin|Al'Aketh Assassins|qid=98512|npc=Fendaal Windstone|map=Zephras Isle|mapid=2521|x=56.7|y=61
accept|Blood Tithe|qid=92679|npc=Alvarion Windfield|map=Zephras Isle|mapid=2521|x=62.1|y=73.3|note=Speak to Alvarion Windfield by the inn on the west side, then cross town to Lotheluum Starbreeze and Ealaane Nimbuswalker.
complete|Blood Tithe|qid=92679|map=Zephras Isle|mapid=2521|x=62.1|y=73.3|note=Talk to Alvarion Windfield: Listen to Alvarion Windfield's story
accept|Unnerving Silence|qid=94484|npc=Lotheluum Starbreeze|map=Zephras Isle|mapid=2521|x=63.9|y=75.1
accept|Aid For The Refugees|qid=94896|npc=Ealaane Nimbuswalker|map=Zephras Isle|mapid=2521|x=65.9|y=74.4
accept|The Fate of a Loved One|qid=94897|npc=Ealaane Nimbuswalker|map=Zephras Isle|mapid=2521|x=65.9|y=74.4
turnin|Deliver the Signet|qid=93948|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Valennia Stormfist and Talaanis Shadowsong stand at the north end of Valanaar, Elaadrin Evengale and Dondallion Whisperwind at the south end. Talaanis Shadowsong, upstairs
turnin|To Valanaar|qid=92701|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia Stormfist, upstairs
accept|The Supreme Magister|qid=92699|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
accept|Bugged|qid=93949|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
turnin|The Supreme Magister|qid=92699|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
accept|A Grand Adventure|qid=92709|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
complete|A Grand Adventure|qid=92709|map=Zephras Isle|mapid=2521|x=66.6|y=79.9|note=Talk to Elaadrin Evengale
turnin|A Grand Adventure|qid=92709|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
accept|The Missing Scholar|qid=92727|npc=Dondallion Whisperwind|map=Zephras Isle|mapid=2521|x=66.2|y=79.8
accept|Unwelcome Visitors|qid=92741|npc=Iaadaria Bitterwind|map=Zephras Isle|mapid=2521|x=66.2|y=79.5
complete|Bugged|qid=93949|map=Zephras Isle|mapid=2521|x=66.3|y=76.2|note=Skyhoppers swarm the fields west of Valanaar. Kill 8 Skyhopper
turnin|Bugged|qid=93949|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia Stormfist, upstairs
level|10|class=WARRIOR|note=Nyalah Brightfire and Alvarion Windfield stand on Valanaar's west side, beside the inn; Seena Skybreaker and Quel'ana Quickgale train just west of Nyalah Brightfire. Windsong Crawlers line the shore further west, around 51,70.
accept|The Skybreaker Bulwark|qid=94003|npc=Seena Skybreaker|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|note=Seena Skybreaker, beside Nyalah Brightfire: Zaal Stormshield holds the Bulwark at the Shrine of Akir|class=WARRIOR
level|10|class=HUNTER
accept|Taming the Beast|qid=94978|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|note=Quel'ana Quickgale, beside Nyalah Brightfire: the first Taming Rod|class=HUNTER
home|Valanaar|npc=Donaal Downbreeze|map=Zephras Isle|mapid=2521|x=62.1|y=72.6|note=Innkeeper Donaal Downbreeze, by the west gate
accept|Crab Season|qid=93317|npc=Nyalah Brightfire|map=Zephras Isle|mapid=2521|x=60.6|y=72.7|note=Nyalah Brightfire, inside
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|class=WARRIOR,HUNTER,ROGUE,MAGE,DRUID
turnin|The Missing Scholar|qid=92727|npc=Bloodstained Satchel|map=Zephras Isle|mapid=2521|x=53.3|y=72.2|note=The Bloodstained Satchel lies by the path west of Valanaar. The Bloodstained Satchel
accept|The Missing Scholar|qid=92849|npc=Bloodstained Satchel|map=Zephras Isle|mapid=2521|x=53.3|y=72.2|why=Starts at an object: Bloodstained Satchel
complete|The Missing Scholar|qid=92849|map=Zephras Isle|mapid=2521|x=50.6|y=65.4|note=Talk to Fillion Flamebreeze: Below ground; Click Dusty Bedroll
complete|Taming the Beast|qid=94978|map=Zephras Isle|mapid=2521|x=51.6|y=70.6|note=Kill Windsong Crawler: Windsong Crawler, among the crabs: tame one with Quel'ana Quickgale's first Taming Rod while you are there|class=HUNTER
complete|Crab Season|qid=93317|map=Zephras Isle|mapid=2521|x=51.6|y=70.6|note=Collect 6 Windsong Crawler Meat from Windsong Crawler: Underwater
turnin|The Missing Scholar|qid=92849|npc=Fillion Flamebreeze|map=Zephras Isle|mapid=2521|x=52|y=69.5|note=Fillion's camp is north-west of it, and the Shriekling Matriarchs nest just west of the camp.
accept|The Missing Scholar|qid=92850|npc=Fillion Flamebreeze|map=Zephras Isle|mapid=2521|x=52|y=69.5
complete|The Missing Scholar|qid=92850|map=Zephras Isle|mapid=2521|x=51.5|y=67.6|note=Collect Shriekling Matriarch's Head from Shriekling Matriarch: Shriekling Matriarch's Head; below ground
complete|Blood Tithe|qid=92679|map=Zephras Isle|mapid=2521|x=46.7|y=82|note=Aamelia Windfield runs the farm in the south-west lowlands. Talk to Aamelia Windfield
turnin|Blood Tithe|qid=92679|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
accept|Make Yourself Useful|qid=92682|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=81.9
accept|Flutterfly Dust|qid=92683|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=81.9
accept|Ornery Ornery Galestriders|qid=92684|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=81.9
accept|What Is My Purpose?|qid=92698|npc=Malfunctioning Cyclone Construct|map=Zephras Isle|mapid=2521|x=47.9|y=77.9|note=Ripe Stormapples and Hungry Bandits are in the orchard by the farm, Flutterfly Dust in the fields north-east of it, Ornery Galestriders all around. The Malfunctioning Cyclone Construct stands in the field north-east of the farm.
complete|Flutterfly Dust|qid=92683|map=Zephras Isle|mapid=2521|x=48.5|y=78|note=Collect 5 Flutterfly Dust
complete|Ornery Ornery Galestriders|qid=92684|map=Zephras Isle|mapid=2521|x=49.4|y=78.1|note=Collect 7 Lowlands Galestrider Tenderloin from Ornery Galestrider
complete|Make Yourself Useful|qid=92682|map=Zephras Isle|mapid=2521|x=48.3|y=78.6|note=Kill 5 Hungry Bandit; Collect 10 Ripe Stormapple
turnin|Make Yourself Useful|qid=92682|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82|note=Back to Aamelia Windfield at the farmhouse.
turnin|Ornery Ornery Galestriders|qid=92684|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
turnin|Flutterfly Dust|qid=92683|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
accept|The Hills Have Eyes|qid=92685|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
turnin|What Is My Purpose?|qid=92698|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
complete|The Hills Have Eyes|qid=92685|map=Zephras Isle|mapid=2521|x=46.7|y=81.8|note=The Bandit Highwaymen hold the hills north of the farm. Collect 7 Blood-Stained Bandit Mask from Bandit Highwayman
turnin|The Hills Have Eyes|qid=92685|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82|note=Aamelia Windfield, at the farmhouse
accept|Standing Our Ground|qid=92693|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
complete|Standing Our Ground|qid=92693|map=Zephras Isle|mapid=2521|x=46.7|y=81.9|note=Talk to Aamelia Windfield: Tell Aamelia Windfield you're ready; Kill Ferauu the Bludgeon
turnin|Standing Our Ground|qid=92693|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=47.3|y=79.9
accept|Deliver the News|qid=92703|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=47.3|y=79.9
turnin|Deliver the News|qid=92703|npc=Alvarion Windfield|map=Zephras Isle|mapid=2521|x=62.1|y=73.3
turnin|Crab Season|qid=93317|npc=Nyalah Brightfire|map=Zephras Isle|mapid=2521|x=60.6|y=72.7|note=Nyalah Brightfire, inside
accept|The Great Ursera Spirit|qid=94006|npc=Lotheluum Starbreeze|map=Zephras Isle|mapid=2521|x=63.9|y=75.1|note=Lotheluum Starbreeze, between the west gate and Valennia's house: The Great Ursera Spirit|class=DRUID
turnin|The Missing Scholar|qid=92850|npc=Fillion Flamebreeze|map=Zephras Isle|mapid=2521|x=66.2|y=79.9
accept|Fillion's Mission|qid=99260|npc=Fillion Flamebreeze|map=Zephras Isle|mapid=2521|x=66.2|y=79.9
turnin|Fillion's Mission|qid=99260|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
accept|Catching Wind|qid=92840|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
accept|Speak with Belann|qid=93791|npc=Anathamaas Aetherwind|map=Zephras Isle|mapid=2521|x=65.9|y=80.6|note=Anathamaas Aetherwind, the mage trainer|class=MAGE
turnin|Speak with Belann|qid=93791|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|class=MAGE
accept|Boughs in the Wind|qid=93797|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|class=MAGE
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=63.9|y=75.1
turnin|Taming the Beast|qid=94978|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER|note=Quel'ana Quickgale takes back the first Taming Rod and hands you two more, one at a time: Ornery Galestriders and Vuldren Alphas roam the fields just north of her. Tame each with its rod and bring the rod back to her. Quel'dora Quickgale, beside her, teaches Beast Training.
accept|Taming the Beast|qid=94979|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER
complete|Taming the Beast|qid=94979|map=Zephras Isle|mapid=2521|x=59.9|y=69.8|note=Kill Ornery Galestrider: Tame it with the Taming Rod|class=HUNTER
turnin|Taming the Beast|qid=94979|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER
accept|Taming the Beast|qid=94013|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER
complete|Taming the Beast|qid=94013|map=Zephras Isle|mapid=2521|x=61.6|y=68.8|note=Kill Vuldren Alpha: Tame it with the Taming Rod|class=HUNTER
turnin|Taming the Beast|qid=94013|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|note=Tame Beast|class=HUNTER
accept|Training the Beast|qid=94050|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER
turnin|Training the Beast|qid=94050|npc=Quel'dora Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.5|note=Quel'dora Quickgale: Beast Training|class=HUNTER
complete|Catching Wind|qid=92840|map=Zephras Isle|mapid=2521|x=48.7|y=69.7|note=The Windstone Formations stand on the rise west of Fillion's camp. Click Windstone Formation
complete|Boughs in the Wind|qid=93797|map=Zephras Isle|mapid=2521|x=48.6|y=67.6|note=Collect Wind-Infused Bough: Wind-Infused Bough: by the formations|class=MAGE
turnin|Boughs in the Wind|qid=93797|npc=Belann Windwood|map=Zephras Isle|mapid=2521|x=62.9|y=77.4|note=Belann Windwood: Windbough Wand|class=MAGE
turnin|Catching Wind|qid=92840|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
accept|Avenged Tenfold|qid=92834|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
accept|In Service of Zephras|qid=92860|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
turnin|In Service of Zephras|qid=92860|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia Stormfist, upstairs
accept|Tower Defense|qid=93320|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
turnin|Tower Defense|qid=93320|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1|note=Yorana Windyreed holds the watchtower north of Valanaar. The Al'Aketh camp is just west of the tower, its healers around 65,68 and 65,65; Commander Belguilos stands at its north end. The Al'Aketh there drop Windstone Charms.
accept|Disrupting Logistics|qid=92642|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
accept|Breaking the Breaker|qid=92645|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
complete|Avenged Tenfold|qid=92834|map=Zephras Isle|mapid=2521|x=67.9|y=65.1|note=Collect 10 Al'Aketh Windstone Charm from Al'Aketh Pillager
complete|Breaking the Breaker|qid=92645|map=Zephras Isle|mapid=2521|x=65.6|y=65.6|note=Kill Commander Belguilos
complete|Disrupting Logistics|qid=92642|map=Zephras Isle|mapid=2521|x=65.4|y=68.4|note=Kill 4 Al'Aketh Healer; Kill 8 Al'Aketh Brawler
turnin|Disrupting Logistics|qid=92642|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
turnin|Breaking the Breaker|qid=92645|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
accept|Return to Valanaar|qid=92880|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
turnin|The Great Ursera Spirit|qid=94006|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.9|y=61.8|class=DRUID|note=Urs'endris waits by the falls just north of the watchtower. Ur'endra prowls the Shen'dar Highlands south-west of the dead cultist, where you go after Valanaar.
accept|Strength and Mercy|qid=94638|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.9|y=61.8|class=DRUID
turnin|Avenged Tenfold|qid=92834|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
turnin|Return to Valanaar|qid=92880|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia Stormfist, upstairs
accept|The High Elder's Request|qid=92881|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
turnin|The High Elder's Request|qid=92881|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talaanis Shadowsong, upstairs
accept|The Turncoat|qid=92643|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
complete|The Turncoat|qid=92643|map=Zephras Isle|mapid=2521|x=56|y=58.8|note=North-west of Valanaar along the road, past Fendaal Windstone: the dead cultist lies just north of him. Find the secluded house in Shen'dar Highlands; Dead Cultist: Search the dead cultist
turnin|The Turncoat|qid=92643|npc=Dead Cultist|map=Zephras Isle|mapid=2521|x=56|y=58.8|note=Inside
accept|Unfortunate News|qid=92644|npc=Dead Cultist|map=Zephras Isle|mapid=2521|x=56|y=58.8
complete|Strength and Mercy|qid=94638|map=Zephras Isle|mapid=2521|x=54.5|y=63.8|note=Kill Ur'endra: Ur'endra, in the highlands south-west of the cultist|class=DRUID
turnin|Unfortunate News|qid=92644|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talaanis Shadowsong, upstairs
accept|The Cult's True Plans|qid=94568|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
complete|The Cult's True Plans|qid=94568|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talaanis Shadowsong
turnin|The Cult's True Plans|qid=94568|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
accept|Desperate Times|qid=92640|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
complete|Desperate Times|qid=92640|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia asks you to hear out both leaders: Elaadrin Evengale of the Alliance and Ayessa Dawnsinger of the Horde. Ayessa Dawnsinger's name shows red to you, but she talks to you all the same, and the quest needs both. Talk to Valennia Stormfist: Upstairs; Talk to Ayessa Dawnsinger; Talk to Elaadrin Evengale
turnin|Desperate Times|qid=92640|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
accept|Prepare for Battle|qid=93065|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=63.9|y=75.1|class=WARRIOR,HUNTER,ROGUE,MAGE,DRUID
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=68.3|note=Beldruk Doombrow in Ironforge; Valanaar has no paladin trainer|class=PALADIN
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.6|y=66.4|note=Theodrus Frostbeard in Ironforge; Valanaar has no priest trainer|class=PRIEST
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Eldrun Stormbreaker in Ironforge; Valanaar has no shaman trainer|class=SHAMAN
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.6|y=66.2|note=Briarthorn in Ironforge; Valanaar has no warlock trainer|class=WARLOCK
complete|Prepare for Battle|qid=93065|map=Zephras Isle|mapid=2521|x=61.2|y=71|note=Talk to Valennia Stormfist: Meet Valennia Stormfist at the gate
turnin|Prepare for Battle|qid=93065|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=61.1|y=71
accept|Making Our Move|qid=92947|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=61.1|y=71
turnin|Strength and Mercy|qid=94638|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.7|y=61.6|note=Urs'endris, by the falls north-east of Valanaar, on the way north: Bear Form|class=DRUID
turnin|Unnerving Silence|qid=94484|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1|note=Head north into Shadowgale Forest. Elegael Thornpaw camps in its east.
accept|Tears of the Lady|qid=94485|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|Feathers for Binding|qid=94486|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|Unwanted and Unworthy|qid=94487|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
complete|Tears of the Lady|qid=94485|map=Zephras Isle|mapid=2521|x=61.8|y=38.8|note=Al'Aketh Stormchasers and Footsoldiers camp just north of Elegael Thornpaw and drop the heirloom; the Shrieklings west of her drop the feathers and talons; the Lady's Tear Moss grows along the stream west of her. Collect 8 Lady's Tear Moss
complete|Unwanted and Unworthy|qid=94487|map=Zephras Isle|mapid=2521|x=62|y=39|note=Collect 10 Bloody Heirloom from Al'Aketh Footsoldier
complete|Unwelcome Visitors|qid=92741|map=Zephras Isle|mapid=2521|x=60.9|y=39.2|note=Collect 8 Shriekling Talons from Shadowgale Shriekling
complete|Feathers for Binding|qid=94486|map=Zephras Isle|mapid=2521|x=60.9|y=39.2|note=Collect 20 Pristine Shriekling Feather from Shadowgale Shriekling
turnin|Tears of the Lady|qid=94485|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
turnin|Unwanted and Unworthy|qid=94487|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
turnin|Feathers for Binding|qid=94486|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|The Ties That Bind|qid=94488|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|The Wounds of Betrayal|qid=94489|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|Mercy Falls on Deaf Ears|qid=93165|npc=Vayn Moongaze|map=Zephras Isle|mapid=2521|x=63.6|y=36.2|note=Vayn Moongaze, Jorel Windsinger and Naaleos Leafwhisper are north-east of Elegael Thornpaw; Commander Haalien stands east of them. Haalien also drops a Ripped Missive. For The Wounds of Betrayal, enter the Nightfang Den, heal 7 injured druids and find Jorel Windsinger.
accept|Ripped Missive|qid=94490
complete|The Ties That Bind|qid=94488|map=Zephras Isle|mapid=2521|x=65.5|y=36.3|note=Collect Commander Haalien's Severed Head from Commander Haalien
complete|The Wounds of Betrayal|qid=94489|map=Zephras Isle|mapid=2521|x=65|y=35|note=Kill Naaleos Leafwhisper: Below ground; Talk to Jorel Windsinger: Below ground
complete|Mercy Falls on Deaf Ears|qid=93165|map=Zephras Isle|mapid=2521|x=63.7|y=37.1|note=Collect 5 Al'Aketh Cultist's Ear from Al'Aketh Preacher: Al'Aketh Cultist's Ear: the Stormchasers and Footsoldiers around Vayn Moongaze's camp
turnin|Mercy Falls on Deaf Ears|qid=93165|npc=Vayn Moongaze|map=Zephras Isle|mapid=2521|x=63.6|y=36.2
turnin|The Ties That Bind|qid=94488|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
turnin|The Wounds of Betrayal|qid=94489|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
turnin|Ripped Missive|qid=94490|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|The Fate of the Den|qid=94491|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|The Strange Hermit|qid=93159|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=The Strange Hermit lives west of Elegael Thornpaw. The Zephyrseed Cones lie in the woods between his hut and Elegael Thornpaw.
complete|The Strange Hermit|qid=93159|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=Talk to Strange Hermit
turnin|The Strange Hermit|qid=93159|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
accept|The Forest's Bounty|qid=93160|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
accept|Free the Hollows|qid=93172|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
accept|Camping 101: Engineering|qid=98285|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=The Strange Hermit has a Camping 101 for engineers too, and takes it back once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile.
complete|The Forest's Bounty|qid=93160|map=Zephras Isle|mapid=2521|x=55.6|y=39.2|note=North of the cones: the Wind Hollows drift around the refugees' camp, the Abandoned Belongings lie between the tents, and Resaan Nimbuswalker lies at its north end. Collect 8 Zephyrseed from Zephyrseed Cone
complete|Free the Hollows|qid=93172|map=Zephras Isle|mapid=2521|x=57.3|y=35.5|note=Kill 10 Wind Hollow
complete|Aid For The Refugees|qid=94896|map=Zephras Isle|mapid=2521|x=56.8|y=34|note=Collect 8 Abandoned Belongings
complete|The Fate of a Loved One|qid=94897|map=Zephras Isle|mapid=2521|x=57|y=29.4|note=Collect Resaan's Heirloom from Resaan Nimbuswalker
turnin|The Forest's Bounty|qid=93160|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
turnin|Free the Hollows|qid=93172|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
complete|Camping 101: Engineering|qid=98285|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=Raise your engineering skill to 20: talk to the Strange Hermit
turnin|Camping 101: Engineering|qid=98285|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=Strange Hermit: Camping 101: Engineering
complete|The Skybreaker Bulwark|qid=94003|map=Zephras Isle|mapid=2521|x=56.6|y=50.3|note=Fight north to the Shrine of Akir. Guardians, Spiritcallers and Blademasters hold the approach; Hyusaa Quickbreeze waits at the shrine's door, Valennia Stormfist inside the inner sanctum. Collect Skybreaker Bulwark from Zaal Stormshield: Skybreaker Bulwark: Zaal Stormshield holds it, west of the shrine's approach; defeat him for it on the way in|class=WARRIOR
complete|Making Our Move|qid=92947|map=Zephras Isle|mapid=2521|x=64|y=52.1|note=Kill 7 Al'Aketh Guardian; Kill 7 Al'Aketh Spiritcaller; Kill 7 Al'Aketh Blademaster; Talk to Hyusaa Quickbreeze
turnin|Making Our Move|qid=92947|npc=Hyusaa Quickbreeze|map=Zephras Isle|mapid=2521|x=63.7|y=50.5
accept|The Inner Sanctum|qid=93958|npc=Hyusaa Quickbreeze|map=Zephras Isle|mapid=2521|x=63.7|y=50.5
turnin|The Inner Sanctum|qid=93958|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=65.2|y=50.3|note=Valennia Stormfist, in the sanctum; upstairs
accept|Confront Lorthuna|qid=93835|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=65.2|y=50.3
goto|Portal to Rohashi Spires|map=Zephras Isle|mapid=2521|x=65.6|y=50.3|radius=30
goto|High Priestess Lorthuna|map=Zephras Isle|mapid=2521|x=74.9|y=53|radius=30|note=Lorthuna waits up on the Rohashi Spires, east of the shrine: take the Portal to Rohashi Spires in the inner sanctum, beside Valennia, and cross the heights east to Elaadrin Evengale. When she falls, the Portal to Valanaar beside her takes you back to town.
complete|Confront Lorthuna|qid=93835|map=Zephras Isle|mapid=2521|x=74.3|y=53.7|note=Confront Lorthuna
turnin|Confront Lorthuna|qid=93835|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9|note=The Portal to Valanaar sets you down beside Elaadrin Evengale at the south end of the town. Talaanis Shadowsong is at the north end, Ealaane Nimbuswalker a few steps north-west of her.
accept|The Fate of Zephras|qid=94369|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9
turnin|Unwelcome Visitors|qid=92741|npc=Iaadaria Bitterwind|map=Zephras Isle|mapid=2521|x=66.2|y=79.5
complete|The Fate of Zephras|qid=94369|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talk to Talaanis Shadowsong
turnin|The Fate of Zephras|qid=94369|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Upstairs
accept|What Comes Next|qid=93089|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
turnin|Aid For The Refugees|qid=94896|npc=Ealaane Nimbuswalker|map=Zephras Isle|mapid=2521|x=65.9|y=74.4
turnin|The Fate of a Loved One|qid=94897|npc=Ealaane Nimbuswalker|map=Zephras Isle|mapid=2521|x=65.9|y=74.4
turnin|The Fate of the Den|qid=94491|npc=Lotheluum Starbreeze|map=Zephras Isle|mapid=2521|x=63.9|y=75.1
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=63.9|y=75.1
turnin|The Skybreaker Bulwark|qid=94003|npc=Seena Skybreaker|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|note=Seena Skybreaker: Defensive Stance|class=WARRIOR
turnin|What Comes Next|qid=93089|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9|note=Elaadrin Evengale sends you on to Dalaran. Take the skycutter from the dock tower just south of Valanaar: it lands by the Kirin Tor camp west of Dalaran, beside Denaaris Stargale and the Skyborne Portal.
accept|The Magical City of Dalaran|qid=94946|npc=Elaadrin Evengale|map=Zephras Isle|mapid=2521|x=66.5|y=79.9|note=Elaadrin Evengale: Denaaris Stargale waits by the Skyborne portal
goto|Leave Zephras Isle to Alterac Mountains|map=Zephras Isle|mapid=2521|x=65.8|y=83.6|radius=30
turnin|The Magical City of Dalaran|qid=94946|npc=Denaaris Stargale|map=Alterac Mountains|mapid=1416|x=12.3|y=56.3|note=Denaaris Stargale stands beside the Skyborne Portal, where the skycutter lands by the Kirin Tor camp west of Dalaran. The portal takes you to Stormwind. Denaaris Stargale, inside
accept|Child of Nature|qid=94912|npc=Alfina Nightgaze|map=Alterac Mountains|mapid=1416|x=11.7|y=56.7|note=Alfina Nightgaze, beside Denaaris Stargale: for Sheldras Moontree in Stormwind|class=DRUID
accept|Welcome to Azeroth|qid=94947|npc=Denaaris Stargale|map=Alterac Mountains|mapid=1416|x=12.2|y=56.3
complete|Welcome to Azeroth|qid=94947|map=Alterac Mountains|mapid=1416|x=12|y=56.2|era=1|note=Click Skyborne Portal to Stormwind: Skyborne Portal to Stormwind, inside
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30
note|Get the flight path at Stormwind|npc=Dungar Longdrink|map=Stormwind|mapid=1453|x=71.2|y=72.2
turnin|Welcome to Azeroth|qid=94947|npc=Highlord Bolvar Fordragon|map=Stormwind|mapid=1453|x=79.5|y=39.1|note=Bolvar Fordragon stands in the throne room of Stormwind Keep, at the north end of the city. Then leave by the main gate for Westfall.
accept|Journey to Sentinel Hill|qid=98021|npc=Highlord Bolvar Fordragon|map=Stormwind|mapid=1453|x=79.5|y=39.1|note=For Gryan Stoutmantle at Sentinel Hill
accept|Humble Beginnings|qid=399|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=Baros Alexston stands in Cathedral Square, on the way from the Keep to the main gate: his compass is in his old house in Westfall, on the way.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=67.3|y=36.3|class=WARRIOR,HUNTER,ROGUE,MAGE|note=Level 14 spells while you're in Stormwind: warriors and rogues train in Old Town, hunters in the Dwarven District, mages in the Wizard's Sanctum of the Mage Quarter. Druids train with Sheldras Moontree below.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=WARRIOR|note=While you're here: learn Two-Handed Swords from Woo Ping (Trade District, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=HUNTER|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=ROGUE|note=While you're here: learn Swords from Woo Ping (Trade District, 10 silver); a sword in the main hand levels a Rogue steadily.
goto|Sheldras Moontree|map=Stormwind|mapid=1453|x=20.9|y=55.5|era=1|radius=30|class=DRUID
turnin|Child of Nature|qid=94912|npc=Sheldras Moontree|map=Stormwind|mapid=1453|x=35.8|y=67.3|class=DRUID|note=Sheldras Moontree, Stormwind's druid trainer, teaches you Teleport: Moonglade. Dendrite Starblaze's welcome waits for your Cat Form trip at the end of Darkshore.
accept|Moonglade|qid=94914|npc=Sheldras Moontree|map=Stormwind|mapid=1453|x=35.8|y=67.3|class=DRUID
train|Train at your class trainer|map=Stormwind|mapid=1453|x=35.9|y=67.6|class=DRUID|note=Level 14 spells while you're with Sheldras Moontree.
goto|Jennea Cannon|map=Stormwind|mapid=1453|x=38.6|y=79.3|era=1|radius=30|class=MAGE
accept|Mirror Lake|qid=1861|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.4|y=85.9|class=MAGE|note=Jennea Cannon stands in the Wizard's Sanctum, the tower of the Mage Quarter; she gives you a flask for the Mirror Lake waterfall.
complete|Mirror Lake|qid=1861|map=Elwynn Forest|mapid=1429|x=28.6|y=61.4|era=1|note=The Mirror Lake waterfall is south-west of Stormwind's main gate, on the way west to Westfall. Use Jennea's Flask; Collect Mirror Lake Water Sample from Mirror Lake Waterwall|class=MAGE
goto|The Jansen Stead|map=Westfall|mapid=1436|x=59.9|y=19.4|era=1|radius=30
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_02_WESTFALL|title=Westfall|bracket=10-20|faction=Alliance|levels=11-18|zone=Westfall|confidence=external|source=polestar|next=AP_ALLIANCE_03_DARKSHORE
accept|A Fishy Peril|qid=40|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2|race=Dwarf,Gnome|note=On the road from Stormwind to Westfall, Goldshire is the first stop: Remy "Two Times" stands outside the inn, Marshal Dughan beside him. Remy "Two Times"'s A Fishy Peril goes straight to Dughan, who then gives Further Concerns; his Report to Gryan Stoutmantle goes with you to Westfall.
turnin|A Fishy Peril|qid=40|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42|y=66|race=Dwarf,Gnome
accept|Further Concerns|qid=35|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42|y=66|race=Dwarf,Gnome
accept|Report to Gryan Stoutmantle|qid=109|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42|y=66|note=Marshal Dughan: for Gryan Stoutmantle at Sentinel Hill|race=Dwarf,Gnome
accept|Stolen Enchanting Supplies|qid=91725|npc=Blixie Fitzwink|map=Elwynn Forest|mapid=1429|x=63.1|y=72.7|race=Dwarf,Gnome|note=East along the road past Crystal Lake: Hamish Bergwort and Blixie Fitzwink stand at the foot of the tower.
turnin|Further Concerns|qid=35|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=73.8|y=72.2|race=Dwarf,Gnome|note=Guard Thomas guards the bridge on the road east; Ormin Pelford stands just across it. His tools and Thomas's Prowlers and bears are south of the bridge, on the way back.
accept|Find the Lost Guards|qid=37|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=73.8|y=72.2|race=Dwarf,Gnome
accept|Protect the Frontier|qid=52|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=73.8|y=72.2|race=Dwarf,Gnome
accept|Downstream|qid=91733|npc=Ormin Pelford|map=Elwynn Forest|mapid=1429|x=76.4|y=71.9|race=Dwarf,Gnome
accept|Red Linen Goods|qid=83|npc=Sara Timberlain|map=Elwynn Forest|mapid=1429|x=79.3|y=68.6|note=The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it. Sara Timberlain, inside|race=Dwarf,Gnome
accept|A Bundle of Trouble|qid=5545|npc=Supervisor Raelen|map=Elwynn Forest|mapid=1429|x=81.2|y=66.2|race=Dwarf,Gnome
complete|A Bundle of Trouble|qid=5545|map=Elwynn Forest|mapid=1429|x=81.5|y=62.6|era=1|note=Collect 8 Bundle of Wood|race=Dwarf,Gnome
turnin|A Bundle of Trouble|qid=5545|npc=Supervisor Raelen|map=Elwynn Forest|mapid=1429|x=81.2|y=66.2|race=Dwarf,Gnome
turnin|Find the Lost Guards|qid=37|npc=A half-eaten body|map=Elwynn Forest|mapid=1429|x=72.6|y=60.6|race=Dwarf,Gnome|note=It lies by the river north-west of the logging camp.
accept|Discover Rolf's Fate|qid=45|npc=A half-eaten body|map=Elwynn Forest|mapid=1429|x=72.6|y=60.6|why=Starts at an object: A half-eaten body|race=Dwarf,Gnome
complete|Red Linen Goods|qid=83|map=Elwynn Forest|mapid=1429|x=72.5|y=56.4|era=1|note=Defias Rogue Wizards camp on the shores of Stone Cairn Lake; they drop the Red Linen Bandanas too. Rolf's corpse lies in the murloc village on the north-east shore. Collect 6 Red Linen Bandana from Defias Rogue Wizard: Red Linen Bandanas|race=Dwarf,Gnome
turnin|Discover Rolf's Fate|qid=45|npc=Rolf's corpse|map=Elwynn Forest|mapid=1429|x=79.7|y=55.4|race=Dwarf,Gnome
accept|Report to Thomas|qid=71|npc=Rolf's corpse|map=Elwynn Forest|mapid=1429|x=79.7|y=55.4|why=Starts at an object: Rolf's corpse|race=Dwarf,Gnome
complete|Stolen Enchanting Supplies|qid=91725|map=Elwynn Forest|mapid=1429|x=68.7|y=51|era=1|note=Riverpaw gnolls camp in the hills west of Stone Cairn Lake; the Stolen Enchanting Supplies lie in their camps. Collect 5 Stolen Enchanting Supplies|race=Dwarf,Gnome
turnin|Stolen Enchanting Supplies|qid=91725|npc=Blixie Fitzwink|map=Elwynn Forest|mapid=1429|x=63.2|y=72.4|race=Dwarf,Gnome|note=Follow the hills south to the tower.
complete|Downstream|qid=91733|map=Elwynn Forest|mapid=1429|x=74.1|y=76.3|era=1|note=East along the road, then into the river south of the bridge: the Waterlogged Saw, Axe and Toolbox lie in it. Prowlers and Young Forest Bears roam its banks. Collect Waterlogged Saw; Collect Waterlogged Toolbox; Collect Waterlogged Axe|race=Dwarf,Gnome
complete|Protect the Frontier|qid=52|map=Elwynn Forest|mapid=1429|x=75.5|y=76.5|era=1|note=Kill 8 Prowler; Kill 5 Young Forest Bear|race=Dwarf,Gnome
complete|Surena Caledon|qid=1688|map=Elwynn Forest|mapid=1429|x=71|y=80.8|era=1|note=Gakin the Darkbinder's The Binding needs Surena's Choker: Surena Caledon (level 9) stands by the farmhouse of the Brackwell Pumpkin Patch, just south of the river. Collect Surena's Choker from Surena Caledon: Surena's Choker: Surena Caledon|race=Gnome|class=WARLOCK
turnin|Downstream|qid=91733|npc=Ormin Pelford|map=Elwynn Forest|mapid=1429|x=76.4|y=71.9|race=Dwarf,Gnome
turnin|Report to Thomas|qid=71|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=74.1|y=72.1|race=Dwarf,Gnome
accept|Deliver Thomas' Report|qid=39|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=74.1|y=72.1|race=Dwarf,Gnome
turnin|Protect the Frontier|qid=52|npc=Guard Thomas|map=Elwynn Forest|mapid=1429|x=74.1|y=72.1|race=Dwarf,Gnome
turnin|Red Linen Goods|qid=83|npc=Sara Timberlain|map=Elwynn Forest|mapid=1429|x=79.3|y=68.6|note=Sara Timberlain, inside|race=Dwarf,Gnome
turnin|Deliver Thomas' Report|qid=39|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42.3|y=66|race=Dwarf,Gnome|note=Follow the road west to Goldshire, on the way to Westfall: Marshal Dughan stands outside the inn.
turnin|Surena Caledon|qid=1688|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.3|race=Gnome|class=WARLOCK|note=Gakin the Darkbinder is in the cellar of the Slaughtered Lamb, in Stormwind's Mage Quarter.
accept|The Binding|qid=1689|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4|race=Gnome|class=WARLOCK
complete|The Binding|qid=1689|map=Stormwind|mapid=1453|x=39.1|y=84.4|note=Use Bloodstone Choker; Kill Summoned Voidwalker: Summoned Voidwalker: use the Bloodstone Choker at the circle|race=Gnome|class=WARLOCK
turnin|The Binding|qid=1689|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Summon Voidwalker|race=Gnome|class=WARLOCK
accept|The Binding|qid=1689|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|race=Gnome|class=WARLOCK|note=Gakin the Darkbinder is in the cellar of the Slaughtered Lamb, in Stormwind's Mage Quarter.
complete|The Binding|qid=1689|map=Stormwind|mapid=1453|x=39.1|y=84.4|note=Use Bloodstone Choker; Kill Summoned Voidwalker: Summoned Voidwalker: use the Bloodstone Choker at the circle|race=Gnome|class=WARLOCK
turnin|The Binding|qid=1689|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Summon Voidwalker|race=Gnome|class=WARLOCK
accept|Report to Gryan Stoutmantle|qid=109|npc=Farmer Furlbrow|map=Westfall|mapid=1436|x=59.8|y=19.4|note=Follow the road from Elwynn into Westfall: the Furlbrows sit by their burned farm, the first one on the road. Pick up oats from any Sack of Oats you pass on the loop: the rest are gathered in the fields here on the way back. Farmer Furlbrow: Humans may have it already from Deputy Rainer in Elwynn|race=Human,NightElf,Skyborne
goto|The Jansen Stead|map=Westfall|mapid=1436|x=59.9|y=19.4|era=1|radius=30|race=Dwarf,Gnome,Skyborne
accept|Westfall Stew|qid=36|npc=Verna Furlbrow|map=Westfall|mapid=1436|x=59.8|y=19.3
accept|Furlbrow's Deed|qid=184|note=Only if you looted a Westfall Deed in Elwynn: right-click it
turnin|Furlbrow's Deed|qid=184|npc=Farmer Furlbrow|map=Westfall|mapid=1436|x=59.8|y=19.4
accept|Poor Old Blanchy|qid=151|npc=Verna Furlbrow|map=Westfall|mapid=1436|x=59.8|y=19.3
accept|The Forgotten Heirloom|qid=64|npc=Farmer Furlbrow|map=Westfall|mapid=1436|x=59.8|y=19.4
turnin|Westfall Stew|qid=36|npc=Salma Saldean|map=Westfall|mapid=1436|x=56.3|y=30.6|note=South along the road, past the fork. Farmer Saldean stands outside, Salma Saldean in the house, Ozwin Ironsprocket in the barn to the west. Young Goretusks and Fleshrippers roam the fields around the farm: start on livers and the stew's meat on the way. Salma Saldean, inside
accept|Goretusk Liver Pie|qid=22|npc=Salma Saldean|map=Westfall|mapid=1436|x=56.3|y=30.6
accept|Westfall Stew|qid=38|npc=Salma Saldean|map=Westfall|mapid=1436|x=56.3|y=30.6
accept|The Killing Fields|qid=9|npc=Farmer Saldean|map=Westfall|mapid=1436|x=56.1|y=31.1
accept|Harvesting the Harvesters|qid=92909|npc=Ozwin Ironsprocket|map=Westfall|mapid=1436|x=51.5|y=32.1
complete|Westfall Stew|qid=38|map=Westfall|mapid=1436|x=50.4|y=29.4|era=1|note=Young Goretusks root in the fields along the road south from Saldean's to Sentinel Hill: take their snouts on the way. Collect 3 Goretusk Snout from Goretusk
turnin|Report to Gryan Stoutmantle|qid=109|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|race=Human|note=Gryan Stoutmantle and Captain Danuvin stand at the top of the stone tower, Quartermaster Lewis inside it, Thor the gryphon master on the south side of the hill with Scout Galiaan beside him. Thor gives you Lewis' note for Osric Strang with a free flight to Stormwind: take it now. In Stormwind, Morgan Pestle's shop is in the Trade District by the gryphons, Osric Strang's shop, Limited Immunity, in Old Town; Baros Alexston stands in Cathedral Square on the way back to Dungar Longdrink, the gryphon master.
accept|The People's Militia|qid=12|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|race=Human
accept|Patrolling Westfall|qid=102|npc=Captain Danuvin|map=Westfall|mapid=1436|x=56.3|y=47.6|race=Human
accept|A Swift Message|qid=6181|npc=Quartermaster Lewis|map=Westfall|mapid=1436|x=56.9|y=47.2|note=Quartermaster Lewis, inside|race=Human
note|Get the flight path at Sentinel Hill|npc=Thor|map=Westfall|mapid=1436|x=56.4|y=52.6|race=Human
accept|Red Leather Bandanas|qid=153|npc=Scout Galiaan|map=Westfall|mapid=1436|x=53.9|y=52.9|note=Scout Galiaan, beside Thor|race=Human
turnin|A Swift Message|qid=6181|npc=Thor|map=Westfall|mapid=1436|x=56.4|y=52.6|race=Human
accept|Continue to Stormwind|qid=6281|npc=Thor|map=Westfall|mapid=1436|x=56.4|y=52.6|note=Thor: the free flight he offers goes to Stormwind|race=Human
fly|Stormwind|race=Human
turnin|Shipment to Stormwind|qid=61|npc=Morgan Pestle|map=Stormwind|mapid=1453|x=63|y=74.5|note=Morgan Pestle, Trade District, by the gryphons|race=Human
turnin|Continue to Stormwind|qid=6281|npc=Osric Strang|map=Stormwind|mapid=1453|x=77|y=61.2|note=Osric Strang, Limited Immunity in Old Town|race=Human
accept|Dungar Longdrink|qid=6261|npc=Osric Strang|map=Stormwind|mapid=1453|x=77|y=61.2|race=Human
accept|A Warrior's Training|qid=1638|npc=Ilsa Corbin|map=Stormwind|mapid=1453|x=80.5|y=59.7|race=Human|class=WARRIOR|note=Ilsa Corbin trains warriors in Old Town, near Osric Strang's shop; the tram from Ironforge arrives in the Dwarven District, north of it. Harry Burlguard and Bartleby stand together by the Pig and Whistle Tavern there. Bartleby fights you for his mug. If Ilsa Corbin doesn't offer A Warrior's Training, go straight to Harry Burlguard: he gives Bartleby the Drunk without it.
turnin|A Warrior's Training|qid=1638|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|race=Human|class=WARRIOR
accept|Bartleby the Drunk|qid=1639|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|race=Human|class=WARRIOR
turnin|Bartleby the Drunk|qid=1639|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|race=Human|class=WARRIOR
accept|Beat Bartleby|qid=1640|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|race=Human|class=WARRIOR
complete|Beat Bartleby|qid=1640|map=Stormwind|mapid=1453|x=76.6|y=52.8|note=Kill Bartleby: Beat Bartleby|race=Human|class=WARRIOR
turnin|Beat Bartleby|qid=1640|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|race=Human|class=WARRIOR
accept|Bartleby's Mug|qid=1665|npc=Bartleby|map=Stormwind|mapid=1453|x=76.6|y=52.8|race=Human|class=WARRIOR
turnin|Bartleby's Mug|qid=1665|npc=Harry Burlguard|map=Stormwind|mapid=1453|x=76.9|y=53.3|note=Harry Burlguard: Defensive Stance|race=Human|class=WARRIOR
accept|Humble Beginnings|qid=399|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=Baros Alexston, Cathedral Square: his compass is in his old house in Westfall|race=Human
train|Train at your class trainer|map=Stormwind|mapid=1453|x=51.2|y=45.9|race=Human|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK|note=While you're in the city: Warriors and Rogues train in Old Town, Paladins and Priests in the Cathedral of Light across Cathedral Square, Mages and Warlocks in the Mage Quarter, Hunters in the Dwarven District.
goto|High Priestess Laurena|map=Stormwind|mapid=1453|x=49.5|y=44.6|radius=30|race=Human|class=PRIEST
turnin|Divine Grace|qid=94774|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=High Priestess Laurena is in the Cathedral of Light, across Cathedral Square from Baros Alexston. Divine Grace|race=Human|class=PRIEST
turnin|Dungar Longdrink|qid=6261|npc=Dungar Longdrink|map=Stormwind|mapid=1453|x=71|y=72.4|note=Dungar Longdrink, the gryphon master|race=Human
accept|Return to Lewis|qid=6285|npc=Dungar Longdrink|map=Stormwind|mapid=1453|x=71|y=72.4|race=Human
note|Get the flight path at Stormwind|npc=Dungar Longdrink|map=Stormwind|mapid=1453|x=71|y=72.4|race=Human
fly|Sentinel Hill|race=Human
turnin|Report to Gryan Stoutmantle|qid=109|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|race=Dwarf,Gnome,NightElf,Skyborne|note=Gryan Stoutmantle and Captain Danuvin stand at the top of the stone tower. Quartermaster Lewis is in the tower, Scout Galiaan on the south side of the hill, next to the inn and Thor the gryphon master.
accept|The People's Militia|qid=12|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5
accept|Patrolling Westfall|qid=102|npc=Captain Danuvin|map=Westfall|mapid=1436|x=56.3|y=47.6
turnin|Return to Lewis|qid=6285|npc=Quartermaster Lewis|map=Westfall|mapid=1436|x=56.9|y=47.2|note=Quartermaster Lewis, inside: back from Stormwind|race=Human
note|Get the flight path at Sentinel Hill|npc=Thor|map=Westfall|mapid=1436|x=56.4|y=52.6
accept|Red Leather Bandanas|qid=153|npc=Scout Galiaan|map=Westfall|mapid=1436|x=53.9|y=52.9
accept|Testing the Wells|qid=92742|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2|note=Alba Fairmoon, beside Scout Galiaan
accept|Murloc Gills|qid=92744|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2
turnin|Journey to Sentinel Hill|qid=98021|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|race=Skyborne
complete|Goretusk Liver Pie|qid=22|map=Westfall|mapid=1436|x=53|y=46.2|era=1|note=Goretusks and Young Goretusks root along every leg of this loop: kill the ones you pass for the pie's livers. Collect 8 Goretusk Liver from Young Goretusk
complete|Westfall Stew|qid=38|map=Westfall|mapid=1436|x=53.7|y=43.9|era=1|note=Fleshrippers circle the fields along this loop: kill the ones you pass for the stew's meat. Collect 3 Stringy Vulture Meat from Young Fleshripper: Stringy Vulture Meat: Fleshrippers
complete|Red Leather Bandanas|qid=153|map=Westfall|mapid=1436|x=51.4|y=46.8|era=1|note=Every Defias on this loop can drop a Red Leather Bandana: the Trappers and Smugglers, and the guards at Furlbrow's Wardrobe. Collect 15 Red Leather Bandana from Defias Trapper: Red Leather Bandanas
complete|The People's Militia|qid=12|map=Westfall|mapid=1436|x=51.6|y=46.6|era=1|note=North-west from Sentinel Hill toward Molsen Farm: Defias Trappers and Smugglers camp in the fields between them. Kill 15 Defias Smuggler; Kill 15 Defias Trapper
complete|Testing the Wells|qid=92742|map=Westfall|mapid=1436|x=46.1|y=38.2|era=1|note=Use Well Water Sample Kit; Collect Molsen Farm Water Sample from Molsen Farm Water Well: Fill the vial at the farm's well
complete|Patrolling Westfall|qid=102|map=Westfall|mapid=1436|x=44.7|y=14.6|era=1|note=North to the hills above Jangolode Mine: Riverpaw Gnolls and Scouts (level 11-13) roam there, east toward the The Jansen Stead. The gnolls further south and west are 13-19: stay in the north hills. Careful: Gnolls that stand close together tend to join a fight as a group. Pulling one at a time is safer. Collect 8 Gnoll Paw from Riverpaw Gnoll: Gnoll Paws
complete|Murloc Gills|qid=92744|map=Westfall|mapid=1436|x=42.5|y=10.5|note=Murloc Coastrunners and Raiders line the north coast from above the mine east toward the The Jansen Stead: work along the beach eastward. They flee at low health: pull one at a time. Collect 7 Longshore Murloc Gill from Murloc Coastrunner: Longshore Murloc Gills
complete|Westfall Stew|qid=38|map=Westfall|mapid=1436|x=42.5|y=10.5|note=Collect 3 Murloc Eye from Murloc Coastrunner
complete|The Forgotten Heirloom|qid=64|map=Westfall|mapid=1436|x=49.4|y=19.1|era=1|note=Furlbrow's Wardrobe stands in the ruined house east of the mine, on the way to the The Jansen Stead. Careful: Two Defias stand guard inside, one of them the level 15 named Benny Blaanco. They are linked, so attacking either one brings both. Collect Furlbrow's Pocket Watch from Furlbrow's Wardrobe: Furlbrow's Wardrobe; inside
complete|Poor Old Blanchy|qid=151|map=Westfall|mapid=1436|x=56.9|y=20.7|era=1|note=Collect 8 Handful of Oats from Sack of Oats: Sacks of Oats in the fields around the farm
complete|Testing the Wells|qid=92742|map=Westfall|mapid=1436|x=56.6|y=18.6|era=1|note=Use Well Water Sample Kit; Collect Jansen Stead Water Sample from Jansen Stead Water Well: Fill the vial at the well
turnin|The Forgotten Heirloom|qid=64|npc=Farmer Furlbrow|map=Westfall|mapid=1436|x=59.8|y=19.4
turnin|Poor Old Blanchy|qid=151|npc=Verna Furlbrow|map=Westfall|mapid=1436|x=59.8|y=19.3
complete|The Killing Fields|qid=9|map=Westfall|mapid=1436|x=53|y=23.1|era=1|note=On the way south from the The Jansen Stead to Saldean's Farm: Harvest Watchers (level 14-15) work the fields west of the road. Stick to them: they are the only mechanicals that count for The Killing Fields, and they drop everything else here too: the isosprings, gyrostabilizers, Okra and sometimes a Precessive Autocognition Assembly. Harvest Golems drop some of the parts but don't count, and the Harvest Reapers (17) are too high. Foe Reaper 4000, a level 20 rare, walks these fields: leave it alone. Kill 20 Harvest Watcher: Harvest Watchers
complete|Harvesting the Harvesters|qid=92909|map=Westfall|mapid=1436|x=53|y=23.1|era=1|note=Collect 14 Golem Isospring from Harvest Watcher; Collect 5 Harvester Gyrostabilizer from Harvest Watcher
complete|Westfall Stew|qid=38|map=Westfall|mapid=1436|x=53|y=23.1|era=1|note=Collect 3 Okra from Harvest Watcher
accept|Harvesting the Harvesters|qid=92910
complete|Goretusk Liver Pie|qid=22|map=Westfall|mapid=1436|x=54.1|y=26.7|era=1|note=Still short of eight? Young Goretusks root in the fields just west of Saldean's Farm. Collect 8 Goretusk Liver from Young Goretusk
complete|Westfall Stew|qid=38|map=Westfall|mapid=1436|x=51.9|y=27.7|era=1|note=Still short of three? Young Fleshrippers circle the fields north-west of Saldean's Farm. Collect 3 Stringy Vulture Meat from Young Fleshripper: Stringy Vulture Meat: Fleshrippers
turnin|Westfall Stew|qid=38|npc=Salma Saldean|map=Westfall|mapid=1436|x=56.3|y=30.6|note=Salma Saldean, inside
turnin|Goretusk Liver Pie|qid=22|npc=Salma Saldean|map=Westfall|mapid=1436|x=56.3|y=30.6
turnin|The Killing Fields|qid=9|npc=Farmer Saldean|map=Westfall|mapid=1436|x=56.1|y=31.1
turnin|Harvesting the Harvesters|qid=92909|npc=Ozwin Ironsprocket|map=Westfall|mapid=1436|x=51.5|y=32.1
turnin|Harvesting the Harvesters|qid=92910|npc=Ozwin Ironsprocket|map=Westfall|mapid=1436|x=51.5|y=32.1
complete|Red Leather Bandanas|qid=153|map=Westfall|mapid=1436|x=48.5|y=45.2|era=1|note=Still short of fifteen? Defias Trappers camp in the fields just west of Sentinel Hill. Collect 15 Red Leather Bandana from Defias Trapper: Red Leather Bandanas
turnin|The People's Militia|qid=12|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5
accept|The Defias Brotherhood|qid=65|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|note=For Wiley the Black in Lakeshire, Redridge
accept|The People's Militia|qid=13|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5
turnin|Patrolling Westfall|qid=102|npc=Captain Danuvin|map=Westfall|mapid=1436|x=56.3|y=47.6
turnin|Red Leather Bandanas|qid=153|npc=Scout Galiaan|map=Westfall|mapid=1436|x=53.9|y=52.9
home|Sentinel Hill|npc=Innkeeper Heather|map=Westfall|mapid=1436|x=52.8|y=53.6
turnin|Testing the Wells|qid=92742|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2
turnin|Murloc Gills|qid=92744|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2
accept|The State of the Mines|qid=92745|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2
complete|The State of the Mines|qid=92745|map=Westfall|mapid=1436|x=44.8|y=23.1|era=1|note=Back north past Molsen Farm to the mine. Careful: pull the four Kobold Diggers from the mouth of Jangolode Mine, one at a time. There is no need to go deeper. Kill 4 Kobold Digger: Kobold Diggers
complete|The State of the Mines|qid=92745|map=Westfall|mapid=1436|x=30.4|y=45.4|era=1|note=South-west to the coast, west of Molsen Farm. Riverpaw Miners work the quarry. Careful: pull the Riverpaw Miners away from the quarry mouth. The Defias stand close together inside the cave. Kill 6 Riverpaw Miner: Riverpaw Miners
complete|The People's Militia|qid=13|map=Westfall|mapid=1436|x=30.4|y=46|era=1|note=Defias Pillagers and Looters hold the farms west of Sentinel Hill, between the coast road and Moonbrook. Alexston's Chest stands in the farmhouse at the Alexston Farmstead, among them: Baros Alexston' compass is inside. Careful: the Pillagers and Looters crowd the Alexston farm and the quarry entrance. Pull one out into the open before fighting it. Kill 15 Defias Pillager; Kill 15 Defias Looter
complete|Humble Beginnings|qid=399|map=Westfall|mapid=1436|x=36.2|y=54.5|era=1|note=Collect A Simple Compass from Alexston's Chest: A Simple Compass, from Alexston's Chest
turnin|The People's Militia|qid=13|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5
turnin|The State of the Mines|qid=92745|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2
fly|Stormwind|note=Thor, on the south side of the hill
goto|High Priestess Laurena|map=Stormwind|mapid=1453|x=49.5|y=44.6|radius=30|race=Human|class=PRIEST
turnin|Divine Grace|qid=94774|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.4|y=44.7|note=High Priestess Laurena is in the Cathedral of Light. Divine Grace|race=Human|class=PRIEST
goto|Duthorian Rall|map=Stormwind|mapid=1453|x=50.5|y=47.5|radius=30|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1641|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|race=Human|class=PALADIN|note=Duthorian Rall and Gazin Tenorm are in the Cathedral of Light; Stephanie Turner stands in the Trade District and asks for ten Linen Cloth (humanoids drop it; the Auction House sells it).
accept|The Tome of Divinity|qid=1642|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|note=Right-click the Tome of Divinity he gives you|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1642|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1643|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1643|npc=Stephanie Turner|map=Stormwind|mapid=1453|x=63.5|y=72|note=Stephanie Turner, Trade District|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1644|npc=Stephanie Turner|map=Stormwind|mapid=1453|x=63.5|y=72|race=Human|class=PALADIN
complete|The Tome of Divinity|qid=1644|map=Stormwind|mapid=1453|x=61.2|y=71.3|note=Collect 10 Linen Cloth from Old Town Thug: Linen Cloth: you have it from Westfall's Defias; if not, the Auction House here in the Trade District (not the level 25 thugs in Old Town)|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1644|npc=Stephanie Turner|map=Stormwind|mapid=1453|x=63.5|y=72|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1780|npc=Stephanie Turner|map=Stormwind|mapid=1453|x=63.5|y=72|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1780|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.6|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1781|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.6|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1781|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1786|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|note=Henze Faulk, by Stone Cairn Lake in Elwynn, on the road to Redridge|race=Human|class=PALADIN
goto|Stormwind's Dwarven District|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30|class=SHAMAN
goto|Tram to Ironforge|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30|class=SHAMAN
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|class=SHAMAN|note=Head to Stormwind. It has no shaman trainer: take the Deeprun Tram from the Dwarven District to Ironforge, train with Eldrun Stormbreaker, then ride the tram back for the boat.
goto|Tram to Ironforge|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID|note=For your Hall of Thanes run: the Deeprun Tram from the Dwarven District to Ironforge.
accept|Important Heirlooms|qid=96403|npc=Thom Filch|map=Ironforge|mapid=1455|x=32.3|y=44.8|note=For your Hall of Thanes run: Thom Filch and Afadra Dunwall stand a few steps apart on the city's west side, west of the High Seat. The hall's door is a short walk further west.
accept|The Restless Dead|qid=96394|npc=Afadra Dunwall|map=Ironforge|mapid=1455|x=33.1|y=47
goto|The Hall of Thanes|map=Ironforge|mapid=1455|x=28.2|y=47.7|radius=30|note=Hall of Thanes is a dungeon for a group of five at about level 15 to 16, under Ironforge. Its door is on the west side of the city, a short walk west of Afadra Dunwall. Inside: the Enraged Apparitions and Tormented Souls are Afadra Dunwall's, the Dwarven Heirlooms Thom's, and Durgen Dirgehammer, the Dark Iron commander deep in the vaults, carries the head King Magni wants. A Ghostly Attendant inside gives An Ancient Grudge, for Faldrim Anvilmar, and takes it back there; a Treaty of Understanding found inside starts a quest for King Magni.
complete|Important Heirlooms|qid=96403|map=Ironforge|mapid=1455|x=28.2|y=47.7|note=Dwarven Heirloom: Important Heirlooms: the heirlooms, inside
complete|The Restless Dead|qid=96394|map=Ironforge|mapid=1455|x=28.2|y=47.7|note=Enraged Apparition; Tormented Soul: The Restless Dead, inside
complete|Old Ironforge Incursion|qid=96393|map=Ironforge|mapid=1455|x=28.2|y=47.7|note=Durgen Dirgehammer's Head: Old Ironforge Incursion: Durgen Dirgehammer, inside
turnin|Important Heirlooms|qid=96403|npc=Thom Filch|map=Ironforge|mapid=1455|x=31.9|y=45.2
turnin|The Restless Dead|qid=96394|npc=Afadra Dunwall|map=Ironforge|mapid=1455|x=33.1|y=47
turnin|Old Ironforge Incursion|qid=96393|npc=King Magni Bronzebeard|map=Ironforge|mapid=1455|x=38.8|y=55.6|note=Old Ironforge Incursion: King Magni sits on the High Seat, east of the hall's door.
turnin|The Treaty of Understanding|qid=98423|npc=King Magni Bronzebeard|map=Ironforge|mapid=1455|x=38.8|y=55.6|note=King Magni Bronzebeard: The Treaty of Understanding
goto|Tram to Stormwind|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID|note=Ride the tram back from Tinker Town to Stormwind's Dwarven District.
goto|Stormwind City|map=Stormwind|mapid=1453|x=69.5|y=85.5|era=1|radius=30|note=Trainers: Old Town (Warriors, Rogues), the Cathedral (Paladins, Priests), the Mage Quarter (Mages, Warlocks), the Dwarven District (Hunters), the Park (Druids). In through the main gate (already done if you are in the city)|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
train|Train at your class trainer|map=Stormwind|mapid=1453|x=77.3|y=65.4|note=Level 12, 14 and 16 spells|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
goto|Stormwind's Dwarven District|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30|class=SHAMAN|note=Ride the tram back: it comes out in Stormwind's Dwarven District, where the errands below start.
note|Get the flight path at Stormwind|npc=Dungar Longdrink|map=Stormwind|mapid=1453|x=71.2|y=72.2
turnin|Elmore's Task|qid=1097|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.7|y=34.4|note=Grimand Elmore, Dwarven District|race=Human
accept|Stormpike's Delivery|qid=353|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.7|y=34.4|note=Grimand Elmore: his package for Mountaineer Stormpike in Loch Modan, later on the route|race=Human
accept|Business in Auberdine|qid=97894|npc=Borgus Steelhand|map=Stormwind|mapid=1453|x=59.5|y=34.4|note=Borgus Steelhand, Dwarven District: for his brother in Auberdine
turnin|Humble Beginnings|qid=399|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=Baros Alexston, Cathedral Square
complete|Camping 101: Mining|qid=97923|map=Stormwind|mapid=1453|x=59|y=37.8|note=Raise your mining skill to 20: talk to the trainer
turnin|Camping 101: Mining|qid=97923|npc=Gelman Stonehand|map=Stormwind|mapid=1453|x=59|y=37.8|note=Gelman Stonehand, Dwarven District: Camping 101: Mining
complete|Camping 101: Engineering|qid=97918|map=Stormwind|mapid=1453|x=61.8|y=30.5|note=Raise your engineering skill to 20: talk to the trainer
turnin|Camping 101: Engineering|qid=97918|npc=Sprite Jumpsprocket|map=Stormwind|mapid=1453|x=61.8|y=30.5|note=Sprite Jumpsprocket, Dwarven District: Camping 101: Engineering
complete|Camping 101: Enchanting|qid=97917|map=Stormwind|mapid=1453|x=52.9|y=74|note=Raise your enchanting skill to 20: talk to the trainer
turnin|Camping 101: Enchanting|qid=97917|npc=Betty Quin|map=Stormwind|mapid=1453|x=52.9|y=74|note=Betty Quin: Camping 101: Enchanting
turnin|Mirror Lake|qid=1861|npc=Jennea Cannon|map=Stormwind|mapid=1453|x=49.7|y=85.9|note=Jennea Cannon, Wizard's Sanctum: Mirror Lake|race=Gnome,Human,Skyborne|class=MAGE
turnin|Shipment to Stormwind|qid=61|npc=Morgan Pestle|map=Stormwind|mapid=1453|x=63|y=74.5|note=Morgan Pestle, Trade District|race=Human
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=WARRIOR|note=While you're here: learn Two-Handed Swords from Woo Ping (Trade District, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=PALADIN|note=While you're here: learn Two-Handed Swords from Woo Ping (Trade District, 10 silver); two-handers level a Paladin fastest.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=HUNTER|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=ROGUE|note=While you're here: learn Swords from Woo Ping (Trade District, 10 silver); a sword in the main hand levels a Rogue steadily.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=PRIEST|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a staff carries more spell stats than a one-hander while you level.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=WARLOCK|note=While you're here: learn Staves from Woo Ping (Trade District, 10 silver); a staff carries more spell stats than a one-hander while you level.
note|Buy Shiny Bauble from Catherine Leland|map=Stormwind|mapid=1453|x=55|y=69.7|note=Catherine Leland sells fishing supplies along the canal just west of the Trade District; Gilbert Gray fishes at the harbor, on the way to the boat. Shiny Bauble, from Catherine Leland
note|Buy 3 Nightcrawlers from Catherine Leland|map=Stormwind|mapid=1453|x=55|y=69.7
accept|Fishin' Time|qid=95065|npc=Gilbert Gray|map=Stormwind|mapid=1453|x=26.4|y=46.9
turnin|Fishin' Time|qid=95065|npc=Gilbert Gray|map=Stormwind|mapid=1453|x=26.4|y=46.9
goto|Boat to Auberdine|map=Stormwind|mapid=1453|x=22.7|y=56.7|radius=30
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_NIGHTELF_02_DARKSHORE|title=Darkshore|bracket=10-20|faction=Alliance|levels=13-16|zone=Darkshore|confidence=external|source=polestar|races=NightElf|next=AP_ALLIANCE_02_WESTFALL
accept|Washed Ashore|qid=3524|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|note=You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it. The boat docks west of the village. The flight master stands on the hill south of the inn; the quest givers are spread along the main street.
accept|WANTED: Jai'vhanel|qid=98025|npc=WANTED: Murkdeep!|map=Darkshore|mapid=1439|x=37.2|y=44.3|why=Starts at an object: WANTED: Murkdeep!|note=The WANTED poster outside the inn
complete|Washed Ashore|qid=3524|map=Darkshore|mapid=1439|x=36.1|y=50.7|era=1|note=Tide Crawlers scuttle along the shore below the village; Buzzbox 827 stands on the beach just south of the docks. Darkshore Threshers swim in the shallows. The Beached Sea Creature lies on the shore just south of the village. Collect Sea Creature Bones from Beached Sea Creature
accept|Bashal'Aran|qid=954|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver, north end of the village|race=Human,Dwarf,Gnome,Skyborne
accept|Tools of the Highborne|qid=958|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|race=Human,Dwarf,Gnome,Skyborne
accept|How Big a Threat?|qid=984|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|race=Human,Dwarf,Gnome,Skyborne
accept|Plagued Lands|qid=2118|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4|race=Human,Dwarf,Gnome,Skyborne
accept|The Red Crystal|qid=4811|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4|race=Human,Dwarf,Gnome,Skyborne
accept|Buzzbox 827|qid=983|npc=Wizbang Cranktoggle|map=Darkshore|mapid=1439|x=36.9|y=44.1|note=The boat docks west of the village. The flight master stands on the hill south of the inn; the quest givers are spread along the main street. Wizbang Cranktoggle stands upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart. Wizbang Cranktoggle, upstairs in the inn
accept|The Red Crystal|qid=4811|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4|race=NightElf
turnin|The Family and the Fishing Pole|qid=1141|npc=Gubber Blump|map=Darkshore|mapid=1439|x=36|y=45
turnin|Washed Ashore|qid=3524|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
accept|Washed Ashore|qid=4681|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
complete|Washed Ashore|qid=4681|map=Darkshore|mapid=1439|x=31.9|y=46.1|era=1|note=Collect Sea Turtle Remains from Skeletal Sea Turtle: Sea Turtle Remains, on the beach west of the docks; underwater
turnin|Washed Ashore|qid=4681|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
complete|Buzzbox 827|qid=983|map=Darkshore|mapid=1439|x=35.6|y=47.1|era=1|note=Only if you still carry Buzzbox 827's quest: the Tide Crawlers scuttle along the shore below the village, and Buzzbox 827 stands on the beach just south of the docks. Collect 6 Crawler Leg from Pygmy Tide Crawler: Crawler Legs: the Tide Crawlers
turnin|Buzzbox 827|qid=983|npc=Buzzbox 827|map=Darkshore|mapid=1439|x=36.6|y=46.3
accept|Buzzbox 411|qid=1001|npc=Buzzbox 827|map=Darkshore|mapid=1439|x=36.6|y=46.3|why=Starts at an object: Buzzbox 827|note=Buzzbox 827 stands on the beach just south of the docks: once his crawler legs are in, he asks for Thresher Eyes. The Darkshore Threshers (12-14) swim in the shallows off the docks and up the shore to Mist's Edge; Buzzbox 411, who takes the eyes, stands north of Bashal'Aran at the end of the first loop.
complete|Buzzbox 411|qid=1001|map=Darkshore|mapid=1439|x=33.8|y=38.4|era=1|note=Collect 3 Thresher Eye from Darkshore Thresher: Thresher Eyes; underwater
complete|Plagued Lands|qid=2118|map=Darkshore|mapid=1439|x=38.2|y=52.6|era=1|note=Rabid Thistle Bears roam the hills south of Auberdine. Nothing at the furbolg camp needs killing yet. Use Tharnariun's Hope; Rabid Thistle Bear: the Rabid Thistle Bears nearest Tharnariun Treetender
complete|How Big a Threat?|qid=984|map=Darkshore|mapid=1439|x=39.9|y=53.9|era=1|note=Find a corrupt furbolg camp
accept|Beached Sea Turtle|qid=4722|npc=Beached Sea Turtle|map=Darkshore|mapid=1439|x=37.1|y=62.3|why=Starts at an object: Beached Sea Turtle|note=Sentinel Tysha Moonblade stands at the north edge of the ruins. Cursed, Writhing and Wailing Highborne haunt them; Anaya Dawnrunner's ghost walks among them, Jai'vhanel the owl circles east of them. The two tablets lie in the ruins; a Beached Sea Turtle lies on the shore west of them.
accept|The Fall of Ameth'Aran|qid=953|npc=Sentinel Tysha Moonblade|map=Darkshore|mapid=1439|x=40.2|y=59.7
complete|Tools of the Highborne|qid=958|map=Darkshore|mapid=1439|x=41.6|y=59.6|era=1|note=Collect 7 Highborne Relic from Cursed Highborne: Highborne Relics
complete|WANTED: Jai'vhanel|qid=98025|map=Darkshore|mapid=1439|x=43.2|y=59.2|era=1|note=Collect Feather of Jai'vhanel from Jai'vhanel
complete|The Fall of Ameth'Aran|qid=953|map=Darkshore|mapid=1439|x=43.3|y=58.7|era=1|note=Click The Lay of Ameth'Aran: Read the Lay of Ameth'Aran; Click The Fall of Ameth'Aran: Read the Fall of Ameth'Aran
turnin|The Fall of Ameth'Aran|qid=953|npc=Sentinel Tysha Moonblade|map=Darkshore|mapid=1439|x=40.2|y=59.7
complete|The Red Crystal|qid=4811|map=Darkshore|mapid=1439|x=47.2|y=48.7|era=1|note=The Mysterious Red Crystal sits on a ledge in the mountains east of Ameth'Aran. Locate the large, red crystal on Darkshore's eastern mountain range: Mysterious Red Crystal
turnin|Bashal'Aran|qid=954|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|note=North along the hills. Asterion waits in the ruins of Bashal'Aran; Wild Grells and Vile Sprites fill them, Deth'ryll Satyrs the eastern edge. Buzzbox 411 stands by the road north-north-west of Asterion; a Beached Sea Creature lies on the shore on the way to him.
accept|Bashal'Aran|qid=955|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3
complete|Bashal'Aran|qid=955|map=Darkshore|mapid=1439|x=44.6|y=36.6|era=1|note=Collect 8 Grell Earring from Wild Grell: Grell Earrings
turnin|Bashal'Aran|qid=955|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3
accept|Bashal'Aran|qid=956|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3
complete|Bashal'Aran|qid=956|map=Darkshore|mapid=1439|x=45.5|y=36.5|era=1|note=Collect Ancient Moonstone Seal from Deth'ryll Satyr: Ancient Moonstone Seal: Deth'ryll Satyrs
turnin|Bashal'Aran|qid=956|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3
accept|Bashal'Aran|qid=957|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3
accept|Beached Sea Creature|qid=4723|npc=Beached Sea Creature|map=Darkshore|mapid=1439|x=42.2|y=31.9|why=Starts at an object: Beached Sea Creature
turnin|Buzzbox 411|qid=1001|npc=Buzzbox 411|map=Darkshore|mapid=1439|x=41.9|y=28.5|note=North-north-west of Asterion by the road, past the Beached Sea Creature: Buzzbox 411 wants Moonstalker Fangs next, from the second loop's hills. Then south-west down to Auberdine.
accept|Buzzbox 323|qid=1002|npc=Buzzbox 411|map=Darkshore|mapid=1439|x=41.9|y=28.5|why=Starts at an object: Buzzbox 411
turnin|Tools of the Highborne|qid=958|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
turnin|How Big a Threat?|qid=984|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5
accept|How Big a Threat?|qid=985|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5
accept|Thundris Windweaver|qid=4761|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|note=Terenthis: for Thundris Windweaver, at the north end of the village
accept|Deep Ocean, Vast Sea|qid=982|npc=Gorbold Steelhand|map=Darkshore|mapid=1439|x=38.1|y=41.2|note=Gorbold Steelhand, on the way north: the bay wrecks, on your next Darkshore visit
turnin|Plagued Lands|qid=2118|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4
accept|Cleansing of the Infected|qid=2138|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4|note=Tharnariun Treetender: the bears are on the loop ahead
turnin|The Red Crystal|qid=4811|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4
accept|As Water Cascades|qid=4812|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4
turnin|WANTED: Jai'vhanel|qid=98025|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4
turnin|Beached Sea Turtle|qid=4722|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Beached Sea Creature|qid=4723|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Thundris Windweaver|qid=4761|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver, north end of the village
accept|The Cliffspring River|qid=4762|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver: his sample comes from the Cliffspring Falls, at the end of the next loop
complete|As Water Cascades|qid=4812|map=Darkshore|mapid=1439|x=37.8|y=44|era=1|note=Use Empty Water Tube; Collect Moonwell Water Tube from Auberdine Moonwell: Fill the tube at the moonwell in the village
note|Sell and repair|map=Darkshore|mapid=1439|x=38.1|y=41.1
accept|For Love Eternal|qid=963|npc=Cerellean Whiteclaw|map=Darkshore|mapid=1439|x=35.7|y=43.6|note=Cerellean Whiteclaw waits where the pier meets the shore. Anaya Dawnrunner (16), whose pendant he wants, walks Ameth'Aran on the loop ahead: from level 14.5 you take it there, else on your next Darkshore visit. Cerellean Whiteclaw, on the pier
complete|Cleansing of the Infected|qid=2138|map=Darkshore|mapid=1439|x=38.2|y=52.6|era=1|note=Kill 20 Rabid Thistle Bear
complete|Buzzbox 323|qid=1002|map=Darkshore|mapid=1439|x=38|y=59.7|era=1|note=The Moonstalkers (14-15) roam the hills of the loop ahead, south of Auberdine and around the Cliffspring River at its end: any of them drops the fangs. Leave the Moonstalker Sires (17-18) and Matriarchs (19-20) south of the Grove. Collect 6 Moonstalker Fang from Moonstalker: Moonstalker Fangs
complete|How Big a Threat?|qid=985|map=Darkshore|mapid=1439|x=39.2|y=56.4|era=1|note=Blackwood Pathfinders and Windtalkers hold the camp south-east of Auberdine; Rabid Thistle Bears roam the hills around it. Careful: the Windtalkers (13-14) cast from range and the furbolgs stand in pairs: pull them one at a time. Kill 8 Blackwood Pathfinder; Kill 5 Blackwood Windtalker
accept|Beached Sea Creature|qid=4728|npc=Beached Sea Creature|map=Darkshore|mapid=1439|x=36.1|y=70.6|why=Starts at an object: Beached Sea Creature|note=Follow the coast south past Ameth'Aran: one Beached Sea Creature lies on the shore west of the Grove, another further south near Remtravel's Excavation. Three more remains lie further south-west among Greymist Oracles and Tidehunters (18-20): the guide leaves them for the last loop, when you are closer to their level.
turnin|Grove of the Ancients|qid=952|npc=Onu|map=Darkshore|mapid=1439|x=43.5|y=76.3|race=NightElf|note=From the beached creature, head east to the Grove of the Ancients. Watch for level 16 bears and level 17 Moonstalker Sires between the beach and the grove; go around them. Onu stands beside Arbal and the sleeping Kerlonian Evershade.
complete|Bashal'Aran|qid=957|map=Darkshore|mapid=1439|x=42.4|y=61.8|era=1|note=The flame burns in the south of the Ameth'Aran ruins, to the north. Use Ancient Moonstone Seal; Click Ancient Flame
complete|Cleansing of the Infected|qid=2138|map=Darkshore|mapid=1439|x=41.4|y=63.2|era=1|note=Kill 20 Rabid Thistle Bear
complete|For Love Eternal|qid=963|map=Darkshore|mapid=1439|x=41.8|y=60.7|era=1|note=Careful: Anaya Dawnrunner (16) is over you: pull her on her own at full health. Lady Moongazer, a rare (17), also walks the ruins: leave her be. Collect Anaya's Pendant from Anaya Dawnrunner: Anaya's Pendant: Anaya Dawnrunner's ghost walks the ruins
turnin|As Water Cascades|qid=4812|npc=Mysterious Red Crystal|map=Darkshore|mapid=1439|x=47.2|y=48.7|note=Back north-east into the mountains to the crystal.
accept|The Fragments Within|qid=4813|npc=Mysterious Red Crystal|map=Darkshore|mapid=1439|x=47.2|y=48.7|why=Starts at an object: Mysterious Red Crystal
complete|Cleansing of the Infected|qid=2138|map=Darkshore|mapid=1439|x=48.4|y=35.6|era=1|note=Kill 20 Rabid Thistle Bear
turnin|Bashal'Aran|qid=957|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|note=North along the hills to Asterion, then on north-east to the Cliffspring River.
complete|The Cliffspring River|qid=4762|map=Darkshore|mapid=1439|x=50.8|y=25.6|era=1|note=North-east up the Cliffspring River to the falls: fill the sampler at the water there. Moonstalkers (14-15) roam the hills around the river. Careful: Encrusted Tide Crawlers (17-20) line the shore below the falls and the Den Mother's bears (18-19) lair in the hills south of them: keep to the river. Use Empty Sampling Tube; Collect Cliffspring River Sample from Cliffspring River Waterfall: Cliffspring River Sample, at the waterfall
complete|Buzzbox 323|qid=1002|map=Darkshore|mapid=1439|x=51.7|y=25.6|era=1|note=Buzzbox 323 stands on the hill above the falls. He offers Buzzbox 525 next: its bears are far south, for your next Darkshore visit. Collect 6 Moonstalker Fang from Moonstalker: Moonstalker Fangs: the Moonstalkers around the river
turnin|Buzzbox 323|qid=1002|npc=Buzzbox 323|map=Darkshore|mapid=1439|x=51.2|y=24.6
accept|Beached Sea Turtle|qid=4725|npc=Beached Sea Turtle|map=Darkshore|mapid=1439|x=44.1|y=20.8|why=Starts at an object: Beached Sea Turtle|note=West along the north shore: the Beached Sea Turtle lies on the beach north of Bashal'Aran, among Reef Crawlers and Greymist Warriors (15). Then south-west down to Auberdine.
turnin|How Big a Threat?|qid=985|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5
accept|The Tower of Althalaxx|qid=965|npc=Sentinel Elissa Starbreeze|map=Darkshore|mapid=1439|x=39|y=43.5|note=Sentinel Elissa Starbreeze, beside Terenthis: for Balthule at the Tower of Althalaxx, on your next Darkshore visit
turnin|The Fragments Within|qid=4813|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4
turnin|Cleansing of the Infected|qid=2138|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4
accept|Tharnariun's Hope|qid=2139|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4|note=Tharnariun Treetender: the Den Mother, on your next Darkshore visit
accept|Cave Mushrooms|qid=947|npc=Barithras Moonshade|map=Darkshore|mapid=1439|x=37.3|y=43.7|note=Barithras Moonshade: the cave by the Cliffspring Falls, on your next Darkshore visit
turnin|The Cliffspring River|qid=4762|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver, north end of the village
accept|Expanding Horizons|qid=97914|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver: for Baros Alexston in Stormwind, on the walk from the boat
note|Sell and repair|map=Darkshore|mapid=1439|x=37.5|y=40.4
turnin|Beached Sea Creature|qid=4728|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Beached Sea Turtle|qid=4725|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
complete|Camping 101: Blacksmithing|qid=97939|map=Darkshore|mapid=1439|x=38.1|y=41.1|era=1|note=Raise your blacksmithing skill to 20: talk to the trainer
turnin|Camping 101: Blacksmithing|qid=97939|npc=Elisa Steelhand|map=Darkshore|mapid=1439|x=38.1|y=41.1|note=Elisa Steelhand: Camping 101: Blacksmithing
complete|Camping 101: Mining|qid=97948|map=Darkshore|mapid=1439|x=38.2|y=41|era=1|note=Raise your mining skill to 20: talk to the trainer
turnin|Camping 101: Mining|qid=97948|npc=Kurdram Stonehammer|map=Darkshore|mapid=1439|x=38.2|y=41|note=Kurdram Stonehammer, beside Elisa Steelhand: Camping 101: Mining
complete|Camping 101: Engineering|qid=97941|map=Darkshore|mapid=1439|x=38.2|y=41.1|era=1|note=Raise your engineering skill to 20: talk to the trainer
turnin|Camping 101: Engineering|qid=97941|npc=Jenna Lemkenilli|map=Darkshore|mapid=1439|x=38.2|y=41.1|note=Jenna Lemkenilli, beside Elisa Steelhand: Camping 101: Engineering
accept|The Blackwood Corrupted|qid=4763|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=From level 15 Thundris Windweaver also has The Blackwood Corrupted: its samples come from the northern Blackwood camp on your next Darkshore visit. Fill its bowl at the moonwell in the middle of the village now.
note|Use Empty Cleansing Bowl|map=Darkshore|mapid=1439|x=37.8|y=44|era=1
note|Collect Filled Cleansing Bowl from Auberdine Moonwell: Filled Cleansing Bowl: fill the Empty Cleansing Bowl at the Auberdine Moonwell|map=Darkshore|mapid=1439|x=37.8|y=44|era=1
turnin|For Love Eternal|qid=963|npc=Cerellean Whiteclaw|map=Darkshore|mapid=1439|x=35.7|y=43.6|note=Cerellean Whiteclaw waits where the pier meets the shore, on the way to the boat. Cerellean Whiteclaw, on the pier
goto|Boat to Stormwind Harbor|map=Darkshore|mapid=1439|x=30.8|y=40.9|era=1|radius=30|race=NightElf
accept|Philmor's Favor|qid=97220|npc=Manifest Clerk Philmor|map=Stormwind|mapid=1453|x=30.5|y=28.8|race=NightElf|note=Off the boat, Manifest Clerk Philmor stands on the harbor: his shipment goes to Elaine Trias' cheese shop in the Trade District, beside the flight master.
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30|race=NightElf
note|Get the flight path at Stormwind|npc=Dungar Longdrink|map=Stormwind|mapid=1453|x=71.2|y=72.2|race=NightElf
turnin|Philmor's Favor|qid=97220|npc=Elaine Trias|map=Stormwind|mapid=1453|x=66.5|y=73.4|note=Elaine Trias, in her cheese shop|race=NightElf
accept|Gatehouse Goods|qid=97222|npc=Elaine Trias|map=Stormwind|mapid=1453|x=66.5|y=73.4|race=NightElf
complete|Gatehouse Goods|qid=97222|map=Stormwind|mapid=1453|x=66.5|y=74.8|note=Use Gatehouse Shipment; Click Gatehouse Door: Up the stairs in her shop: leave the shipment at the Gatehouse Door|race=NightElf
turnin|Gatehouse Goods|qid=97222|npc=Elaine Trias|map=Stormwind|mapid=1453|x=66.3|y=73.7|race=NightElf
turnin|Expanding Horizons|qid=97914|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=Baros Alexston stands in Cathedral Square, west of the Trade District: his compass is in his old house in Westfall, on the way. His reply to Thundris Windweaver goes back to Auberdine with you. Baros Alexston: Thundris Windweaver's letter|race=NightElf
accept|Making Do|qid=97926|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=Baros Alexston: Making Do, for Thundris Windweaver on your next Darkshore visit|race=NightElf
accept|Humble Beginnings|qid=399|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|race=NightElf
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|race=NightElf|class=WARRIOR|note=While you're here: learn Two-Handed Swords from Woo Ping (Trade District, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|race=NightElf|class=ROGUE|note=While you're here: learn Swords from Woo Ping (Trade District, 10 silver); a sword in the main hand levels a Rogue steadily.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=35.9|y=67.6|note=Sheldras Moontree in Stormwind; Goldshire has no druid trainer|class=DRUID
goto|Goldshire|map=Elwynn Forest|mapid=1429|x=43.5|y=65.3|era=1|radius=30|race=NightElf
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|note=Teo Hammerstorm in Dun Morogh; Goldshire has no shaman trainer|class=SHAMAN
accept|A Fishy Peril|qid=40|npc=Remy "Two Times"|map=Elwynn Forest|mapid=1429|x=42|y=67.2
turnin|A Fishy Peril|qid=40|npc=Marshal Dughan|map=Elwynn Forest|mapid=1429|x=42|y=66
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_03_DARKSHORE|title=Darkshore|bracket=10-20|faction=Alliance|levels=16-20|zone=Darkshore|confidence=external|source=polestar|next=AP_ALLIANCE_03_LOCH_MODAN
goto|Boat to Auberdine|map=Stormwind|mapid=1453|x=22.7|y=56.7|radius=30
accept|For Love Eternal|qid=963|npc=Cerellean Whiteclaw|map=Darkshore|mapid=1439|x=35.7|y=43.6|note=The boat docks west of the village: Cerellean Whiteclaw waits where the pier meets the shore. Go up to Thundris Windweaver at the north end of the village first, then down the main street to the inn. The flight master stands on the hill south of the inn. Wizbang Cranktoggle stands upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart. Cerellean Whiteclaw, on the pier
accept|Bashal'Aran|qid=954|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver, north end of the village|race=Dwarf,Gnome,Human,Skyborne
accept|Expanding Horizons|qid=97914|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver: for Baros Alexston in Stormwind
turnin|Making Do|qid=97926|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver: Baros Alexston's reply, if you brought it (Night Elves, from Night Elf Darkshore's Stormwind walk)
accept|Tools of the Highborne|qid=958|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|race=Dwarf,Gnome,Human,Skyborne
turnin|Business in Auberdine|qid=97894|npc=Gorbold Steelhand|map=Darkshore|mapid=1439|x=38.1|y=41.2
accept|Deep Ocean, Vast Sea|qid=982|npc=Gorbold Steelhand|map=Darkshore|mapid=1439|x=38.1|y=41.2
accept|How Big a Threat?|qid=984|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|race=Dwarf,Gnome,Human,Skyborne
accept|The Tower of Althalaxx|qid=965|npc=Sentinel Elissa Starbreeze|map=Darkshore|mapid=1439|x=39|y=43.5|note=Sentinel Elissa Starbreeze, beside Terenthis|race=Dwarf,Gnome,Human,Skyborne
accept|Plagued Lands|qid=2118|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4|race=Dwarf,Gnome,Human,Skyborne
accept|The Red Crystal|qid=4811|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4|race=Dwarf,Gnome,Human,Skyborne
accept|Cave Mushrooms|qid=947|npc=Barithras Moonshade|map=Darkshore|mapid=1439|x=37.3|y=43.7
accept|WANTED: Jai'vhanel|qid=98025|npc=WANTED: Murkdeep!|map=Darkshore|mapid=1439|x=37.2|y=44.3|why=Starts at an object: WANTED: Murkdeep!|note=The WANTED poster outside the inn|race=Dwarf,Gnome,Human,Skyborne
accept|Buzzbox 827|qid=983|npc=Wizbang Cranktoggle|map=Darkshore|mapid=1439|x=36.9|y=44.1|note=Wizbang Cranktoggle, upstairs in the inn
note|Get the flight path at Auberdine|npc=Caylais Moonfeather|map=Darkshore|mapid=1439|x=36.3|y=45.6
accept|Washed Ashore|qid=3524|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|note=Gwennyth Bly'Leggonde (Night Elves have it from Teldrassil)
accept|Fruit of the Sea|qid=1138|npc=Gubber Blump|map=Darkshore|mapid=1439|x=36|y=45|note=Gubber Blump, on the pier
accept|The Family and the Fishing Pole|qid=1141|npc=Gubber Blump|map=Darkshore|mapid=1439|x=36|y=45|note=Fishers only: Gubber Blump stands on the pier. His Darkshore Grouper is fished from the pier itself. Gubber Blump, on the pier
complete|Washed Ashore|qid=3524|map=Darkshore|mapid=1439|x=36.1|y=50.7|era=1|note=Tide Crawlers scuttle along the shore below the village; Buzzbox 827 stands on the beach just south of the docks. Darkshore Threshers swim in the shallows. The Beached Sea Creature lies on the shore just south of the village. Collect Sea Creature Bones from Beached Sea Creature
complete|The Family and the Fishing Pole|qid=1141|map=Darkshore|mapid=1439|x=36.1|y=44.9|era=1|note=Collect 6 Darkshore Grouper: Darkshore Grouper: fish from the pier
complete|Buzzbox 827|qid=983|map=Darkshore|mapid=1439|x=35.6|y=47.1|era=1|note=Collect 6 Crawler Leg from Pygmy Tide Crawler: Crawler Legs
turnin|Buzzbox 827|qid=983|npc=Buzzbox 827|map=Darkshore|mapid=1439|x=36.6|y=46.3
accept|Buzzbox 411|qid=1001|npc=Buzzbox 827|map=Darkshore|mapid=1439|x=36.6|y=46.3|why=Starts at an object: Buzzbox 827
turnin|Washed Ashore|qid=3524|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
accept|Washed Ashore|qid=4681|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|note=Washed Ashore: the Beached Sea Turtles up the coast offer their quests only once it is handed in
turnin|The Family and the Fishing Pole|qid=1141|npc=Gubber Blump|map=Darkshore|mapid=1439|x=36|y=45
home|Auberdine|npc=Innkeeper Shaussiy|map=Darkshore|mapid=1439|x=37|y=44.1
complete|Washed Ashore|qid=4681|map=Darkshore|mapid=1439|x=31.9|y=46.1|era=1|note=Collect Sea Turtle Remains from Skeletal Sea Turtle: Sea Turtle Remains, on the beach west of the docks; underwater
turnin|Washed Ashore|qid=4681|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
complete|Plagued Lands|qid=2118|map=Darkshore|mapid=1439|x=38.2|y=52.6|era=1|note=Rabid Thistle Bears roam the hills just east of Auberdine. Use Tharnariun's Hope; Rabid Thistle Bear: the Rabid Thistle Bears nearest Tharnariun Treetender|race=Dwarf,Gnome,Human,Skyborne
turnin|Plagued Lands|qid=2118|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4|race=Dwarf,Gnome,Human,Skyborne
accept|Cleansing of the Infected|qid=2138|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4
complete|Cleansing of the Infected|qid=2138|map=Darkshore|mapid=1439|x=38.2|y=52.6|era=1|note=Kill 20 Rabid Thistle Bear
goto|Bears and the Blackwood camp|map=Darkshore|mapid=1439|x=39.9|y=53.9|era=1|radius=30|race=Dwarf,Gnome,Human,Skyborne|note=Kill Rabid Thistle Bears in the hills east of Auberdine, then walk up to the furbolg camp south-east of them: nothing to kill yet.
complete|How Big a Threat?|qid=984|map=Darkshore|mapid=1439|x=39.9|y=53.9|era=1|note=Find a corrupt furbolg camp
accept|Beached Sea Turtle|qid=4722|npc=Beached Sea Turtle|map=Darkshore|mapid=1439|x=37.1|y=62.3|why=Starts at an object: Beached Sea Turtle|race=Dwarf,Gnome,Human,Skyborne|note=Sentinel Tysha Moonblade stands at the north edge of the ruins. Cursed, Writhing and Wailing Highborne haunt them; Anaya Dawnrunner's ghost walks among them, Jai'vhanel the owl circles east of them. The two tablets lie in the ruins; a Beached Sea Turtle lies on the shore west of them.
accept|The Fall of Ameth'Aran|qid=953|npc=Sentinel Tysha Moonblade|map=Darkshore|mapid=1439|x=40.2|y=59.7|race=Dwarf,Gnome,Human,Skyborne
complete|Tools of the Highborne|qid=958|map=Darkshore|mapid=1439|x=41.6|y=59.6|era=1|note=Collect 7 Highborne Relic from Cursed Highborne: Highborne Relics|race=Dwarf,Gnome,Human,Skyborne
complete|Cleansing of the Infected|qid=2138|map=Darkshore|mapid=1439|x=40.1|y=58.3|era=1|note=Kill 20 Rabid Thistle Bear
complete|WANTED: Jai'vhanel|qid=98025|map=Darkshore|mapid=1439|x=43.2|y=59.2|era=1|note=Collect Feather of Jai'vhanel from Jai'vhanel|race=Dwarf,Gnome,Human,Skyborne
complete|The Fall of Ameth'Aran|qid=953|map=Darkshore|mapid=1439|x=43.3|y=58.7|era=1|note=Click The Lay of Ameth'Aran: Read the Lay of Ameth'Aran; Click The Fall of Ameth'Aran: Read the Fall of Ameth'Aran|race=Dwarf,Gnome,Human,Skyborne
complete|For Love Eternal|qid=963|map=Darkshore|mapid=1439|x=41.8|y=60.7|era=1|note=Collect Anaya's Pendant from Anaya Dawnrunner
turnin|The Fall of Ameth'Aran|qid=953|npc=Sentinel Tysha Moonblade|map=Darkshore|mapid=1439|x=40.2|y=59.7|race=Dwarf,Gnome,Human,Skyborne
complete|The Red Crystal|qid=4811|map=Darkshore|mapid=1439|x=47.2|y=48.7|era=1|note=The Mysterious Red Crystal sits on a ledge in the mountains east of Ameth'Aran. Locate the large, red crystal on Darkshore's eastern mountain range: Mysterious Red Crystal|race=Dwarf,Gnome,Human,Skyborne
complete|Cleansing of the Infected|qid=2138|map=Darkshore|mapid=1439|x=48.4|y=35.6|era=1|note=Kill 20 Rabid Thistle Bear
turnin|Bashal'Aran|qid=954|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|race=Dwarf,Gnome,Human,Skyborne|note=North along the hills. Asterion waits in the ruins of Bashal'Aran; Wild Grells and Vile Sprites fill them, Deth'ryll Satyrs the eastern edge. Buzzbox 411 stands by the road north-north-west of Asterion; a Beached Sea Creature lies on the shore on the way to him.
accept|Bashal'Aran|qid=955|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|race=Dwarf,Gnome,Human,Skyborne
complete|Bashal'Aran|qid=955|map=Darkshore|mapid=1439|x=44.6|y=36.6|era=1|note=Collect 8 Grell Earring from Wild Grell: Grell Earrings|race=Dwarf,Gnome,Human,Skyborne
turnin|Bashal'Aran|qid=955|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|race=Dwarf,Gnome,Human,Skyborne
accept|Bashal'Aran|qid=956|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|race=Dwarf,Gnome,Human,Skyborne
complete|Bashal'Aran|qid=956|map=Darkshore|mapid=1439|x=45.5|y=36.5|era=1|note=Collect Ancient Moonstone Seal from Deth'ryll Satyr: Ancient Moonstone Seal: Deth'ryll Satyrs|race=Dwarf,Gnome,Human,Skyborne
turnin|Bashal'Aran|qid=956|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|race=Dwarf,Gnome,Human,Skyborne
accept|Bashal'Aran|qid=957|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|race=Dwarf,Gnome,Human,Skyborne
accept|Beached Sea Creature|qid=4723|npc=Beached Sea Creature|map=Darkshore|mapid=1439|x=42.2|y=31.9|why=Starts at an object: Beached Sea Creature|race=Dwarf,Gnome,Human,Skyborne
turnin|How Big a Threat?|qid=984|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|race=Dwarf,Gnome,Human,Skyborne
accept|Thundris Windweaver|qid=4761|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5
accept|How Big a Threat?|qid=985|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|race=Dwarf,Gnome,Human,Skyborne
accept|The Tower of Althalaxx|qid=965|npc=Sentinel Elissa Starbreeze|map=Darkshore|mapid=1439|x=39|y=43.5|note=Sentinel Elissa Starbreeze, beside Terenthis and Tharnariun Treetender|race=NightElf
turnin|Cleansing of the Infected|qid=2138|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4
accept|Tharnariun's Hope|qid=2139|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4
turnin|The Red Crystal|qid=4811|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4|race=Dwarf,Gnome,Human,Skyborne
accept|As Water Cascades|qid=4812|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4|race=Dwarf,Gnome,Human,Skyborne
turnin|WANTED: Jai'vhanel|qid=98025|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4|race=Dwarf,Gnome,Human,Skyborne
turnin|Thundris Windweaver|qid=4761|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
accept|The Cliffspring River|qid=4762|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
turnin|Tools of the Highborne|qid=958|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|race=Dwarf,Gnome,Human,Skyborne
turnin|For Love Eternal|qid=963|npc=Cerellean Whiteclaw|map=Darkshore|mapid=1439|x=35.7|y=43.6
turnin|Beached Sea Turtle|qid=4722|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|race=Dwarf,Gnome,Human,Skyborne
turnin|Beached Sea Creature|qid=4723|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|race=Dwarf,Gnome,Human,Skyborne
complete|As Water Cascades|qid=4812|map=Darkshore|mapid=1439|x=37.8|y=44|era=1|note=Use Empty Water Tube; Collect Moonwell Water Tube from Auberdine Moonwell: Fill the tube at the moonwell in the village
fly|Rut'theran Village|race=NightElf|class=DRUID|note=Night Elves fly from Auberdine to Rut'theran Village; Skyborne take the boat from the Auberdine dock and learn the Rut'theran flight path. Then take the portal up to Mathrengyl Bearwalker in the Cenarion Enclave.
note|Get the flight path at Rut'theran Village|npc=Vesprystus|map=Teldrassil|mapid=1438|x=58.2|y=94|race=Skyborne|class=DRUID
goto|Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf,Skyborne|class=DRUID
accept|A Lesson to Learn|qid=26|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|race=NightElf,Skyborne|class=DRUID
accept|Lessons Anew|qid=6121|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker: Lessons Anew|race=NightElf,Skyborne|class=DRUID
goto|Cast Teleport: Moonglade|map=Moonglade|mapid=1450|x=56.3|y=32.5|era=1|radius=30|race=NightElf,Skyborne|class=DRUID
turnin|A Lesson to Learn|qid=26|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=NightElf,Skyborne|class=DRUID|note=Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart. Shrine Baubles lie in the containers on the floor of Lake Elune'ara, below Nighthaven: take one to the Shrine of Remulos in the north-west, use it there and speak to Tajarri. Trial of the Lake runs on a timer: no teleport or Hearthstone until Tajarri has it. Then fly back to Auberdine from Nighthaven.
turnin|Lessons Anew|qid=6121|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=NightElf,Skyborne|class=DRUID
accept|The Principal Source|qid=6122|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|note=The Principal Source: fill the sampler at Cliffspring Falls|race=NightElf,Skyborne|class=DRUID
accept|Trial of the Lake|qid=29|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=NightElf,Skyborne|class=DRUID
note|Collect Shrine Bauble from Bauble Container: Shrine Bauble, from a Bauble Container in the lake|map=Moonglade|mapid=1450|x=54.7|y=46.5|era=1|race=NightElf,Skyborne|class=DRUID
note|Use Shrine Bauble: At the Shrine of Remulos|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|race=NightElf,Skyborne|class=DRUID
complete|Trial of the Lake|qid=29|note=Shrine Of Remulos|race=NightElf,Skyborne|class=DRUID
turnin|Trial of the Lake|qid=29|npc=Tajarri|map=Moonglade|mapid=1450|x=36.3|y=40.1|race=NightElf,Skyborne|class=DRUID
accept|Trial of the Sea Lion|qid=272|npc=Tajarri|map=Moonglade|mapid=1450|x=36.3|y=40.1|note=The half pendants lie in Darkshore and Westfall: later on the route|race=NightElf,Skyborne|class=DRUID
fly|Auberdine|race=NightElf,Skyborne|class=DRUID
complete|How Big a Threat?|qid=985|map=Darkshore|mapid=1439|x=39.6|y=54.4|era=1|note=Blackwood Pathfinders and Windtalkers hold the camp south-east of Auberdine. Kill 8 Blackwood Pathfinder; Kill 5 Blackwood Windtalker|race=Dwarf,Gnome,Human,Skyborne
complete|Bashal'Aran|qid=957|map=Darkshore|mapid=1439|x=42.4|y=61.8|era=1|note=The flame burns in the south of Ameth'Aran. Use Ancient Moonstone Seal; Click Ancient Flame|race=Dwarf,Gnome,Human,Skyborne
turnin|As Water Cascades|qid=4812|npc=Mysterious Red Crystal|map=Darkshore|mapid=1439|x=47.2|y=48.7|race=Dwarf,Gnome,Human,Skyborne|note=Back north-east into the mountains to the crystal.
accept|The Fragments Within|qid=4813|npc=Mysterious Red Crystal|map=Darkshore|mapid=1439|x=47.2|y=48.7|why=Starts at an object: Mysterious Red Crystal|race=Dwarf,Gnome,Human,Skyborne
complete|The Cliffspring River|qid=4762|map=Darkshore|mapid=1439|x=50.8|y=25.6|era=1|note=Two more beached remains lie on the north shore, near the Ruins of Mathystra and north of Bashal'Aran. Use Empty Sampling Tube; Collect Cliffspring River Sample from Cliffspring River Waterfall: Cliffspring River Sample, at the waterfall
complete|The Principal Source|qid=6122|map=Darkshore|mapid=1439|x=54.9|y=33.3|era=1|note=Use Empty Cliffspring Falls Sampler; Collect Filled Cliffspring Falls Sampler from Cliffspring Falls Cave Mouth: Filled Cliffspring Falls Sampler: at the mouth of the cave by the falls|race=NightElf,Skyborne|class=DRUID
accept|Beached Sea Turtle|qid=4727|npc=Beached Sea Turtle|map=Darkshore|mapid=1439|x=53.1|y=18.1|why=Starts at an object: Beached Sea Turtle|race=Dwarf,Gnome,Human,Skyborne
accept|Beached Sea Turtle|qid=4725|npc=Beached Sea Turtle|map=Darkshore|mapid=1439|x=44.1|y=20.8|why=Starts at an object: Beached Sea Turtle
complete|Fruit of the Sea|qid=1138|map=Darkshore|mapid=1439|x=44.8|y=21.8|era=1|note=Collect 6 Fine Crab Chunks from Encrusted Tide Crawler: Fine Crab Chunks from Encrusted Tide Crawler and Reef Crawler, by this stop|race=Dwarf,Gnome,Human,Skyborne
turnin|Bashal'Aran|qid=957|npc=Asterion|map=Darkshore|mapid=1439|x=44.1|y=36.3|race=Dwarf,Gnome,Human,Skyborne
turnin|How Big a Threat?|qid=985|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|race=Dwarf,Gnome,Human,Skyborne
turnin|The Cliffspring River|qid=4762|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
accept|The Blackwood Corrupted|qid=4763|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
turnin|The Principal Source|qid=6122|npc=Alanndarian Nightsong|map=Darkshore|mapid=1439|x=37.6|y=40.6|race=NightElf,Skyborne|class=DRUID
note|Use Empty Cleansing Bowl|map=Darkshore|mapid=1439|x=37.8|y=44|era=1
note|Collect Filled Cleansing Bowl from Auberdine Moonwell: Filled Cleansing Bowl: fill the Empty Cleansing Bowl at the Auberdine Moonwell|map=Darkshore|mapid=1439|x=37.8|y=44|era=1
turnin|The Fragments Within|qid=4813|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4|race=Dwarf,Gnome,Human,Skyborne
turnin|Beached Sea Turtle|qid=4727|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|race=Dwarf,Gnome,Human,Skyborne
turnin|Beached Sea Turtle|qid=4725|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Fruit of the Sea|qid=1138|npc=Gubber Blump|map=Darkshore|mapid=1439|x=36|y=45|note=Gubber Blump, on the pier|race=Dwarf,Gnome,Human,Skyborne
complete|Buzzbox 411|qid=1001|map=Darkshore|mapid=1439|x=33.8|y=38.4|era=1|note=Collect 3 Thresher Eye from Darkshore Thresher: Thresher Eyes; underwater
complete|Deep Ocean, Vast Sea|qid=982|map=Darkshore|mapid=1439|x=38.2|y=28.8|era=1|note=Two wrecks lie on the sea floor in the bay north of Auberdine; each holds a lockbox. Reef Crawlers and Encrusted Tide Crawlers line this shore. Careful: The murlocs inside the wrecks are close together and fast. They often swim through the hull walls and holes, so you will usually pull extra murlocs. Collect Silver Dawning's Lockbox: Silver Dawning's Lockbox; underwater; Collect Mist Veil's Lockbox: Mist Veil's Lockbox; underwater
complete|Fruit of the Sea|qid=1138|map=Darkshore|mapid=1439|x=44.8|y=21.8|era=1|note=Collect 6 Fine Crab Chunks from Encrusted Tide Crawler: Fine Crab Chunks from the Reef Crawlers and Encrusted Tide Crawlers on this shore, if you still need them
turnin|Buzzbox 411|qid=1001|npc=Buzzbox 411|map=Darkshore|mapid=1439|x=41.9|y=28.5
accept|Buzzbox 323|qid=1002|npc=Buzzbox 411|map=Darkshore|mapid=1439|x=41.9|y=28.5|why=Starts at an object: Buzzbox 411
complete|Buzzbox 323|qid=1002|map=Darkshore|mapid=1439|x=44.6|y=24.8|era=1|note=Moonstalkers prowl the hills between Bashal'Aran and the tower. Buzzbox 323 stands on the hill west of the tower. Collect 6 Moonstalker Fang from Moonstalker: Moonstalker Fangs
turnin|Buzzbox 323|qid=1002|npc=Buzzbox 323|map=Darkshore|mapid=1439|x=51.2|y=24.6
accept|Buzzbox 525|qid=1003|npc=Buzzbox 323|map=Darkshore|mapid=1439|x=51.2|y=24.6|why=Starts at an object: Buzzbox 323
accept|Beached Sea Turtle|qid=4727|npc=Beached Sea Turtle|map=Darkshore|mapid=1439|x=53.1|y=18.1|why=Starts at an object: Beached Sea Turtle|note=North from the falls to the shore: the Beached Sea Turtle lies on the beach there, for Gwennyth Bly'Leggonde in Auberdine.
turnin|The Tower of Althalaxx|qid=965|npc=Balthule Shadowstrike|map=Darkshore|mapid=1439|x=54.9|y=24.9|note=East of Buzzbox 323, Balthule Shadowstrike hides at the foot of the tower among the Dark Strand Fanatics. Keep his letter for Delgren in Ashenvale. Careful: Dark Strand Voidcallers (28-29) with their voidwalkers and Athrikus Narassin (31) stand in the tower itself: take the parchments from the Fanatics south of it and keep away from the tower.
accept|The Tower of Althalaxx|qid=966|npc=Balthule Shadowstrike|map=Darkshore|mapid=1439|x=54.9|y=24.9
complete|The Tower of Althalaxx|qid=966|map=Darkshore|mapid=1439|x=55.8|y=25.9|era=1|note=Collect 4 Worn Parchment from Dark Strand Fanatic: Worn Parchment: Dark Strand Fanatics
turnin|The Tower of Althalaxx|qid=966|npc=Balthule Shadowstrike|map=Darkshore|mapid=1439|x=54.9|y=24.9
accept|The Tower of Althalaxx|qid=967|npc=Balthule Shadowstrike|map=Darkshore|mapid=1439|x=54.9|y=24.9
complete|Cave Mushrooms|qid=947|map=Darkshore|mapid=1439|x=55|y=33.2|era=1|note=The cave lies south of the falls: Scaber Stalks grow all through it, the Death Cap at the very back. The Den Mother lairs in the hills south of the falls. Collect 5 Scaber Stalk: Scaber Stalks; below ground; Collect Death Cap: Death Cap; below ground
note|Collect Blackwood Nut Sample from Blackwood Nut Stores|map=Darkshore|mapid=1439|x=51.7|y=33.4|era=1|note=The furbolg camp south of the Cliffspring River keeps its Nut, Fruit and Grain Stores by the bonfires. With a sample of each and the Filled Cleansing Bowl in your bags (the Empty Cleansing Bowl is filled at the Auberdine Moonwell), use the bowl by the bonfire closest to the river: it summons Xabraxxis, the satyr corruptor, and the Talisman of Corruption lies in his Demon Bag.
note|Collect Blackwood Fruit Sample from Blackwood Fruit Stores|map=Darkshore|mapid=1439|x=52.8|y=33.4|era=1
note|Collect Blackwood Grain Sample from Blackwood Grain Stores|map=Darkshore|mapid=1439|x=50.6|y=35.1|era=1
complete|The Blackwood Corrupted|qid=4763|map=Darkshore|mapid=1439|x=52.5|y=33.4|era=1|note=Use Filled Cleansing Bowl: By the bonfire closest to the river: summons Xabraxxis; Collect Talisman of Corruption from Xabraxxis' Demon Bag: After using the Filled Cleansing Bowl, kill Xabraxxis, then click his Demon Bag on the ground to collect the talisman. If Xabraxxis despawns before you get it, retake the quest for a new bowl.
complete|Tharnariun's Hope|qid=2139|map=Darkshore|mapid=1439|x=51.5|y=38.3|era=1|note=Careful: If you attack one cub, the other cubs and often the mother join the fight, so expect to take on several at the same time. Kill Den Mother: Den Mother, below ground
turnin|Tharnariun's Hope|qid=2139|npc=Tharnariun Treetender|map=Darkshore|mapid=1439|x=38.8|y=43.4
turnin|Deep Ocean, Vast Sea|qid=982|npc=Gorbold Steelhand|map=Darkshore|mapid=1439|x=38.1|y=41.2
turnin|The Blackwood Corrupted|qid=4763|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
turnin|Cave Mushrooms|qid=947|npc=Barithras Moonshade|map=Darkshore|mapid=1439|x=37.3|y=43.7
accept|Onu|qid=948|npc=Barithras Moonshade|map=Darkshore|mapid=1439|x=37.3|y=43.7|note=For Onu at the Grove, on Darkshore's southern loop after the trip east
turnin|Beached Sea Turtle|qid=4727|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Fruit of the Sea|qid=1138|npc=Gubber Blump|map=Darkshore|mapid=1439|x=36|y=45|note=Gubber Blump, on the pier
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_03_LOCH_MODAN|title=Loch Modan, Redridge Mountains & Westfall|bracket=10-20|faction=Alliance|levels=18-22|zone=Loch Modan|confidence=external|source=polestar|next=AP_ALLIANCE_03_DARKSHORE_RETURN
goto|Boat to Menethil Harbor|map=Darkshore|mapid=1439|x=32.4|y=43.8|era=1|radius=30|note=Sell and repair in Auberdine first: the next stretch is a long one.
note|Get the flight path at Menethil Harbor|npc=Shellei Brondir|map=Wetlands|mapid=1437|x=9.4|y=59.6|note=Off the boat, walk up the pier to the flight master by the inn. Nothing to take here yet: Menethil's quests are for your Wetlands visit, after Ashenvale and the Stonetalon Mountains.
goto|Into Loch Modan|map=Loch Modan|mapid=1432|x=25.6|y=10.5|era=1|radius=30|note=Follow the road east out of Menethil and south through the Dun Algaz pass. Keep to the road: the Wetlands crocolisks and raptors beside it are over your level.
accept|Filthy Paws|qid=307|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.7|y=18.1|race=Human,NightElf,Skyborne|note=Mountaineer Stormpike stands at the Algaz Station, at the south end of the pass.
turnin|Stormpike's Delivery|qid=353|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.7|y=18.1|note=Mountaineer Stormpike: Grimand Elmore's package
complete|Filthy Paws|qid=307|map=Loch Modan|mapid=1432|x=34.8|y=23.4|era=1|note=East along the hills to the mine: the Miners' League crates sit in its tunnels among the Tunnel Rat kobolds. Collect 4 Miners' Gear from Miners' League Crates: Miners' Gear, from the crates; below ground|race=Human,NightElf,Skyborne
turnin|Filthy Paws|qid=307|npc=Mountaineer Stormpike|map=Loch Modan|mapid=1432|x=24.7|y=18.1|race=Human,NightElf,Skyborne
accept|A Dark Threat Looms|qid=250|npc=Chief Engineer Hinderweir VII|map=Loch Modan|mapid=1432|x=45.9|y=13.6|note=Chief Engineer Hinderweir stands on top of the dam, up the ramp at its west end.
turnin|A Dark Threat Looms|qid=250|npc=Suspicious Barrel|map=Loch Modan|mapid=1432|x=55.9|y=13|note=Walk east along the dam, down its eastern ramp, then back west along the foot of the dam on the land side: two Dark Iron Sappers guard the barrel. Kill them, then open the barrel: it ends this quest and starts the next.
accept|A Dark Threat Looms|qid=199|npc=Suspicious Barrel|map=Loch Modan|mapid=1432|x=55.9|y=13|why=Starts at an object: Suspicious Barrel
turnin|A Dark Threat Looms|qid=199|npc=Chief Engineer Hinderweir VII|map=Loch Modan|mapid=1432|x=46|y=13.8
accept|Silver of the Waves|qid=86614|npc=Discarded Fishing Toolbox|map=Loch Modan|mapid=1432|x=48.1|y=39.7|era=1|why=Starts at an object: Discarded Fishing Toolbox|note=South along the west shore. The Discarded Fishing Toolbox lies on the loch bed at one of several places: east of Thelsamar (48.1,39.7), a little south-west of there (45.7,43.4), or at the south end of the loch (48.7,54.4 or 50.6,53.3). If it isn't at the arrow, try the next place. Click it for the quest; the Monogrammed Silver Hair Clip comes with it. Discarded Fishing Toolbox; underwater
turnin|Silver of the Waves|qid=86614|npc=Khara Deepwater|map=Loch Modan|mapid=1432|x=40.2|y=39.3|note=Khara Deepwater stands on the shore north-east of town, Jern Hornhelm by the inn.
accept|Ironband's Excavation|qid=436|npc=Jern Hornhelm|map=Loch Modan|mapid=1432|x=36.9|y=46.8
turnin|Ironband's Excavation|qid=436|npc=Magmar Fellhew|map=Loch Modan|mapid=1432|x=64.8|y=66.6|note=Round the south end of the loch and head east to the dig. Magmar Fellhew and Prospector Ironband stand together at its west edge.
accept|Gathering Idols|qid=297|npc=Magmar Fellhew|map=Loch Modan|mapid=1432|x=64.8|y=66.6
accept|Excavation Progress Report|qid=298|npc=Prospector Ironband|map=Loch Modan|mapid=1432|x=65.8|y=65.8
note|Collect Excavation Tools: Excavation Tools: open a pile at the dig|map=Loch Modan|mapid=1432|x=66|y=66.6|era=1|note=Stonesplinter Diggers, Geomancers and Berserk Troggs hold the dig east of Ironband; any of them can drop a Carved Stone Idol. Piles of Excavation Tools lie around the dig: open one and right-click the tools to start Excavation Tools, then gather six. Careful: Berserk Troggs (19-20) enrage below 40% health.
accept|Excavation Tools|qid=86613|note=Right-click the Excavation Tools
complete|Gathering Idols|qid=297|map=Loch Modan|mapid=1432|x=68|y=65.8|era=1|note=Collect 8 Carved Stone Idol from Berserk Trogg
complete|Excavation Tools|qid=86613|map=Loch Modan|mapid=1432|x=67.4|y=66.5|era=1|note=Collect 6 Excavation Tools
turnin|Gathering Idols|qid=297|npc=Magmar Fellhew|map=Loch Modan|mapid=1432|x=65|y=66.8
turnin|Excavation Tools|qid=86613|npc=Prospector Ironband|map=Loch Modan|mapid=1432|x=65.8|y=65.8
accept|Twisting the Knife|qid=86758|npc=Marek Ironheart|map=Loch Modan|mapid=1432|x=81.8|y=61.6|note=North-east to the lodge on the hill. Marek Ironheart stands inside, Daryl the Youngling outside. Marek Ironheart, inside
accept|Crocolisk Hunting|qid=385|npc=Marek Ironheart|map=Loch Modan|mapid=1432|x=81.8|y=61.6|note=Marek Ironheart: the loch crocolisks below the lodge
accept|A Hunter's Boast|qid=257|npc=Daryl the Youngling|map=Loch Modan|mapid=1432|x=83.3|y=65.2|note=Daryl the Youngling: 15 minutes
complete|A Hunter's Boast|qid=257|map=Loch Modan|mapid=1432|x=79.3|y=66.9|era=1|note=Mountain Buzzards circle the hills west and south of the lodge, back toward the dig. A Hunter's Boast runs for 15 minutes. Kill 6 Mountain Buzzard
turnin|A Hunter's Boast|qid=257|npc=Daryl the Youngling|map=Loch Modan|mapid=1432|x=83.3|y=65.2
accept|A Hunter's Challenge|qid=258|npc=Daryl the Youngling|map=Loch Modan|mapid=1432|x=83.3|y=65.2|note=12 minutes
complete|A Hunter's Challenge|qid=258|map=Loch Modan|mapid=1432|x=74.8|y=50.7|era=1|note=The Elder Mountain Boars roam the hills north-west of the lodge, along the east shore. A Hunter's Challenge runs for 12 minutes: kill five and go straight back to Daryl; the crocolisks come after. Kill 5 Elder Mountain Boar
turnin|A Hunter's Challenge|qid=258|npc=Daryl the Youngling|map=Loch Modan|mapid=1432|x=83.3|y=65.2
complete|Twisting the Knife|qid=86758|map=Loch Modan|mapid=1432|x=68.9|y=50.7|era=1|note=Back down to the east shore below the boars' hills: Daggerfang, a crocolisk, patrols it among the Loch Crocolisks. Collect Marek's Croc-Hunting Knife from Daggerfang: Marek's Croc-Hunting Knife: Daggerfang
complete|Crocolisk Hunting|qid=385|map=Loch Modan|mapid=1432|x=62.4|y=51.5|era=1|note=Collect 5 Crocolisk Meat from Loch Crocolisk: Crocolisk Meat: Loch Crocolisks; Collect 6 Crocolisk Skin from Loch Crocolisk
turnin|Twisting the Knife|qid=86758|npc=Marek Ironheart|map=Loch Modan|mapid=1432|x=81.8|y=61.6|note=Marek Ironheart, inside
turnin|Crocolisk Hunting|qid=385|npc=Marek Ironheart|map=Loch Modan|mapid=1432|x=81.8|y=61.6
turnin|Excavation Progress Report|qid=298|npc=Jern Hornhelm|map=Loch Modan|mapid=1432|x=37.1|y=47.4|note=Back west along the south shore to Thelsamar: Jern Hornhelm by the inn, then Thorgrum Borrelson with the gryphons on the west side of town, on the way south.
accept|Report to Ironforge|qid=301|npc=Jern Hornhelm|map=Loch Modan|mapid=1432|x=37.1|y=47.4|note=For Prospector Stormpike in Ironforge
note|Get the flight path at Thelsamar|npc=Thorgrum Borrelson|map=Loch Modan|mapid=1432|x=33.9|y=50.7
accept|Banner of the Fallen|qid=86585|npc=Mountaineer Ylva|map=Loch Modan|mapid=1432|x=31.6|y=86.1|note=South of Thelsamar, Ylva lies dead in the mouth of a trogg cave. Take her banner, raise it beside her and hold the spot: troggs come in waves from both sides, then Headsplitter. Careful: Stonevault Cave Hunters (36, elite) hold the pass just south of Ylva, toward the Badlands: stay by the banner and don't chase troggs south.
complete|Banner of the Fallen|qid=86585|map=Loch Modan|mapid=1432|x=31.7|y=86.3|era=1|note=Use Banner of Ironforge: Banner of Ironforge: raise it beside Ylva, then hold the spot until Headsplitter comes; Kill Headsplitter
goto|Algaz Station|map=Loch Modan|mapid=1432|x=23.5|y=75.6|era=1|radius=30|note=West to the dwarven post at the tunnel to Dun Morogh.
turnin|Banner of the Fallen|qid=86585|npc=Captain Rugelfuss|map=Loch Modan|mapid=1432|x=23.1|y=73.8|note=Captain Rugelfuss is inside the bunker at the tunnel post: go in by its door on the south-east side. Captain Rugelfuss, inside
goto|Thelsamar flight master|map=Loch Modan|mapid=1432|x=33.9|y=50.8|era=1|radius=30|note=You have the Ironforge flight path: back north to Thelsamar's gryphons, quicker than walking through the tunnel and across Dun Morogh.
fly|Ironforge
goto|Into Dun Morogh|map=Dun Morogh|mapid=1426|x=86|y=49.6|era=1|radius=30|note=Through the South Gate tunnel and west along the road to Ironforge. Know the Ironforge flight path already? Fly from Thelsamar instead: these two waypoints drop once you are in the city.
goto|Into Ironforge|map=Ironforge|mapid=1455|x=21.6|y=77.8|era=1|radius=30
note|Get the flight path at Ironforge|npc=Gryth Thurden|map=Ironforge|mapid=1455|x=55.2|y=48|note=Gryth Thurden keeps the gryphons in the Great Forge; Prospector Stormpike is in the Hall of Explorers, north-east of it, on the way to the tram in Tinker Town.
train|Train at your class trainer|map=Ironforge|mapid=1455|x=52.3|y=15.3|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|Report to Ironforge|qid=301|npc=Prospector Stormpike|map=Ironforge|mapid=1455|x=74.2|y=12.4|note=Prospector Stormpike, Hall of Explorers
goto|Tram to Stormwind|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30
goto|The road east to Redridge|map=Elwynn Forest|mapid=1429|x=65.8|y=74|era=1|radius=30|note=From the tram, leave Stormwind by the main gate and follow the road through Goldshire and east through Elwynn to Redridge.
complete|The Tome of Divinity|qid=1786|map=Elwynn Forest|mapid=1429|x=72.6|y=51.4|era=1|note=From the bridge, head north to Stone Cairn Lake. Henze Faulk lies south of the lake: use the Symbol of Life on him. The Defias Rogue Wizards around him carry the Defias Script. Use Symbol of Life: Use the Symbol of Life on Henze Faulk|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1786|npc=Henze Faulk|map=Elwynn Forest|mapid=1429|x=72.5|y=51.4|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1787|npc=Henze Faulk|map=Elwynn Forest|mapid=1429|x=72.5|y=51.4|race=Human|class=PALADIN
complete|The Tome of Divinity|qid=1787|map=Elwynn Forest|mapid=1429|x=71.7|y=52|era=1|note=Collect Defias Script from Defias Bodyguard: Defias Script: Defias Rogue Wizards|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1787|npc=Henze Faulk|map=Elwynn Forest|mapid=1429|x=72.5|y=51.4|race=Human|class=PALADIN|note=Henze Faulk is already raised: take the next part of The Tome of Divinity from him, south of Stone Cairn Lake. The Defias Rogue Wizards around him carry the Defias Script.
complete|The Tome of Divinity|qid=1787|map=Elwynn Forest|mapid=1429|x=71.7|y=52|era=1|note=Collect Defias Script from Defias Bodyguard: Defias Script: Defias Rogue Wizards|race=Human|class=PALADIN
accept|Encroaching Gnolls|qid=244|npc=Guard Parker|map=Redridge Mountains|mapid=1433|x=10.3|y=71.4|note=The road crosses into Redridge at Three Corners. Guard Parker walks around the crossroads. Guard Parker walks around Three Corners: look inside the circle on the map
note|Get the flight path at Lakeshire|npc=Ariena Stormfeather|map=Redridge Mountains|mapid=1433|x=25.4|y=59.5|note=Follow the road along the south shore of Lake Everstill to the gryphon master. Deputy Feldon stands by the road next to her.
turnin|Encroaching Gnolls|qid=244|npc=Deputy Feldon|map=Redridge Mountains|mapid=1433|x=25.4|y=59.9
accept|Show of Force|qid=98407|npc=Deputy Feldon|map=Redridge Mountains|mapid=1433|x=25.4|y=59.9
accept|Assessing the Threat|qid=246|npc=Deputy Feldon|map=Redridge Mountains|mapid=1433|x=25.4|y=59.9
accept|Hilary's Necklace|qid=3741|npc=Shawn|map=Redridge Mountains|mapid=1433|x=24.1|y=53.5|note=Cross the long bridge north into town: Shawn and Hilary play by the shore at its north end, Foreman Oslow stands there too, Verner Osgood by the smithy, Magistrate Solomon in the town hall, Dockmaster Baren on the docks, Wiley the Black upstairs in the inn and Darcy and Chef Breanna inside it.
accept|The Lost Tools|qid=125|npc=Foreman Oslow|map=Redridge Mountains|mapid=1433|x=27|y=48.9
accept|The Price of Shoes|qid=118|npc=Verner Osgood|map=Redridge Mountains|mapid=1433|x=25.9|y=47.6|note=Verner Osgood: for Smith Argus in Goldshire
accept|Messenger to Stormwind|qid=120|npc=Magistrate Solomon|map=Redridge Mountains|mapid=1433|x=25|y=44.5|note=Magistrate Solomon, in the town hall: for General Marcus Jonathan in Stormwind
accept|Selling Fish|qid=127|npc=Dockmaster Baren|map=Redridge Mountains|mapid=1433|x=22.7|y=47.1
turnin|The Defias Brotherhood|qid=65|npc=Wiley the Black|map=Redridge Mountains|mapid=1433|x=21.4|y=45.3|note=Wiley the Black, in the inn; upstairs
accept|The Defias Brotherhood|qid=132|npc=Wiley the Black|map=Redridge Mountains|mapid=1433|x=21.4|y=45.3
accept|A Free Lunch|qid=129|npc=Darcy|map=Redridge Mountains|mapid=1433|x=21.5|y=45.1|note=Darcy, inside
accept|Redridge Goulash|qid=92|npc=Chef Breanna|map=Redridge Mountains|mapid=1433|x=17.6|y=44.1|note=Chef Breanna, inside
turnin|A Free Lunch|qid=129|npc=Guard Parker|map=Redridge Mountains|mapid=1433|x=10.5|y=71.4|note=West along the road to Three Corners first; the gnolls are on the way back east. Guard Parker walks around Three Corners: look inside the circle on the map
accept|Visit the Herbalist|qid=130|npc=Guard Parker|map=Redridge Mountains|mapid=1433|x=10.5|y=71.4
complete|Show of Force|qid=98407|map=Redridge Mountains|mapid=1433|x=10.9|y=67.4|note=Redridge Mongrels and Thrashers hold the hills east of Three Corners, north of the road; Poachers camp south of the road. Great Goretusks root around the same hills and Dire Condors circle south of the lake; Tarantulas crawl round Three Corners. Collect 5 Spiked Collar from Redridge Thrasher: Spiked Collar: Redridge Thrashers
complete|Assessing the Threat|qid=246|map=Redridge Mountains|mapid=1433|x=10.5|y=66.6|note=Kill 10 Redridge Mongrel; Kill 6 Redridge Poacher
complete|Redridge Goulash|qid=92|map=Redridge Mountains|mapid=1433|x=23.2|y=79.3|note=Collect 5 Great Goretusk Snout from Great Goretusk; Collect 5 Tough Condor Meat from Dire Condor; Collect 5 Crisp Spider Meat from Tarantula: Crisp Spider Meat: Tarantulas
turnin|Assessing the Threat|qid=246|npc=Deputy Feldon|map=Redridge Mountains|mapid=1433|x=25.5|y=60.2|note=East along the road to the gryphon master; Deputy Feldon stands beside her.
turnin|Show of Force|qid=98407|npc=Deputy Feldon|map=Redridge Mountains|mapid=1433|x=25.5|y=60.2
complete|The Lost Tools|qid=125|map=Redridge Mountains|mapid=1433|x=36.2|y=54.8|note=Back toward town, swim east from the bridge into Lake Everstill; the chest lies on the lake bed beside a sunken boat. Murloc Flesheaters and Tidecallers line the south shore around it: any of them can carry a Spotted Sunfish. Careful: Lake Threshers, level 25 elites, swim in the lake: keep your distance from them while you dive for the chest. Collect Oslow's Toolbox from Sunken Chest: Oslow's Toolbox; underwater
complete|Selling Fish|qid=127|map=Redridge Mountains|mapid=1433|x=35.7|y=55.6|note=Collect 10 Spotted Sunfish from Murloc Flesheater
complete|Hilary's Necklace|qid=3741|map=Redridge Mountains|mapid=1433|x=33.1|y=54.3|note=Then west under the bridge: a Glinting Mud mound on the lake bed beside town holds the necklace. Only one mound shows at a time, anywhere from under the dock to past the bridge. Collect Hilary's Necklace from Glinting Mud: Hilary's Necklace; underwater
turnin|Hilary's Necklace|qid=3741|npc=Hilary|map=Redridge Mountains|mapid=1433|x=24|y=53.5|note=Through town east to west: Hilary and Foreman Oslow at the north end of the bridge, Dockmaster Baren on the docks, then Martie Jainrose's garden at the west end; Darcy and Chef Breanna are in the inn.
turnin|The Lost Tools|qid=125|npc=Foreman Oslow|map=Redridge Mountains|mapid=1433|x=27|y=48.9
accept|The Everstill Bridge|qid=89|npc=Foreman Oslow|map=Redridge Mountains|mapid=1433|x=27|y=48.9|note=Its pikes and rivets come from the gnolls north of the lake, on the loop after Westfall
turnin|Selling Fish|qid=127|npc=Dockmaster Baren|map=Redridge Mountains|mapid=1433|x=22.7|y=47.1
turnin|Visit the Herbalist|qid=130|npc=Martie Jainrose|map=Redridge Mountains|mapid=1433|x=16.8|y=46.2
accept|Delivering Daffodils|qid=131|npc=Martie Jainrose|map=Redridge Mountains|mapid=1433|x=16.8|y=46.2
turnin|Delivering Daffodils|qid=131|npc=Darcy|map=Redridge Mountains|mapid=1433|x=21.5|y=45.1|note=Darcy, inside
turnin|Redridge Goulash|qid=92|npc=Chef Breanna|map=Redridge Mountains|mapid=1433|x=17.6|y=44.1|note=Chef Breanna, inside
accept|Murloc Poachers|qid=150|npc=Dockmaster Baren|map=Redridge Mountains|mapid=1433|x=22.4|y=47.2|note=From level 20 Dockmaster Baren gives Murloc Poachers: take it now if he offers it (otherwise on the last Lakeshire stop). Its murlocs are for your next Redridge visit, at about 24. Dockmaster Baren, on the docks
goto|Goldshire|map=Elwynn Forest|mapid=1429|x=42.1|y=65.9|era=1|radius=30|note=West out of Redridge by Three Corners and along the road through Elwynn to Goldshire.
turnin|The Price of Shoes|qid=118|npc=Smith Argus|map=Elwynn Forest|mapid=1429|x=42.1|y=65.9|note=Smith Argus works at the Goldshire smithy.
accept|Return to Verner|qid=119|npc=Smith Argus|map=Elwynn Forest|mapid=1429|x=42.1|y=65.9
turnin|Messenger to Stormwind|qid=120|npc=General Marcus Jonathan|map=Stormwind|mapid=1453|x=69.1|y=82.7|note=No Defias Brotherhood from Wiley (it starts with Gryan Stoutmantle's letter in Westfall): skip Westfall. North along the road from Goldshire to Stormwind: General Marcus Jonathan sits on his horse at the far end of the bridge outside the main gate. Then the gryphons in the Trade District, back to Lakeshire. If General Marcus Jonathan isn't at the arrow, he is walking his horse along the Valley of Heroes nearby: look along the avenue or wait a moment. General Marcus Jonathan, outside the main gate
accept|Messenger to Stormwind|qid=121|npc=General Marcus Jonathan|map=Stormwind|mapid=1453|x=69.1|y=82.6
fly|Lakeshire
goto|Sentinel Hill|map=Westfall|mapid=1436|x=59.9|y=19.4|era=1|radius=30|note=West through Westbrook into Westfall.
turnin|The Defias Brotherhood|qid=132|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|note=Down the road to Sentinel Hill. Gryan Stoutmantle stands at the top of the stone tower.
accept|The Defias Brotherhood|qid=135|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|note=For Master Mathias Shaw in Stormwind
accept|The People's Militia|qid=14|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5
accept|Moonbrook Espionage|qid=92747|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2
goto|Sentinel Hill flight master|map=Westfall|mapid=1436|x=56.6|y=52.6|era=1|radius=30
fly|Stormwind
turnin|The Defias Brotherhood|qid=135|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.9|note=Master Mathias Shaw is upstairs in the SI:7 building in Old Town: the stairs are hard to see at first. General Marcus Jonathan sits on his horse at the far end of the bridge outside the main gate, then back to the gryphons in the Trade District. If General Marcus Jonathan isn't at the arrow, he is walking his horse along the Valley of Heroes nearby: look along the avenue or wait a moment. Master Mathias Shaw, SI:7; upstairs
accept|The Defias Brotherhood|qid=141|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=71
turnin|Messenger to Stormwind|qid=120|npc=General Marcus Jonathan|map=Stormwind|mapid=1453|x=69.3|y=82.3|note=General Marcus Jonathan, outside the main gate
accept|Messenger to Stormwind|qid=121|npc=General Marcus Jonathan|map=Stormwind|mapid=1453|x=69.3|y=82.3
fly|Sentinel Hill
turnin|The Defias Brotherhood|qid=141|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|note=Gryan Stoutmantle, at the top of the tower
accept|The Defias Brotherhood|qid=142|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5
complete|The People's Militia|qid=14|map=Westfall|mapid=1436|x=52.8|y=73.5|era=1|note=Defias Pathstalkers and Knuckledusters walk Moonbrook; Highwaymen (level 17) patrol the hills south and east of it in pairs: pull them apart. The Deadmines entrance in the smithy is a group dungeon. Careful: The camps in the hills hold mixed groups of Defias, so it is easy to pull more than one at a time if you are low level. Kill 5 Defias Pathstalker; Kill 5 Defias Knuckleduster; Kill 15 Defias Highwayman
complete|Moonbrook Espionage|qid=92747|map=Westfall|mapid=1436|x=45.3|y=70.2|era=1|note=Collect 8 Suspicious Industrial Supplies from Suspicious Crate: Suspicious Industrial Supplies, from the crates around Moonbrook
complete|The Defias Brotherhood|qid=142|map=Westfall|mapid=1436|x=45.1|y=69.3|era=1|note=South along the road to Moonbrook. The Defias Messenger starts in front of the Moonbrook smithy and walks north to the Gold Coast Quarry and the back of the Jangolode Mine, then back: look along his road. Slow him when he runs at 30% health. Collect A Mysterious Message from Defias Messenger: A Mysterious Message: the Defias Messenger
note|Collect Half Pendant of Aquatic Endurance from Strange Lockbox: Half Pendant of Aquatic Endurance: the Strange Lockbox|map=Westfall|mapid=1436|x=17.9|y=33|era=1|race=NightElf,Skyborne|class=DRUID|note=Druids on Trial of the Sea Lion: from the Gold Coast Quarry, west to the shore and north along it. The Strange Lockbox lies on the sea floor off the coast (about 18,33); then back south along the coast to the lighthouse.
accept|The Coastal Menace|qid=104|npc=Captain Grayson|map=Westfall|mapid=1436|x=30.1|y=85.8|note=South-west from Moonbrook to the lighthouse on the point: Captain Grayson waits on its steps. Old Murk-Eye walks the beach and the shallows north-east of it among the murlocs: pull him away from the Oracles.
complete|The Coastal Menace|qid=104|map=Westfall|mapid=1436|x=33.7|y=83.9|note=Collect Scale of Old Murk-Eye from Old Murk-Eye: Scale of Old Murk-Eye: Old Murk-Eye, on the beach north-east of the lighthouse
turnin|The Coastal Menace|qid=104|npc=Captain Grayson|map=Westfall|mapid=1436|x=30.1|y=85.8
accept|Keeper of the Flame|qid=103|npc=Captain Grayson|map=Westfall|mapid=1436|x=30.1|y=85.8|note=Kept five Flasks of Oil from Westfall's Harvest Watchers? Captain Grayson takes them for his lighthouse fire.
turnin|Keeper of the Flame|qid=103|npc=Captain Grayson|map=Westfall|mapid=1436|x=30.1|y=85.8
turnin|The Defias Brotherhood|qid=142|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|note=Back north up the road to Sentinel Hill. The Defias Traitor waits at the foot of the tower ramp; if he is missing, someone is escorting him and he is back within minutes.
accept|The Defias Brotherhood|qid=155|npc=The Defias Traitor|map=Westfall|mapid=1436|x=55.6|y=47.4
turnin|The People's Militia|qid=14|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5
turnin|Moonbrook Espionage|qid=92747|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2
accept|Explosive Consultation|qid=92748|npc=Alba Fairmoon|map=Westfall|mapid=1436|x=52.6|y=53.2
complete|The Defias Brotherhood|qid=155|map=Westfall|mapid=1436|x=55.7|y=47.5|era=1|note=Stay with the traitor as he walks south to Moonbrook; he does not stop for fights, so clear what follows him. His walk ends at the Defias hideout below Moonbrook. Escort The Defias Traitor to discover where VanCleef is hiding: The Defias Traitor, at the foot of the tower ramp
turnin|The Defias Brotherhood|qid=155|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|note=Back north to Gryan Stoutmantle. For your The Deadmines run he then sends you after Edwin VanCleef, and Scout Riell, beside him at the top of the tower, wants Red Silk Bandanas. Look for a group now if you have none yet.
accept|The Defias Brotherhood|qid=166|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5
accept|Red Silk Bandanas|qid=214|npc=Scout Riell|map=Westfall|mapid=1436|x=56.6|y=47.3|note=Scout Riell, at the top of the tower
goto|The Deadmines|map=Westfall|mapid=1436|x=42.5|y=71.7|era=1|radius=30|note=The Deadmines is a dungeon for a group of five, about levels 17 to 24, and a full run takes about an hour. Its door is the mine below Moonbrook, where the traitor led you: the portal is at the far end of the mine's tunnels. Inside: the Defias drop the Red Silk Bandanas, and Edwin VanCleef waits on the ship at the end. Open the Unsent Letter he drops: its quest goes to Stormwind, where this guide hands it in.
complete|Red Silk Bandanas|qid=214|map=Westfall|mapid=1436|x=42.8|y=72.1|era=1|note=Collect 10 Red Silk Bandana from Defias Digger: Red Silk Bandana: the Defias
complete|The Defias Brotherhood|qid=166|note=Head of VanCleef: The Defias Brotherhood: Edwin VanCleef
turnin|The Defias Brotherhood|qid=166|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|note=Out of the mine and north up the road to Sentinel Hill: Gryan Stoutmantle stands at the top of the tower.
turnin|Red Silk Bandanas|qid=214|npc=Scout Riell|map=Westfall|mapid=1436|x=56.6|y=47.3|note=Scout Riell keeps watch at the top of the Sentinel Hill tower.
fly|Lakeshire
turnin|The Defias Brotherhood|qid=155|npc=Gryan Stoutmantle|map=Westfall|mapid=1436|x=56.2|y=47.5|note=Back north to Gryan Stoutmantle and the gryphons.
fly|Lakeshire
turnin|Return to Verner|qid=119|npc=Verner Osgood|map=Redridge Mountains|mapid=1433|x=25.8|y=47.3|note=From the gryphons, over the bridge into town: Verner Osgood by the smithy, Magistrate Solomon in the town hall.
accept|Underbelly Scales|qid=122|npc=Verner Osgood|map=Redridge Mountains|mapid=1433|x=25.7|y=47.4
accept|A Baying of Gnolls|qid=124|npc=Verner Osgood|map=Redridge Mountains|mapid=1433|x=25.7|y=47.4
turnin|Messenger to Stormwind|qid=121|npc=Magistrate Solomon|map=Redridge Mountains|mapid=1433|x=25|y=44.5|note=Magistrate Solomon, in the town hall
complete|A Baying of Gnolls|qid=124|map=Redridge Mountains|mapid=1433|x=17.1|y=36.1|note=Redridge Brutes and Mystics hold the hills north and north-west of town; both carry the Iron Pikes and Rivets. Black Dragon Whelps nest in the same hills. Careful: The whelps cast Fireball from range, and the gnolls run for help at low health. Kill 10 Redridge Brute; Kill 8 Redridge Mystic
complete|The Everstill Bridge|qid=89|map=Redridge Mountains|mapid=1433|x=16.6|y=35.3|note=Collect 5 Iron Pike from Redridge Mystic; Collect 5 Iron Rivet from Redridge Mystic
complete|Underbelly Scales|qid=122|map=Redridge Mountains|mapid=1433|x=18.7|y=35.2|note=Collect 6 Underbelly Whelp Scale from Black Dragon Whelp: Underbelly Whelp Scale: Black Dragon Whelps
turnin|A Baying of Gnolls|qid=124|npc=Verner Osgood|map=Redridge Mountains|mapid=1433|x=25.7|y=47|note=Back down into town: Verner Osgood by the smithy, Foreman Oslow at the north end of the bridge, Dockmaster Baren on the docks.
turnin|Underbelly Scales|qid=122|npc=Verner Osgood|map=Redridge Mountains|mapid=1433|x=25.7|y=47
turnin|The Everstill Bridge|qid=89|npc=Foreman Oslow|map=Redridge Mountains|mapid=1433|x=26.8|y=48.6
accept|Murloc Poachers|qid=150|npc=Dockmaster Baren|map=Redridge Mountains|mapid=1433|x=22.7|y=47.1|note=Dockmaster Baren, on the docks: the murlocs are for your next Redridge visit
goto|Lakeshire flight master|map=Redridge Mountains|mapid=1433|x=25.5|y=59.4|radius=30|note=Back to Auberdine for Darkshore's southern loops: the gryphon to Stormwind, then the boat from the harbour. The hearthstone is bound in Auberdine since the first Darkshore visit, and these steps drop once you are in Darkshore.
fly|Stormwind
turnin|Explosive Consultation|qid=92748|npc=Sprite Jumpsprocket|map=Stormwind|mapid=1453|x=61.8|y=30.8|note=Sprite Jumpsprocket, Dwarven District
turnin|Expanding Horizons|qid=97914|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=Baros Alexston stands at the east side of Cathedral Square, on the way from the Dwarven District to the harbour. Baros Alexston: Thundris' letter from Auberdine
accept|Making Do|qid=97926|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=For Thundris Windweaver, where the boat lands
accept|Making Do|qid=97926|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=Thundris' letter is already with Baros Alexston: his reply waits at the east side of Cathedral Square. For Thundris Windweaver, where the boat lands
goto|Cathedral of Light|map=Stormwind|mapid=1453|x=50.5|y=47.5|radius=30|race=Human|class=PALADIN|note=Gazin Tenorm and Duthorian Rall are in the Cathedral of Light, on Cathedral Square, on the way to the harbour.
turnin|The Tome of Divinity|qid=1787|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1788|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1788|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.4|y=47.1|note=Duthorian Rall: Redemption|race=Human|class=PALADIN
train|Train at your class trainer|map=Stormwind|mapid=1453|x=51.2|y=45.9|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK|note=Train on the way to the harbour: Old Town (Warriors, Rogues), the Cathedral of Light (Paladins, Priests), the Mage Quarter (Mages, Warlocks), the Dwarven District (Hunters).
turnin|The Unsent Letter|qid=373|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.4|y=47.9|note=Baros Alexston, the city architect, is on your way west to the harbour. His next errand, Bazil Thredd, leads into the Stockade: it is for a Stockade run at about 29, so leave it unless you chose that dungeon.
accept|Bazil Thredd|qid=389|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.4|y=47.9|note=For your Stockade run, later in Stormwind: keep it until then. Baros Alexston: for Warden Thelwater, at the Stockade's gate
accept|The Corruption Abroad|qid=3765|npc=Argos Nightwhisper|map=Stormwind|mapid=1453|x=36.2|y=67.2|note=On the way to the harbour: Argos Nightwhisper's message goes to Gershala Nightwhisper in Auberdine, beside Terenthis, where the boat lands.
goto|Boat to Auberdine|map=Stormwind|mapid=1453|x=22.7|y=56.7|radius=30
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_03_DARKSHORE_RETURN|title=Darkshore|bracket=20-30|faction=Alliance|levels=21-23|zone=Darkshore|confidence=external|source=polestar|next=AP_ALLIANCE_06_ASHENVALE
turnin|Making Do|qid=97926|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=From the dock (or the inn, if you used your Hearthstone), up to the north end of the village first (Thundris Windweaver, Alanndarian Nightsong by the moonwell, Archaeologist Hollee), then down the main street: the WANTED poster outside the inn, Terenthis at its east end, where the road leaves south. Sentinel Selarin (Trek to Ashenvale) is beside Terenthis only for a few minutes at a time: she comes shortly after someone hands in Volcor's escort and leaves again about 5 minutes later. If she isn't there, don't wait: the guide offers her quest again when you hand in Volcor's escort to Terenthis yourself. Changing layer can also find her. Thundris Windweaver, north end of the village: Baros Alexston's reply
accept|Gathering the Cure|qid=6123|npc=Alanndarian Nightsong|map=Darkshore|mapid=1439|x=37.6|y=40.6|race=NightElf,Skyborne|class=DRUID
accept|The Absent Minded Prospector|qid=729|npc=Archaeologist Hollee|map=Darkshore|mapid=1439|x=37.4|y=41.8
accept|WANTED: Murkdeep!|qid=4740|npc=WANTED: Murkdeep!|map=Darkshore|mapid=1439|x=37.2|y=44.3|why=Starts at an object: WANTED: Murkdeep!|note=The WANTED poster
turnin|The Corruption Abroad|qid=3765|npc=Gershala Nightwhisper|map=Darkshore|mapid=1439|x=38.3|y=43.1|note=Gershala Nightwhisper, a short walk west of Terenthis: Argos's message from Stormwind
accept|A Lost Master|qid=986|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5
accept|Trek to Ashenvale|qid=990|npc=Sentinel Selarin|map=Darkshore|mapid=1439|x=39.2|y=43.5|note=Sentinel Selarin, beside Terenthis if she is there: for Raene Wolfrunner in Astranaar, in the next guide
complete|Gathering the Cure|qid=6123|map=Darkshore|mapid=1439|x=37.3|y=43.8|era=1|note=On the way south to the Grove: the Lunar Fungal Blooms grow in the moonkin caves in the hills just east of Auberdine, a short way off the road; the moonkin there are irritable. Earthroot needs Herbalism: herbalists pick it all over Darkshore, anyone else brings it from Stormwind (Maria Lumere) or the Auction House. Collect 5 Earthroot; Collect 12 Lunar Fungus from Lunar Fungal Bloom|race=NightElf,Skyborne|class=DRUID
turnin|Grove of the Ancients|qid=952|npc=Onu|map=Darkshore|mapid=1439|x=43.5|y=76.3|race=NightElf
turnin|Onu|qid=948|npc=Onu|map=Darkshore|mapid=1439|x=43.5|y=76.3|note=Onu is the ancient at the Grove; Arbal and Kerlonian Evershade sleep beside him.
accept|The Master's Glaive|qid=944|npc=Onu|map=Darkshore|mapid=1439|x=43.5|y=76.3
complete|Buzzbox 525|qid=1003|map=Darkshore|mapid=1439|x=41.1|y=81.3|era=1|note=Grizzled Thistle Bears roam the hills around the Grove; Buzzbox 525 stands west of it among them. Collect 4 Grizzled Scalp from Grizzled Thistle Bear: Grizzled Scalps
turnin|Buzzbox 525|qid=1003|npc=Buzzbox 525|map=Darkshore|mapid=1439|x=41.3|y=80.6
complete|A Lost Master|qid=986|map=Darkshore|mapid=1439|x=39.9|y=81.4|era=1|note=Moonstalker Sires prowl the woods around the glaive. The Twilight Tome is at the bottom of the crater, and the Phial of Scrying makes the Scrying Bowl that takes Onu's quest. Collect 5 Fine Moonstalker Pelt from Moonstalker Sire: Fine Moonstalker Pelts
accept|The Powers Below|qid=968|note=Only if a Disciple or Thug dropped Book: The Powers Below: right-click it
complete|The Master's Glaive|qid=944|map=Darkshore|mapid=1439|x=38.5|y=86.5|era=1|note=Use Phial of Scrying; Enter the Master's Glaive
turnin|The Master's Glaive|qid=944|npc=Scrying Bowl|map=Darkshore|mapid=1439|x=38.4|y=86.3|note=The Scrying Bowl
accept|The Twilight Camp|qid=949|npc=Scrying Bowl|map=Darkshore|mapid=1439|x=38.4|y=86.3|why=Starts at an object: Scrying Bowl
turnin|The Twilight Camp|qid=949|npc=Twilight Tome|map=Darkshore|mapid=1439|x=38.5|y=86|note=The Twilight Tome
accept|Return to Onu|qid=950|npc=Twilight Tome|map=Darkshore|mapid=1439|x=38.5|y=86|why=Starts at an object: Twilight Tome
accept|It's All Fun and Games Until...|qid=98042|npc=Twilight Tome|map=Darkshore|mapid=1439|x=38.5|y=86|why=Starts at an object: Twilight Tome|note=The Twilight Tome, once it has The Twilight Camp
complete|It's All Fun and Games Until...|qid=98042|map=Darkshore|mapid=1439|x=38.5|y=86.1|era=1|note=Collect Peerless Eye from Twilight Thug: Peerless Eye: Twilight Disciples and Thugs
accept|Therylune's Escape|qid=945|npc=Therylune|map=Darkshore|mapid=1439|x=38.6|y=87.3|note=Therylune stands on the north side of the crater: escort her out of the glaive. Therysil takes the turn-in in Ashenvale.
complete|Therylune's Escape|qid=945|note=Escort Therylune away from the Master's Glaive: Escort her out of the glaive; Therysil takes the turn-in in Ashenvale
turnin|The Absent Minded Prospector|qid=729|npc=Prospector Remtravel|map=Darkshore|mapid=1439|x=35.7|y=83.8|note=Remtravel's Excavation lies on the coast south of Murkdeep's beach. Protect the prospector while he searches for the fossil. Careful: Ambushers appear as he passes certain spots: a scout comes out from under the board ramp, and more scouts come out when he checks the tent.
accept|The Absent Minded Prospector|qid=731|npc=Prospector Remtravel|map=Darkshore|mapid=1439|x=35.7|y=83.8
complete|The Absent Minded Prospector|qid=731|note=Escort Prospector Remtravel
accept|Beached Sea Creature|qid=4733|npc=Beached Sea Creature|map=Darkshore|mapid=1439|x=31.6|y=87.6|why=Starts at an object: Beached Sea Creature|note=Murkdeep camps on the beach west of the glaive: kill the murlocs at the camp fire; he comes in the third wave with his hound. Four beached remains lie on the beaches west and south-west of Remtravel's Excavation: take them on the way north to his camp.
accept|Beached Sea Turtle|qid=4732|npc=Beached Sea Turtle|map=Darkshore|mapid=1439|x=31.2|y=85.7|why=Starts at an object: Beached Sea Turtle
accept|Beached Sea Turtle|qid=4731|npc=Beached Sea Turtle|map=Darkshore|mapid=1439|x=31.6|y=83.9|why=Starts at an object: Beached Sea Turtle
accept|Beached Sea Creature|qid=4730|npc=Beached Sea Creature|map=Darkshore|mapid=1439|x=32.5|y=81|why=Starts at an object: Beached Sea Creature
complete|WANTED: Murkdeep!|qid=4740|map=Darkshore|mapid=1439|x=36.4|y=76.5|era=1|note=Kill Murkdeep
turnin|Return to Onu|qid=950|npc=Onu|map=Darkshore|mapid=1439|x=43.5|y=76.3
accept|Mathystra Relics|qid=951|npc=Onu|map=Darkshore|mapid=1439|x=43.5|y=76.3
accept|Swelling Forces|qid=98013|npc=Arbal|map=Darkshore|mapid=1439|x=43.7|y=76.5
accept|Beached Sea Creature|qid=4728|npc=Beached Sea Creature|map=Darkshore|mapid=1439|x=36.2|y=71.3|why=Starts at an object: Beached Sea Creature|race=Dwarf,Gnome,Human,Skyborne|note=On the way north to Auberdine, the last Beached Sea Creature lies on the shore west of the Grove.
turnin|Beached Sea Turtle|qid=4731|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|note=Follow the road north.
turnin|Beached Sea Creature|qid=4733|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Beached Sea Turtle|qid=4732|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Beached Sea Creature|qid=4730|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Beached Sea Creature|qid=4728|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|race=Dwarf,Gnome,Human,Skyborne
accept|Holy Diver|qid=87760|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6|note=Holy Diver: Gwennyth Bly'Leggonde offers it once all nine beached remains are handed in
turnin|WANTED: Murkdeep!|qid=4740|npc=Sentinel Glynda Nal'Shea|map=Darkshore|mapid=1439|x=37.6|y=43.4
accept|Unrequited Love|qid=98461|npc=Archaeologist Hollee|map=Darkshore|mapid=1439|x=37.4|y=41.8
turnin|The Absent Minded Prospector|qid=731|npc=Archaeologist Hollee|map=Darkshore|mapid=1439|x=37.4|y=41.8
turnin|Gathering the Cure|qid=6123|npc=Alanndarian Nightsong|map=Darkshore|mapid=1439|x=37.6|y=40.6|race=NightElf,Skyborne|class=DRUID
accept|Curing the Sick|qid=6124|npc=Alanndarian Nightsong|map=Darkshore|mapid=1439|x=37.6|y=40.6|note=She gives you the Curative Animal Salve|race=NightElf,Skyborne|class=DRUID
turnin|It's All Fun and Games Until...|qid=98042|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1
turnin|A Lost Master|qid=986|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5
accept|A Lost Master|qid=993|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5
accept|Researching the Corruption|qid=1275|npc=Gershala Nightwhisper|map=Darkshore|mapid=1439|x=38.3|y=43.1|note=For your Blackfathom Deeps run, on the Zoram Strand in the next guide: Gershala Nightwhisper stands a short walk west of Terenthis.
complete|Swelling Forces|qid=98013|map=Darkshore|mapid=1439|x=57.7|y=24.4|era=1|note=Kill 12 Stormscale Myrmidon; Kill 8 Stormscale Sorceress
complete|Mathystra Relics|qid=951|map=Darkshore|mapid=1439|x=58.5|y=24.3|era=1|note=Follow the coast north-east to the Ruins of Mathystra. Mathystra Relics lie among the ruins; Stormscale Myrmidons, Sorceresses and Warriors hold them, and Stormscale Beastmistresses walk the shore. Careful: Baron Marinous, an elite naga (21), walks the ruins among them: pull the naga away from him, or fight him at full health. Collect 6 Mathystra Relic: Mathystra Relics
complete|Swelling Forces|qid=98013|map=Darkshore|mapid=1439|x=58.5|y=23.6|era=1|note=Kill 12 Stormscale Myrmidon; Kill 8 Stormscale Sorceress
accept|Gyromast's Retrieval|qid=2098|npc=Gelkak Gyromast|map=Darkshore|mapid=1439|x=56.6|y=13.5|note=Gelkak Gyromast hides on the little island off the ruins. The key pieces drop from Giant Foreststriders (top), Greymist murlocs (middle) and Raging Reef Crawlers (bottom).
complete|Gyromast's Retrieval|qid=2098|map=Darkshore|mapid=1439|x=58.4|y=14.2|era=1|note=Collect Top of Gelkak's Key from Giant Foreststrider; Collect Bottom of Gelkak's Key from Raging Reef Crawler; Collect Middle of Gelkak's Key from Greymist Oracle: Underwater
turnin|Gyromast's Retrieval|qid=2098|npc=Gelkak Gyromast|map=Darkshore|mapid=1439|x=56.6|y=13.5
note|Collect Half Pendant of Aquatic Agility from Strange Lockbox: Half Pendant of Aquatic Agility: the Strange Lockbox under the water off the north coast, west of the ruins|map=Darkshore|mapid=1439|x=48.8|y=11.3|era=1|race=NightElf,Skyborne|class=DRUID
complete|Swelling Forces|qid=98013|map=Darkshore|mapid=1439|x=57.6|y=17.2|era=1|note=Kill 12 Stormscale Myrmidon; Kill 8 Stormscale Sorceress; Kill 6 Stormscale Warrior
complete|Holy Diver|qid=87760|map=Darkshore|mapid=1439|x=51.1|y=14.9|era=1|note=Collect Rod of Deep Dominion from Stormscale Beastmistress: Rod of Deep Dominion: Stormscale Beastmistress
turnin|Holy Diver|qid=87760|npc=Gwennyth Bly'Leggonde|map=Darkshore|mapid=1439|x=36.5|y=45.6
turnin|Mathystra Relics|qid=951|npc=Onu|map=Darkshore|mapid=1439|x=43.5|y=76.3|note=Onu, at the Grove
turnin|Swelling Forces|qid=98013|npc=Arbal|map=Darkshore|mapid=1439|x=43.7|y=76.5
turnin|A Lost Master|qid=993|npc=Volcor|map=Darkshore|mapid=1439|x=44.9|y=85.3|note=Blackwood Den is in the hills east of the Master's Glaive. Volcor, inside Blackwood Den
complete|Curing the Sick|qid=6124|map=Darkshore|mapid=1439|x=43.5|y=83.4|era=1|note=Use Curative Animal Salve; Kill 10 Sickly Deer: Sickly Deer: use the Curative Animal Salve on them; they roam all of Darkshore|race=NightElf,Skyborne|class=DRUID
accept|Escape Through Force|qid=994|npc=Volcor|map=Darkshore|mapid=1439|x=44.9|y=85.3|note=Help Volcor back to the road; he fights on his way out. Terenthis takes the escort in Auberdine on the next visit there.
complete|Escape Through Force|qid=994|map=Darkshore|mapid=1439|x=41.7|y=81.5|era=1|note=Help Volcor to the road: His walk ends at the road, where Grimclaw waits
turnin|Escape Through Force|qid=994|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|class=DRUID|note=No Trek to Ashenvale yet? Give it a minute after the hand-in: Sentinel Selarin comes to Terenthis's side shortly after Volcor's escort is handed in. Changing layer can also find her.
accept|Trek to Ashenvale|qid=990|npc=Sentinel Selarin|map=Darkshore|mapid=1439|x=39.2|y=43.5|note=Sentinel Selarin, once she comes: Trek to Ashenvale, for Raene Wolfrunner in Astranaar on your next Ashenvale visit|class=DRUID
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30|class=DRUID
fly|Rut'theran Village|race=NightElf|class=DRUID|note=Night Elves fly from Auberdine to Rut'theran Village; Skyborne take the boat from the Auberdine dock and learn the Rut'theran flight path there. Take the portal up to Mathrengyl Bearwalker in the Cenarion Enclave.
note|Get the flight path at Rut'theran Village|npc=Vesprystus|map=Teldrassil|mapid=1438|x=58.2|y=94|race=Skyborne|class=DRUID
level|20|class=DRUID
goto|Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf,Skyborne|class=DRUID
accept|The Great Cat Spirit|qid=98393|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|race=NightElf,Skyborne|class=DRUID
goto|Cast Teleport: Moonglade|map=Moonglade|mapid=1450|x=56.3|y=32.5|era=1|radius=30|race=NightElf,Skyborne|class=DRUID
turnin|The Great Cat Spirit|qid=98393|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=NightElf,Skyborne|class=DRUID|note=Cast Teleport: Moonglade. Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart. No Moonglade flight path yet? Learn it from Sindrayl, south of the lake: the flight master in Nighthaven flies only Druids, from her gossip, and has none to learn.
accept|The Great Cat Spirit|qid=98394|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=NightElf|class=DRUID
turnin|Curing the Sick|qid=6124|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=NightElf,Skyborne|class=DRUID
accept|Power over Poison|qid=6125|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=NightElf,Skyborne|class=DRUID
accept|The Great Windborne Cat Spirit|qid=98341|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Skyborne|class=DRUID
turnin|Moonglade|qid=94914|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|note=Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart. Dendrite Starblaze: the welcome from Sheldras Moontree|race=Skyborne|class=DRUID
note|Get the flight path at Moonglade|npc=Sindrayl|map=Moonglade|mapid=1450|x=48.2|y=67.2|class=DRUID
turnin|The Great Cat Spirit|qid=98394|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|race=NightElf|class=DRUID|note=The Great Cat Spirit (Night Elves) and the Avatar of Saeyleenan (Skyborne) wait in southern Moonglade. The three relics lie in the Stormrage Barrow Dens, east of them. Reports from the first weeks say a relic gives no loot while another player is looting it: wait a moment and try again.
accept|The Great Cat Spirit|qid=98396|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|race=NightElf|class=DRUID
turnin|The Great Windborne Cat Spirit|qid=98341|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|race=Skyborne|class=DRUID
accept|The Great Windborne Cat Spirit|qid=98404|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|race=Skyborne|class=DRUID
complete|The Great Cat Spirit|qid=98396|map=Moonglade|mapid=1450|x=72.4|y=66|era=1|note=Collect Relic of the Fang; Collect Relic of the Claw; Collect Relic of the Silent Shadow|race=NightElf|class=DRUID
complete|The Great Windborne Cat Spirit|qid=98404|map=Moonglade|mapid=1450|x=72.4|y=66|era=1|note=Collect Relic of the Fang; Collect Relic of the Claw; Collect Relic of the Silent Shadow|race=Skyborne|class=DRUID
turnin|The Great Cat Spirit|qid=98396|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|race=NightElf|class=DRUID
accept|Blessings of the Great Cat Spirit|qid=98731|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|race=NightElf|class=DRUID
turnin|The Great Windborne Cat Spirit|qid=98404|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|race=Skyborne|class=DRUID
accept|Blessings of the Great Windborne Cat Spirit|qid=98738|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|race=Skyborne|class=DRUID
complete|Trial of the Sea Lion|qid=272|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|note=Use Half Pendant of Aquatic Agility; Collect Pendant of the Sea Lion from Shrine Of Remulos: Pendant of the Sea Lion: join the halves at the Shrine of Remulos|race=NightElf,Skyborne|class=DRUID
turnin|Trial of the Sea Lion|qid=272|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=NightElf,Skyborne|class=DRUID|note=Dendrite Starblaze is upstairs in his building, and the arrow cannot tell the floors apart.
accept|Aquatic Form|qid=5061|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|note=The Pendant of the Sea Lion is already with Dendrite Starblaze: take Aquatic Form from him, upstairs in his building. Dendrite Starblaze: Aquatic Form, for Mathrengyl Bearwalker|race=NightElf,Skyborne|class=DRUID
turnin|Blessings of the Great Cat Spirit|qid=98731|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=NightElf|class=DRUID|note=Back to Dendrite Starblaze in Nighthaven, then Silva Fil'naveth there flies Druids straight to Rut'theran Village. Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
turnin|Blessings of the Great Windborne Cat Spirit|qid=98738|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=Skyborne|class=DRUID
level|20|class=DRUID
accept|To Darnassus|qid=98397|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=NightElf,Skyborne|class=DRUID
fly|Rut'theran Village|class=DRUID
goto|Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf,Skyborne|class=DRUID
turnin|Aquatic Form|qid=5061|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker: Aquatic Form|race=NightElf,Skyborne|class=DRUID
turnin|To Darnassus|qid=98397|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Take the portal up to Mathrengyl Bearwalker, then fly back to Auberdine for the road south to Ashenvale. Mathrengyl Bearwalker is a Druid trainer: learn your new spells from him. Mathrengyl Bearwalker: Cat Form|race=NightElf,Skyborne|class=DRUID
turnin|Power over Poison|qid=6125|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker: Cure Poison|race=NightElf,Skyborne|class=DRUID
train|Train at your class trainer|map=Darnassus|mapid=1457|x=35.4|y=8.4|class=DRUID
fly|Auberdine|class=DRUID
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_06_ASHENVALE|title=Ashenvale, Stonetalon Mountains & Wetlands|bracket=20-30|faction=Alliance|levels=23-26|zone=Ashenvale|confidence=external|source=polestar|next=AP_ALLIANCE_04_REDRIDGE_MOUNTAINS
accept|The Sleeper Has Awakened|qid=5321|npc=Kerlonian Evershade|map=Darkshore|mapid=1439|x=43.8|y=76.1|note=Kerlonian Evershade sleeps beside Arbal at the Grove of the Ancients, back north from the glaive (Druids: south along the road from Auberdine). His quest gives the Horn of Awakening, which wakes him, and he falls asleep again on the way south to his bag at the southern edge of Darkshore. Careful: Scripted ambushes of three mobs each attack along the road.
goto|Kerlonian Evershade|map=Darkshore|mapid=1439|x=44.4|y=76.4|era=1|radius=30
complete|The Sleeper Has Awakened|qid=5321|map=Darkshore|mapid=1439|x=44.4|y=76.4|era=1|note=Use Horn of Awakening; Escort Kerlonian Evershade on the road south to his bag
note|Escort Kerlonian Evershade south along the road to his bag at the southern edge of Darkshore, then go on to Liladris Moonriver at Maestra's Post.
goto|Maestra's Post|map=Ashenvale|mapid=1440|x=26.2|y=38.7|era=1|radius=30
turnin|The Tower of Althalaxx|qid=967|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7
accept|The Tower of Althalaxx|qid=970|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7
accept|Bathran's Hair|qid=1010|npc=Orendil Broadleaf|map=Ashenvale|mapid=1440|x=26.4|y=38.6
turnin|The Sleeper Has Awakened|qid=5321|npc=Liladris Moonriver|map=Ashenvale|mapid=1440|x=27.2|y=35.7
complete|The Tower of Althalaxx|qid=970|map=Ashenvale|mapid=1440|x=30.4|y=31.8|era=1|note=North of Maestra's Post, plant bundles lie around the ruins of Bathran's Haunt. Dark Strand cultists hold the ruins just south of them: any of them can drop the Glowing Soul Gem. Collect Glowing Soul Gem from Dark Strand Cultist
complete|Bathran's Hair|qid=1010|map=Ashenvale|mapid=1440|x=30.4|y=25.4|era=1|note=Collect 5 Bathran's Hair from Plant Bundle: Bathran's Hair, from the plant bundles
turnin|Bathran's Hair|qid=1010|npc=Orendil Broadleaf|map=Ashenvale|mapid=1440|x=26.4|y=38.6
accept|Orendil's Cure|qid=1020|npc=Orendil Broadleaf|map=Ashenvale|mapid=1440|x=26.4|y=38.6
turnin|The Tower of Althalaxx|qid=970|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7
accept|The Tower of Althalaxx|qid=973|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7
note|Get the flight path at Astranaar|npc=Daelyshia|map=Ashenvale|mapid=1440|x=34.4|y=48.1|note=The road from Maestra's Post comes in by the flight master: Shindrell Swiftfire and Sentinel Thenysil stand there, Faldreas Goeth'Shael just east of them, Raene Wolfrunner in the inn, Pelturas Whitemoon inside the building beyond it.
accept|The Zoram Strand|qid=1008|npc=Shindrell Swiftfire|map=Ashenvale|mapid=1440|x=34.6|y=48.8
accept|On Guard in Stonetalon|qid=1070|npc=Sentinel Thenysil|map=Ashenvale|mapid=1440|x=34.9|y=49.8
accept|Journey to Stonetalon Peak|qid=1056|npc=Faldreas Goeth'Shael|map=Ashenvale|mapid=1440|x=35.7|y=49.1|note=Faldreas Goeth'Shael: for Keeper Albagorm at Stonetalon Peak, at the end of the Stonetalon trip
home|Astranaar|npc=Innkeeper Kimlya|map=Ashenvale|mapid=1440|x=36.9|y=49.3
accept|Raene's Cleansing|qid=991|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner, in the inn
turnin|Trek to Ashenvale|qid=990|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner: Trek to Ashenvale, from Auberdine
accept|Culling the Threat|qid=1054|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner: Dal Bloodclaw, north of town, at the end of this visit
turnin|Orendil's Cure|qid=1020|npc=Pelturas Whitemoon|map=Ashenvale|mapid=1440|x=37.3|y=51.8|note=Pelturas Whitemoon, inside
accept|Elune's Tear|qid=1033|npc=Pelturas Whitemoon|map=Ashenvale|mapid=1440|x=37.3|y=51.8
complete|Elune's Tear|qid=1033|map=Ashenvale|mapid=1440|x=46.4|y=46.4|era=1|note=The tears glow on the small isle east of Astranaar. Collect Elune's Tear
turnin|Elune's Tear|qid=1033|npc=Pelturas Whitemoon|map=Ashenvale|mapid=1440|x=37.3|y=51.8|note=Back to Astranaar on the way to the west: Pelturas Whitemoon is inside the building beyond the inn. Pelturas Whitemoon, inside
accept|The Ruins of Stardust|qid=1034|npc=Pelturas Whitemoon|map=Ashenvale|mapid=1440|x=37.3|y=51.8
note|Sell and repair|map=Ashenvale|mapid=1440|x=35.7|y=52
goto|The Ruins of Stardust|map=Ashenvale|mapid=1440|x=33.3|y=67.7|era=1|radius=30|note=South-west from Astranaar: west of Mystral Lake, the stardust bushes grow among the ruins. Careful: Shadethicket Raincallers and Wood Shapers (22–24) stand among the bushes. Clear one bush at a time; don’t run through the camp.
complete|The Ruins of Stardust|qid=1034|map=Ashenvale|mapid=1440|x=33.3|y=67.7|era=1|note=Collect 5 Handful of Stardust from Stardust Covered Bush
complete|The Tower of Althalaxx|qid=973|map=Ashenvale|mapid=1440|x=25.3|y=60.7|era=1|note=From the The Ruins of Stardust head north-west to the Fire Scar Shrine and go in from the east side: Ilkrud Magthrull and his guards hold a hill inside it. Pull his guards first. Collect Ilkrud Magthrull's Tome from Ilkrud Magthrull
turnin|Therylune's Escape|qid=945|npc=Therysil|map=Ashenvale|mapid=1440|x=22.6|y=52|note=North of the Fire Scar Shrine, Therysil waits at the Shrine of Aessina.
turnin|Raene's Cleansing|qid=991|npc=Teronis' Corpse|map=Ashenvale|mapid=1440|x=20.2|y=42.4|note=North again to the shore of Lake Falathim. Teronis lies among the Saltspittle murlocs; any murloc can drop the Glowing Gem.
accept|Raene's Cleansing|qid=1023|npc=Teronis' Corpse|map=Ashenvale|mapid=1440|x=20.2|y=42.4
complete|Raene's Cleansing|qid=1023|map=Ashenvale|mapid=1440|x=20.6|y=42.2|era=1|note=Collect Glowing Gem from Saltspittle Oracle
turnin|The Tower of Althalaxx|qid=973|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7|note=North-east from the lake to Maestra's Post.
accept|The Tower of Althalaxx|qid=1140|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7|note=Delgren the Purifier: its circles are for your next Ashenvale visit, at about 30
accept|The Ancient Statuette|qid=1007|npc=Talen|map=Ashenvale|mapid=1440|x=14.7|y=31.3|note=West from Maestra's Post to the coast, then north to the Zoram Strand. Talen camps on the beach; Wrathtail nagas fill the shore.
complete|The Ancient Statuette|qid=1007|map=Ashenvale|mapid=1440|x=14.2|y=20.6|era=1|note=Collect Ancient Statuette: Ancient Statuette, in the ruins on the shore
complete|The Zoram Strand|qid=1008|map=Ashenvale|mapid=1440|x=14.1|y=20.5|era=1|note=Collect 20 Wrathtail Head from Wrathtail Sea Witch: Wrathtail Head: any Wrathtail naga on the strand
turnin|The Ancient Statuette|qid=1007|npc=Talen|map=Ashenvale|mapid=1440|x=14.7|y=31.3
accept|Ruuzel|qid=1009|npc=Talen|map=Ashenvale|mapid=1440|x=14.7|y=31.3
complete|Ruuzel|qid=1009|map=Ashenvale|mapid=1440|x=13.2|y=30.8|era=1|note=Ruuzel and his Wrathtail guards stand on the small islet just off the northern tip of the Zoram Strand: swim across to it. Collect Ring of Zoram from Ruuzel
goto|Blackfathom Deeps|map=Ashenvale|mapid=1440|x=14.5|y=14.2|era=1|radius=30|note=Blackfathom Deeps is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. The way in is the sunken ruins at the north end of the strand: go down the stairs into the pit, swim through the tunnels under the wall, past the blue crystals, to the portal. Inside: the naga and the satyrs drop the Corrupted Brain Stems for Gershala. Argent Guard Thaelrid, by a campfire in an underwater side room off Ghamoo-ra's room, has a quest for Darnassus, which this route leaves to the Dungeons page.
complete|Researching the Corruption|qid=1275|map=Ashenvale|mapid=1440|x=13.3|y=12.6|era=1|note=Collect 8 Corrupted Brain Stem from Fallenroot Satyr: Researching the Corruption: Corrupted Brain Stems
turnin|Ruuzel|qid=1009|npc=Talen|map=Ashenvale|mapid=1440|x=14.7|y=31.3
turnin|The Zoram Strand|qid=1008|npc=Shindrell Swiftfire|map=Ashenvale|mapid=1440|x=34.6|y=48.8|note=Hearth to Astranaar, where your hearthstone is bound, or follow the road east from the Zoram Strand: Shindrell Swiftfire stands by the flight master, Raene Wolfrunner in the inn, Pelturas Whitemoon inside the building beyond it.
accept|Pridewings of Stonetalon|qid=1134|npc=Shindrell Swiftfire|map=Ashenvale|mapid=1440|x=34.6|y=48.8|note=Shindrell Swiftfire: the Pridewings, on the way north through Stonetalon
turnin|Raene's Cleansing|qid=1023|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner, in the inn
accept|An Aggressive Defense|qid=1025|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner: the Foulweald, after Stonetalon
turnin|The Ruins of Stardust|qid=1034|npc=Pelturas Whitemoon|map=Ashenvale|mapid=1440|x=37.3|y=51.8|note=Pelturas Whitemoon, inside
note|Sell and repair|map=Ashenvale|mapid=1440|x=35.7|y=52
goto|Windshear Crag|map=Stonetalon Mountains|mapid=1442|x=76.5|y=45.5|era=1|radius=30|note=Head south past Mystral Lake into the Talondeep Path tunnel; it comes out in Stonetalon's Windshear Crag, north of the Windshear Mine.
accept|Gerenzo's Orders|qid=1090|npc=Piznik|map=Stonetalon Mountains|mapid=1442|x=71.8|y=60|note=Piznik's defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone. Piznik mines at the bottom of the Windshear Mine at the east end of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails. Below ground
complete|Gerenzo's Orders|qid=1090|map=Stonetalon Mountains|mapid=1442|x=71.9|y=60|era=1|note=Piznik: Keep Piznik alive while he mines, below ground
turnin|Gerenzo's Orders|qid=1090|npc=Piznik|map=Stonetalon Mountains|mapid=1442|x=71.8|y=60
accept|Gerenzo's Orders|qid=1092|npc=Piznik|map=Stonetalon Mountains|mapid=1442|x=71.8|y=60
turnin|On Guard in Stonetalon|qid=1070|npc=Kaela Shadowspear|map=Stonetalon Mountains|mapid=1442|x=59.8|y=66.8|note=Kaela Shadowspear and Gaxim Rustfizzle camp on the Webwinder Path, south-west of the mine.
accept|On Guard in Stonetalon|qid=1085|npc=Kaela Shadowspear|map=Stonetalon Mountains|mapid=1442|x=59.8|y=66.8
turnin|On Guard in Stonetalon|qid=1085|npc=Gaxim Rustfizzle|map=Stonetalon Mountains|mapid=1442|x=59.4|y=67.2
accept|A Gnome's Respite|qid=1071|npc=Gaxim Rustfizzle|map=Stonetalon Mountains|mapid=1442|x=59.4|y=67.2
turnin|Gerenzo's Orders|qid=1092|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=His hut stands just north of Kaela Shadowspear and Gaxim Rustfizzle. Ziz Fizziks, inside
accept|Super Reaper 6000|qid=1093|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=His hut stands just north of Kaela Shadowspear and Gaxim Rustfizzle. Ziz Fizziks, inside
complete|A Gnome's Respite|qid=1071|map=Stonetalon Mountains|mapid=1442|x=61.5|y=55.3|era=1|note=The Venture Co. clear the forest of Windshear Crag. Loggers and Deforesters work all over it; the Operators run the shredders and one carries the blueprints. Kill 10 Venture Co. Logger; Kill 10 Venture Co. Deforester
complete|Super Reaper 6000|qid=1093|map=Stonetalon Mountains|mapid=1442|x=62.5|y=53.8|era=1|note=Collect Super Reaper 6000 Blueprints from Venture Co. Operator
turnin|Super Reaper 6000|qid=1093|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=Inside
turnin|A Gnome's Respite|qid=1071|npc=Gaxim Rustfizzle|map=Stonetalon Mountains|mapid=1442|x=59.4|y=67.2
accept|An Old Colleague|qid=1072|npc=Gaxim Rustfizzle|map=Stonetalon Mountains|mapid=1442|x=59.4|y=67.2
accept|A Scroll from Mauren|qid=1075|npc=Gaxim Rustfizzle|map=Stonetalon Mountains|mapid=1442|x=59.4|y=67.2
accept|Stonetalon Supply Run|qid=86574|npc=Night Elf Courier|map=Stonetalon Mountains|mapid=1442|x=48.6|y=39.9|note=West from the Webwinder Path along the road, past the Pridewing slopes: the courier waits by the road on their west side. His supplies drop from the Pridewings, and Innkeeper Faralia at Stonetalon Peak, at the end of the road north, takes them.
complete|Pridewings of Stonetalon|qid=1134|map=Stonetalon Mountains|mapid=1442|x=49|y=40.3|era=1|note=Pridewing Wyverns (21-22) and Consorts (22-23) nest on the slopes either side of the road, Skyhunters (23-24) a little further north-east. Any of them drops the venom sacs and the courier's supplies: start with the Consorts right beside the courier and work back along the road. Careful: Sorrow Wing, a rare elite wyvern (27), flies over the Pridewing slopes and the road north: leave it alone. Collect 12 Pridewing Venom Sac from Pridewing Consort
complete|Stonetalon Supply Run|qid=86574|map=Stonetalon Mountains|mapid=1442|x=49|y=40.2|era=1|note=Collect 6 Stonetalon Supply Bundle from Pridewing Skyhunter
note|Get the flight path at Stonetalon Peak|npc=Teloren|map=Stonetalon Mountains|mapid=1442|x=36.3|y=7.2|note=North along the road to Stonetalon Peak: Keeper Albagorm stands by the flight master, Innkeeper Faralia in the inn just west of them.
turnin|Journey to Stonetalon Peak|qid=1056|npc=Keeper Albagorm|map=Stonetalon Mountains|mapid=1442|x=37|y=8
turnin|Stonetalon Supply Run|qid=86574|npc=Innkeeper Faralia|map=Stonetalon Mountains|mapid=1442|x=35.7|y=5.7|note=Innkeeper Faralia, in the inn
goto|Stonetalon Peak flight master|map=Stonetalon Mountains|mapid=1442|x=36.4|y=7.2|era=1|radius=30
fly|Astranaar
turnin|Pridewings of Stonetalon|qid=1134|npc=Shindrell Swiftfire|map=Ashenvale|mapid=1440|x=34.6|y=48.8|note=Shindrell Swiftfire stands by the flight master where you land.
complete|An Aggressive Defense|qid=1025|map=Ashenvale|mapid=1440|x=50|y=59.9|era=1|note=South-east from Astranaar, south of the road: the Foulweald furbolgs live in the woods. The Den Watcher and the Ursas guard the den at its north-west corner. Careful: The Den Watcher and the Ursas (24-25) stand together at the den: pull them one at a time. Kill Foulweald Den Watcher; Kill 2 Foulweald Ursa; Kill 10 Foulweald Totemic; Kill 12 Foulweald Warrior
accept|Gleaming Crescent Necklace|qid=98027|npc=Gleaming Crescent Pendant|map=Ashenvale|mapid=1440|x=62.9|y=71.5|why=Starts at an object: Gleaming Crescent Pendant|note=South-east of the Foulweald, the Gleaming Crescent Pendant lies in the grass: Maliynn, in Astranaar's inn, takes it. Careful: two Shadethicket Bark Rippers (26-27) stand within a few steps of it: pull them one at a time before you pick it up. Gleaming Crescent Pendant: for Maliynn in Astranaar
accept|Elemental Bracers|qid=1016|npc=Sentinel Velene Starstrike|map=Ashenvale|mapid=1440|x=49.7|y=67.1|note=Sentinel Velene Starstrike is at the Silverwind Refuge on the east shore of Mystral Lake, where Befouled Water Elementals (23-25) wade. Tideress, a level 27 water elemental, walks the west shore among them.
complete|Elemental Bracers|qid=1016|map=Ashenvale|mapid=1440|x=49.6|y=71.3|era=1|note=Use Divining Scroll; Collect Divined Scroll: Kill the elementals for 5 Intact Elemental Bracers, then use the Divining Scroll
turnin|Elemental Bracers|qid=1016|npc=Sentinel Velene Starstrike|map=Ashenvale|mapid=1440|x=49.7|y=67.1
complete|Culling the Threat|qid=1054|map=Ashenvale|mapid=1440|x=39.6|y=36.3|era=1|note=North from Mystral Lake, past Astranaar's east side, to the Thistlefur camp: Dal Bloodclaw leads the furbolgs there. Then south to Astranaar. Careful: Dal is level 25, and the furbolgs near him usually join in when he is pulled. Kill the ones along his path first so you fight him alone. Collect Dal Bloodclaw's Skull from Dal Bloodclaw
turnin|An Aggressive Defense|qid=1025|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=South from Dal Bloodclaw's camp to Astranaar: Raene Wolfrunner and Maliynn are in the inn, the flight master at the west end.
turnin|Culling the Threat|qid=1054|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6
turnin|Gleaming Crescent Necklace|qid=98027|npc=Maliynn|map=Ashenvale|mapid=1440|x=36.5|y=50|note=Maliynn, in the inn
note|Sell and repair|map=Ashenvale|mapid=1440|x=35.7|y=52
goto|Astranaar flight master|map=Ashenvale|mapid=1440|x=34.5|y=48|era=1|radius=30
fly|Auberdine
turnin|Escape Through Force|qid=994|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|note=Terenthis stands by the flight master, at the east end of the main street. No Trek to Ashenvale yet? Give it a minute after the hand-in: Sentinel Selarin comes to Terenthis's side shortly after Volcor's escort is handed in. Changing layer can also find her. Then back west to the dock. Terenthis: Volcor's escort from the end of Darkshore
accept|Trek to Ashenvale|qid=990|npc=Sentinel Selarin|map=Darkshore|mapid=1439|x=39.2|y=43.5|note=Sentinel Selarin, once she comes: Trek to Ashenvale, for Raene Wolfrunner in Astranaar on your next Ashenvale visit
goto|Boat to Menethil Harbor|map=Darkshore|mapid=1439|x=32.4|y=43.8|era=1|radius=30
note|Get the flight path at Menethil Harbor|npc=Shellei Brondir|map=Wetlands|mapid=1437|x=9.4|y=59.6
accept|Claws from the Deep|qid=279|npc=Karl Boran|map=Wetlands|mapid=1437|x=8.4|y=58.7|note=Off the boat, walk up the pier: Karl Boran on the pier, James Halloran by the docks to the north, Valstag Ironjaw in the keep, the inn (First Mate Fitzsimmons) east of it with Caitlin Grassman and Sida beside it, Tarrel Rockweaver by the north gate on the way out east. Karl Boran, on the pier north of the inn
accept|Young Crocolisk Skins|qid=484|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8
accept|Spoils of War|qid=98197|npc=Valstag Ironjaw|map=Wetlands|mapid=1437|x=10.1|y=56.8|note=Valstag Ironjaw, by the keep; inside
home|Deepwater Tavern|npc=Innkeeper Helbrek|map=Wetlands|mapid=1437|x=10.6|y=60.8
note|Sell and repair|map=Wetlands|mapid=1437|x=11.4|y=59.6
accept|The Greenwarden|qid=463|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7|note=First Mate Fitzsimmons, in the inn
accept|The Third Fleet|qid=288|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7|note=First Mate Fitzsimmons: a flagon of the inn's mead
note|Buy Flagon of Dwarven Honeymead from Innkeeper Helbrek|map=Wetlands|mapid=1437|x=10.6|y=60.8|note=Flagon of Dwarven Honeymead, from Innkeeper Helbrek
turnin|The Third Fleet|qid=288|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7
accept|The Cursed Crew|qid=289|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7|note=First Mate Fitzsimmons: the Cursed Crew is for your next Wetlands visit, at about 29
accept|Alchemical Hazards|qid=98282|npc=Caitlin Grassman|map=Wetlands|mapid=1437|x=11.8|y=58.7
accept|Digging Through the Ooze|qid=470|npc=Sida|map=Wetlands|mapid=1437|x=11.8|y=58.1
turnin|Unrequited Love|qid=98461|npc=Tarrel Rockweaver|map=Wetlands|mapid=1437|x=11.4|y=52.2|note=Tarrel Rockweaver: he won't offer 305 while you carry it
accept|In Search of the Excavation Team|qid=305|npc=Tarrel Rockweaver|map=Wetlands|mapid=1437|x=11.4|y=52.2|note=Tarrel Rockweaver, by the north gate
complete|Spoils of War|qid=98197|map=Wetlands|mapid=1437|x=12|y=53.3|era=1|note=Timber and iron piles lie around the keep and along the harbor's walls. Careful: Nightveiled Rotheap, a level 31 elite, roams the Wetlands' shores and roads: if it comes by, give it room. Collect 6 Khaz Modan Timber; Collect 30 Khaz Modan Iron
complete|Claws from the Deep|qid=279|map=Wetlands|mapid=1437|x=12.7|y=42.3|era=1|note=Follow the coast north out of Menethil. Bluegill Murlocs fill the marsh; Gobbler walks with a pack in the middle of it. Kill 12 Bluegill Murloc; Collect Gobbler's Head from Gobbler
complete|Young Crocolisk Skins|qid=484|map=Wetlands|mapid=1437|x=15.8|y=46.4|era=1|note=From the marsh head east across the Wetlands. Young Wetlands Crocolisks lurk in the pools north of the excavation site. Collect 6 Young Crocolisk Skin from Young Wetlands Crocolisk
turnin|In Search of the Excavation Team|qid=305|npc=Merrin Rockweaver|map=Wetlands|mapid=1437|x=38.8|y=52.3|note=The excavation site sits on the hill south of the road. Merrin Rockweaver, below ground
accept|In Search of the Excavation Team|qid=306|npc=Merrin Rockweaver|map=Wetlands|mapid=1437|x=38.8|y=52.3
accept|Ormer's Revenge|qid=294|npc=Ormer Ironbraid|map=Wetlands|mapid=1437|x=38.1|y=51
complete|Ormer's Revenge|qid=294|map=Wetlands|mapid=1437|x=30.2|y=44.1|era=1|note=Mottled Raptors and Screechers roam the hills west of the excavation site. Careful: Once a Mottled Screecher drops to 30% health, it calls for help from creatures within 20 yd. Mottled Screechers frequently come in packs of three, and raptors summoned by their calls for help may also join the fight. Kill 10 Mottled Screecher: Mottled Screecher; careful: Nightveiled Rotheap, a level 31 elite, roams these hills; Kill 10 Mottled Raptor
turnin|Ormer's Revenge|qid=294|npc=Ormer Ironbraid|map=Wetlands|mapid=1437|x=37.9|y=51.2
accept|Ormer's Revenge|qid=295|npc=Ormer Ironbraid|map=Wetlands|mapid=1437|x=37.9|y=51.2|note=Ormer Ironbraid: the bigger raptors in the valley west of the dig are for your next Wetlands visit, at about 29
turnin|The Greenwarden|qid=463|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3|note=Einar Stonegrip camps by the road; Rethiel the Greenwarden stands farther east, by the river.
accept|Tramping Paws|qid=276|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3
complete|Alchemical Hazards|qid=98282|map=Wetlands|mapid=1437|x=56.2|y=60.9|era=1|note=Cave Stalkers and Leech Stalkers fill Thelgen Rock, the cave south-east of the excavation site. Careful: Highland Lurkers and Horrors, level 28 elites, walk the same cave among them: pull the stalkers one at a time and keep clear of the elites. Collect Unruptured Stalker Gland from Leech Stalker
complete|Tramping Paws|qid=276|map=Wetlands|mapid=1437|x=60.5|y=63.7|era=1|note=Mosshide Gnolls and Mongrels hold the hills south-east of the The Green Belt. Kill 15 Mosshide Gnoll; Kill 10 Mosshide Mongrel
turnin|Tramping Paws|qid=276|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.3|y=40.6
accept|Fire Taboo|qid=277|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.3|y=40.6|note=Its flint comes from the Mosshide Fenrunners on the way to Ironbeard's Tomb; Rethiel the Greenwarden takes it on your next Wetlands visit
complete|Fire Taboo|qid=277|map=Wetlands|mapid=1437|x=45.3|y=32.5|era=1|note=North-west from Rethiel the Greenwarden: the Mosshide Fenrunners and Trappers (22-24) along the river south-west of Ironbeard's Tomb drop flint, almost every one. Black, Crimson and Monstrous Oozes fill Ironbeard's Tomb, just west of the road to Dun Modr and north of Einar's camp. Careful: Black and Crimson Oozes also drop Sida's Bag. Pull those instead of fighting the larger Monstrous Oozes (25–26). Careful: Maddened Rotclaws (25-26) roam the The Green Belt around Rethiel the Greenwarden and north of him: cross it to the river and don't hunt the flint there. Mosshide Brutes, Mystics and Alphas (24-27) hold the hills north-west of the Fenrunners' camp. Collect 9 Crude Flint from Mosshide Fenrunner: Crude Flint: the Mosshide Fenrunners and Trappers by the river
complete|Digging Through the Ooze|qid=470|map=Wetlands|mapid=1437|x=44.6|y=25.6|era=1|note=Collect Sida's Bag from Crimson Ooze
turnin|In Search of the Excavation Team|qid=306|npc=Tarrel Rockweaver|map=Wetlands|mapid=1437|x=11.4|y=52.2|note=Hearth back to Menethil Harbor if you bound at the Deepwater Tavern, or walk west along the road into Menethil: Tarrel Rockweaver by the road in at the north gate, Sida and Caitlin Grassman at the inn, Valstag Ironjaw in the keep, James Halloran on the west side by the docks, Karl Boran on the pier north of the inn.
turnin|Digging Through the Ooze|qid=470|npc=Sida|map=Wetlands|mapid=1437|x=11.7|y=57.9
turnin|Alchemical Hazards|qid=98282|npc=Caitlin Grassman|map=Wetlands|mapid=1437|x=11.8|y=58.7|note=Caitlin Grassman, inside
turnin|Spoils of War|qid=98197|npc=Valstag Ironjaw|map=Wetlands|mapid=1437|x=10.1|y=56.8|note=Valstag Ironjaw, in the keep
turnin|Young Crocolisk Skins|qid=484|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8
turnin|Claws from the Deep|qid=279|npc=Karl Boran|map=Wetlands|mapid=1437|x=8.2|y=58.4|note=Karl Boran, on the pier
note|Sell and repair|map=Wetlands|mapid=1437|x=8.1|y=56
goto|Menethil Harbor flight master|map=Wetlands|mapid=1437|x=9.5|y=59.7|era=1|radius=30|note=Shellei Brondir is the flight master by Menethil's inn: you have both flight paths since your first trip east.
fly|Ironforge
turnin|An Old Colleague|qid=1072|npc=Lomac Gearstrip|map=Ironforge|mapid=1455|x=71.9|y=51.7|note=The gryphons land in the Great Forge. Lomac Gearstrip stands in Tinker Town, east of it, by the Deeprun Tram. Lomac Gearstrip, Tinker Town
turnin|The Powers Below|qid=968|npc=Gerrig Bonegrip|map=Ironforge|mapid=1455|x=50.5|y=6.4|note=Only with Book: The Powers Below from Darkshore: Gerrig Bonegrip, the Forlorn Cavern
train|Train at your class trainer|map=Ironforge|mapid=1455|x=50.8|y=6.5|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
note|Sell and repair|map=Ironforge|mapid=1455|x=44.9|y=6.4
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.5|y=88.9|class=WARRIOR|note=While you're here: learn Two-Handed Axes from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.5|y=88.9|class=WARRIOR|note=While you're here: learn Two-Handed Maces from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Buliwyf Stonehand|map=Ironforge|mapid=1455|x=61.5|y=88.9|class=PALADIN|note=While you're here: learn Two-Handed Axes from Buliwyf Stonehand (Military Ward, 10 silver); two-handers level a Paladin fastest.
goto|Tram to Stormwind|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30
turnin|Explosive Consultation|qid=92748|npc=Sprite Jumpsprocket|map=Stormwind|mapid=1453|x=61.8|y=30.8|note=Still carrying Explosive Consultation (you used your Hearthstone at the end of Loch Modan)? The tram comes in at the Dwarven District, where Sprite Jumpsprocket stands. Sprite Jumpsprocket, Dwarven District
turnin|Expanding Horizons|qid=97914|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=The tram comes in at the Dwarven District; walk west to the Cathedral Square: Baros Alexston stands at its east side. (The route hands his letter in at the end of the Loch Modan guide; this is for a character still carrying it.). Baros Alexston: Thundris' letter from Auberdine
accept|Making Do|qid=97926|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=For Thundris Windweaver, back in Auberdine (the Wetlands guide)
accept|Making Do|qid=97926|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.7|y=47.7|note=Thundris' letter is already with Baros Alexston: his reply waits at the east side of Cathedral Square. For Thundris Windweaver, back in Auberdine (the Wetlands guide)
turnin|Arcane Feedback|qid=5676|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.7|y=44.8|note=The tram comes in at the Dwarven District; walk west to the Cathedral Square. High Priestess Laurena is in the Cathedral of Light. Arcane Feedback|race=Human|class=PRIEST
accept|Chastise|qid=5645|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.7|y=44.8|note=High Priestess Laurena: High Priest Rohan in Ironforge takes it, later|race=Dwarf|class=PRIEST
accept|Contingency Plan|qid=94819|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.7|y=44.8|note=High Priestess Laurena: High Priestess Mims in Ironforge takes it, later|race=Gnome|class=PRIEST
accept|Elune's Grace|qid=5673|npc=High Priestess Laurena|map=Stormwind|mapid=1453|x=49.7|y=44.8|note=High Priestess Laurena: Priestess Alathea in Darnassus takes it, later|race=NightElf|class=PRIEST
level|20|class=ROGUE|note=Mathias Shaw is at SI:7 in Old Town, south of the Keep.
accept|Mathias and the Defias|qid=2360|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78|y=70.9|note=Master Mathias Shaw: Agent Kearnen in Westfall takes it, at the end of Duskwood's second loop|class=ROGUE
turnin|A Scroll from Mauren|qid=1075|npc=Collin Mauren|map=Stormwind|mapid=1453|x=53|y=86.5|note=The Slaughtered Lamb is in the Mage Quarter. Warlocks: Gakin the Darkbinder is in its cellar.
level|20|class=WARLOCK
accept|Devourer of Souls|qid=1716|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4|note=Gakin the Darkbinder: Takar the Seer in the Barrens takes it, later|class=WARLOCK
note|Next: training in Stormwind, then the road east through Elwynn and south to Duskwood.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_04_REDRIDGE_MOUNTAINS|title=Duskwood & Redridge Mountains|bracket=20-30|faction=Alliance|levels=25-28|zone=Redridge Mountains|confidence=external|source=polestar|next=AP_ALLIANCE_05_DUSKWOOD
train|Train at your class trainer|map=Stormwind|mapid=1453|x=49.4|y=49.7|note=Train, then leave by the main gate and follow the road east through Elwynn Forest. Look to the Stars in Darkshire needs a Bronze Tube. Its vendors keep only one or two, and Herble Baubbletump in Darkshire is nearly always sold out: buy one at the Auction House in the Trade District on your way out. An engineer can make one too. Your new spells|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=WARRIOR|note=While you're here: learn Polearms from Woo Ping (Trade District, 1 gold); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Woo Ping|map=Stormwind|mapid=1453|x=63.7|y=69|class=HUNTER|note=While you're here: learn Polearms from Woo Ping (Trade District, 1 gold); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30|race=NightElf,Skyborne|class=DRUID
fly|Sentinel Hill|race=NightElf,Skyborne|class=DRUID
note|Collect Half Pendant of Aquatic Endurance from Strange Lockbox: Half Pendant of Aquatic Endurance: the Strange Lockbox|map=Westfall|mapid=1436|x=17.9|y=33|era=1|race=NightElf,Skyborne|class=DRUID|note=Fly to Sentinel Hill and head north-west to the coast: the Strange Lockbox lies on the sea floor off the shore. Then head east along the road through Elwynn.
goto|The Tower of Azora|map=Elwynn Forest|mapid=1429|x=65.2|y=69.7|era=1|radius=30
accept|A Watchful Eye|qid=94|npc=Theocritus|map=Elwynn Forest|mapid=1429|x=65.1|y=69.7|note=On the top floor
complete|The Tome of Divinity|qid=1786|map=Elwynn Forest|mapid=1429|x=72.6|y=51.4|era=1|note=On the road east, past the Tower of Azora, head north from the bridge to Stone Cairn Lake. Henze Faulk lies south of the lake: use the Symbol of Life on him. The Defias Rogue Wizards around him carry the Defias Script. Use Symbol of Life: Use the Symbol of Life on Henze Faulk|race=Human|class=PALADIN
turnin|The Tome of Divinity|qid=1786|npc=Henze Faulk|map=Elwynn Forest|mapid=1429|x=72.5|y=51.4|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1787|npc=Henze Faulk|map=Elwynn Forest|mapid=1429|x=72.5|y=51.4|race=Human|class=PALADIN
complete|The Tome of Divinity|qid=1787|map=Elwynn Forest|mapid=1429|x=71.7|y=52|era=1|note=Collect Defias Script from Defias Bodyguard: Defias Script: Defias Rogue Wizards|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1787|npc=Henze Faulk|map=Elwynn Forest|mapid=1429|x=72.5|y=51.4|race=Human|class=PALADIN|note=Henze Faulk is already raised: take the next part of The Tome of Divinity from him, south of Stone Cairn Lake. The Defias Rogue Wizards around him carry the Defias Script.
complete|The Tome of Divinity|qid=1787|map=Elwynn Forest|mapid=1429|x=71.7|y=52|era=1|note=Collect Defias Script from Defias Bodyguard: Defias Script: Defias Rogue Wizards|race=Human|class=PALADIN
goto|Three Corners|map=Redridge Mountains|mapid=1433|x=15.3|y=71.5|era=1|radius=30|note=The road east through Elwynn crosses into Redridge at Three Corners, where the roads to Redridge, Duskwood and Elwynn meet: south to Duskwood first.
goto|Darkshire|map=Duskwood|mapid=1431|x=75.8|y=45.3|era=1|radius=30
note|Get the flight path at Darkshire|npc=Felicia Maline|map=Duskwood|mapid=1431|x=77.4|y=44.5|note=Follow the road south from Three Corners into Duskwood; Darkshire lies on the east side of the forest.
accept|The Totem of Infliction|qid=101|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3|note=Madame Eva, in her house by the tavern; inside
accept|The Legend of Stalvan|qid=66|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3|note=Madame Eva, inside
home|Darkshire|npc=Innkeeper Trelayne|map=Duskwood|mapid=1431|x=73.8|y=44.3|note=Innkeeper Trelayne, Scarlet Raven Tavern
turnin|The Legend of Stalvan|qid=66|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8|note=Clerk Daltry, in the town hall
accept|The Legend of Stalvan|qid=67|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8|note=Clerk Daltry: The Legend of Stalvan, the footlocker in Westfall's Moonbrook, at the west end of your next Duskwood loop (the Duskwood guide)
accept|The Night Watch|qid=56|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.4|y=46.8|note=Commander Althea Ebonlocke, in the town hall
accept|The Valor Family|qid=96139|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6|note=Sirra Von'Indi, in the house behind the town hall
accept|Deliveries to Sven|qid=164|npc=Elaine Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.6|note=Elaine Carevin, at the south end of town; inside
accept|The Hermit|qid=165|npc=Elaine Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.6
accept|Raven Hill|qid=163|npc=Elaine Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.6|note=Elaine Carevin: Jitters, at Raven Hill
accept|Look to the Stars|qid=174|npc=Viktori Prism'Antras|map=Duskwood|mapid=1431|x=79.7|y=48|note=Viktori Prism'Antras is in her house at the east end of town. Look to the Stars needs a Bronze Tube, so this step shows only while you carry one: without a tube the guide passes Viktori Prism'Antras and her chain. Viktori Prism'Antras, inside
turnin|Look to the Stars|qid=174|npc=Viktori Prism'Antras|map=Duskwood|mapid=1431|x=79.7|y=48
accept|Look to the Stars|qid=175|npc=Viktori Prism'Antras|map=Duskwood|mapid=1431|x=79.7|y=48|note=For Blind Mary, on the hill south-east of town
accept|Crime and Punishment|qid=377|npc=Councilman Millstipe|map=Duskwood|mapid=1431|x=71.9|y=47.6|note=For your Stockade run, in Stormwind at about 29: Councilman Millstipe is in the town hall. Keep it until then.
complete|The Totem of Infliction|qid=101|map=Duskwood|mapid=1431|x=81.1|y=56.2|era=1|note=Skeletal Warriors and Skeletal Mages walk among the graves south-east of Darkshire, below Blind Mary's house on the hill. Every skeleton in Duskwood can drop a Skeleton Finger. Careful: Because the skeletons stand near each other, running straight in tends to pull several at once. Collect 10 Skeleton Finger from Skeletal Horror
complete|The Night Watch|qid=56|map=Duskwood|mapid=1431|x=79.8|y=66|era=1|note=Kill 6 Skeletal Mage; Kill 8 Skeletal Warrior
accept|Eight-Legged Menaces|qid=245|npc=Watcher Dodds|map=Duskwood|mapid=1431|x=45.2|y=66.8|note=Watcher Dodds stands south of the road, at the Yorgen Farmstead.
complete|The Valor Family|qid=96139|map=Duskwood|mapid=1431|x=21.1|y=55.6|era=1|note=Continue west to Raven Hill. The Memory of Valor glows by the ruined house south of the road; Jitters hides in the house at the west end of the village. Collect Raven Hill Tome from Memory of Valor: Raven Hill Tome, from the Memory of Valor
turnin|Raven Hill|qid=163|npc=Jitters|map=Duskwood|mapid=1431|x=18.3|y=56.3
accept|Jitters' Growling Gut|qid=5|npc=Jitters|map=Duskwood|mapid=1431|x=18.3|y=56.3|note=for Chef Grual in Darkshire
turnin|Deliveries to Sven|qid=164|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.9|y=34.1|note=Follow the road north-west past the cemetery to Sven Yorgen's camp on the far west edge of the forest. Lars stands beside Sven Yorgen.
accept|Sven's Revenge|qid=95|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.9|y=34.1
accept|Wolves at Our Heels|qid=226|npc=Lars|map=Duskwood|mapid=1431|x=7.6|y=33.4
complete|Wolves at Our Heels|qid=226|map=Duskwood|mapid=1431|x=11|y=32.3|era=1|note=Rabid Dire Wolves roam the woods around the cemetery and Abercrombie, Starving Dire Wolves the hills north-east of him. Pygmy Venom Web Spiders are the small spiders, and few: most crawl along the The Hushed Bank west of Raven Hill, fewer up north towards Sven Yorgen's camp; they drop the venom too. Every ghoul of the cemetery's northern half can drop a fang. Wolves and the bigger spiders share the Westfall border, so pull with care. Kill 8 Rabid Dire Wolf; Kill 12 Starving Dire Wolf
complete|Eight-Legged Menaces|qid=245|map=Duskwood|mapid=1431|x=10.6|y=55.4|era=1|note=Kill 15 Pygmy Venom Web Spider
complete|The Totem of Infliction|qid=101|map=Duskwood|mapid=1431|x=11.2|y=54.8|era=1|note=Collect 5 Vial of Spider Venom from Venom Web Spider: Vial of Spider Venom: Pygmy Venom Web Spiders, Venom Web Spiders and Green Recluses
note|Collect 6 Gooey Spider Leg from Venom Web Spider: Gooey Spider Leg: keep the ones these spiders drop, for Chef Grual in Darkshire|map=Duskwood|mapid=1431|x=11.2|y=54.8|era=1
turnin|The Hermit|qid=165|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4|note=The hermit's shack stands in the woods north-east of the Raven Hill Cemetery.
accept|Supplies from Darkshire|qid=148|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4
complete|The Totem of Infliction|qid=101|map=Duskwood|mapid=1431|x=25.8|y=32.9|era=1|note=The cemetery lies north of the village. Skeletal Horrors and Skeletal Fiends (23-25) walk its southern half and carry the fingers; for the fangs, Flesh Eaters (24-25) drop the most, so leave the Bone Chewers, Plague Spreaders and Fetid Corpses (26-30) further in alone. Mor'Ladim, an elite, wanders the graves: keep away from him. Careful: Eliza, a level 31 elite, rises from her grave at the cemetery's north end: keep away from it. Collect 10 Ghoul Fang from Bone Chewer; Collect 10 Skeleton Finger from Skeletal Fiend
turnin|Eight-Legged Menaces|qid=245|npc=Watcher Dodds|map=Duskwood|mapid=1431|x=44.9|y=67|note=Head back east along the road to the Yorgen Farmstead.
turnin|Sven's Revenge|qid=95|npc=Mound of loose dirt|map=Duskwood|mapid=1431|x=49.7|y=77.7|note=The mound of loose dirt lies south of the farmhouse, by the old stump.
accept|Sven's Camp|qid=230|npc=Mound of loose dirt|map=Duskwood|mapid=1431|x=49.7|y=77.7|why=Starts at an object: Mound of loose dirt
turnin|The Valor Family|qid=96139|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6|note=Sirra Von'Indi, inside
turnin|Jitters' Growling Gut|qid=5|npc=Chef Grual|map=Duskwood|mapid=1431|x=73.7|y=43.6|note=Chef Grual, in the Scarlet Raven Tavern
accept|Dusky Crab Cakes|qid=93|npc=Chef Grual|map=Duskwood|mapid=1431|x=73.7|y=43.6|note=Chef Grual: six Gooey Spider Legs, which Duskwood's spiders drop even without the quest
turnin|Dusky Crab Cakes|qid=93|npc=Chef Grual|map=Duskwood|mapid=1431|x=73.7|y=43.6|note=Chef Grual: the six legs from the The Hushed Bank
accept|Return to Jitters|qid=240|npc=Chef Grual|map=Duskwood|mapid=1431|x=73.7|y=43.6|note=For Jitters, at Raven Hill on the next Duskwood loop
turnin|The Night Watch|qid=56|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.7|y=46.6
accept|The Night Watch|qid=57|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.7|y=46.6
level|23
accept|Worgen in the Woods|qid=173|npc=Calor|map=Duskwood|mapid=1431|x=75.1|y=48|note=Calor, by the town hall
turnin|The Totem of Infliction|qid=101|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3|note=Madame Eva, inside
turnin|Supplies from Darkshire|qid=148|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3
accept|Ghost Hair Thread|qid=149|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3
goto|Lakeridge Highway|map=Redridge Mountains|mapid=1433|x=15.3|y=71.5|era=1|radius=30|note=Back north along the road from Darkshire to Three Corners.
note|Get the flight path at Lakeshire|npc=Ariena Stormfeather|map=Redridge Mountains|mapid=1433|x=25.4|y=59.5|note=Follow the road along the south shore of Lake Everstill to the gryphon master. Guard Howe stands by the road next to her.
accept|Blackrock Bounty|qid=128|npc=Guard Howe|map=Redridge Mountains|mapid=1433|x=26.3|y=58
complete|Murloc Poachers|qid=150|map=Redridge Mountains|mapid=1433|x=30.7|y=56.5|note=Murloc Flesheaters and Tidecallers line the south shore of Lake Everstill, just east of the gryphons and the bridge. Any of them can carry a fin. Collect 8 Murloc Fin from Squiddic
accept|Howling in the Hills|qid=126|npc=Verner Osgood|map=Redridge Mountains|mapid=1433|x=25.9|y=47.6|note=Cross the long bridge north into town: Dockmaster Baren on the docks, Bailiff Conacher in the town hall, Martie Jainrose in her garden at the west end. Marshal Marris and Foreman Oslow stand at the north end of the bridge: the Blackrock camps' quests and Alther's Mill are worked on this visit's loop east of the lake. Verner Osgood, by the road at the north end of the bridge
accept|Blackrock Menace|qid=20|npc=Marshal Marris|map=Redridge Mountains|mapid=1433|x=28.2|y=49.1|note=Marshal Marris, at the north end of the bridge
accept|Blackrock Blockade|qid=98387|npc=Marshal Marris|map=Redridge Mountains|mapid=1433|x=28.2|y=49.1
accept|Alther's Mill|qid=98386|npc=Foreman Oslow|map=Redridge Mountains|mapid=1433|x=27.3|y=48.7|note=Foreman Oslow, beside him
turnin|Murloc Poachers|qid=150|npc=Dockmaster Baren|map=Redridge Mountains|mapid=1433|x=22.7|y=47.1
accept|Solomon's Law|qid=91|npc=Bailiff Conacher|map=Redridge Mountains|mapid=1433|x=24.4|y=44.3|note=Bailiff Conacher, in the town hall
accept|WANTED: Lieutenant Fangore|qid=180|npc=Wanted: Lieutenant Fangore|map=Redridge Mountains|mapid=1433|x=21.7|y=46.8|why=Starts at an object: Wanted: Lieutenant Fangore|note=The Wanted poster by the inn
accept|An Unwelcome Guest|qid=34|npc=Martie Jainrose|map=Redridge Mountains|mapid=1433|x=16.8|y=46.2
complete|An Unwelcome Guest|qid=34|map=Redridge Mountains|mapid=1433|x=10.6|y=49.3|note=Bellygrub (level 24) roots around the pen just west of Lakeshire, beside Martie Jainrose's garden. Pull him away from the other boars and fight at full health. Collect Bellygrub's Tusk from Bellygrub
turnin|An Unwelcome Guest|qid=34|npc=Martie Jainrose|map=Redridge Mountains|mapid=1433|x=16.6|y=46.4|note=Martie Jainrose's garden is at the west end of town.
accept|WANTED: Gath'Ilzogg|qid=169|npc=Wanted: Gath'Ilzogg|map=Redridge Mountains|mapid=1433|x=24.3|y=46.4|why=Starts at an object: Wanted: Gath'Ilzogg|note=Back east through town from Martie Jainrose's garden: two Wanted posters hang on the town hall doorway. The Wanted poster on the town hall doorway
accept|WANTED: Incinerator Gar'im|qid=95999|npc=Wanted: Incinerator Gar'im|map=Redridge Mountains|mapid=1433|x=24.3|y=46.4|why=Starts at an object: Wanted: Incinerator Gar'im|note=The Wanted poster beside it
complete|Alther's Mill|qid=98386|map=Redridge Mountains|mapid=1433|x=42.7|y=38.5|note=Greater Tarantulas crawl on the slopes around Alther's Mill, north-east of the lake; their Tarantula Eggs lie on the ground among them: click six. Kill 12 Greater Tarantula; Click Tarantula Egg
complete|Blackrock Menace|qid=20|map=Redridge Mountains|mapid=1433|x=71|y=70.5|note=South-east from the mill, west of Galardell Valley's gnolls, to the Blackrock camps east of Stonewatch Keep. Renegades, Grunts and Outrunners fill them; keep east of the keep, whose orcs are elite. Weapon racks and swords lie about the camps; meat haunches, grain sacks and water barrels hold the supplies. Collect 10 Battleworn Axe from Blackrock Renegade
complete|Blackrock Blockade|qid=98387|map=Redridge Mountains|mapid=1433|x=68.3|y=79.4|note=Collect 8 Stolen Weapon from Weapon Rack: Stolen Weapon: weapon racks and swords on the ground; Collect 10 Blackrock Supplies: Blackrock Supplies: meat haunches, grain sacks, water barrels
complete|WANTED: Incinerator Gar'im|qid=95999|map=Redridge Mountains|mapid=1433|x=72.8|y=86.3|note=Gar'im keeps to the cave at the camps' south end with his imp and two orcs. Elite: group up if you can; solo, pull the orcs at the mouth first and interrupt his fire cast. Collect Broken Staff of Incinerator Gar'im from Incinerator Gar'im
complete|Solomon's Law|qid=91|map=Redridge Mountains|mapid=1433|x=77.7|y=59.3|note=North up the valley's east side. Shadowhide gnolls fill it; Lieutenant Fangore (26) and his two guards stand at its north end: clear the gnolls around him first and fight at full health. Stay out of Stonewatch Keep to the west until the watch tower: its orcs are elite. Collect 10 Shadowhide Pendant from Shadowhide Slayer: Shadowhide Pendant: any Shadowhide gnoll
complete|WANTED: Lieutenant Fangore|qid=180|map=Redridge Mountains|mapid=1433|x=75.1|y=37.1|note=Collect Fangore's Paw from Lieutenant Fangore
turnin|A Watchful Eye|qid=94|npc=Old Lion Statue|map=Redridge Mountains|mapid=1433|x=79|y=46.7|note=The Old Lion Statue stands at the valley's east edge.
accept|Looking Further|qid=248|npc=Old Lion Statue|map=Redridge Mountains|mapid=1433|x=79|y=46.7|why=Starts at an object: Old Lion Statue
turnin|Looking Further|qid=248|npc=An Empty Jar|map=Redridge Mountains|mapid=1433|x=58.3|y=49.9|note=West to the intact watch tower beside Stonewatch Keep: climb it and leave the Glyph in the empty jar at the top.
complete|WANTED: Gath'Ilzogg|qid=169|map=Redridge Mountains|mapid=1433|x=64.5|y=55.8|note=The keep stands beside the tower. Gath'Ilzogg (elite) waits in the keep's top room with two guards and a dragon; Blackrock Shadowcasters (elite) and Sentries stand on its west side, so pull one at a time on the way in, and hug the right wall as you enter his room so you don't pull him at once. Elite: group up if you can. Collect Head of Gath'Ilzogg from Gath'Ilzogg
complete|Howling in the Hills|qid=126|map=Redridge Mountains|mapid=1433|x=22.7|y=21.6|note=From the keep head back west along the lake's north shore and north up the Redridge Canyons. Just south of Render's Valley, Yowler, a level 25 gnoll, walks among the Redridge Alphas and Mystics. Collect Yowler's Paw from Yowler
complete|Blackrock Bounty|qid=128|map=Redridge Mountains|mapid=1433|x=23.5|y=17.2|note=From the keep head back west along the lake's north shore and north up the Redridge Canyons to Render's Valley; Lakeshire's hand-ins wait for Keeshan's escort, which ends there. Blackrock Champions camp in the valley. Kill 15 Blackrock Champion: Blackrock Champion, below ground
accept|Missing In Action|qid=219|npc=Corporal Keeshan|map=Redridge Mountains|mapid=1433|x=23.2|y=12.7|note=Keeshan hides at the very north end of the valley, by the Burning Steppes border. Escort him down to Lakeshire; Blackrock orcs ambush you on the way. Corporal Keeshan, below ground
complete|Missing In Action|qid=219|note=Escort Corporal Keeshan back to Redridge
turnin|WANTED: Gath'Ilzogg|qid=169|npc=Magistrate Solomon|map=Redridge Mountains|mapid=1433|x=24.8|y=44.2|note=Magistrate Solomon, in the town hall
turnin|WANTED: Incinerator Gar'im|qid=95999|npc=Magistrate Solomon|map=Redridge Mountains|mapid=1433|x=24.8|y=44.2|note=Magistrate Solomon, in the town hall
turnin|Solomon's Law|qid=91|npc=Bailiff Conacher|map=Redridge Mountains|mapid=1433|x=24.7|y=44.1|note=Into Lakeshire from the north with Keeshan: Bailiff Conacher and Magistrate Solomon in the town hall, Marshal Marris and Foreman Oslow at the north end of the bridge, then over the bridge to Guard Howe and the gryphons. Bailiff Conacher, in the town hall
turnin|WANTED: Lieutenant Fangore|qid=180|npc=Magistrate Solomon|map=Redridge Mountains|mapid=1433|x=24.8|y=44.2|note=Magistrate Solomon, in the town hall
turnin|Howling in the Hills|qid=126|npc=Verner Osgood|map=Redridge Mountains|mapid=1433|x=25.7|y=47|note=Verner Osgood, by the road on the way to the bridge
turnin|Missing In Action|qid=219|npc=Marshal Marris|map=Redridge Mountains|mapid=1433|x=28.2|y=48.8
turnin|Blackrock Menace|qid=20|npc=Marshal Marris|map=Redridge Mountains|mapid=1433|x=28.2|y=48.8
turnin|Blackrock Blockade|qid=98387|npc=Marshal Marris|map=Redridge Mountains|mapid=1433|x=28.2|y=48.8
turnin|Alther's Mill|qid=98386|npc=Foreman Oslow|map=Redridge Mountains|mapid=1433|x=27.3|y=48.7
turnin|Blackrock Bounty|qid=128|npc=Guard Howe|map=Redridge Mountains|mapid=1433|x=26.5|y=57.7|note=Guard Howe, by the gryphons south of the bridge
note|Next: the gryphon to Darkshire for Duskwood's second loop (the Duskwood guide).
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_05_DUSKWOOD|title=Duskwood|bracket=20-30|faction=Alliance|levels=27-29|zone=Duskwood|confidence=external|source=polestar|next=AP_ALLIANCE_06_WETLANDS
fly|Darkshire|note=Fly to Darkshire for Duskwood's second loop: from Lakeshire's gryphon master if you come from the Redridge guide.
turnin|Ghost Hair Thread|qid=149|npc=Blind Mary|map=Duskwood|mapid=1431|x=81.9|y=59.3|note=Her house stands on the hill south-east of Darkshire, above the Tranquil Gardens Cemetery. Inside
accept|Return the Comb|qid=154|npc=Blind Mary|map=Duskwood|mapid=1431|x=82|y=59.4
turnin|Look to the Stars|qid=175|npc=Blind Mary|map=Duskwood|mapid=1431|x=82|y=59.4
accept|Look to the Stars|qid=177|npc=Blind Mary|map=Duskwood|mapid=1431|x=82|y=59.4|note=Mary's Looking Glass: the Insane Ghoul, in the crypt of the cemetery just below
complete|Look to the Stars|qid=177|map=Duskwood|mapid=1431|x=80.9|y=72|era=1|note=The Insane Ghoul (26) hides in the small crypt by the Tranquil Gardens Cemetery, south of Darkshire; the glass is inside. Collect Mary's Looking Glass from Insane Ghoul: Mary's Looking Glass; inside
accept|An Old History Book|qid=337
turnin|Look to the Stars|qid=177|npc=Viktori Prism'Antras|map=Duskwood|mapid=1431|x=79.7|y=48|note=North into Darkshire: Viktori Prism'Antras's house stands at the east end of town, on the way in. Viktori Prism'Antras, inside
accept|Look to the Stars|qid=181|npc=Viktori Prism'Antras|map=Duskwood|mapid=1431|x=79.7|y=48|note=Look to the Stars: the ogres of Vul'Gol, on your Duskwood return
turnin|Return the Comb|qid=154|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3|note=Inside
accept|Deliver the Thread|qid=157|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3
turnin|Deliver the Thread|qid=157|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4|note=Head west along the road once more.
accept|Zombie Juice|qid=158|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4
complete|The Night Watch|qid=57|map=Duskwood|mapid=1431|x=22.6|y=40.5|era=1|note=On the way west to Sven Yorgen: Skeletal Fiends and Skeletal Horrors walk the cemetery's southern half, north of Raven Hill. Mor'Ladim, an elite, wanders the graves: keep away from him. Kill 15 Skeletal Fiend; Kill 15 Skeletal Horror
complete|Dusky Crab Cakes|qid=93|map=Duskwood|mapid=1431|x=10.5|y=41.5|era=1|note=Carrion Recluses lurk in the woods on the way west, and Venom Web Spiders, Pygmy Venom Web Spiders and Green Recluses crawl just south of Sven Yorgen's camp: each can drop a leg. Collect 6 Gooey Spider Leg from Green Recluse
turnin|Wolves at Our Heels|qid=226|npc=Lars|map=Duskwood|mapid=1431|x=7.6|y=33.4|note=Lars, at Sven Yorgen's camp
turnin|Sven's Camp|qid=230|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.6|y=33.9
accept|The Shadowy Figure|qid=262|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.6|y=33.9
turnin|The Legend of Stalvan|qid=67|npc=Old Footlocker|map=Westfall|mapid=1436|x=41.5|y=66.9|note=The Legend of Stalvan: west from Sven Yorgen's camp over the border into Westfall and on to Moonbrook, where the Old Footlocker stands among the Defias (15-18). Then hearth back to Darkshire.
accept|The Legend of Stalvan|qid=68|npc=Old Footlocker|map=Westfall|mapid=1436|x=41.5|y=66.9|why=Starts at an object: Old Footlocker
accept|The Legend of Stalvan|qid=68|npc=Old Footlocker|map=Westfall|mapid=1436|x=41.5|y=66.9|why=Starts at an object: Old Footlocker|note=The Legend of Stalvan: the Old Footlocker in Moonbrook, among the Defias (15-18), holds the next part. Then hearth back to Darkshire.
turnin|The Shadowy Figure|qid=262|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3|note=Hearth back to Darkshire if you bound at the Scarlet Raven Tavern on the first loop, or head back east along the road. Madame Eva, inside
accept|The Shadowy Search Continues|qid=265|npc=Madame Eva|map=Duskwood|mapid=1431|x=75.6|y=45.3
turnin|The Shadowy Search Continues|qid=265|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8|note=Clerk Daltry, in the town hall
accept|Inquire at the Inn|qid=266|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8
turnin|The Night Watch|qid=57|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.4|y=46.8|note=Commander Althea Ebonlocke, in the town hall
accept|The Night Watch|qid=58|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.4|y=46.8|note=Commander Althea Ebonlocke: the Plague Spreaders, with Abercrombie's ghouls on the next trip west
turnin|Inquire at the Inn|qid=266|npc=Tavernkeep Smitts|map=Duskwood|mapid=1431|x=74|y=44.9|note=Tavernkeep Smitts, in the tavern
accept|Finding the Shadowy Figure|qid=453|npc=Tavernkeep Smitts|map=Duskwood|mapid=1431|x=74|y=44.9
turnin|Zombie Juice|qid=158|npc=Tavernkeep Smitts|map=Duskwood|mapid=1431|x=74|y=44.9
accept|Gather Rot Blossoms|qid=156|npc=Tavernkeep Smitts|map=Duskwood|mapid=1431|x=74|y=44.9
turnin|The Legend of Stalvan|qid=68|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8|note=The Legend of Stalvan: Clerk Daltry, in the town hall, takes the footlocker's contents.
accept|The Legend of Stalvan|qid=69|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8|note=Clerk Daltry: for Innkeeper Farley in Goldshire, on the walk north to Stormwind
turnin|Dusky Crab Cakes|qid=93|npc=Chef Grual|map=Duskwood|mapid=1431|x=73.7|y=43.6|note=Chef Grual is in the Scarlet Raven Tavern too.
accept|Return to Jitters|qid=240|npc=Chef Grual|map=Duskwood|mapid=1431|x=73.7|y=43.6|note=For Jitters, at Raven Hill on the way west
accept|Return to Jitters|qid=240|npc=Chef Grual|map=Duskwood|mapid=1431|x=73.7|y=43.6|note=Chef Grual is in the Scarlet Raven Tavern. For Jitters, at Raven Hill on the way west
complete|Gather Rot Blossoms|qid=156|map=Duskwood|mapid=1431|x=79.2|y=57.5|era=1|note=Skeletal Horrors walk the hillside between Darkshire and the Tranquil Gardens Cemetery, south-east of town; they drop the Rot Blossoms. Collect 8 Rot Blossom from Skeletal Horror
turnin|Gather Rot Blossoms|qid=156|npc=Tavernkeep Smitts|map=Duskwood|mapid=1431|x=74|y=44.9|note=Inside
accept|Juice Delivery|qid=159|npc=Tavernkeep Smitts|map=Duskwood|mapid=1431|x=74|y=44.9
note|Sell and repair|map=Duskwood|mapid=1431|x=73|y=44.6
turnin|Juice Delivery|qid=159|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4|note=Head west to the hermit once more.
accept|Ghoulish Effigy|qid=133|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4
complete|Ghoulish Effigy|qid=133|map=Duskwood|mapid=1431|x=26.9|y=34.3|era=1|note=Every ghoul of the Raven Hill Cemetery's northern half can drop a rib: Flesh Eaters and Bone Chewers (24-27) are the easier kills; Plague Spreaders and Brain Eaters (27-29) drop them too. Mor'Ladim, an elite, wanders the graves: keep away from him. Careful: A Rotted One casts Summon Flesh Eating Worms as it dies, which brings extra adds. Careful: Lord Malathrom (31) and Commander Felstrom (32), both rares, haunt the cemetery's north and west, and Morbent Fel (32, elite) keeps to the house at its western edge: leave them be. Collect 7 Ghoul Rib from Brain Eater
complete|The Night Watch|qid=58|map=Duskwood|mapid=1431|x=26.3|y=34.2|era=1|note=Kill 20 Plague Spreader: Plague Spreader, for The Night Watch
turnin|Ghoulish Effigy|qid=133|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4
accept|Ogre Thieves|qid=134|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4
turnin|Finding the Shadowy Figure|qid=453|npc=Jitters|map=Duskwood|mapid=1431|x=18.1|y=56.1|note=Jitters hides in the house at the west end of Raven Hill.
accept|Return to Sven|qid=268|npc=Jitters|map=Duskwood|mapid=1431|x=18.1|y=56.1
turnin|Return to Jitters|qid=240|npc=Jitters|map=Duskwood|mapid=1431|x=18.1|y=56.1
turnin|Return to Sven|qid=268|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.9|y=34.1
accept|Proving Your Worth|qid=323|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.9|y=34.1
complete|Proving Your Worth|qid=323|map=Duskwood|mapid=1431|x=13.7|y=33.4|era=1|note=From level 28: the Skeletal Raiders, Healers and Warders stand in the west part of the Raven Hill Cemetery, just east of Sven Yorgen's camp. Careful: The Warders are 28-29 and the skeletons stand close together: pull one at a time. Careful: Mor'Ladim, an elite (35), wanders these graves too, and Commander Felstrom (32, rare) haunts the west part: keep away from both. Kill 15 Skeletal Raider; Kill 3 Skeletal Healer; Kill 3 Skeletal Warder
note|Next: training, then the flight from Stormwind to Menethil Harbor for the Wetlands.
turnin|Proving Your Worth|qid=323|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.9|y=34.1
accept|Seeking Wisdom|qid=269|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.9|y=34.1|note=For Bishop Farthing in Stormwind's Cathedral, on the walk north
goto|Agent Kearnen|map=Westfall|mapid=1436|x=68.5|y=70.1|era=1|radius=30|class=ROGUE
turnin|Mathias and the Defias|qid=2360|npc=Agent Kearnen|map=Westfall|mapid=1436|x=68.4|y=70.1|class=ROGUE|note=Head west along the road out of Raven Hill into Westfall. Agent Kearnen watches Klaven Mortwake's tower from the hills just inside the border. The Malformed Defias Drone (level 23) guarding the tower carries its key; Klaven's journal is in the chest at the top.
accept|Klaven's Tower|qid=2359|npc=Agent Kearnen|map=Westfall|mapid=1436|x=68.4|y=70.1|class=ROGUE
complete|Klaven's Tower|qid=2359|map=Westfall|mapid=1436|x=69.5|y=74|era=1|note=Collect Defias Tower Key from Malformed Defias Drone: Defias Tower Key: Malformed Defias Drone; Collect Klaven Mortwake's Journal from Duskwood Chest: Klaven Mortwake's Journal, in the chest|class=ROGUE
goto|Stormwind City|map=Stormwind|mapid=1453|x=69.5|y=85.5|era=1|radius=30|class=ROGUE|note=Head north through Elwynn to Stormwind; Mathias Shaw is at SI:7 in Old Town.
turnin|Klaven's Tower|qid=2359|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78|y=70.9|note=Master Mathias Shaw: Poisons, and Recipe: Thistle Tea|class=ROGUE
accept|The Touch of Zanzil|qid=2607|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78|y=70.9|note=The Touch of Zanzil: Doc Mixilpixil, in the cellar of the Barracks|class=ROGUE
turnin|The Touch of Zanzil|qid=2607|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=79.9|y=69.9|class=ROGUE
accept|The Touch of Zanzil|qid=2608|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=79.9|y=69.9|class=ROGUE
complete|The Touch of Zanzil|qid=2608|note=Diagnosis Complete: /lay down beside Doc Mixilpixil|class=ROGUE
turnin|The Touch of Zanzil|qid=2608|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=79.9|y=69.9|class=ROGUE
accept|The Touch of Zanzil|qid=2609|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=79.9|y=69.9|class=ROGUE
complete|The Touch of Zanzil|qid=2609|map=Stormwind|mapid=1453|x=50.6|y=60.1|note=Collect Spool of Light Chartreuse Silk Thread|class=ROGUE
turnin|The Touch of Zanzil|qid=2609|npc=Doc Mixilpixil|map=Stormwind|mapid=1453|x=79.9|y=69.9|note=Doc Mixilpixil: Eau de Mixilpixil|class=ROGUE
goto|Goldshire|map=Elwynn Forest|mapid=1429|x=43.5|y=65.3|era=1|radius=30|class=WARRIOR,PALADIN,HUNTER,PRIEST,SHAMAN,MAGE,WARLOCK,DRUID|note=North from Raven Hill through Elwynn: Goldshire is on the road to Stormwind.
train|Train at your class trainer|map=Elwynn Forest|mapid=1429|x=43.3|y=65.7|note=Your new spells|class=WARRIOR,PALADIN,HUNTER,PRIEST,MAGE,WARLOCK,DRUID
turnin|The Legend of Stalvan|qid=69|npc=Innkeeper Farley|map=Elwynn Forest|mapid=1429|x=43.7|y=65.8|note=The Legend of Stalvan: Innkeeper Farley is in Goldshire's Lion's Pride Inn; the chest with the letter is upstairs.
accept|The Legend of Stalvan|qid=70|npc=Innkeeper Farley|map=Elwynn Forest|mapid=1429|x=43.7|y=65.8
complete|The Legend of Stalvan|qid=70|map=Elwynn Forest|mapid=1429|x=44.2|y=65.8|era=1|note=Collect An Undelivered Letter from Storage Chest: An Undelivered Letter, from the Storage Chest upstairs
turnin|The Legend of Stalvan|qid=70|npc=Caretaker Folsom|map=Stormwind|mapid=1453|x=42.7|y=72.2|note=On into Stormwind: Caretaker Folsom (the arrow shows him) takes the letter; the Sealed Crate beside him holds the next clue.
accept|The Legend of Stalvan|qid=72|npc=Caretaker Folsom|map=Stormwind|mapid=1453|x=42.8|y=72.1
turnin|The Legend of Stalvan|qid=72|npc=Sealed Crate|map=Stormwind|mapid=1453|x=42.7|y=72|note=Sealed Crate, beside him
turnin|Seeking Wisdom|qid=269|npc=Bishop Farthing|map=Stormwind|mapid=1453|x=49.9|y=46.2|note=On into Stormwind: Bishop Farthing stands in the Cathedral of Light, on the way to the gryphon master. His next quest is for Glorin Steelbrow in Menethil Harbor, where the flight lands. Bishop Farthing, in the Cathedral of Light
accept|The Doomed Fleet|qid=270|npc=Bishop Farthing|map=Stormwind|mapid=1453|x=49.9|y=46.2|note=For Glorin Steelbrow in Menethil Harbor (the Wetlands guide)
goto|Cathedral of Light|map=Stormwind|mapid=1453|x=50.5|y=47.5|radius=30|race=Human|class=PALADIN|note=On into Stormwind: Gazin Tenorm and Duthorian Rall are in the Cathedral of Light, on the way to the gryphon master.
turnin|The Tome of Divinity|qid=1787|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human|class=PALADIN
accept|The Tome of Divinity|qid=1788|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human|class=PALADIN
goto|Cathedral of Light|map=Stormwind|mapid=1453|x=50.5|y=47.5|radius=30|race=Human|class=PALADIN|note=The Defias Script is already with Gazin Tenorm: take the last part of The Tome of Divinity from him, in the Cathedral of Light.
accept|The Tome of Divinity|qid=1788|npc=Gazin Tenorm|map=Stormwind|mapid=1453|x=49.7|y=45.3|race=Human|class=PALADIN
goto|Cathedral of Light|map=Stormwind|mapid=1453|x=50.5|y=47.5|radius=30|race=Human|class=PALADIN|note=Duthorian Rall stands in the Cathedral of Light, beside Gazin Tenorm.
turnin|The Tome of Divinity|qid=1788|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.4|note=Duthorian Rall: Redemption|race=Human|class=PALADIN
goto|Stormwind's Dwarven District|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30|class=SHAMAN
goto|Tram to Ironforge|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30|class=SHAMAN
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|class=SHAMAN|note=Stormwind has no shaman trainer: take the Deeprun Tram from the Dwarven District to Ironforge, train with Eldrun Stormbreaker, then ride the tram back.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=77.3|y=65.4|class=ROGUE|note=Train here, in Stormwind, before you go on.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_06_WETLANDS|title=Wetlands & Ashenvale|bracket=20-30|faction=Alliance|levels=29-31|zone=Wetlands|confidence=external|source=polestar|next=AP_ALLIANCE_07_THOUSAND_NEEDLES
goto|Cast Teleport: Moonglade|map=Moonglade|mapid=1450|x=56.3|y=32.5|era=1|radius=30|race=NightElf,Skyborne|class=DRUID
complete|Trial of the Sea Lion|qid=272|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|note=Dendrite Starblaze is upstairs in his building in Nighthaven, and the arrow cannot tell the floors apart. Use Half Pendant of Aquatic Agility; Collect Pendant of the Sea Lion from Shrine Of Remulos: Pendant of the Sea Lion: join the halves at the Shrine of Remulos|race=NightElf,Skyborne|class=DRUID
turnin|Trial of the Sea Lion|qid=272|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=NightElf,Skyborne|class=DRUID
accept|Aquatic Form|qid=5061|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=NightElf,Skyborne|class=DRUID|note=Take Aquatic Form from Dendrite Starblaze, upstairs in his building. Then Silva Fil'naveth in Nighthaven flies Druids straight to Rut'theran Village.
fly|Rut'theran Village|race=NightElf,Skyborne|class=DRUID
goto|Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30|race=NightElf,Skyborne|class=DRUID
turnin|Aquatic Form|qid=5061|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Take the portal up to the Cenarion Enclave, then fly back to Auberdine for the boat to Menethil Harbor. Mathrengyl Bearwalker: Aquatic Form|race=NightElf,Skyborne|class=DRUID
fly|Auberdine|race=NightElf,Skyborne|class=DRUID
goto|Boat to Auberdine|map=Stormwind|mapid=1453|x=22.7|y=56.7|radius=30|race=NightElf|class=PRIEST
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30|race=NightElf|class=PRIEST
fly|Rut'theran Village|race=NightElf|class=PRIEST
goto|Into Darnassus|map=Darnassus|mapid=1457|x=85.7|y=35.9|era=1|radius=30|race=NightElf|class=PRIEST
goto|Priestess Alathea|map=Darnassus|mapid=1457|x=39.5|y=81.2|era=1|radius=30|race=NightElf|class=PRIEST
turnin|Elune's Grace|qid=5673|npc=Priestess Alathea|map=Darnassus|mapid=1457|x=39.3|y=80.8|note=Priestess Alathea: Elune's Grace|race=NightElf|class=PRIEST
fly|Auberdine|race=NightElf|class=PRIEST
goto|Boat to Menethil Harbor|map=Darkshore|mapid=1439|x=32.4|y=43.8|era=1|radius=30|race=NightElf,Skyborne|class=PRIEST,DRUID|note=Take the boat from Auberdine's dock to Menethil Harbor.
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30
fly|Menethil Harbor
accept|The Third Fleet|qid=288|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7|note=The Third Fleet, if the Ashenvale guide's Menethil stop didn't do it: First Mate Fitzsimmons wants a Flagon of Dwarven Honeymead from Innkeeper Helbrek, both in the inn. First Mate Fitzsimmons, in the inn
note|Buy Flagon of Dwarven Honeymead from Innkeeper Helbrek|map=Wetlands|mapid=1437|x=10.6|y=60.8|note=Flagon of Dwarven Honeymead, from Innkeeper Helbrek
turnin|The Third Fleet|qid=288|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7
home|Deepwater Tavern|npc=Innkeeper Helbrek|map=Wetlands|mapid=1437|x=10.6|y=60.8
accept|The Cursed Crew|qid=289|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7
accept|War Banners|qid=464|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=Captain Stoutfist, by the keep; on the top floor
accept|From the Ashes|qid=98221|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=Captain Stoutfist: From the Ashes, the Attack Plans in the Angerfang Encampment
accept|Reclaiming Goods|qid=281|npc=Karl Boran|map=Wetlands|mapid=1437|x=8.4|y=58.7|note=Karl Boran, on the pier north of the inn
accept|Apprentice's Duties|qid=471|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8|note=James Halloran, by the docks
accept|Bloom of the Heavens|qid=98208|npc=Sylessa Duskwhisper|map=Wetlands|mapid=1437|x=7.9|y=55.8|note=Sylessa Duskwhisper, beside James Halloran by the docks
accept|Fall of Dun Modr|qid=472|npc=Harlo Barnaby|map=Wetlands|mapid=1437|x=10.8|y=55.8|note=Harlo Barnaby, by the north gate: Longbraid the Grim takes it at Dun Modr, at the north end of this visit's east loop
turnin|The Doomed Fleet|qid=270|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=The Doomed Fleet, from Bishop Farthing in Stormwind: Glorin Steelbrow stands in the Deepwater Tavern, south of the keep. His Lightforge Iron lies in the wreck just south of town, by Nord'el. Inside
accept|Lightforge Iron|qid=321|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6
accept|Lightforge Iron|qid=321|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=The Doomed Fleet is already with Glorin Steelbrow: take Lightforge Iron from him in the Deepwater Tavern, south of the keep.
accept|Highland Hides|qid=98815|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8|note=For your Excavation Site: Wetlands run, later in this guide: James Halloran, by the docks, wants hides from the raptors inside.
complete|Bloom of the Heavens|qid=98208|map=Wetlands|mapid=1437|x=12.2|y=63.8|era=1|note=Nord'el lies on the shore just south of Menethil Harbor, a short walk past the town's south end. Then follow the coast north out of town to the hovels. Collect Nord'el
turnin|Lightforge Iron|qid=321|npc=Waterlogged Chest|map=Wetlands|mapid=1437|x=12|y=64.1|note=The wreck of the Flying Osprey lies in the shallows south of the keep, beside Nord'el.
accept|The Lost Ingots|qid=324|npc=Waterlogged Chest|map=Wetlands|mapid=1437|x=12|y=64.1|why=Starts at an object: Waterlogged Chest
complete|The Lost Ingots|qid=324|map=Wetlands|mapid=1437|x=11.8|y=64.4|era=1|note=The Bluegill Raiders (28-29) on the beach south-west of Menethil carry the ingots. Collect 5 Lightforge Ingot from Bluegill Raider: Lightforge Ingot; underwater
turnin|The Lost Ingots|qid=324|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=Back north through Menethil: Glorin Steelbrow is in the Deepwater Tavern, on the way to the hovels. Inside
accept|Blessed Arm|qid=322|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=For Grimand Elmore in Stormwind, on this guide's Stormwind stop
turnin|Reclaiming Goods|qid=281|npc=Damaged Crate|map=Wetlands|mapid=1437|x=13.5|y=41.4|era=1|note=Follow the coast north out of Menethil into Bluegill Marsh. Three containers in the murloc hovels, south to north: the Damaged Crate, then the Sealed Barrel, then the Half-buried Barrel at the north end.
accept|The Search Continues|qid=284|npc=Damaged Crate|map=Wetlands|mapid=1437|x=13.4|y=41.3|why=Starts at an object: Damaged Crate
turnin|The Search Continues|qid=284|npc=Sealed Barrel|map=Wetlands|mapid=1437|x=13.6|y=38.2|era=1
accept|Search More Hovels|qid=285|npc=Sealed Barrel|map=Wetlands|mapid=1437|x=13.6|y=38|why=Starts at an object: Sealed Barrel
turnin|Search More Hovels|qid=285|npc=Half-buried Barrel|map=Wetlands|mapid=1437|x=13.9|y=34.8|era=1
accept|Return the Statuette|qid=286|npc=Half-buried Barrel|map=Wetlands|mapid=1437|x=13.8|y=34.9|why=Starts at an object: Half-buried Barrel
complete|The Cursed Crew|qid=289|map=Wetlands|mapid=1437|x=13.5|y=30.9|era=1|note=Follow the coast north to the wrecked ship. Cursed Sailors walk the beach, Cursed Marines the deck; First Mate Snellig stands on the beach by the bow. Giant Wetlands Crocolisks lurk on the coast just north of it. Careful: Fen Creepers hide in stealth where the river splits close to the ghost ship, and they can join a fight. Kill 5 Cursed Marine: Cursed Marine; careful: Nightveiled Rotheap, a level 31 elite, roams this coast; Kill 13 Cursed Sailor; Collect Snellig's Snuffbox from First Mate Snellig: Snellig's Snuffbox: First Mate Snellig
complete|Apprentice's Duties|qid=471|map=Wetlands|mapid=1437|x=15.2|y=29.2|era=1|note=Collect 6 Giant Crocolisk Skin from Giant Wetlands Crocolisk
turnin|Apprentice's Duties|qid=471|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8|note=In from the north: James Halloran by the docks, Karl Boran on the pier, Captain Stoutfist in the keep, then First Mate Fitzsimmons in the inn.
accept|Crocs of the Sky|qid=98072|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8
turnin|Bloom of the Heavens|qid=98208|npc=Sylessa Duskwhisper|map=Wetlands|mapid=1437|x=7.9|y=55.8|note=Sylessa Duskwhisper, beside him
accept|Bloom of the Heavens|qid=98209|npc=Sylessa Duskwhisper|map=Wetlands|mapid=1437|x=7.9|y=55.8|note=For Thundris Windweaver in Auberdine, on this guide's boat trip: keep it
turnin|Return the Statuette|qid=286|npc=Karl Boran|map=Wetlands|mapid=1437|x=8.2|y=58.4
accept|Return the Statuette|qid=98189|npc=Karl Boran|map=Wetlands|mapid=1437|x=8.2|y=58.4|note=Karl Boran: for Captain Stoutfist in the keep
turnin|Return the Statuette|qid=98189|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=Captain Stoutfist, on the top floor
accept|A Friend of the Family|qid=98190|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=For Bolvar Fordragon in Stormwind Keep: keep it
turnin|The Cursed Crew|qid=289|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7|note=First Mate Fitzsimmons, in the inn
accept|Lifting the Curse|qid=290|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7|note=First Mate Fitzsimmons: Captain Halyndor (30) is for the end of this visit, from level 29
note|Sell and repair|map=Wetlands|mapid=1437|x=11.3|y=59.5
complete|Ormer's Revenge|qid=295|map=Wetlands|mapid=1437|x=30.6|y=48.7|era=1|note=Follow the road east: the bigger raptors for Ormer's Revenge hunt in the valley just west of the excavation site. Kill 10 Mottled Scytheclaw; Kill 10 Mottled Razormaw
turnin|Ormer's Revenge|qid=295|npc=Ormer Ironbraid|map=Wetlands|mapid=1437|x=37.9|y=51.2|note=The excavation site sits on the hill south of the road: Ormer Ironbraid at the top, Prospector Whelgar below ground.
accept|Ormer's Revenge|qid=296|npc=Ormer Ironbraid|map=Wetlands|mapid=1437|x=37.9|y=51.2
accept|Uncovering the Past|qid=299|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3
complete|Uncovering the Past|qid=299|map=Wetlands|mapid=1437|x=36.1|y=49.8|era=1|note=The relics lie in the dig itself. Sarltooth, a big Razormaw, prowls the raptor valley just west of it. Goaz Warders (elite, 32) stand among the relics and the Loose Soil: work around them; don't pull them. Collect Ados Fragment from Ancient Relic; Collect Modr Fragment from Ancient Relic; Collect Golm Fragment from Ancient Relic; Collect Neru Fragment from Loose Soil: Neru Fragment: the Loose Soil
complete|Ormer's Revenge|qid=296|map=Wetlands|mapid=1437|x=33.3|y=51.5|era=1|note=Collect Sarltooth's Talon from Sarltooth
turnin|Ormer's Revenge|qid=296|npc=Ormer Ironbraid|map=Wetlands|mapid=1437|x=37.9|y=51.2
turnin|Uncovering the Past|qid=299|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3
accept|Understanding Our Present|qid=98216|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=Prospector Whelgar, below ground: the Titanic Keystone, from the elite Goaz Warders
complete|Understanding Our Present|qid=98216|note=The Goaz Warders stand just west of Whelgar's camp, and his Goaz Stone works beside one. Goaz Warder is elite: grouping up is advised. Use Goaz Stone; Collect Titanic Keystone from Goaz Warder|map=Wetlands|mapid=1437|x=37.7|y=51.6|era=1
turnin|Understanding Our Present|qid=98216|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=Below ground
accept|Gleaning Our Future|qid=98310|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=A new Goaz Stone, for the four titan watchers around the Wetlands; below ground. Their hearts drop from level 32 elites on the Dun Modr visit
complete|From the Ashes|qid=98221|map=Wetlands|mapid=1437|x=38.5|y=46.1|era=1|note=North from the dig into the Dragonmaw camp: click the four sets of Attack Plans. The Ironforge plan lies at the camp's west end, the other three further east. Chieftain Nek'rosh, an elite, stands apart to the south-east: From the Ashes doesn't need him. Click Attack Plan: Ironforge; Click Attack Plan: Menethil Harbor; Click Attack Plan: Southshore; Click Attack Plan: Thelsamar
complete|War Banners|qid=464|map=Wetlands|mapid=1437|x=45.5|y=44.7|era=1|note=Collect 8 Dragonmaw War Banner from Dragonmaw Battlemaster: Dragonmaw War Banner: the camp's Raiders and Swamprunners
complete|Fire Taboo|qid=277|map=Wetlands|mapid=1437|x=45.3|y=32.5|era=1|note=Fire Taboo is still short of its nine Crude Flint: the Mosshide Fenrunners and Trappers (22-24) along the river north-west of the Angerfang camp, south-west of Ironbeard's Tomb, drop them. Almost every one carries some. Careful: Maddened Rotclaws (25-26) roam the Green Belt around Rethiel the Greenwarden; Mosshide Brutes, Mystics and Alphas (24-27) hold the hills north-west of the Fenrunners' camp. Collect 9 Crude Flint from Mosshide Fenrunner
turnin|Fire Taboo|qid=277|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3|note=Follow the road east to the Green Belt; Rethiel the Greenwarden stands by the river. Fire Taboo's flint came with you from your last Wetlands visit.
accept|Blisters on the Land|qid=275|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3
accept|Razormaw Needling|qid=98245|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1|note=Howin Kindfeather camps among the Fenrunners, just west of Rethiel the Greenwarden. Razormaw Incisors: from the raptors by the Dragonmaw Gates, after the Fen Creepers
accept|Trying Times|qid=98246|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1|note=Trying Times: the Razormaw eggs, on the same walk
accept|Daily Delivery|qid=469|npc=Einar Stonegrip|map=Wetlands|mapid=1437|x=49.8|y=39.4|note=East from Howin Kindfeather: Einar Stonegrip stands beside the road. Einar Stonegrip: for James Halloran in Menethil
complete|Blisters on the Land|qid=275|map=Wetlands|mapid=1437|x=47.6|y=32.8|era=1|note=North-west from Einar Stonegrip to the river: Fen Creepers hide in its pools and along its banks all the way west to Sundown Marsh. Work west along it until you have twelve, then back east to Rethiel the Greenwarden. Careful: When out of combat, Fen Creepers cast Sneak from time to time, so they are stealthed and hard to see. Kill 12 Fen Creeper
turnin|Blisters on the Land|qid=275|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3
accept|Carnage|qid=98283|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3|note=Carnage, an elite raptor called out with a Maddened Rotclaw's flesh, on the Wetlands loop of the Hillsbrad Foothills guide
complete|Crocs of the Sky|qid=98072|map=Wetlands|mapid=1437|x=59.5|y=39.2|era=1|note=East from Rethiel the Greenwarden: the Crimson Whelps (25-26) nest in the hills north-east of the Angerfang Encampment, and the Highland Razormaws (27-28) hunt the highlands north of them, towards Dun Modr. The Perfect Razormaw Eggs lie in the raptors' nests. Careful: Carnage, an elite raptor, prowls the hills north of the whelps, and Ados, an elite Goaz Warder guardian, stands at the Dragonmaw Gates: give both room. The Dragonmaw east of Howin Kindfeather are elite too. Collect 8 Pristine Crimson Scale from Red Whelp
complete|Razormaw Needling|qid=98245|map=Wetlands|mapid=1437|x=67.2|y=38|era=1|note=Collect 10 Razormaw Incisor from Elder Razormaw
complete|Trying Times|qid=98246|map=Wetlands|mapid=1437|x=69.2|y=32.7|era=1|note=Collect 12 Perfect Razormaw Egg from Razormaw Eggs
turnin|Fall of Dun Modr|qid=472|npc=Longbraid the Grim|map=Wetlands|mapid=1437|x=49.7|y=18.3|note=North-west to the road and north along it to Dun Modr. Longbraid the Grim and Rhag Garmason stand together in the dwarves' camp on the east side of the road; the Dark Iron ruins west of it are full of elites: keep to the road. Careful: Modr (32, elite) walks the Dark Iron ruins about 55 yards west of Rhag Garmason; players have met it from the camp and the road: stay on the camp's east side.
accept|The Thandol Span|qid=631|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3|note=Rhag Garmason stands beside Longbraid the Grim in the dwarves' camp at Dun Modr, east of the road; keep out of the Dark Iron ruins west of it, where Modr (32, elite) walks.
turnin|The Thandol Span|qid=631|npc=Ebenezer Rustlocke's Corpse|map=Wetlands|mapid=1437|x=51.2|y=8|note=North along the road from Dun Modr towards the Thandol Span: Ebenezer Rustlocke's corpse lies under the span. His parchment goes back to Rhag Garmason. Careful: Two elite Dark Iron Saboteurs (28-29) stand by the corpse inside the span: loot the corpse and walk straight out without fighting, or, from level 31, pull them one at a time. Ebenezer Rustlocke's Corpse, inside
accept|The Thandol Span|qid=632|npc=Ebenezer Rustlocke's Corpse|map=Wetlands|mapid=1437|x=51.2|y=8|why=Starts at an object: Ebenezer Rustlocke's Corpse|note=the same corpse
turnin|The Thandol Span|qid=632|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3|note=Back down the road to Dun Modr: Rhag Garmason wants the Dark Iron explosives under the far end of the span destroyed. Keep to the camp's east side, away from Modr (32, elite) in the ruins.
accept|The Thandol Span|qid=633|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3
complete|The Thandol Span|qid=633|map=Arathi Highlands|mapid=1417|x=48.8|y=88|era=1|note=Over the Thandol Span: the Dark Irons' cache of explosives sits by its Arathi end. Careful: Dark Iron Shadowcasters (31-32) and Bombardiers (30-31), who fight from range, and a Supplier (31-32) stand within 15-25 yards of the cache: pull them one at a time to the bridge before you touch it. Click Cache of Explosives
accept|Sully Balloo's Letter|qid=637|note=In the river under the Arathi end of the span, a Waterlogged Envelope lies on the bottom: Sara Balloo in Ironforge, at the end of this guide, takes it.
turnin|The Thandol Span|qid=633|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3|note=Back over the span and down the road to Dun Modr, on the camp's east side, away from Modr (32, elite) in the ruins.
accept|Plea to the Alliance|qid=634|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3|note=For Captain Nials at Refuge Pointe, on your Arathi Highlands visit (30-40)
turnin|Razormaw Needling|qid=98245|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1|note=South along the road to the Green Belt: Howin Kindfeather camps among the Fenrunners, just west of Rethiel the Greenwarden.
turnin|Trying Times|qid=98246|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1
accept|Horrors in the Highland|qid=95646|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3|note=For your Excavation Site: Wetlands run, on the way back west: Rethiel the Greenwarden wants the root core of a Highland Horror inside.
goto|Excavation Site: Wetlands|map=Wetlands|mapid=1437|x=48|y=56.5|radius=30|note=Excavation Site: Wetlands is a dungeon for a group of five at about level 28 to 31. Its entrance lies just south of the road west, east of Whelgar's dig. Inside: the Thicket raptors and Shadetooth drop the hides for Halloran, a Highland Horror the root core for Rethiel the Greenwarden. Saltspine, Shadetooth and the Relic Guardian are the bosses; the Relic Guardian drops a Titan Relic, which starts a quest for Prospector Whelgar.
complete|Highland Hides|qid=98815|map=Wetlands|mapid=1437|x=48|y=56.5|note=Thicket Raptor Hide: Highland Hides: the hides, inside
complete|Horrors in the Highland|qid=95646|map=Wetlands|mapid=1437|x=48|y=56.5|note=Horrible Rootcore: Horrors in the Highland: the root core, inside
turnin|Lost Relic Carry|qid=95810|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=The Titan Relic from your Excavation Site: Wetlands run: Prospector Whelgar is below ground in his dig, west of the entrance on the way back west. Prospector Whelgar, below ground
accept|Prehistoric Prism|qid=98824|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=Prospector Whelgar: for High Explorer Magellas in Ironforge, at the end of this guide
accept|Prehistoric Prism|qid=98824|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=The Titan Relic is already with Prospector Whelgar: take Prehistoric Prism from him, below ground in his dig. Prospector Whelgar: for High Explorer Magellas in Ironforge, at the end of this guide
turnin|War Banners|qid=464|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=Hearth back to Menethil Harbor if you bound at the Deepwater Tavern, or walk west along the road: Captain Stoutfist stands on the top floor of Menethil Keep, James Halloran by the docks. On the top floor
turnin|From the Ashes|qid=98221|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5
accept|Nek'rosh's Gambit|qid=465|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=For the Dragonmaw catapult, on the Wetlands loop of the Hillsbrad Foothills guide
turnin|Daily Delivery|qid=469|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8|note=James Halloran, by the docks
turnin|Crocs of the Sky|qid=98072|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8
complete|Lifting the Curse|qid=290|map=Wetlands|mapid=1437|x=15.4|y=23.6|era=1|note=From level 29: north along the coast from Menethil to the wreck of the Intrepid. Captain Halyndor (30) is aboard, and the locked strongbox sits in the wreck. Careful: Cursed Marines (27-28) crowd the deck around him: clear them first. Nightveiled Rotheap, a level 31-32 elite, roams the Wetlands: give it a wide berth. Collect Intrepid Strongbox Key from Captain Halyndor: Intrepid Strongbox Key, from Captain Halyndor
turnin|Lifting the Curse|qid=290|npc=Intrepid's Locked Strongbox|map=Wetlands|mapid=1437|x=14.2|y=24
accept|The Eye of Paleth|qid=292|npc=Intrepid's Locked Strongbox|map=Wetlands|mapid=1437|x=14.2|y=24|why=Starts at an object: Intrepid's Locked Strongbox
turnin|The Eye of Paleth|qid=292|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=Back south to Menethil: Glorin Steelbrow stands in the Deepwater Tavern.
accept|Cleansing the Eye|qid=293|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=For Archbishop Benedictus in Stormwind, at the end of this guide
goto|Bluegill Raider|map=Wetlands|mapid=1437|x=8.6|y=69|era=1|radius=30|note=Still below level 28? That happens when you start this guide here without the Wetlands and Ashenvale quests of the guides before it: top up on the Bluegill Raiders along the coast just south of Menethil before the boat, so Ashenvale's level 28-32 quests aren't too hard.
level|28|note=grind on Bluegill Raider
turnin|Highland Hides|qid=98815|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8|note=Your Excavation Site hides: James Halloran, by the docks.
goto|Boat to Auberdine|map=Wetlands|mapid=1437|x=4.7|y=57|era=1|radius=30|note=The boat to Auberdine leaves from the far end of Menethil's western pier.
turnin|Bloom of the Heavens|qid=98209|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver stands at the north end of Auberdine, up the road from the dock. Nord'el, from Sylessa Duskwhisper in Menethil Harbor
turnin|Making Do|qid=97926|npc=Thundris Windweaver|map=Darkshore|mapid=1439|x=37.4|y=40.1|note=Thundris Windweaver stands at the north end of Auberdine. Alexston's reply, if you still carry it (the route hands it in on the Darkshore return's first Auberdine stop)
turnin|Escape Through Force|qid=994|npc=Terenthis|map=Darkshore|mapid=1439|x=39.3|y=43.5|note=Terenthis stands by the flight master. No Trek to Ashenvale yet? Give it a minute after the hand-in: Sentinel Selarin comes to Terenthis's side shortly after Volcor's escort is handed in. Changing layer can also find her. Terenthis: Volcor's escort from the end of Darkshore
accept|Trek to Ashenvale|qid=990|npc=Sentinel Selarin|map=Darkshore|mapid=1439|x=39.2|y=43.5|note=Sentinel Selarin, once she comes: Trek to Ashenvale, for Raene Wolfrunner in Astranaar
turnin|Researching the Corruption|qid=1275|npc=Gershala Nightwhisper|map=Darkshore|mapid=1439|x=38.3|y=43.1|note=Your Blackfathom Deeps brain stems: Gershala Nightwhisper stands a short walk west of Terenthis.
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30
fly|Astranaar
accept|Kayneth Stillwind|qid=4581|npc=Shindrell Swiftfire|map=Ashenvale|mapid=1440|x=34.6|y=48.8|note=Shindrell Swiftfire and Llana stand by Astranaar's flight master. For Kayneth Stillwind at Forest Song
accept|Seeking Caitlin|qid=95737|npc=Llana|map=Ashenvale|mapid=1440|x=34.9|y=48.5|note=Llana: Seeking Caitlin, for Caitlin Grassman in Menethil Harbor
accept|Fallen Sky Lake|qid=1035|npc=Pelturas Whitemoon|map=Ashenvale|mapid=1440|x=37.3|y=51.8|note=Pelturas Whitemoon, inside
turnin|Trek to Ashenvale|qid=990|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner stands in the inn, beside the innkeeper. Raene Wolfrunner: Trek to Ashenvale, if you still carry it from Darkshore
accept|Raene's Cleansing|qid=991|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner, at the inn, if you missed her first visit
turnin|Raene's Cleansing|qid=991|npc=Teronis' Corpse|map=Ashenvale|mapid=1440|x=20.2|y=42.4|note=Go west from Astranaar to Lake Falathim. Teronis lies on the shore among the Saltspittle murlocs.
accept|Raene's Cleansing|qid=1023|npc=Teronis' Corpse|map=Ashenvale|mapid=1440|x=20.2|y=42.4|note=The Saltspittle murlocs around Teronis at Lake Falathim drop the Glowing Gem.
complete|Raene's Cleansing|qid=1023|map=Ashenvale|mapid=1440|x=20.6|y=42.2|era=1|note=Collect Glowing Gem from Saltspittle Oracle
accept|Vile Satyr! Dryads in Danger!|qid=1021|npc=Illiyana|map=Ashenvale|mapid=1440|x=21.7|y=53.4|note=The two stand together at the western end of the road, south-west of Astranaar.
accept|The Howling Vale|qid=1022|npc=Sentinel Melyria Frostshadow|map=Ashenvale|mapid=1440|x=22.2|y=53
turnin|Therylune's Escape|qid=945|npc=Therysil|map=Ashenvale|mapid=1440|x=22.6|y=52|note=Therysil stands at the Shrine of Aessina, a short walk from Melyria and Illiyana. Therysil: Therylune's Escape, if you still carry it from Darkshore
turnin|Raene's Cleansing|qid=1023|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner, at the Astranaar inn
accept|Raene's Cleansing|qid=1024|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Take her message to Shael'dryn on the way east
turnin|Raene's Cleansing|qid=1024|npc=Shael'dryn|map=Ashenvale|mapid=1440|x=53.4|y=46.2|note=Follow the road east to the Howling Vale. Shael'dryn stands by the moonwell.
accept|Raene's Cleansing|qid=1026|npc=Shael'dryn|map=Ashenvale|mapid=1440|x=53.4|y=46.2|note=Follow the road east to the Howling Vale; Shael'dryn stands by the moonwell.
note|Collect Wooden Key from Withered Ancient|map=Ashenvale|mapid=1440|x=57.7|y=41.8|era=1|note=The Crazed and Withered Ancients north of the moonwell carry the Wooden Key; the worn chest it opens stands among them.
complete|Raene's Cleansing|qid=1026|map=Ashenvale|mapid=1440|x=54.4|y=35.3|era=1|note=Collect Iron Shaft from Worn Chest
turnin|Raene's Cleansing|qid=1026|npc=Shael'dryn|map=Ashenvale|mapid=1440|x=53.4|y=46.2
accept|Raene's Cleansing|qid=1027|npc=Shael'dryn|map=Ashenvale|mapid=1440|x=53.4|y=46.2
turnin|Vile Satyr! Dryads in Danger!|qid=1021|npc=Anilia|map=Ashenvale|mapid=1440|x=78.2|y=44.8|note=Follow the road east to the satyr camps of Xavian; Anilia hides at their edge.
accept|The Branch of Cenarius|qid=1031|npc=Anilia|map=Ashenvale|mapid=1440|x=78.2|y=44.8|note=Anilia: The Branch of Cenarius, from Geltharis (level 32): a fight for a group at this level
complete|The Branch of Cenarius|qid=1031|map=Ashenvale|mapid=1440|x=78|y=42.4|era=1|note=Geltharis leads the Xavian satyrs; he carries the branch. He is level 32, above you here, among level 29-30 satyrs: grouping up is advised. Collect Branch of Cenarius from Geltharis
turnin|Kayneth Stillwind|qid=4581|npc=Kayneth Stillwind|map=Ashenvale|mapid=1440|x=85.2|y=44.7|note=Forest Song, the Night Elf outpost at the eastern end of the road: Kayneth Stillwind stands there, Maseara Autumnmoon a few steps east of her.
accept|Forsaken Diseases|qid=1011|npc=Kayneth Stillwind|map=Ashenvale|mapid=1440|x=85.2|y=44.7
accept|Vengeful Trail|qid=98417|npc=Maseara Autumnmoon|map=Ashenvale|mapid=1440|x=86.2|y=45.9|note=Maseara Autumnmoon: her husband's trail in Satyrnaar, on the way back from the lake
complete|Raene's Cleansing|qid=1027|map=Ashenvale|mapid=1440|x=78.2|y=64.1|era=1|note=The Forsaken's camp lies in the woods south of Forest Song. Rotting Slimes in and around the Barrow Den leave a Rusty Chest when they die: open the chests until one holds the pommel. Careful: Non-elite Forsaken of about level 28-30 guard the camp. Some of them are stealthed, and the ones around the table often aggro together. Collect Iron Pommel from Rusty Chest
complete|Forsaken Diseases|qid=1011|map=Ashenvale|mapid=1440|x=75.2|y=71.8|era=1|note=Collect Bottle of Disease
complete|Fallen Sky Lake|qid=1035|map=Ashenvale|mapid=1440|x=66.7|y=82.2|era=1|note=The Shadethicket Oracle walks the shore of Fallen Sky Lake, south-west of the chests; the Gleaming Crescent Pendant lies north of the lake, on the way. Careful: Other mobs, some of them underwater, sit near the island. Clear them first so they don't join the fight when you pull the Oracle. Collect Fallen Moonstone from Shadethicket Oracle
accept|Gleaming Crescent Necklace|qid=98027|npc=Gleaming Crescent Pendant|map=Ashenvale|mapid=1440|x=62.9|y=71.5|why=Starts at an object: Gleaming Crescent Pendant|note=Gleaming Crescent Pendant: for Maliynn in Astranaar
complete|The Tower of Althalaxx|qid=1140|map=Ashenvale|mapid=1440|x=81.6|y=48.6|era=1|note=North from the lake to the satyr camp of Satyrnaar, just west of Forest Song: the Circle of Imprisonment stands in it, and Kurothel's Knapsack lies beside it with the Vine-Wrapped Scroll. Careful: The Felmusk Rogues in Night Run often go stealthed, and Satyrnaar has satyr casters. Click Circle of Imprisonment
complete|Vengeful Trail|qid=98417|map=Ashenvale|mapid=1440|x=81.7|y=49.2|era=1|note=Collect Vine-Wrapped Scroll from Kurothel's Knapsack: Vine-Wrapped Scroll, from Kurothel's Knapsack
turnin|Forsaken Diseases|qid=1011|npc=Kayneth Stillwind|map=Ashenvale|mapid=1440|x=85.2|y=44.7|note=Optional: Kayneth Stillwind also offers Insane Druids, three level 32 druids deep in The Dor'Danil Barrow Den, a cave of quickly respawning, stealthed mobs, and back to her afterwards. It is above your level here: take it only if you are grouped or want the extra XP; the guide doesn't need it.
accept|Insane Druids|qid=1012|npc=Kayneth Stillwind|map=Ashenvale|mapid=1440|x=85.2|y=44.7
turnin|Vengeful Trail|qid=98417|npc=Maseara Autumnmoon|map=Ashenvale|mapid=1440|x=86.2|y=45.9|note=Maseara Autumnmoon, a few steps east
goto|The Dor'Danil Barrow Den|map=Ashenvale|mapid=1440|x=76|y=75.5|radius=30
complete|Insane Druids|qid=1012|map=Ashenvale|mapid=1440|x=77.2|y=74|era=1|note=The three druids are inside The Dor'Danil Barrow Den, apart from each other: go in at its mouth, south of the Forsaken camp, not over the hill above them. Taneel Darkwood is in the eastern halls, Uthil Mooncall deepest down at the north-east end and Mavoris Cloudsbreak at the western end. Careful: The den has many mobs that respawn quickly, including stealthed undead and patrols, so extra mobs often join a fight. Kill Taneel Darkwood: Taneel Darkwood, inside The Dor'Danil Barrow Den; Kill Uthil Mooncall: Uthil Mooncall, inside The Dor'Danil Barrow Den; Kill Mavoris Cloudsbreak: Mavoris Cloudsbreak, inside The Dor'Danil Barrow Den
turnin|Insane Druids|qid=1012|npc=Kayneth Stillwind|map=Ashenvale|mapid=1440|x=85.2|y=44.7
complete|The Tower of Althalaxx|qid=1140|map=Ashenvale|mapid=1440|x=66.6|y=57|era=1|note=The second Circle of Imprisonment lies in the valley of Night Run, on the way west. Click Circle of Imprisonment
turnin|Raene's Cleansing|qid=1027|npc=Shael'dryn|map=Ashenvale|mapid=1440|x=53.4|y=46.2
accept|Raene's Cleansing|qid=1028|npc=Shael'dryn|map=Ashenvale|mapid=1440|x=53.4|y=46.2
turnin|Raene's Cleansing|qid=1028|npc=Hidden Shrine|map=Ashenvale|mapid=1440|x=56.4|y=49.2|note=The shrine sits on the hill just south-east of the moonwell; follow the winding path up.
accept|Raene's Cleansing|qid=1055|npc=Hidden Shrine|map=Ashenvale|mapid=1440|x=56.4|y=49.2|why=Starts at an object: Hidden Shrine
turnin|Raene's Cleansing|qid=1055|npc=Shael'dryn|map=Ashenvale|mapid=1440|x=53.4|y=46.2
accept|Raene's Cleansing|qid=1029|npc=Shael'dryn|map=Ashenvale|mapid=1440|x=53.4|y=46.2
complete|The Howling Vale|qid=1022|map=Ashenvale|mapid=1440|x=50.5|y=39.1|era=1|note=Take the tunnel into the Howling Vale; the tome lies in the ruins at its west end. Careful: Terrowulf Fleshrippers and Shadow Weavers (28-30) stand in tight packs around the tome, and the Terrowulf Packlord, a level 32 rare, walks the vale. Pull the wolves one at a time from the tunnel and let the Packlord pass first. Click Tome of Mel'Thandris
turnin|Raene's Cleansing|qid=1029|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner and Maliynn are in the inn; Pelturas Whitemoon is inside the building just south of it.
accept|Raene's Cleansing|qid=1030|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6
turnin|Gleaming Crescent Necklace|qid=98027|npc=Maliynn|map=Ashenvale|mapid=1440|x=36.5|y=50|note=Maliynn, in the inn
turnin|Fallen Sky Lake|qid=1035|npc=Pelturas Whitemoon|map=Ashenvale|mapid=1440|x=37.3|y=51.8|note=Pelturas Whitemoon, inside the building south of the inn
accept|An Aggressive Defense|qid=1025|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Not done on your first Ashenvale visit? Raene Wolfrunner also has An Aggressive Defense (the Foulweald, on the way to Krolg) and Culling the Threat (Dal Bloodclaw, on the way back from Maestra's Post). Raene Wolfrunner: An Aggressive Defense
accept|Culling the Threat|qid=1054|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Raene Wolfrunner: Culling the Threat
complete|An Aggressive Defense|qid=1025|map=Ashenvale|mapid=1440|x=50|y=59.9|era=1|note=On the way south-east to Krolg: the Foulweald furbolgs live in the woods south of the road, south-east of Astranaar. The Den Watcher and the Ursas guard the den. Kill Foulweald Den Watcher; Kill 2 Foulweald Ursa; Kill 10 Foulweald Totemic; Kill 12 Foulweald Warrior
accept|Elemental Bracers|qid=1016|npc=Sentinel Velene Starstrike|map=Ashenvale|mapid=1440|x=49.7|y=67.1|note=Sentinel Velene Starstrike is at Silverwind Refuge on the east shore of Mystral Lake, just north of the road to Krolg. Befouled Water Elementals wade in the lake, and Tideress, a level 27 water elemental among them, also drops the bracers.
complete|Elemental Bracers|qid=1016|map=Ashenvale|mapid=1440|x=49.6|y=71.3|era=1|note=Use Divining Scroll; Collect Divined Scroll: Kill the elementals for 5 Intact Elemental Bracers, then use the Divining Scroll
turnin|Elemental Bracers|qid=1016|npc=Sentinel Velene Starstrike|map=Ashenvale|mapid=1440|x=49.7|y=67.1
note|Use Dartol's Rod of Transformation|map=Ashenvale|mapid=1440|x=50.8|y=75|era=1|note=Krolg, a furbolg untouched by the corruption, sits south of the road below Mystral Lake. He only speaks to a furbolg, and Dartol's Rod of Transformation makes you one.
turnin|Raene's Cleansing|qid=1030|npc=Krolg|map=Ashenvale|mapid=1440|x=50.8|y=75
accept|Raene's Cleansing|qid=1045|npc=Krolg|map=Ashenvale|mapid=1440|x=50.8|y=75
complete|Raene's Cleansing|qid=1045|map=Ashenvale|mapid=1440|x=54.9|y=76|era=1|note=Ran Bloodtooth and his guards camp just east of Krolg. Careful: Wolves and spiders roam near the camp and can join a fight. Some of the wolves come in pairs. Kill 4 Bloodtooth Guard; Collect Ran Bloodtooth's Skull from Ran Bloodtooth: Ran Bloodtooth's Skull, from Ran Bloodtooth
turnin|Raene's Cleansing|qid=1045|npc=Krolg|map=Ashenvale|mapid=1440|x=50.8|y=75
accept|Raene's Cleansing|qid=1046|npc=Krolg|map=Ashenvale|mapid=1440|x=50.8|y=75
complete|Raene's Cleansing|qid=1046|note=Dartol's Rod of Transformation
turnin|The Howling Vale|qid=1022|npc=Sentinel Melyria Frostshadow|map=Ashenvale|mapid=1440|x=22.2|y=53|note=West from Krolg along the southern hills to the Shrine of Aessina: Melyria and Illiyana stand together by it.
accept|Velinde Starsong|qid=1037|npc=Sentinel Melyria Frostshadow|map=Ashenvale|mapid=1440|x=22.2|y=53|note=Sentinel Melyria Frostshadow: for Thyn'tel Bladeweaver in Darnassus, a hop from Auberdine on the way to the boat
turnin|The Branch of Cenarius|qid=1031|npc=Illiyana|map=Ashenvale|mapid=1440|x=21.7|y=53.4|note=Illiyana stands beside Melyria. Illiyana: the Branch of Cenarius
note|Abandon The Branch of Cenarius|note=Not grouped? The Branch of Cenarius (Geltharis, 32) is a fight for a group at this level: abandon it, the route doesn't come back for it.
note|Abandon Insane Druids|note=Not grouped? Insane Druids (the The Dor'Danil Barrow Den) is a fight for a group at this level: abandon it, the route doesn't come back for it.
turnin|The Tower of Althalaxx|qid=967|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7|note=Delgren the Purifier: The Tower of Althalaxx, if you still carry it from Darkshore
turnin|The Tower of Althalaxx|qid=1140|npc=Delgren the Purifier|map=Ashenvale|mapid=1440|x=26.1|y=38.7|note=North to Maestra's Post.
complete|Culling the Threat|qid=1054|map=Ashenvale|mapid=1440|x=39.6|y=36.3|era=1|note=From Maestra's Post, east to the Thistlefur camp north of Astranaar: Dal Bloodclaw leads the furbolgs there. Then south to Astranaar. Careful: The furbolgs near him usually join in when he is pulled. Killing the ones along his path first lets you fight him alone. Collect Dal Bloodclaw's Skull from Dal Bloodclaw
turnin|Raene's Cleansing|qid=1046|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6|note=Back east along the road from Maestra's Post to Astranaar: Raene Wolfrunner in the inn, the flight master at the west end.
turnin|An Aggressive Defense|qid=1025|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6
turnin|Culling the Threat|qid=1054|npc=Raene Wolfrunner|map=Ashenvale|mapid=1440|x=36.5|y=49.6
goto|Astranaar flight master|map=Ashenvale|mapid=1440|x=34.5|y=48|era=1|radius=30
fly|Auberdine
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30|note=From Auberdine's flight master, a short flight over the water to Rut'theran Village.
fly|Rut'theran Village
goto|Into Darnassus|map=Darnassus|mapid=1457|x=85.7|y=35.9|era=1|radius=30|note=Through the pink portal at Rut'theran Village, up into Darnassus.
turnin|Velinde Starsong|qid=1037|npc=Thyn'tel Bladeweaver|map=Darnassus|mapid=1457|x=62|y=39.2|note=Thyn'tel Bladeweaver stands on the Warrior's Terrace in the north of the city; Velinde's Locker is in the south of it.
accept|Velinde's Effects|qid=1038|npc=Thyn'tel Bladeweaver|map=Darnassus|mapid=1457|x=62|y=39.2
complete|Velinde's Effects|qid=1038|map=Darnassus|mapid=1457|x=62.2|y=82.8|era=1|note=Collect Velinde's Journal from Velinde's Locker: Velinde's Journal, in Velinde's Locker
turnin|Velinde's Effects|qid=1038|npc=Thyn'tel Bladeweaver|map=Darnassus|mapid=1457|x=61.6|y=39.6
accept|The Barrens Port|qid=1039|npc=Thyn'tel Bladeweaver|map=Darnassus|mapid=1457|x=61.6|y=39.6|note=Thyn'tel Bladeweaver: for Wharfmaster Dizzywig in Ratchet, on your Dustwallow Marsh trip at about 33 (30-40)
fly|Auberdine|note=Back through the portal to Rut'theran Village and fly to Auberdine for the boat.
goto|Boat to Menethil Harbor|map=Darkshore|mapid=1439|x=32.4|y=43.8|era=1|radius=30
turnin|Seeking Caitlin|qid=95737|npc=Caitlin Grassman|map=Wetlands|mapid=1437|x=11.8|y=58.7|note=Off the boat, Caitlin Grassman stands beside Menethil's inn, on the way to the flight master.
goto|Menethil Harbor flight master|map=Wetlands|mapid=1437|x=9.5|y=59.7|era=1|radius=30|note=Shellei Brondir is the flight master by Menethil's inn.
fly|Ironforge
accept|The Brassbolts Brothers|qid=1179|npc=Pilot Longbeard|map=Ironforge|mapid=1455|x=72.6|y=93.8
train|Train at your class trainer|map=Ironforge|mapid=1455|x=70.4|y=91|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
note|Sell and repair|map=Ironforge|mapid=1455|x=62.3|y=88.9
turnin|Prehistoric Prism|qid=98824|npc=High Explorer Magellas|map=Ironforge|mapid=1455|x=69.5|y=19.3|note=Prehistoric Prism: High Explorer Magellas stands in the Hall of Explorers, north-east of the Great Forge.
turnin|Chastise|qid=5645|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=26.9|y=8|note=High Priest Rohan and High Priestess Mims are in the Hall of Mysteries, in the Mystic Ward. High Priest Rohan: Chastise|race=Dwarf|class=PRIEST
turnin|Contingency Plan|qid=94819|npc=High Priestess Mims|map=Ironforge|mapid=1455|x=25.1|y=9.8|note=High Priestess Mims: Contingency Plan|race=Gnome|class=PRIEST
turnin|Sully Balloo's Letter|qid=637|npc=Sara Balloo|map=Ironforge|mapid=1455|x=63.2|y=67.3|note=Sully Balloo's letter, from the Thandol Span: Sara Balloo takes it here in Ironforge.
accept|Sara Balloo's Plea|qid=683|npc=Sara Balloo|map=Ironforge|mapid=1455|x=63.2|y=67.3|note=Sara Balloo: for King Magni, on the same Ironforge stop
turnin|Sara Balloo's Plea|qid=683|npc=King Magni Bronzebeard|map=Ironforge|mapid=1455|x=39.7|y=55.8|note=King Magni Bronzebeard holds court in the High Seat.
goto|Tram to Stormwind|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30
turnin|Expanding Horizons|qid=97914|npc=Baros Alexston|map=Stormwind|mapid=1453|x=57.6|y=47.8|note=Baros Alexston stands in the Cathedral Square. Baros Alexston: Expanding Horizons, Thundris Windweaver's letter, if you still carry it
turnin|Blessed Arm|qid=322|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.7|y=34.4|note=The tram comes in at the Dwarven District: Grimand Elmore works at the forge there. Grimand Elmore: Blessed Arm, from Glorin Steelbrow in Menethil
accept|The Missing Diplomat|qid=1274|npc=Thomas|map=Stormwind|mapid=1453|x=50|y=45.2|note=Take the Deeprun Tram from Tinker Town to Stormwind's Dwarven District, then walk to the Cathedral Square. Thomas, in the Cathedral of Light
turnin|Cleansing the Eye|qid=293|npc=Archbishop Benedictus|map=Stormwind|mapid=1453|x=50|y=45.6|note=Cleansing the Eye, from Glorin Steelbrow in Menethil: Archbishop Benedictus stands in the Cathedral of Light.
turnin|The Missing Diplomat|qid=1274|npc=Bishop DeLavey|map=Stormwind|mapid=1453|x=79.9|y=43.9
accept|The Missing Diplomat|qid=1241|npc=Bishop DeLavey|map=Stormwind|mapid=1453|x=79.9|y=43.9
turnin|A Friend of the Family|qid=98190|npc=Highlord Bolvar Fordragon|map=Stormwind|mapid=1453|x=79.8|y=39.2
accept|A Friend of the Family|qid=98191|npc=Highlord Bolvar Fordragon|map=Stormwind|mapid=1453|x=79.8|y=39.2
turnin|An Old History Book|qid=337|npc=Milton Sheaf|map=Stormwind|mapid=1453|x=76.9|y=30.4|note=Only if you looted An Old History Book in Duskwood
turnin|A Friend of the Family|qid=98191|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.6|y=49.8|note=Back to the Cathedral of Light: Lord Grayson Shadowbreaker stands inside.
accept|The Shamed Lieutenant|qid=98219|npc=Lord Grayson Shadowbreaker|map=Stormwind|mapid=1453|x=48.6|y=49.8|note=For Lieutenant Farren Orinelle in Southshore: keep it
accept|Quell the Uprising|qid=387|npc=Warden Thelwater|map=Stormwind|mapid=1453|x=50.5|y=67.1|note=For your Stockade run: Warden Thelwater keeps the Stockade's gate, south of the Cathedral Square.
turnin|Bazil Thredd|qid=389|npc=Warden Thelwater|map=Stormwind|mapid=1453|x=50.5|y=67.1|note=Warden Thelwater: Bazil Thredd, from Baros Alexston
accept|The Stockade Riots|qid=391|npc=Warden Thelwater|map=Stormwind|mapid=1453|x=50.5|y=67.1|note=Warden Thelwater: The Stockade Riots
goto|The Stockade|map=Stormwind|mapid=1453|x=50.8|y=67|radius=30|note=Stockade is a dungeon for a group of five, about levels 23 to 29, and a run takes under an hour. Its gate is Warden Thelwater's, south of the Cathedral Square. Inside: the Defias prisoners, convicts and insurgents for Thelwater, Dextren Ward's hand for Millstipe, and Bazil Thredd at the far end.
complete|Quell the Uprising|qid=387|note=Defias Prisoner; Defias Convict; Defias Insurgent: Quell the Uprising
complete|Crime and Punishment|qid=377|note=Hand of Dextren Ward: Crime and Punishment: Dextren Ward
complete|The Stockade Riots|qid=391|note=Head of Bazil Thredd: The Stockade Riots: Bazil Thredd
turnin|Quell the Uprising|qid=387|npc=Warden Thelwater|map=Stormwind|mapid=1453|x=50.5|y=67.1|note=Warden Thelwater, at the gate
turnin|The Stockade Riots|qid=391|npc=Warden Thelwater|map=Stormwind|mapid=1453|x=50.5|y=67.1|note=Warden Thelwater, at the gate
turnin|The Missing Diplomat|qid=1241|npc=Jorgen|map=Stormwind|mapid=1453|x=76.1|y=85.2
accept|The Missing Diplomat|qid=1242|npc=Jorgen|map=Stormwind|mapid=1453|x=76.1|y=85.2
turnin|The Missing Diplomat|qid=1242|npc=Elling Trias|map=Stormwind|mapid=1453|x=66.1|y=74.5|note=Elling Trias, the cheese shop in the Trade District
accept|The Missing Diplomat|qid=1243|npc=Elling Trias|map=Stormwind|mapid=1453|x=66.1|y=74.5
train|Train at your class trainer|map=Stormwind|mapid=1453|x=35.9|y=67.6|class=DRUID
note|Next: fly to Darkshire.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_07_THOUSAND_NEEDLES|title=Duskwood|bracket=30-40|faction=Alliance|levels=30-31|zone=Duskwood|confidence=external|source=polestar|next=AP_ALLIANCE_30_40_01_HILLSBRAD_FOOTHILLS
goto|Darkshire|map=Duskwood|mapid=1431|x=74.8|y=44.2|era=1|radius=30
home|Darkshire|npc=Innkeeper Trelayne|map=Duskwood|mapid=1431|x=73.8|y=44.3|note=Innkeeper Trelayne, Scarlet Raven Tavern
turnin|The Missing Diplomat|qid=1243|npc=Watcher Backus|map=Duskwood|mapid=1431|x=74.7|y=44|note=Watcher Backus, at the north entrance of town; walks around Darkshire: look inside the circle on the map
accept|The Missing Diplomat|qid=1244|npc=Watcher Backus|map=Duskwood|mapid=1431|x=74.7|y=44
turnin|The Night Watch|qid=57|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.7|y=46.6|note=The Night Watch's skeletons, from your last Duskwood visit: Commander Althea is in the town hall.
accept|The Night Watch|qid=58|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.7|y=46.6|note=once The Night Watch's skeletons are handed in
turnin|The Night Watch|qid=58|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.7|y=46.6|note=The Night Watch's Plague Spreaders, from your last Duskwood visit: Commander Althea is in the town hall.
turnin|Crime and Punishment|qid=377|npc=Councilman Millstipe|map=Duskwood|mapid=1431|x=71.9|y=47.6|note=Crime and Punishment, from your Stockade run: Councilman Millstipe is in the town hall, beside Commander Althea.
accept|Worgen in the Woods|qid=173|npc=Calor|map=Duskwood|mapid=1431|x=75.1|y=48|note=You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it. Calor, by the town hall
complete|Worgen in the Woods|qid=173|map=Duskwood|mapid=1431|x=65|y=45.8|era=1|note=The worgen hold the woods of Brightwood, west of Darkshire and north of the road. Pull them one at a time. Kill 6 Nightbane Shadow Weaver
turnin|Worgen in the Woods|qid=173|npc=Calor|map=Duskwood|mapid=1431|x=75.1|y=48
accept|Worgen in the Woods|qid=221|npc=Calor|map=Duskwood|mapid=1431|x=75.1|y=48
complete|Worgen in the Woods|qid=221|map=Duskwood|mapid=1431|x=67.6|y=45.9|era=1|note=The Dark Runners prowl the woods south of the road, west of Darkshire. Kill 12 Nightbane Dark Runner
turnin|Worgen in the Woods|qid=221|npc=Calor|map=Duskwood|mapid=1431|x=75.1|y=48
accept|Worgen in the Woods|qid=222|npc=Calor|map=Duskwood|mapid=1431|x=75.1|y=48
complete|Look to the Stars|qid=177|map=Duskwood|mapid=1431|x=80.9|y=72|era=1|note=The Insane Ghoul hides in the small crypt by the Tranquil Gardens Cemetery, south of Darkshire. Calor's Nightbane Vile Fangs and Tainted Ones (level 29-31) roam the woods around it: they come at the end of this guide, a level later. Collect Mary's Looking Glass from Insane Ghoul: Mary's Looking Glass; inside
turnin|Look to the Stars|qid=177|npc=Viktori Prism'Antras|map=Duskwood|mapid=1431|x=79.7|y=48|note=Viktori Prism'Antras, inside
accept|Look to the Stars|qid=181|npc=Viktori Prism'Antras|map=Duskwood|mapid=1431|x=79.7|y=48
note|Sell and repair|map=Duskwood|mapid=1431|x=73.6|y=48.7
accept|Merrick's Bow|qid=96138|note=Head south-west from Darkshire to the ogre mound. Abercrombie's Crate sits in the camp at its entrance; Splinter Fist ogres guard it. Zzarc' Vul is inside the ogre mound's cave: go in by the cave mouth on the mound's west side. Only if a Lost Watcher dropped Merrick's Bow: right-click it
complete|Merrick's Bow|qid=96138|map=Duskwood|mapid=1431|x=36.6|y=77.4|era=1|note=Kill 8 Splinter Fist Warrior; Kill 4 Splinter Fist Taskmaster
complete|Look to the Stars|qid=181|map=Duskwood|mapid=1431|x=38|y=80|era=1|note=Collect Ogre's Monocle from Zzarc' Vul: Below ground
complete|Ogre Thieves|qid=134|map=Duskwood|mapid=1431|x=33.4|y=76.3|era=1|note=Collect Abercrombie's Crate
complete|The Missing Diplomat|qid=1244|map=Duskwood|mapid=1431|x=23.9|y=72.1|era=1|note=The Defias camp lies in the south-west of Duskwood, south of Raven Hill near the Westfall border. The strongbox stands among the tents. Collect Defias Docket from Defias Strongbox: Defias Docket; inside
turnin|Ogre Thieves|qid=134|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4
accept|Note to the Mayor|qid=160|npc=Abercrombie|map=Duskwood|mapid=1431|x=27.9|y=31.4
complete|The Night Watch|qid=58|map=Duskwood|mapid=1431|x=26.3|y=34.2|era=1|note=The Plague Spreaders walk the northern half of the Raven Hill Cemetery. Mor'Ladim, an elite, wanders the graves: keep away from him. Skeletal Raiders, Healers and Warders hold the west part of the cemetery, just east of Sven Yorgen's camp. Careful: The skeletons in the catacombs are packed close together, so you can easily pull extra mobs. Kill 20 Plague Spreader
complete|Proving Your Worth|qid=323|map=Duskwood|mapid=1431|x=18.3|y=35.7|era=1|note=Kill 3 Skeletal Warder; Kill 15 Skeletal Raider; Kill 3 Skeletal Healer
accept|The Weathered Grave|qid=225|npc=A Weathered Grave|map=Duskwood|mapid=1431|x=17.6|y=29.2|why=Starts at an object: A Weathered Grave|note=The grave stands among the skeletons at the cemetery's north-west corner, on the way to Sven Yorgen. Its quest and the next are talk-only, to Sirra Von'Indi and Commander Althea in Darkshire: level 35 quests, but no fight.
turnin|Proving Your Worth|qid=323|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.9|y=34.1
accept|Seeking Wisdom|qid=269|npc=Sven Yorgen|map=Duskwood|mapid=1431|x=7.9|y=34.1|note=For Bishop Farthing in Stormwind, in the next guide
turnin|Note to the Mayor|qid=160|npc=Lord Ello Ebonlocke|map=Duskwood|mapid=1431|x=71.8|y=46.5|note=Hearth back to Darkshire (bound at the start of this guide): Sven Yorgen's camp is at the far west of Duskwood. Lord Ello Ebonlocke, in the town hall
accept|Translate Abercrombie's Note|qid=251|npc=Lord Ello Ebonlocke|map=Duskwood|mapid=1431|x=71.8|y=46.5
turnin|Translate Abercrombie's Note|qid=251|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6|note=Sirra Von'Indi, in the house behind the town hall
turnin|The Weathered Grave|qid=225|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6
accept|Morgan Ladimore|qid=227|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6
turnin|Merrick's Bow|qid=96138|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6
accept|Wait for Sirra to Finish|qid=401|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6
turnin|Wait for Sirra to Finish|qid=401|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6|note=Wait a moment, then speak with her again
accept|Translation to Ello|qid=252|npc=Sirra Von'Indi|map=Duskwood|mapid=1431|x=72.5|y=47.6
turnin|Translation to Ello|qid=252|npc=Lord Ello Ebonlocke|map=Duskwood|mapid=1431|x=72.1|y=46.6
turnin|Morgan Ladimore|qid=227|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.4|y=46.8
turnin|The Night Watch|qid=58|npc=Commander Althea Ebonlocke|map=Duskwood|mapid=1431|x=73.4|y=46.8
turnin|The Missing Diplomat|qid=1244|npc=Watcher Backus|map=Duskwood|mapid=1431|x=74.8|y=44.4|note=Watcher Backus walks around Darkshire: look inside the circle on the map
accept|The Missing Diplomat|qid=1245|npc=Watcher Backus|map=Duskwood|mapid=1431|x=74.8|y=44.4|note=For Elling Trias in Stormwind, in the next guide
complete|Worgen in the Woods|qid=222|map=Duskwood|mapid=1431|x=72.4|y=67.4|era=1|note=The strongest worgen roam the woods south of Darkshire, west and south of the Tranquil Gardens Cemetery. Careful: Curse of Blood lasts 10 minutes and adds 13 to each hit of physical damage you take. Careful: Some worgen outside the cave stand in groups, including one camp of four. To avoid adds, pull them one at a time from the raised ground next to the cave entrance. Careful: Gutspill, a level 32 abomination, walks these woods: let it pass. Kill 8 Nightbane Vile Fang; Kill 8 Nightbane Tainted One
turnin|Worgen in the Woods|qid=222|npc=Calor|map=Duskwood|mapid=1431|x=75.1|y=48
accept|Worgen in the Woods|qid=223|npc=Calor|map=Duskwood|mapid=1431|x=75.1|y=48
turnin|Worgen in the Woods|qid=223|npc=Jonathan Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.8|note=Jonathan Carevin, by Elaine Carevin's house; inside
turnin|Look to the Stars|qid=181|npc=Viktori Prism'Antras|map=Duskwood|mapid=1431|x=79.7|y=48|note=Viktori Prism'Antras's house stands at the east end of town, on the way to the flight master. Inside
goto|Darkshire flight master|map=Duskwood|mapid=1431|x=77.6|y=44.4|era=1|radius=30
fly|Menethil Harbor
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_30_40_01_HILLSBRAD_FOOTHILLS|title=Wetlands & Hillsbrad Foothills|bracket=30-40|faction=Alliance|levels=31-32|zone=Wetlands|confidence=external|source=polestar|next=AP_ALLIANCE_30_40_03_ASHENVALE
accept|Old Habits|qid=98223|npc=Tattered Spellbook|map=Wetlands|mapid=1437|x=53.5|y=54.6|why=Starts at an object: Tattered Spellbook|note=Tattered Spellbook: for Captain Stoutfist
turnin|Nek'rosh's Gambit|qid=465|npc=Dragonmaw Catapult|map=Wetlands|mapid=1437|x=47.5|y=47.2|note=South-east from Menethil to the Dragonmaw's Angerfang Encampment: the first catapult stands on the way, and the Tattered Spellbook lies in the camp.
accept|Defeat Nek'rosh|qid=474|npc=Dragonmaw Catapult|map=Wetlands|mapid=1437|x=47.5|y=47.2|why=Starts at an object: Dragonmaw Catapult
complete|Defeat Nek'rosh|qid=474|map=Wetlands|mapid=1437|x=53.5|y=54.7|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Chieftain Nek'rosh is a level 32 elite: most classes solo it at level 34, but you may need help. Skip it if you are alone: the route has you grind the XP back. Careful: Shadowcasters stand on either side of him, and at least one is linked to him, so it joins when he is pulled. Non-elite centurions and captains are spread around his ring of tents. Collect Nek'rosh's Head from Chieftain Nek'rosh
complete|Gleaning Our Future|qid=98310|map=Wetlands|mapid=1437|x=67.6|y=71.2|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Golm, Ados, Neru and Modr are level 32 elites, each called up by using the Goaz Stone beside it. Skip them if you are alone. Golm stands in the south-eastern hills. Collect Heart of Golm from Golm
complete|Gleaning Our Future|qid=98310|map=Wetlands|mapid=1437|x=77.4|y=47.1|note=North-east to the Dragonmaw Gates: Ados stands at the gates (use the Goaz Stone). Collect Heart of Ados from Ados
complete|Crocs of the Sky|qid=98072|map=Wetlands|mapid=1437|x=71.6|y=47.4|era=1|note=The whelps nest in the hills north-east of the Angerfang Encampment, and the Razormaw raptors hunt the highlands on the way north to Dun Modr. The Maddened Rotclaws that roam these hills and the Green Belt drop the Malignant Rotclaw Flesh that calls Carnage out. Carnage is elite: grouping up is advised. Collect 8 Pristine Crimson Scale from Flamesnorting Whelp
complete|Carnage|qid=98283|map=Wetlands|mapid=1437|x=71.9|y=50.3|era=1|note=Collect Malignant Rotclaw Flesh from Maddened Rotclaw: Malignant Rotclaw Flesh, for Carnage
complete|Razormaw Needling|qid=98245|map=Wetlands|mapid=1437|x=72|y=39.9|era=1|note=Collect 10 Razormaw Incisor from Elder Razormaw
complete|Carnage|qid=98283|map=Wetlands|mapid=1437|x=70|y=29|era=1|note=Carnage only comes out when the Malignant Rotclaw Flesh is used at his lair on the hill north of the Dragonmaw Gates. He is a level 30 elite: grouping up is advised. Use Malignant Rotclaw Flesh: Carnage comes out to it; Collect Carnage's Head from Carnage
complete|Trying Times|qid=98246|map=Wetlands|mapid=1437|x=69.2|y=32.7|era=1|note=The Perfect Razormaw Eggs for Trying Times lie in the raptors' nests in the hills around Carnage. Collect 12 Perfect Razormaw Egg from Razormaw Eggs
complete|Gleaning Our Future|qid=98310|map=Wetlands|mapid=1437|x=60.9|y=22|note=Neru stands in the hills between the Dragonmaw Gates and Dun Modr (use the Goaz Stone). Collect Heart of Neru from Neru
turnin|Carnage|qid=98283|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3|note=With Carnage's head and the flesh
turnin|Fall of Dun Modr|qid=472|npc=Longbraid the Grim|map=Wetlands|mapid=1437|x=49.7|y=18.3|note=North along the road to Dun Modr. Longbraid the Grim and Rhag Garmason stand together in the dwarves' camp on the east side of the road; the Dark Iron ruins west of it are full of elites.
accept|The Thandol Span|qid=631|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3
accept|The Dark Iron War|qid=303|npc=Motley Garmason|map=Wetlands|mapid=1437|x=49.6|y=18.1|note=The Dark Iron War is a group quest: 30 elite Dark Irons (27-31) in the ruins west of the camp. Skip it if you are alone. Motley Garmason, in the camp
accept|Bring Back a Bang|qid=88756|npc=Ashlan Stonesmirk|map=Wetlands|mapid=1437|x=50|y=18.3|note=Bring Back a Bang is a group quest: the Stolen Explosives lie in the Dark Iron camp on Direforge Hill, south-east of Dun Modr, among the same elite dwarves. Skip it if you are alone. Ashlan Stonesmirk, in the camp
accept|Spark of Freedom|qid=87491|npc=Renegade Fire Elemental|map=Wetlands|mapid=1437|x=45.6|y=16.7|note=These are elite mobs: grouping up is encouraged, look for people to do it with. The Captive Fire Elemental is held at the far west end of the Dark Iron ruins, past level 27-30 elite dwarves, and Balgaras the Foul (34, elite) can be among them. Lead it east out of the ruins, then hand it in to Roggo Harlbarrow in the camp. Skip it if you are alone. Captive Fire Elemental
complete|Spark of Freedom|qid=87491|map=Wetlands|mapid=1437|x=47.8|y=16.8|era=1|note=Escort the fire elemental out of Dun Modr
turnin|Spark of Freedom|qid=87491|npc=Roggo Harlbarrow|map=Wetlands|mapid=1437|x=49.8|y=18
complete|Gleaning Our Future|qid=98310|map=Wetlands|mapid=1437|x=50|y=17.7|era=1|note=Modr stands in the ruins of Dun Modr (use the Goaz Stone). Collect Heart of Modr from Modr
complete|The Dark Iron War|qid=303|map=Wetlands|mapid=1437|x=49|y=17.1|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Dark Iron Dwarves, Tunnelers, Saboteurs and Demolitionists (27-31) fill the ruins west of the camp; Balgaras the Foul (34, elite) walks among them. Kill 15 Dark Iron Dwarf; Kill 5 Dark Iron Tunneler; Kill 5 Dark Iron Saboteur; Kill 5 Dark Iron Demolitionist
complete|Bring Back a Bang|qid=88756|map=Wetlands|mapid=1437|x=61.6|y=26.6|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. South-east of Dun Modr, about 500 yards, the Dark Irons camp on Direforge Hill: the Stolen Explosives lie among their tents. Then back past the camp and north to the Thandol Span. Collect 3 Stolen Explosives
turnin|The Thandol Span|qid=631|npc=Ebenezer Rustlocke's Corpse|map=Wetlands|mapid=1437|x=51.2|y=8|note=North along the road from Dun Modr towards the Thandol Span: Ebenezer Rustlocke's corpse lies under the span. Rustlocke's parchment goes back to Rhag Garmason. Two elite Dark Iron Saboteurs stand by the corpse inside the span: pull them one at a time, or loot the corpse and run out. Ebenezer Rustlocke's Corpse, inside
accept|The Thandol Span|qid=632|npc=Ebenezer Rustlocke's Corpse|map=Wetlands|mapid=1437|x=51.2|y=8|why=Starts at an object: Ebenezer Rustlocke's Corpse|note=the same corpse
turnin|The Thandol Span|qid=632|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3|note=Back down the road to Dun Modr: Rhag Garmason wants the Dark Iron explosives under the far end of the span destroyed.
accept|The Thandol Span|qid=633|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3
turnin|The Dark Iron War|qid=303|npc=Motley Garmason|map=Wetlands|mapid=1437|x=49.6|y=18.1|note=in the camp, beside Rhag Garmason
turnin|Bring Back a Bang|qid=88756|npc=Ashlan Stonesmirk|map=Wetlands|mapid=1437|x=50|y=18.3|note=in the camp, beside Rhag Garmason
complete|The Thandol Span|qid=633|map=Arathi Highlands|mapid=1417|x=48.8|y=88|era=1|note=Over the Thandol Span: the Dark Irons' cache of explosives sits by its Arathi end. Click Cache of Explosives
accept|Sully Balloo's Letter|qid=637
turnin|The Thandol Span|qid=633|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3|note=Back over the span and down the road through Dun Modr on the way south.
accept|Plea to the Alliance|qid=634|npc=Rhag Garmason|map=Wetlands|mapid=1437|x=49.8|y=18.3|note=for Captain Nials at Refuge Pointe, in the Arathi Highlands guide
turnin|Razormaw Needling|qid=98245|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1
turnin|Horrors in the Highland|qid=95646|npc=Rethiel the Greenwarden|map=Wetlands|mapid=1437|x=56.2|y=40.3|note=The root core from your Excavation Site: Wetlands run: Rethiel the Greenwarden stands by the river, just east of Howin Kindfeather.
turnin|Trying Times|qid=98246|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1|note=Trying Times: the eggs
accept|Death to the Dragonmaw|qid=98291|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1|note=Death to the Dragonmaw is a group quest: 16 elite Dragonmaw (29-30) in Dragonmaw Retreat, just east of Howin Kindfeather. Skip it if you are alone.
complete|Death to the Dragonmaw|qid=98291|map=Wetlands|mapid=1437|x=48.6|y=41.2|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. The Dragonmaw Reclaimers, Soulbinders and Infiltrators (29-30, elite) camp just east of Howin Kindfeather. Kill 8 Dragonmaw Reclaimer; Kill 5 Dragonmaw Soulbinder; Kill 3 Dragonmaw Infiltrator
turnin|Death to the Dragonmaw|qid=98291|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1|note=back west to Howin Kindfeather
turnin|Gleaning Our Future|qid=98310|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=Below ground
accept|For Further Study|qid=98313|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=For Historian Karnik in Ironforge, at the end of this guide
turnin|Lost Relic Carry|qid=95810|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=The Titan Relic from your Excavation Site: Wetlands run: Prospector Whelgar is below ground in his dig, south of the road west. Prospector Whelgar, below ground
accept|Prehistoric Prism|qid=98824|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=Prospector Whelgar: for High Explorer Magellas in Ironforge, at the end of this guide
accept|Prehistoric Prism|qid=98824|npc=Prospector Whelgar|map=Wetlands|mapid=1437|x=38.7|y=52.3|note=The Titan Relic is already with Prospector Whelgar: take Prehistoric Prism from him, below ground in his dig, south of the road west. Prospector Whelgar: for High Explorer Magellas in Ironforge, at the end of this guide
turnin|Old Habits|qid=98223|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=West along the road to Menethil. On the top floor
accept|Fiora Longears|qid=1132|npc=Red Jack Flint|map=Wetlands|mapid=1437|x=9.9|y=57.9|note=West along the road to Menethil. Red Jack Flint, by the keep's door: for Fiora Longears in Theramore, in the next guide
turnin|Defeat Nek'rosh|qid=474|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=Captain Stoutfist stands on the top floor of Menethil Keep: go up inside, the arrow cannot tell the floors apart.
accept|This Land Was Their Land|qid=98230|npc=Captain Stoutfist|map=Wetlands|mapid=1437|x=9.8|y=57.5|note=Captain Stoutfist: for Howin Kindfeather, back east along the road
turnin|This Land Was Their Land|qid=98230|npc=Howin Kindfeather|map=Wetlands|mapid=1437|x=49.2|y=42.1|note=Back east along the road to the Green Belt: Howin Kindfeather camps among the Fenrunners, just west of Rethiel the Greenwarden. Then west again to Menethil for the boat.
turnin|Crocs of the Sky|qid=98072|npc=James Halloran|map=Wetlands|mapid=1437|x=8.4|y=55.8|note=James Halloran stands by the docks; First Mate Fitzsimmons sits in the Deepwater Tavern, south of the keep.
accept|Lifting the Curse|qid=290|npc=First Mate Fitzsimmons|map=Wetlands|mapid=1437|x=10.8|y=59.7
complete|Lifting the Curse|qid=290|map=Wetlands|mapid=1437|x=15.4|y=23.6|era=1|note=North along the coast from Menethil to the wreck of the Intrepid: Captain Halyndor (30) is aboard, and the locked strongbox sits in the wreck. Careful: Nightveiled Rotheap, a level 31-32 elite, roams the Wetlands: give it a wide berth. Collect Intrepid Strongbox Key from Captain Halyndor: Intrepid Strongbox Key, from Captain Halyndor
turnin|Lifting the Curse|qid=290|npc=Intrepid's Locked Strongbox|map=Wetlands|mapid=1437|x=14.2|y=24
accept|The Eye of Paleth|qid=292|npc=Intrepid's Locked Strongbox|map=Wetlands|mapid=1437|x=14.2|y=24|why=Starts at an object: Intrepid's Locked Strongbox
turnin|The Eye of Paleth|qid=292|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=Back south to Menethil: Glorin Steelbrow stands in the Deepwater Tavern.
accept|Cleansing the Eye|qid=293|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=For Archbishop Benedictus in Stormwind, at the end of this guide
goto|Bluegill Raider|map=Wetlands|mapid=1437|x=12.3|y=64.9|era=1|radius=30|note=Skipped Defeat Nek'rosh and short of 30.8? Kill the Bluegill murlocs on the coast south of Menethil until level 30.8. Or, with a group, run the Gnomeregan dungeon or the Scarlet Monastery dungeon (Graveyard) instead.
level|30|note=grind on Bluegill Raider
goto|Boat to Southshore|map=Wetlands|mapid=1437|x=4.8|y=57|era=1|radius=30
accept|Hints of a New Plague?|qid=659|npc=Phin Odelic|map=Hillsbrad Foothills|mapid=1424|x=50.2|y=58.9|note=Off the boat, walk up the pier into town: Phin Odelic and Lieutenant Farren stand by the inn, Chef Jessen upstairs, Darren Malvew east of it; the flight master is at the north end, Micha Yance and Bartolo Ginsetti between her and the inn, Maleb in the town hall at the west side. Barkeep Kelly may not offer Talk of the Town on Forever: if she doesn't, skip it. Phin Odelic: his trail leads to Arathi
turnin|The Shamed Lieutenant|qid=98219|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5|note=Lieutenant Farren Orinelle, inside
accept|Down the Coast|qid=536|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5
home|Southshore|npc=Innkeeper Anderson|map=Hillsbrad Foothills|mapid=1424|x=51|y=58.9
accept|Talk of the Town|qid=98463|npc=Barkeep Kelly|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.6|note=Barkeep Kelly, in the inn: for Booty Bay (the Stranglethorn Vale guide)
accept|Soothing Turtle Bisque|qid=555|npc=Chef Jessen|map=Hillsbrad Foothills|mapid=1424|x=51.8|y=58.7|note=Chef Jessen, upstairs
accept|Costly Menace|qid=564|npc=Darren Malvew|map=Hillsbrad Foothills|mapid=1424|x=52.3|y=56|note=Darren Malvew: the lions come later
note|Get the flight path at Southshore|npc=Darla Harris|map=Hillsbrad Foothills|mapid=1424|x=49.2|y=52.3
note|Buy Soothing Spices from Micha Yance|map=Hillsbrad Foothills|mapid=1424|x=48.9|y=55|note=Soothing Spices, from Micha Yance
accept|Syndicate Assassins|qid=505|npc=Magistrate Henry Maleb|map=Hillsbrad Foothills|mapid=1424|x=48.1|y=59.1|note=Magistrate Henry Maleb, inside: keep it, the Syndicate camp waits for the road north to Arathi (the Arathi Highlands guide)
accept|An Alarming Request|qid=92432|npc=Emissary Jacques|map=Hillsbrad Foothills|mapid=1424|x=48.3|y=60
accept|Bartolo's Yeti Fur Cloak|qid=565|npc=Bartolo Ginsetti|map=Hillsbrad Foothills|mapid=1424|x=49.5|y=55.7|note=Bartolo Ginsetti makes a yeti fur cloak for anyone who brings a Hillman's Cloak (Leatherworking) and a Bolt of Woolen Cloth (Tailoring); no vendor sells either, so this step shows only when you carry both. Bartolo Ginsetti, between the flight master and the inn: he wants a Hillman's Cloak and a Bolt of Woolen Cloth too
complete|Down the Coast|qid=536|map=Hillsbrad Foothills|mapid=1424|x=48.6|y=64.4|era=1|note=The Torn Fin murlocs crowd the Western Strand, south-west of Southshore. Careful: One camp holds a tight cluster of Oracles that all aggro together. Kill 10 Torn Fin Tidehunter; Kill 10 Torn Fin Oracle
turnin|Down the Coast|qid=536|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5|note=Inside
accept|Farren's Proof|qid=559|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5
complete|Farren's Proof|qid=559|map=Hillsbrad Foothills|mapid=1424|x=48.6|y=64.4|era=1|note=Back to the same murlocs; not every one drops a head. Collect 10 Murloc Head from Torn Fin Tidehunter
turnin|Farren's Proof|qid=559|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5|note=Lieutenant Farren Orinelle, inside
accept|Farren's Proof|qid=560|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5
turnin|Farren's Proof|qid=560|npc=Marshal Redpath|map=Hillsbrad Foothills|mapid=1424|x=49.3|y=58.8
accept|Farren's Proof|qid=561|npc=Marshal Redpath|map=Hillsbrad Foothills|mapid=1424|x=49.3|y=58.8
turnin|Farren's Proof|qid=561|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5
accept|Stormwind Ho!|qid=562|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5
complete|Stormwind Ho!|qid=562|map=Hillsbrad Foothills|mapid=1424|x=53.7|y=63.5|era=1|note=The naga hold the shore south-east of Southshore. Kill 10 Daggerspine Shorehunter; Kill 10 Daggerspine Siren
turnin|Stormwind Ho!|qid=562|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5|note=Inside
accept|Reassignment|qid=563|npc=Lieutenant Farren Orinelle|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5|note=A report for Stormwind Keep; inside
note|Buy Soothing Spices from Micha Yance|map=Hillsbrad Foothills|mapid=1424|x=48.9|y=55|note=Soothing Spices, from Micha Yance
accept|Hillsbrad's Hoard|qid=98059|npc=Captain McManus|map=Hillsbrad Foothills|mapid=1424|x=46.4|y=50.2|note=Captain McManus stands north-west of the flight master, on the way north to the yeti cave. Hillsbrad's Hoard: Captain McManus hands you a Sealed Company Request for the Hillsbrad council, in the farms west of Southshore.
complete|Bartolo's Yeti Fur Cloak|qid=565|map=Hillsbrad Foothills|mapid=1424|x=44.5|y=29.4|era=1|note=The yetis live in the cave in the hills north of Southshore. Stay in the Foothill Caverns: the cave further north has Mountain and Giant Yetis (32-34) in pairs and The Abominable Greench, a level 36 elite. Collect 10 Yeti Fur from Cave Yeti
goto|Hillsbrad Fields|map=Hillsbrad Foothills|mapid=1424|x=32.5|y=39.5|era=1|radius=30|note=West from Southshore to the Hillsbrad Fields farms.
complete|Hillsbrad's Hoard|qid=98059|map=Hillsbrad Foothills|mapid=1424|x=29.7|y=41.7|era=1|note=Use the Sealed Company Request at the Hillsbrad council. Use Sealed Company Request
complete|Soothing Turtle Bisque|qid=555|map=Hillsbrad Foothills|mapid=1424|x=56.4|y=50.6|era=1|note=The Snapjaw turtles bask along the river east of Southshore, south of Tarren Mill (Horde). Collect 10 Turtle Meat from Snapjaw
note|Buy Soothing Spices from Micha Yance|map=Hillsbrad Foothills|mapid=1424|x=48.9|y=55|note=Soothing Spices, from Micha Yance
turnin|Soothing Turtle Bisque|qid=555|npc=Chef Jessen|map=Hillsbrad Foothills|mapid=1424|x=51.8|y=58.7|note=Chef Jessen, upstairs
turnin|Hillsbrad's Hoard|qid=98059|npc=Captain McManus|map=Hillsbrad Foothills|mapid=1424|x=46.4|y=50.2
goto|Southshore flight master|map=Hillsbrad Foothills|mapid=1424|x=49.4|y=52.1|era=1|radius=30
fly|Ironforge
accept|Reclaimers' Business in Desolace|qid=1453|npc=Roetten Stonehammer|map=Ironforge|mapid=1455|x=68.4|y=20.3|note=Prospector Stormpike, Historian Karnik and Roetten Stonehammer stand in the Hall of Explorers, north-east of the flight master.
train|Train at your class trainer|map=Ironforge|mapid=1455|x=52.3|y=15.3|note=Level 30 and 32 spells|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|Prehistoric Prism|qid=98824|npc=High Explorer Magellas|map=Ironforge|mapid=1455|x=69.5|y=19.3|note=High Explorer Magellas, Hall of Explorers
turnin|For Further Study|qid=98313|npc=Historian Karnik|map=Ironforge|mapid=1455|x=76.9|y=11.9|note=Historian Karnik, Hall of Explorers
turnin|Sully Balloo's Letter|qid=637|npc=Sara Balloo|map=Ironforge|mapid=1455|x=63.9|y=67.6
accept|Sara Balloo's Plea|qid=683|npc=Sara Balloo|map=Ironforge|mapid=1455|x=63.9|y=67.6|note=Sara Balloo: for King Magni, on the same Ironforge stop
turnin|Sara Balloo's Plea|qid=683|npc=King Magni Bronzebeard|map=Ironforge|mapid=1455|x=39.7|y=55.8
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Stormwind
turnin|The Missing Diplomat|qid=1245|npc=Elling Trias|map=Stormwind|mapid=1453|x=66|y=74.2|note=The cheese shop in the Trade District.
accept|The Missing Diplomat|qid=1246|npc=Elling Trias|map=Stormwind|mapid=1453|x=66.1|y=74.5
turnin|The Missing Diplomat|qid=1246|npc=Dashel Stonefist|map=Stormwind|mapid=1453|x=74|y=59.2|note=Dashel Stonefist waits in the Pig and Whistle tavern in Old Town; he and his two thugs fight you, but stop once beaten.
accept|The Missing Diplomat|qid=1447|npc=Dashel Stonefist|map=Stormwind|mapid=1453|x=74|y=59.2
complete|The Missing Diplomat|qid=1447|map=Stormwind|mapid=1453|x=74.3|y=59.2|note=Dashel Stonefist: Beat Dashel Stonefist and his thugs: they give up
turnin|The Missing Diplomat|qid=1447|npc=Dashel Stonefist|map=Stormwind|mapid=1453|x=74.3|y=59.2
accept|The Missing Diplomat|qid=1247|npc=Dashel Stonefist|map=Stormwind|mapid=1453|x=74.3|y=59.2
accept|The Islander|qid=1718|npc=Wu Shen|map=Stormwind|mapid=1453|x=80.5|y=60|class=WARRIOR|note=Wu Shen trains warriors in Old Town, beside the Pig and Whistle. Klannoc Macleod waits on Fray Island in the Barrens, on the way to Ratchet much later (the 40-50 Stranglethorn Vale guide).
turnin|Reassignment|qid=563|npc=Major Samuelson|map=Stormwind|mapid=1453|x=76|y=36.9
turnin|Seeking Wisdom|qid=269|npc=Bishop Farthing|map=Stormwind|mapid=1453|x=49.9|y=45.9
accept|The Doomed Fleet|qid=270|npc=Bishop Farthing|map=Stormwind|mapid=1453|x=49.9|y=45.9
turnin|Cleansing the Eye|qid=293|npc=Archbishop Benedictus|map=Stormwind|mapid=1453|x=50|y=45.6
turnin|The Missing Diplomat|qid=1247|npc=Elling Trias|map=Stormwind|mapid=1453|x=66|y=74
accept|The Missing Diplomat|qid=1248|npc=Elling Trias|map=Stormwind|mapid=1453|x=66|y=74
accept|Malin's Request|qid=690|npc=Archmage Malin|map=Stormwind|mapid=1453|x=50.5|y=87.2|note=Archmage Malin and Collin Mauren are in the Slaughtered Lamb; Connor Rivers south of the Mage Quarter.
accept|Retrieval for Mauren|qid=1078|npc=Collin Mauren|map=Stormwind|mapid=1453|x=52.7|y=86.5|note=Collin Mauren: the Saltstone Basilisks at the Mirage Raceway drop the scales, in the next guide
accept|James Hyal|qid=1301|npc=Connor Rivers|map=Stormwind|mapid=1453|x=51|y=95.2
train|Train at your class trainer|map=Stormwind|mapid=1453|x=35.9|y=67.6|class=DRUID|note=Ironforge has no druid trainer: Sheldras Moontree stands in Stormwind, north-west of the Mage Quarter.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_30_40_03_ASHENVALE|title=Wetlands, Dustwallow Marsh & Thousand Needles|bracket=30-40|faction=Alliance|levels=32-33|zone=Wetlands|confidence=external|source=polestar|next=AP_ALLIANCE_30_40_04_STRANGLETHORN_VALE
fly|Menethil Harbor
accept|Fiora Longears|qid=1132|npc=Red Jack Flint|map=Wetlands|mapid=1437|x=9.9|y=57.9|note=Red Jack Flint stands by Menethil Keep's door, just north of the flight master. For Fiora Longears in Theramore's inn, where this guide's boat goes
turnin|The Doomed Fleet|qid=270|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=Glorin Steelbrow stands in the Deepwater Tavern, south of the keep, where Mikhail and Vincent Hyal wait too. Inside
accept|Lightforge Iron|qid=321|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6
turnin|The Missing Diplomat|qid=1248|npc=Mikhail|map=Wetlands|mapid=1437|x=10.6|y=60.7|note=Tapoke Jahn (34) slips out of the tavern once you take The Missing Diplomat: stay close behind him. He turns on you outside, a friend joins him, and he gives up once badly hurt. If you lose him the quest fails: abandon it and take it again from Mikhail.
accept|The Missing Diplomat|qid=1249|npc=Mikhail|map=Wetlands|mapid=1437|x=10.6|y=60.7
complete|The Missing Diplomat|qid=1249|map=Wetlands|mapid=1437|x=10.5|y=60.3|era=1|note=Kill Tapoke "Slim" Jahn
turnin|The Missing Diplomat|qid=1249|npc=Mikhail|map=Wetlands|mapid=1437|x=10.6|y=60.7
accept|The Missing Diplomat|qid=1250|npc=Tapoke "Slim" Jahn|map=Wetlands|mapid=1437|x=10.5|y=60.2
turnin|James Hyal|qid=1301|npc=Vincent Hyal|map=Wetlands|mapid=1437|x=10.7|y=60.4
accept|James Hyal|qid=1302|npc=Vincent Hyal|map=Wetlands|mapid=1437|x=10.7|y=60.4
turnin|The Missing Diplomat|qid=1250|npc=Mikhail|map=Wetlands|mapid=1437|x=10.6|y=60.7
accept|The Missing Diplomat|qid=1264|npc=Mikhail|map=Wetlands|mapid=1437|x=10.6|y=60.7
turnin|Lightforge Iron|qid=321|npc=Waterlogged Chest|map=Wetlands|mapid=1437|x=12|y=64.1|note=The wreck of the Flying Osprey lies in the shallows south of the keep.
accept|The Lost Ingots|qid=324|npc=Waterlogged Chest|map=Wetlands|mapid=1437|x=12|y=64.1|why=Starts at an object: Waterlogged Chest
complete|The Lost Ingots|qid=324|map=Wetlands|mapid=1437|x=11.8|y=64.4|era=1|note=The Bluegill murlocs on the beach south-west of Menethil carry the ingots. Collect 5 Lightforge Ingot from Bluegill Raider: Lightforge Ingot; underwater
turnin|The Lost Ingots|qid=324|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=Inside
accept|Blessed Arm|qid=322|npc=Glorin Steelbrow|map=Wetlands|mapid=1437|x=10.5|y=60.6|note=For Grimand Elmore in Stormwind, after Stranglethorn
goto|Boat to Theramore|map=Wetlands|mapid=1437|x=5.1|y=63.6|era=1|radius=30
note|Get the flight path at Theramore|npc=Baldruc|map=Dustwallow Marsh|mapid=1445|x=67.5|y=51.4|note=The flight master stands by the gate of Foothold Citadel; Clerk Lendry and Commander Samaul are inside the citadel.
turnin|James Hyal|qid=1302|npc=Clerk Lendry|map=Dustwallow Marsh|mapid=1445|x=67.8|y=48.1|note=Clerk Lendry, on the top floor
turnin|The Missing Diplomat|qid=1264|npc=Commander Samaul|map=Dustwallow Marsh|mapid=1445|x=67.9|y=48.5|note=Commander Samaul, on the top floor
accept|The Missing Diplomat|qid=1265|npc=Commander Samaul|map=Dustwallow Marsh|mapid=1445|x=67.9|y=48.5|note=Commander Samaul: Sentry Point is the watchtower on the road west, next
turnin|Fiora Longears|qid=1132|npc=Fiora Longears|map=Dustwallow Marsh|mapid=1445|x=66.4|y=45.2|note=Fiora Longears, inside the inn in the north of town
note|Fiora Longears's next errand goes to Astranaar, off this route: leave it.
accept|Highperch Venom|qid=1135|npc=Fiora Longears|map=Dustwallow Marsh|mapid=1445|x=66.4|y=45.2|note=Fiora Longears: the wyverns are in Thousand Needles, later in this guide
complete|The Missing Diplomat|qid=1265|map=Dustwallow Marsh|mapid=1445|x=59.9|y=40.9|era=1|note=Follow the road north-west out of Theramore to the watchtower at Sentry Point, where the road to the Shady Rest Inn turns west. Look around the tower: Archmage Tervosh appears at its foot, and you hand the quest in to him there. Sentry Point explored
turnin|The Missing Diplomat|qid=1265|npc=Archmage Tervosh|map=Dustwallow Marsh|mapid=1445|x=59.7|y=41.2|era=1|note=Archmage Tervosh, at the foot of the tower
accept|The Missing Diplomat|qid=1266|npc=Archmage Tervosh|map=Dustwallow Marsh|mapid=1445|x=59.7|y=41.2|era=1|note=Archmage Tervosh: Private Hendel holds North Point Tower, for the Dustwallow Marsh visit at 39
note|Take Tervosh's next errand now: he stands here only right after the hand-in. Private Hendel waits for the next Dustwallow Marsh visit, at about 39.
accept|Suspicious Hoofprints|qid=1284|npc=Hoofprints|map=Dustwallow Marsh|mapid=1445|x=29.7|y=47.6|era=1|why=Starts at an object: Hoofprints|note=Follow the road west to the burned inn on the road toward the Barrens: the black shield and Reethe's guard badge lie in the ashes and the hoofprints are in the mud beside the inn.
accept|The Black Shield|qid=1253|npc=Black Shield|map=Dustwallow Marsh|mapid=1445|x=29.6|y=48.5|why=Starts at an object: Black Shield
accept|Lieutenant Paval Reethe|qid=1252|npc=Theramore Guard Badge|map=Dustwallow Marsh|mapid=1445|x=29.8|y=48.2|era=1|why=Starts at an object: Theramore Guard Badge|note=Theramore Guard Badge: for Captain Vimes, on the way back through Theramore
goto|Into Barrens|map=Barrens|mapid=1413|x=49.5|y=78.4|era=1|radius=30
turnin|Devourer of Souls|qid=1716|npc=Takar the Seer|map=Barrens|mapid=1413|x=49.3|y=57|class=WARLOCK|note=On the road south through the Barrens, Takar the Seer camps east of the road, north-east of Camp Taurajo; come in from the east and keep clear of the Horde guards.
accept|Heartswood|qid=1738|npc=Takar the Seer|map=Barrens|mapid=1413|x=49.3|y=57|note=Heartswood: in Ashenvale, on the way to Desolace|class=WARLOCK
accept|What Is Love?|qid=65602|npc=Takar the Seer|map=Barrens|mapid=1413|x=49.3|y=57|note=What Is Love?: the incubus, beside the succubus; the Wooden Figurine is near the Heartswood|class=WARLOCK
accept|A Host of Evil|qid=6626|npc=Myriam Moonsinger|map=Barrens|mapid=1413|x=49|y=95|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Myriam Moonsinger stands by the entrance of Razorfen Downs, a few hundred yards north-east of the top of the Great Lift; the Razorfen Battleguards, Thornweavers and Death's Head Cultists (33-34, elite) hold the thorny slopes around her. Skip it if you are alone.
complete|A Host of Evil|qid=6626|map=Barrens|mapid=1413|x=48.9|y=95.6|era=1|note=Kill 8 Razorfen Battleguard; Kill 8 Razorfen Thornweaver; Kill 8 Death's Head Cultist
turnin|A Host of Evil|qid=6626|npc=Myriam Moonsinger|map=Barrens|mapid=1413|x=49|y=95
accept|Lonebrow's Journal|qid=1100|map=Thousand Needles|mapid=1441|x=31.3|y=28.1|era=1|note=Down the Great Lift into Thousand Needles. Careful: wait on the platform until the lift is level with it before you step on, and stay on it until it stops; the drop beside it kills. Henrig Lonebrow's Journal lies a couple of hundred yards north-east of the lift's foot, in Darkcloud Pinnacle, where the Grimtotems (25-27) camp. Henrig Lonebrow's Journal: for Falfindel Waywarder, just past Highperch
complete|Highperch Venom|qid=1135|map=Thousand Needles|mapid=1441|x=17.9|y=41.5|era=1|note=West to the wyverns' cliffs at Highperch. Every wyvern there can drop a venom sac. Collect 10 Highperch Venom Sac from Highperch Wyvern
turnin|Lonebrow's Journal|qid=1100|npc=Falfindel Waywarder|map=Feralas|mapid=1444|x=89.5|y=46.1|note=Falfindel Waywarder camps north of Highperch, just over the border into Feralas on the path up to Thalanaar: hand him the journal. His next quest is inside Razorfen Kraul: leave it.
goto|The canyons east of Highperch|map=Thousand Needles|mapid=1441|x=46.3|y=40.9|era=1|radius=30|note=East through the canyons. Freewind Post, a Horde camp with guards, sits on the mesa here: keep to the canyon floor and give the foot of its lifts a wide berth.
goto|Mirage Raceway|map=Thousand Needles|mapid=1441|x=77.8|y=77.3|era=1|radius=30
accept|Hemet Nesingwary|qid=5762|npc=Kravel Koalbeard|map=Thousand Needles|mapid=1441|x=77.7|y=77.2|note=Follow the canyons east to the salt flats. The goblins and gnomes of the Mirage Raceway are neutral and give quests to both factions. For Hemet Nesingwary in Stranglethorn, later
accept|Rocket Car Parts|qid=1110|npc=Kravel Koalbeard|map=Thousand Needles|mapid=1441|x=77.7|y=77.2
accept|Salt Flat Venom|qid=1104|npc=Fizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.2
turnin|The Brassbolts Brothers|qid=1179|npc=Wizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.1
accept|Hardened Shells|qid=1105|npc=Wizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.1
accept|Load Lightening|qid=1176|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
complete|Salt Flat Venom|qid=1104|map=Thousand Needles|mapid=1441|x=79.9|y=68.7|era=1|note=Rocket Car Rubble lies all over the flats. Scorpid Reavers and Salt Flats Scavengers roam the north half, Sparkleshell Tortoises (30-31) the middle of the flats: hunt them for the shells. Careful: Sparkleshell Snappers (34-35) wander the whole flats, and the Saltstone Gazers (34-35) and Scorpid Terrors (33-34) hold the far south: leave them and keep to the north half. Careful: Ironeye the Invincible (37, rare) roams the south-east of the flats, around 83-88,71-84: leave it be. Collect 6 Salty Scorpid Venom from Scorpid Reaver
complete|Rocket Car Parts|qid=1110|map=Thousand Needles|mapid=1441|x=82.8|y=64.7|era=1|note=Collect 30 Rocket Car Parts from Rocket Car Rubble
complete|Load Lightening|qid=1176|map=Thousand Needles|mapid=1441|x=83|y=70.7|era=1|note=Collect 10 Hollow Vulture Bone from Salt Flats Vulture
complete|Hardened Shells|qid=1105|map=Thousand Needles|mapid=1441|x=76.4|y=58.2|era=1|note=Collect 9 Hardened Tortoise Shell from Sparkleshell Tortoise: Hardened Tortoise Shell, from the Sparkleshell Tortoises
complete|Retrieval for Mauren|qid=1078|map=Thousand Needles|mapid=1441|x=76.9|y=57.6|era=1|note=Collect 8 Crystalized Scales from Saltstone Basilisk: Crystalized Scale, from the Saltstone Basilisks: eight for Collin Mauren in Stormwind
turnin|Rocket Car Parts|qid=1110|npc=Kravel Koalbeard|map=Thousand Needles|mapid=1441|x=77.7|y=77.2
accept|Wharfmaster Dizzywig|qid=1111|npc=Kravel Koalbeard|map=Thousand Needles|mapid=1441|x=77.7|y=77.2|note=Kravel Koalbeard: for Wharfmaster Dizzywig on Ratchet's dock, where this guide ends
turnin|Hardened Shells|qid=1105|npc=Wizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.1
turnin|Salt Flat Venom|qid=1104|npc=Fizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.2
accept|Martek the Exiled|qid=1106|npc=Fizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.2|note=Fizzle Brassbolts: for Martek in the Badlands, at the end of 30-40
turnin|Load Lightening|qid=1176|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
accept|Goblin Sponsorship|qid=1178|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9|note=Pozzik: for Gazlowe in Ratchet, on the way to the boat
goto|Into Tanaris|map=Thousand Needles|mapid=1441|x=74.2|y=93.6|era=1|radius=30|note=From the raceway follow the road south out of the Shimmering Flats into Tanaris.
note|Get the flight path at Gadgetzan|npc=Bera Stonehammer|map=Tanaris|mapid=1446|x=50.9|y=29.4|note=Gadgetzan is a short walk down the road; keep to it. Bera Stonehammer, the Alliance flight master, stands inside the walls.
goto|Gadgetzan flight master|map=Tanaris|mapid=1446|x=51|y=29.3|era=1|radius=30
fly|Theramore
turnin|Highperch Venom|qid=1135|npc=Fiora Longears|map=Dustwallow Marsh|mapid=1445|x=66.4|y=45.2|note=Fiora Longears is in the north of town, Captain Vimes and Adjutant Tesoran on the top floor of Foothold Citadel; Caz Twosprocket stands in the town.
turnin|Suspicious Hoofprints|qid=1284|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
turnin|The Black Shield|qid=1253|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
accept|The Black Shield|qid=1319|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
turnin|Lieutenant Paval Reethe|qid=1252|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
accept|Lieutenant Paval Reethe|qid=1259|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
turnin|Lieutenant Paval Reethe|qid=1259|npc=Adjutant Tesoran|map=Dustwallow Marsh|mapid=1445|x=68|y=48.1
accept|Daelin's Men|qid=1285|npc=Adjutant Tesoran|map=Dustwallow Marsh|mapid=1445|x=68|y=48.1
turnin|Daelin's Men|qid=1285|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
note|Vimes's next errand, The Deserters, is for the Dustwallow Marsh visit at 39: leave it.
turnin|The Black Shield|qid=1319|npc=Caz Twosprocket|map=Dustwallow Marsh|mapid=1445|x=64.7|y=50.4
accept|The Black Shield|qid=1320|npc=Caz Twosprocket|map=Dustwallow Marsh|mapid=1445|x=64.7|y=50.4
turnin|The Black Shield|qid=1320|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
note|Get the flight path at Ratchet|npc=Bragok|map=Barrens|mapid=1413|x=63|y=37.1|note=From Theramore follow the road north-west through the marsh into the Barrens and up the coast to Ratchet: Stranglethorn starts at Booty Bay, across the sea. Ratchet's gryphon master stands above the dock; Gazlowe is upstairs in the house above it; Wharfmaster Dizzywig waits on the dock by the boat.
turnin|Goblin Sponsorship|qid=1178|npc=Gazlowe|map=Barrens|mapid=1413|x=62.6|y=36.3
accept|Goblin Sponsorship|qid=1180|npc=Gazlowe|map=Barrens|mapid=1413|x=62.6|y=36.3|note=Gazlowe: for Wharfmaster Lozgil, on Booty Bay's dock where the boat lands
turnin|Wharfmaster Dizzywig|qid=1111|npc=Wharfmaster Dizzywig|map=Barrens|mapid=1413|x=63.3|y=38.4
turnin|The Barrens Port|qid=1039|npc=Wharfmaster Dizzywig|map=Barrens|mapid=1413|x=63.3|y=38.4|note=Wharfmaster Dizzywig: The Barrens Port, from Thyn'tel Bladeweaver in Darnassus
accept|Passage to Booty Bay|qid=1040|npc=Wharfmaster Dizzywig|map=Barrens|mapid=1413|x=63.3|y=38.4|note=Wharfmaster Dizzywig: for Caravaneer Ruzzgot in Booty Bay, where the boat lands
note|Dizzywig's next errand goes back to the Mirage Raceway, which the route next visits at 45: leave it.
goto|Boat to Booty Bay|map=Barrens|mapid=1413|x=63.4|y=38.5|era=1|radius=30
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_30_40_04_STRANGLETHORN_VALE|title=Stranglethorn Vale|bracket=30-40|faction=Alliance|levels=33-34|zone=Stranglethorn Vale|confidence=external|source=polestar|next=AP_ALLIANCE_30_40_02_DESOLACE
goto|Boat to Booty Bay|map=Barrens|mapid=1413|x=63.4|y=38.5|era=1|radius=30|note=The boat from Ratchet's dock crosses to Booty Bay, on Stranglethorn's southern cape.
turnin|Goblin Sponsorship|qid=1180|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5|note=Wharfmaster Lozgil stands on the dock where the boat lands. Bind your hearthstone at the inn: it is your way back here from the north of the jungle at the end of this loop, and again at the end of the second loop, after Desolace. Wharfmaster Lozgil, on the dock
accept|Goblin Sponsorship|qid=1181|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5|note=Wharfmaster Lozgil: for Baron Revilgaz, upstairs in the tavern
turnin|Passage to Booty Bay|qid=1040|npc=Caravaneer Ruzzgot|map=Stranglethorn Vale|mapid=1434|x=27.3|y=74.1|note=Caravaneer Ruzzgot, on the dock
accept|The Caravan Road|qid=1041|npc=Caravaneer Ruzzgot|map=Stranglethorn Vale|mapid=1434|x=27.3|y=74.1|note=Caravaneer Ruzzgot: for Clerk Daltry in Darkshire, where the second Stranglethorn loop starts
note|Get the flight path at Booty Bay|npc=Gyll|map=Stranglethorn Vale|mapid=1434|x=27.5|y=77.7
accept|Supply and Demand|qid=575|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Drizzlik, by the bank; inside
accept|Singing Blue Shards|qid=605|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Crank Fizzlebub, inside
home|Booty Bay|npc=Innkeeper Skindle|map=Stranglethorn Vale|mapid=1434|x=27|y=77.3|note=Innkeeper Skindle, The Salty Sailor Tavern; upstairs
turnin|Talk of the Town|qid=98463|npc=Nixxrax Fillamug|map=Stranglethorn Vale|mapid=1434|x=27|y=77.3|note=Nixxrax Fillamug, in the The Salty Sailor Tavern; upstairs
accept|Supplies to Private Thorsen|qid=198|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, in the tavern; upstairs: Private Thorsen is at the Rebel Camp, on the way
accept|Investigate the Camp|qid=201|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek: Nesingwary's camp, on the way
accept|The Haunted Isle|qid=616|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2
accept|Bloodscalp Ears|qid=189|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, in the tavern
note|Sell and repair|map=Stranglethorn Vale|mapid=1434|x=27.4|y=77.5
turnin|The Haunted Isle|qid=616|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz, upstairs in the tavern
accept|The Stone of the Tides|qid=578|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9
turnin|Goblin Sponsorship|qid=1181|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9
note|The Baron's next errand sends you into the Venture Co. house at Lake Nazferiti, among Venture Co. Agents (39): leave it.
goto|Nesingwary's Expedition|map=Stranglethorn Vale|mapid=1434|x=35.7|y=10.5|era=1|radius=30|note=Follow the main road north the length of the jungle, past the Grom'gol turn-off, to the hunters' camp just west of the road.
complete|Investigate the Camp|qid=201|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.6|era=1|note=The hunters' tents stand just west of the road. Krazek's Investigate the Camp only asks you to look around it. Locate the hunters' camp: Investigate the Camp: just look around the hunters' camp
accept|Welcome to the Jungle|qid=583|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
turnin|Welcome to the Jungle|qid=583|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
turnin|Hemet Nesingwary|qid=5762|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9|note=Hemet Nesingwary, from Thousand Needles
accept|Raptor Mastery|qid=194|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|Tiger Mastery|qid=185|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Panther Mastery|qid=190|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|The Green Hills of Stranglethorn|qid=338|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
complete|Tiger Mastery|qid=185|map=Stranglethorn Vale|mapid=1434|x=35.6|y=12.1|era=1|note=Both roam the grass around the camp and along the road north. Kill 10 Young Stranglethorn Tiger
complete|Supply and Demand|qid=575|map=Stranglethorn Vale|mapid=1434|x=34.6|y=10.5|era=1|note=River Crocolisks (30-31) swim the river right beside Nesingwary's camp and up toward the Rebel Camp. Collect 2 Large River Crocolisk Skin from River Crocolisk
turnin|Tiger Mastery|qid=185|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Tiger Mastery|qid=186|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
complete|Panther Mastery|qid=190|map=Stranglethorn Vale|mapid=1434|x=39.8|y=11|era=1|note=Kill 10 Young Panther
turnin|Panther Mastery|qid=190|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Panther Mastery|qid=191|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
complete|Tiger Mastery|qid=186|map=Stranglethorn Vale|mapid=1434|x=36.4|y=13.8|era=1|note=The adult tigers prowl the hills on both sides of the camp: west of it, and east of it toward the lake. The arrow takes the eastern group. Kill 10 Stranglethorn Tiger
turnin|Tiger Mastery|qid=186|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Tiger Mastery|qid=187|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=The elder tigers come later, on the way back from the Rebel Camp
complete|Panther Mastery|qid=191|map=Stranglethorn Vale|mapid=1434|x=30.8|y=11.2|era=1|note=Back south past Nesingwary: Panthers and Stranglethorn Raptors run in the clearings west of the camp toward the coast; the elder tigers hold the hills south-west. Kill 10 Panther
accept|Crystal in the Mountains|qid=635|note=Gluggle (37, rare) on the coast west of camp drops the Pendant of Myzrael: four levels over you, leave him unless you are grouped
accept|Anything of Value|qid=97328|npc=Thoroughly Scavenged Supplies|map=Stranglethorn Vale|mapid=1434|x=31.5|y=12.8|era=1|why=Starts at an object: Thoroughly Scavenged Supplies|note=Thoroughly Scavenged Supplies, a looted crate west of Nesingwary's camp: the Stolen Shipments lie in the Bloodscalp ruins on the coast, for the second Stranglethorn loop
turnin|Panther Mastery|qid=191|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=Back east to Nesingwary's camp on the way north to the Rebel Camp.
accept|Panther Mastery|qid=192|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=keep it: the Shadowmaw Panthers (37-38) wait for the 40-50 Stranglethorn guide
accept|Jungle Secrets|qid=215|npc=Private Thorsen|map=Stranglethorn Vale|mapid=1434|x=40.3|y=8.4|era=1|note=Take the road north; the camp sits in the hills to the west. Private Thorsen offers Jungle Secrets only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes Bookie Herod, which follows from it, as well. Private Thorsen spends most of his time at the top of the Rebel Camp's path, by the huts, and now and then walks down it to the road and back (about eight minutes). If he isn't at the arrow, look along that path. Private Thorsen, at the foot of the path
turnin|Supplies to Private Thorsen|qid=198|npc=Private Thorsen|map=Stranglethorn Vale|mapid=1434|x=38|y=3.4|era=1|note=Private Thorsen: at the top of the path by the huts, or on his walk down it
turnin|Jungle Secrets|qid=215|npc=Lieutenant Doren|map=Stranglethorn Vale|mapid=1434|x=38|y=3|note=Lieutenant Doren, in the hut
accept|Bookie Herod|qid=200|npc=Lieutenant Doren|map=Stranglethorn Vale|mapid=1434|x=38|y=3|note=Lieutenant Doren: Bookie Herod's records lie at the edge of Kurzen's Compound, next
accept|Krazek's Cookery|qid=210|npc=Corporal Kaleb|map=Stranglethorn Vale|mapid=1434|x=37.8|y=3.4|note=Corporal Kaleb: for Krazek in Booty Bay, later in this guide
accept|The Second Rebellion|qid=203|npc=Sergeant Yohwa|map=Stranglethorn Vale|mapid=1434|x=37.9|y=3.3
accept|Bad Medicine|qid=204|npc=Sergeant Yohwa|map=Stranglethorn Vale|mapid=1434|x=37.9|y=3.3
turnin|Bookie Herod|qid=200|npc=Bookie Herod's Records|map=Stranglethorn Vale|mapid=1434|x=43.6|y=9.3|note=The Kurzen rebels hold the camp east of the Rebel Camp; work its outer edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. Bookie Herod's records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side. Bookie Herod's Records, in the hut
accept|The Hidden Key|qid=328|npc=Bookie Herod's Records|map=Stranglethorn Vale|mapid=1434|x=43.6|y=9.3|why=Starts at an object: Bookie Herod's Records|note=The strongbox is deeper in, by the cave: on the northern loop (04b)
complete|Bad Medicine|qid=204|map=Stranglethorn Vale|mapid=1434|x=43.7|y=9.5|era=1|note=Collect 7 Jungle Remedy from Kurzen Medicine Man; Collect Venom Fern Extract from Kurzen Supplies: Venom Fern Extract, from a Kurzen Supplies crate
complete|The Second Rebellion|qid=203|map=Stranglethorn Vale|mapid=1434|x=43.6|y=9.7|era=1|note=Kill 15 Kurzen Jungle Fighter
goto|Kurzen Jungle Fighter|map=Stranglethorn Vale|mapid=1434|x=44.6|y=10|era=1|radius=30|note=The elder tigers next are 34-35: short of 33.2? Keep on the Kurzen Jungle Fighters and Medicine Men around the compound's outer edge until level 33.2. Or, with a group, run the Scarlet Monastery dungeon (Library) instead.
level|33|note=grind on Kurzen Jungle Fighter
turnin|The Second Rebellion|qid=203|npc=Sergeant Yohwa|map=Stranglethorn Vale|mapid=1434|x=37.9|y=3.3
turnin|Bad Medicine|qid=204|npc=Sergeant Yohwa|map=Stranglethorn Vale|mapid=1434|x=37.9|y=3.3
complete|Tiger Mastery|qid=187|map=Stranglethorn Vale|mapid=1434|x=34|y=17.6|era=1|note=Careful: Troll camps are close to the tiger area, and trolls can join a fight if you pull carelessly. Careful: The raptor nest has young raptors that join the fight when you attack the adults. Kill 10 Elder Stranglethorn Tiger
complete|Raptor Mastery|qid=194|map=Stranglethorn Vale|mapid=1434|x=27.6|y=17.7|era=1|note=Kill 10 Stranglethorn Raptor
accept|Chapter I|qid=339|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=Barnil Stonepot collects the Green Hills of Stranglethorn: the pages drop from almost every humanoid in the jungle. Turn the pages into chapters as you go.
accept|Chapter II|qid=340|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
accept|Chapter III|qid=341|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
accept|Chapter IV|qid=342|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
turnin|Tiger Mastery|qid=187|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Tiger Mastery|qid=188|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=Keep it for another visit: Sin'Dall (37) prowls the Lashtail hill.
turnin|Raptor Mastery|qid=194|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|Raptor Mastery|qid=195|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9|note=keep it: the Lashtail Raptors come on the second loop (04b), around Sin'Dall's hill
complete|Singing Blue Shards|qid=605|map=Stranglethorn Vale|mapid=1434|x=24.2|y=17.7|era=1|note=From Nesingwary's camp head west to the Crystalvein Mine near the coast; the Crystal Spine Basilisks around it drop the shards. The haunted island lies just off the coast south-west of the mine: just reach its edge. Careful: its Lesser Water Elementals are 36-37: don't stay. The Bloodscalp ruins of Zul'Kunda to the north wait for the second Stranglethorn loop. Collect 10 Singing Crystal Shard from Crystal Spine Basilisk
complete|The Stone of the Tides|qid=578|map=Stranglethorn Vale|mapid=1434|x=21.9|y=22.4|era=1|note=Locate the haunted island: The haunted island
turnin|Supply and Demand|qid=575|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Hearth back to Booty Bay. Drizzlik, inside
accept|Some Assembly Required|qid=577|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Drizzlik: the Snapjaw Crocolisks, on the northern loop
turnin|Singing Blue Shards|qid=605|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Crank Fizzlebub, inside
turnin|Investigate the Camp|qid=201|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, upstairs
turnin|Krazek's Cookery|qid=210|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, from Corporal Kaleb
note|Kebok's Bloodscalp ears wait for the second Stranglethorn loop: keep the quest.
turnin|The Stone of the Tides|qid=578|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz, upstairs in the tavern
accept|Water Elementals|qid=601|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz: the water elementals rise around the haunted island, on the northern loop
goto|Booty Bay flight master|map=Stranglethorn Vale|mapid=1434|x=27.5|y=77.7|era=1|radius=30
fly|Stormwind
turnin|Blessed Arm|qid=322|npc=Grimand Elmore|map=Stormwind|mapid=1453|x=59.6|y=34
turnin|Retrieval for Mauren|qid=1078|npc=Collin Mauren|map=Stormwind|mapid=1453|x=53|y=86.5|note=Collin Mauren is in the Slaughtered Lamb, in the Mage Quarter.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=49.4|y=85.9|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID|note=Your level 34 ranks: the class trainers stand around the Trade District, Old Town, the Cathedral and the Mage Quarter; Sheldras Moontree, the druid trainer, stands north-west of the Mage Quarter. Shamans train in Ironforge, later in 30-40.
goto|Boat to Auberdine|map=Stormwind|mapid=1453|x=22.7|y=56.7|radius=30
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID|note=You know the Stonetalon Peak flight: it lands closer to Desolace than Astranaar does. From the peak, follow the road south through the mountains to the Charred Vale.
fly|Stonetalon Peak|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30
fly|Astranaar
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30|class=WARLOCK|note=Warlocks fly to Astranaar for the Heartswood, on the way west.
fly|Astranaar|class=WARLOCK
complete|Heartswood|qid=1738|map=Ashenvale|mapid=1440|x=31.3|y=31.5|era=1|note=The Heartswood is a glowing tree north of the road to Maestra's Post, in the hills north-west of Astranaar. For What Is Love?, the Wooden Figurine lies in a house among the trees north of Maestra's Post (26.6,22.0): the Unlit Torch on the table outside lights at a campfire, and on the archaeologist's cart it draws the figure in the house away from the figurine upstairs. The road west leads on to Stonetalon. Collect Heartswood|class=WARLOCK
complete|What Is Love?|qid=65602|note=Use Unlit Torch; Use Burning Torch; Collect Wooden Figurine: Wooden Figurine, north of Maestra's Post|class=WARLOCK|map=Ashenvale|mapid=1440|x=26.6|y=22|era=1
goto|The road to Nijel's Point|map=Stonetalon Mountains|mapid=1442|x=30|y=76.5|era=1|radius=30
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_30_40_02_DESOLACE|title=Desolace|bracket=30-40|faction=Alliance|levels=34-35|zone=Desolace|confidence=external|source=polestar|next=AP_ALLIANCE_30_40_04B_STRANGLETHORN_VALE
note|Get the flight path at Nijel's Point|npc=Baritanas Skyriver|map=Desolace|mapid=1443|x=64.6|y=10.6|note=Follow the road west past Sun Rock Retreat (Horde) and south-west through the Charred Vale into Desolace; Nijel's Point stands at the top of the pass.
turnin|Reclaimers' Business in Desolace|qid=1453|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
accept|Reagents for Reclaimers Inc.|qid=1458|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
accept|The Karnitol Shipwreck|qid=1454|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7|note=Kreldig Ungor: the wreck's chest lies below Azore Aldamort's tower, on the way to Thunder Axe Fortress
accept|Vahlarriel's Search|qid=1437|npc=Vahlarriel Demonslayer|map=Desolace|mapid=1443|x=66.4|y=11.7
turnin|Vahlarriel's Search|qid=1437|npc=Malem Chest|map=Desolace|mapid=1443|x=56.5|y=17.8|note=The chest lies in the ruins south-west of Nijel's Point.
accept|Vahlarriel's Search|qid=1465|npc=Malem Chest|map=Desolace|mapid=1443|x=56.5|y=17.8|why=Starts at an object: Malem Chest
complete|Reagents for Reclaimers Inc.|qid=1458|map=Desolace|mapid=1443|x=70.1|y=15.6|era=1|note=The Hatefury satyrs hold the ruins of Sargeron, east of Nijel's Point. Careful: Hatefury Rogues spawn stealthed, and Hatefury Tricksters have a poison proc on their attacks. Collect 10 Hatefury Claw from Hatefury Shadowstalker; Collect 10 Hatefury Horn from Hatefury Shadowstalker
turnin|Reagents for Reclaimers Inc.|qid=1458|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
accept|Reagents for Reclaimers Inc.|qid=1459|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
turnin|Vahlarriel's Search|qid=1465|npc=Vahlarriel Demonslayer|map=Desolace|mapid=1443|x=66.4|y=11.7
accept|Vahlarriel's Search|qid=1438|npc=Vahlarriel Demonslayer|map=Desolace|mapid=1443|x=66.4|y=11.7
accept|Vahlarriel's Vengeance|qid=97284|npc=Vahlarriel Demonslayer|map=Desolace|mapid=1443|x=66.4|y=11.7|note=Vahlarriel Demonslayer: the Burning Blade in Thunder Axe Fortress, where her search leads
accept|Centaur Bounty|qid=1387|npc=Corporal Melkins|map=Desolace|mapid=1443|x=66.7|y=10.8|note=Corporal Melkins: the Kolkar are at the end of this guide
accept|Carved Centaur Totems|qid=93224|npc=Captain Pentigast|map=Desolace|mapid=1443|x=66.6|y=10.9|note=Captain Pentigast, beside Corporal Melkins
accept|Sceptre of Light|qid=5741|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1|note=Azore Aldamort's tower stands on the hill west of Thunder Axe Fortress: take his quest first, the sceptre he wants is in the fortress.
turnin|The Karnitol Shipwreck|qid=1454|npc=Karnitol's Chest|map=Desolace|mapid=1443|x=36.1|y=30.4|note=The wrecked ship lies just south-west of Azore Aldamort's tower; its chest sits beside Rackmore's Log.
accept|The Karnitol Shipwreck|qid=1455|npc=Karnitol's Chest|map=Desolace|mapid=1443|x=36.1|y=30.4|why=Starts at an object: Karnitol's Chest|note=For Kreldig Ungor, at the end of this guide
accept|Claim Rackmore's Treasure!|qid=6161|npc=Rackmore's Log|map=Desolace|mapid=1443|x=36.1|y=30.3|why=Starts at an object: Rackmore's Log|note=Rackmore's Log, beside the chest: its two keys drop only while you have the quest
complete|Claim Rackmore's Treasure!|qid=6161|map=Desolace|mapid=1443|x=33.4|y=30.1|era=1|note=West to the shore: the Drysnap Crawlers and Pincers (33-35) on the beach and the clam beds around the wreck carry Rackmore's Silver Key, about one in seven. Collect Rackmore's Silver Key from Drysnap Crawler: Rackmore's Silver Key, from the Drysnap crabs
complete|Claim Rackmore's Treasure!|qid=6161|map=Desolace|mapid=1443|x=28.4|y=7.9|era=1|note=Keep north to Sar'theris Strand for Rackmore's Golden Key: any Slitherblade can drop it. Work the Naga, Sorceresses and Warriors (32-34) of the strand's southern half until it drops. Careful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), and Tidehunters (36-37) swim off the northern tip: on the way to the chest, keep to the beach and swim straight across. Collect Rackmore's Golden Key from Accursed Slitherblade: Rackmore's Golden Key, from the Slitherblade naga
turnin|Claim Rackmore's Treasure!|qid=6161|npc=Rackmore's Chest|map=Desolace|mapid=1443|x=30|y=8.7|era=1|note=Swim out to Ranazjar Isle off the far northern tip: Rackmore's Chest stands on the shore beside the Serpent Statue. Open it with both keys; leave the statue alone.
turnin|Vahlarriel's Search|qid=1438|npc=Dalinda Malem|map=Desolace|mapid=1443|x=54.8|y=26.2|note=Back south-east past Azore Aldamort's tower to the Burning Blade's fortress: Dalinda Malem hides inside it. Inside
accept|Search for Tyranis|qid=1439|npc=Dalinda Malem|map=Desolace|mapid=1443|x=54.8|y=26.2
complete|Search for Tyranis|qid=1439|map=Desolace|mapid=1443|x=53|y=29.1|era=1|note=Her brother Tyranis Malem (36) walks the fortress with the Burning Blade cultists (30-33): pull him alone. The Burning Blade Seer keeps the sceptre in the fortress's main building. Vahlarriel Demonslayer wants four of each kind of cultist on the way. Collect Tyranis' Pendant from Tyranis Malem: Tyranis' Pendant; inside
complete|Sceptre of Light|qid=5741|map=Desolace|mapid=1443|x=55.2|y=30.1|era=1|note=Collect Sceptre of Light from Burning Blade Seer: Sceptre of Light; on the top floor
complete|Vahlarriel's Vengeance|qid=97284|map=Desolace|mapid=1443|x=55.2|y=30.1|era=1|note=Kill 4 Burning Blade Augur; Kill 4 Burning Blade Reaver; Kill 4 Burning Blade Adept; Kill 4 Burning Blade Felsworn
turnin|Search for Tyranis|qid=1439|npc=Dalinda Malem|map=Desolace|mapid=1443|x=54.8|y=26.2|note=Dalinda Malem, inside
accept|Return to Vahlarriel|qid=1440|npc=Dalinda Malem|map=Desolace|mapid=1443|x=54.8|y=26.2
goto|Out of Thunder Axe Fortress|map=Desolace|mapid=1443|x=58.3|y=30.9|era=1|radius=30
note|Lead Dalinda Malem out of the fortress; she walks off once you are clear of it. Vahlarriel Demonslayer takes the turn-in at Nijel's Point at the end of the guide.
complete|Return to Vahlarriel|qid=1440|note=Rescue Dalinda Malem
turnin|Sceptre of Light|qid=5741|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1|note=Back west up the hill to Azore Aldamort's tower with the sceptre, then south along the road to Kormek's Hut.
accept|Book of the Ancients|qid=6027|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1|note=Azore Aldamort: Lord Kragaru (38) rises at the Serpent Statue, for the south loop at the end of 30-40 (06b): keep it
accept|Bone Collector|qid=5501|npc=Bibbly F'utzbuckle|map=Desolace|mapid=1443|x=62.2|y=38.9|note=Kormek's Hut stands by the road south of the fortress, on the way to Smeed Scrabblescrew's camp. Bibbly F'utzbuckle collects Kodo Bones; they lie among the skeletons of the Kodo Graveyard, where Smeed Scrabblescrew's kodos are.
accept|Kodo Roundup|qid=5561|npc=Smeed Scrabblescrew|map=Desolace|mapid=1443|x=60.8|y=61.8|note=Smeed Scrabblescrew's camp is on the road south of Kolkar Village, by the Kodo Graveyard.
complete|Bone Collector|qid=5501|map=Desolace|mapid=1443|x=47.5|y=58.5|era=1|note=West into the Kodo Graveyard first: Bibbly F'utzbuckle's Kodo Bones lie among the skeletons on its western side. Just north of them an Extinguished Campfire starts Highway Robbery, also for Bibbly F'utzbuckle. Collect 10 Kodo Bone from Kodo Bones: Kodo Bone, among the skeletons
accept|Highway Robbery|qid=79229|npc=Extinguished Campfire|map=Desolace|mapid=1443|x=47.5|y=54.5|era=1|why=Starts at an object: Extinguished Campfire|note=Highway Robbery: the Extinguished Campfire
note|Use Kodo Kombobulator: on an Aged, Dying or Ancient Kodo in the graveyard; don't kill it|map=Desolace|mapid=1443|x=51|y=58.5|era=1|note=Use Smeed Scrabblescrew's Kodo Kombobulator on an Aged, Dying or Ancient Kodo: it becomes a tamed kodo that follows you. Walk it back to Smeed Scrabblescrew's camp; there, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: the Ancient Kodos (36-37) hit hard: tame them, don't fight them.
complete|Kodo Roundup|qid=5561|map=Desolace|mapid=1443|x=60.6|y=61.6|era=1|note=Talk to Aged Kodo: the tamed kodo, at Smeed Scrabblescrew's camp: talk to it, five times
complete|Reagents for Reclaimers Inc.|qid=1459|map=Desolace|mapid=1443|x=60.6|y=61.7|note=The Aged Kodos in the graveyard drop the hides, and the Scorpashi Lashers that hunt around it carry the venom. Careful: the Ancient Kodos (36-37) hit hard: fight only the Aged Kodos. Collect 3 Aged Kodo Hide from Aged Kodo; Collect 7 Scorpashi Venom from Scorpashi Snapper
turnin|Kodo Roundup|qid=5561|npc=Smeed Scrabblescrew|map=Desolace|mapid=1443|x=60.8|y=61.8
complete|Centaur Bounty|qid=1387|map=Desolace|mapid=1443|x=71.5|y=45.5|era=1|note=North-east from Smeed Scrabblescrew's camp to Kolkar Village, on the way back to Nijel's Point: every Kolkar drops Centaur Ears for Corporal Melkins and Carved Centaur Totems for Captain Pentigast. The Magram south-east of Smeed Scrabblescrew's camp drop them too, but their village holds Necromancers (42-43) and Guardians (39-41): stay with the Kolkar (30-35). Collect 15 Centaur Ear from Kolkar Mauler
complete|Carved Centaur Totems|qid=93224|map=Desolace|mapid=1443|x=71.5|y=45.5|era=1|note=Collect 5 Carved Centaur Totem from Kolkar Mauler
turnin|Bone Collector|qid=5501|npc=Bibbly F'utzbuckle|map=Desolace|mapid=1443|x=62.4|y=39.1|note=North-west from Kolkar Village back along the road to Nijel's Point: Bibbly F'utzbuckle waits at Kormek's Hut. He sends you after the robber to Booty Bay, where the next guide ends: keep it.
turnin|Highway Robbery|qid=79229|npc=Bibbly F'utzbuckle|map=Desolace|mapid=1443|x=62.4|y=39.1
accept|On the Lam|qid=79235|npc=Bibbly F'utzbuckle|map=Desolace|mapid=1443|x=62.4|y=39.1|note=Bibbly F'utzbuckle: Tokal waits in Booty Bay, at the end of the next guide
turnin|Return to Vahlarriel|qid=1440|npc=Vahlarriel Demonslayer|map=Desolace|mapid=1443|x=66.4|y=11.7
turnin|Vahlarriel's Vengeance|qid=97284|npc=Vahlarriel Demonslayer|map=Desolace|mapid=1443|x=66.4|y=11.7
turnin|Centaur Bounty|qid=1387|npc=Corporal Melkins|map=Desolace|mapid=1443|x=66.7|y=10.8
turnin|Carved Centaur Totems|qid=93224|npc=Captain Pentigast|map=Desolace|mapid=1443|x=66.6|y=10.9
turnin|Reagents for Reclaimers Inc.|qid=1459|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
turnin|The Karnitol Shipwreck|qid=1455|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
accept|The Karnitol Shipwreck|qid=1456|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7|note=Kreldig Ungor: the satchel lies off the north-west coast, on Desolace's south loop at the end of 30-40: keep it
goto|Nijel's Point flight master|map=Desolace|mapid=1443|x=64.7|y=10.4|era=1|radius=30
fly|Auberdine
goto|Boat to Stormwind Harbor|map=Darkshore|mapid=1439|x=30.7|y=41|era=1|radius=30
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_30_40_04B_STRANGLETHORN_VALE|title=Stranglethorn Vale|bracket=30-40|faction=Alliance|levels=35-36|zone=Stranglethorn Vale|confidence=external|source=polestar|next=AP_ALLIANCE_30_40_05_ARATHI_HIGHLANDS
turnin|Retrieval for Mauren|qid=1078|npc=Collin Mauren|map=Stormwind|mapid=1453|x=52.9|y=86.5|note=In the Slaughtered Lamb, if you still carry it
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30
fly|Darkshire
turnin|The Caravan Road|qid=1041|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8|note=Clerk Daltry works in Darkshire's town hall, a short walk from the flight master; Jonathan Carevin stands just east of it.
accept|The Carevin Family|qid=1042|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8
turnin|The Carevin Family|qid=1042|npc=Jonathan Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.8
accept|The Scythe of Elune|qid=1043|npc=Jonathan Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.8|note=Jonathan Carevin: the evidence lies in the Tranquil Gardens Cemetery, on the next guide's way to the Swamp of Sorrows: keep it
accept|The Carevin Family|qid=1042|npc=Clerk Daltry|map=Duskwood|mapid=1431|x=72.5|y=46.8|note=Clerk Daltry works in Darkshire's town hall; Jonathan Carevin stands just east of it.
turnin|The Carevin Family|qid=1042|npc=Jonathan Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.8
accept|The Scythe of Elune|qid=1043|npc=Jonathan Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.8|note=Jonathan Carevin: the evidence lies in the Tranquil Gardens Cemetery, on the next guide's way to the Swamp of Sorrows: keep it
goto|Into Stranglethorn Vale|map=Stranglethorn Vale|mapid=1434|x=40.8|y=4.2|era=1|radius=30
accept|Kurzen's Mystery|qid=207|npc=Brother Nimetz|map=Stranglethorn Vale|mapid=1434|x=37.8|y=3.5|note=From Duskwood take the road south; the camp sits in the hills west of the road.
accept|Special Forces|qid=574|npc=Sergeant Yohwa|map=Stranglethorn Vale|mapid=1434|x=37.9|y=3.3
accept|Krazek's Cookery|qid=210|npc=Corporal Kaleb|map=Stranglethorn Vale|mapid=1434|x=37.8|y=3.4|note=Corporal Kaleb, if the first Stranglethorn loop didn't give it: for Krazek in Booty Bay
accept|Tiger Mastery|qid=188|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=South along the road: the hunters' tents stand just west of it. Ajeck Rouack and Hemet gave you these on the first loop: take them now only if you didn't. Ajeck Rouack. Keep it for the later visit if you skip Sin'Dall on the raptor hill.
accept|Raptor Mastery|qid=195|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9|note=Hemet Nesingwary, if the first Stranglethorn loop didn't give it: the Lashtail Raptors, after the jungle ruins
turnin|Bookie Herod|qid=200|npc=Bookie Herod's Records|map=Stranglethorn Vale|mapid=1434|x=43.6|y=9.3|note=East to Kurzen's Compound: Herod's records lie in a hut on its west side. Bookie Herod's Records, upstairs
accept|The Hidden Key|qid=328|npc=Bookie Herod's Records|map=Stranglethorn Vale|mapid=1434|x=43.6|y=9.3|why=Starts at an object: Bookie Herod's Records
accept|The Hidden Key|qid=328|npc=Bookie Herod's Records|map=Stranglethorn Vale|mapid=1434|x=43.6|y=9.3|why=Starts at an object: Bookie Herod's Records|note=Herod's records lie in a hut on the west side of Kurzen's Compound: take The Hidden Key there.
accept|The Cook in the Cage|qid=97047|npc=Wendel Mathers|map=Stranglethorn Vale|mapid=1434|x=44.3|y=7.9|era=1|note=Wendel Mathers, a cook, is caged at the compound's western edge: take his quest now and keep it, his cage key and the fighter's uniform come on the 40-50 Stranglethorn guide, when the Subchiefs and Elites are your level. Headshrinkers stand deeper in the compound; the Commandos lurk stealthed around it and in the cave, and Herod's strongbox sits by the cave mouth. Pick up Green Hills pages as they drop. Careful: Kurzen Commandos are level 34-35, not elite, and often spawn stealthed; near death they use Smoke Bomb. Colonel Kurzen, an elite of 39-40, stands at the compound's north end: leave him be. Wendel Mathers, in his cage
complete|Special Forces|qid=574|map=Stranglethorn Vale|mapid=1434|x=46.3|y=7.8|era=1|note=Kill 10 Kurzen Commando; Kill 6 Kurzen Headshrinker: Kurzen Headshrinker, below ground
turnin|The Hidden Key|qid=328|npc=Bookie Herod's Strongbox|map=Stranglethorn Vale|mapid=1434|x=49.6|y=7.6|note=Bookie Herod's Strongbox, below ground
accept|The Spy Revealed!|qid=329|npc=Bookie Herod's Strongbox|map=Stranglethorn Vale|mapid=1434|x=49.6|y=7.6|why=Starts at an object: Bookie Herod's Strongbox
complete|Kurzen's Mystery|qid=207|map=Stranglethorn Vale|mapid=1434|x=29.4|y=19|era=1|note=West across the jungle to the troll ruins: each holds one stone tablet of the troll legends, the first two in the ruins south-west of Nesingwary's camp, the last two on the hill in the north-west. Careful: the Saltscale murlocs on the shore near the second tablet are elite (35-37): swim to the tablet from the water and keep clear of them. Collect The First Troll Legend from Moon Over the Vale: The First Troll Legend: Moon Over the Vale; Collect The Second Troll Legend from Gri'lek the Wanderer: The Second Troll Legend: Gri'lek the Wanderer; underwater
complete|Water Elementals|qid=601|map=Stranglethorn Vale|mapid=1434|x=22.5|y=23.1|era=1|note=The haunted island lies just off the shore west of the second tablet: the Lesser Water Elementals rise from the water around it. Collect 6 Water Elemental Bracers from Lesser Water Elemental
complete|Kurzen's Mystery|qid=207|map=Stranglethorn Vale|mapid=1434|x=22.9|y=12.1|era=1|note=North along the coast to the ruins on the hill: the last two tablets lie there. Zimmix Sputterspark, a goblin, is caged beside the third tablet: any Bloodscalp can drop his Primitive Key. The Stolen Shipments lie at the ruins' east edge. Pick up Green Hills pages as they drop. Careful: the Bloodscalp Berserkers, Headhunters and Witch Doctors (36-37) hold the ruins' core: pull them one at a time. Collect The Third Troll Legend from Fall of Gurubashi: The Third Troll Legend: Fall of Gurubashi; Collect The Fourth Troll Legend from The Emperor's Tomb: The Fourth Troll Legend: The Emperor's Tomb
accept|Where's the Key?|qid=97329|npc=Zimmix Sputterspark|map=Stranglethorn Vale|mapid=1434|x=23.4|y=12.8|note=Zimmix Sputterspark, in his cage beside the third tablet
complete|Bloodscalp Ears|qid=189|map=Stranglethorn Vale|mapid=1434|x=23.4|y=12.6|era=1|note=Collect 15 Bloodscalp Ear from Bloodscalp Mystic
complete|Where's the Key?|qid=97329|map=Stranglethorn Vale|mapid=1434|x=23.4|y=12.6|era=1|note=Collect Primitive Key from Bloodscalp Mystic: Primitive Key, from the Bloodscalp trolls
turnin|Where's the Key?|qid=97329|npc=Zimmix Sputterspark|map=Stranglethorn Vale|mapid=1434|x=23.4|y=12.8
complete|Anything of Value|qid=97328|map=Stranglethorn Vale|mapid=1434|x=24.8|y=13|era=1|note=Collect 8 Stolen Shipment
complete|Chapter I|qid=339|note=Green Hills of Stranglethorn - Page 1; Green Hills of Stranglethorn - Page 4; Green Hills of Stranglethorn - Page 6; Green Hills of Stranglethorn - Page 8: Chapter I
complete|Chapter II|qid=340|note=Green Hills of Stranglethorn - Page 10; Green Hills of Stranglethorn - Page 11; Green Hills of Stranglethorn - Page 14; Green Hills of Stranglethorn - Page 16: Chapter II
complete|Chapter III|qid=341|note=Green Hills of Stranglethorn - Page 18; Green Hills of Stranglethorn - Page 20; Green Hills of Stranglethorn - Page 21; Green Hills of Stranglethorn - Page 24: Chapter III
complete|Chapter IV|qid=342|note=Green Hills of Stranglethorn - Page 25; Green Hills of Stranglethorn - Page 26; Green Hills of Stranglethorn - Page 27: Chapter IV
accept|Zimmix's Great Escape|qid=97331|npc=Zimmix Sputterspark|map=Stranglethorn Vale|mapid=1434|x=23.4|y=12.8|note=Lead Zimmix Sputterspark out of the ruins and keep him alive: Wharfmaster Lozgil in Booty Bay takes the news at the end of this loop. For Wharfmaster Lozgil in Booty Bay, at the end of this loop
complete|Zimmix's Great Escape|qid=97331|map=Stranglethorn Vale|mapid=1434|x=26.8|y=11.4|era=1|note=Escort Zimmix Sputterspark to safety
goto|Sin'Dall's hill|map=Stranglethorn Vale|mapid=1434|x=31.5|y=15.5|era=1|radius=30|note=Check the hilltop on your way to the raptors. If Sin'Dall isn't here or you can't pull her alone, keep moving; Ajeck Rouack can take the paw on the later visit.
complete|Tiger Mastery|qid=188|map=Stranglethorn Vale|mapid=1434|x=31.5|y=15.5|era=1|note=Collect Paw of Sin'Dall from Sin'Dall: Sin'Dall (37) prowls the hilltop.
complete|Raptor Mastery|qid=195|map=Stranglethorn Vale|mapid=1434|x=32|y=20.7|era=1|note=East from the ruins, hunt Lashtail Raptors around the hill south-west of Nesingwary's camp. If you have Tiger Mastery, are at least 36 and see Sin'Dall (37) alone, you can take her paw here or leave the hunt for your next visit. Kill 10 Lashtail Raptor
turnin|Tiger Mastery|qid=188|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=Hand the paw to Ajeck Rouack beside Hemet.
turnin|Chapter I|qid=339|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
turnin|Chapter II|qid=340|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
turnin|Chapter III|qid=341|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
turnin|Chapter IV|qid=342|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
turnin|The Green Hills of Stranglethorn|qid=338|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
turnin|Raptor Mastery|qid=195|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|Raptor Mastery|qid=196|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9|note=Hemet Nesingwary: the Jungle Stalkers come in 40-50
turnin|The Spy Revealed!|qid=329|npc=Lieutenant Doren|map=Stranglethorn Vale|mapid=1434|x=38|y=3|note=North-east up the road to the Rebel Camp, then back south through the jungle.
accept|Patrol Schedules|qid=330|npc=Lieutenant Doren|map=Stranglethorn Vale|mapid=1434|x=38|y=3
turnin|Patrol Schedules|qid=330|npc=Corporal Sethman|map=Stranglethorn Vale|mapid=1434|x=37.7|y=3.4
accept|Report to Doren|qid=331|npc=Corporal Sethman|map=Stranglethorn Vale|mapid=1434|x=37.7|y=3.4
turnin|Report to Doren|qid=331|npc=Lieutenant Doren|map=Stranglethorn Vale|mapid=1434|x=38|y=3
turnin|Special Forces|qid=574|npc=Lieutenant Doren|map=Stranglethorn Vale|mapid=1434|x=38|y=3|note=Sergeant Yohwa: the Commandos and Headshrinkers fell in the compound
turnin|Kurzen's Mystery|qid=207|npc=Brother Nimetz|map=Stranglethorn Vale|mapid=1434|x=37.8|y=3.5
accept|Troll Witchery|qid=205|npc=Brother Nimetz|map=Stranglethorn Vale|mapid=1434|x=37.8|y=3.5|note=keep it: the Skullsplitter Witch Doctors (41-42) wait for the 40-50 Stranglethorn guide
complete|Some Assembly Required|qid=577|map=Stranglethorn Vale|mapid=1434|x=39.8|y=16|era=1|note=Snapjaw Crocolisks bask along the river in the middle of the jungle, on the way south to Booty Bay. Then hearth back to Booty Bay: the hearthstone is still bound there from the first loop. Collect 5 Snapjaw Crocolisk Skin from Snapjaw Crocolisk
turnin|On the Lam|qid=79235|npc=Tokal|map=Stranglethorn Vale|mapid=1434|x=27|y=77.3|note=Tokal, whom Bibbly sent you to find, waits by the Salty Sailor Tavern. He asks for a Cherry Grog: Nixxrax Fillamug sells it in the tavern, a few steps away.
accept|Cherry for Your Thoughts?|qid=79236|npc=Tokal|map=Stranglethorn Vale|mapid=1434|x=27|y=77.3
note|Buy Cherry Grog from Nixxrax Fillamug|map=Stranglethorn Vale|mapid=1434|x=27|y=77.3|note=Cherry Grog, from Nixxrax Fillamug
turnin|Cherry for Your Thoughts?|qid=79236|npc=Tokal|map=Stranglethorn Vale|mapid=1434|x=27|y=77.3
turnin|Some Assembly Required|qid=577|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Drizzlik, inside
turnin|Water Elementals|qid=601|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz, upstairs in the tavern
accept|Magical Analysis|qid=602|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=For Archmage Ansirem in Alterac Mountains
turnin|Bloodscalp Ears|qid=189|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, upstairs
turnin|Krazek's Cookery|qid=210|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, upstairs
accept|Favor for Krazek|qid=627|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, upstairs: this optional quest needs four Lesser Bloodstone Ore. Mine Lesser Bloodstone Deposits in Arathi Highlands with Mining 75, or buy the ore at the Auction House or ask a miner friend. The kobolds do not drop it; skip this quest if you cannot get the ore.
accept|Venture Company Mining|qid=600|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Crank Fizzlebub, inside
accept|Scaring Shaky|qid=606|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor
turnin|Zimmix's Great Escape|qid=97331|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5|note=Wharfmaster Lozgil, on the docks
turnin|Anything of Value|qid=97328|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_30_40_05_ARATHI_HIGHLANDS|title=Swamp of Sorrows, Hillsbrad Foothills, Alterac Mountains & Arathi Highlands|bracket=30-40|faction=Alliance|levels=36-38|zone=Arathi Highlands|confidence=external|source=polestar|next=AP_ALLIANCE_30_40_06_BADLANDS
fly|Darkshire
complete|The Scythe of Elune|qid=1043|map=Duskwood|mapid=1431|x=73.5|y=79.1|era=1|note=South from Darkshire to the Tranquil Gardens Cemetery, on the way to Deadwind Pass: the mound of dirt by the Nightbane worgen (29-31) holds the evidence Jonathan Carevin wants. Find evidence of the Scythe of Elune: the Mound of Dirt
goto|Watcher Biggs|map=Swamp of Sorrows|mapid=1435|x=26.7|y=59.8|era=1|radius=30
accept|Encroaching Wildlife|qid=1396|npc=Watcher Biggs|map=Swamp of Sorrows|mapid=1435|x=26.9|y=59.8|note=Watcher Biggs guards the road junction in the west of the swamp. Amaryllis Webb stands a short way north of him. Amaryllis Webb may not be here on Forever: if Amaryllis Webb doesn't offer My Little Friends, skip it.
accept|My Little Friends|qid=93176|npc=Amaryllis Webb|map=Swamp of Sorrows|mapid=1435|x=25.1|y=54.2|note=Amaryllis Webb: three critters to catch in Arathi, Desolace and Stranglethorn
complete|Encroaching Wildlife|qid=1396|map=Swamp of Sorrows|mapid=1435|x=25.9|y=52.2|era=1|note=Young crocolisks, Sorrow Spinners and Swamp Jaguars all roam the swamp around the road. Kill 8 Young Sawtooth Crocolisk; Kill 10 Sorrow Spinner; Kill 10 Swamp Jaguar
turnin|Encroaching Wildlife|qid=1396|npc=Watcher Biggs|map=Swamp of Sorrows|mapid=1435|x=26.6|y=59.6
accept|The Lost Caravan|qid=1421|npc=Watcher Biggs|map=Swamp of Sorrows|mapid=1435|x=26.6|y=59.6
accept|This Light of Mine|qid=93585|npc=Father Tuttle|map=Swamp of Sorrows|mapid=1435|x=22.4|y=50.7|note=North-west of Watcher Biggs, Father Tuttle (level 34) waits by the road: lead him north to the Harborage, on your way there. Stay close to him and clear what attacks him; if he falls, abandon the quest and go on.
complete|This Light of Mine|qid=93585|map=Swamp of Sorrows|mapid=1435|x=26|y=31.7|era=1|note=Escort Father Tuttle to The Harborage
turnin|This Light of Mine|qid=93585|npc=Magtoor|map=Swamp of Sorrows|mapid=1435|x=26.1|y=31.6|note=Follow the road north to the draenei of the Harborage. Karana and Pelluk stand beside Magtoor: their Lost Ones are the ones you meet in the Fallow Sanctuary anyway. Magtoor: Father Tuttle's escort
accept|Draenethyst Crystals|qid=1389|npc=Magtoor|map=Swamp of Sorrows|mapid=1435|x=26.1|y=31.6
accept|Blood of My Blood|qid=93429|npc=Karana|map=Swamp of Sorrows|mapid=1435|x=26.2|y=31.4
accept|Taking the Bait Back|qid=93430|npc=Pelluk|map=Swamp of Sorrows|mapid=1435|x=26.4|y=30.6
accept|Noboru the Cudgel|qid=1392|note=East along the road to the Fallow Sanctuary. The Draenethyst Crystals are the glowing blue crystals among the Lost Ones' tents: click them. Any Lost One counts for Karana, and the Lost One Fishermen on the sanctuary's west side carry Pelluk's Lucky Lure. Noboru the Cudgel walks a long path through the ruins; his cudgel starts a quest for Magtoor. Don't wait for him. Careful: Noboru is level 39, two over you here: fight him only with a friend or from level 38; otherwise let him pass.
complete|Draenethyst Crystals|qid=1389|map=Swamp of Sorrows|mapid=1435|x=56.1|y=30.9|era=1|note=Collect 6 Draenethyst Crystal from Draenethyst Crystals: Draenethyst Crystal, the blue crystals by the tents
complete|Taking the Bait Back|qid=93430|map=Swamp of Sorrows|mapid=1435|x=56.6|y=30.7|era=1|note=Collect Lucky Lure from Lost One Fisherman: Lucky Lure, from a Lost One Fisherman
complete|Blood of My Blood|qid=93429|map=Swamp of Sorrows|mapid=1435|x=55.8|y=29.1|era=1|note=Kill 10 Lost One Hunter: Lost Ones: Hunters, Muckdwellers, Seers and Riftseekers all count
complete|The Lost Caravan|qid=1421|map=Swamp of Sorrows|mapid=1435|x=64.3|y=18.5|era=1|note=The wrecked caravan's chest lies at the north end of the Fallow Sanctuary, beside Galen Goodward's cage. Careful: The camp is full of Lost Ones around level 38. They stand in linked groups of 2-3, many are casters, and they respawn quickly. Collect Wizards' Reagents from Caravan Chest
accept|Galen's Escape|qid=1393|npc=Galen Goodward|map=Swamp of Sorrows|mapid=1435|x=65.3|y=18.3|note=Galen Goodward is caged at the north end of the sanctuary. Free him and keep him alive on the walk out; his strongbox waits by the road afterwards. Careful: on the walk out the camp's Lost One Riftseekers (37-38) and their pets, with the Lost Ones around them, turn on Galen Goodward: clear the cage and the start of his path first, stay beside him and pull every attacker onto yourself. Many players lose him the first time; if he dies, abandon the quest and take it again at his cage.
complete|Galen's Escape|qid=1393|note=Escort Galen out of the Fallow Sanctuary.
turnin|Galen's Escape|qid=1393|npc=Galen's Strongbox|map=Swamp of Sorrows|mapid=1435|x=47.9|y=39.8
turnin|Noboru the Cudgel|qid=1392|npc=Magtoor|map=Swamp of Sorrows|mapid=1435|x=26.1|y=31.6|note=West along the road from Galen Goodward's strongbox to the Harborage. Magtoor: Noboru's cudgel
turnin|Draenethyst Crystals|qid=1389|npc=Magtoor|map=Swamp of Sorrows|mapid=1435|x=26.1|y=31.6
accept|The Visiting Mage|qid=93464|npc=Magtoor|map=Swamp of Sorrows|mapid=1435|x=26.1|y=31.6|note=Magtoor: The Visiting Mage, for Azore Aldamort in Desolace, on the Desolace guide at the end of 30-40
turnin|Blood of My Blood|qid=93429|npc=Karana|map=Swamp of Sorrows|mapid=1435|x=26.2|y=31.4
turnin|Taking the Bait Back|qid=93430|npc=Pelluk|map=Swamp of Sorrows|mapid=1435|x=26.4|y=30.6
turnin|The Lost Caravan|qid=1421|npc=Watcher Biggs|map=Swamp of Sorrows|mapid=1435|x=26.6|y=59.6|note=South down the road to Watcher Biggs, on the way west out of the swamp.
goto|Darkshire|map=Duskwood|mapid=1431|x=77.6|y=44.4|era=1|radius=30|note=Back west through Deadwind Pass to Darkshire.
turnin|The Scythe of Elune|qid=1043|npc=Jonathan Carevin|map=Duskwood|mapid=1431|x=75.3|y=48.8|note=Jonathan Carevin, in Darkshire
note|His next errand goes to Darnassus, off this route: leave it.
fly|Stormwind|note=Felicia Maline, Darkshire
accept|Morgan Stern|qid=1260|npc=Angus Stern|map=Stormwind|mapid=1453|x=51.6|y=93.5|note=Angus Stern, Stormwind Harbor road
turnin|Heartswood|qid=1738|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4|class=WARLOCK|note=Gakin the Darkbinder waits in the Slaughtered Lamb's cellar, in the Mage Quarter.
accept|The Binding|qid=1739|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.3|y=85.4|class=WARLOCK|note=Gakin the Darkbinder is in the cellar of the Slaughtered Lamb, in Stormwind's Mage Quarter.
complete|The Binding|qid=1739|map=Stormwind|mapid=1453|x=39.2|y=84.4|note=Use Heartswood Core; Kill Summoned Succubus: Summoned Succubus, at the summoning circle|class=WARLOCK
turnin|The Binding|qid=1739|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Summon Succubus|class=WARLOCK
turnin|What Is Love?|qid=65602|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=What Is Love?, if you took it|class=WARLOCK
accept|The Binding|qid=65603|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|class=WARLOCK
complete|The Binding|qid=65603|map=Stormwind|mapid=1453|x=39.1|y=84.4|note=Kill Summoned Incubus: Summoned Incubus, at the same circle|class=WARLOCK
turnin|The Binding|qid=65603|npc=Gakin the Darkbinder|map=Stormwind|mapid=1453|x=39.2|y=85.1|note=Gakin the Darkbinder binds the incubus to you|class=WARLOCK
train|Train at your class trainer|map=Stormwind|mapid=1453|x=39.2|y=84.8|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
accept|Brother Anton|qid=6141|npc=Brother Crowley|map=Stormwind|mapid=1453|x=52.5|y=43.4|note=Brother Crowley, Cathedral of Light
accept|The Perenolde Tiara|qid=543|npc=Count Remington Ridgewell|map=Stormwind|mapid=1453|x=76.9|y=47.5
accept|Southshore|qid=538|npc=Milton Sheaf|map=Stormwind|mapid=1453|x=76.9|y=30.4|note=Milton Sheaf, the Royal Library in the keep
goto|Tram to Ironforge|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Southshore
accept|Crushridge Bounty|qid=500|npc=Marshal Redpath|map=Hillsbrad Foothills|mapid=1424|x=49.3|y=58.8
accept|Syndicate Assassins|qid=505|npc=Magistrate Henry Maleb|map=Hillsbrad Foothills|mapid=1424|x=48.1|y=59.1|note=Magistrate Henry Maleb, inside, if the Hillsbrad Foothills guide didn't take it: the Syndicate camp is on the way to Arathi
home|Southshore|npc=Innkeeper Anderson|map=Hillsbrad Foothills|mapid=1424|x=51|y=58.9|note=A Shadowy Assassin (37-38) lurks stealthed on the edge of Southshore, and few players find him. Careful: he is a level or two over you; fight him only at full health, or leave him. His contract goes to Magistrate Henry Maleb. Don't wait for him: the rest of this step doesn't need him.
accept|Assassin's Contract|qid=522
turnin|Assassin's Contract|qid=522|npc=Magistrate Henry Maleb|map=Hillsbrad Foothills|mapid=1424|x=48.1|y=59.1|note=Magistrate Henry Maleb, inside
turnin|Southshore|qid=538|npc=Loremaster Dibbs|map=Hillsbrad Foothills|mapid=1424|x=50.4|y=57.1
accept|Preserving Knowledge|qid=540|npc=Loremaster Dibbs|map=Hillsbrad Foothills|mapid=1424|x=50.4|y=57.1
goto|Syndicate camp|map=Alterac Mountains|mapid=1416|x=58.3|y=68|era=1|radius=30
complete|Syndicate Assassins|qid=505|map=Alterac Mountains|mapid=1416|x=58.7|y=68.4|era=1|note=North out of Southshore to the Syndicate camp on the Alterac border, west of Tarren Mill (Horde): its Footpads and Thieves are the Syndicate Maleb wants, and the documents lie in the camp. Then back to the road and east to Arathi. Careful: a few Syndicate Wizards (34-35) stand among the tents and cast from range: pull them one at a time. Kill 12 Syndicate Footpad; Kill 8 Syndicate Thief
accept|Foreboding Plans|qid=510|npc=Syndicate Documents|map=Alterac Mountains|mapid=1416|x=58.3|y=68|era=1|why=Starts at an object: Syndicate Documents
accept|Encrypted Letter|qid=511|npc=Syndicate Documents|map=Alterac Mountains|mapid=1416|x=58.3|y=68|era=1|why=Starts at an object: Syndicate Documents
goto|Refuge Pointe|map=Arathi Highlands|mapid=1417|x=45.8|y=47.6|era=1|radius=30
note|Get the flight path at Refuge Pointe|npc=Cedrik Prose|map=Arathi Highlands|mapid=1417|x=45.6|y=46.1|note=From the Syndicate camp, follow the road east over Thoradin's Wall to Refuge Pointe.
turnin|Plea to the Alliance|qid=634|npc=Captain Nials|map=Arathi Highlands|mapid=1417|x=45.7|y=47.5|note=Captain Nials: Rhag Garmason's plea, from the Wetlands
accept|Northfold Manor|qid=681|npc=Captain Nials|map=Arathi Highlands|mapid=1417|x=45.7|y=47.5
turnin|Malin's Request|qid=690|npc=Skuerto|map=Arathi Highlands|mapid=1417|x=46.5|y=47
accept|Worth Its Weight in Gold|qid=691|npc=Apprentice Kryten|map=Arathi Highlands|mapid=1417|x=46.1|y=47.7
complete|Northfold Manor|qid=681|map=Arathi Highlands|mapid=1417|x=34.7|y=31.7|era=1|note=The Syndicate hold the farm north-west of Refuge Pointe. Careful: Syndicate Highwaymen are level 30-31 and can cast Sneak while out of combat, so they are often stealthed and hard to spot. Kill 10 Syndicate Highwayman; Kill 6 Syndicate Mercenary
complete|My Little Friends|qid=93176|map=Arathi Highlands|mapid=1417|x=31.3|y=27.2|era=1|note=Hay Weevils crawl about the north end of Northfold Manor's farm: open Amaryllis Webb's Entomology Starter Kit and use its Bug Catching Net on one. Don't kill it. Use Bug Catching Net: Bug Catching Net, on a Hay Weevil: the Hay Weevil Specimen
turnin|Crystal in the Mountains|qid=635|npc=Shards of Myzrael|map=Arathi Highlands|mapid=1417|x=62.3|y=33.8|note=East from Northfold Manor across the north of the Highlands; the shards glitter on the hill by the Circle of East Binding, north of Go'Shek Farm. Only if Gluggle gave you the pendant in Stranglethorn
accept|The Princess Trapped|qid=642|npc=Shards of Myzrael|map=Arathi Highlands|mapid=1417|x=62.3|y=33.8|why=Starts at an object: Shards of Myzrael
complete|Favor for Krazek|qid=627|map=Arathi Highlands|mapid=1417|x=82.9|y=35.6|era=1|note=The Drywhisker kobolds dig in the gorge east of Hammerfall (Horde); skirt the town to the north. They drop the Motes of Myzrael, not Krazek's ore. Lesser Bloodstone Deposits need Mining 75: mine four ore, buy them at the Auction House, or ask a miner friend. The ore goal is optional; continue with Myzrael if you cannot get it. Careful: Every kobold type runs off for help when low on health (Kobolds at 30%, Surveyors and Diggers at 15%), which can pull more of them. Collect 4 Lesser Bloodstone Ore from Lesser Bloodstone Deposit
complete|The Princess Trapped|qid=642|map=Arathi Highlands|mapid=1417|x=82.8|y=36|era=1|note=Collect 12 Mote of Myzrael from Drywhisker Digger: Mote of Myzrael from Drywhisker Kobold, Drywhisker Surveyor and Drywhisker Digger, by this stop
turnin|The Princess Trapped|qid=642|npc=Iridescent Shards|map=Arathi Highlands|mapid=1417|x=84.2|y=31|note=The shards lie at the far end of Drywhisker Gorge. Below ground
accept|Stones of Binding|qid=651|npc=Iridescent Shards|map=Arathi Highlands|mapid=1417|x=84.2|y=31|why=Starts at an object: Iridescent Shards|note=Stones of Binding is a group quest at this level: three Cresting Exiles (38-39) guard the Stone of East Binding and attack together. Grouping up is encouraged, look for people to do it with. Skip it if you are alone.
complete|Worth Its Weight in Gold|qid=691|map=Arathi Highlands|mapid=1417|x=70.2|y=79|era=1|note=South from Drywhisker Gorge, past Go'Shek Farm, through Witherbark Village to the far end of the valley: the Shadow Hunters there drop the knife, and the trolls packed around them give most of the tusks. Then the Witch Doctors among the huts for the pouches, on the way back out towards Quae. Careful: Witherbark Goliaths (35, elite) walk the far end with the Shadow Hunters: pull the Hunters out to you one at a time, away from the Goliaths. Collect Shadow Hunter Knife from Witherbark Shadow Hunter: Shadow Hunter Knife; below ground; Collect 10 Witherbark Tusk from Witherbark Witch Doctor; Collect 4 Witherbark Medicine Pouch from Witherbark Witch Doctor
turnin|Hints of a New Plague?|qid=659|npc=Quae|map=Arathi Highlands|mapid=1417|x=60|y=53.9|note=North-west out of the Witherbark valley; Quae and Kinelory camp in the hills just north of Go'Shek Farm.
accept|Hints of a New Plague?|qid=658|npc=Quae|map=Arathi Highlands|mapid=1417|x=60|y=53.9
complete|Hints of a New Plague?|qid=658|map=Arathi Highlands|mapid=1417|x=61.3|y=59.4|era=1|note=The courier walks the road from Go'Shek Farm west across the Highlands, as far as about 24,45, and back, with two guards: the arrow follows the road west until you meet him. Pull them off the road. Collect Sealed Folder from Forsaken Courier
complete|Stones of Binding|qid=651|map=Arathi Highlands|mapid=1417|x=52.1|y=50.9|era=1|note=Collect Thundering Key from Stone of Outer Binding: Thundering Key: Stone of Outer Binding
turnin|Hints of a New Plague?|qid=658|npc=Quae|map=Arathi Highlands|mapid=1417|x=60|y=53.9
accept|Hints of a New Plague?|qid=657|npc=Quae|map=Arathi Highlands|mapid=1417|x=60|y=53.9
turnin|Hints of a New Plague?|qid=657|npc=Kinelory|map=Arathi Highlands|mapid=1417|x=60.1|y=53.9
accept|Hints of a New Plague?|qid=660|npc=Kinelory|map=Arathi Highlands|mapid=1417|x=60.1|y=53.9
goto|Kinelory's errand|map=Arathi Highlands|mapid=1417|x=60.1|y=53.8|era=1|radius=30|note=Stay with Kinelory while she sneaks into Go'Shek Farm and back; Horde orcs jump you on the way. Careful: Orcs that drop to low health run away. Kinelory follows them and can pull more mobs, so kill or slow runners fast.
complete|Hints of a New Plague?|qid=660|note=Protect Kinelory
turnin|Hints of a New Plague?|qid=660|npc=Quae|map=Arathi Highlands|mapid=1417|x=60|y=53.9
accept|Hints of a New Plague?|qid=661|npc=Quae|map=Arathi Highlands|mapid=1417|x=60|y=53.9|note=For Phin Odelic in Southshore
complete|Stones of Binding|qid=651|map=Arathi Highlands|mapid=1417|x=66.7|y=29.9|era=1|note=From Quae's camp, a short way north-east to the Stone of East Binding, by the shards' hill north of Go'Shek Farm. The Stone of Inner Binding, where the three keys go, stands west of Refuge Pointe. Careful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East. Collect Cresting Key from Stone of East Binding: Cresting Key: Stone of East Binding
turnin|Northfold Manor|qid=681|npc=Captain Nials|map=Arathi Highlands|mapid=1417|x=45.7|y=47.5|note=West along the road to Refuge Pointe.
turnin|Worth Its Weight in Gold|qid=691|npc=Apprentice Kryten|map=Arathi Highlands|mapid=1417|x=46.1|y=47.7
accept|Wand over Fist|qid=693|npc=Skuerto|map=Arathi Highlands|mapid=1417|x=46.5|y=47|note=Skuerto: Kor'gresh Coldrage's cave, west past the Stone of West Binding
note|Sell and repair|map=Arathi Highlands|mapid=1417|x=45.9|y=47.6
complete|Stones of Binding|qid=651|map=Arathi Highlands|mapid=1417|x=25.6|y=30.2|era=1|note=Collect Burning Key from Stone of West Binding: Burning Key: Stone of West Binding
turnin|Stones of Binding|qid=651|npc=Stone of Inner Binding|map=Arathi Highlands|mapid=1417|x=36.2|y=57.2
accept|Land Ho!|qid=663|npc=Lolo the Lookout|map=Arathi Highlands|mapid=1417|x=31.6|y=82.7|note=A group stop: two level 40 water elementals ambush Professor Phizzlethorpe's escort, and the Daggerspine naga in the reef are 38-40, with Sorceresses among them. Grouping up is encouraged, look for people to do it with. Skip it if you are alone. South along the west coast to the goblins' cove; Lolo keeps watch on the rocks above it.
turnin|Land Ho!|qid=663|npc=Shakes O'Breen|map=Arathi Highlands|mapid=1417|x=32.1|y=81.5
accept|Deep Sea Salvage|qid=662|npc=First Mate Nilzlix|map=Arathi Highlands|mapid=1417|x=32.7|y=81.4
accept|Drowned Sorrows|qid=664|npc=Captain Steelgut|map=Arathi Highlands|mapid=1417|x=33.9|y=80.7
accept|Sunken Treasure|qid=665|npc=Professor Phizzlethorpe|map=Arathi Highlands|mapid=1417|x=33.8|y=80.6
goto|Phizzlethorpe|map=Arathi Highlands|mapid=1417|x=33.9|y=80.6|era=1|radius=30|note=Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming.
complete|Sunken Treasure|qid=665|note=Defend Professor Phizzlethorpe
turnin|Sunken Treasure|qid=665|npc=Doctor Draxlegauge|map=Arathi Highlands|mapid=1417|x=33.7|y=80.5
accept|Sunken Treasure|qid=666|npc=Doctor Draxlegauge|map=Arathi Highlands|mapid=1417|x=33.7|y=80.5
complete|Drowned Sorrows|qid=664|map=Arathi Highlands|mapid=1417|x=25.4|y=85.2|era=1|note=The two wrecks lie in the bay west of the cove. The charts and logs are inside them; the gems lie on the sea floor around them. Daggerspine naga swim the whole bay. Careful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy. Kill 10 Daggerspine Raider: Daggerspine Raider, underwater; Kill 3 Daggerspine Sorceress: Daggerspine Sorceress, underwater
complete|Sunken Treasure|qid=666|map=Arathi Highlands|mapid=1417|x=25|y=86|era=1|note=Collect 10 Elven Gem from Calcified Elven Gem: Elven Gem; underwater
complete|Deep Sea Salvage|qid=662|map=Arathi Highlands|mapid=1417|x=23.5|y=84.9|era=1|note=Collect Maiden's Folly Log: Maiden's Folly Log; underwater; Collect Maiden's Folly Charts: Maiden's Folly Charts; underwater; Collect Spirit of Silverpine Log: Spirit of Silverpine Log; underwater; Collect Spirit of Silverpine Charts: Spirit of Silverpine Charts; underwater
turnin|Deep Sea Salvage|qid=662|npc=First Mate Nilzlix|map=Arathi Highlands|mapid=1417|x=32.7|y=81.4
turnin|Drowned Sorrows|qid=664|npc=Captain Steelgut|map=Arathi Highlands|mapid=1417|x=33.9|y=80.7
turnin|Sunken Treasure|qid=666|npc=Doctor Draxlegauge|map=Arathi Highlands|mapid=1417|x=33.7|y=80.5
accept|Sunken Treasure|qid=668|npc=Doctor Draxlegauge|map=Arathi Highlands|mapid=1417|x=33.7|y=80.5
turnin|Sunken Treasure|qid=668|npc=Shakes O'Breen|map=Arathi Highlands|mapid=1417|x=32.1|y=81.5
accept|Sunken Treasure|qid=669|npc=Shakes O'Breen|map=Arathi Highlands|mapid=1417|x=32.1|y=81.5|note=For Fleet Master Seahorn in Booty Bay: keep it
complete|Wand over Fist|qid=693|map=Arathi Highlands|mapid=1417|x=54.8|y=81.9|era=1|note=South-east through the hills: Kor'gresh Coldrage, an ogre mage, holds the cave at the southern end of the Witherbark valley. Careful: Kor'gresh Coldrage is level 39, a caster, one or two over you here: clear the cave mouth first, then pull him alone at full health. Collect Trelane's Wand of Invocation from Kor'gresh Coldrage: Trelane's Wand of Invocation; below ground
accept|MacKreel's Moonshine|qid=647|npc=Foggy MacKreel|map=Arathi Highlands|mapid=1417|x=43.2|y=92.6|note=South-west from Kor'gresh Coldrage's cave to the Thandol Span: Foggy MacKreel stands on a broken section of the bridge; jump down to him from its north end. MacKreel's Moonshine must reach Brewmeister Bilger in Southshore within 15 minutes: go straight back to Refuge Pointe and fly to Southshore.
turnin|Wand over Fist|qid=693|npc=Skuerto|map=Arathi Highlands|mapid=1417|x=46.5|y=47
goto|Refuge Pointe flight master|map=Arathi Highlands|mapid=1417|x=45.8|y=46.1|era=1|radius=30
fly|Southshore
turnin|MacKreel's Moonshine|qid=647|npc=Brewmeister Bilger|map=Hillsbrad Foothills|mapid=1424|x=52.1|y=58.7|note=Off the flight, straight to the Southshore inn. Then Magistrate Henry Maleb and Loremaster Dibbs, in the town hall, take the Syndicate camp's quests and send you north to Strahnbrad. Brewmeister Bilger, below ground
turnin|Syndicate Assassins|qid=505|npc=Magistrate Henry Maleb|map=Hillsbrad Foothills|mapid=1424|x=48.1|y=59.1|note=Magistrate Henry Maleb, inside
turnin|Foreboding Plans|qid=510|npc=Magistrate Henry Maleb|map=Hillsbrad Foothills|mapid=1424|x=48.1|y=59.1
accept|Noble Deaths|qid=512|npc=Magistrate Henry Maleb|map=Hillsbrad Foothills|mapid=1424|x=48.1|y=59.1|note=Magistrate Henry Maleb: the signet rings are in Strahnbrad
turnin|Encrypted Letter|qid=511|npc=Loremaster Dibbs|map=Hillsbrad Foothills|mapid=1424|x=50.4|y=57.1
accept|Letter to Stormpike|qid=514|npc=Loremaster Dibbs|map=Hillsbrad Foothills|mapid=1424|x=50.4|y=57.1|note=For Prospector Stormpike in Ironforge, at the end of this guide
goto|Gavin's Naze|map=Alterac Mountains|mapid=1416|x=45|y=77.2|era=1|radius=30
complete|Costly Menace|qid=564|map=Alterac Mountains|mapid=1416|x=44.2|y=76.7|era=1|note=Follow the road north out of Southshore into the mountains. Mountain lions roam the slopes; the Syndicate in Strahnbrad wear the signet rings. Kill 10 Hulking Mountain Lion; Kill 8 Mountain Lion
complete|Preserving Knowledge|qid=540|map=Alterac Mountains|mapid=1416|x=44.9|y=60.2|era=1|note=The tomes lie in the ruined keep west of Strahnbrad; Argus Shadow Mages hold the ruins. Careful: Crushridge Warmongers call nearby allies within 15 yd once they fall below half health. The Crushridge Maulers, Mages, Enforcers and Warmongers (36-39) are elite; the Crushridge Ogres and Brutes (34-35) are not and carry the tomes too: pull one at a time, or group up. Collect 5 Recovered Tome from Crushridge Ogre: Recovered Tome: Crushridge ogres; Collect Worn Leather Book from Weathered Bookcase: Worn Leather Book: the Weathered Bookcase, beside Muckrake (40, elite): get it with a group, or abandon Preserving Knowledge; inside
complete|The Perenolde Tiara|qid=543|map=Alterac Mountains|mapid=1416|x=35.6|y=54.4|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Grel'borg the Miser is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone: the route has you grind the XP back. Grel'borg the Miser walks from the arrow north-east through the ruins to about 40,47 and back: if he isn't at the arrow, follow his path. Collect Perenolde Tiara from Grel'borg the Miser
complete|Noble Deaths|qid=512|map=Alterac Mountains|mapid=1416|x=61.9|y=43.9|era=1|note=Careful: Syndicate Spies and Assassins can be stealthed. Assassins also poison you. Careful: Baron Vardus (40) turns up in one spot at a time: the cellar of Strahnbrad's inn, or one of the Syndicate tent camps north of the village. Leave him be. Collect 7 Alterac Signet Ring from Syndicate Spy
complete|Crushridge Bounty|qid=500|map=Alterac Mountains|mapid=1416|x=55.5|y=40.6|era=1|note=The Crushridge ogres hold the hills north of Strahnbrad. Careful: Nagaz (40) stands far to the north-west by a worn wooden chest, with Syndicate guards: stay with the ogres. The Crushridge Maulers, Mages, Enforcers and Warmongers (36-39) are elite; the Crushridge Ogres and Brutes (34-35) are not and drop the knucklebones too: pull one at a time, or group up. Collect 9 Dirty Knucklebones from Crushridge Ogre
goto|Dalaran|map=Silverpine Forest|mapid=1421|x=68.6|y=45.2|era=1|radius=30
turnin|An Alarming Request|qid=92432|npc=Image of Archmage Modera|map=Silverpine Forest|mapid=1421|x=68.6|y=45.2|era=1|note=South-west to the Kirin Tor camp on the lake shore west of Dalaran, just over the border into Silverpine Forest: the Image of Archmage Modera stands there. Archmage Ansirem stands south-east of it, by the dome.
turnin|Magical Analysis|qid=602|npc=Archmage Ansirem Runeweaver|map=Alterac Mountains|mapid=1416|x=14.2|y=59.7
accept|Ansirem's Key|qid=603|npc=Archmage Ansirem Runeweaver|map=Alterac Mountains|mapid=1416|x=14.2|y=59.7|note=For Catelyn the Blade in Booty Bay: keep it
accept|Starving Arcane|qid=92457|npc=Image of Archmage Modera|map=Silverpine Forest|mapid=1421|x=68.6|y=45.2|era=1|note=For your City of Dalaran run, next: the Image of Archmage Modera wants the arcane remnants in the city thinned out and a mote from the heart of the disruption. Heart of Disruption brings the Dalaran Sewer Key, which opens the grate.
accept|Heart of Disruption|qid=92458|npc=Image of Archmage Modera|map=Silverpine Forest|mapid=1421|x=68.6|y=45.2|era=1
goto|City of Dalaran|map=Alterac Mountains|mapid=1416|x=8.8|y=59.5|radius=30|note=The City of Dalaran is a dungeon for a group of five at about level 28 to 33: at your level it goes quickly. Its way in is the sewer grate in the city's western wall, by the lake, 30 yards from Modera's camp. Inside: the Seeking Remnants, Saturated Remnants and Mana Echoes are Modera's Starving Arcane; the Arcane Mote for Heart of Disruption drops inside too.
complete|Starving Arcane|qid=92457|map=Alterac Mountains|mapid=1416|x=8.8|y=59.5|note=Seeking Remnant; Saturated Remnant; Mana Echo: Starving Arcane: the remnants and echoes, inside
complete|Heart of Disruption|qid=92458|map=Alterac Mountains|mapid=1416|x=8.8|y=59.5|note=Arcane Mote: Heart of Disruption: the Arcane Mote, inside
turnin|Starving Arcane|qid=92457|npc=Image of Archmage Modera|map=Silverpine Forest|mapid=1421|x=68.6|y=45.2|era=1|note=Back out of the grate to Modera's camp on the lake shore.
turnin|Heart of Disruption|qid=92458|npc=Image of Archmage Modera|map=Silverpine Forest|mapid=1421|x=68.6|y=45.2|era=1
goto|Southshore|map=Hillsbrad Foothills|mapid=1424|x=48.1|y=59.1|era=1|radius=30
turnin|Noble Deaths|qid=512|npc=Magistrate Henry Maleb|map=Hillsbrad Foothills|mapid=1424|x=48.1|y=59.1|note=Magistrate Henry Maleb, inside
turnin|Crushridge Bounty|qid=500|npc=Marshal Redpath|map=Hillsbrad Foothills|mapid=1424|x=49.3|y=58.8
turnin|Hints of a New Plague?|qid=661|npc=Phin Odelic|map=Hillsbrad Foothills|mapid=1424|x=50.2|y=58.9
turnin|Preserving Knowledge|qid=540|npc=Loremaster Dibbs|map=Hillsbrad Foothills|mapid=1424|x=50.4|y=57.1
accept|Return to Milton|qid=542|npc=Loremaster Dibbs|map=Hillsbrad Foothills|mapid=1424|x=50.4|y=57.1|note=For Milton Sheaf in Stormwind: keep it
turnin|Costly Menace|qid=564|npc=Darren Malvew|map=Hillsbrad Foothills|mapid=1424|x=52.3|y=56
turnin|Bartolo's Yeti Fur Cloak|qid=565|npc=Bartolo Ginsetti|map=Hillsbrad Foothills|mapid=1424|x=49.3|y=55.5|note=Bartolo Ginsetti stands between the flight master and the inn; Micha Yance beside him sells Fine Thread if you have none.
fly|Ironforge|note=Darla Harris, Southshore
turnin|Letter to Stormpike|qid=514|npc=Prospector Stormpike|map=Ironforge|mapid=1455|x=74.6|y=11.9|note=Prospector Stormpike, Hall of Explorers
accept|Ironband Wants You!|qid=707|npc=Prospector Stormpike|map=Ironforge|mapid=1455|x=74.5|y=11.8|note=Prospector Stormpike: for Prospector Ironband in Loch Modan, next
train|Train at your class trainer|map=Ironforge|mapid=1455|x=52.3|y=15.3|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Thelsamar
goto|Thelsamar|map=Loch Modan|mapid=1432|x=37.1|y=49.4|era=1|radius=30|note=From Ironforge take the tunnel east through Dun Morogh into Loch Modan and follow the road to Thelsamar.
note|Get the flight path at Thelsamar|npc=Thorgrum Borrelson|map=Loch Modan|mapid=1432|x=34|y=51.2|note=Leave the Riverglades for about level 41: its Western Front has elite patrols. After Stranglethorn, the Riverglades guide takes you from Ironforge to Lakeshire, then through Blackrock Pass.
home|Stoutlager Inn|npc=Innkeeper Hearthstove|map=Loch Modan|mapid=1432|x=35.4|y=48.5
accept|Badlands Reagent Run|qid=2500|npc=Ghak Healtouch|map=Loch Modan|mapid=1432|x=37|y=49.3|note=Ghak Healtouch, below ground
turnin|Ironband Wants You!|qid=707|npc=Prospector Ironband|map=Loch Modan|mapid=1432|x=65.8|y=65.6|note=South-east along the loch to the dig site.
accept|Find Agmond|qid=738|npc=Prospector Ironband|map=Loch Modan|mapid=1432|x=65.8|y=65.6
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_30_40_06_BADLANDS|title=Badlands|bracket=30-40|faction=Alliance|levels=37-38|zone=Badlands|confidence=external|source=polestar|next=AP_ALLIANCE_30_40_06B_DESOLACE
goto|Into Badlands|map=Badlands|mapid=1418|x=49.4|y=8|era=1|radius=30
accept|Safety Checks|qid=97617|npc=Dorgaron|map=Badlands|mapid=1418|x=54.5|y=12.9|note=Dorgaron of the Explorers' League camps at the foot of the pass. His artifacts drop from the Shadowforge diggers at Hammertoe's Digsite and the Stonevault Bonesnappers at Agmond's End, and the helmet lies in the Shadowforge camp. Dorgaron: keep it, the Pristine Mattock waits for the 40-50 Badlands visit
goto|Hammertoe's Digsite|map=Badlands|mapid=1418|x=53.4|y=43.4|era=1|radius=30
accept|A Dwarf and His Tools|qid=719|npc=Prospector Ryedol|map=Badlands|mapid=1418|x=53.5|y=43.3|note=Head back west to the road and follow it south out of Loch Modan through the pass into the Badlands. Prospector Ryedol and Sigrun Ironhew camp side by side at the dig.
accept|Mirages|qid=718|npc=Sigrun Ironhew|map=Badlands|mapid=1418|x=53.6|y=43.3
accept|A Sign of Hope|qid=720|npc=Crumpled Map|map=Badlands|mapid=1418|x=53.2|y=34.1|why=Starts at an object: Crumpled Map|note=The Shadowforge dwarves camp just north of the digsite; the crumpled map and Dorgaron's mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and Dorgaron's artifacts. Crag Coyotes roam the slopes around it. Careful: Shadowforge Ruffians (36-37, elite) walk among them, most on the slopes between the pass and the camp: pull the Tunnelers and Darkweavers away from them.
complete|Badlands Reagent Run|qid=2500|map=Badlands|mapid=1418|x=50.2|y=35.2|era=1|note=Collect 10 Crag Coyote Fang from Crag Coyote; Collect 5 Buzzard Gizzard from Wayward Buzzard: Buzzard Gizzard: the Starving Buzzards (35-37) circling the hills north of the digsite drop it most often; leave the Giant Buzzards (39-41) of the far west
complete|A Dwarf and His Tools|qid=719|map=Badlands|mapid=1418|x=51.5|y=34.3|era=1|note=Collect Ryedol's Lucky Pick from Shadowforge Darkweaver
complete|Safety Checks|qid=97617|map=Badlands|mapid=1418|x=53.1|y=34.5|era=1|note=Collect Explorers' League Mining Helmet from Campfire: Explorers' League Mining Helmet, in the Shadowforge camp
complete|Mirages|qid=718|map=Badlands|mapid=1418|x=66|y=22|era=1|note=Head north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres. Collect Supply Crate from Excavation Supply Crate
note|Ryedol's next errand goes into Uldaman: skip it.
turnin|Mirages|qid=718|npc=Sigrun Ironhew|map=Badlands|mapid=1418|x=53.6|y=43.3
accept|Scrounging|qid=733|npc=Sigrun Ironhew|map=Badlands|mapid=1418|x=53.6|y=43.3
turnin|A Sign of Hope|qid=720|npc=Prospector Ryedol|map=Badlands|mapid=1418|x=53.5|y=43.3
turnin|A Dwarf and His Tools|qid=719|npc=Prospector Ryedol|map=Badlands|mapid=1418|x=53.5|y=43.3
turnin|Martek the Exiled|qid=1106|npc=Martek the Exiled|map=Badlands|mapid=1418|x=42.4|y=52.7|note=Martek the Exiled and Rigglefuzz camp together in the Valley of Fangs, in the middle of the Badlands.
accept|Indurium|qid=1108|npc=Martek the Exiled|map=Badlands|mapid=1418|x=42.4|y=52.7
accept|Barbecued Buzzard Wings|qid=703|npc=Rigglefuzz|map=Badlands|mapid=1418|x=42.4|y=52.6
accept|Pearl Diving|qid=705|npc=Rigglefuzz|map=Badlands|mapid=1418|x=42.4|y=52.6|note=The clams lie on Stranglethorn's north-west coast, in the next guide: keep it
turnin|Find Agmond|qid=738|npc=Battered Dwarven Skeleton|map=Badlands|mapid=1418|x=50.8|y=62.3|note=The battered skeleton lies just east of the ogres, at the edge of the Stonevault trogg camp; the Bonesnappers and Shamans around it drop the flakes. Theldurin sits by the ruined camp further south.
complete|Barbecued Buzzard Wings|qid=703|map=Badlands|mapid=1418|x=49.5|y=63.8|era=1|note=Buzzards circle the plain to the east. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them. The battered skeleton lies at the edge of the Stonevault trogg camp; Murdaloc, Agmond's killer, walks among the Bonesnappers. Careful: the Stonevault Bonesnappers are 39-40 and the Shamans 40-41, a level or two over you here: pull them from the camp's edge, one at a time. Careful: Dustbelcher Lords are level 44-45. They use Battle Shout and Demoralizing Shout, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of Kargath. Collect 4 Buzzard Wing from Buzzard
complete|Badlands Reagent Run|qid=2500|map=Badlands|mapid=1418|x=54.7|y=62.4|era=1|note=Collect 5 Buzzard Gizzard from Wayward Buzzard: Buzzard Gizzard, if you still need one: the Buzzards east of Agmond's End drop it only rarely
accept|Murdaloc|qid=739|npc=Battered Dwarven Skeleton|map=Badlands|mapid=1418|x=50.9|y=62.6|why=Starts at an object: Battered Dwarven Skeleton
note|Murdaloc himself (42) walks among the Bonesnappers: leave him for the later Badlands guide at 43, and kill the Bonesnappers for this quest now.
complete|Indurium|qid=1108|map=Badlands|mapid=1418|x=50.9|y=64.4|era=1|note=Collect 10 Indurium Flake from Stonevault Bonesnapper
complete|Murdaloc|qid=739|map=Badlands|mapid=1418|x=50.9|y=64.4|era=1|note=Kill 12 Stonevault Bonesnapper
complete|Safety Checks|qid=97617|map=Badlands|mapid=1418|x=50.9|y=64.4|era=1|note=Collect 8 Unstudied Artifact from Shadowforge Darkweaver: Unstudied Artifact, from the Shadowforge diggers and the Bonesnappers
accept|Solution to Doom|qid=709|npc=Theldurin the Lost|map=Badlands|mapid=1418|x=51.1|y=76.6|note=Theldurin sits by the ruined camp south of the trogg camp. His tablet lies just inside Uldaman's cave mouth, beside level 38 elites: a quest for a group.
accept|Study of the Elements: Rock|qid=710|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=26.1|y=45.8|note=Head west into the Dustbowl; Lotwil Veriatus works by his machines in the middle of it.
complete|Study of the Elements: Rock|qid=710|map=Badlands|mapid=1418|x=23.5|y=45.5|era=1|note=The Lesser Rock Elementals wander the Dustbowl west of Lotwil Veriatus; every rock elemental can drop Ghak Healtouch's Rock Elemental Shards. The Dustbelcher Ogres (38-39) on the Dustbowl's west side drop Sigrun Ironhew's scrap. Careful: a Malevolent Mirage, a level 42 elite, drifts about the Dustbowl: give it a wide berth. Careful: the Lesser Rock Elementals are 37-39 and hit hard: fight them one at a time. Collect 10 Small Stone Shard from Lesser Rock Elemental
complete|Badlands Reagent Run|qid=2500|map=Badlands|mapid=1418|x=23.5|y=45.5|era=1|note=Collect 5 Rock Elemental Shard from Lesser Rock Elemental
complete|Scrounging|qid=733|map=Badlands|mapid=1418|x=29.5|y=59.3|era=1|note=Collect 7 Scrap Metal from Dustbelcher Brute: Scrap Metal, from the Dustbelcher Ogres
turnin|Study of the Elements: Rock|qid=710|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=25.9|y=46
accept|Study of the Elements: Rock|qid=711|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=25.9|y=46
complete|Solution to Doom|qid=709|map=Badlands|mapid=1418|x=39.2|y=19.1|era=1|note=Head north to Uldaman's entrance, in the north of the Badlands: the chest lies just inside the cave mouth. Magregan Deepshadow and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together. Collect Tablet of Ryun'eh from Ancient Chest: Tablet of Ryun'eh; below ground
turnin|Indurium|qid=1108|npc=Martek the Exiled|map=Badlands|mapid=1418|x=42.1|y=52.6|note=Martek the Exiled and Rigglefuzz camp in the Valley of Fangs, on the road between Uldaman and Agmond's End.
accept|News for Fizzle|qid=1137|npc=Martek the Exiled|map=Badlands|mapid=1418|x=42.1|y=52.6|note=For Fizzle Brassbolts at the Mirage Raceway: the Tanaris guide passes him at 45, keep it
turnin|Barbecued Buzzard Wings|qid=703|npc=Rigglefuzz|map=Badlands|mapid=1418|x=42.2|y=52.9
turnin|Scrounging|qid=733|npc=Sigrun Ironhew|map=Badlands|mapid=1418|x=53.6|y=43.3|note=East from the Valley of Fangs to Hammertoe's Digsite: Sigrun Ironhew takes the scrap metal.
turnin|Solution to Doom|qid=709|npc=Theldurin the Lost|map=Badlands|mapid=1418|x=51.1|y=76.6|note=Head south to Agmond's End.
accept|To Ironforge for Yagyin's Digest|qid=727|npc=Theldurin the Lost|map=Badlands|mapid=1418|x=51.1|y=76.6|note=for Gerrig Bonegrip in Ironforge: keep it
complete|Study of the Elements: Rock|qid=711|map=Badlands|mapid=1418|x=46.1|y=77.6|era=1|note=The Rock Elementals roam south-east of Lotwil Veriatus; Giant Buzzards and Elder Crag Coyotes share the plain to their west. Careful: a Malevolent Mirage, a level 42 elite, drifts about the Dustbowl: give it a wide berth. Collect 3 Large Stone Slab from Rock Elemental
turnin|Study of the Elements: Rock|qid=711|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=25.9|y=46
goto|Stoutlager Inn|map=Loch Modan|mapid=1432|x=35.5|y=48.4|era=1|radius=30
turnin|Badlands Reagent Run|qid=2500|npc=Ghak Healtouch|map=Loch Modan|mapid=1432|x=37|y=49.3|note=Ghak Healtouch, in the inn; below ground
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_30_40_06B_DESOLACE|title=Desolace|bracket=30-40|faction=Alliance|levels=38-39|zone=Desolace|confidence=external|source=polestar|next=AP_ALLIANCE_40_50_01_STRANGLETHORN_VALE
fly|Menethil Harbor
goto|Boat to Theramore|map=Wetlands|mapid=1437|x=5.1|y=63.6|era=1|radius=30
goto|Theramore flight master|map=Dustwallow Marsh|mapid=1445|x=67.5|y=51.3|era=1|radius=30|note=Off the boat, walk up the pier to Baldruc, the flight master by the gate of Foothold Citadel.
fly|Nijel's Point
home|Nijel's Point|npc=Innkeeper Lyshaerya|map=Desolace|mapid=1443|x=66.2|y=6.7
turnin|Brother Anton|qid=6141|npc=Brother Anton|map=Desolace|mapid=1443|x=66.5|y=7.8
accept|Down the Scarlet Path|qid=261|npc=Brother Anton|map=Desolace|mapid=1443|x=66.5|y=7.8
accept|Reagents for Reclaimers Inc.|qid=1466|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
accept|The Karnitol Shipwreck|qid=1454|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7|note=Kreldig Ungor, if the first Desolace visit didn't take it: the wreck lies below Azore Aldamort's tower
accept|Carved Centaur Totems|qid=93224|npc=Captain Pentigast|map=Desolace|mapid=1443|x=66.6|y=10.9|note=Captain Pentigast, if the first Desolace visit didn't give it
accept|Bone Collector|qid=5501|npc=Bibbly F'utzbuckle|map=Desolace|mapid=1443|x=62.2|y=38.9|note=Follow the road south to Kormek's Hut. Bibbly F'utzbuckle, if the first Desolace visit didn't give it
complete|Bone Collector|qid=5501|map=Desolace|mapid=1443|x=53.8|y=58|era=1|note=Hornizz Brimbuzzle stands at the edge of the Kodo Graveyard, south-west of Kormek's Hut; Kodo Bones lie among the skeletons. Careful: Rexxar (62, elite), the Horde's champion, walks the road past the graveyard with his bear Misha and attacks Alliance players: when he comes by, step well away from the road and let him pass. Collect 10 Kodo Bone from Kodo Bones
accept|Ghost-o-plasm Round Up|qid=6134|npc=Hornizz Brimbuzzle|map=Desolace|mapid=1443|x=47.7|y=61.8|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Ghost-o-plasm Round Up's magnets draw the Magrami Spectres a few yards from the Magram Necrokhans and Corpsefeeders (45, elite) in the Valley of Bones. Skip it if you are alone.
complete|My Little Friends|qid=93176|map=Desolace|mapid=1443|x=48.1|y=57.1|era=1|note=A Flesh Picker crawls about the Kodo Graveyard: open Amaryllis Webb's Entomology Starter Kit and use its Bug Catching Net on one. Don't kill it. Use Bug Catching Net: Bug Catching Net, on a Flesh Picker: the Flesh Picker Specimen
complete|Carved Centaur Totems|qid=93224|map=Desolace|mapid=1443|x=39.7|y=61.4|era=1|note=The Maraudine centaurs hold the Valley of Spears west of the graveyard; every kind drops the totems. Collect 5 Carved Centaur Totem from Maraudine Wrangler
accept|Get Me Out of Here!|qid=6132|npc=Melizza Brimbuzzle|map=Desolace|mapid=1443|x=33.9|y=53.5|era=1|note=Melizza Brimbuzzle is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard. Careful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help.
complete|Get Me Out of Here!|qid=6132|map=Desolace|mapid=1443|x=40.1|y=61.6|era=1|note=Melizza Brimbuzzle escorted to safety: escort Melizza Brimbuzzle back toward the graveyard
complete|Reagents for Reclaimers Inc.|qid=1466|map=Desolace|mapid=1443|x=50.5|y=74.3|era=1|note=The demons gather at the Mannoroc Coven in southern Desolace. Nether Maidens (37-38) hold its north-west side and drop the wings; Doomwarder Captains (38) stand at the south end and drop the blood. Careful: Nether Sorceresses (39-40) stand beside the Doomwarder Captains, and Lord Azrethoc, a level 40 elite, walks the coven's middle: pull the captains away from them. Most of the mobs here walk patrol routes, so you can easily pull extra mobs. Collect 10 Nether Wing from Nether Maiden: Nether Wing, from the Nether Maidens; Collect 10 Doomwarder Blood from Doomwarder Captain: Doomwarder Blood, from the Doomwarder Captains
complete|Down the Scarlet Path|qid=261|map=Desolace|mapid=1443|x=61.1|y=90.9|era=1|note=Undead Ravagers roam the bone fields south of the Magram village, east of the Coven: the arrow leads to their western edge. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields further east, with Magram Necromancers (42): pull the Ravagers to you, away from them. Kill 30 Undead Ravager
complete|Ghost-o-plasm Round Up|qid=6134|map=Desolace|mapid=1443|x=64.4|y=91.7|era=1|note=Use the Crate of Ghost Magnets at its arrow, on the fields' eastern side, to draw the Magrami Spectres; the Necrokhans and Corpsefeeders (45, elite) walk close by: keep the group together. Use Crate of Ghost Magnets; Collect 8 Ghost-o-plasm from Magrami Spectre
complete|Reagents for Reclaimers Inc.|qid=1466|map=Desolace|mapid=1443|x=52.2|y=68.1|era=1|note=Back at the coven on the way west: the Mana Eaters (37-38) on its north edge and the Mage Hunters (38-39) further in drop the brains. Lord Azrethoc (40, elite) walks among the Mage Hunters: pull them out to you. Collect 10 Felhound Brain from Mana Eater
turnin|Get Me Out of Here!|qid=6132|npc=Hornizz Brimbuzzle|map=Desolace|mapid=1443|x=47.7|y=61.8
turnin|Ghost-o-plasm Round Up|qid=6134|npc=Hornizz Brimbuzzle|map=Desolace|mapid=1443|x=47.7|y=61.8
turnin|Sceptre of Light|qid=5741|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1|note=Azore Aldamort's tower stands on the hill at the ruins of Ethel Rethor, west across the north of Desolace. Azore Aldamort, if the first Desolace visit didn't take the sceptre back to him
turnin|The Visiting Mage|qid=93464|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1|note=Follow the road west across the north of Desolace to the ruins of Ethel Rethor. Azore Aldamort's tower stands on the hill there, on the way to the wreck. Azore Aldamort: The Visiting Mage, from Magtoor in the Swamp of Sorrows
accept|Book of the Ancients|qid=6027|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1|note=Azore Aldamort, if the first Desolace visit didn't give it
turnin|The Karnitol Shipwreck|qid=1454|npc=Karnitol's Chest|map=Desolace|mapid=1443|x=36.1|y=30.4|note=The wrecked ship's chest lies just south-west of Azore Aldamort's tower.
accept|The Karnitol Shipwreck|qid=1455|npc=Karnitol's Chest|map=Desolace|mapid=1443|x=36.1|y=30.4|why=Starts at an object: Karnitol's Chest
accept|Claim Rackmore's Treasure!|qid=6161|npc=Rackmore's Log|map=Desolace|mapid=1443|x=36.1|y=30.3|why=Starts at an object: Rackmore's Log|note=Rackmore's Log lies beside Karnitol's Chest, if you didn't take it on your first Desolace visit. His silver key drops from the Drysnap crabs around the wreck; the golden one comes from the Slitherblade naga on the north-west coast, next. Rackmore's Log, if the first Desolace visit didn't take it
complete|Claim Rackmore's Treasure!|qid=6161|map=Desolace|mapid=1443|x=34.7|y=33.5|era=1|note=Collect Rackmore's Silver Key from Drysnap Crawler: Underwater
complete|The Karnitol Shipwreck|qid=1456|map=Desolace|mapid=1443|x=33.2|y=10.5|era=1|note=The Slitherblade naga hold the north-west coast north of Azore Aldamort's tower, on the shore and out in the water. Karnitol's satchel drops now and then from their Tidehunters and Sea Witches, most of them underwater (Water Breathing helps): take it if it comes, it is optional. Any naga can drop Rackmore's golden key. Swim out to Ranazjar Isle off the far northern tip and use the Gem of the Serpent on the Serpent Statue: Lord Kragaru (38) rises; kill him for the Book of the Ancients. Collect Karnitol's Satchel from Slitherblade Tidehunter: Underwater
complete|Claim Rackmore's Treasure!|qid=6161|map=Desolace|mapid=1443|x=27.9|y=7.7|era=1|note=Collect Rackmore's Golden Key from Accursed Slitherblade: Rackmore's Golden Key, from the Slitherblade naga
complete|Book of the Ancients|qid=6027|map=Desolace|mapid=1443|x=28.2|y=6.7|era=1|note=Use Gem of the Serpent: Gem of the Serpent, on the Serpent Statue; Collect Book of the Ancients from Lord Kragaru
turnin|Claim Rackmore's Treasure!|qid=6161|npc=Rackmore's Chest|map=Desolace|mapid=1443|x=29.9|y=8.7|note=Rackmore's chest lies just south-east of the Serpent Statue.
turnin|Book of the Ancients|qid=6027|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1
turnin|Bone Collector|qid=5501|npc=Bibbly F'utzbuckle|map=Desolace|mapid=1443|x=62.2|y=38.9
turnin|Carved Centaur Totems|qid=93224|npc=Captain Pentigast|map=Desolace|mapid=1443|x=66.6|y=10.9|note=Follow the road north to Nijel's Point: Captain Pentigast stands at its south end, Kreldig Ungor in the middle, Brother Anton to the north.
turnin|Reagents for Reclaimers Inc.|qid=1466|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
turnin|The Karnitol Shipwreck|qid=1455|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
turnin|The Karnitol Shipwreck|qid=1456|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7
accept|The Karnitol Shipwreck|qid=1457|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7|note=for Roetten Stonehammer in Ironforge: keep it
accept|Reagents for Reclaimers Inc.|qid=1467|npc=Kreldig Ungor|map=Desolace|mapid=1443|x=66.1|y=9.7|note=for Roetten Stonehammer in Ironforge: keep it
turnin|Down the Scarlet Path|qid=261|npc=Brother Anton|map=Desolace|mapid=1443|x=66.5|y=7.8
accept|Down the Scarlet Path|qid=1052|npc=Brother Anton|map=Desolace|mapid=1443|x=66.5|y=7.8|note=for Raleigh the Devout in Southshore: keep it
fly|Theramore|note=The next guide starts in Theramore.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_40_50_01_STRANGLETHORN_VALE|title=Dustwallow Marsh, Stranglethorn Vale & Swamp of Sorrows|bracket=30-40|faction=Alliance|levels=39-41|zone=Stranglethorn Vale|confidence=external|source=polestar|next=AP_ALLIANCE_40_50_01B_RIVERGLADES
home|Theramore Isle|npc=Innkeeper Janene|map=Dustwallow Marsh|mapid=1445|x=66.5|y=45.3|note=Morgan Stern stands near the inn; Helenia Olden, a trade supplier a few steps south, sells the spices Jarl wants.
turnin|Morgan Stern|qid=1260|npc=Morgan Stern|map=Dustwallow Marsh|mapid=1445|x=66.2|y=45.4|note=Morgan Stern, inside
accept|Mudrock Soup and Bugs|qid=1204|npc=Morgan Stern|map=Dustwallow Marsh|mapid=1445|x=66.2|y=45.4
accept|The Missing Diplomat|qid=1265|npc=Commander Samaul|map=Dustwallow Marsh|mapid=1445|x=67.9|y=48.5|note=Commander Samaul, on the top floor of Foothold Citadel
accept|Sword in the Slime|qid=98233|npc=Guard Jameson|map=Dustwallow Marsh|mapid=1445|x=65.5|y=45.5|note=Guard Jameson: Sword in the Slime, from the oozes on the way back east
note|Buy 3 Soothing Spices from Helenia Olden|map=Dustwallow Marsh|mapid=1445|x=66.3|y=51.5|note=Soothing Spices, for "Swamp Eye" Jarl
complete|The Missing Diplomat|qid=1265|map=Dustwallow Marsh|mapid=1445|x=59.9|y=40.9|era=1|note=Follow the road north-west out of Theramore to the watchtower at Sentry Point. Mudrock Burrowers roam the marsh around it. If The Missing Diplomat isn't done yet: Archmage Tervosh waits at the foot of the tower once you have looked around. Hand the quest in to him there, not in Theramore, and take his next errand on the spot. Sentry Point explored
turnin|The Missing Diplomat|qid=1265|npc=Archmage Tervosh|map=Dustwallow Marsh|mapid=1445|x=59.7|y=41.2|era=1|note=Archmage Tervosh, at the tower
accept|The Missing Diplomat|qid=1266|npc=Archmage Tervosh|map=Dustwallow Marsh|mapid=1445|x=59.7|y=41.2|era=1
complete|Mudrock Soup and Bugs|qid=1204|map=Dustwallow Marsh|mapid=1445|x=59.2|y=42.4|era=1|note=Collect 8 Forked Mudrock Tongue from Mudrock Burrower
accept|The Orc Report|qid=1219|npc=Loose Dirt|map=Dustwallow Marsh|mapid=1445|x=55.4|y=25.9|why=Starts at an object: Loose Dirt|note=Take the road north to the ruined manor; Jarl lives in the shack beside it and the loose dirt is at the corner of the house. Jarl wants three Soothing Spices: if you passed Helenia Olden, buy them from her in Theramore first.
accept|Soothing Spices|qid=1218|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
note|Buy 3 Soothing Spices from Helenia Olden|map=Dustwallow Marsh|mapid=1445|x=66.3|y=51.5|note=Soothing Spices: Helenia Olden in Theramore, if you left without them
turnin|Soothing Spices|qid=1218|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2|note=with the spices from Theramore
accept|Jarl Needs Eyes|qid=1206|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
accept|Stinky's Escape|qid=1222|npc="Stinky" Ignatz|map=Dustwallow Marsh|mapid=1445|x=46.8|y=17.5|note=Stinky waits west of the manor, in the marsh below North Point Tower. Lead him to his Bogbean leaves and keep the swamp creatures off him.
complete|Stinky's Escape|qid=1222|map=Dustwallow Marsh|mapid=1445|x=48.9|y=24.6|era=1|note=Help Stinky find Bogbean Leaves
turnin|The Missing Diplomat|qid=1266|npc=Private Hendel|map=Dustwallow Marsh|mapid=1445|x=45.2|y=24.6|note=Private Hendel holds the tower with a few deserters. He turns on you: beat him until he yields. Careful: Hendel has two guards who join the fight when he turns hostile. The guards flee once he surrenders. Archmage Tervosh and Lady Jaina Proudmoore wait beside the tower: once he yields, hand in to both on the spot.
accept|The Missing Diplomat|qid=1324|npc=Private Hendel|map=Dustwallow Marsh|mapid=1445|x=45.2|y=24.6
complete|The Missing Diplomat|qid=1324|note=Private Hendel
turnin|The Missing Diplomat|qid=1324|npc=Archmage Tervosh|map=Dustwallow Marsh|mapid=1445|x=45.2|y=24.4|era=1
turnin|The Missing Diplomat|qid=1267|npc=Lady Jaina Proudmoore|map=Dustwallow Marsh|mapid=1445|x=45.2|y=24.3|era=1
complete|Jarl Needs Eyes|qid=1206|map=Dustwallow Marsh|mapid=1445|x=35.1|y=24.3|era=1|note=The Darkmist spiders nest around the cavern in the north-west of the marsh; every spider drops eyes. Careful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them. Collect 40 Unpopped Darkmist Eye from Darkmist Spider
accept|Hungry!|qid=1177|npc=Mudcrush Durtfeet|map=Dustwallow Marsh|mapid=1445|x=35.1|y=38.2|note=Head south to the giant's hut in the middle of the marsh.
accept|Lieutenant Paval Reethe|qid=1252|npc=Theramore Guard Badge|map=Dustwallow Marsh|mapid=1445|x=29.8|y=48.2|era=1|why=Starts at an object: Theramore Guard Badge|note=The burned inn stands on the road west, toward the Barrens; the guard's badge lies in the ashes.
complete|Sword in the Slime|qid=98233|map=Dustwallow Marsh|mapid=1445|x=49.3|y=55.7|era=1|note=On the way back east, the Corrosive Swamp Oozes (38-40) creep through the marsh south of the road, between the middle of the marsh and Theramore: one of them carries Jameson's training sword. Careful: Elder Daggermaws (48-49) lurk in the water among them, and the larger Bubbling Swamp Oozes (39-40) are elite: leave both alone. Collect Jameson's Training Sword from Corrosive Swamp Ooze
turnin|The Orc Report|qid=1219|npc=Theramore Lieutenant|map=Dustwallow Marsh|mapid=1445|x=65|y=47.1|note=Follow the road east back to Theramore. The officers are in Foothold Citadel.
accept|Captain Vimes|qid=1220|npc=Theramore Lieutenant|map=Dustwallow Marsh|mapid=1445|x=65|y=47.1
turnin|Lieutenant Paval Reethe|qid=1252|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5|note=On the top floor
accept|Lieutenant Paval Reethe|qid=1259|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
turnin|Sword in the Slime|qid=98233|npc=Guard Jameson|map=Dustwallow Marsh|mapid=1445|x=65.5|y=45.5
turnin|Lieutenant Paval Reethe|qid=1259|npc=Adjutant Tesoran|map=Dustwallow Marsh|mapid=1445|x=68|y=48.1|note=Adjutant Tesoran, on the top floor
accept|Daelin's Men|qid=1285|npc=Adjutant Tesoran|map=Dustwallow Marsh|mapid=1445|x=68|y=48.1
turnin|Daelin's Men|qid=1285|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
turnin|Captain Vimes|qid=1220|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
accept|The Deserters|qid=1286|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5
turnin|Stinky's Escape|qid=1222|npc=Morgan Stern|map=Dustwallow Marsh|mapid=1445|x=66.2|y=45.4|note=Morgan Stern, inside
turnin|Mudrock Soup and Bugs|qid=1204|npc=Morgan Stern|map=Dustwallow Marsh|mapid=1445|x=66.2|y=45.4
accept|... and Bugs|qid=1258|npc=Morgan Stern|map=Dustwallow Marsh|mapid=1445|x=66.2|y=45.4|note=Morgan Stern: the crawlers are on the Swamp of Sorrows shore, keep it
complete|Hungry!|qid=1177|map=Dustwallow Marsh|mapid=1445|x=64.5|y=29.2|era=1|note=The Mirefin murlocs crowd the north coast past Swamplight Manor. Collect 12 Mirefin Head from Burgle Eye
turnin|Jarl Needs Eyes|qid=1206|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
accept|Jarl Needs a Blade|qid=1203|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2|note=only if you carry a Moonsteel Broadsword (a blacksmith's craft)
turnin|Jarl Needs a Blade|qid=1203|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
turnin|Hungry!|qid=1177|npc=Mudcrush Durtfeet|map=Dustwallow Marsh|mapid=1445|x=35.1|y=38.2
turnin|The Deserters|qid=1286|npc=Balos Jacken|map=Dustwallow Marsh|mapid=1445|x=36.1|y=54.2|note=The deserters camp south of the road, west of Mudcrush Durtfeet's hut.
accept|The Deserters|qid=1287|npc=Balos Jacken|map=Dustwallow Marsh|mapid=1445|x=36.1|y=54.2
turnin|The Deserters|qid=1287|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5|note=Back east along the road to Theramore: Captain Garran Vimes takes the deserters' news on the top floor of Foothold Citadel, and the flight master stands by its gate. Captain Garran Vimes, on the top floor
goto|Theramore flight master|map=Dustwallow Marsh|mapid=1445|x=67.5|y=51.2|era=1|radius=30|race=Dwarf,Gnome,NightElf,Skyborne
fly|Ratchet|race=Dwarf,Gnome,NightElf,Skyborne
goto|Theramore flight master|map=Dustwallow Marsh|mapid=1445|x=67.5|y=51.2|era=1|radius=30|race=Human
fly|Ratchet|race=Human
goto|Theramore flight master|map=Dustwallow Marsh|mapid=1445|x=67.5|y=51.2|era=1|radius=30|race=Human|class=WARRIOR|note=Klannoc Macleod's Affray first: Fray Island lies just south of Ratchet. The boat to Menethil Harbor leaves from Theramore afterwards.
fly|Ratchet|race=Human|class=WARRIOR
goto|Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.2|era=1|radius=30|class=WARRIOR
turnin|The Islander|qid=1718|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1|class=WARRIOR|note=Fray Island lies off the Merchant Coast just south of Ratchet: wade over the sand bar shallows. Klannoc Macleod sends four challengers and then Big Will (level 33) at you, one at a time.
accept|The Affray|qid=1719|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1|class=WARRIOR
complete|The Affray|qid=1719|note=Big Will; Step on the grate to begin the Affray: Defeat the challengers and Big Will|class=WARRIOR
turnin|The Affray|qid=1719|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1|note=Klannoc Macleod: Berserker Stance|class=WARRIOR
note|Klannoc Macleod offers The Windwatcher next (1791): the Whirlwind weapon chain, with an elite at the end, is in the Warrior class guide Whirlwind Weapon.|class=WARRIOR
goto|Ratchet flight master|map=Barrens|mapid=1413|x=63.1|y=37.2|era=1|radius=30|race=Human|class=WARRIOR|note=Back to Theramore for the boat to Menethil Harbor.
fly|Theramore|race=Human|class=WARRIOR
goto|Boat to Menethil Harbor|map=Dustwallow Marsh|mapid=1445|x=71.6|y=56.4|era=1|radius=30|race=Human
goto|Menethil Harbor flight master|map=Wetlands|mapid=1437|x=9.5|y=59.7|era=1|radius=30|race=Human
fly|Stormwind|race=Human
goto|Eastvale Logging Camp|map=Elwynn Forest|mapid=1429|x=84.6|y=64.5|era=1|radius=30|race=Human
note|Riding at 40|note=At 40 with 100 gold you can learn to ride, and learning it gives you a mount. Randal Hunter teaches Humans at Eastvale Logging Camp in eastern Elwynn Forest, beside Katie Hunter's horses. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour.|race=Human
note|Riding and Galestriders: Genn Fairweather, at the Fairweather Stables in Valanaar on Zephras Isle.|race=Skyborne|note=At 40 with 100 gold you can learn to ride, and learning it gives you a mount. Skyborne learn it from Genn Fairweather, the stablemaster and riding trainer at the Fairweather Stables in Valanaar on Zephras Isle, who also sells the Galestriders: the skyboat to the isle leaves the north side of Dalaran about every five minutes. Collectibles, Mounts · Level 40 lists the Galestriders.
note|Skyboat to Zephras Isle: the north side of Dalaran, about every five minutes.|race=Skyborne
note|Get the flight path at Ratchet|npc=Bragok|map=Barrens|mapid=1413|x=63|y=37.1|race=Dwarf,Gnome,NightElf,Skyborne|note=The boat to Booty Bay leaves from Ratchet's dock, below the flight master. Without the Ratchet flight path: follow the road west out of the marsh into the Barrens and north up the coast to Ratchet, and learn it there.
goto|Boat to Booty Bay|map=Barrens|mapid=1413|x=63.4|y=38.5|era=1|radius=30|race=Dwarf,Gnome,NightElf,Skyborne
note|Level 40 with 100 gold later on? Randal Hunter teaches riding at Eastvale Logging Camp in Elwynn Forest: Collectibles, Mounts · Level 40 has the trip.|race=Human|note=The boat to Booty Bay leaves from Ratchet's dock, below the flight master. Without the Ratchet flight path: follow the road west out of the marsh into the Barrens and north up the coast to Ratchet, and learn it there.
note|Get the flight path at Ratchet|npc=Bragok|map=Barrens|mapid=1413|x=63|y=37.1|race=Human
goto|Boat to Booty Bay|map=Barrens|mapid=1413|x=63.4|y=38.5|era=1|radius=30|race=Human
goto|Darkshire|map=Duskwood|mapid=1431|x=77.6|y=44.4|era=1|radius=30|race=Human
goto|Darkshire flight master|map=Duskwood|mapid=1431|x=77.6|y=44.4|era=1|radius=30|race=Human
fly|Booty Bay|race=Human
turnin|Favor for Krazek|qid=627|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, upstairs
accept|Return to Corporal Kaleb|qid=622|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=for Corporal Kaleb at the Rebel Camp, on the northern loop
note|Privateer Bloads' Akiris by the Bundle waits for the level-48 Booty Bay stop (its naga are 43-44): leave it for now.
turnin|Sunken Treasure|qid=669|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9|note=Fleet Master Seahorn, top floor: Sunken Treasure, if you did Faldir's Cove with a group
accept|Skullsplitter Tusks|qid=209|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, upstairs: the Skullsplitter trolls, on the northern loop
accept|Hostile Takeover|qid=213|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok: the Tumbled Crystals, at Lake Nazferiti on the northern loop
note|Crank Fizzlebub's Zanzil's Secret waits for the same stop (Zanzil's village is 43-44): leave it for now.
note|Seahorn's next errand goes back to Arathi: skip it.
turnin|Hostile Takeover|qid=213|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Already have all eight Tumbled Crystals? Hand them to Kebok now.
turnin|Ansirem's Key|qid=603|npc=Catelyn the Blade|map=Stranglethorn Vale|mapid=1434|x=27.2|y=77.5|note=Catelyn the Blade, upstairs
accept|"Pretty Boy" Duncan|qid=610|npc=Catelyn the Blade|map=Stranglethorn Vale|mapid=1434|x=27.2|y=77.5
home|Booty Bay|npc=Innkeeper Skindle|map=Stranglethorn Vale|mapid=1434|x=27|y=77.3|note=Upstairs
accept|The Bloodsail Buccaneers|qid=595|npc=First Mate Crazz|map=Stranglethorn Vale|mapid=1434|x=28|y=76.2
turnin|The Bloodsail Buccaneers|qid=595|npc=Bloodsail Correspondence|map=Stranglethorn Vale|mapid=1434|x=27.2|y=69.5|note=Leave town by the tunnel and follow the coast north; the letter lies in the Bloodsail camp on the beach, where "Pretty Boy" Duncan walks. Careful: the Bloodsail Mages and Warlocks here are level 40-43 and cast from range: pull one at a time and fight with your back to the open beach.
accept|The Bloodsail Buccaneers|qid=597|npc=Bloodsail Correspondence|map=Stranglethorn Vale|mapid=1434|x=27.2|y=69.5|why=Starts at an object: Bloodsail Correspondence
complete|"Pretty Boy" Duncan|qid=610|map=Stranglethorn Vale|mapid=1434|x=27.4|y=69.4|era=1|note=Collect Catelyn's Blade from "Pretty Boy" Duncan
turnin|The Bloodsail Buccaneers|qid=597|npc=First Mate Crazz|map=Stranglethorn Vale|mapid=1434|x=28|y=76.2
accept|The Bloodsail Buccaneers|qid=599|npc=First Mate Crazz|map=Stranglethorn Vale|mapid=1434|x=28|y=76.2
accept|Keep An Eye Out|qid=576|npc=Dizzy One-Eye|map=Stranglethorn Vale|mapid=1434|x=28.5|y=75.9
turnin|The Bloodsail Buccaneers|qid=599|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9
note|Seahorn's next task, The Bloodsail Buccaneers, waits for the level-48 Booty Bay stop with the Wild Shore camp (41-43): leave it for now.
accept|Up to Snuff|qid=587|npc=Deeg|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.3|note=Deeg, on the top floor
turnin|"Pretty Boy" Duncan|qid=610|npc=Catelyn the Blade|map=Stranglethorn Vale|mapid=1434|x=27.2|y=77.5|note=Catelyn the Blade, upstairs
accept|The Curse of the Tides|qid=611|npc=Catelyn the Blade|map=Stranglethorn Vale|mapid=1434|x=27.2|y=77.5|note=Gazban swims off the north-west coast, on the northern loop
accept|Scaring Shaky|qid=606|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note=You missed this on the route's earlier visit here: take it now, before the Bloodsail camp. Its gorillas live on the hills just above the camp. "Sea Wolf" MacKinley, on the top floor
complete|Up to Snuff|qid=587|map=Stranglethorn Vale|mapid=1434|x=28|y=70.5|era=1|note=Every Bloodsail drops Snuff and one of them carries Dizzy One-Eye's eye: take them from the Raiders and Mages (39-41) at the Bloodsail camp on the beach just north of town, where you found the letter. Leave the Wild Shore camp south of town (Warlocks and Swashbucklers 41-43) for the level-48 visit. Careful: Rippa (44, a rare crocolisk) swims the shore beside the camp: stay out of the water. Collect 15 Snuff from Bloodsail Raider
complete|Keep An Eye Out|qid=576|map=Stranglethorn Vale|mapid=1434|x=28|y=70.5|era=1|note=Collect Dizzy's Eye from Bloodsail Raider
complete|Scaring Shaky|qid=606|map=Stranglethorn Vale|mapid=1434|x=31.1|y=67.9|era=1|note=From the Bloodsail camp, climb into the Mistvale hills just east of it: the Elder Mistvale Gorillas (40) there drop the giblets. Collect 5 Mistvale Giblets from Elder Mistvale Gorilla
turnin|Scaring Shaky|qid=606|npc="Shaky" Phillipe|map=Stranglethorn Vale|mapid=1434|x=26.8|y=73.6|note=Back down to town: Shaky stands at the tunnel mouth; Deeg and MacKinley are on the top floor.
accept|Return to MacKinley|qid=607|npc="Shaky" Phillipe|map=Stranglethorn Vale|mapid=1434|x=26.8|y=73.6
turnin|Up to Snuff|qid=587|npc=Deeg|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.3|note=Deeg, on the top floor
note|Fin Fizracket's Stranglethorn Fever (Mokk the Savage) waits for the level-48 Booty Bay stop: leave it for now.
turnin|Keep An Eye Out|qid=576|npc=Dizzy One-Eye|map=Stranglethorn Vale|mapid=1434|x=28.5|y=75.9
turnin|Return to MacKinley|qid=607|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor
note|MacKinley's Voodoo Dues waits for the level-48 Booty Bay stop, with Zanzil's village: leave it for now.
accept|Stoley's Debt|qid=2872|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor, offers Stoley's Debt from level 40 (under 40, this guide's last Booty Bay stop offers it again). "Sea Wolf" MacKinley: for Stoley in Tanaris, keep it
complete|Raptor Mastery|qid=196|map=Stranglethorn Vale|mapid=1434|x=32.1|y=43.1|era=1|note=The Jungle Stalkers roam the slopes west of the mine. Kill 10 Jungle Stalker
complete|Troll Witchery|qid=205|map=Stranglethorn Vale|mapid=1434|x=45.5|y=36.5|era=1|note=East from the stalkers' slopes to the ruins of Zul'Mamwe: the Skullsplitter Mystics (39-40) in its northern half carry Brother Nimetz's fetishes. Careful: the Witch Doctors, Berserkers and Headhunters (41-44) hold the ruins' southern half: stay north. Then north-west toward the coast: the Shadowmaw Panthers (37-38) prowl the jungle west of the ruins, often stealthed. Collect 4 Skullsplitter Fetish from Skullsplitter Mystic: Skullsplitter Fetish, from the Skullsplitter Mystics
complete|Panther Mastery|qid=192|map=Stranglethorn Vale|mapid=1434|x=42.4|y=32.5|era=1|note=Kill 10 Shadowmaw Panther
complete|Pearl Diving|qid=705|map=Stranglethorn Vale|mapid=1434|x=28|y=26.7|era=1|note=Go on north-west to the bay on the north-west coast. The Giant Clams lie on its floor and hold the pearls; Gazban swims among them and drops the Stone of the Tides. Collect 9 Blue Pearl from Giant Clam: Blue Pearl; underwater
complete|The Curse of the Tides|qid=611|map=Stranglethorn Vale|mapid=1434|x=25|y=23.6|era=1|note=Collect Stone of the Tides from Gazban
complete|Tiger Mastery|qid=188|map=Stranglethorn Vale|mapid=1434|x=32.2|y=17.4|era=1|note=North-east from the bay toward Nesingwary's camp: Sin'Dall, the great tiger (37), lairs on the hilltop just south-west of the camp. Collect Paw of Sin'Dall from Sin'Dall
turnin|Raptor Mastery|qid=196|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
turnin|Panther Mastery|qid=192|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=Sir S. J. Erlgadin, beside him
turnin|Tiger Mastery|qid=188|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=Ajeck Rouack, beside the other hunters
accept|Raptor Mastery|qid=197|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|Panther Mastery|qid=193|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
complete|My Little Friends|qid=93176|map=Stranglethorn Vale|mapid=1434|x=43.1|y=16.7|era=1|note=An Arbor Tarantula crawls in the jungle south-east of Nesingwary's camp, on the way to the Rebel Camp: open Amaryllis Webb's Entomology Starter Kit and use its Bug Catching Net on one. Don't kill it. Use Bug Catching Net: Bug Catching Net, on an Arbor Tarantula: the Arbor Tarantula Specimen
turnin|Return to Corporal Kaleb|qid=622|npc=Corporal Kaleb|map=Stranglethorn Vale|mapid=1434|x=37.8|y=3.4|note=Head north-east past Nesingwary's camp and follow the road north to the camp at the top of the vale.
turnin|Troll Witchery|qid=205|npc=Brother Nimetz|map=Stranglethorn Vale|mapid=1434|x=37.8|y=3.5
accept|An Acquaintance in Southshore|qid=95786|npc=Brother Nimetz|map=Stranglethorn Vale|mapid=1434|x=37.8|y=3.5|note=Brother Nimetz: the Savage Coast report bundle for Loremaster Dibbs in Southshore, on the Badlands & Hinterlands guide: keep it
accept|The Cook in the Cage|qid=97047|npc=Wendel Mathers|map=Stranglethorn Vale|mapid=1434|x=44.3|y=7.9|era=1|note=East from the Rebel Camp to Kurzen's Compound: Wendel Mathers is caged at its western edge. The Kurzen Subchiefs (35-36) and Elites (36-37) carry his cage key; the fighter's uniform lies in a supply crate in the compound's eastern part. Careful: Colonel Kurzen, an elite of 39-40, stands at the compound's north end beside three of the Subchiefs: take the key from the Subchiefs and Elites further south and leave him be. Wendel Mathers, in his cage, if you didn't take it on the 30-40 loop
complete|The Cook in the Cage|qid=97047|map=Stranglethorn Vale|mapid=1434|x=46.8|y=6.6|era=1|note=Collect Compound Cage Key from Kurzen Elite: Compound Cage Key, from the Subchiefs (or the Elites); Collect Kurzen Fighter's Uniform from Kurzen Supply Crate: Kurzen Fighter's Uniform, in the supply crate deep in the cave
turnin|The Cook in the Cage|qid=97047|npc=Wendel Mathers|map=Stranglethorn Vale|mapid=1434|x=44.3|y=7.9|era=1|note=Wendel Mathers, back at his cage on the way out
accept|Returning to Port|qid=97048|npc=Wendel Mathers|map=Stranglethorn Vale|mapid=1434|x=44.2|y=8|note=For Captain Aransas in Booty Bay, at the end of the jungle loop
complete|Hostile Takeover|qid=213|map=Stranglethorn Vale|mapid=1434|x=44.5|y=20.5|era=1|note=Head south from the compound to Lake Nazferiti. The Venture Co. Geologists in the shore camps carry the Tumbled Crystals; Venture Co. Agents (39) walk among them. Stay on the shore: stealthed Shadowmaw Panthers prowl the jungle south and east of the lake. Collect 8 Tumbled Crystal from Venture Co. Geologist
complete|Panther Mastery|qid=193|map=Stranglethorn Vale|mapid=1434|x=49.4|y=24|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Bhag'thera is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone: the route has you grind the XP back. Collect Fang of Bhag'thera from Bhag'thera
complete|Skullsplitter Tusks|qid=209|map=Stranglethorn Vale|mapid=1434|x=45.4|y=36.2|era=1|note=The Skullsplitter trolls hold the ruins just east of the mine; any of them can drop tusks, their panthers always do. Follow the road north-east to the Venture Co. camp at the Crystalvein Mine; the miners, surveyors and foremen drop the crystals. Careful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp. Collect 18 Skullsplitter Tusk from Skullsplitter Panther: Skullsplitter Tusk, from the trolls of the ruins
complete|Venture Company Mining|qid=600|map=Stranglethorn Vale|mapid=1434|x=42.4|y=41.4|era=1|note=Collect 10 Singing Blue Crystal from Venture Co. Strip Miner
complete|Raptor Mastery|qid=197|map=Stranglethorn Vale|mapid=1434|x=31.5|y=41.2|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Tethis is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone: the route has you grind the XP back. Collect Talon of Tethis from Tethis
turnin|Raptor Mastery|qid=197|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
turnin|Panther Mastery|qid=193|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Big Game Hunter|qid=208|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
complete|Big Game Hunter|qid=208|map=Stranglethorn Vale|mapid=1434|x=38.2|y=35.6|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. King Bangalash is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone: the route has you grind the XP back. Careful: Tigers and stealthed shadowmaw panthers roam close to him. Clear them before you pull him. When he is pulled, King Bangalash calls for help from creatures within 20 yd. Collect Head of Bangalash from King Bangalash
turnin|Big Game Hunter|qid=208|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
turnin|The Curse of the Tides|qid=611|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Follow the road south to Booty Bay.
turnin|Skullsplitter Tusks|qid=209|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, upstairs
turnin|Hostile Takeover|qid=213|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=The crystals gathered at Lake Nazferiti
turnin|Venture Company Mining|qid=600|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2
accept|Tran'rek|qid=2864|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek: for Tran'rek in Tanaris, keep it
turnin|Returning to Port|qid=97048|npc=Captain Aransas|map=Stranglethorn Vale|mapid=1434|x=27.7|y=76.7
accept|Stoley's Debt|qid=2872|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note=If you didn't take Stoley's Debt on the earlier stop: "Sea Wolf" MacKinley, on the top floor. "Sea Wolf" MacKinley: for Stoley in Tanaris, keep it
goto|Booty Bay flight master|map=Stranglethorn Vale|mapid=1434|x=27.5|y=77.7|era=1|radius=30
fly|Stormwind
turnin|Feast at the Blue Recluse|qid=1271|npc=Angus Stern|map=Stormwind|mapid=1453|x=51.6|y=93.5|note=Angus Stern cooks in the Blue Recluse; Brohann Caskbelly is in the Dwarven District.
accept|Vital Supplies|qid=1477|npc=High Sorcerer Andromath|map=Stormwind|mapid=1453|x=49|y=87.7|note=High Sorcerer Andromath: for Watchmaster Sorigal in Darkshire, on the way to the swamp
accept|Mazen's Behest|qid=1363|npc=Mazen Mac'Nadir|map=Stormwind|mapid=1453|x=51.7|y=74
turnin|Mazen's Behest|qid=1363|npc=Acolyte Dellis|map=Stormwind|mapid=1453|x=51.4|y=73.8
accept|Mazen's Behest|qid=1364|npc=Acolyte Dellis|map=Stormwind|mapid=1453|x=51.4|y=73.8
train|Train at your class trainer|map=Stormwind|mapid=1453|x=49.4|y=85.9|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
accept|In Search of The Temple|qid=1448|npc=Brohann Caskbelly|map=Stormwind|mapid=1453|x=69.3|y=40.7
turnin|Return to Milton|qid=542|npc=Milton Sheaf|map=Stormwind|mapid=1453|x=76.9|y=30.4|note=Milton Sheaf, the Royal Library in Stormwind Keep
turnin|The Perenolde Tiara|qid=543|npc=Count Remington Ridgewell|map=Stormwind|mapid=1453|x=76.9|y=47.5
accept|The Tome of Nobility|qid=1661|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.6|note=Duthorian Rall, in the Cathedral of Light|race=Dwarf,Human|class=PALADIN
turnin|The Tome of Nobility|qid=1661|npc=Duthorian Rall|map=Stormwind|mapid=1453|x=50.6|y=47.6|race=Dwarf,Human|class=PALADIN
goto|Demisette Cloyce|map=Stormwind|mapid=1453|x=25.3|y=78.2|era=1|radius=30|class=WARLOCK
accept|Summon Felsteed|qid=4488|npc=Demisette Cloyce|map=Stormwind|mapid=1453|x=39.2|y=84.8|note=Demisette Cloyce, in the Slaughtered Lamb: Strahad Farsan in Ratchet takes it at the end of the next guide|class=WARLOCK
goto|Boat to Auberdine|map=Stormwind|mapid=1453|x=22.7|y=56.7|radius=30|race=NightElf
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30|race=NightElf
fly|Rut'theran Village|race=NightElf
turnin|Velinde Starsong|qid=1037|npc=Thyn'tel Bladeweaver|map=Darnassus|mapid=1457|x=61.8|y=39.1|race=NightElf
goto|Jartsam|map=Darnassus|mapid=1457|x=38.7|y=15.8|era=1|radius=30|race=NightElf
note|Riding at 40|note=At 40 with 100 gold you can learn to ride, and learning it gives you a mount. Jartsam teaches Night Elves in Darnassus, beside Lelanai's sabers: the boat from Stormwind Harbor to Auberdine, then the flight to Rut'theran Village. Forever may let any race learn from any riding trainer (unconfirmed), such as Randal Hunter at Eastvale Logging Camp in Elwynn Forest. Collectibles, Mounts · Level 40 lists every colour.|race=NightElf
goto|Rut'theran Village|map=Teldrassil|mapid=1438|x=58.4|y=93.9|era=1|radius=30|race=NightElf
goto|Rut'theran Village flight master|map=Teldrassil|mapid=1438|x=58.4|y=93.9|era=1|radius=30|race=NightElf
fly|Auberdine|race=NightElf
goto|Boat to Stormwind Harbor|map=Darkshore|mapid=1439|x=30.7|y=41|era=1|radius=30|race=NightElf
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30
fly|Darkshire
turnin|Vital Supplies|qid=1477|npc=Watchmaster Sorigal|map=Duskwood|mapid=1431|x=75.8|y=46.2|note=Watchmaster Sorigal, by the flight master
goto|Misty Valley|map=Swamp of Sorrows|mapid=1435|x=5.5|y=31.4|era=1|radius=30
complete|Mazen's Behest|qid=1364|map=Swamp of Sorrows|mapid=1435|x=5.5|y=31.4|era=1|note=The scroll lies in the marsh north of Biggs. The Swampwalkers north of it can drop Khadgar's essays. Collect Khadgar's Essays on Dimensional Convergence from Swampwalker Elder
turnin|My Little Friends|qid=93176|npc=Amaryllis Webb|map=Swamp of Sorrows|mapid=1435|x=24.9|y=54|note=Amaryllis Webb: My Little Friends, from the Arathi Highlands guide
accept|Driftwood|qid=1398|npc=Watcher Biggs|map=Swamp of Sorrows|mapid=1435|x=26.6|y=59.6|note=Watcher Biggs stands by the road junction in the west of the swamp.
goto|The sunken temple|map=Swamp of Sorrows|mapid=1435|x=70.2|y=45.2|era=1|radius=30|note=Head east; the Tangled Horrors along the way also drop the essays. Search the edge of the Pool of Tears, where the temple's ruins break the water.
complete|In Search of The Temple|qid=1448|map=Swamp of Sorrows|mapid=1435|x=70.2|y=45.2|era=1|note=Search for the Temple of Atal'Hakkar
complete|... and Bugs|qid=1258|map=Swamp of Sorrows|mapid=1435|x=80|y=8|era=1|note=The Silt Crawlers (40-41) crowd the north end of the eastern shore, and the driftwood washes up along it from there. Careful: the big Monstrous Crawlers (43-44) further south on the shore are over you: take the legs at the north end and pick up the driftwood without pulling them. Collect 12 Pristine Crawler Leg from Silt Crawler: Pristine Crawler Leg, from the Silt Crawlers
complete|Driftwood|qid=1398|map=Swamp of Sorrows|mapid=1435|x=79.6|y=7.9|era=1|note=Collect 8 Sundried Driftwood
turnin|Driftwood|qid=1398|npc=Watcher Biggs|map=Swamp of Sorrows|mapid=1435|x=26.9|y=59.8
accept|Deliver the First Shipment|qid=1425|npc=Watcher Biggs|map=Swamp of Sorrows|mapid=1435|x=26.9|y=59.8|note=for Nethergarde Keep, just south of the swamp
goto|The pass to the Blasted Lands|map=Swamp of Sorrows|mapid=1435|x=33.5|y=67.5|era=1|radius=30|note=Follow the road south-east from Biggs to the pass into the Blasted Lands, keeping clear of Stonard, the Horde town to the north-east. Down the pass, the road bends east to Nethergarde Keep. Careful: Black Slayer vultures (46) and Starving Snickerfangs (45) hunt in the dry hills south of the road: stay on it and keep moving.
goto|The road to Nethergarde Keep|map=Blasted Lands|mapid=1419|x=51.5|y=13|era=1|radius=30
turnin|Mazen's Behest|qid=1364|npc=Watcher Mahar Ba|map=Blasted Lands|mapid=1419|x=67.5|y=19.2|note=Watcher Mahar Ba is upstairs in the keep and Quartermaster Lungertz inside it; the gryphon master stands south of the keep. Watcher Mahar Ba, upstairs
turnin|Deliver the First Shipment|qid=1425|npc=Quartermaster Lungertz|map=Blasted Lands|mapid=1419|x=66.4|y=21.2
note|Get the flight path at Nethergarde Keep|npc=Alexandra Constantine|map=Blasted Lands|mapid=1419|x=65.5|y=24.3
goto|Nethergarde Keep flight master|map=Blasted Lands|mapid=1419|x=65.5|y=24.4|era=1|radius=30
fly|Stormwind
turnin|In Search of The Temple|qid=1448|npc=Brohann Caskbelly|map=Stormwind|mapid=1453|x=69.5|y=40.6
accept|To The Hinterlands|qid=1449|npc=Brohann Caskbelly|map=Stormwind|mapid=1453|x=69.5|y=40.4|note=for Falstad Wildhammer at Aerie Peak: keep it
goto|Tram to Ironforge|map=Stormwind|mapid=1453|x=64.5|y=7.5|era=1|radius=30
accept|The Brassbolts Brothers|qid=2769|npc=Klockmort Spannerspan|map=Ironforge|mapid=1455|x=68.1|y=46.3
turnin|The Karnitol Shipwreck|qid=1457|npc=Roetten Stonehammer|map=Ironforge|mapid=1455|x=68.7|y=22.1
turnin|Reagents for Reclaimers Inc.|qid=1467|npc=Roetten Stonehammer|map=Ironforge|mapid=1455|x=68.7|y=22.1|note=Roetten Stonehammer is in the Reclaimers' hall by the Hall of Explorers, Gerrig Bonegrip in the Forlorn Cavern.
turnin|To Ironforge for Yagyin's Digest|qid=727|npc=Gerrig Bonegrip|map=Ironforge|mapid=1455|x=50.8|y=5.9
train|Train at your class trainer|map=Ironforge|mapid=1455|x=47.2|y=13.7|note=Stormwind has no shaman trainer|class=SHAMAN
goto|Amberstill Ranch|map=Dun Morogh|mapid=1426|x=63.8|y=50.1|era=1|radius=30|race=Dwarf
note|Riding at 40|note=At 40 with 100 gold you can learn to ride, and learning it gives you a mount. Ultham Ironhorn teaches Dwarves at Amberstill Ranch, east of Kharanos on the road to Loch Modan, beside Veron Amberstill's rams. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour.|race=Dwarf
goto|Steelgrill's Depot|map=Dun Morogh|mapid=1426|x=49.2|y=48.1|era=1|radius=30|race=Gnome
note|Riding at 40|note=At 40 with 100 gold you can learn to ride, and learning it gives you a mount. Binjy Featherwhistle teaches Gnomes at Steelgrill's Depot, just east of Kharanos, beside Milli Featherwhistle's mechanostriders. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour.|race=Gnome
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_40_50_01B_RIVERGLADES|title=Riverglades|bracket=40-50|faction=Alliance|levels=41-45|zone=Riverglades|confidence=external|source=polestar|next=AP_ALLIANCE_40_50_02_BADLANDS
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|radius=30|note=The Stranglethorn guide leaves Dwarves and Gnomes at their riding trainer in Dun Morogh: ride back west into Ironforge, where the flight to Lakeshire leaves from the gryphon master.
fly|Lakeshire|note=Fly from Ironforge to Lakeshire in Redridge, then follow the road north out of town and up through Blackrock Pass: it comes down into the western Riverglades by the Bristle Hills.
goto|Blackrock Pass|map=Redridge Mountains|mapid=1433|x=44.8|y=8.9|radius=30
goto|The western Riverglades|map=Riverglades|mapid=2548|x=16|y=68.5|radius=30
accept|The Lost Scout|qid=95147|npc=Scout Bolain|map=Riverglades|mapid=2548|x=23.6|y=67.8|note=Scout Bolain waits beside the road east of the pass. This guide is written for levels 41-45: the route comes here at about 41, after Stranglethorn Vale. The port's second wave and the Western Front's camps in the north are 43-45, with elite Twilight Enforcers (45) on patrol and Overlord Kilgar (46, elite) for groups only: below 41, do Stranglethorn first. The Lost Scout
turnin|The Lost Scout|qid=95147|npc=Cedric Dalton|map=Riverglades|mapid=2548|x=39.5|y=74.6|note=Follow the road east to Southern Watch, the Alliance outpost above the river. The gnolls you passed on the way in are Captain Dalton's job: you go back for them after the lumber camp.
accept|Gnoll Infestation|qid=94678|npc=Cedric Dalton|map=Riverglades|mapid=2548|x=39.5|y=74.6|note=Gnoll Infestation
accept|Southern Watch Gnoll Report|qid=95148|npc=Cedric Dalton|map=Riverglades|mapid=2548|x=39.5|y=74.6|note=Southern Watch Gnoll Report: for Demar Brant in Farholde Keep, keep it
accept|Snargl's Snout|qid=94679|npc=Cedric Dalton|map=Riverglades|mapid=2548|x=39.5|y=74.6|note=Snargl is an elite gnoll (level 40) who roams the south-western camps of the Bristle Hills: grouping up is advised.
accept|Unsavory Plant Food|qid=94842|npc=Halligan Turner|map=Riverglades|mapid=2548|x=40.7|y=63.4|note=North up the road to the lumber camp. Halligan Turner runs it; his third job, the saplings, comes once his plant food is in. Unsavory Plant Food
accept|Stolen Saws|qid=94931|npc=Halligan Turner|map=Riverglades|mapid=2548|x=40.7|y=63.4|note=Stolen Saws
complete|Gnoll Infestation|qid=94678|map=Riverglades|mapid=2548|x=33.6|y=61.5|note=West into the Bristle Hills: the Redridge gnolls camp on the slopes all the way from the hills west of the lumber camp to the pass you came in by. The stolen saw blades lie only in the western camps, near the pass. Careful: Snargl, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him. Kill 8 Redridge Mystic; Kill 8 Redridge Trapper; Kill 6 Redridge Brute
complete|Stolen Saws|qid=94931|map=Riverglades|mapid=2548|x=22|y=64|note=Collect 8 Saw Blade from Stolen Tools
complete|Snargl's Snout|qid=94679|map=Riverglades|mapid=2548|x=16.1|y=73.2|note=Collect Snargl's Snout from Snargl
turnin|Gnoll Infestation|qid=94678|npc=Cedric Dalton|map=Riverglades|mapid=2548|x=39.5|y=74.6|note=Back east along the road to Southern Watch.
turnin|Snargl's Snout|qid=94679|npc=Cedric Dalton|map=Riverglades|mapid=2548|x=39.5|y=74.6
accept|Clear 'em Out|qid=95792|npc=Gelinda Coppergleam|map=Riverglades|mapid=2548|x=30.2|y=69.2|note=South-west past Southern Watch: Gelinda Coppergleam, a prospector, has camped by the Cinderscale dragonkin's hollow. Clear 'em Out
accept|Proof of Profit|qid=95934|npc=Gelinda Coppergleam|map=Riverglades|mapid=2548|x=30.2|y=69.2|note=Proof of Profit
complete|Clear 'em Out|qid=95792|map=Riverglades|mapid=2548|x=30|y=72.2|note=The whelps nest all over the hollow; the warriors (level 41-42) guard its back, by the Cubic Draconia. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group. Kill 8 Cinderscale Whelp; Kill 4 Cinderscale Warrior
complete|Proof of Profit|qid=95934|map=Riverglades|mapid=2548|x=30|y=73.3|note=Collect Cubic Draconia
turnin|Clear 'em Out|qid=95792|npc=Gelinda Coppergleam|map=Riverglades|mapid=2548|x=30.2|y=69.2
turnin|Proof of Profit|qid=95934|npc=Gelinda Coppergleam|map=Riverglades|mapid=2548|x=30.2|y=69.2
accept|Eyes for the Watchman|qid=94999|npc=Eleanor Holmsby|map=Riverglades|mapid=2548|x=43.4|y=82.4|note=Back past Southern Watch and south to the Holmsbys' farm by the river. Eleanor Holmsby: Eyes for the Watchman
accept|Hats Off|qid=94923|npc=Robbie Holmsby|map=Riverglades|mapid=2548|x=43.3|y=82.7|note=Robbie Holmsby: Hats Off
accept|Freshwater Fiends|qid=94614|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1|note=North-east across the fields to Wheeler's Grange: Benjy Wheeler wants the Mudfin murlocs on the river thinned out, the same murlocs whose heads Halligan Turner needs, so one pass along the river does both. Freshwater Fiends
accept|If a Tree Falls, and No One Hears...|qid=94857|npc=Curly|map=Riverglades|mapid=2548|x=46.1|y=71|note=Back south-west along the river: kill the Mudfin Warriors and Oracles on the banks for Benjy Wheeler (they drop Halligan Turner's heads) and the Jumbo Crawfish in the shallows for the shells. Curly, one of Halligan Turner's lumberjacks, is stuck on the bank just north-west of the murlocs; Robbie Holmsby's hat lies on the riverbank among them; the fresh manure is in the fields of Meadowsbrook, between the river and the farm. Ghostmaw, an elite (level 42), prowls the river: if he comes your way, back off and let him pass. Curly: If a Tree Falls, and No One Hears...
complete|Freshwater Fiends|qid=94614|map=Riverglades|mapid=2548|x=48.1|y=75.1|note=Kill 8 Mudfin Warrior; Kill 8 Mudfin Oracle
complete|Unsavory Plant Food|qid=94842|map=Riverglades|mapid=2548|x=48.6|y=76.8|note=Collect 8 Mudfin Murloc Head from Mudfin Oracle; Collect 4 Jumbo Crawfish Shell from Jumbo Crawfish; Collect 4 Fresh Manure
complete|Hats Off|qid=94923|map=Riverglades|mapid=2548|x=49.2|y=78.6|note=Collect Robbie's Hat
turnin|Hats Off|qid=94923|npc=Robbie Holmsby|map=Riverglades|mapid=2548|x=43.3|y=82.7
turnin|Eyes for the Watchman|qid=94999|npc=Watcher Fredericks|map=Riverglades|mapid=2548|x=36.4|y=75.8|note=Watcher Fredericks keeps the west end of Southern Watch.
turnin|Stolen Saws|qid=94931|npc=Halligan Turner|map=Riverglades|mapid=2548|x=40.7|y=63.4|note=North up the road to the lumber camp.
turnin|Unsavory Plant Food|qid=94842|npc=Halligan Turner|map=Riverglades|mapid=2548|x=40.7|y=63.4
accept|From Seed to Sprout|qid=94843|npc=Halligan Turner|map=Riverglades|mapid=2548|x=40.7|y=63.4|note=From Seed to Sprout
complete|From Seed to Sprout|qid=94843|map=Riverglades|mapid=2548|x=38.7|y=62.6|note=Use Halligan Turner's Tree Sprouting Kit on bare ground around the camp: five saplings. Use Tree Sprouting Kit
turnin|If a Tree Falls, and No One Hears...|qid=94857|npc=Hurley|map=Riverglades|mapid=2548|x=41.4|y=64.5|note=Hurley stands at the camp's south end. He sets off for Curly, south-east of the camp, as soon as you take Helping Hands: go with him and keep the attackers off, and wait if Ghostmaw is in sight. If it fails, Hurley offers the quest again.
accept|Helping Hands|qid=94861|npc=Hurley|map=Riverglades|mapid=2548|x=41.4|y=64.5|note=Helping Hands
complete|Helping Hands|qid=94861|map=Riverglades|mapid=2548|x=46|y=70.8|note=Go with Hurley to save Curly.: go with Hurley to save Curly
turnin|From Seed to Sprout|qid=94843|npc=Halligan Turner|map=Riverglades|mapid=2548|x=41.1|y=62.9
turnin|Helping Hands|qid=94861|npc=Halligan Turner|map=Riverglades|mapid=2548|x=41.1|y=62.9
turnin|Freshwater Fiends|qid=94614|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1|note=East along the road towards Farholde Keep: hand Benjy Wheeler his murlocs as you pass Wheeler's Grange.
note|Get the flight path at Farholde Keep|npc=Gretchen Mayberry|map=Riverglades|mapid=2548|x=60.5|y=81.5|note=On east along the road to Farholde Keep. Gretchen Mayberry, the gryphon master, stands at its western gate; Bertrand Ironbrow and Ember Bladewhisper are on the way in, Brother Lowley tends the wounded by the barracks, Demar Brant and Ashe Amberhall wait in the keep at the east end, and the inn is in the south of the walls.
accept|Foreman's Plight|qid=95943|npc=Bertrand Ironbrow|map=Riverglades|mapid=2548|x=63.3|y=80.6|note=Bertrand Ironbrow: Foreman's Plight
accept|Stuff 'Em and Stick 'Em|qid=95156|npc=Ember Bladewhisper|map=Riverglades|mapid=2548|x=66.1|y=79.6|note=Ember Bladewhisper: Stuff 'Em and Stick 'Em
turnin|Southern Watch Gnoll Report|qid=95148|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=Demar Brant, in the keep
accept|My Kingdom for a Horse|qid=94613|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=My Kingdom for a Horse
accept|Saving Sunnyglade|qid=94877|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=Saving Sunnyglade: for later in this guide
accept|Curious Trinkets|qid=94881|npc=Ashe Amberhall|map=Riverglades|mapid=2548|x=66.7|y=81.1|note=Ashe Amberhall: Curious Trinkets, for later in this guide
accept|Scraps of Knowledge|qid=94879|npc=Ashe Amberhall|map=Riverglades|mapid=2548|x=66.7|y=81.1|note=Scraps of Knowledge, for later in this guide
accept|Love Thy Neighbor|qid=95330|npc=Cassandra Wheeler|map=Riverglades|mapid=2548|x=64.6|y=82.9|note=Cassandra Wheeler, by the inn: Love Thy Neighbor, for Turner's Logging Camp later in this guide
home|Farholde Keep|npc=Barracks Master Harlan|map=Riverglades|mapid=2548|x=64.6|y=84.2|note=Barracks Master Harlan, at the inn
accept|Bats in the Belfry|qid=95603|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.8|y=83.1|note=Sister Rowland keeps the old cathedral at the south-west corner of Farholde Keep. The bats roost in its upper floor; Marla Bell sells the holy candles beside it; the graves are in the chapel graveyard. Abbot Schuncke, an elite of level 53, stands in the cathedral: he leaves you be, so never attack him, and pull the bats away from him. Bats in the Belfry
complete|Bats in the Belfry|qid=95603|map=Riverglades|mapid=2548|x=61.8|y=83.3|note=Kill 5 Roosting Duskbat
turnin|Bats in the Belfry|qid=95603|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.7|y=83.3
accept|Keeping the Light On|qid=95613|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.7|y=83.3|note=Keeping the Light On
note|Buy 5 Holy Candle from Marla Bell|map=Riverglades|mapid=2548|x=62.2|y=86|note=Holy Candle, from Marla Bell
turnin|Keeping the Light On|qid=95613|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.7|y=83.3
accept|In Memoriam|qid=95615|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.7|y=83.3|note=In Memoriam
complete|In Memoriam|qid=95615|map=Riverglades|mapid=2548|x=61.9|y=83.8|note=Use Bundle of Candles: Bundle of Candles, on the graves
turnin|In Memoriam|qid=95615|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.7|y=83.3
turnin|My Kingdom for a Horse|qid=94613|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1|note=West to Wheeler's Grange: Benjy Wheeler stands by the farmhouse.
accept|Foal Play|qid=94615|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1|note=Foal Play
complete|Foal Play|qid=94615|map=Riverglades|mapid=2548|x=54.8|y=77.9|note=Search around the stables south of the farmhouse for the horses' tracks; the bundles of hay lie around the farm. Collect Pawprint Tracing from Track
complete|Stuff 'Em and Stick 'Em|qid=95156|map=Riverglades|mapid=2548|x=54.8|y=76.6|note=Collect 3 Bundle of Hay
turnin|Foal Play|qid=94615|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1
accept|Coyote Huntin'|qid=94617|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1|note=Coyote Huntin'
accept|Wheeler's Fleeing Steeds|qid=94618|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1|note=Wheeler's Fleeing Steeds
complete|Coyote Huntin'|qid=94617|map=Riverglades|mapid=2548|x=54.6|y=85|note=The coyotes den in the hills south of the farm: Sootfur, the big dark one, sits at the back of it; the Plains Coyotes around it drop the pelts. Collect Sootfur's Pelt from Sootfur
turnin|Wheeler's Fleeing Steeds|qid=94618|npc=Lost Horse|map=Riverglades|mapid=2548|x=53.7|y=66.3|note=One of Benjy's horses ran north up the river, past the farm. Give it the feed, then lead it home.
accept|Rescue Roundup|qid=94992|npc=Lost Horse|map=Riverglades|mapid=2548|x=53.7|y=66.3|note=Rescue Roundup
complete|Rescue Roundup|qid=94992|map=Riverglades|mapid=2548|x=54.9|y=73|note=Escort the lost horse to Wheeler's Grange.: walk it back to Wheeler's Grange
turnin|Rescue Roundup|qid=94992|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1
turnin|Coyote Huntin'|qid=94617|npc=Benjy Wheeler|map=Riverglades|mapid=2548|x=54.8|y=73.1
complete|Foreman's Plight|qid=95943|map=Riverglades|mapid=2548|x=51|y=57.2|note=North up the track towards Terral's Watch: the foreman's crate lies by the road. Collect Foreman's Crate
accept|Hunting the Hunters|qid=94924|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=Watcher Cornelius holds Terral's Watch, the tower on the plains north-east of the crate. Hunting the Hunters
accept|A Fur Trade|qid=94925|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=A Fur Trade
accept|A Feast for Buzzards|qid=95983|npc=Picked Carcass|map=Riverglades|mapid=2548|x=61.7|y=58.8|note=The Rog'mar Poachers hunt the plains north of the tower; the Wildplains lions roam among them. A picked carcass lies in the grass east of the tower: its skull starts A Feast for Buzzards. Careful: Ghostmaw, an elite (level 42), hunts along the river west of the plains: keep an eye on the riverbank. Picked Carcass: A Feast for Buzzards
complete|Hunting the Hunters|qid=94924|map=Riverglades|mapid=2548|x=58|y=59|note=Kill 12 Rog'mar Poacher
complete|A Fur Trade|qid=94925|map=Riverglades|mapid=2548|x=58.6|y=57.2|note=Collect 8 Prized Lion Hide from Wildplains Huntress
turnin|Hunting the Hunters|qid=94924|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9
turnin|A Fur Trade|qid=94925|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9
turnin|A Feast for Buzzards|qid=95983|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9
accept|A Few Furs for Friz|qid=94928|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=A Few Furs for Friz: for Powderfuse Port, keep it
accept|Song of the Strider|qid=95984|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=Song of the Strider: for later, where the tallstriders graze by Sleebo Fizzlespout's workshop; keep it
accept|Preventative Measures|qid=95064|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=Preventative Measures: for later, at the Horde's training grounds north of Rog'mar
accept|In Need of Relief|qid=96125|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=In Need of Relief: for Dunston Willis in Bolder'ok, keep it
accept|Rog'mar Supplies|qid=95426|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=Rog'mar Supplies: for later, the same training grounds
turnin|Stuff 'Em and Stick 'Em|qid=95156|npc=Ember Bladewhisper|map=Riverglades|mapid=2548|x=66.1|y=79.6|note=South back to Farholde Keep.
turnin|Foreman's Plight|qid=95943|npc=Bertrand Ironbrow|map=Riverglades|mapid=2548|x=63.3|y=80.6
accept|High Stakes|qid=96009|npc=Bertrand Ironbrow|map=Riverglades|mapid=2548|x=63.3|y=80.6|note=High Stakes: for Turner's Logging Camp later in this guide
accept|WANTED: Ghostmaw|qid=95991|npc=WANTED!|map=Riverglades|mapid=2548|x=65.6|y=80.8|why=Starts at an object: WANTED!|note=Ghostmaw is an elite (level 42) who hunts along the river between Wheeler's Grange and Terral's Watch, on your way north later in this guide: grouping up is advised. The poster hangs by the keep; Wheatley, who takes the fang, stands south of the inn. the WANTED! poster
accept|WANTED: Blademaster Kaijo|qid=95912|npc=Wanted|map=Riverglades|mapid=2548|x=65.9|y=81.1|why=Starts at an object: Wanted|note=Blademaster Kaijo is an elite (level 42) at the Horde's training grounds north of Rog'mar, where this guide goes later: grouping up is advised. the Wanted poster
complete|WANTED: Ghostmaw|qid=95991|map=Riverglades|mapid=2548|x=52.9|y=57.8|note=Ghostmaw, the elite, hunts along the river between Wheeler's Grange and Terral's Watch, on your way north. Collect Ghostmaw's Fang from Ghostmaw
accept|Biting the Hand|qid=94961|npc=Fuzzle|map=Riverglades|mapid=2548|x=47.2|y=51.2|note=North from Farholde Keep, past Terral's Watch and across the river, to Sunnyglade, the farm town the Twilight cult holds; keep clear of Rog'mar, the Horde's fort east of the town. Fuzzle the kobold waits in a cage at the arrow, Apprentice Claire below ground in a cave at the town's eastern edge (the entrance is at 50.0,46.0), and Farmer Elbrim waits at his farm on the north-eastern edge. Fuzzle: Biting the Hand, in his cage
goto|Claire's cave|map=Riverglades|mapid=2548|x=50|y=46|radius=30|note=the way in: she is below the town
accept|Abominable Magics|qid=95642|npc=Apprentice Claire|map=Riverglades|mapid=2548|x=47.6|y=47.2|note=Apprentice Claire: Abominable Magics
accept|Indiscriminate Purge|qid=95643|npc=Apprentice Claire|map=Riverglades|mapid=2548|x=47.6|y=47.2|note=Indiscriminate Purge
accept|What We Lost|qid=94829|npc=Farmer Elbrim|map=Riverglades|mapid=2548|x=52.8|y=42.4|note=Farmer Elbrim: What We Lost
complete|Abominable Magics|qid=95642|map=Riverglades|mapid=2548|x=47.8|y=50|note=The cultists fill the streets and fields of Sunnyglade, and any of them can drop the charms, pages and finger bones. Brother Lowley in Farholde Keep asks for twenty Mageweave Cloth later, and the cultists drop it. Danger: Chogg'Zac, an elite level 41 ogre, walks the western streets of Sunnyglade around 44-47,47-52. More players died here than anywhere else in the zone. Ghostmaw, a level 42 elite from the river, can wander up from the south-western fields. Use Crystal Catalyst; Twilight Ritual Circle: fill the Crystal Catalyst at the ritual circles
complete|Indiscriminate Purge|qid=95643|map=Riverglades|mapid=2548|x=47.7|y=50.6|note=Kill 5 Empowered Brute; Kill 5 Twilight Ritualist
complete|Scraps of Knowledge|qid=94879|map=Riverglades|mapid=2548|x=47.2|y=51.3|note=Collect 5 Twilight Page
complete|Saving Sunnyglade|qid=94877|map=Riverglades|mapid=2548|x=46.2|y=52.7|note=Kill 8 Twilight Raider; Kill 8 Twilight Shadowmancer; Kill 8 Twilight Neophyte
complete|Biting the Hand|qid=94961|map=Riverglades|mapid=2548|x=45.5|y=52.2|note=Collect 20 Twilight Finger Bone from Twilight Shadowmancer
complete|Curious Trinkets|qid=94881|map=Riverglades|mapid=2548|x=45.5|y=52.2|note=Collect 25 Twilight Charm from Twilight Neophyte
note|Collect 5 Farmers' Mementos from Twilight Raider: Farmers' Mementos, from the Twilight Raiders: one for each grave|map=Riverglades|mapid=2548|x=46.2|y=52.7
accept|Field Marshal's Log|qid=94885|note=Field Marshal's Log: only if a cultist dropped the log
complete|What We Lost|qid=94829|map=Riverglades|mapid=2548|x=48.2|y=44.6|note=The loose soil is north-east, west of Elbrim's farm, and each grave takes one memento. Use Farmers' Mementos; Click Loose Soil: Loose Soil, west of Elbrim's farm: each grave takes one of the Farmers' Mementos the Twilight Raiders drop
goto|Claire's cave|map=Riverglades|mapid=2548|x=50|y=46|radius=30|note=Claire is in the cave under the eastern edge of Sunnyglade: its entrance is at 50.0,46.0. the way in: she is below the town
turnin|Abominable Magics|qid=95642|npc=Apprentice Claire|map=Riverglades|mapid=2548|x=47.6|y=47.2
turnin|Indiscriminate Purge|qid=95643|npc=Apprentice Claire|map=Riverglades|mapid=2548|x=47.6|y=47.2
accept|Cut Off the Heads|qid=95562|npc=Apprentice Claire|map=Riverglades|mapid=2548|x=47.6|y=47.2|note=Chogg'Zac, the two-headed ogre, is an elite (level 41) at the western edge of Sunnyglade: grouping up is advised. Claire then has the filled catalyst for Ashe Amberhall in Farholde Keep.
complete|Cut Off the Heads|qid=95562|map=Riverglades|mapid=2548|x=44.9|y=51.1|note=Collect Chogg's Head from Chogg'Zac; Collect Zac's Head from Chogg'Zac
turnin|Cut Off the Heads|qid=95562|npc=Apprentice Claire|map=Riverglades|mapid=2548|x=47.6|y=47.2
accept|An Unsettling Discovery|qid=94884|npc=Apprentice Claire|map=Riverglades|mapid=2548|x=47.6|y=47.2|note=An Unsettling Discovery: for Ashe Amberhall in Farholde Keep
turnin|Biting the Hand|qid=94961|npc=Fuzzle|map=Riverglades|mapid=2548|x=47.2|y=51.2|note=Fuzzle wants out of Sunnyglade: lead him west to his treasure at the edge of town and keep the cultists off him. Fuzzle in his cage
accept|Biting the Hand|qid=94963|npc=Fuzzle|map=Riverglades|mapid=2548|x=47.2|y=51.2|note=Biting the Hand
complete|Biting the Hand|qid=94963|map=Riverglades|mapid=2548|x=41.6|y=47.7|note=Help Fuzzle escape Sunnyglade.: lead Fuzzle out of Sunnyglade to his treasure, west of the town
turnin|Biting the Hand|qid=94963|npc=Fuzzle's Treasure|map=Riverglades|mapid=2548|x=41.6|y=47.7
turnin|What We Lost|qid=94829|npc=Farmer Elbrim|map=Riverglades|mapid=2548|x=52.8|y=42.4|note=Back east through the town to Elbrim's farm: the doll and the locket are in the burnt farmhouse beside it.
accept|All That's Left|qid=94858|npc=Farmer Elbrim|map=Riverglades|mapid=2548|x=52.8|y=42.4|note=All That's Left
complete|All That's Left|qid=94858|map=Riverglades|mapid=2548|x=53.7|y=44.8|note=Collect Discarded Doll; Collect Damaged Locket from Converted Farmer
turnin|All That's Left|qid=94858|npc=Farmer Elbrim|map=Riverglades|mapid=2548|x=52.8|y=42.4
complete|Preventative Measures|qid=95064|map=Riverglades|mapid=2548|x=60.8|y=37|note=North-east of Elbrim's farm, the Horde drills its trainees in the fields north of Rog'mar. Stay north of the fort: its guards are far above your level. The supply crates lie around the drill grounds. Three elites work this ground: Blademaster Kaijo (42) walks among the trainees, Krek the Noxious (42) lurks at the north end, and Komuk (45), a Horde elite, patrols the hills to the east; give each of them room. Careful: Rog'mar Grunts (55) guard the fort's north wall, around 59,39 to 61,41. Leave the crates and trainees by the wall and take the ones further north, around 57-61,34-37. Kill 12 Rog'mar Trainee
complete|Rog'mar Supplies|qid=95426|map=Riverglades|mapid=2548|x=61|y=36|note=Collect 8 Rog'mar Supply Crate
complete|WANTED: Blademaster Kaijo|qid=95912|map=Riverglades|mapid=2548|x=58.3|y=38.8|note=Blademaster Kaijo, the elite, walks the training grounds. Collect Blademaster's Banner from Blademaster Kaijo
accept|Gaseous Gold|qid=96063|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6|note=South-east, round Rog'mar's east side, to Sleebo Fizzlespout's workshop on the hill. Komuk and the Bolder'ok ogres walk the road east of the fort: let them pass before you cross it. Gaseous Gold
complete|Song of the Strider|qid=95984|map=Riverglades|mapid=2548|x=69|y=49|note=The Roving Tallstriders graze the meadows south-west of the workshop; further south-west the marsh bubbles with gas: fill the vials at the vents. Collect Intact Tallstrider Beak from Roving Tallstrider
complete|Gaseous Gold|qid=96063|map=Riverglades|mapid=2548|x=63.6|y=54.7|note=Collect 8 Marsh Gas Vial
turnin|Song of the Strider|qid=95984|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=Watcher Cornelius's tower stands just south-west of the marsh.
turnin|Preventative Measures|qid=95064|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9
turnin|Rog'mar Supplies|qid=95426|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9
accept|The Rog'mar Situation|qid=95066|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=The Rog'mar Situation: for Demar Brant in Farholde Keep, keep it
turnin|Curious Trinkets|qid=94881|npc=Ashe Amberhall|map=Riverglades|mapid=2548|x=66.7|y=81.1|note=South across the plains to Farholde Keep: Ashe Amberhall and Demar Brant stand together in the keep at the east end, Ashe Amberhall first, her news is what Brant's next orders wait on. With Sunnyglade saved, Tessa Dawnbright by the orchard and Brother Lowley by the barracks have work for you too.
turnin|Scraps of Knowledge|qid=94879|npc=Ashe Amberhall|map=Riverglades|mapid=2548|x=66.7|y=81.1
accept|A Small Favor|qid=94907|npc=Ashe Amberhall|map=Riverglades|mapid=2548|x=66.7|y=81.1|note=A Small Favor: for later in this guide
turnin|Saving Sunnyglade|qid=94877|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81
accept|Out in the Field|qid=95329|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=Out in the Field: for Watcher Cornelius at Terral's Watch, keep it
turnin|The Rog'mar Situation|qid=95066|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81
accept|The Western Front|qid=94886|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=The Western Front: for later in this guide
accept|Wound Dressings|qid=96081|npc=Brother Lowley|map=Riverglades|mapid=2548|x=65.4|y=79|note=Brother Lowley: twenty Mageweave Cloth, from Sunnyglade's cultists and the pirates; hand it in when you are back
accept|Apple of My Eye|qid=95561|npc=Tessa Dawnbright|map=Riverglades|mapid=2548|x=63.8|y=82.2|note=Tessa Dawnbright stands west of the inn, by the orchard: the apples hang on the trees around it. Apple of My Eye
complete|Apple of My Eye|qid=95561|map=Riverglades|mapid=2548|x=64.6|y=83.2|note=Collect 6 Fresh Apple
turnin|Apple of My Eye|qid=95561|npc=Tessa Dawnbright|map=Riverglades|mapid=2548|x=63.8|y=82.2
accept|Fit for a Princess|qid=95913|npc=Tessa Dawnbright|map=Riverglades|mapid=2548|x=63.8|y=82.2|note=Fit for a Princess
complete|Fit for a Princess|qid=95913|map=Riverglades|mapid=2548|x=56.3|y=84|note=The Plains Coyotes roam west and south-west of the keep, towards Wheeler's Grange. Collect 3 Coyote Pelt from Plains Coyote
turnin|Fit for a Princess|qid=95913|npc=Tessa Dawnbright|map=Riverglades|mapid=2548|x=63.8|y=82.2
accept|Stepped Out|qid=95961|npc=Tessa Dawnbright|map=Riverglades|mapid=2548|x=63.8|y=82.2|note=Stepped Out: for Gray Dawnbright in Powderfuse Port, keep it
accept|King of the Wild Plains|qid=95986|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=Ombassa, an elite lion (level 41), prowls the plains north of Terral's Watch, on your way back north: grouping up is advised.
complete|King of the Wild Plains|qid=95986|map=Riverglades|mapid=2548|x=59.6|y=53.6|note=Collect Ombassa's Hide from Ombassa
turnin|Gaseous Gold|qid=96063|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6|note=North-east to Sleebo Fizzlespout's workshop. Sleebo Fizzlespout's stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten.
accept|Rock 'em and Sock 'em|qid=96067|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6|note=Rock 'em and Sock 'em
complete|Rock 'em and Sock 'em|qid=96067|map=Riverglades|mapid=2548|x=68.2|y=48.6|note=Fight G45-B4G in a stress test of Sleebo's engine.: the stress test: beat G45-B4G beside the workshop
turnin|Rock 'em and Sock 'em|qid=96067|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6
turnin|A Few Furs for Friz|qid=94928|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=East down the road to Powderfuse Port, the goblins' harbour. Friz Frazzlespark keeps a stall at the west end of the docks; Gray Dawnbright, Innkeeper Zizplink and Fimbo Greasemitz are at the inn, and Wharfmaster Whizzbuzz works the north pier. Zizplink's drink needs three things the port's traders sell: the chum from Gritta Chumwater, the degreaser and the old poison from Kor'gar and Krikshank, by Friz Frazzlespark's stall.
accept|Smuggler's Paradise|qid=95288|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=Smuggler's Paradise
accept|Frazzlespark's Crate|qid=95059|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=Frazzlespark's Crate: for Demar Brant in Farholde Keep, keep it
turnin|Stepped Out|qid=95961|npc=Gray Dawnbright|map=Riverglades|mapid=2548|x=78.8|y=54.1
accept|Goes Down Smooth|qid=95988|npc=Innkeeper Zizplink|map=Riverglades|mapid=2548|x=78.7|y=54|note=Innkeeper Zizplink: Goes Down Smooth
note|Buy Fresh Chum from Gritta Chumwater|map=Riverglades|mapid=2548|x=78.4|y=55|note=Fresh Chum, from Gritta Chumwater
note|Buy Goblin Degreaser from Kor'gar|map=Riverglades|mapid=2548|x=77.6|y=51|note=Goblin Degreaser, from Kor'gar
note|Buy Expired Poison from Krikshank|map=Riverglades|mapid=2548|x=76.7|y=51.1|note=Expired Poison, from Krikshank
accept|A Taste of the Sea|qid=95121|npc=Fimbo Greasemitz|map=Riverglades|mapid=2548|x=78.9|y=54.1|note=Fimbo Greasemitz: A Taste of the Sea
accept|WANTED: Trapclaw|qid=95254|npc=WANTED!|map=Riverglades|mapid=2548|x=78.5|y=53.9|why=Starts at an object: WANTED!|note=The WANTED! poster by the inn: Trapclaw
accept|Saltwater Savages|qid=95118|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Wharfmaster Whizzbuzz: Saltwater Savages
accept|Unfriendly Competition|qid=95119|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Unfriendly Competition
accept|WANTED: Old Rot-Chum|qid=95120|npc=WANTED!|map=Riverglades|mapid=2548|x=78.5|y=53.9|why=Starts at an object: WANTED!|note=Old Rot-Chum is an elite (level 42) on the south shore: grouping up is advised. The WANTED! poster by the inn
accept|Terrors From the Deep|qid=95260|npc=Painted Hide|map=Riverglades|mapid=2548|x=72.2|y=61.9|why=Starts at an object: Painted Hide|note=South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts Terrors From the Deep for Argo Brinewhistle at the docks. Painted Hide: Terrors From the Deep
complete|A Taste of the Sea|qid=95121|map=Riverglades|mapid=2548|x=72.4|y=61.5|note=Collect 12 Saltwater Murloc Eye from Murloc Warrior
complete|Saltwater Savages|qid=95118|map=Riverglades|mapid=2548|x=72.4|y=61.5|note=Kill 8 Murloc Warrior; Kill 8 Murloc Oracle
complete|WANTED: Old Rot-Chum|qid=95120|map=Riverglades|mapid=2548|x=77.4|y=72.3|note=Collect Rot-Covered Harpoon from Old Rot-Chum
turnin|Saltwater Savages|qid=95118|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers.
turnin|Terrors From the Deep|qid=95260|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4
accept|It Takes Guts|qid=95261|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4|note=It Takes Guts: the beasts' entrails come as you go; the mushrooms are for later
complete|A Taste of the Sea|qid=95121|map=Riverglades|mapid=2548|x=81.6|y=52.6|note=North along the beach from the docks: the crawlers drop the meat for Fimbo Greasemitz and the spittle for Zizplink, and their entrails count for Argo Brinewhistle. Trapclaw, a big crab, scuttles along the rocks east of the docks. Gul'gash, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away. Collect 6 Sand Crawler Meat from Sand Crawler
complete|Goes Down Smooth|qid=95988|map=Riverglades|mapid=2548|x=81.6|y=52.6|note=Collect 3 Crawler Spittle from Shore Crawler
complete|WANTED: Trapclaw|qid=95254|map=Riverglades|mapid=2548|x=81.7|y=53.9|note=Collect Trapclaw's Pincer from Trapclaw
complete|Unfriendly Competition|qid=95119|map=Riverglades|mapid=2548|x=81.7|y=45.4|note=North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. Gul'gash walks the camp too: keep an eye out for him. Kill 10 Eastsea Buccaneer; Kill 10 Eastsea Musketeer
complete|Smuggler's Paradise|qid=95288|map=Riverglades|mapid=2548|x=83.2|y=44.5|note=Collect 8 Smuggled Goods from Eastsea Musketeer
turnin|Unfriendly Competition|qid=95119|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Back to the port, from the north pier west through the docks.
accept|Unchecked Expansion|qid=95122|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Unchecked Expansion: for later in this guide
accept|A Blast Ye Scurvy Dogs!|qid=95123|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=A Blast Ye Scurvy Dogs!: for later in this guide
turnin|WANTED: Trapclaw|qid=95254|npc=Fimbo Greasemitz|map=Riverglades|mapid=2548|x=78.9|y=54.1
turnin|A Taste of the Sea|qid=95121|npc=Fimbo Greasemitz|map=Riverglades|mapid=2548|x=78.9|y=54.1
turnin|Goes Down Smooth|qid=95988|npc=Innkeeper Zizplink|map=Riverglades|mapid=2548|x=78.7|y=54
accept|Drink Up!|qid=95957|npc=Innkeeper Zizplink|map=Riverglades|mapid=2548|x=78.7|y=54|note=Drink Up!
turnin|Drink Up!|qid=95957|npc=Gray Dawnbright|map=Riverglades|mapid=2548|x=78.8|y=54.1
accept|Her World|qid=95975|npc=Gray Dawnbright|map=Riverglades|mapid=2548|x=78.8|y=54.1|note=Her World: for later, the wildflowers west of the port
turnin|Smuggler's Paradise|qid=95288|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8
accept|Smuggler's Special|qid=95293|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=Smuggler's Special: for Captain Bentcoin at the pirates' camp
turnin|WANTED: Old Rot-Chum|qid=95120|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7
complete|It Takes Guts|qid=95261|map=Riverglades|mapid=2548|x=80.7|y=53.4|note=Most beasts in the Riverglades drop Beast Entrails for Argo Brinewhistle: the shore crawlers on this coast and the boars on the ridge west of the pirates. Careful: Old Rot-Chum (elite, 42), Komuk (a Horde elite, 45) and Ghostmaw (elite, 42) range over the zone's wilds: take your beasts away from them. Collect 15 Beast Entrails from Shore Crawler
goto|Eastsea Buccaneer|map=Riverglades|mapid=2548|x=82.5|y=42.5|radius=30|note=Before the second wave: its raiders (44-45), bombardiers (43-44) and Admiral Lamora's ships after them (45) are more than a level over you below 44. Top up on the first camp's buccaneers and musketeers (41-43) at its south-west end, away from the port. Gul'gash, a rare elite of level 49, roams these cliffs: if you see him, keep well away. Or, with a group, run the Uldaman dungeon instead.
level|44|note=grind on Eastsea Buccaneer
complete|Unchecked Expansion|qid=95122|map=Riverglades|mapid=2548|x=80.4|y=40.1|note=North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. They stand close together: pull them one at a time. Gul'gash, a rare elite of level 49, roams these cliffs and the beach below: if you see him, keep well away. Kill 8 Eastsea Raider; Kill 8 Eastsea Bombardier
complete|A Blast Ye Scurvy Dogs!|qid=95123|map=Riverglades|mapid=2548|x=79.8|y=33|note=Collect 5 Eastsea Powder Keg
turnin|Smuggler's Special|qid=95293|npc=Captain Bentcoin|map=Riverglades|mapid=2548|x=91.2|y=39.7|note=East along the cliffs to the far end of the pirates' camp: Captain Bentcoin waits by the water, Captain Haynes beside him.
accept|Smuggler's Bargain|qid=95294|npc=Captain Haynes|map=Riverglades|mapid=2548|x=91.2|y=39.8|note=Captain Haynes: Smuggler's Bargain
turnin|Unchecked Expansion|qid=95122|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Back to the port.
turnin|A Blast Ye Scurvy Dogs!|qid=95123|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7
accept|See Ya, Scallywags!|qid=95165|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=See Ya, Scallywags!
accept|Admiral Lamora|qid=95124|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Admiral Lamora
turnin|Smuggler's Bargain|qid=95294|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8
complete|See Ya, Scallywags!|qid=95165|map=Riverglades|mapid=2548|x=90.9|y=39.5|note=Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north. Admiral Lamora (level 45) walks the middle ship's top deck; her loot chest is below deck. Keep an eye out for Gul'gash on the way. Use Remote Explosive Charge: on board, at the arrow
complete|Admiral Lamora|qid=95124|map=Riverglades|mapid=2548|x=90.6|y=30|note=Kill Admiral Lamora; Collect Lamora's Loot
complete|It Takes Guts|qid=95261|map=Riverglades|mapid=2548|x=75.6|y=26|note=West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too. Collect 8 Rotflesh Mushroom
turnin|In Need of Relief|qid=96125|npc=Dunston Willis|map=Riverglades|mapid=2548|x=68.5|y=13.2|note=North-west to Bolder'ok, the ogres' town. Its ogres side with the Horde and attack you on sight, and Clugfist on his hill in the middle is an elite (level 50): keep to the town's north-eastern edge, where Dunston Willis hides.
accept|An Ogre's Captive|qid=96126|npc=Dunston Willis|map=Riverglades|mapid=2548|x=68.5|y=13.2|note=An Ogre's Captive
complete|An Ogre's Captive|qid=96126|map=Riverglades|mapid=2548|x=67.8|y=14|note=Gronok the Butcher (level 44) carries the key: he paces the lanes south of Dunston Willis's hut. The Bloodmaster's Ring lies just west of the lanes: its fighters (elites, 41-45) only fight in a bout, so leave them be. Collect Gronok's Key from Gronok the Butcher
turnin|An Ogre's Captive|qid=96126|npc=Dunston Willis|map=Riverglades|mapid=2548|x=68.5|y=13.2|note=Free him, then get him out: Dunston Willis fights his way out of Bolder'ok, and you keep the ogres off him. If he falls, take the quest from him again.
accept|Dunston Checks Out|qid=94927|npc=Dunston Willis|map=Riverglades|mapid=2548|x=68.5|y=13.2|note=Dunston Checks Out
complete|Dunston Checks Out|qid=94927|map=Riverglades|mapid=2548|x=68.7|y=12.6|note=Help Dunston break out of Bolder'ok: help Dunston Willis break out of Bolder'ok
complete|It Takes Guts|qid=95261|map=Riverglades|mapid=2548|x=78.7|y=49.8|note=South-east out of the hills towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. Gul'gash wanders down to this beach too. Collect 15 Beast Entrails from Shore Crawler
turnin|See Ya, Scallywags!|qid=95165|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Down to the port.
turnin|Admiral Lamora|qid=95124|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7
turnin|It Takes Guts|qid=95261|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4
accept|The Monster Surfaces|qid=95267|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4|note=The Monster Surfaces: a big beast in the shallows south-west of the port, near Old Rot-Chum, the elite
complete|The Monster Surfaces|qid=95267|map=Riverglades|mapid=2548|x=74.4|y=72.4|note=The Monstrous Threshadon only surfaces when called with the bait, in the shallows south-west of the port. Old Rot-Chum, an elite, walks the shore close by. Use Big Ball o' Bait; Collect Sea Monster's Head from Monstrous Threshadon: Sea Monster's Head, where the Threshadon surfaces when you call him
turnin|The Monster Surfaces|qid=95267|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4
complete|Her World|qid=95975|map=Riverglades|mapid=2548|x=75.1|y=52.3|note=West of the port, the wildflowers grow in the meadows below Sleebo Fizzlespout's workshop. Collect 20 Wildflower
turnin|Frazzlespark's Crate|qid=95059|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=South-west across the plains to Farholde Keep: Demar Brant in the keep at the east end.
turnin|Field Marshal's Log|qid=94885|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81
accept|Saving Marshal Ryan|qid=94887|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=Saving Marshal Ryan: for later in this guide
turnin|An Unsettling Discovery|qid=94884|npc=Ashe Amberhall|map=Riverglades|mapid=2548|x=66.7|y=81.1
turnin|WANTED: Blademaster Kaijo|qid=95912|npc=Ember Bladewhisper|map=Riverglades|mapid=2548|x=66.1|y=79.6
note|Collect 20 Mageweave Cloth|note=Brother Lowley tends the wounded beside the barracks: bandage three of his soldiers, then he has a note for Sister Rowland in the cathedral.
turnin|Wound Dressings|qid=96081|npc=Brother Lowley|map=Riverglades|mapid=2548|x=65.4|y=79
accept|Doctor's Orderly|qid=96082|npc=Brother Lowley|map=Riverglades|mapid=2548|x=65.4|y=79|note=Doctor's Orderly
complete|Doctor's Orderly|qid=96082|map=Riverglades|mapid=2548|x=65.5|y=79.3|note=Use Makeshift Bandages: Makeshift Bandages, on the Wounded Soldiers beside him
turnin|Doctor's Orderly|qid=96082|npc=Brother Lowley|map=Riverglades|mapid=2548|x=65.4|y=79
accept|Clerical Quarantine|qid=96083|npc=Brother Lowley|map=Riverglades|mapid=2548|x=65.4|y=79|note=Clerical Quarantine
turnin|Her World|qid=95975|npc=Tessa Dawnbright|map=Riverglades|mapid=2548|x=63.8|y=82.2|note=West through the keep: Tessa Dawnbright by the orchard, then the cathedral and Wheatley south of the inn if you have their errands.
turnin|Clerical Quarantine|qid=96083|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.8|y=83.1
accept|Something's in the Water|qid=96084|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.8|y=83.1|note=Something's in the Water: for later in this guide
turnin|WANTED: Ghostmaw|qid=95991|npc=Wheatley|map=Riverglades|mapid=2548|x=63.5|y=85
complete|Something's in the Water|qid=96084|map=Riverglades|mapid=2548|x=62|y=56.2|note=North past Terral's Watch: fill Sister Rowland's phial in the marsh water north-east of the tower. Use Empty Phial
turnin|Dunston Checks Out|qid=94927|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=Watcher Cornelius's tower. Watcher Cornelius: Dunston Checks Out
turnin|Out in the Field|qid=95329|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9|note=Out in the Field
turnin|King of the Wild Plains|qid=95986|npc=Watcher Cornelius|map=Riverglades|mapid=2548|x=59.4|y=63.9
turnin|Love Thy Neighbor|qid=95330|npc=Halligan Turner|map=Riverglades|mapid=2548|x=41.1|y=62.9|note=West across the river to Turner's Logging Camp: the Peasant Woodpiles around the camp give the wood bundles. Careful: Ghostmaw, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass.
complete|High Stakes|qid=96009|map=Riverglades|mapid=2548|x=41.5|y=62.1|note=Collect 10 Wood Bundle from Peasant Woodpile
goto|Sergeant Riftan|map=Riverglades|mapid=2548|x=30.6|y=49|radius=30|note=Careful: the Western Front is written for level 44 and up. Its Twilight Champions are 43-44 and its Thralls 44, Twilight Enforcers (elites, 45) patrol through the camps, and Overlord Kilgar (46, elite) is for a group only. Below 44, top up on the Eastsea pirates by the port first, or come back with a friend.
turnin|The Western Front|qid=94886|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.7|y=48.9|note=North up the long valley towards Twilight's Shroud: Sergeant Riftan holds a small camp below the Twilight cult's fortress.
accept|No Soldier Left Behind|qid=94888|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.7|y=48.9|note=No Soldier Left Behind
accept|Carving a Path|qid=94889|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.7|y=48.9|note=Carving a Path
accept|A Miner Problem|qid=96015|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.7|y=48.9|note=A Miner Problem
complete|Carving a Path|qid=94889|map=Riverglades|mapid=2548|x=30.8|y=47.8|note=The cult's camps fill the valley north and west of Riftan. Free the captive Farholde Scouts as you find them, and kill a Twilight Thrall for Ashe Amberhall: her soulstone takes it. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. Overlord Kilgar and Executioner Morg (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. Kill 8 Twilight Fanatic; Kill 8 Twilight Corrupter; Kill 8 Twilight Champion
complete|No Soldier Left Behind|qid=94888|map=Riverglades|mapid=2548|x=27.7|y=41.5|note=Farholde Scouts rescued: free five captive Farholde Scouts
complete|A Small Favor|qid=94907|map=Riverglades|mapid=2548|x=26.6|y=47.8|note=Twilight Thrall captured: kill a Twilight Thrall
complete|Saving Marshal Ryan|qid=94887|map=Riverglades|mapid=2548|x=26.2|y=40.8|note=Marshal Ryan lies wounded among the camps at the valley's western edge. Careful: Overlord Kilgar and Executioner Morg (elites, 46) hold the fortress north of him: come at Ryan from the south. Marshal Ryan: find Marshal Ryan and talk to him
turnin|Saving Marshal Ryan|qid=94887|npc=Marshal Ryan|map=Riverglades|mapid=2548|x=26.2|y=40.8
accept|Dying Wish|qid=94892|npc=Marshal Ryan|map=Riverglades|mapid=2548|x=26.2|y=40.8|note=Dying Wish: for Demar Brant in Farholde Keep
complete|A Miner Problem|qid=96015|map=Riverglades|mapid=2548|x=26.6|y=35.6|note=North of the camps the cult works ogre miners in a mine, driven by the Twilight Subjugators. Careful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in, and pull the miners and Subjugators back out to you. Kill 5 Ogre Miner; Kill 5 Twilight Subjugator
turnin|No Soldier Left Behind|qid=94888|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.7|y=48.9
turnin|Carving a Path|qid=94889|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.7|y=48.9
turnin|A Miner Problem|qid=96015|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.7|y=48.9
accept|Bring Me His Head|qid=94890|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.7|y=48.9|note=Overlord Kilgar is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised.
complete|Bring Me His Head|qid=94890|map=Riverglades|mapid=2548|x=26.7|y=44.9|note=Collect Kilgar's Head from Overlord Kilgar
turnin|Bring Me His Head|qid=94890|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.6|y=49.2
accept|News to Farholde|qid=94891|npc=Sergeant Riftan|map=Riverglades|mapid=2548|x=30.6|y=49.2|note=News to Farholde: for Ashe Amberhall
goto|Farholde Keep|map=Riverglades|mapid=2548|x=63|y=83|radius=30|note=The hearthstone is bound at Farholde Keep's inn.
turnin|High Stakes|qid=96009|npc=Bertrand Ironbrow|map=Riverglades|mapid=2548|x=63.3|y=80.6|note=From the inn: Bertrand Ironbrow on the way in, then Demar Brant and Ashe Amberhall in the keep.
turnin|A Small Favor|qid=94907|npc=Ashe Amberhall|map=Riverglades|mapid=2548|x=66.7|y=81.1
turnin|News to Farholde|qid=94891|npc=Ashe Amberhall|map=Riverglades|mapid=2548|x=66.7|y=81.1
turnin|Dying Wish|qid=94892|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81
accept|Delivering Closure|qid=94893|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=Delivering Closure: for Abigail Lawson in Stormwind
accept|The Twilight Threat|qid=94894|npc=Demar Brant|map=Riverglades|mapid=2548|x=66.6|y=81|note=Demar Brant: Kilgar's head for Highlord Bolvar Fordragon in Stormwind Keep
turnin|Something's in the Water|qid=96084|npc=Sister Rowland|map=Riverglades|mapid=2548|x=61.8|y=83.1|note=Sister Rowland, in the cathedral at the keep's south-west corner.
fly|Stormwind|note=Gretchen Mayberry flies to Stormwind. Abigail Lawson waits in the Cathedral Square.
turnin|Delivering Closure|qid=94893|npc=Abigail Lawson|map=Stormwind|mapid=1453|x=50.9|y=54.3
turnin|The Twilight Threat|qid=94894|npc=Highlord Bolvar Fordragon|map=Stormwind|mapid=1453|x=79.5|y=39.1
fly|Stormwind|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID|note=No class trainer stands in the Riverglades, and the Badlands & Hinterlands guide passes none: Gretchen Mayberry flies to Stormwind, where you train before you go on.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=67.9|y=35.7|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID|note=No class trainer stands in the Riverglades: train here in Stormwind before you fly on.
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|radius=30|class=SHAMAN
fly|Ironforge|class=SHAMAN|note=No shaman trainer stands in the Riverglades or in Stormwind, and the Badlands & Hinterlands guide passes none: fly to Ironforge and train there; Thelsamar is a short flight on.
train|Train at your class trainer|map=Dun Morogh|mapid=1426|x=28.8|y=66.2|class=SHAMAN
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|radius=30|note=The next guide starts in the Badlands, south of Loch Modan: fly to Thelsamar. Stormwind's gryphon master stands in the Trade District.
fly|Thelsamar
goto|Thelsamar|map=Loch Modan|mapid=1432|x=35.5|y=48.4|radius=30|note=No flight path to Thelsamar yet: go to Ironforge (by the Deeprun Tram from Stormwind), ride out of its gates east through Dun Morogh and the tunnel into Loch Modan, and on along the road to Thelsamar.
fly|Thelsamar|note=The next guide starts in the Badlands, south of Loch Modan: fly to Thelsamar.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_40_50_02_BADLANDS|title=Badlands & The Hinterlands|bracket=40-50|faction=Alliance|levels=44-45|zone=Badlands|confidence=external|source=polestar|next=LP_40_50_SHENDRALAS
accept|Uldaman Reagent Run|qid=17|npc=Ghak Healtouch|map=Loch Modan|mapid=1432|x=37|y=49.3|note=Ghak Healtouch is below ground in Thelsamar, by the inn, where the flight lands. His mushrooms grow in the Uldaman dig at the Badlands' northern edge, on this guide's loop back north. Ghak Healtouch, below ground
goto|Hammertoe's Digsite|map=Badlands|mapid=1418|x=53.8|y=43.3|era=1|radius=30
accept|Fiery Blaze Enchantments|qid=706|npc=Sigrun Ironhew|map=Badlands|mapid=1418|x=53.7|y=43.6|note=Ride south out of Loch Modan through the pass into the Badlands; Sigrun Ironhew camps at the dig. Fiery Blaze Enchantments: its Black Drake's Heart is a rare drop, so the work and hand-in are optional too
accept|Tremors of the Earth|qid=732|npc=Garek|map=Badlands|mapid=1418|x=61.8|y=54.1|note=Garek camps by himself in Dustwind Gulch, south-east of the digsite.
complete|Murdaloc|qid=739|map=Badlands|mapid=1418|x=49.6|y=66.3|era=1|note=Dorgaron's Pristine Mattock lies in the middle of the Stonevault trogg camp, where Murdaloc walks. Kill Murdaloc; Kill 12 Stonevault Bonesnapper
complete|Safety Checks|qid=97617|map=Badlands|mapid=1418|x=49.3|y=68.3|era=1|note=Collect Pristine Mattock
turnin|Pearl Diving|qid=705|npc=Rigglefuzz|map=Badlands|mapid=1418|x=42.3|y=53.1|note=Rigglefuzz: Blue Pearls from Stranglethorn
note|Rigglefuzz's next quest pays no experience: skip it.
complete|Tremors of the Earth|qid=732|map=Badlands|mapid=1418|x=38.8|y=56.1|era=1|note=Boss Tho'grun does not stay at Camp Boff: he walks a long loop around the Badlands with his guards, from the camp in the west along the south of the zone to about 61,69, north to about 49,49 and back west to the camp. The arrow follows his loop west from here until you meet him. Collect Sign of the Earth from Boss Tho'grun
turnin|Tremors of the Earth|qid=732|npc=Garek|map=Badlands|mapid=1418|x=61.8|y=54.1|note=Ride back east to Dustwind Gulch.
note|Garek's next task is an elite hunt: skip it.
complete|Fiery Blaze Enchantments|qid=706|map=Badlands|mapid=1418|x=69.7|y=53.8|era=1|note=The Scalding Whelps nest in the ravine east of Garek; leave the Scorched Guardians (elite) alone. The Black Drake's Heart drops rarely: take it if it comes while you grind. Collect Black Drake's Heart from Scalding Whelp
turnin|Fiery Blaze Enchantments|qid=706|npc=Sigrun Ironhew|map=Badlands|mapid=1418|x=53.7|y=43.6
turnin|Safety Checks|qid=97617|npc=Dorgaron|map=Badlands|mapid=1418|x=54.5|y=12.9|note=Dorgaron camps at the foot of the pass into Loch Modan, on the way north.
goto|Into Loch Modan|map=Badlands|mapid=1418|x=49.4|y=8|era=1|radius=30
turnin|Murdaloc|qid=739|npc=Prospector Ironband|map=Loch Modan|mapid=1432|x=65.9|y=65.6|note=Ride north through the pass into Loch Modan and east along the south shore to Ironband's camp.
accept|Agmond's Fate|qid=704|npc=Prospector Ironband|map=Loch Modan|mapid=1432|x=65.8|y=65.6
goto|Into Badlands|map=Badlands|mapid=1418|x=49.4|y=8|era=1|radius=30
goto|The Uldaman dig|map=Badlands|mapid=1418|x=37.4|y=14.9|era=1|radius=30
complete|Uldaman Reagent Run|qid=17|map=Badlands|mapid=1418|x=37.5|y=15.1|era=1|note=Back through the pass: the Stonevault troggs dig outside Uldaman at the Badlands' northern edge. The carved urns and the magenta mushroom clusters sit in their caves and tunnels, outside the dungeon itself. Collect 12 Magenta Fungus Cap from Magenta Cap Clusters: Magenta Fungus Cap; below ground
complete|Agmond's Fate|qid=704|map=Badlands|mapid=1418|x=38|y=15.2|era=1|note=Collect 4 Carved Stone Urn: Carved Stone Urn; below ground
goto|Ironband's Excavation Site|map=Badlands|mapid=1418|x=49.4|y=8|era=1|radius=30
turnin|Agmond's Fate|qid=704|npc=Prospector Ironband|map=Loch Modan|mapid=1432|x=65.9|y=65.6|note=Ride back north to Ironband's camp.
turnin|Uldaman Reagent Run|qid=17|npc=Ghak Healtouch|map=Loch Modan|mapid=1432|x=37|y=49.3|note=Ride west along the loch to Thelsamar. Ghak Healtouch, below ground
goto|Thelsamar flight master|map=Loch Modan|mapid=1432|x=33.9|y=50.8|era=1|radius=30
fly|Southshore
turnin|Down the Scarlet Path|qid=1052|npc=Raleigh the Devout|map=Hillsbrad Foothills|mapid=1424|x=51.4|y=58.5|note=Raleigh the Devout preaches by the inn. Raleigh the Devout, upstairs
note|Raleigh's next errand is in the Scarlet Monastery: skip it.
turnin|An Acquaintance in Southshore|qid=95786|npc=Loremaster Dibbs|map=Hillsbrad Foothills|mapid=1424|x=50.4|y=57.1|note=Loremaster Dibbs stands in Southshore, by the inn.
goto|Aerie Peak|map=The Hinterlands|mapid=1425|x=11.8|y=46.8|era=1|radius=30
note|Get the flight path at Aerie Peak|npc=Guthrum Thunderfist|map=The Hinterlands|mapid=1425|x=11.1|y=46|note=Ride north-east out of Southshore on the road into the The Hinterlands; Aerie Peak sits just past the border. Falstad Wildhammer holds court at the top, Gryphon Master Talonaxe tends the aviary and Fraggar Thundermantle stands by the inn.
turnin|To The Hinterlands|qid=1449|npc=Falstad Wildhammer|map=The Hinterlands|mapid=1425|x=11.8|y=46.9
accept|Gryphon Master Talonaxe|qid=1450|npc=Falstad Wildhammer|map=The Hinterlands|mapid=1425|x=11.8|y=46.9
turnin|Gryphon Master Talonaxe|qid=1450|npc=Gryphon Master Talonaxe|map=The Hinterlands|mapid=1425|x=9.6|y=44.5|note=Gryphon Master Talonaxe, inside
accept|Rhapsody Shindigger|qid=1451|npc=Gryphon Master Talonaxe|map=The Hinterlands|mapid=1425|x=9.6|y=44.5
accept|Witherbark Cages|qid=2988|npc=Gryphon Master Talonaxe|map=The Hinterlands|mapid=1425|x=9.6|y=44.5
accept|Troll Necklace Bounty|qid=2880|npc=Fraggar Thundermantle|map=The Hinterlands|mapid=1425|x=14.7|y=44.5|note=Fraggar Thundermantle, inside
turnin|Rhapsody Shindigger|qid=1451|npc=Rhapsody Shindigger|map=The Hinterlands|mapid=1425|x=26.8|y=48.5|note=Rhapsody Shindigger camps on the road east of Aerie Peak.
accept|Rhapsody's Kalimdor Kocktail|qid=1452|npc=Rhapsody Shindigger|map=The Hinterlands|mapid=1425|x=26.8|y=48.5
complete|Witherbark Cages|qid=2988|map=The Hinterlands|mapid=1425|x=32|y=57.3|era=1|note=The first two cages stand together in the Witherbark village south of Rhapsody Shindigger; the third is in the next village to the east. Every Witherbark troll can drop a necklace. Careful: Witch Doctor Ti'ik (49) and his Hexed Larvae (45) keep to the huts of the western village, around 25,64: take the necklaces from the trolls outside. Click Third Witherbark Cage; Click Second Witherbark Cage; Click First Witherbark Cage
complete|Troll Necklace Bounty|qid=2880|map=The Hinterlands|mapid=1425|x=23.1|y=58.5|era=1|note=Collect 5 Troll Tribal Necklace from Witherbark Scalper
turnin|Troll Necklace Bounty|qid=2880|npc=Fraggar Thundermantle|map=The Hinterlands|mapid=1425|x=14.7|y=44.5|note=Fraggar Thundermantle, inside
turnin|Witherbark Cages|qid=2988|npc=Gryphon Master Talonaxe|map=The Hinterlands|mapid=1425|x=9.6|y=44.5|note=Gryphon Master Talonaxe, beside the flight master at the top; inside
note|Talonaxe's next task waits for a later The Hinterlands guide.
goto|Aerie Peak flight master|map=The Hinterlands|mapid=1425|x=11.1|y=46.1|era=1|radius=30
fly|Menethil Harbor
goto|Boat to Theramore|map=Wetlands|mapid=1437|x=5.1|y=63.6|era=1|radius=30
turnin|The Deserters|qid=1287|npc=Captain Garran Vimes|map=Dustwallow Marsh|mapid=1445|x=68.1|y=48.5|note=Captain Garran Vimes, on the top floor
turnin|... and Bugs|qid=1258|npc=Morgan Stern|map=Dustwallow Marsh|mapid=1445|x=66.2|y=45.4|note=Morgan Stern, inside
accept|Whelps are the Worst!|qid=98205|npc=Drazzit Dripvalve|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7|note=Take the road south-west out of Theramore to Mudsprocket, the goblin camp at the edge of the Wyrmbog. Drazzit Dripvalve and Gizzix Grimegurgle stand together in the camp.
accept|Dragon Scales, Post Burnt Tails|qid=98215|npc=Drazzit Dripvalve|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7
accept|Active Ingredient|qid=98231|npc=Gizzix Grimegurgle|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7
complete|Active Ingredient|qid=98231|map=Dustwallow Marsh|mapid=1445|x=46.2|y=80.2|era=1|note=The Wyrmtail grows in the bog east of the camp: gather it first. Then the Searing Hatchlings and Whelps (41-43) and the Firemane dragonkin nest in the bog north and west of Mudsprocket, on the way back; all of them drop the shed scales. Careful: the Firemane Scalebanes and Flamecallers are 43-44 and cast fire: pull them one at a time. Collect 10 Wyrmtail
complete|Whelps are the Worst!|qid=98205|map=Dustwallow Marsh|mapid=1445|x=44.8|y=78.4|era=1|note=Kill 8 Searing Hatchling; Kill 8 Searing Whelp
complete|Dragon Scales, Post Burnt Tails|qid=98215|map=Dustwallow Marsh|mapid=1445|x=44.8|y=78.4|era=1|note=Collect 20 Shed Dark Dragonscale
turnin|Whelps are the Worst!|qid=98205|npc=Drazzit Dripvalve|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7|note=Then ride back north-east to Theramore's flight master.
turnin|Dragon Scales, Post Burnt Tails|qid=98215|npc=Drazzit Dripvalve|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7
turnin|Active Ingredient|qid=98231|npc=Gizzix Grimegurgle|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7
goto|Theramore flight master|map=Dustwallow Marsh|mapid=1445|x=67.5|y=51.2|era=1|radius=30|class=WARLOCK
goto|Ratchet|map=Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30|race=Human|class=WARLOCK
fly|Ratchet|race=Dwarf,Gnome,NightElf,Skyborne|class=WARLOCK|note=From Theramore, ride north into the Barrens to Ratchet, or fly if you know its flight path. Strahad Farsan teaches in the house by the bank.
turnin|Summon Felsteed|qid=4488|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|class=WARLOCK
accept|Summon Felsteed|qid=4490|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|class=WARLOCK
turnin|Summon Felsteed|qid=4490|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|class=WARLOCK
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_40_50_03_FERALAS|title=Feralas|bracket=40-50|faction=Alliance|levels=45-46|zone=Feralas|confidence=external|source=polestar|next=AP_ALLIANCE_40_50_04_TANARIS
goto|Into The Barrens|map=The Barrens|mapid=1413|x=49.5|y=78.4|era=1|radius=30
goto|Thalanaar flight master|map=Feralas|mapid=1444|x=89.5|y=45.9|era=1|radius=30
note|Get the flight path at Thalanaar|npc=Thyssiana|map=Feralas|mapid=1444|x=89.4|y=45.8
goto|Boat to Feathermoon Stronghold|map=Feralas|mapid=1444|x=43.3|y=42.7|era=1|radius=30
note|Get the flight path at Feathermoon|npc=Fyldren Moonfeather|map=Feralas|mapid=1444|x=30.2|y=43.3|note=Feathermoon Stronghold stands on Sardor Isle, off the Forgotten Coast: the boat from the coast's dock crosses to it. Ginro Hearthkindle stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|The Mark of Quality|qid=2821|npc=Pratt McGrubben|map=Feralas|mapid=1444|x=30.6|y=42.7
accept|The Ruins of Solarsal|qid=2866|npc=Shandris Feathermoon|map=Feralas|mapid=1444|x=30.2|y=46.1|note=Shandris Feathermoon, beside him
home|Feathermoon Stronghold|npc=Innkeeper Shyria|map=Feralas|mapid=1444|x=30.9|y=43.4
accept|The Missing Courier|qid=4124|npc=Latronicus Moonspear|map=Feralas|mapid=1444|x=30.3|y=46.1|note=Latronicus Moonspear, at the top of the stronghold
turnin|The Missing Courier|qid=4124|npc=Ginro Hearthkindle|map=Feralas|mapid=1444|x=31.8|y=45.2
accept|The Missing Courier|qid=4125|npc=Ginro Hearthkindle|map=Feralas|mapid=1444|x=31.8|y=45.2
accept|In Search of Knowledge|qid=2939|npc=Troyas Moonbreeze|map=Feralas|mapid=1444|x=31.8|y=45.5|note=Troyas Moonbreeze: his answer waits in Rut'theran Village, later
accept|The High Wilderness|qid=2982|npc=Angelas Moonbreeze|map=Feralas|mapid=1444|x=31.8|y=45.6
turnin|The Ruins of Solarsal|qid=2866|npc=Solarsal Gazebo|map=Feralas|mapid=1444|x=26.2|y=52.3|note=Walk south along the island to the naga ruins; the gazebo stands among them.
accept|Return to Feathermoon Stronghold|qid=2867|npc=Solarsal Gazebo|map=Feralas|mapid=1444|x=26.2|y=52.3|why=Starts at an object: Solarsal Gazebo
turnin|Return to Feathermoon Stronghold|qid=2867|npc=Shandris Feathermoon|map=Feralas|mapid=1444|x=30.2|y=46.1
accept|Against the Hatecrest|qid=3130|npc=Shandris Feathermoon|map=Feralas|mapid=1444|x=30.2|y=46.1
turnin|Against the Hatecrest|qid=3130|npc=Latronicus Moonspear|map=Feralas|mapid=1444|x=30.3|y=46.1
accept|Against the Hatecrest|qid=2869|npc=Latronicus Moonspear|map=Feralas|mapid=1444|x=30.3|y=46.1
complete|Against the Hatecrest|qid=2869|map=Feralas|mapid=1444|x=28.8|y=50.8|era=1|note=Back to the Ruins of Solarsal. Every Hatecrest naga there can drop scales. Collect 10 Hatecrest Naga Scale from Hatecrest Warrior
turnin|Against the Hatecrest|qid=2869|npc=Latronicus Moonspear|map=Feralas|mapid=1444|x=30.3|y=46.1
accept|Against Lord Shalzaru|qid=2870|npc=Latronicus Moonspear|map=Feralas|mapid=1444|x=30.3|y=46.1
note|Lord Shalzaru waits for the end of the mainland loop.
goto|Boat to Forgotten Coast|map=Feralas|mapid=1444|x=31|y=39.8|era=1|radius=30
goto|The courier's boat|map=Feralas|mapid=1444|x=45.4|y=65|era=1|radius=30
turnin|The Missing Courier|qid=4125|npc=Wrecked Row Boat|map=Feralas|mapid=1444|x=45.4|y=65.1|note=Take the boat to the Forgotten Coast and follow the shore south to the wrecked row boat on the beach.
accept|Boat Wreckage|qid=4127|npc=Wrecked Row Boat|map=Feralas|mapid=1444|x=45.4|y=65.1|why=Starts at an object: Wrecked Row Boat
complete|The High Wilderness|qid=2982|map=Feralas|mapid=1444|x=58.4|y=67.5|era=1|note=Ride east to the Gordunni camp in the hills south-east of the yeti valley: Warlocks and Shaman hold the camp, Brutes wander the slopes around it and further north. Careful: the Gordunni Shaman are 44-45 and the Warlocks 43-44, casters a level or two over you here: pull them one at a time from the camp's edge, and take the Brutes (42-43) on the slopes first. Kill 8 Gordunni Shaman; Kill 8 Gordunni Brute; Kill 8 Gordunni Warlock
complete|The Mark of Quality|qid=2821|map=Feralas|mapid=1444|x=55.9|y=58.8|era=1|note=Ride north into the yeti valley. Every Feral Scar yeti can drop a thick hide; Bloodroar the Stalker (level 48) prowls the middle. Collect 10 Thick Yeti Hide from Feral Scar Yeti
complete|Rhapsody's Kalimdor Kocktail|qid=1452|map=Feralas|mapid=1444|x=57.5|y=56.5|era=1|note=Collect 3 Groddoc Liver from Groddoc Ape
complete|Against Lord Shalzaru|qid=2870|map=Feralas|mapid=1444|x=28.5|y=70.5|era=1|note=The Isle of Dread is the island just south of Sardor Isle: swim over. Hatecrest Serpent Guards and Sorceresses hold it; Lord Shalzaru (level 47) waits in the cave at its south end. Pull his guards first. Collect Mysterious Relic from Lord Shalzaru: Mysterious Relic; below ground
turnin|Against Lord Shalzaru|qid=2870|npc=Latronicus Moonspear|map=Feralas|mapid=1444|x=30.3|y=46.1|note=Coming from the south: Latronicus Moonspear and Vestia Moonspear first, then Angelas Moonbreeze beside Ginro Hearthkindle's building, then the stairs. Ginro Hearthkindle stands upstairs in his building: go up inside, the arrow cannot tell the floors apart. Pratt McGrubben is by the flight master, on the way out.
accept|Delivering the Relic|qid=2871|npc=Latronicus Moonspear|map=Feralas|mapid=1444|x=30.3|y=46.1
turnin|Delivering the Relic|qid=2871|npc=Vestia Moonspear|map=Feralas|mapid=1444|x=30.1|y=45.1
turnin|The High Wilderness|qid=2982|npc=Angelas Moonbreeze|map=Feralas|mapid=1444|x=31.8|y=45.6
turnin|Boat Wreckage|qid=4127|npc=Ginro Hearthkindle|map=Feralas|mapid=1444|x=31.8|y=45.2
accept|The Knife Revealed|qid=4129|npc=Ginro Hearthkindle|map=Feralas|mapid=1444|x=31.8|y=45.2
turnin|The Knife Revealed|qid=4129|npc=Quintis Jonespyre|map=Feralas|mapid=1444|x=32.4|y=43.8|note=Quintis Jonespyre, upstairs
accept|Psychometric Reading|qid=4130|npc=Quintis Jonespyre|map=Feralas|mapid=1444|x=32.4|y=43.8
turnin|Psychometric Reading|qid=4130|npc=Ginro Hearthkindle|map=Feralas|mapid=1444|x=31.8|y=45.2
accept|The Woodpaw Gnolls|qid=4131|npc=Ginro Hearthkindle|map=Feralas|mapid=1444|x=31.8|y=45.2
turnin|The Mark of Quality|qid=2821|npc=Pratt McGrubben|map=Feralas|mapid=1444|x=30.6|y=42.7
note|Pratt McGrubben's next order, Improved Quality, wants Rage Scar hides from yetis of 46-49: skip it.
goto|Feathermoon flight master|map=Feralas|mapid=1444|x=30.3|y=43.3|era=1|radius=30
fly|Thalanaar
goto|Forgotten Coast|map=Feralas|mapid=1444|x=43.3|y=42.7|era=1|radius=30|note=You came into Feralas from Shen'dralas, so Thalanaar's flight path is still to learn: take the boat back to the coast and ride east along the road; you pick up the flight path when this guide ends at Thalanaar.
goto|Grimtotem camp|map=Feralas|mapid=1444|x=65.9|y=45.7|era=1|radius=30
accept|Freedom for All Creatures|qid=2969|npc=Kindal Moonweaver|map=Feralas|mapid=1444|x=65.9|y=45.7|note=From Thalanaar ride west along the road to the Grimtotem camp north of it. Kindal Moonweaver waits outside it; free the Sprite Darters from the pen in the middle and keep Kindal Moonweaver and at least six of them alive.
complete|Freedom for All Creatures|qid=2969|note=Save at least 6 Sprite Darters from capture
turnin|Freedom for All Creatures|qid=2969|npc=Kindal Moonweaver|map=Feralas|mapid=1444|x=65.9|y=45.7
accept|Doling Justice|qid=2970|npc=Jer'kai Moonweaver|map=Feralas|mapid=1444|x=65.9|y=45.6
complete|Doling Justice|qid=2970|map=Feralas|mapid=1444|x=66.8|y=46.2|era=1|note=Careful: Namida Grimtotem, an elite of level 43, stands at the camp's north-east edge, around 67,39: pull the Naturalists, Raiders and Shamans away from her. Kill 12 Grimtotem Naturalist; Kill 10 Grimtotem Raider; Kill 6 Grimtotem Shaman
turnin|Doling Justice|qid=2970|npc=Jer'kai Moonweaver|map=Feralas|mapid=1444|x=65.9|y=45.6
accept|Doling Justice|qid=2972|npc=Jer'kai Moonweaver|map=Feralas|mapid=1444|x=65.9|y=45.6|note=for Tyrande in Darnassus: the route takes you there at 47
turnin|The Woodpaw Gnolls|qid=4131|npc=Large Leather Backpacks|map=Feralas|mapid=1444|x=73.3|y=56.3|note=Ride south-east to the Woodpaw gnolls; the courier's backpacks lie in their southern camp, and a parcel inside them starts a delivery to Thalanaar. The Zukk'ash hive is just south: fight down to the pod that holds Raschal, free him and keep him alive on the way out.
accept|The Writhing Deep|qid=4135|npc=Large Leather Backpacks|map=Feralas|mapid=1444|x=73.3|y=56.3|why=Starts at an object: Large Leather Backpacks
note|Collect Undelivered Parcel from Large Leather Backpacks: Undelivered Parcel, from the backpacks|map=Feralas|mapid=1444|x=73.3|y=56.3
accept|Thalanaar Delivery|qid=4281
turnin|The Writhing Deep|qid=4135|npc=Zukk'ash Pod|map=Feralas|mapid=1444|x=72.1|y=63.6|note=Zukk'ash Pod, inside
accept|Freed from the Hive|qid=4265|npc=Zukk'ash Pod|map=Feralas|mapid=1444|x=72.1|y=63.6|why=Starts at an object: Zukk'ash Pod
complete|Freed from the Hive|qid=4265|note=Free Raschal.
level|45|note=Ride west into Feral Scar Vale: its yetis are 43-45. The Rage Scar yetis in the hills to the north are 46-49: leave them. Or, with a group, run the Zul'Farrak dungeon instead. grind on Feral Scar Yeti at Feral Scar Vale, Feralas
complete|Rhapsody's Kalimdor Kocktail|qid=1452|map=Feralas|mapid=1444|x=53.2|y=47.3|era=1|note=Ride north out of Feral Scar Vale: the Ironfur Bears (41-42) at the foot of the High Wilderness drop Rhapsody's last liver. Careful: Ironfur Patriarchs (48-49) and the Rage Scar yetis (46-49) roam the hills further north: stay at their edge. Collect 3 Ironfur Liver from Grizzled Ironfur Bear
accept|Find OOX-22/FE!|qid=2766|note=Only with the distress beacon, a rare drop in Feralas: it starts a quest to find the robot it calls for.
turnin|Find OOX-22/FE!|qid=2766|npc=Homing Robot OOX-22/FE|map=Feralas|mapid=1444|x=53.3|y=55.8|note=The robot sits in a small cave on the north side of Feral Scar Vale, just north-west of the ruins. Escort it to the dock on the Forgotten Coast, where the boat to Feathermoon leaves; its reward waits with Oglethorpe Obnoticus in Booty Bay, on the Hinterlands guide's Booty Bay stop. Careful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock.
accept|Rescue OOX-22/FE!|qid=2767|npc=Homing Robot OOX-22/FE|map=Feralas|mapid=1444|x=53.3|y=55.8
complete|Rescue OOX-22/FE!|qid=2767|note=Escort OOX-22/FE to the dock along the Forgotten Coast
turnin|Freed from the Hive|qid=4265|npc=Ginro Hearthkindle|map=Feralas|mapid=1444|x=31.8|y=45.2|note=Ginro Hearthkindle stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|A Hero's Welcome|qid=4266|npc=Ginro Hearthkindle|map=Feralas|mapid=1444|x=31.8|y=45.2
turnin|A Hero's Welcome|qid=4266|npc=Shandris Feathermoon|map=Feralas|mapid=1444|x=30.2|y=46.1
accept|Rise of the Silithid|qid=4267|npc=Shandris Feathermoon|map=Feralas|mapid=1444|x=30.2|y=46.1|note=Shandris Feathermoon: Rise of the Silithid, for Gracina Spiritmight on the Tanaris guide's Darnassus stop: keep it
accept|The Sunken Temple|qid=3445|npc=Angelas Moonbreeze|map=Feralas|mapid=1444|x=31.8|y=45.6|note=Angelas Moonbreeze in Feathermoon Stronghold sends you to Marvon Rivetseeker at the Broken Pillar in Tanaris, where the Tanaris guide stops for his dig. for Marvon Rivetseeker at the Broken Pillar in Tanaris: keep it
goto|Feathermoon flight master|map=Feralas|mapid=1444|x=30.3|y=43.3|era=1|radius=30
fly|Thalanaar
goto|Thalanaar|map=Feralas|mapid=1444|x=89.5|y=45.9|era=1|radius=30|note=No flight path to Thalanaar yet: take the boat back to the coast and ride east along the road to Thalanaar, on the Thousand Needles border.
turnin|Thalanaar Delivery|qid=4281|npc=Falfindel Waywarder|map=Feralas|mapid=1444|x=89.4|y=45.8|note=Ride north-east to the night elf outpost on the Thousand Needles border. Falfindel Waywarder walks around Thalanaar: look inside the circle on the map
goto|Thalanaar flight master|map=Feralas|mapid=1444|x=89.5|y=45.9|era=1|radius=30
note|Get the flight path at Thalanaar|npc=Thyssiana|map=Feralas|mapid=1444|x=89.4|y=45.8
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_40_50_04_TANARIS|title=Tanaris|bracket=40-50|faction=Alliance|levels=46-48|zone=Tanaris|confidence=external|source=polestar|next=AP_ALLIANCE_40_50_05_THE_HINTERLANDS
goto|Mirage Raceway|map=Thousand Needles|mapid=1441|x=78.1|y=77.1|era=1|radius=30
turnin|The Brassbolts Brothers|qid=2769|npc=Wizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.1|note=The Mirage Raceway lies on the Shimmering Flats in south-east Thousand Needles: Fizzle Brassbolts is in the gnomes' camp beside the track, Pozzik and Zamek by the goblins' camp. With News for Fizzle handed in, Pozzik has work: Pozzik first, then Zamek, who runs off to keep Rizzle busy; then take Rizzle's plans from the gnomes' camp and bring them back to Pozzik.
turnin|News for Fizzle|qid=1137|npc=Fizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.2|note=Fizzle Brassbolts: News for Fizzle, from Martek in the Badlands
accept|Keeping Pace|qid=1190|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
turnin|Zamek's Distraction|qid=1191|npc=Zamek|map=Thousand Needles|mapid=1441|x=79.7|y=77
turnin|Keeping Pace|qid=1190|npc=Rizzle's Unguarded Plans|map=Thousand Needles|mapid=1441|x=77.2|y=77.4
accept|Rizzle's Schematics|qid=1194|npc=Rizzle's Unguarded Plans|map=Thousand Needles|mapid=1441|x=77.2|y=77.4|why=Starts at an object: Rizzle's Unguarded Plans
turnin|Rizzle's Schematics|qid=1194|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
goto|Gadgetzan|map=Tanaris|mapid=1446|x=51.6|y=26.8|era=1|radius=30
turnin|Tran'rek|qid=2864|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=Ride south-east off the Shimmering Flats into Tanaris. Gadgetzan is just inside the border. Tran'rek, north side of town
accept|Thistleshrub Valley|qid=3362|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=Tran'rek: keep it, the Thistleshrub Valley waits for the Un'Goro guide's Gadgetzan landing
accept|Gadgetzan Water Survey|qid=992|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
note|Get the flight path at Gadgetzan|npc=Bera Stonehammer|map=Tanaris|mapid=1446|x=50.9|y=29.4
accept|The Thirsty Goblin|qid=2605|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6|note=Marin Noggenfogger: keep it for the same landing
accept|Wastewander Justice|qid=1690|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=Chief Engineer Bilgewhizzle, by the water tower
accept|Water Pouch Bounty|qid=1707|npc=Spigot Operator Luglunket|map=Tanaris|mapid=1446|x=52.4|y=28.4|note=Spigot Operator Luglunket, next to him
home|Gadgetzan|npc=Innkeeper Fizzgrimble|map=Tanaris|mapid=1446|x=52.4|y=27.9
accept|The Dunemaul Compound|qid=5863|npc=Andi Lynn|map=Tanaris|mapid=1446|x=52.7|y=27.4|note=Andi Lynn: keep it, the Dunemaul Compound waits for the same landing
accept|Handle With Care|qid=3022|npc=Curgle Cranklehop|map=Tanaris|mapid=1446|x=52.3|y=26.9|note=Curgle Cranklehop: his crate goes to Rut'theran Village, later
accept|Scarab Shells|qid=2865|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=For your Zul'Farrak run, later in this guide: Tran'rek wants scarab shells, Chief Engineer Bilgewhizzle, by the water tower, his Divino-matic Rod back, and Trenton Lighthammer Troll Temper from the Sandfury trolls.
accept|Divino-matic Rod|qid=2768|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
accept|Troll Temper|qid=3042|npc=Trenton Lighthammer|map=Tanaris|mapid=1446|x=51.4|y=28.7
accept|Pirate Hats Ahoy!|qid=8365|npc=Haughty Modiste|map=Tanaris|mapid=1446|x=66.5|y=22.3|note=Ride east across the dunes to the goblin harbour on the north-east coast.
accept|WANTED: Andre Firebeard|qid=2875|npc=Wanted Poster|map=Tanaris|mapid=1446|x=66.8|y=22.3|why=Starts at an object: Wanted Poster|note=The Wanted poster beside him
accept|WANTED: Caliph Scorpidsting|qid=2781|npc=Wanted Poster|map=Tanaris|mapid=1446|x=66.8|y=22.3|why=Starts at an object: Wanted Poster|note=The same poster: Caliph Scorpidsting comes much later, after Gadgetzan
accept|Southsea Shakedown|qid=8366|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9|note=Security Chief Bilgewhizzle, inside
accept|Dunemaul Dues|qid=97530|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9|note=Security Chief Bilgewhizzle: Dunemaul Dues, the bangles come from the ogres on your way south
turnin|Stoley's Debt|qid=2872|npc=Stoley|map=Tanaris|mapid=1446|x=67|y=23.9|note=Stoley, in the port's tavern; inside
accept|Stoley's Shipment|qid=2873|npc=Stoley|map=Tanaris|mapid=1446|x=67|y=23.9
complete|Wastewander Justice|qid=1690|map=Tanaris|mapid=1446|x=63.9|y=29.1|era=1|note=Ride back west toward Gadgetzan. The Wastewander bandits and thieves hold the dunes on the way; any of them can carry a water pouch. Careful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen. Kill 10 Wastewander Thief; Kill 10 Wastewander Bandit
complete|Water Pouch Bounty|qid=1707|map=Tanaris|mapid=1446|x=63.9|y=29.1|era=1|note=Collect 5 Wastewander Water Pouch from Wastewander Shadow Mage
turnin|Water Pouch Bounty|qid=1707|npc=Spigot Operator Luglunket|map=Tanaris|mapid=1446|x=52.4|y=28.4
turnin|Wastewander Justice|qid=1690|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
accept|More Wastewander Justice|qid=1691|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
complete|More Wastewander Justice|qid=1691|map=Tanaris|mapid=1446|x=58.9|y=35.9|era=1|note=The tougher Wastewander rogues, shadow mages and assassins camp south-east of Gadgetzan, south of the bandits. Leave Caliph Scorpidsting in the middle of the southern camp for later. Careful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp. Kill 10 Wastewander Shadow Mage; Kill 8 Wastewander Rogue; Kill 6 Wastewander Assassin
note|Collect 5 Wastewander Water Pouch from Wastewander Shadow Mage|map=Tanaris|mapid=1446|x=58.9|y=35.9|era=1
complete|Southsea Shakedown|qid=8366|map=Tanaris|mapid=1446|x=70.5|y=43|era=1|note=Follow the coast south to the pirate cove. Southsea pirates crowd the beach and the boats: work along the edge and pull one at a time. Andre Firebeard stands on the far side; Stoley's stolen cargo lies in the camp. Careful: Two or three pirates stand with Andre Firebeard, and many more pirates from the town join the fight once it starts. Kill 10 Southsea Pirate; Kill 10 Southsea Freebooter; Kill 10 Southsea Swashbuckler; Kill 10 Southsea Dock Worker
complete|Pirate Hats Ahoy!|qid=8365|map=Tanaris|mapid=1446|x=70.5|y=43|era=1|note=Collect 20 Southsea Pirate Hat from Southsea Pirate
complete|Stoley's Shipment|qid=2873|map=Tanaris|mapid=1446|x=72.1|y=46.7|era=1|note=Collect Stoley's Shipment from Stolen Cargo: Stoley's Shipment; upstairs
complete|WANTED: Andre Firebeard|qid=2875|map=Tanaris|mapid=1446|x=73.4|y=47.1|era=1|note=Collect Firebeard's Head from Andre Firebeard
turnin|Stoley's Shipment|qid=2873|npc=Stoley|map=Tanaris|mapid=1446|x=67|y=23.9|note=Stoley, inside
accept|Deliver to MacKinley|qid=2874|npc=Stoley|map=Tanaris|mapid=1446|x=67|y=23.9|note="Sea Wolf" MacKinley in Booty Bay: the route takes you there at the end of the Hinterlands guide, keep it
turnin|WANTED: Andre Firebeard|qid=2875|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9|note=Security Chief Bilgewhizzle, inside
turnin|Southsea Shakedown|qid=8366|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9
turnin|Pirate Hats Ahoy!|qid=8365|npc=Haughty Modiste|map=Tanaris|mapid=1446|x=66.5|y=22.3
accept|Ship Schedules|qid=2876|note=Only if a Southsea pirate gave you a Ship Schedule: it starts a quest for Security Chief Bilgewhizzle, inside, where you stand.
turnin|Ship Schedules|qid=2876|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9|note=Security Chief Bilgewhizzle, inside
note|Collect 5 Wastewander Water Pouch from Wastewander Shadow Mage|map=Tanaris|mapid=1446|x=63.9|y=29.1|era=1|note=Careful: Thieves cast Disarm. Rogues stay hidden with Sneak. Assassins use Execute when your health is at 20% or lower.
turnin|Water Pouch Bounty|qid=1878|npc=Spigot Operator Luglunket|map=Tanaris|mapid=1446|x=52.4|y=28.4
turnin|More Wastewander Justice|qid=1691|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
complete|Gadgetzan Water Survey|qid=992|map=Tanaris|mapid=1446|x=39.9|y=28.4|era=1|note=The pool is in the Sandfury troll camp at Sandsorrow Watch, north-west of Gadgetzan; the trolls stand close, so pull the nearest first. Careful: tapping the pool brings Scarabs (level 44-47) out of the sand to attack you: tap it, then step away from the trolls and fight the Scarabs one by one. Use Untapped Dowsing Widget: Gives the Tapped Dowsing Widget
goto|Zul'Farrak|map=Tanaris|mapid=1446|x=38.7|y=20.1|era=1|radius=30|note=Zul'Farrak is a dungeon for a group of five; its quests here are level 45 to 47. Its gate lies about 400 yards north of the pool. Inside: the Scarabs drop the shells, every Sandfury troll can drop Troll Temper, and Sergeant Bly carries the Divino-matic Rod.
complete|Scarab Shells|qid=2865|map=Tanaris|mapid=1446|x=38.7|y=20.1|era=1|note=Uncracked Scarab Shell: Scarab Shells: the Scarabs, inside
complete|Troll Temper|qid=3042|map=Tanaris|mapid=1446|x=38.7|y=20.1|era=1|note=Troll Temper: Troll Temper: the Sandfury trolls, inside
complete|Divino-matic Rod|qid=2768|map=Tanaris|mapid=1446|x=38.7|y=20.1|era=1|note=Divino-matic Rod: Divino-matic Rod: Sergeant Bly, inside
turnin|Gadgetzan Water Survey|qid=992|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
accept|Noxious Lair Investigation|qid=82|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5|note=keep it: the Noxious Lair's Centipaar (48-50) wait for the Un'Goro guide's Gadgetzan landing at about 49.5
turnin|Scarab Shells|qid=2865|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=Your Zul'Farrak scarab shells: Tran'rek, on the north side of town.
turnin|Divino-matic Rod|qid=2768|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=The Divino-matic Rod: Chief Engineer Bilgewhizzle, by the water tower.
turnin|Troll Temper|qid=3042|npc=Trenton Lighthammer|map=Tanaris|mapid=1446|x=51.4|y=28.7|note=The Troll Temper: Trenton Lighthammer, in town.
accept|Gahz'ridian|qid=3161|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9|note=The dig camp is at the Broken Pillar, to the south. Marvon Rivetseeker's detector helm shows the Gahz'ridian mounds, which lie thick in the sand around the camp and south-west toward the ogres.
turnin|The Sunken Temple|qid=3445|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9|note=Marvon Rivetseeker: The Sunken Temple, from Angelas in Feathermoon
accept|The Stone Circle|qid=3444|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9|note=Marvon Rivetseeker: the Stone Circle is in Ratchet, on the Un'Goro guide's flight to Gadgetzan, which hands it in here: keep it
note|Equip Gahz'ridian Detector
complete|Gahz'ridian|qid=3161|map=Tanaris|mapid=1446|x=52.3|y=45.3|era=1|note=Collect 30 Gahz'ridian Ornament from Gahz'ridian
turnin|Gahz'ridian|qid=3161|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9
complete|Rhapsody's Kalimdor Kocktail|qid=1452|map=Tanaris|mapid=1446|x=43.5|y=40.6|era=1|note=Collect 3 Roc Gizzard from Fire Roc
complete|Dunemaul Dues|qid=97530|map=Tanaris|mapid=1446|x=40.5|y=50.6|era=1|note=Ride south-west to the ogre compound and keep to its south end; the compound's quest waits for the Un'Goro guide. Why the grind to 47: Tooga waits at the edge of the Thistleshrub Valley (mobs of 48-50). Grind it on the Dunemaul Ogres (45-46) at the compound's south end, the safer camp, not on the Brutes and Enforcers (46-48) inside. Collect Brilliantly Polished Bangle from Dunemaul Brute: Brilliantly Polished Bangle, from any Dunemaul ogre
level|47|note=grind on Dunemaul Ogre, at the compound's south end
accept|Tooga's Quest|qid=1560|npc=Tooga|map=Tanaris|mapid=1446|x=28.6|y=67.4|era=1|note=The little turtle Tooga wanders the west edge of the Thistleshrub Valley between several spots: the arrow goes from one to the next until you find him. Take him from the edge and leave the Thistleshrubs (48-50) alone.
complete|Tooga's Quest|qid=1560|map=Tanaris|mapid=1446|x=66.6|y=25.7|era=1|note=Lead Tooga home to his wife Torta, by the water just east of Steamwheedle Port: he walks slowly and the desert's beasts go for him, so keep him alive. Lead Tooga to Torta
turnin|Tooga's Quest|qid=1560|npc=Torta|map=Tanaris|mapid=1446|x=66.5|y=25.7
accept|Oasis|qid=97540|npc=Tooga|map=Tanaris|mapid=1446|x=66.4|y=25.8|note=Tooga, beside her: Oasis
turnin|Oasis|qid=97540|npc=Tooga|map=Tanaris|mapid=1446|x=66.4|y=25.8
turnin|Dunemaul Dues|qid=97530|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9|note=From Torta, Steamwheedle Port is just west along the shore. Security Chief Bilgewhizzle, inside
complete|WANTED: Caliph Scorpidsting|qid=2781|map=Tanaris|mapid=1446|x=61.8|y=38.2|era=1|note=Ride south-east to Waterspring Field. Caliph Scorpidsting stands in the middle of the southern Wastewander camp: clear around him first. Careful: Two stealthed Wastewander Rogues travel with him wherever he goes. At his spawn camp, two shadowmages and their minions are close enough to join a fight with him. Out by the towers you can fight him without them. Collect Caliph Scorpidsting's Head from Caliph Scorpidsting
turnin|WANTED: Caliph Scorpidsting|qid=2781|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
goto|Gadgetzan flight master|map=Tanaris|mapid=1446|x=51|y=29.3|era=1|radius=30|note=Darnassus first, while you are on this side of the sea: Troyas' answer, Curgle Cranklehop's crate, Tyrande and the soil errand, then the boat from Auberdine to Menethil Harbor and the gryphon to Aerie Peak.
fly|Auberdine
goto|Rut'theran Village flight master|map=Teldrassil|mapid=1438|x=58.4|y=93.9|era=1|radius=30|note=Take the boat from Auberdine's dock to Rut'theran Village; Vesprystus, the hippogryph master, stands on the rise just east of the landing: learn the flight path on the way up to the village.
note|Get the flight path at Rut'theran Village|npc=Vesprystus|map=Teldrassil|mapid=1438|x=58.4|y=93.9
turnin|In Search of Knowledge|qid=2939|npc=Daryn Lightwind|map=Teldrassil|mapid=1438|x=55.4|y=92.2|note=Daryn Lightwind stands upstairs, above Erelas Ambersky: go up inside, the arrow cannot tell the floors apart.
note|Daryn Lightwind's next errand goes to Tanaris: skip it.
turnin|Handle With Care|qid=3022|npc=Erelas Ambersky|map=Teldrassil|mapid=1438|x=55.5|y=92.2
accept|Favored of Elune?|qid=3661|npc=Erelas Ambersky|map=Teldrassil|mapid=1438|x=55.5|y=92.2|note=Erelas Ambersky: the feathers lie in the Hinterlands, next
accept|Feralas: A History|qid=2940|npc=Feralas: A History|map=Teldrassil|mapid=1438|x=55.3|y=91.4|why=Starts at an object: Feralas: A History|note=the book on her table
turnin|Feralas: A History|qid=2940|npc=Daryn Lightwind|map=Teldrassil|mapid=1438|x=55.4|y=92.2
accept|The Borrower|qid=2941|npc=Daryn Lightwind|map=Teldrassil|mapid=1438|x=55.4|y=92.2
goto|Portal to Darnassus|map=Teldrassil|mapid=1438|x=55.9|y=89.3|era=1|radius=30
turnin|Doling Justice|qid=2972|npc=Tyrande Whisperwind|map=Darnassus|mapid=1457|x=39|y=81.3|note=Step through the portal into Darnassus. The Temple of the Moon is in the south of the city.
turnin|Rise of the Silithid|qid=4267|npc=Gracina Spiritmight|map=Darnassus|mapid=1457|x=42|y=85.3
turnin|Velinde Starsong|qid=1037|npc=Thyn'tel Bladeweaver|map=Darnassus|mapid=1457|x=61.6|y=39.6
accept|Assisting Arch Druid Staghelm|qid=3763|npc=Innkeeper Saelienne|map=Darnassus|mapid=1457|x=67.1|y=16.2
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30
turnin|Assisting Arch Druid Staghelm|qid=3763|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6|note=Arch Druid Fandral Staghelm, at the top of the tree
train|Train at your class trainer|map=Darnassus|mapid=1457|x=35.4|y=8.4|class=DRUID
accept|Un'Goro Soil|qid=3764|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6|note=the soil comes from Un'Goro Crater, later
goto|Portal to Teldrassil|map=Darnassus|mapid=1457|x=29.1|y=41.2|era=1|radius=30
goto|Rut'theran Village flight master|map=Teldrassil|mapid=1438|x=58.4|y=93.9|era=1|radius=30
fly|Auberdine
goto|Boat to Menethil Harbor|map=Darkshore|mapid=1439|x=32.4|y=43.9|era=1|radius=30
goto|Menethil Harbor flight master|map=Wetlands|mapid=1437|x=9.5|y=59.7|era=1|radius=30
fly|Aerie Peak
goto|Menethil Harbor flight master|map=Wetlands|mapid=1437|x=9.5|y=59.7|era=1|radius=30
fly|Southshore
goto|Aerie Peak|map=Hinterlands|mapid=1425|x=11.8|y=46.8|era=1|radius=30|note=No flight path to Aerie Peak yet: ride north-east out of Southshore on the road into the Hinterlands; Aerie Peak sits just past the border.
note|Get the flight path at Aerie Peak|npc=Guthrum Thunderfist|map=Hinterlands|mapid=1425|x=11.1|y=46
accept|The Altar of Zul|qid=2989|npc=Gryphon Master Talonaxe|map=Hinterlands|mapid=1425|x=9.6|y=44.5|note=Gryphon Master Talonaxe, beside the flight master
accept|Skulk Rock Clean-up|qid=2877|npc=Fraggar Thundermantle|map=Hinterlands|mapid=1425|x=14.7|y=44.5|note=Fraggar Thundermantle, inside
accept|Fledgling Rescue|qid=86620|npc=Gryphon Master Talonaxe|map=Hinterlands|mapid=1425|x=9.6|y=44.5|note=Gryphon Master Talonaxe: Fledgling Rescue, the eggs in the hills just east of Aerie Peak
accept|Repurposed Totems|qid=86616|npc=Farseer Maret Firetend|map=Hinterlands|mapid=1425|x=14.3|y=42.6|note=Farseer Maret Firetend, just east of the aviary: Repurposed Totems, from the Altar of Zul's Soothsayers
goto|Rhapsody Shindigger|map=Hinterlands|mapid=1425|x=26.9|y=48.6|era=1|radius=30
turnin|Rhapsody's Kalimdor Kocktail|qid=1452|npc=Rhapsody Shindigger|map=Hinterlands|mapid=1425|x=26.8|y=48.5
accept|Rhapsody's Tale|qid=1469|npc=Rhapsody Shindigger|map=Hinterlands|mapid=1425|x=26.8|y=48.5
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_40_50_05_THE_HINTERLANDS|title=The Hinterlands & Stranglethorn Vale|bracket=40-50|faction=Alliance|levels=47-48|zone=The Hinterlands|confidence=external|source=polestar|next=AP_ALLIANCE_40_50_06_SEARING_GORGE
goto|The Altar of Zul|map=The Hinterlands|mapid=1425|x=49|y=68.7|era=1|radius=30|note=Ride south-east to the Altar of Zul, the stepped Vilebranch temple in the south of the The Hinterlands, and climb to the top. Qiaga and Morta'gya the Keeper (elite, 50) stand up there: touch the top and come straight back down. Careful: Elite trolls guard the top platform, including Qiaga the Keeper and Morta'gya the Keeper, along with several Vilebranch Soothsayers. The soothsayers cast spells and are linked to the rest of the group.
complete|The Altar of Zul|qid=2989|map=The Hinterlands|mapid=1425|x=49|y=68.7|era=1|note=Search the Altar of Zul
complete|Repurposed Totems|qid=86616|map=The Hinterlands|mapid=1425|x=45.3|y=66.7|era=1|note=The Vilebranch Soothsayers (46-47) walk the ground around the foot of the Altar of Zul: their totems are for Maret Firetend, and more Vilebranch Totems lie on the ground among them: pick those up too. Careful: Qiaga the Keeper and Morta'gya the Keeper (50, elites) stand on the altar's south-east side: take the Soothsayers on its west side, away from them, and stay off the altar. Collect 12 Vilebranch Totem
complete|Skulk Rock Clean-up|qid=2877|map=The Hinterlands|mapid=1425|x=48.9|y=55.4|era=1|note=Ride north to Skulk Rock in the middle of the The Hinterlands. Green Sludges and Jade Oozes crawl all around it. Careful: Panthers move around the area in stealth. Kill 10 Green Sludge; Kill 10 Jade Ooze
accept|Find OOX-09/HL!|qid=485|note=Only with the distress beacon, a rare drop in the The Hinterlands: it starts a quest to find the robot it calls for.
turnin|Find OOX-09/HL!|qid=485|npc=Homing Robot OOX-09/HL|map=The Hinterlands|mapid=1425|x=49.3|y=37.7|note=The robot sits at the head of the river west of Skulk Rock. Escort it east to the shore beyond the Overlook Cliffs, then ride back west for Aerie Peak; its reward waits with Oglethorpe Obnoticus in Booty Bay, later in this guide. Careful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand.
accept|Rescue OOX-09/HL!|qid=836|npc=Homing Robot OOX-09/HL|map=The Hinterlands|mapid=1425|x=49.3|y=37.7
complete|Rescue OOX-09/HL!|qid=836|note=Escort OOX-09/HL to the shoreline beyond Overlook Cliff
complete|Favored of Elune?|qid=3661|map=The Hinterlands|mapid=1425|x=60.2|y=43.8|era=1|note=Erelas Ambersky's Wildkin Feathers lie on the ground across the The Hinterlands, south and east of Aerie Peak, where the owlbeasts roam: pick them up as you ride between the altar and Skulk Rock. Collect 15 Wildkin Feather
complete|Fledgling Rescue|qid=86620|map=The Hinterlands|mapid=1425|x=16.5|y=50|era=1|note=On the way back to Aerie Peak: the lost gryphon eggs lie in the hills just east of the aviary. Collect 6 Lost Gryphon Egg
turnin|Troll Necklace Bounty|qid=2881|npc=Fraggar Thundermantle|map=The Hinterlands|mapid=1425|x=14.7|y=44.5|note=Inside
turnin|Skulk Rock Clean-up|qid=2877|npc=Fraggar Thundermantle|map=The Hinterlands|mapid=1425|x=14.7|y=44.5
turnin|The Altar of Zul|qid=2989|npc=Gryphon Master Talonaxe|map=The Hinterlands|mapid=1425|x=9.6|y=44.5|note=Gryphon Master Talonaxe, inside
accept|Thadius Grimshade|qid=2990|npc=Gryphon Master Talonaxe|map=The Hinterlands|mapid=1425|x=9.6|y=44.5|note=for Thadius Grimshade at Nethergarde Keep: the Burning Steppes guide hands it in
turnin|Fledgling Rescue|qid=86620|npc=Gryphon Master Talonaxe|map=The Hinterlands|mapid=1425|x=9.6|y=44.5
turnin|Repurposed Totems|qid=86616|npc=Farseer Maret Firetend|map=The Hinterlands|mapid=1425|x=14.3|y=42.6|note=Farseer Maret Firetend, just east of the aviary
goto|Aerie Peak flight master|map=The Hinterlands|mapid=1425|x=11.1|y=46.1|era=1|radius=30
fly|Ironforge
train|Train at your class trainer|map=Alterac Mountains|mapid=1416|x=84.5|y=80.3|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
home|Ironforge|npc=Innkeeper Firebrew|map=Ironforge|mapid=1455|x=18.4|y=51.5|note=Set your hearth at the Stonefire Tavern: the Searing Gorge guide starts with the hearth back here and the gryphon to Thelsamar.
goto|Tram to Stormwind|map=Ironforge|mapid=1455|x=78|y=51.4|era=1|radius=30
turnin|Rhapsody's Tale|qid=1469|npc=Brohann Caskbelly|map=Stormwind|mapid=1453|x=69.5|y=40.6
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.7|era=1|radius=30
fly|Booty Bay
turnin|Deliver to MacKinley|qid=2874|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor
accept|Voodoo Dues|qid=609|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1
accept|The Bloodsail Buccaneers|qid=604|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9|note=Fleet Master Seahorn, top floor
accept|Akiris by the Bundle|qid=617|npc=Privateer Bloads|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.8
accept|Zanzil's Secret|qid=621|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Crank Fizzlebub, inside
accept|Stranglethorn Fever|qid=348|npc=Fin Fizracket|map=Stranglethorn Vale|mapid=1434|x=27.6|y=76.7|note=Group quest: Stranglethorn Fever ends at Witch Doctor Unbagwa in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then Mokk the Savage (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along. Fin Fizracket, beside the inn
turnin|Rescue OOX-22/FE!|qid=2767|npc=Oglethorpe Obnoticus|map=Stranglethorn Vale|mapid=1434|x=28.3|y=76.3|note=Only if you escorted the Feralas robot: its reward waits with Oglethorpe Obnoticus here in Booty Bay.
turnin|Rescue OOX-09/HL!|qid=836|npc=Oglethorpe Obnoticus|map=Stranglethorn Vale|mapid=1434|x=28.3|y=76.3|note=Only if you escorted the The Hinterlands robot: Oglethorpe Obnoticus has its reward too.
complete|The Bloodsail Buccaneers|qid=604|map=Stranglethorn Vale|mapid=1434|x=29.5|y=80.8|era=1|note=The charts and orders lie in the pirate camp on the Wild Shore, just south of Booty Bay; its Swashbucklers walk the shore. The Warlocks and Swashbucklers (41-43) are under you now. Collect Bloodsail Charts; Collect Bloodsail Orders; Kill 10 Bloodsail Swashbuckler
turnin|The Bloodsail Buccaneers|qid=604|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9|note=Fleet Master Seahorn, top floor
accept|The Bloodsail Buccaneers|qid=608|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9
complete|The Bloodsail Buccaneers|qid=608|map=Stranglethorn Vale|mapid=1434|x=32.9|y=88.2|era=1|note=The three Bloodsail ships lie at anchor off the coast just south of Booty Bay: Captain Stillwater (45) and Captain Keelhaul (46) on the nearer decks, Fleet Master Firallon (48) on the flagship, each with a crew of 42-45 pirates. Swim out, clear each deck from the edge and pull one at a time. Kill Captain Stillwater; Kill Captain Keelhaul; Kill Fleet Master Firallon
turnin|The Bloodsail Buccaneers|qid=608|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9|note=Fleet Master Seahorn, top floor
complete|Akiris by the Bundle|qid=617|map=Stranglethorn Vale|mapid=1434|x=28.2|y=64.4|era=1|note=Leave town by the tunnel and ride north along the coast past the Bloodsail camp: the naga comb the beaches beyond it and drop the reeds. Collect 10 Akiris Reed from Naga Explorer
complete|Zanzil's Secret|qid=621|map=Stranglethorn Vale|mapid=1434|x=34.4|y=52.2|era=1|note=Ride on north along the coast to Zanzil's village. Every Zanzil follower can drop the mixture; Chucky "Ten Thumbs" walks the south of the camp. Collect 12 Zanzil's Mixture from Zanzil Hunter
complete|Voodoo Dues|qid=609|map=Stranglethorn Vale|mapid=1434|x=40|y=58.2|era=1|note=Collect Chucky's Huge Ring from Chucky "Ten Thumbs"
complete|Voodoo Dues|qid=609|map=Stranglethorn Vale|mapid=1434|x=35.3|y=51.3|era=1|note=Maury "Club Foot" Wilkins and Jon-Jon the Crow stand together in the hills just north of Zanzil's village. Collect Maury's Clubbed Foot from Maury "Club Foot" Wilkins; Collect Jon-Jon's Golden Spyglass from Jon-Jon the Crow: Jon-Jon's Golden Spyglass, from Jon-Jon the Crow
note|Collect 10 Gorilla Fang from Elder Mistvale Gorilla|map=Stranglethorn Vale|mapid=1434|x=32.4|y=58|era=1|note=Ride back south-east to the Mistvale gorilla hills above Booty Bay. Witch Doctor Unbagwa sits among the gorillas: take ten Gorilla Fangs from the Elder Mistvale Gorillas first.
turnin|Stranglethorn Fever|qid=349|npc=Witch Doctor Unbagwa|map=Stranglethorn Vale|mapid=1434|x=35.2|y=60.5|note=Hand in the fangs and stay: three waves of gorillas come, Mokk the Savage last. Careful: three waves of gorillas come one after another with little rest between, then Mokk the Savage. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy. Witch Doctor Unbagwa, inside Spirit Den
complete|Stranglethorn Fever|qid=348|map=Stranglethorn Vale|mapid=1434|x=35|y=60.9|era=1|note=Collect Heart of Mokk from Mokk the Savage
turnin|Akiris by the Bundle|qid=617|npc=Privateer Bloads|map=Stranglethorn Vale|mapid=1434|x=27.4|y=77|note=Ride back down to town.
accept|Akiris by the Bundle|qid=623|npc=Privateer Bloads|map=Stranglethorn Vale|mapid=1434|x=27.4|y=77|note=for Privateer Groy in Theramore: keep it, the Un'Goro guide lands there
note|Crank Fizzlebub's next Zanzil errand starts in Thousand Needles: skip it.
turnin|Zanzil's Secret|qid=621|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Crank Fizzlebub, inside
note|MacKinley's next task sends you after elite ogres: skip it.
turnin|Voodoo Dues|qid=609|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor
turnin|Stranglethorn Fever|qid=348|npc=Fin Fizracket|map=Stranglethorn Vale|mapid=1434|x=27.6|y=76.7|note=Fin Fizracket, by the inn
note|Collect Monogrammed Sash from Mok'rash|map=Stranglethorn Vale|mapid=1434|x=23.3|y=72.1|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. The Monogrammed Sash needs a group of 2. Skip it if you are alone: the route has you grind the XP back.
accept|The Monogrammed Sash|qid=8552
turnin|The Monogrammed Sash|qid=8552|npc=Captain Hecklebury Smotts|map=Stranglethorn Vale|mapid=1434|x=26.6|y=73.6
accept|The Captain's Cutlass|qid=8553|npc=Captain Hecklebury Smotts|map=Stranglethorn Vale|mapid=1434|x=26.6|y=73.6
turnin|The Captain's Cutlass|qid=8553|npc=Sprogger|map=Stranglethorn Vale|mapid=1434|x=26.7|y=73.7
accept|Facing Negolash|qid=8554|npc=Sprogger|map=Stranglethorn Vale|mapid=1434|x=26.7|y=73.7
note|Buy 5 Junglevine Wine from Nixxrax Fillamug|map=Stranglethorn Vale|mapid=1434|x=27|y=77.3|note=Negolash comes only for his food: hand in Enticing Negolash at Captain Smotts' ruined lifeboat on the shore south-east of Booty Bay, with 10 Barbecued Buzzard Wings and 5 Junglevine Wine, and he comes to the boat. Nixxrax Fillamug, the food and drink vendor at the inn, sells the wine. The wings are a cook's dish: if you don't cook, bring them from the Auction House. Junglevine Wine, Nixxrax Fillamug
note|Buy 10 Barbecued Buzzard Wing at the auction house|map=Stormwind|mapid=1453|x=60.9|y=71.5|note=Barbecued Buzzard Wing: in your bags already if you cook
turnin|Enticing Negolash|qid=619|npc=Ruined Lifeboat|map=Stranglethorn Vale|mapid=1434|x=32.4|y=81.9|note=Ruined Lifeboat: the food goes in, Negolash comes
complete|Facing Negolash|qid=8554|map=Stranglethorn Vale|mapid=1434|x=32.5|y=81.6|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Negolash (level 52 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back. Collect Smotts' Cutlass from Negolash
turnin|Facing Negolash|qid=8554|npc=Captain Hecklebury Smotts|map=Stranglethorn Vale|mapid=1434|x=26.6|y=73.6
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_40_50_06_SEARING_GORGE|title=Searing Gorge|bracket=40-50|faction=Alliance|levels=48-49|zone=Searing Gorge|confidence=external|source=polestar|next=AP_ALLIANCE_40_50_07_UN_GORO_CRATER
fly|Thelsamar
goto|Into Searing Gorge|map=Searing Gorge|mapid=1427|x=76.6|y=56.7|era=1|radius=30
goto|The Grimesilt outhouse|map=Searing Gorge|mapid=1427|x=65.6|y=62.2|era=1|radius=30
accept|Caught!|qid=4449|npc=Wooden Outhouse|map=Searing Gorge|mapid=1427|x=65.7|y=62.1|why=Starts at an object: Wooden Outhouse|note=From Thelsamar ride south into the Badlands, then west past the Horde town of Kargath (give it room) and up the trail into Searing Gorge: the Grimesilt Dig Site is just inside, in the south-east. The prisoner in the wooden outhouse wants 15 Silk Cloth and eight dead Dark Iron Geologists from the dig site around it. The outhouse also opens with the key, if you found one.
complete|Caught!|qid=4449|map=Searing Gorge|mapid=1427|x=63.9|y=60.4|era=1|note=Kill 8 Dark Iron Geologist; Collect 15 Silk Cloth from Dark Iron Geologist
turnin|Caught!|qid=4449|npc=Wooden Outhouse|map=Searing Gorge|mapid=1427|x=65.4|y=62
note|The prisoner's next task, Ledger from Tanaris, sends you to the Swamp of Sorrows and Dustwallow Marsh: skip it.
goto|Dark Iron Geologist|map=Searing Gorge|mapid=1427|x=63.3|y=60.6|era=1|radius=30|note=If you skipped The Monogrammed Sash or Facing Negolash, grind here to level 48.27 to stay on the route's plan.
level|48|note=grind on Dark Iron Geologist
accept|Suntara Stones|qid=3367|npc=Dorius Stonetender|map=Searing Gorge|mapid=1427|x=63.7|y=61|note=Dorius stands by the road beside the Grimesilt Dig Site. The escort runs north-east to Dustfire Valley, and the Singed Letter he leaves on the road takes the hand-in.
complete|Suntara Stones|qid=3367|note=Dorius Escort
turnin|Suntara Stones|qid=3367|npc=Singed Letter|map=Searing Gorge|mapid=1427|x=74.5|y=19.6
accept|Suntara Stones|qid=3368|npc=Singed Letter|map=Searing Gorge|mapid=1427|x=74.5|y=19.6|why=Starts at an object: Singed Letter|note=For Curator Thorius in Ironforge, at the end of this guide
note|Get the flight path at Thorium Point|npc=Lanie Reed|map=Searing Gorge|mapid=1427|x=37.9|y=30.5|note=Ride west along the north of the Gorge to Thorium Point, the scaffolded camp on the north-west rim.
accept|What the Flux?|qid=7722|npc=Master Smith Burninate|map=Searing Gorge|mapid=1427|x=38.5|y=28.6
accept|Incendosaurs? Whateverosaur is More Like It|qid=7727|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.4|y=28
accept|Fiery Menace!|qid=7724|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.4|y=28
accept|Curse These Fat Fingers|qid=7723|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.4|y=28
accept|STOLEN: Smithing Tuyere and Lookout's Spyglass|qid=7728|npc=Wanted/Missing/Lost & Found|map=Searing Gorge|mapid=1427|x=37.5|y=26.8|why=Starts at an object: Wanted/Missing/Lost & Found|note=The Wanted/Missing/Lost & Found board
accept|JOB OPPORTUNITY: Culling the Competition|qid=7729|npc=Wanted/Missing/Lost & Found|map=Searing Gorge|mapid=1427|x=37.5|y=26.8|why=Starts at an object: Wanted/Missing/Lost & Found|note=Take the bounty from the board only if you want to hunt the linked dwarf packs with a group.
accept|WANTED: Overseer Maltorius|qid=7701|npc=Wanted/Missing/Lost & Found|map=Searing Gorge|mapid=1427|x=37.5|y=26.8|why=Starts at an object: Wanted/Missing/Lost & Found
accept|Prayer to Elune|qid=3377|npc=Zamael Lunthistle|map=Searing Gorge|mapid=1427|x=29.7|y=26.3|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Zamael Lunthistle stands inside the Twilight camp at Firewatch Ridge, west of Thorium Point, among Twilight Fire Guards, Idolaters and Geomancers (level 48-49 elites), with Highlord Mastrogonde (level 51, rare elite) beside him: Prayer to Elune needs a group of 4. Skip it if you are alone.
complete|Prayer to Elune|qid=3377|map=Searing Gorge|mapid=1427|x=29.6|y=26.3|era=1|note=Talk to Zamael Lunthistle
turnin|Prayer to Elune|qid=3377|npc=Zamael Lunthistle|map=Searing Gorge|mapid=1427|x=29.7|y=26.3
accept|Prayer to Elune|qid=3378|npc=Zamael Lunthistle|map=Searing Gorge|mapid=1427|x=29.7|y=26.3
complete|Prayer to Elune|qid=3378|map=Searing Gorge|mapid=1427|x=29.6|y=26.3|era=1|note=The Twilight elites of Zamael Lunthistle's camp drop the Prayer to Elune page, about one in five: keep the group together here until one drops. Collect Prayer to Elune from Twilight Idolater
complete|Fiery Menace!|qid=7724|map=Searing Gorge|mapid=1427|x=27.1|y=37.3|era=1|note=The spiders roam the plateaus and lava pools south of Zamael Lunthistle, on the way to Velarok Windblade. Kill 20 Searing Lava Spider
accept|Divine Retribution|qid=3441|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=38.8|y=39|note=Velarok Windblade stands on the rim of the Cauldron, south of Thorium Point. Listen to his story.
complete|Divine Retribution|qid=3441|map=Searing Gorge|mapid=1427|x=39.1|y=39|era=1|note=Talk to Velarok Windblade
turnin|Divine Retribution|qid=3441|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39
accept|The Flawless Flame|qid=3442|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39
complete|The Flawless Flame|qid=3442|map=Searing Gorge|mapid=1427|x=38.7|y=41.4|era=1|note=Heavy War Golems patrol the floor of the Cauldron below Velarok Windblade; Magma Elementals drift among them. Golems and elementals drop the oil, elementals the hearts. Collect 4 Heart of Flame from Magma Elemental; Collect 4 Golem Oil from Magma Elemental
complete|Curse These Fat Fingers|qid=7723|map=Searing Gorge|mapid=1427|x=39.9|y=44.2|era=1|note=Kill 20 Heavy War Golem
turnin|The Flawless Flame|qid=3442|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39|y=39.3
accept|Forging the Shaft|qid=3443|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39|y=39.3
complete|JOB OPPORTUNITY: Culling the Competition|qid=7729|map=Searing Gorge|mapid=1427|x=43.1|y=40.4|era=1|note=With your group, look for Taskmasters on the open ledges first. Last stop, if you still need some: take the lift (the scaffold cars) down into the Slag Pit below, where four more stand. Kill 15 Dark Iron Taskmaster
complete|JOB OPPORTUNITY: Culling the Competition|qid=7729|map=Searing Gorge|mapid=1427|x=42.8|y=40.5|era=1|note=Careful: Slavers can net you and call allies within 15 yards. A Taskmaster or Steamsmith may be standing beside one. Wait for a clear pull or leave the pack; don't descend into the Cauldron for this bounty. Kill 15 Dark Iron Slaver
complete|STOLEN: Smithing Tuyere and Lookout's Spyglass|qid=7728|map=Searing Gorge|mapid=1427|x=33.7|y=51.9|era=1|note=The Steamsmiths at the furnaces carry the Smithing Tuyere; the Lookouts on the southern ridges carry the Spyglass. Keep the Grimesilt Outhouse Key if a dwarf drops it. Collect Lookout's Spyglass from Dark Iron Lookout; Collect Smithing Tuyere from Dark Iron Steamsmith
accept|The Key to Freedom|qid=4451
complete|Forging the Shaft|qid=3443|map=Searing Gorge|mapid=1427|x=38.1|y=51.4|era=1|note=Dark Iron Steamsmiths at the surface furnaces carry Thorium Plated Daggers as well as the Smithing Tuyere. Pull from the outside of the camp. Collect 8 Thorium Plated Dagger
turnin|Forging the Shaft|qid=3443|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39|y=39.3
turnin|JOB OPPORTUNITY: Culling the Competition|qid=7729|npc=Taskmaster Scrange|map=Searing Gorge|mapid=1427|x=38.8|y=27.6
turnin|STOLEN: Smithing Tuyere and Lookout's Spyglass|qid=7728|npc=Taskmaster Scrange|map=Searing Gorge|mapid=1427|x=38.8|y=27.6
turnin|Curse These Fat Fingers|qid=7723|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.8|y=27.8
turnin|Fiery Menace!|qid=7724|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.8|y=27.8
complete|What the Flux?|qid=7722|map=Searing Gorge|mapid=1427|x=40.5|y=35.6|era=1|note=Slag Pit opens in the north of the Cauldron. The Secret Plans lie on its upper ledge; Incendosaurs swim in the lava pools further in, so pull them to the edge. Stay clear of Overseer Maltorius and his elite guards deep inside. Collect Secret Plans: Fiery Flux: Secret Plans: Fiery Flux; below ground
complete|Incendosaurs? Whateverosaur is More Like It|qid=7727|map=Searing Gorge|mapid=1427|x=43.4|y=28.3|era=1|note=Kill 20 Incendosaur
complete|WANTED: Overseer Maltorius|qid=7701|map=Searing Gorge|mapid=1427|x=40.8|y=35.9|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Overseer Maltorius is a level 50 elite: most classes solo it at level 52, but you may need help. Skip it if you are alone: the route has you grind the XP back. Collect Head of Overseer Maltorius from Overseer Maltorius
turnin|WANTED: Overseer Maltorius|qid=7701|npc=Lookout Captain Lolo Longstriker|map=Searing Gorge|mapid=1427|x=37.8|y=26.9
goto|Incendosaur|map=Searing Gorge|mapid=1427|x=46|y=22|era=1|radius=30|note=Still under level 48.66 after the Slag Pit (a solo player usually is; a group's Culling the Competition or WANTED: Overseer Maltorius covers it)? Top up on the Incendosaurs (47) in the Slag Pit's lava pools, pulled to the edge. Careful: Overseer Maltorius (50, elite) and his elite guards hold the Slag Pit's depths: keep to the pools near the entrance and don't follow the tunnels in.
level|48|note=grind on Incendosaur
accept|The Flame's Casing|qid=3452|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=38.9|y=38.7
complete|The Flame's Casing|qid=3452|map=Searing Gorge|mapid=1427|x=23.5|y=36.5|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Twilight Dark Shaman (level 50 elite) needs a group of 3. Skip it if you are alone: the route has you grind the XP back. Collect Symbol of Ragnaros from Twilight Dark Shaman
turnin|The Flame's Casing|qid=3452|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=38.8|y=39
accept|The Torch of Retribution|qid=3453|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=38.8|y=39
complete|The Torch of Retribution|qid=3453|map=Searing Gorge|mapid=1427|x=39.1|y=39|era=1|note=Listen to Velarok Windblade's story once more. Talk to Velarok Windblade
turnin|The Torch of Retribution|qid=3453|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39|note=The Torch of Retribution lies on the ground at Velarok Windblade's feet; Squire Maltrake stands beside him.
accept|The Torch of Retribution|qid=3454|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39
turnin|The Torch of Retribution|qid=3454|npc=Torch of Retribution|map=Searing Gorge|mapid=1427|x=39|y=39.2
accept|Squire Maltrake|qid=3462|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39|y=39.3
turnin|Squire Maltrake|qid=3462|npc=Squire Maltrake|map=Searing Gorge|mapid=1427|x=39.1|y=39.3
accept|Set Them Ablaze!|qid=3463|npc=Squire Maltrake|map=Searing Gorge|mapid=1427|x=39.1|y=39.3|note=Squire Maltrake: hand it in on the way back to Thorium Point
complete|Set Them Ablaze!|qid=3463|map=Searing Gorge|mapid=1427|x=33.3|y=54.5|era=1|note=The four Sentry Braziers sit along the rim of the Cauldron, from the south-west round to the south-east. Use Torch of Retribution; Click Sentry Brazier
goto|Searing Lava Spider|map=Searing Gorge|mapid=1427|x=28.5|y=51|era=1|radius=30|note=Still under level 48.98 (a solo player usually is; a group's The Flame's Casing covers it)? Top up on the Searing Lava Spiders (47-48) of the western plateaus, away from the Dark Iron camps. Careful: Magma Elementals (46-48) drift among the spiders: pull one at a time. Keep south of the Twilight camp at Firewatch Ridge, whose cultists are elites.
level|48|note=grind on Searing Lava Spider
note|Collect Margol's Horn from Margol the Rager: Below ground|map=Searing Gorge|mapid=1427|x=73.5|y=82.3|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. The Horn of the Beast needs a group of 2. Skip it if you are alone: the route has you grind the XP back.
accept|The Horn of the Beast|qid=3181
turnin|The Key to Freedom|qid=4451|npc=Wooden Outhouse|map=Searing Gorge|mapid=1427|x=65.5|y=62.5
turnin|Set Them Ablaze!|qid=3463|npc=Squire Maltrake|map=Searing Gorge|mapid=1427|x=39.4|y=39|note=Squire Maltrake and the dragonflight's hoard are beside Velarok Windblade, on the rim south of Thorium Point.
accept|Trinkets...|qid=3481|npc=Hoard of the Black Dragonflight|map=Searing Gorge|mapid=1427|x=39|y=38.7|why=Starts at an object: Hoard of the Black Dragonflight
turnin|Trinkets...|qid=3481|npc=Hoard of the Black Dragonflight|map=Searing Gorge|mapid=1427|x=39|y=38.7|note=The Hoard of the Black Dragonflight it gives holds a Black Dragonflight Molt: keep it for Cyrus Therepentous in the Burning Steppes
turnin|Incendosaurs? Whateverosaur is More Like It|qid=7727|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.4|y=28
turnin|What the Flux?|qid=7722|npc=Master Smith Burninate|map=Searing Gorge|mapid=1427|x=38.6|y=28.3
goto|Thorium Point flight master|map=Searing Gorge|mapid=1427|x=37.9|y=30.4|era=1|radius=30
fly|Ironforge
accept|Passing the Burden|qid=3448|npc=Historian Karnik|map=Ironforge|mapid=1455|x=77.1|y=11.7
turnin|Suntara Stones|qid=3368|npc=Curator Thorius|map=Ironforge|mapid=1455|x=73.9|y=17
accept|A Little Slime Goes a Long Way|qid=4512|npc=Laris Geardawdle|map=Ironforge|mapid=1455|x=75.4|y=22.6|note=Laris Geardawdle: the oozes are in Felwood, keep it
turnin|Passing the Burden|qid=3448|npc=Tymor|map=Ironforge|mapid=1455|x=31.4|y=4.8
accept|Arcane Runes|qid=3449|npc=Tymor|map=Ironforge|mapid=1455|x=31.4|y=4.8|note=Four rune rubbings in Azshara: keep it
accept|An Easy Pickup|qid=3450|npc=Tymor|map=Ironforge|mapid=1455|x=31.4|y=4.8
train|Train at your class trainer|map=Ironforge|mapid=1455|x=26.9|y=8.3|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|An Easy Pickup|qid=3450|npc=Xiggs Fuselighter|map=Ironforge|mapid=1455|x=70.8|y=93.8|note=Xiggs waits in the Military Ward.
accept|Signal for Pickup|qid=3451|npc=Xiggs Fuselighter|map=Ironforge|mapid=1455|x=70.8|y=93.8
turnin|Signal for Pickup|qid=3451|npc=Xiggs Fuselighter|map=Ironforge|mapid=1455|x=70.8|y=93.8
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_40_50_07_UN_GORO_CRATER|title=Tanaris & Un'Goro Crater|bracket=40-50|faction=Alliance|levels=49-50|zone=Un'Goro Crater|confidence=external|source=polestar|next=AP_ALLIANCE_50_60_01_BURNING_STEPPES
fly|Menethil Harbor
goto|Boat to Theramore|map=Wetlands|mapid=1437|x=5.1|y=63.6|era=1|radius=30
turnin|Akiris by the Bundle|qid=623|npc=Privateer Groy|map=Dustwallow Marsh|mapid=1445|x=68.3|y=52.4|era=1|note=Privateer Groy stands on the docks where the boat lands.
goto|Theramore flight master|map=Dustwallow Marsh|mapid=1445|x=67.5|y=51.2|era=1|radius=30|note=Marvon Rivetseeker's Stone Circle stands in Ratchet: fly there first, then on to Gadgetzan.
fly|Ratchet
complete|The Stone Circle|qid=3444|map=Barrens|mapid=1413|x=62.5|y=38.5|era=1|note=The Stone Circle stands on the hill just south-west of the flight master. Collect Stone Circle from Marvon's Chest
goto|Ratchet flight master|map=Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30
fly|Gadgetzan
goto|Theramore flight master|map=Dustwallow Marsh|mapid=1445|x=67.5|y=51.2|era=1|radius=30
fly|Gadgetzan
turnin|The Borrower|qid=2941|npc=Curgle Cranklehop|map=Tanaris|mapid=1446|x=52.3|y=26.9|note=The flight lands in Gadgetzan.
accept|The Thirsty Goblin|qid=2605|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6|note=You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.
accept|The Super Snapper FX|qid=2944|npc=Curgle Cranklehop|map=Tanaris|mapid=1446|x=52.3|y=26.9
complete|Noxious Lair Investigation|qid=82|map=Tanaris|mapid=1446|x=36.1|y=39.5|era=1|note=Ride west to the Centipaar hive in the dunes. Any Centipaar can drop insect parts. Careful: Centipaar Swarmers cast Silithid Swarm both in and out of combat, which brings small adds that interrupt you. Collect 5 Centipaar Insect Parts from Centipaar Worker
complete|The Dunemaul Compound|qid=5863|map=Tanaris|mapid=1446|x=39.3|y=51.2|era=1|note=Ride south to the ogre compound. Brutes and Enforcers (46-48) fill it; Gor'marok the Ravager (49) stands in the middle with guards around him: clear them first. Kill 10 Dunemaul Brute; Kill 10 Dunemaul Enforcer; Kill Gor'marok the Ravager: Gor'marok the Ravager, below ground
complete|The Thirsty Goblin|qid=2605|map=Tanaris|mapid=1446|x=31.2|y=64.7|era=1|note=Ride west into Thistleshrub Valley. The Dew Collectors drop the glands; only some are full, so keep the Laden one. Gnarled Thistleshrubs and Rootshapers share the valley. Careful: the thistleshrubs wander a lot, so you can easily pull extra mobs. Collect Laden Dew Gland from Thistleshrub Dew Collector
complete|Thistleshrub Valley|qid=3362|map=Tanaris|mapid=1446|x=31|y=65.3|era=1|note=Kill 8 Thistleshrub Rootshaper; Kill 8 Gnarled Thistleshrub
turnin|The Dunemaul Compound|qid=5863|npc=Andi Lynn|map=Tanaris|mapid=1446|x=52.7|y=27.4|note=Ride back north-east to Gadgetzan: Andi Lynn stands on the east side of town.
turnin|The Thirsty Goblin|qid=2605|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6
accept|In Good Taste|qid=2606|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6
turnin|Thistleshrub Valley|qid=3362|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7
turnin|In Good Taste|qid=2606|npc=Sprinkle|map=Tanaris|mapid=1446|x=51|y=26.9
turnin|Noxious Lair Investigation|qid=82|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Alchemist Pestlezugg, inside
accept|The Scrimshank Redemption|qid=10|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
turnin|The Stone Circle|qid=3444|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9|note=On the ride south, Marvon Rivetseeker's dig camp stands at the Broken Pillar: hand him the Stone Circle.
note|Marvon Rivetseeker's next task, Into the Depths, is inside the Sunken Temple: skip it.
complete|The Scrimshank Redemption|qid=10|map=Tanaris|mapid=1446|x=55.9|y=71.2|era=1|note=Ride south past the Broken Pillar to the The Gaping Chasm, the Hazzali tunnels; Scrimshank's gear lies deep inside. Careful: One bug guards the gear. Many bugs patrol the tunnels, some of them level 50, so fights often pull extra adds. Collect Scrimshank's Surveying Gear: Scrimshank's Surveying Gear; below ground
turnin|The Scrimshank Redemption|qid=10|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
accept|Insect Part Analysis|qid=110|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
turnin|Insect Part Analysis|qid=110|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Alchemist Pestlezugg, inside
accept|Insect Part Analysis|qid=113|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27
turnin|Insect Part Analysis|qid=113|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
accept|Rise of the Silithid|qid=162|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5|note=For Gracina Spiritmight in Darnassus, on the Felwood guide's Darnassus stop: keep it
goto|Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.6|y=76|era=1|radius=30
accept|The Fare of Lar'korwi|qid=4290|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Ride west out of Gadgetzan to the long ramp down into Un'Goro Crater. Torwa Pathfinder camps at the foot of the ramp, in the south-east corner of the crater.
complete|The Fare of Lar'korwi|qid=4290|map=Un'Goro Crater|mapid=1449|x=68.9|y=57.6|era=1|note=The dead Threshadon lies by the water north of Torwa Pathfinder. Careful: Venomhide Ravasaurs (50-51) hunt along the water there: pull them one at a time before you loot the carcass. Any ravasaur may drop a Crystal Infused Scale: right-click it, Torwa Pathfinder takes it. Collect Piece of Threshadon Carcass from Fresh Threshadon Carcass
accept|Microcrystal Contamination|qid=87494
turnin|The Fare of Lar'korwi|qid=4290|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
turnin|Microcrystal Contamination|qid=87494|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Microcrystal Contamination, if a ravasaur dropped the scale
accept|The Scent of Lar'korwi|qid=4291|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|The Apes of Un'Goro|qid=4289|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=The gorillas on Ironstone Plateau carry the pelts: keep it for the second Un'Goro visit, around 54
complete|The Scent of Lar'korwi|qid=4291|map=Un'Goro Crater|mapid=1449|x=67|y=73|era=1|note=The Lar'korwi Mates prowl the jungle west of Torwa Pathfinder. The wrecked raft lies on the shore of the lake there; the small pack sits in the water beside it. Keep the compass, map and key for Linken. Any beast in the crater may drop A Mangled Journal: right-click it. Collect 2 Ravasaur Pheromone Gland from Lar'korwi Mate
accept|It's a Secret to Everybody|qid=3844|npc=A Wrecked Raft|map=Un'Goro Crater|mapid=1449|x=63.2|y=68.8|why=Starts at an object: A Wrecked Raft
turnin|It's a Secret to Everybody|qid=3844|npc=A Small Pack|map=Un'Goro Crater|mapid=1449|x=63|y=69|note=A Small Pack, underwater
accept|It's a Secret to Everybody|qid=3845|npc=A Small Pack|map=Un'Goro Crater|mapid=1449|x=63|y=69|why=Starts at an object: A Small Pack
complete|It's a Secret to Everybody|qid=3845|map=Un'Goro Crater|mapid=1449|x=63.1|y=69.1|era=1|note=Use A Small Pack; Collect Large Compass; Collect Curled Map Parchment; Collect Lion-headed Key
accept|Williden's Journal|qid=3884
turnin|The Scent of Lar'korwi|qid=4291|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Back east to Torwa Pathfinder with the glands.
accept|Muigin and Larion|qid=4141|npc=Muigin|map=Un'Goro Crater|mapid=1449|x=42.9|y=9.6|note=Ride north-west to the refuge. Give the elite devilsaurs and stegodons a wide berth. Pick up every Power Crystal and Un'Goro Dirt Pile you pass from here on.
accept|Shizzle's Flyer|qid=4503|npc=Shizzle|map=Un'Goro Crater|mapid=1449|x=44.2|y=11.4|note=Shizzle: his scales come from the young beasts of the eastern jungle
note|Get the flight path at Marshal's Refuge|npc=Gryfe|map=Un'Goro Crater|mapid=1449|x=45.1|y=5.9
turnin|Williden's Journal|qid=3884|npc=Williden Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.2
turnin|It's a Secret to Everybody|qid=3845|npc=Linken|map=Un'Goro Crater|mapid=1449|x=44.6|y=8.3|note=Linken, at the back of the refuge
accept|It's a Secret to Everybody|qid=3908|npc=Linken|map=Un'Goro Crater|mapid=1449|x=44.6|y=8.3|note=Ends with Donova Snowden in Winterspring: keep it
accept|Crystals of Power|qid=4284|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, at the back of the cave; below ground
note|Spark Nilminer, Hol'anyee Marshal, Williden Marshal and Karna Remtravel have quests among mobs of 51-55: leave them for the later Un'Goro visit, at about 54.
complete|Muigin and Larion|qid=4141|map=Un'Goro Crater|mapid=1449|x=56.6|y=35|era=1|note=Ride east into the eastern jungle: Bloodpetal Lashers and Threshers (48-50) drop the petals and Un'Goro Soil. Crystal clusters stand all over the crater, many around the foot of Fire Plume Ridge: take a few extra of each colour. Careful: the Living Blazes (54-55) walk the top of Fire Plume Ridge, and the Bloodpetal Flayers and Trappers (51-53) hold the jungle's south: take your crystals from the ridge's foot and your petals in the north. Shizzle's scales: the Fledgling Pterrordax (48-50) glide over the north-east of the jungle and the Young Diemetradons (49-50) graze beside them. There are only ten of those: the Diemetradons (51) on the jungle's western edge, a short way west of the Threshers, drop the scales too. They are a level over you: take them one at a time. Collect 15 Bloodpetal from Bloodpetal Thresher: Bloodpetal, from the Lashers and Threshers
complete|Un'Goro Soil|qid=3764|map=Un'Goro Crater|mapid=1449|x=56.6|y=35|era=1|note=Collect 20 Un'Goro Soil from Bloodpetal Thresher: Un'Goro Soil, from the Threshers and the dirt piles
complete|Shizzle's Flyer|qid=4503|map=Un'Goro Crater|mapid=1449|x=57.7|y=35.3|era=1|note=Collect 8 Webbed Pterrordax Scale from Fledgling Pterrordax: Webbed Pterrordax Scale, Fledgling Pterrordax; Collect 8 Webbed Diemetradon Scale from Young Diemetradon: Webbed Diemetradon Scale, Young Diemetradon
complete|Crystals of Power|qid=4284|map=Un'Goro Crater|mapid=1449|x=72.2|y=21.1|era=1|note=Crystal clusters stand all over the crater. The pits' Tar Lords (53-54) and the oozes around them (50-54) are over you: take the clusters on the jungle's north-eastern edge, among the Lashers and young beasts (48-50). Collect 7 Blue Power Crystal; Collect 7 Green Power Crystal; Collect 7 Red Power Crystal; Collect 7 Yellow Power Crystal
turnin|Crystals of Power|qid=4284|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, below ground
turnin|Muigin and Larion|qid=4141|npc=Muigin|map=Un'Goro Crater|mapid=1449|x=42.9|y=9.6
accept|A Visit to Gregan|qid=4142|npc=Muigin|map=Un'Goro Crater|mapid=1449|x=42.9|y=9.6|note=For Gregan Brewspewer in Feralas: keep it
turnin|Shizzle's Flyer|qid=4503|npc=Shizzle|map=Un'Goro Crater|mapid=1449|x=44.2|y=11.4
goto|Bloodpetal Thresher|map=Un'Goro Crater|mapid=1449|x=56.6|y=35|era=1|radius=30|note=Still short of level 50 after the refuge's hand-ins? The next guide opens in Ironforge with quests that need level 50: top up on the Bloodpetal Lashers and Threshers (48-50) of the eastern jungle, where you took the petals, before you leave the crater.
level|50|note=grind on Bloodpetal Thresher
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_50_60_01_BURNING_STEPPES|title=Western Plaguelands, Burning Steppes, Blasted Lands & Azshara|bracket=50-60|faction=Alliance|levels=50-51|zone=Burning Steppes|confidence=external|source=polestar|next=AP_ALLIANCE_50_60_02_FELWOOD
goto|Ironforge inn|map=Ironforge|mapid=1455|x=18.1|y=51.5|era=1|radius=30|note=Your Hearthstone is set at Ironforge (the Hinterlands guide binds it there): hearth back to the inn from Un'Goro.
accept|Cenarion Aid|qid=8254|npc=High Priest Rohan|map=Ironforge|mapid=1455|x=25|y=8.5|note=High Priest Rohan: for Ogtinc in Azshara, at the end of this guide: keep it|class=PRIEST
accept|Magecraft|qid=8250|npc=Dink|map=Ironforge|mapid=1455|x=26.7|y=8.2|note=Dink, the mage trainer: for Sanath Lim-yo in Azshara, at the end of this guide: keep it|class=MAGE
train|Train at your class trainer|map=Ironforge|mapid=1455|x=26.9|y=8.4|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
accept|A Call to Arms: The Plaguelands!|qid=5090|npc=Courier Hammerfall|map=Ironforge|mapid=1455|x=26.8|y=26|note=Courier Hammerfall rides around the city's ring on his ram: catch him as he passes. For Commander Ashlam Valorfist at Chillwind Camp, the next stop
accept|The Smoldering Ruins of Thaurissan|qid=3702|npc=Royal Historian Archesonus|map=Ironforge|mapid=1455|x=38.6|y=54.9|note=Archesonus stands beside King Magni in the High Seat.
complete|The Smoldering Ruins of Thaurissan|qid=3702|map=Ironforge|mapid=1455|x=38.6|y=54.9|note=Talk to Royal Historian Archesonus
turnin|The Smoldering Ruins of Thaurissan|qid=3702|npc=Royal Historian Archesonus|map=Ironforge|mapid=1455|x=38.6|y=54.9
accept|The Smoldering Ruins of Thaurissan|qid=3701|npc=Royal Historian Archesonus|map=Ironforge|mapid=1455|x=38.6|y=54.9|note=The Smoldering Ruins of Thaurissan is a group quest at this level: its relics stand among War Reavers and Firewalkers of 53-55, with Thauris Balgarr (57) close by, two to five over you, and the route has no later Burning Steppes visit. Grouping up is encouraged, look for people to do it with. Skip it if you are alone. The relics are in the Burning Steppes: keep it
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Aerie Peak
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Southshore
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Southshore
complete|The Super Snapper FX|qid=2944|map=Hinterlands|mapid=1425|x=80.4|y=58.2|era=1|note=Gammerita need not die: target her and use the Super Snapper FX. She is a level 48 elite, so keep your distance. Gammerita walks the Hinterlands shore below the Overlook Cliffs, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore. Use Super Snapper FX: the Super Snapper FX on Gammerita: no kill
goto|Aerie Peak flight master|map=Hinterlands|mapid=1425|x=11.1|y=46.1|era=1|radius=30
fly|Southshore
accept|The Orphan|qid=96797|npc=Orphan Matron Aria|map=Alterac Mountains|mapid=1416|x=21.6|y=73|note=Ride north from Southshore into Alterac and west to the walls of Dalaran: Orphan Matron Aria stands outside them. Her quest goes to Lieutenant Connar in Nethergarde Keep, where this guide flies later.
goto|Chillwind Camp|map=Western Plaguelands|mapid=1422|x=42.9|y=85|era=1|radius=30|note=Ride north from Southshore up the road through Alterac to Chillwind Camp.
note|Get the flight path at Chillwind Camp|npc=Bibilfaz Featherwhistle|map=Western Plaguelands|mapid=1422|x=42.9|y=84.9|note=Commander Ashlam Valorfist stands in the middle of the camp.
turnin|A Call to Arms: The Plaguelands!|qid=5090|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
accept|Clear the Way|qid=5092|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
complete|Clear the Way|qid=5092|map=Western Plaguelands|mapid=1422|x=47.4|y=84.3|era=1|note=Skeletal Flayers and Slavering Ghouls (50) roam the fields north of the camp; all the Scourge here drop Scourgestones. Careful: These undead notice you from far away, and other undead nearby join the fight when one is pulled. Careful: The Eye of Naxxramas (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts. Kill 10 Skeletal Flayer; Kill 10 Slavering Ghoul
turnin|Clear the Way|qid=5092|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9|note=Ride back south to the camp.
accept|The Scourge Cauldrons|qid=5215|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
turnin|The Scourge Cauldrons|qid=5215|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4
accept|Target: Felstone Field|qid=5216|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4|note=keep it: the Felstone Field cauldron waits for the Western Plaguelands guide
goto|Chillwind Camp flight master|map=Western Plaguelands|mapid=1422|x=43|y=85.1|era=1|radius=30
fly|Morgan's Vigil
goto|Chillwind Camp flight master|map=Western Plaguelands|mapid=1422|x=43|y=85.1|era=1|radius=30
fly|Lakeshire
note|Get the flight path at Morgan's Vigil|npc=Borgus Stoutarm|map=Burning Steppes|mapid=1428|x=84.4|y=68.4|note=Ride east out of Lakeshire and up the pass into the Burning Steppes: Morgan's Vigil stands at the top.
accept|Extinguish the Firegut|qid=3823|npc=Oralius|map=Burning Steppes|mapid=1428|x=84.4|y=68.6|note=Morgan's Vigil sits in the south-east of the Steppes, at the top of the pass up from Redridge.
complete|Extinguish the Firegut|qid=3823|map=Burning Steppes|mapid=1428|x=83.5|y=52.2|era=1|note=The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side. Careful: the Firegut Ogres are 50 and the Ogre Mages 51, but the Brutes on the rock's east side are 52: take the ogres on the near side first and pull the Brutes one at a time. Careful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of Dreadmaul Rock: pull the ogres on the rock itself and look around before each pull. Careful: the Firegut chiefs Hahk'Zor and Gorgon'och (54) stand on the rock's east side among the Brutes: leave them be. Kill 15 Firegut Ogre Mage: Firegut Ogre Mage, below ground; Kill 7 Firegut Ogre; Kill 7 Firegut Brute
turnin|Extinguish the Firegut|qid=3823|npc=Oralius|map=Burning Steppes|mapid=1428|x=84.4|y=68.6
note|Oralius' next tasks (Gor'tesh, and fifty Blackrock Medallions) send you among the Blackrock orcs of 55-58 at the foot of Blackrock Mountain: skip them.
accept|Broodling Essence|qid=4726|npc=Tinkee Steamboil|map=Burning Steppes|mapid=1428|x=65.2|y=24|note=Follow the road west, then climb north to the goblin camp on Flame Crest.
complete|Broodling Essence|qid=4726|map=Burning Steppes|mapid=1428|x=61.1|y=31.2|era=1|note=Use the Draco-Incarcinatrix 900 on a Black Broodling on the slopes east of Flame Crest just before it dies, then loot the essence it leaves. Careful: a Malfunctioning Reaver (level 56, rare) walks the slopes by the broodlings, Volchan (60, a rare fire elemental) roams the hills east of Flame Crest, and the Black Dragonspawn and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull. Collect 8 Broodling Essence; Use Draco-Incarcinatrix 900
complete|The Smoldering Ruins of Thaurissan|qid=3701|map=Burning Steppes|mapid=1428|x=72.4|y=33.9|era=1|note=The relics are the carved stones scattered through the Ruins of Thaurissan around Flame Crest: click them until the information is recovered. Take the ones on the ruins' southern edge, nearest Flame Crest. Careful: the ruins' War Reavers and Thaurissan Firewalkers are 53-55, and Thauris Balgarr (57) holds the Dark Iron camp south-west of Flame Crest: take the relics at the edge of the ruins, pull one at a time, and keep away from the camp. Click Thaurissan Relic
turnin|Broodling Essence|qid=4726|npc=Tinkee Steamboil|map=Burning Steppes|mapid=1428|x=65.2|y=24
accept|Felnok Steelspring|qid=4808|npc=Tinkee Steamboil|map=Burning Steppes|mapid=1428|x=65.2|y=24|note=Ends with Felnok Steelspring in Everlook, Winterspring: keep it
accept|A Taste of Flame|qid=4022|npc=Cyrus Therepentous|map=Burning Steppes|mapid=1428|x=94.9|y=31.6|note=Open the Hoard of the Black Dragonflight from Searing Gorge for its Black Dragonflight Molt, then tell Cyrus Therepentous you bring proof of your deeds: no drake to fight. Careful: Volchan (60, a rare fire elemental) roams the hills around Cyrus Therepentous's cave: if he is about, wait for him to pass. Below ground
complete|A Taste of Flame|qid=4022|map=Burning Steppes|mapid=1428|x=94.4|y=31.8|era=1|note=Collect Black Dragonflight Molt from Frenzied Black Drake: Black Dragonflight Molt, from the hoard; Talk to Cyrus Therepentous
turnin|A Taste of Flame|qid=4022|npc=Cyrus Therepentous|map=Burning Steppes|mapid=1428|x=95.2|y=31.6
accept|A Taste of Flame|qid=4023|npc=Cyrus Therepentous|map=Burning Steppes|mapid=1428|x=95.2|y=31.6|note=Below ground
complete|A Taste of Flame|qid=4023|map=Burning Steppes|mapid=1428|x=94.4|y=31.8|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Frenzied Black Drake is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone. Collect Black Dragonflight Molt from Frenzied Black Drake
turnin|A Taste of Flame|qid=4023|npc=Cyrus Therepentous|map=Burning Steppes|mapid=1428|x=94.9|y=31.6|note=Below ground
note|Sell and repair|map=Burning Steppes|mapid=1428|x=85|y=68.3|note=Ride back east along the road to the Vigil.
goto|Morgan's Vigil flight master|map=Burning Steppes|mapid=1428|x=84.4|y=68.3|era=1|radius=30
fly|Nethergarde Keep
turnin|The Orphan|qid=96797|npc=Lieutenant Connar|map=Blasted Lands|mapid=1419|x=66|y=19.3|note=Ardalan is inside Nethergarde Keep.
accept|Into the Darkness|qid=96798|npc=Lieutenant Connar|map=Blasted Lands|mapid=1419|x=66|y=19.3|note=Lieutenant Connar: Sergeant Danneth is in the Serpent's Coil caverns, on this loop
turnin|Thadius Grimshade|qid=2990|npc=Thadius Grimshade|map=Blasted Lands|mapid=1419|x=66.9|y=19.5|note=Thadius Grimshade, at the top of the keep
note|Thadius Grimshade' next task, Nekrum's Medallion, is a Zul'Farrak quest: skip it.
accept|Petty Squabbles|qid=2783|npc=Ambassador Ardalan|map=Blasted Lands|mapid=1419|x=67.6|y=19.3|era=1
accept|Deflective Surface|qid=87295|npc=Bernie Heisten|map=Blasted Lands|mapid=1419|x=63.5|y=16.9|note=Bernie Heisten: Deflective Surface, the scales come from the basilisks ahead
goto|Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.3|y=66.1|era=1|radius=30|note=Ride north out of the Blasted Lands into the Swamp of Sorrows: the Fallen Hero stands by the road from the Blasted Lands. Keep clear of Stonard, the Horde town to the north-east.
turnin|Petty Squabbles|qid=2783|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1|note=Listen to his tale, then ride back south to Kum'isha.
accept|A Tale of Sorrow|qid=2801|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1
complete|A Tale of Sorrow|qid=2801|map=Swamp of Sorrows|mapid=1435|x=34.3|y=66.1|era=1|note=Talk to Fallen Hero of the Horde
turnin|A Tale of Sorrow|qid=2801|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1
accept|Snickerfang Jowls|qid=2581|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.2|note=Bloodmage Drazial: Snickerfang Jowls
accept|A Boar's Vitality|qid=2583|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
accept|The Decisive Striker|qid=2585|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
accept|The Basilisk's Bite|qid=2601|npc=Bloodmage Lynnore|map=Blasted Lands|mapid=1419|x=50.6|y=14.2
accept|Vulture's Vigor|qid=2603|npc=Bloodmage Lynnore|map=Blasted Lands|mapid=1419|x=50.6|y=14.2
complete|The Decisive Striker|qid=2585|map=Blasted Lands|mapid=1419|x=54.8|y=45.8|era=1|note=Ride back south into the Blasted Lands for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and Black Slayer vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep. Careful: two elites roam here: Calefactus the Unleashed (50) in the middle of the zone around 44,34, and Vek'zol (55) on the ridge around 39,32. When you see one, hunt somewhere else. Careful: Clack the Reaver (53, a rare scorpid) walks the north around 47,36, Akubar the Seer (54, rare) the middle around 45,48, and Snickerfang Matriarchs (60) roam the ground east of here, between Kum'isha's hill and the Serpent's Coil (about 54-62, 31-47): give them room. Any mob here may drop a Flawless Draenethyst Sphere: keep it for Kum'isha. Collect 2 Vulture Gizzard from Black Slayer; Collect Blasted Boar Lung from Helboar; Collect 3 Scorpok Pincer from Scorpok Stinger
complete|The Basilisk's Bite|qid=2601|map=Blasted Lands|mapid=1419|x=54.8|y=45.8|era=1|note=Collect 2 Vulture Gizzard from Black Slayer; Collect 10 Basilisk Brain from Redstone Crystalhide
complete|Vulture's Vigor|qid=2603|map=Blasted Lands|mapid=1419|x=54.8|y=45.8|era=1|note=Collect 10 Vulture Gizzard from Black Slayer; Collect 2 Snickerfang Jowl from Ravage
complete|Snickerfang Jowls|qid=2581|map=Blasted Lands|mapid=1419|x=54.8|y=44.8|era=1|note=Collect 2 Blasted Boar Lung from Helboar; Collect 3 Snickerfang Jowl from Ravage; Collect Scorpok Pincer from Scorpok Stinger
complete|A Boar's Vitality|qid=2583|map=Blasted Lands|mapid=1419|x=54.8|y=44.8|era=1|note=Collect 3 Blasted Boar Lung from Helboar; Collect Basilisk Brain from Redstone Crystalhide; Collect 2 Scorpok Pincer from Scorpok Stinger
complete|Deflective Surface|qid=87295|map=Blasted Lands|mapid=1419|x=59.5|y=37.8|era=1|note=Collect 10 Redstone Basilisk Scale from Redstone Crystalhide
goto|Rise of the Defiler|map=Blasted Lands|mapid=1419|x=52|y=35.7|era=1|radius=30
accept|Everything Counts In Large Amounts|qid=3501|npc=Kum'isha the Collector|map=Blasted Lands|mapid=1419|x=52|y=35.5|note=Kum'isha waits at the Rise of the Defiler, the hill south-west of the keep. The Blasted Lands mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have. Come at her hill straight from the keep, along the road, and leave by the same way. Careful: Felcular, Razelikh the Defiler and Ilifar are all level 60 elites. Razelikh casts Mana Burn, Strong Cleave and Decimate, and as its health drops it adds Razelikh's Tear, Flames of Chaos and then Enrage at 15%. Careful: Vek'zol, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32), and the Dreadmaul and Shadowsworn camps around it are 53-55: take the fragments from the mobs on the way from the keep, not beside him. Kum'isha the Collector walks around here: look inside the circle on the map
complete|Everything Counts In Large Amounts|qid=3501|map=Blasted Lands|mapid=1419|x=50.1|y=41.1|era=1|note=Collect Imperfect Draenethyst Fragment from Dreadmaul Warlock
turnin|Everything Counts In Large Amounts|qid=3501|npc=Kum'isha the Collector|map=Blasted Lands|mapid=1419|x=52|y=36
accept|To Serve Kum'isha|qid=2521|npc=Kum'isha the Collector|map=Blasted Lands|mapid=1419|x=52|y=36|note=A Blasted Lands mob dropped a Flawless Draenethyst Sphere: Kum'isha pays for it too.
turnin|To Serve Kum'isha|qid=2521|npc=Kum'isha the Collector|map=Blasted Lands|mapid=1419|x=52|y=36
turnin|Into the Darkness|qid=96798|npc=Sergeant Danneth|map=Blasted Lands|mapid=1419|x=66.7|y=31.7|era=1|note=Ride east from Kum'isha's hill to the mouth of the Serpent's Coil caverns, due south of Nethergarde Keep: Danneth hides just inside. Careful: Snickerfang Matriarchs (60) roam the ground between Kum'isha's hill and the caverns: watch for them on the ride and go round them, there and back. Careful: Shadowsworn Cultists, Thugs and Adepts (51-52) guard the caves, and the deeper chambers hold Kirith the Damned (55, elite) and Archmage Allistarj (58, elite): stay near the mouth, pull one at a time, and lead Danneth straight out. Walk him out of the caves and north to Nethergarde Keep: Connar takes him there.
accept|Escaping the Shadows|qid=96811|npc=Sergeant Danneth|map=Blasted Lands|mapid=1419|x=66.6|y=31.7
turnin|Escaping the Shadows|qid=96811|npc=Lieutenant Connar|map=Blasted Lands|mapid=1419|x=66|y=19.3|note=Back north into Nethergarde Keep: Connar, then Danneth again once he is home. Bernie Heisten takes his scales here too.
accept|A Heavy Responsibility|qid=96799|npc=Lieutenant Connar|map=Blasted Lands|mapid=1419|x=66|y=19.3
turnin|A Heavy Responsibility|qid=96799|npc=Sergeant Danneth|map=Blasted Lands|mapid=1419|x=65.2|y=15.5
accept|Thicker Than Water|qid=96812|npc=Sergeant Danneth|map=Blasted Lands|mapid=1419|x=65.2|y=15.5|note=For Orphan Matron Aria in Alterac, on the Western & Eastern Plaguelands guide's ride to Chillwind Camp: keep it
turnin|Deflective Surface|qid=87295|npc=Bernie Heisten|map=Blasted Lands|mapid=1419|x=63.5|y=16.9
turnin|The Basilisk's Bite|qid=2601|npc=Bloodmage Lynnore|map=Blasted Lands|mapid=1419|x=50.6|y=14.2|note=Ride west out of the keep to the bloodmages' camp beside the road into the Blasted Lands.
turnin|Vulture's Vigor|qid=2603|npc=Bloodmage Lynnore|map=Blasted Lands|mapid=1419|x=50.6|y=14.2
turnin|Snickerfang Jowls|qid=2581|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
turnin|A Boar's Vitality|qid=2583|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
turnin|The Decisive Striker|qid=2585|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
note|The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it.
goto|Ironforge inn|map=Ironforge|mapid=1455|x=18.1|y=51.5|era=1|radius=30|note=Hearth back to Ironforge's inn.
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Thelsamar
goto|Mountaineer Pebblebitty|map=Loch Modan|mapid=1432|x=18.2|y=84|era=1|radius=30
turnin|The Horn of the Beast|qid=3181|npc=Mountaineer Pebblebitty|map=Loch Modan|mapid=1432|x=18.1|y=84
accept|Proof of Deed|qid=3182|npc=Mountaineer Pebblebitty|map=Loch Modan|mapid=1432|x=18.1|y=84
goto|Thelsamar flight master|map=Loch Modan|mapid=1432|x=33.9|y=50.8|era=1|radius=30
fly|Ironforge
turnin|Proof of Deed|qid=3182|npc=Curator Thorius|map=Ironforge|mapid=1455|x=71.8|y=15.5
turnin|The Smoldering Ruins of Thaurissan|qid=3701|npc=Royal Historian Archesonus|map=Ironforge|mapid=1455|x=39|y=55.4|note=Archesonus stands beside King Magni in the High Seat: the relics you read in the Steppes are his.
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Menethil Harbor
goto|Boat to Auberdine|map=Wetlands|mapid=1437|x=4.7|y=57|era=1|radius=30
goto|Auberdine flight master|map=Darkshore|mapid=1439|x=36.4|y=45.6|era=1|radius=30|note=The boat lands in Auberdine: fly straight on to Astranaar. Erelas, Jenal and Gracina take their deliveries on the Felwood guide's Darnassus stop, which goes there anyway.
fly|Astranaar
goto|East along the road to Shadowsong Shrine|map=Ashenvale|mapid=1440|x=96.3|y=51.4|era=1|radius=30|note=From Astranaar, ride east along the road past Forest Song into Azshara: Shadowsong Shrine lies just over the border, in Azshara's south-west corner.
note|Get the flight path at Talrendis Point|npc=Jarrodenus|map=Azshara|mapid=1447|x=11.8|y=77.5|note=The shrine lies in the south-west corner of Azshara, south of Talrendis Point.
accept|Spiritual Unrest|qid=5535|npc=Loh'atu|map=Azshara|mapid=1447|x=11.3|y=78.1
accept|A Land Filled with Hatred|qid=5536|npc=Loh'atu|map=Azshara|mapid=1447|x=11.3|y=78.1
complete|Spiritual Unrest|qid=5535|map=Azshara|mapid=1447|x=14.7|y=73.5|era=1|note=Kill 6 Highborne Apparition; Kill 6 Highborne Lichling
accept|Slay the Spitelash|qid=88807|npc=Commander Truesong|map=Azshara|mapid=1447|x=11.8|y=78.2|note=Just north-east of the shrine: Commander Truesong and Berdun Cliffbrew keep the Alliance camp at Talrendis Point. Commander Truesong: Slay the Spitelash
accept|Home on the Range|qid=89001|npc=Berdun Cliffbrew|map=Azshara|mapid=1447|x=12.5|y=77.3|note=Berdun Cliffbrew: Home on the Range
complete|Home on the Range|qid=89001|map=Azshara|mapid=1447|x=20.3|y=75.6|era=1|note=The Mosshoof Runners (45-47) graze the hills north of Talrendis Point, on the way to the satyrs. Collect 5 Mosshoof Hide from Mosshoof Stag
complete|A Land Filled with Hatred|qid=5536|map=Azshara|mapid=1447|x=19.1|y=64|era=1|note=The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it. Sentinel Keldara Sunblade is held in the satyrs' camp: free her and walk her out. Kill 2 Haldarr Felsworn; Kill 2 Haldarr Trickster; Kill 6 Haldarr Satyr
accept|Saving a Sentinel|qid=88857|npc=Sentinel Keldara Sunblade|map=Azshara|mapid=1447|x=20.5|y=61.9|note=Sentinel Keldara Sunblade, in the camp
complete|Slay the Spitelash|qid=88807|map=Azshara|mapid=1447|x=24.5|y=59|era=1|note=The Spitelash Warriors (46-47) and Screamers (47-48) hold the western shore north-east of the satyrs. Kill 8 Spitelash Warrior; Kill 8 Spitelash Screamer
turnin|Slay the Spitelash|qid=88807|npc=Commander Truesong|map=Azshara|mapid=1447|x=11.8|y=78.2|note=Back south-west to Talrendis Point.
turnin|Saving a Sentinel|qid=88857|npc=Commander Truesong|map=Azshara|mapid=1447|x=11.8|y=78.2
accept|Preserving Eldarath|qid=88809|npc=Commander Truesong|map=Azshara|mapid=1447|x=11.8|y=78.2|note=Commander Truesong: Preserving Eldarath, the relics drop from the naga of the Ruins of Eldarath ahead
accept|Beneath Nordrassil|qid=92345|npc=Commander Truesong|map=Azshara|mapid=1447|x=11.8|y=78.2|note=Commander Truesong: Beneath Nordrassil, for Mathrengyl Bearwalker in Darnassus, on the Felwood guide: keep it
turnin|Home on the Range|qid=89001|npc=Berdun Cliffbrew|map=Azshara|mapid=1447|x=12.5|y=77.3
turnin|Spiritual Unrest|qid=5535|npc=Loh'atu|map=Azshara|mapid=1447|x=11.3|y=78.1
turnin|A Land Filled with Hatred|qid=5536|npc=Loh'atu|map=Azshara|mapid=1447|x=11.3|y=78.1
goto|Ogtinc|map=Azshara|mapid=1447|x=42.4|y=42.6|era=1|radius=30|class=PRIEST
turnin|Cenarion Aid|qid=8254|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6|class=PRIEST|note=Ride north-east from the shrine: Ogtinc camps at the Bear's Head, in the hills above the road.
accept|Of Coursers We Know|qid=8255|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6|class=PRIEST
turnin|Magecraft|qid=8250|npc=Sanath Lim-yo|map=Azshara|mapid=1447|x=28|y=50.1|class=MAGE|note=Get off your mount before you talk to Sanath Lim-yo: he teleports you up to Archmage Xylem's tower on the cliff above his camp.
accept|Magic Dust|qid=8251|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3|note=The apprentice at the top of the tower sends you back down. The blood elves are at the Thalassian Base Camp, on the way to Kim'jael|class=MAGE
complete|Arcane Runes|qid=3449|map=Azshara|mapid=1447|x=36.9|y=53.2|era=1|note=Spitelash naga guard the Ruins of Eldarath. Use Drawing Kit; Collect Rubbing: Rune of Beth'Amara from Rune of Beth'Amara; Collect Rubbing: Rune of Jin'yael from Rune of Jin'yael; Collect Rubbing: Rune of Markri from Rune of Markri
complete|Preserving Eldarath|qid=88809|map=Azshara|mapid=1447|x=39.5|y=54.9|era=1|note=The Spitelash naga of these ruins drop Truesong's Eldarath Relics. Lord Sarthiss (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone. Collect 12 Eldarath Relic from Spitelash Serpent Guard; Collect Lord Sarthiss' Head from Lord Sarthiss
accept|The Legashi Threat|qid=86746|npc=Ekkal|map=Azshara|mapid=1447|x=41.9|y=38.9|note=Ekkal camps by the road north to Kim'jael: his satyrs are in Kim'jael's camp.
complete|Of Coursers We Know|qid=8255|map=Azshara|mapid=1447|x=52.1|y=35.4|era=1|note=The nearest Mosshoof Coursers graze the hills north-east of the Bear's Head, toward the Legashi Encampment; a larger herd roams the open ground to the south. Careful: the Mosshoof Coursers are 52-53: pull them one at a time from the herd's edge. Collect 4 Healthy Courser Gland from Mosshoof Courser|class=PRIEST
goto|Ogtinc|map=Azshara|mapid=1447|x=42.4|y=42.6|era=1|radius=30|class=PRIEST
turnin|Of Coursers We Know|qid=8255|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6|class=PRIEST
accept|The Ichor of Undeath|qid=8256|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6|class=PRIEST
accept|Kim'jael Indeed!|qid=3601|npc=Kim'jael|map=Azshara|mapid=1447|x=53.4|y=21.8|note=Kim'jael camps at the Legashi Encampment in the north; his equipment lies all over the Thalassian Base Camp just south-east of him. Careful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with Magister Hawkhelm (53) among them: take the equipment from the camp's edge and pull the elves one at a time. Ekkal's satyrs, rogues and hellcallers (51-53) are the Legashi around Kim'jael's camp; the Legashi Soulstealers, Hellraisers and Blackguards (53) further east are not part of it: stay west of them.
complete|Kim'jael Indeed!|qid=3601|map=Azshara|mapid=1447|x=56.4|y=28.4|era=1|note=Collect Kim'Jael's Compass from Kim'jael's Equipment; Collect Kim'Jael's Scope from Kim'jael's Equipment; Collect Kim'Jael's Stuffed Chicken from Kim'jael's Equipment; Collect Kim'Jael's Wizzlegoober from Kim'jael's Equipment
complete|Magic Dust|qid=8251|map=Azshara|mapid=1447|x=56.4|y=28.9|era=1|note=Collect 10 Glittering Dust from Blood Elf Reclaimer: Glittering Dust, from the blood elf surveyors and reclaimers|class=MAGE
turnin|Kim'jael Indeed!|qid=3601|npc=Kim'jael|map=Azshara|mapid=1447|x=53.4|y=21.8
accept|Kim'jael's "Missing" Equipment|qid=5534|npc=Kim'jael|map=Azshara|mapid=1447|x=53.4|y=21.8
complete|The Legashi Threat|qid=86746|map=Azshara|mapid=1447|x=57.7|y=21.6|era=1|note=Kill 5 Legashi Satyr; Kill 5 Legashi Rogue; Kill 5 Legashi Hellcaller
complete|Kim'jael's "Missing" Equipment|qid=5534|map=Azshara|mapid=1447|x=49.5|y=42|era=1|note=Collect Some Rune from Spitelash Myrmidon
turnin|Kim'jael's "Missing" Equipment|qid=5534|npc=Kim'jael|map=Azshara|mapid=1447|x=53.4|y=21.8
turnin|The Legashi Threat|qid=86746|npc=Ekkal|map=Azshara|mapid=1447|x=41.9|y=38.9|note=On the road back south, Ekkal takes the satyrs.
complete|Arcane Runes|qid=3449|map=Azshara|mapid=1447|x=42.4|y=64.2|era=1|note=Use Drawing Kit; Collect Rubbing: Rune of Sael'hai from Rune of Sael'hai
complete|The Ichor of Undeath|qid=8256|map=Azshara|mapid=1447|x=38.8|y=60.6|era=1|note=Collect Ichor of Undeath from Lingering Highborne: Ichor of Undeath: the Lingering Highborne, about 10%|class=PRIEST
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30|class=MAGE|note=Ride back west to Sanath Lim-yo's camp and get off your mount: he teleports you up to Xylem again.
turnin|Magic Dust|qid=8251|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3|class=MAGE
accept|The Siren's Coral|qid=8252|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3|class=MAGE
complete|The Siren's Coral|qid=8252|map=Azshara|mapid=1447|x=36.3|y=48|era=1|note=The Spitelash Sirens wander the ruins and the beach around the Temple of Zin-Malor, just south of Sanath Lim-yo. Only the Sirens carry the coral, not the Screamers. Collect 6 Enchanted Coral from Spitelash Siren|class=MAGE
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30|class=MAGE|note=Back north to Sanath Lim-yo's camp at the foot of the cliff and get off your mount: he teleports you up to Xylem again.
turnin|The Siren's Coral|qid=8252|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3|class=MAGE|note=Back up through Sanath Lim-yo's teleport.
note|Xylem's last task, Destroy Morphaz, is in the Sunken Temple: skip it.|class=MAGE
turnin|The Ichor of Undeath|qid=8256|npc=Ogtinc|map=Azshara|mapid=1447|x=42.3|y=42.6|class=PRIEST
turnin|Arcane Runes|qid=3449|npc=Pilot Xiggs Fuselighter|map=Azshara|mapid=1447|x=77.8|y=91.5|note=Swim to the small island off the southern tip of Azshara. If Pilot Xiggs Fuselighter isn't there, fire your Standard Issue Flare Gun to signal him, and wait for him to land.
accept|Return to Tymor|qid=3461|npc=Pilot Xiggs Fuselighter|map=Azshara|mapid=1447|x=77.8|y=91.5|note=Tymor in Ironforge, on the Western Plaguelands guide's Ironforge stop: keep it
turnin|Preserving Eldarath|qid=88809|npc=Commander Truesong|map=Azshara|mapid=1447|x=11.8|y=78.2|note=Back to Truesong at Talrendis Point: Felwood, the next guide, is a short ride west.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_50_60_02_FELWOOD|title=Felwood & Feralas|bracket=50-60|faction=Alliance|levels=51-53|zone=Felwood|confidence=external|source=polestar|next=AP_ALLIANCE_50_60_03_WINTERSPRING
goto|The Emerald Sanctuary|map=Felwood|mapid=1448|x=51.2|y=82.1|era=1|radius=30|note=From Talrendis Point ride west along the road past Forest Song, then north-west into Felwood: the Emerald Sanctuary is the druids' camp on the road just past the Ashenvale border.
accept|Cleansing Felwood|qid=4101|npc=Arathandris Silversky|map=Felwood|mapid=1448|x=54.1|y=86.8|note=The Emerald Sanctuary is the druids' camp by the road in southern Felwood. Arathandris Silversky, in the ruins just east of Grazle
accept|The Corruption of the Jadefire|qid=4421|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6|note=Eridan Bluewind, inside
accept|Verifying the Corruption|qid=5156|npc=Taronn Redfeather|map=Felwood|mapid=1448|x=50.9|y=81.6
accept|Forces of Jaedenar|qid=5155|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
accept|A Sampling of Putrescence|qid=86577|npc=Kelek Skykeeper|map=Felwood|mapid=1448|x=51.1|y=81.8|note=Kelek Skykeeper: A Sampling of Putrescence, from the bears and wolves you meet in Felwood
accept|Timbermaw Ally|qid=8460|npc=Grazle|map=Felwood|mapid=1448|x=50.9|y=84.8|note=Grazle the furbolg stands by the road just south of the Emerald Sanctuary.
complete|Timbermaw Ally|qid=8460|map=Felwood|mapid=1448|x=49.7|y=88.2|era=1|note=The Deadwood furbolgs live in the village just south-west of Grazle; keep the Deadwood Headdress Feathers they drop: Grazle and Nafien each take five. Kill 6 Deadwood Warrior; Kill 6 Deadwood Gardener; Kill 6 Deadwood Pathfinder
turnin|Timbermaw Ally|qid=8460|npc=Grazle|map=Felwood|mapid=1448|x=50.9|y=85.1
accept|Speak to Nafien|qid=8462|npc=Grazle|map=Felwood|mapid=1448|x=50.9|y=85.1|note=Nafien waits at the north end of Felwood
turnin|Feathers for Grazle|qid=8466|npc=Grazle|map=Felwood|mapid=1448|x=50.9|y=85.1
complete|The Corruption of the Jadefire|qid=4421|map=Felwood|mapid=1448|x=44.1|y=86.4|era=1|note=The Jadefire satyrs hold the glen west of the road, with Xavathras at its back, and Cursed Oozes roam its streams. Jadefire Shadowstalkers (level 51-52) are stealthed and use Sneak and Slowing Poison, so they often join fights uninvited. Kill 11 Jadefire Felsworn
note|Use Package of Empty Ooze Containers|map=Felwood|mapid=1448|x=40.4|y=72.5|era=1
complete|A Little Slime Goes a Long Way|qid=4512|map=Felwood|mapid=1448|x=40.4|y=72.5|era=1|note=Use Empty Cursed Ooze Jar; Collect 6 Filled Cursed Ooze Jar from Cursed Ooze
complete|The Corruption of the Jadefire|qid=4421|map=Felwood|mapid=1448|x=38|y=69.1|era=1|note=Careful: Xavathras (54) stands at the back of the Ruins of Constellas, at about 32.2,67.1, with Shadowstalkers around him: clear them one at a time, then pull him alone at full health. Kill 9 Jadefire Shadowstalker; Kill 9 Jadefire Rogue; Kill Xavathras
complete|Forces of Jaedenar|qid=5155|map=Felwood|mapid=1448|x=38.7|y=61.9|era=1|note=Jaedenar is the ruined temple north of the glen, and Tainted Oozes slide around its fel pools. Careful: the Spirit of Trey Lightforge (53, elite) haunts the west end around 35,60. Kill 4 Jaedenar Hound; Kill 4 Jaedenar Guardian; Kill 6 Jaedenar Adept; Kill 6 Jaedenar Cultist
complete|A Little Slime Goes a Long Way|qid=4512|map=Felwood|mapid=1448|x=40.3|y=58.9|era=1|note=Use Empty Tainted Ooze Jar; Collect 6 Filled Tainted Ooze Jar from Tainted Ooze: Filled Tainted Ooze Jar: Tainted Oozes slide about Jaedenar's fel pools
complete|A Sampling of Putrescence|qid=86577|map=Felwood|mapid=1448|x=42|y=58.6|era=1|note=Felwood's Angerclaw bears and Felpaw wolves carry the putrescent organs Kelek Skykeeper wants: the Bears and Wolves (47-48) of the south and the Maulers and Scavengers (49-50) along the road north of Jaedenar. Kill them as you ride between the stops. Collect 8 Putrescent Bear Organs from Angerclaw Mauler; Collect 10 Putrescent Wolf Organs from Felpaw Scavenger
turnin|Forces of Jaedenar|qid=5155|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
accept|Collection of the Corrupt Water|qid=5157|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
turnin|The Corruption of the Jadefire|qid=4421|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6|note=Eridan Bluewind, inside
accept|Further Corruption|qid=4906|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6
goto|First crater|map=Felwood|mapid=1448|x=41.6|y=43|era=1|radius=30|note=Follow the road north to the cratered vale and walk to each crater, killing the Entropic Beasts and Horrors between them. Careful: an Infernal Sentry (53, elite) stands among the craters: walk round it.
goto|Second crater|map=Felwood|mapid=1448|x=40.4|y=41.2|era=1|radius=30
goto|Third crater|map=Felwood|mapid=1448|x=42.2|y=40.3|era=1|radius=30
complete|Verifying the Corruption|qid=5156|note=Entropic Beast; Entropic Horror; Explore the craters in Shatter Scar Vale; Kill 2 Entropic Beast; Kill 2 Entropic Horror|map=Felwood|mapid=1448|x=41.7|y=40.1|era=1
complete|Cleansing Felwood|qid=4101|map=Felwood|mapid=1448|x=55|y=19.6|era=1|note=The Warpwood treants of Irontree Woods, east of Jadefire Run, carry the Blood Amber. Collect 15 Blood Amber from Warpwood Moss Flayer: Below ground
complete|Further Corruption|qid=4906|map=Felwood|mapid=1448|x=39.1|y=22.4|era=1|note=Jadefire Run is the satyr valley in the north-west, with Xavaric at its far end. He drops the Flute of Xavaric; every Jadefire satyr can drop Jadefire Felbind. Careful: Xavaric (55) stands at the valley's far end with Hellcallers (53-54) around him: clear them one at a time before you pull him. Kill Xavaric; Kill 8 Jadefire Trickster; Kill 8 Jadefire Betrayer; Kill 8 Jadefire Hellcaller
note|Collect Flute of Xavaric from Xavaric|map=Felwood|mapid=1448|x=39.1|y=22.4|era=1
accept|Flute of Xavaric|qid=939
complete|Flute of Xavaric|qid=939|map=Felwood|mapid=1448|x=41|y=18.9|era=1|note=Collect 5 Jadefire Felbind from Jadefire Hellcaller
complete|Collection of the Corrupt Water|qid=5157|map=Felwood|mapid=1448|x=35.2|y=59.8|era=1|note=Use the Empty Canteen at the corrupted moonwell in the middle of Jaedenar. Use Empty Canteen; Collect Corrupt Moonwell Water from Corrupt Jaedenar Moonwell
turnin|Verifying the Corruption|qid=5156|npc=Taronn Redfeather|map=Felwood|mapid=1448|x=50.9|y=81.6|note=Ride south-east from Jaedenar to the Emerald Sanctuary, the druids' camp by the road in southern Felwood.
turnin|A Sampling of Putrescence|qid=86577|npc=Kelek Skykeeper|map=Felwood|mapid=1448|x=51.1|y=81.8
turnin|Flute of Xavaric|qid=939|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6
accept|Felbound Ancients|qid=4441|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6|note=The vial is filled in Darnassus, later in this guide: keep it; inside
turnin|Further Corruption|qid=4906|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6
turnin|Collection of the Corrupt Water|qid=5157|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
accept|Seeking Spiritual Aid|qid=5158|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2|note=Ends in Ratchet, on the next guide: keep it
turnin|Cleansing Felwood|qid=4101|npc=Arathandris Silversky|map=Felwood|mapid=1448|x=54.1|y=86.8
turnin|Speak to Nafien|qid=8462|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1|note=Ride north up the road from the Sanctuary, all the way to the cave mouth of Timbermaw Hold; Nafien guards it.
accept|Deadwood of the North|qid=8461|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1
complete|Deadwood of the North|qid=8461|map=Felwood|mapid=1448|x=63.7|y=6|era=1|note=The Deadwood furbolgs of Felpaw Village fill the hills west of the cave. Careful: Den Watchers are level 53-54 and the Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%. Kill 6 Deadwood Den Watcher; Kill 6 Deadwood Avenger; Kill 6 Deadwood Shaman
note|Collect Deadwood Ritual Totem from Deadwood Shaman|map=Felwood|mapid=1448|x=62.7|y=7.1|era=1|note=Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a Deadwood Ritual Totem about one kill in thirty, and Kernda just inside Timbermaw Hold takes it. Below Neutral the quest is refused: it needs Neutral with the Timbermaw; the reputation guide gets you there.
accept|Deadwood Ritual Totem|qid=8470
turnin|Deadwood of the North|qid=8461|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1
accept|Speak to Salfa|qid=8465|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1|note=Salfa stands at the Winterspring end of the tunnel
turnin|Feathers for Nafien|qid=8467|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1
turnin|Deadwood Ritual Totem|qid=8470|npc=Kernda|map=Felwood|mapid=1448|x=65.4|y=2.8|note=Step into the cave: Kernda stands just inside. She needs Neutral with the Timbermaw; the reputation guide gets you there. Kernda: walks around here: look inside the circle on the map
goto|Into Winterspring|map=Winterspring|mapid=1452|x=28|y=34.6|era=1|radius=30|note=Walk through Timbermaw Hold's tunnel to its Winterspring end.
turnin|Speak to Salfa|qid=8465|npc=Salfa|map=Winterspring|mapid=1452|x=27.7|y=34.5|note=Salfa stands right at the Winterspring exit of Timbermaw Hold's tunnel, where you come out.
turnin|It's a Secret to Everybody|qid=3908|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Ride south to Donova Snowden's camp beside the hot springs.
accept|The Videre Elixir|qid=3909|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Keep it: Gregan Brewspewer in Feralas, later in this guide, brews the elixir
note|Get the flight path at Everlook|npc=Maethrya|map=Winterspring|mapid=1452|x=62.3|y=36.6|note=Ride east along the road to Everlook.
turnin|Felnok Steelspring|qid=4808|npc=Felnok Steelspring|map=Winterspring|mapid=1452|x=61.6|y=38.6
accept|Chillwind Horns|qid=4809|npc=Felnok Steelspring|map=Winterspring|mapid=1452|x=61.6|y=38.6|note=The Chillwind horns come on the next guide's Winterspring loop: keep it
goto|Maethrya, the Alliance flight master|map=Winterspring|mapid=1452|x=62.3|y=36.6|era=1|radius=30
fly|Rut'theran Village
turnin|Favored of Elune?|qid=3661|npc=Erelas Ambersky|map=Teldrassil|mapid=1438|x=55.5|y=92|note=Erelas Ambersky: Favored of Elune?, the feathers from the Hinterlands
accept|Moontouched Wildkin|qid=978|npc=Erelas Ambersky|map=Teldrassil|mapid=1438|x=55.5|y=92.2|note=Erelas Ambersky: the wildkin feathers lie along Winterspring's road, on the next guide; Erelas Ambersky takes them on the Plaguelands guide's way through: keep it
turnin|The Super Snapper FX|qid=2944|npc=Daryn Lightwind|map=Teldrassil|mapid=1438|x=55.4|y=92.2|note=Daryn Lightwind stands upstairs, above Erelas Ambersky: go up inside, the arrow cannot tell the floors apart.
accept|Return to Troyas|qid=2943|npc=Daryn Lightwind|map=Teldrassil|mapid=1438|x=55.4|y=92.2|note=Daryn Lightwind stands upstairs, above Erelas Ambersky: go up inside, the arrow cannot tell the floors apart.
goto|Portal to Darnassus|map=Teldrassil|mapid=1438|x=55.9|y=89.3|era=1|radius=30
complete|Felbound Ancients|qid=4441|map=Darnassus|mapid=1457|x=39.2|y=85.6|era=1|note=Fill Eridan's Vial at the moonwell inside the Temple of the Moon. Use Eridan's Vial; Collect Vial of Blessed Water from Temple of the Moon Fountain
turnin|Prayer to Elune|qid=3378|npc=Astarii Starseeker|map=Darnassus|mapid=1457|x=38.6|y=81|note=Astarii Starseeker, in the Temple of the Moon: Prayer to Elune, from the Searing Gorge
turnin|Rise of the Silithid|qid=162|npc=Gracina Spiritmight|map=Darnassus|mapid=1457|x=42|y=85.3|note=Gracina Spiritmight stands beside Tyrande in the Temple of the Moon. Gracina Spiritmight: Rise of the Silithid, from Gadgetzan
accept|March of the Silithid|qid=4493|npc=Gracina Spiritmight|map=Darnassus|mapid=1457|x=42|y=85.3|note=For Alchemist Pestlezugg in Gadgetzan, on the Tanaris and Winterspring guide: keep it
turnin|Un'Goro Soil|qid=3764|npc=Jenal|map=Darnassus|mapid=1457|x=31.5|y=8.8|note=Jenal waits in the Cenarion Enclave, west of the druids' building. Jenal, in the Cenarion Enclave: Un'Goro Soil
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30
accept|Morrowgrain Research|qid=3781|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6|note=Fandral stands at the top of the druids' building; Mathrengyl Bearwalker, next, is lower down inside it. Arch Druid Fandral Staghelm, upstairs
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30
turnin|Morrowgrain Research|qid=3781|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker, upstairs
note|Mathrengyl Bearwalker's next task grows ten Morrowgrain from a pouch over several hours: skip it.
turnin|Beneath Nordrassil|qid=92345|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker, upstairs
train|Train at your class trainer|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Ironforge has no druid trainer|class=DRUID
goto|Portal to Teldrassil|map=Darnassus|mapid=1457|x=29.1|y=41.2|era=1|radius=30
goto|Rut'theran Village flight master|map=Teldrassil|mapid=1438|x=58.4|y=93.9|era=1|radius=30
fly|Feathermoon|note=From Rut'theran Village, fly to Feathermoon Stronghold.
turnin|Return to Troyas|qid=2943|npc=Troyas Moonbreeze|map=Feralas|mapid=1444|x=31.8|y=45.5
goto|Boat to The Forgotten Coast|map=Feralas|mapid=1444|x=31|y=39.8|era=1|radius=30
accept|Zapped Giants|qid=7003|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4|note=Take the boat to the mainland: Zorbin Fandazzle waits on the dock where it lands.
accept|Fuel for the Zapping|qid=7721|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
complete|Fuel for the Zapping|qid=7721|map=Feralas|mapid=1444|x=44.9|y=48.6|era=1|note=The Sea Sprays (46-47) wash along the shore just south of the dock: they drop the Water Elemental Cores as well as the Sea Elementals (47) do. The Wave and Deep Striders (47) wade in the water off the same beach: zap them with Zorbin's Ultra-Shrinker first, and shrunken they lose their elite strength. The Ultra-Shrinker lasts two hours: hand both quests back to Zorbin Fandazzle before you leave the coast. Collect 10 Water Elemental Core from Sea Elemental: Water Elemental Core, from the Sea Sprays
complete|Zapped Giants|qid=7003|map=Feralas|mapid=1444|x=44.1|y=49.1|era=1|note=Use Zorbin's Ultra-Shrinker: Zorbin's Ultra-Shrinker, on the Wave and Deep Striders in the water; Collect 15 Miniaturization Residue from Zapped Deep Strider
turnin|Zapped Giants|qid=7003|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4|note=Back to Zorbin Fandazzle on the dock.
turnin|Fuel for the Zapping|qid=7721|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
turnin|A Visit to Gregan|qid=4142|npc=Gregan Brewspewer|map=Feralas|mapid=1444|x=45.1|y=25.5|note=Ride north-east from the dock past the Twin Colossals to Gregan Brewspewer's camp. He brews the Videre Elixir from an Evoroot: take his errand for one.
accept|The Giant Guardian|qid=2844|npc=Rockbiter|map=Feralas|mapid=1444|x=42.3|y=22|note=The giant Rockbiter sits just north-west of Gregan Brewspewer's camp.
note|Collect Evoroot|map=Feralas|mapid=1444|x=44.5|y=10.2|era=1|note=The Evoroot grows inside a ruined building north of Rockbiter: climb in through the break in its wall from the ledge beside it. Or the front door: Miblon Snarltooth guards it, and the Bait Gregan sells draws him off when you use it beside him. Half the players in our recordings went in that way, half through the wall.
turnin|The Giant Guardian|qid=2844|npc=Shay Leafrunner|map=Feralas|mapid=1444|x=38.2|y=10.3|note=Ride west into the Ravenwind Ruins: Shay Leafrunner hides in the small round building at the back. Open the chest beside her for Shay's Bell: it lasts 15 minutes, like the quest.
accept|Wandering Shay|qid=2845|npc=Shay Leafrunner|map=Feralas|mapid=1444|x=38.2|y=10.3
complete|Wandering Shay|qid=2845|map=Feralas|mapid=1444|x=38.2|y=10.3|era=1|note=Collect Shay's Bell from Shay's Chest
complete|Wandering Shay|qid=2845|map=Feralas|mapid=1444|x=42.3|y=21.9|era=1|note=Lead Shay Leafrunner back to Rockbiter at walking pace: she wanders off, so ring the bell to call her back (not in combat), and clear the harpies on the way before she reaches them. Shay's Bell; Take Shay Leafrunner to Rockbiter's camp
turnin|Wandering Shay|qid=2845|npc=Rockbiter|map=Feralas|mapid=1444|x=42.3|y=22
turnin|The Videre Elixir|qid=4041|npc=Gregan Brewspewer|map=Feralas|mapid=1444|x=45.1|y=25.5|note=Back to Gregan Brewspewer's camp, just south-east of Rockbiter: the Evoroot buys three Videre Elixirs. Keep them: Donova Snowden takes one at the start of the next guide, and Gaeriyan in Gadgetzan shows himself only to someone who has drunk one.
complete|The Videre Elixir|qid=3909|map=Feralas|mapid=1444|x=45.1|y=25.5|note=Collect Videre Elixir from Gregan Brewspewer
note|Get the flight path at Thalanaar|npc=Thyssiana|map=Feralas|mapid=1444|x=89.4|y=45.8|note=Ride east along the road to Thalanaar, on the Thousand Needles border: the next guide flies from there.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_50_60_03_WINTERSPRING|title=Winterspring, Felwood, Tanaris & Un'Goro Crater|bracket=50-60|faction=Alliance|levels=53-55|zone=Winterspring|confidence=external|source=polestar|next=AP_ALLIANCE_50_60_04_WESTERN_PLAGUELANDS
fly|Everlook
accept|Trouble in Winterspring!|qid=6603|npc=Meggi Peppinrocker|map=Winterspring|mapid=1452|x=61.2|y=38.1|note=The flight lands in Everlook: Meggi Peppinrocker and Umi stand around the town before you ride west. Meggi Peppinrocker, for Donova Snowden: walks around Everlook, look inside the circle on the map
accept|Are We There, Yeti?|qid=3783|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7|note=Umi Rumplesnicker: the Rogue Ice Thistles on the road west carry the furs
complete|Moontouched Wildkin|qid=978|map=Winterspring|mapid=1452|x=63.4|y=38.4|era=1|note=Moontouched Feathers lie on the ground all along the road west to Donova Snowden, where the Ragged Owlbeasts (53) roam: pick them up as you ride. The same road crosses the Rogue Ice Thistles' ground (about one in three drops a Thick Yeti Fur for Umi) and the Fledgling Chillwinds' (about one in five drops an Uncracked Chillwind Horn for Felnok Steelspring): work both here, around the road's middle. Careful: both are 53-55: pull the lower ones and take them one at a time. Collect 10 Moontouched Feather
complete|Are We There, Yeti?|qid=3783|map=Winterspring|mapid=1452|x=45.8|y=37.4|era=1|note=Collect 10 Thick Yeti Fur from Rogue Ice Thistle: Thick Yeti Fur, from the Rogue Ice Thistles
complete|Chillwind Horns|qid=4809|map=Winterspring|mapid=1452|x=46.4|y=38.5|era=1|note=Collect 8 Uncracked Chillwind Horn from Fledgling Chillwind: Uncracked Chillwind Horn, from the Fledgling Chillwinds
turnin|The Videre Elixir|qid=3909|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Donova Snowden camps beside the hot springs at the western end of the road. With the Videre Elixir from Gregan
turnin|Trouble in Winterspring!|qid=6603|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Donova Snowden camps beside the hot springs at the western end of the road.
accept|Threat of the Winterfall|qid=5082|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Meet at the Grave|qid=3912|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Gaeriyan, at the graveyard just east of Gadgetzan, later in this guide
note|Collect Empty Firewater Flask from Winterfall Totemic|map=Winterspring|mapid=1452|x=32.4|y=37.6|era=1|note=The western Winterfall camp sits in the hills between Donova Snowden and the tunnel. Any furbolg here can drop an Empty Firewater Flask (about one in ten: it comes within the kills these quests need): right-click it. They also drop Winterfall Ritual Totems (about one in thirty) and Runecloth, which only matter if you are Neutral (the totem) or Friendly (Meilosh's Runecloth) with the Timbermaw: keep them then. Careful: the Pathfinders are 53 and the Totemics 54, but the Den Watchers inside the camp are 55: take the camp from its edge and pull one at a time.
accept|Winterfall Firewater|qid=5083
complete|Threat of the Winterfall|qid=5082|map=Winterspring|mapid=1452|x=32.4|y=37.1|era=1|note=Kill 8 Winterfall Pathfinder; Kill 8 Winterfall Den Watcher; Kill 8 Winterfall Totemic
accept|Winterfall Ritual Totem|qid=8471|note=Kernda takes the totem; the quest needs Neutral with the Timbermaw; the reputation guide gets you there. For Kernda in Timbermaw Hold, later in this guide: keep it
turnin|Threat of the Winterfall|qid=5082|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
turnin|Winterfall Firewater|qid=5083|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Falling to Corruption|qid=5084|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=The Deadwood cauldron in Felpaw Village, at the Felwood end of the tunnel
goto|Timbermaw Hold, Felwood side|map=Felwood|mapid=1448|x=64.7|y=8.2|era=1|radius=30|note=Through Timbermaw Hold's tunnel, just north of Donova Snowden, to Felwood.
turnin|Falling to Corruption|qid=5084|npc=Deadwood Cauldron|map=Felwood|mapid=1448|x=60.1|y=5.8|note=The Deadwood cauldron stands at the top of Felpaw Village, just west of the cave mouth.
accept|Mystery Goo|qid=5085|npc=Deadwood Cauldron|map=Felwood|mapid=1448|x=60.1|y=5.8|why=Starts at an object: Deadwood Cauldron|note=Mystery Goo: Donova Snowden, on this guide's Winterspring loop: keep it
note|Get the flight path at Talonbranch Glade|npc=Mishellena|map=Felwood|mapid=1448|x=62.4|y=24.1|note=Ride south from the cave to Talonbranch Glade, the night elves' camp on the road.
fly|Ratchet
fly|Theramore
goto|Ratchet|map=The Barrens|mapid=1413|x=65.8|y=43.8|era=1|radius=30|note=From Theramore, ride west into the The Barrens and north up the coast to Ratchet.
note|Get the flight path at Ratchet|npc=Bragok|map=The Barrens|mapid=1413|x=63|y=37.1
accept|Volcanic Activity|qid=4502|npc=Liv Rizzlefix|map=The Barrens|mapid=1413|x=62.4|y=38.7|note=Liv Rizzlefix: the ash is in Un'Goro; inside
complete|The Stone Circle|qid=3444|map=The Barrens|mapid=1413|x=62.5|y=38.5|era=1|note=The Stone Circle stands on the hill just south-west of the flight master. Collect Stone Circle from Marvon's Chest
turnin|Seeking Spiritual Aid|qid=5158|npc=Islen Waterseer|map=The Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer stands on the coast south-east of town.
accept|Cleansed Water Returns to Felwood|qid=5159|npc=Islen Waterseer|map=The Barrens|mapid=1413|x=65.8|y=43.8|note=For Greta in Felwood, later in this guide: keep it
goto|Ratchet flight master|map=The Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30
fly|Gadgetzan
turnin|March of the Silithid|qid=4493|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Gadgetzan's Auction House is the last one before Un'Goro. There, A-Me 01 (Chasing A-Me 01) asks for a Mithril Casing, an Engineering item, before her escort: buy one here if you want that chain. Alchemist Pestlezugg, inside
accept|Bungle in the Jungle|qid=4496|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27
accept|Super Sticky|qid=4504|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=Tran'rek, north side of town: the tar is in Un'Goro
note|Use Videre Elixir|map=Tanaris|mapid=1446|x=54|y=28.7|era=1|note=Gaeriyan is a ghost at the graveyard just east of town: drink a Videre Elixir there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby.
turnin|Meet at the Grave|qid=3912|npc=Gaeriyan|map=Tanaris|mapid=1446|x=54|y=23.3
accept|A Grave Situation|qid=3913|npc=Gaeriyan|map=Tanaris|mapid=1446|x=54|y=23.3
turnin|A Grave Situation|qid=3913|npc=A Conspicuous Gravestone|map=Tanaris|mapid=1446|x=53.8|y=29
accept|Linken's Sword|qid=3914|npc=A Conspicuous Gravestone|map=Tanaris|mapid=1446|x=53.8|y=29|why=Starts at an object: A Conspicuous Gravestone|note=Linken in Marshal's Refuge, Un'Goro: keep it
turnin|The Stone Circle|qid=3444|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9|note=Ride south-west to Marvon Rivetseeker's camp at the Broken Pillar.
note|Marvon Rivetseeker's next task, Into the Depths, is inside the Sunken Temple: skip it.
goto|Gadgetzan|map=Tanaris|mapid=1446|x=51|y=29.3|era=1|radius=30
goto|Gadgetzan flight master|map=Tanaris|mapid=1446|x=51|y=29.3|era=1|radius=30
fly|Marshal's Refuge
accept|Lost!|qid=4492|npc=Spraggle Frock|map=Un'Goro Crater|mapid=1449|x=43.6|y=8.5|note=Fly from Gadgetzan to Marshal's Refuge. Spraggle Frock's friend Ringo has gone missing; Linken stands at the back of the refuge, with J.D. Collie in the cave behind him; Karna Remtravel stands just outside, on the way out east.
accept|Beware of Pterrordax|qid=4501|npc=Beware of Pterrordax|map=Un'Goro Crater|mapid=1449|x=43.5|y=8.3|why=Starts at an object: Beware of Pterrordax|note=The wooden sign beside Spraggle Frock
turnin|Linken's Sword|qid=3914|npc=Linken|map=Un'Goro Crater|mapid=1449|x=44.6|y=8.3
accept|A Gnome's Assistance|qid=3941|npc=Linken|map=Un'Goro Crater|mapid=1449|x=44.6|y=8.3
turnin|A Gnome's Assistance|qid=3941|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, below ground
accept|Linken's Memory|qid=3942|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=For Eridan Bluewind in Felwood, later in this guide: keep it
accept|The Northern Pylon|qid=4285|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, below ground
accept|Chasing A-Me 01|qid=4243|npc=Karna Remtravel|map=Un'Goro Crater|mapid=1449|x=46.2|y=13.4
complete|The Northern Pylon|qid=4285|map=Un'Goro Crater|mapid=1449|x=56.5|y=12.5|era=1|note=The pylon stands on the slope east of the refuge. Pterrordax circle the slopes around it: they count for Spraggle Frock. Careful: King Mosh (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away. Click Northern Crystal Pylon
complete|Beware of Pterrordax|qid=4501|map=Un'Goro Crater|mapid=1449|x=56.4|y=11.4|era=1|note=Kill 10 Pterrordax; Kill 15 Frenzied Pterrordax
turnin|Chasing A-Me 01|qid=4243|npc=A-Me 01|map=Un'Goro Crater|mapid=1449|x=67.5|y=16.8|note=Ride east to Ironstone Plateau, where the robot stands among the gorillas. Stay out of the deep cave there. Below ground
complete|The Apes of Un'Goro|qid=4289|map=Un'Goro Crater|mapid=1449|x=67.7|y=16.6|era=1|note=The gorillas live on Ironstone Plateau, just east of the pylon: take the pelts for Torwa Pathfinder now, while you are up here. Stay out of the deepest cave: U'cha is level 55. Careful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds. Collect 2 Un'Goro Gorilla Pelt from Un'Goro Gorilla: Un'Goro Gorilla Pelt; below ground; Collect 2 Un'Goro Stomper Pelt from Un'Goro Stomper: Un'Goro Stomper Pelt; below ground; Collect 2 Un'Goro Thunderer Pelt from Un'Goro Thunderer: Un'Goro Thunderer Pelt; below ground
turnin|Beware of Pterrordax|qid=4501|npc=Spraggle Frock|map=Un'Goro Crater|mapid=1449|x=43.6|y=8.7
accept|Roll the Bones|qid=3882|npc=Spark Nilminer|map=Un'Goro Crater|mapid=1449|x=43.4|y=7.5
accept|Alien Ecology|qid=3883|npc=Hol'anyee Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.3
accept|Expedition Salvation|qid=3881|npc=Williden Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.2
accept|The Eastern Pylon|qid=4287|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, below ground
accept|The Western Pylon|qid=4288|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
complete|Super Sticky|qid=4504|map=Un'Goro Crater|mapid=1449|x=45.7|y=15.5|era=1|note=The Tar Beasts and Tar Lords wallow in the Lakkari Tar Pits, south of the refuge on the way down into the crater. Collect 12 Super Sticky Tar from Tar Lord
complete|Bungle in the Jungle|qid=4496|map=Un'Goro Crater|mapid=1449|x=45.5|y=72.3|era=1|note=Tar Beasts wallow in the Lakkari Tar Pits; the fire elementals of Fire Plume Ridge in the middle carry the ash; the Gorishi wasps of the Slithering Scar in the south carry the gland. Every creature in the crater can drop Un'Goro Soil. Careful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd. Collect Gorishi Scent Gland from Gorishi Reaver
turnin|The Scent of Lar'korwi|qid=4291|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Torwa Pathfinder camps at the foot of the ramp into the crater. The Scent of Lar'korwi, if you still carry it from the first visit
accept|The Bait for Lar'korwi|qid=4292|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|The Apes of Un'Goro|qid=4289|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=The pelts come from the gorillas on Ironstone Plateau
turnin|Microcrystal Contamination|qid=87494|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Microcrystal Contamination, if a ravasaur dropped the scale since the first visit
accept|Uncanny Crystal|qid=87492|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
complete|Uncanny Crystal|qid=87492|map=Un'Goro Crater|mapid=1449|x=66.1|y=75.2|era=1|note=The Damaged Blue Crystal is a short ride west of Torwa Pathfinder's camp. Collect Damaged Blue Crystal
turnin|Uncanny Crystal|qid=87492|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
turnin|The Apes of Un'Goro|qid=4289|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|The Mighty U'cha|qid=4301|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
complete|The Apes of Un'Goro|qid=4289|map=Un'Goro Crater|mapid=1449|x=62.6|y=19.7|era=1|note=The gorillas live on Ironstone Plateau, east of Marshal's Refuge. Keep their pelts for Torwa Pathfinder. Stay out of the deepest cave: U'cha is level 55. Careful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds. Collect 2 Un'Goro Gorilla Pelt from Un'Goro Gorilla: Un'Goro Gorilla Pelt; below ground; Collect 2 Un'Goro Stomper Pelt from Un'Goro Stomper: Un'Goro Stomper Pelt; below ground; Collect 2 Un'Goro Thunderer Pelt from Un'Goro Thunderer: Un'Goro Thunderer Pelt; below ground
turnin|The Apes of Un'Goro|qid=4289|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|The Mighty U'cha|qid=4301|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
complete|The Mighty U'cha|qid=4301|map=Un'Goro Crater|mapid=1449|x=68.1|y=12.6|era=1|note=Ride north along the east side to the gorilla plateau. U'cha, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first. Collect U'cha's Pelt from U'cha: Below ground
note|Use Torwa's Pouch|map=Un'Goro Crater|mapid=1449|x=79.7|y=49.8|era=1|note=Lar'korwi is level 56, a level or two above you here, and raptors surround his lair.
complete|The Bait for Lar'korwi|qid=4292|map=Un'Goro Crater|mapid=1449|x=79.7|y=49.8|era=1|note=Use Preserved Threshadon Meat; Use Preserved Pheromone Mixture; Collect Lar'korwi's Head from Lar'korwi
complete|The Eastern Pylon|qid=4287|map=Un'Goro Crater|mapid=1449|x=77.2|y=50|era=1|note=The pylon stands on the eastern cliffs above Lar'korwi's lair; the expedition's Crate of Foodstuffs sits at the abandoned camp in the eastern jungle. Click Eastern Crystal Pylon
complete|Expedition Salvation|qid=3881|map=Un'Goro Crater|mapid=1449|x=68.4|y=36.6|era=1|note=Collect Crate of Foodstuffs
turnin|The Mighty U'cha|qid=4301|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Cross the south of the crater to Torwa Pathfinder by the ramp.
turnin|The Bait for Lar'korwi|qid=4292|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
complete|Bungle in the Jungle|qid=4496|map=Un'Goro Crater|mapid=1449|x=70.7|y=65.8|era=1|note=Collect 5 Un'Goro Soil from Bloodpetal Thresher
complete|Volcanic Activity|qid=4502|map=Un'Goro Crater|mapid=1449|x=54|y=54.8|era=1|note=Collect 9 Un'Goro Ash from Scorching Elemental
complete|Alien Ecology|qid=3883|map=Un'Goro Crater|mapid=1449|x=48.7|y=85.3|era=1|note=West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae. Use Unused Scraping Vial; Collect Hive Wall Sample from Gorishi Hive Hatchery
complete|Expedition Salvation|qid=3881|map=Un'Goro Crater|mapid=1449|x=38.5|y=66.3|era=1|note=West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's Research Equipment lies in the south-west jungle. Careful: Gruff (57), a rare devilsaur, prowls the south around 38,75: if you meet him, ride away. Collect Research Equipment
complete|Roll the Bones|qid=3882|map=Un'Goro Crater|mapid=1449|x=36.3|y=65.2|era=1|note=Collect 8 Dinosaur Bone
complete|The Western Pylon|qid=4288|map=Un'Goro Crater|mapid=1449|x=23.9|y=59.2|era=1|note=The pylon stands on the western cliffs. Click Western Crystal Pylon
accept|Finding the Source|qid=974|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.8|y=50.5|note=North-east from the pylon to Golakka Hot Springs: Krakle the goblin sits by the water.
complete|Finding the Source|qid=974|map=Un'Goro Crater|mapid=1449|x=49.7|y=45.6|era=1|note=The lava vents are near the top of Fire Plume Ridge, to the east. Use Krakle's Thermometer; Click Fire Plume Ridge Hot Spot
turnin|Finding the Source|qid=974|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.9|y=50.2|note=Back west to Krakle at the hot springs.
accept|The New Springs|qid=980|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.9|y=50.2|note=Ends with Donova Snowden in Winterspring, later in this guide: keep it
turnin|Lost!|qid=4492|npc=Ringo|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9|note=Ringo sits on the south-east slope of Fire Plume Ridge, in the middle of the crater. Below ground
accept|A Little Help From My Friends|qid=4491|npc=Ringo|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9
goto|Escort Ringo|map=Un'Goro Crater|mapid=1449|x=43.7|y=8.3|era=1|radius=30|note=Ringo faints along the way to Marshal's Refuge, and Spraggle's Canteen wakes him.
complete|A Little Help From My Friends|qid=4491|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9|era=1|note=Use Spraggle's Canteen; Escort Ringo to Spraggle Frock at Marshal's Refuge
turnin|A Little Help From My Friends|qid=4491|npc=Spraggle Frock|map=Un'Goro Crater|mapid=1449|x=43.6|y=8.7
turnin|Roll the Bones|qid=3882|npc=Spark Nilminer|map=Un'Goro Crater|mapid=1449|x=43.4|y=7.5
turnin|Alien Ecology|qid=3883|npc=Hol'anyee Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.3
turnin|Expedition Salvation|qid=3881|npc=Williden Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.2
turnin|The Northern Pylon|qid=4285|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, below ground
turnin|The Eastern Pylon|qid=4287|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
turnin|The Western Pylon|qid=4288|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
accept|Making Sense of It|qid=4321|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
turnin|Making Sense of It|qid=4321|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
goto|Marshal's Refuge flight master|map=Un'Goro Crater|mapid=1449|x=45.3|y=6|era=1|radius=30
fly|Gadgetzan
turnin|Bungle in the Jungle|qid=4496|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Alchemist Pestlezugg, inside
turnin|Super Sticky|qid=4504|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7
note|Pestlezugg's next task, Pawn Captures Queen, sends you back to the Gorishi Hive Queen in the Slithering Scar: skip it.
goto|Gadgetzan flight master|map=Tanaris|mapid=1446|x=51|y=29.3|era=1|radius=30
fly|Ratchet
turnin|Volcanic Activity|qid=4502|npc=Liv Rizzlefix|map=The Barrens|mapid=1413|x=62.4|y=38.7|note=Liv Rizzlefix, inside
goto|Ratchet flight master|map=The Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30
fly|Astranaar
goto|The Emerald Sanctuary|map=Felwood|mapid=1448|x=51.2|y=82.1|era=1|radius=30|note=Ride north out of Astranaar into Felwood to the Emerald Sanctuary, the druids' camp by the road.
turnin|Felbound Ancients|qid=4441|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6|note=Eridan Bluewind stands inside, in the Emerald Sanctuary. Eridan Bluewind, inside
turnin|Cleansed Water Returns to Felwood|qid=5159|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
accept|Dousing the Flames of Protection|qid=5165|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
accept|To Winterspring!|qid=5249|npc=Ivy Leafrunner|map=Felwood|mapid=1448|x=50.9|y=81.6|note=Ivy Leafrunner: for Wynd Nightchaser in Starfall Village, later in this guide; keep it
accept|Purified!|qid=4442|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6
turnin|Purified!|qid=4442|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6|note=Wait a moment for Eridan Bluewind
note|Eridan Bluewind's next task, Ancient Spirit, ends with Kayneth Stillwind at Forest Song, south of the route once Felwood is done: skip it.
turnin|Linken's Memory|qid=3942|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6
note|Eridan Bluewind's next task, Silver Heart, sends you to the Irontree Stompers in the north and back here: skip it.
complete|Dousing the Flames of Protection|qid=5165|map=Felwood|mapid=1448|x=37.7|y=52.7|era=1|note=Shadow Hold is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the Blood Red Key about once in thirty kills, and it opens Arko'narin's cell. Use Purified Moonwell Water; Click Brazier of Malice: Brazier of Malice, below ground; Click Brazier of Suffering: Brazier of Suffering, below ground; Click Brazier of Pain: Brazier of Pain, below ground; Click Brazier of Hatred: Brazier of Hatred, below ground
note|Collect Blood Red Key from Jaedenar Warlock|map=Felwood|mapid=1448|x=36.6|y=55.1|era=1
accept|A Strange Red Key|qid=5202
turnin|A Strange Red Key|qid=5202|npc=Captured Arko'narin|map=Felwood|mapid=1448|x=36.2|y=55.5|note=Captured Arko'narin, in her cell; below ground
accept|Rescue From Jaedenar|qid=5203|npc=Captured Arko'narin|map=Felwood|mapid=1448|x=36.2|y=55.5
goto|Arko'narin|map=Felwood|mapid=1448|x=35.4|y=59.1|era=1|radius=30|note=Lead her out of Shadow Hold and keep her alive until she is outside the cave: clear the way back first.
complete|Rescue From Jaedenar|qid=5203|note=Protect Arko'narin out of Shadow Hold
turnin|Dousing the Flames of Protection|qid=5165|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
turnin|Rescue From Jaedenar|qid=5203|npc=Jessir Moonbow|map=Felwood|mapid=1448|x=51.3|y=82.1
accept|Retribution of the Light|qid=5204|npc=Jessir Moonbow|map=Felwood|mapid=1448|x=51.3|y=82.1
accept|A Final Blow|qid=5242|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2|note=A Final Blow is a group quest at this level: Moora (52), Salia (54) and Shadow Lord Fel'dan (57) fight together at the back of Shadow Hold. Grouping up is encouraged, look for people to do it with. Skip it if you are alone.
complete|Retribution of the Light|qid=5204|map=Felwood|mapid=1448|x=38.3|y=50.5|era=1|note=Back into Shadow Hold: the succubus Rakaiah (56) waits on the way to its deepest chamber, with Trey Lightforge's remains beside her. Careful: Rakaiah is level 56: clear the cultists around her first and fight her at full health. Kill Rakaiah: Rakaiah, below ground
turnin|Retribution of the Light|qid=5204|npc=Remains of Trey Lightforge|map=Felwood|mapid=1448|x=38.4|y=50.5|note=Remains of Trey Lightforge, below ground
accept|The Remains of Trey Lightforge|qid=5385|npc=Remains of Trey Lightforge|map=Felwood|mapid=1448|x=38.4|y=50.5
complete|A Final Blow|qid=5242|map=Felwood|mapid=1448|x=38.8|y=46.9|era=1|note=Moora and Salia guard Shadow Lord Fel'dan in Shadow Hold's deepest chamber, just past Rakaiah. Careful: The three bosses fight as a group. Kill the nearby mobs first so you don't pull extra enemies. Kill Moora: Moora, below ground; Kill Salia: Salia, below ground; Collect Shadow Lord Fel'dan's Head from Shadow Lord Fel'dan: Shadow Lord Fel'dan; below ground
turnin|The Remains of Trey Lightforge|qid=5385|npc=Jessir Moonbow|map=Felwood|mapid=1448|x=51.3|y=82.1|note=Ride back south-east to the Sanctuary.
turnin|Salve via Hunting|qid=5882|npc=Arathandris Silversky|map=Felwood|mapid=1448|x=54.1|y=86.8|note=Arathandris Silversky is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards (from both trips into Shadow Hold) on the spot.
turnin|A Final Blow|qid=5242|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
goto|Timbermaw Hold|map=Felwood|mapid=1448|x=64.7|y=8.2|era=1|radius=30|note=Ride north up the road to the cave mouth of Timbermaw Hold.
turnin|Deadwood Ritual Totem|qid=8470|npc=Kernda|map=Felwood|mapid=1448|x=65.4|y=2.8|note=Kernda stands just inside the Timbermaw Hold cave: she needs Neutral with the Timbermaw; the reputation guide gets you there. Kernda: walks around here: look inside the circle on the map
turnin|Winterfall Ritual Totem|qid=8471|npc=Kernda|map=Felwood|mapid=1448|x=65.4|y=2.8|note=Kernda: walks around here: look inside the circle on the map
accept|Runecloth|qid=6031|npc=Meilosh|map=Felwood|mapid=1448|x=65.7|y=2.8|era=1|note=Meilosh, just inside the cave beside Kernda, takes thirty Runecloth from Friendly with the Timbermaw; the reputation guide gets you there. Meilosh; below ground
turnin|Runecloth|qid=6031|npc=Meilosh|map=Felwood|mapid=1448|x=65.7|y=2.8|era=1
goto|Into Winterspring|map=Winterspring|mapid=1452|x=28|y=34.6|era=1|radius=30|note=Through Timbermaw Hold's tunnel to its Winterspring end.
turnin|The New Springs|qid=980|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Ride on to Donova Snowden's camp beside the hot springs.
note|The New Springs' follow-up, Strange Sources, is at Darkwhisper Gorge's mouth among elite giants and Hederine: skip it.
turnin|Mystery Goo|qid=5085|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Toxic Horrors|qid=5086|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=The Toxic Horrors are just back through the tunnel, in Felwood
goto|The Toxic Horrors|map=Felwood|mapid=1448|x=50.6|y=22.4|era=1|radius=30|note=Back through the tunnel to Felwood and south past Talonbranch Glade: the Toxic Horrors (53) roam the north-eastern tip of Irontree Woods.
complete|Toxic Horrors|qid=5086|map=Felwood|mapid=1448|x=50.6|y=22.4|era=1|note=Careful: Ancient Irontree Walkers, level 59 elites, stand among the Toxic Horrors: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull. Collect 3 Toxic Horror Droplet from Toxic Horror
goto|Donova Snowden|map=Winterspring|mapid=1452|x=31.3|y=45.2|era=1|radius=30|note=Back north through Timbermaw Hold's tunnel to Donova Snowden.
turnin|Toxic Horrors|qid=5086|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Winterfall Runners|qid=5087|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
complete|Winterfall Runners|qid=5087|map=Winterspring|mapid=1452|x=27.9|y=34.5|era=1|note=The Winterfall Runners (57) carry their crates along the road between Frostfire Hot Springs and Felwood's tunnel. Careful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with Feign Death, and they then gather by the lake so you can take the next quest. Careful: the Winterfall Runners are 57, over you here: pull one at a time, away from the camp. Collect Winterfall Crate from Winterfall Runner
turnin|Winterfall Runners|qid=5087|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Enraged Wildkin|qid=6604|npc=Harlo Wigglesworth|map=Winterspring|mapid=1452|x=61.1|y=38.4|note=Ride east along the road to Everlook. Harlo Wigglesworth: for Jaron Stoneshaper in Starfall Village, just back up the road
accept|The Everlook Report|qid=6028|npc=Gregor Greystone|map=Winterspring|mapid=1452|x=61.3|y=38.9|note=Gregor Greystone: keep it for the Plaguelands, on the next guide; inside
accept|Duke Nicholas Zverenhoff|qid=6030|npc=Gregor Greystone|map=Winterspring|mapid=1452|x=61.3|y=38.9
turnin|To Winterspring!|qid=5249|npc=Wynd Nightchaser|map=Winterspring|mapid=1452|x=52|y=30.3|note=Ride back north-west to Starfall Village on its hill: Wynd Nightchaser and Jaron Stoneshaper stand together.
accept|The Ruins of Kel'Theril|qid=5244|npc=Wynd Nightchaser|map=Winterspring|mapid=1452|x=52|y=30.3
turnin|The Ruins of Kel'Theril|qid=5244|npc=Jaron Stoneshaper|map=Winterspring|mapid=1452|x=52.1|y=30.4
accept|Troubled Spirits of Kel'Theril|qid=5245|npc=Jaron Stoneshaper|map=Winterspring|mapid=1452|x=52.1|y=30.4|note=The relics are in the ruins just south of Starfall
turnin|Enraged Wildkin|qid=6604|npc=Jaron Stoneshaper|map=Winterspring|mapid=1452|x=52.1|y=30.4
accept|Enraged Wildkin|qid=4861|npc=Jaron Stoneshaper|map=Winterspring|mapid=1452|x=52.1|y=30.4
complete|Troubled Spirits of Kel'Theril|qid=5245|map=Winterspring|mapid=1452|x=55.1|y=43|era=1|note=Aurora Skycaller in the Eastern Plaguelands takes the four relic fragments, in the next guide. Use Jaron's Pick; Collect First Relic Fragment from Highborne Relic Fragment; Collect Third Relic Fragment from Highborne Relic Fragment; Collect Fourth Relic Fragment from Highborne Relic Fragment; Collect Second Relic Fragment from Highborne Relic Fragment
complete|Are We There, Yeti?|qid=3783|map=Winterspring|mapid=1452|x=45.8|y=37.4|era=1|note=Still short of Thick Yeti Furs or Uncracked Chillwind Horns? The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road west of Everlook, toward Donova Snowden. The hills east of Everlook hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there. Collect 10 Thick Yeti Fur from Rogue Ice Thistle: Thick Yeti Fur, from the Rogue Ice Thistles
complete|Chillwind Horns|qid=4809|map=Winterspring|mapid=1452|x=46.4|y=38.5|era=1|note=Collect 8 Uncracked Chillwind Horn from Fledgling Chillwind: Uncracked Chillwind Horn, from the Fledgling Chillwinds
turnin|Chillwind Horns|qid=4809|npc=Felnok Steelspring|map=Winterspring|mapid=1452|x=61.6|y=38.6
turnin|Are We There, Yeti?|qid=3783|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7
accept|Are We There, Yeti?|qid=977|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7
complete|Are We There, Yeti?|qid=977|map=Winterspring|mapid=1452|x=65.9|y=43.6|era=1|note=Check the two outdoor Matriarchs (56) on the western slope of the yetis' hills. Leave the Patriarchs (57) and the cave alone. If you don't get both horns on this pass, skip the hunt and Umi's hand-in. Collect 2 Pristine Yeti Horn: Loot the horns from Ice Thistle Matriarchs
turnin|Are We There, Yeti?|qid=977|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7
note|Umi's next task scares three goblins in Everlook, Gadgetzan and Un'Goro, behind the route now: skip it.
turnin|Enraged Wildkin|qid=4861|npc=Damaged Crate|map=Winterspring|mapid=1452|x=59|y=59.7|note=Ride south-east from Everlook down the valley to Jaron Stoneshaper's damaged crate in the snow at Mazthoril, with his wrecked wagon just east of it.
accept|Enraged Wildkin|qid=4863|npc=Damaged Crate|map=Winterspring|mapid=1452|x=59|y=59.7|why=Starts at an object: Damaged Crate
turnin|Enraged Wildkin|qid=4863|npc=Jaron's Wagon|map=Winterspring|mapid=1452|x=61.4|y=60.7
note|Get the flight path at Moonglade|npc=Sindrayl|map=Moonglade|mapid=1450|x=48|y=67.3|note=Ride back north up the valley and west along the road to the tunnel at Winterspring's western end, where Salfa stands. Walk into Timbermaw Hold and take the Moonglade branch of the tunnel down to Moonglade. Sindrayl, Moonglade's flight master, stands south of the lake, outside Nighthaven: learn the flight path from him. The flight master in Nighthaven itself flies only Druids, from her gossip, and has no flight path to learn. The next guide flies on from here.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_50_60_04_WESTERN_PLAGUELANDS|title=Western & Eastern Plaguelands|bracket=50-60|faction=Alliance|levels=55-56|zone=Western Plaguelands|confidence=external|source=polestar|next=LP_50_60_MOUNT_HYJAL
fly|Rut'theran Village|note=The Darnassus, Moonglade and Ironforge stops are for players coming from the previous guides with their quests; opened with none of those quests in the log, the guide starts at Chillwind Camp.
turnin|Moontouched Wildkin|qid=978|npc=Erelas Ambersky|map=Teldrassil|mapid=1438|x=55.5|y=92|note=The flight lands in Rut'theran Village. Erelas Ambersky stands a short walk north-west of the flight master.
note|Erelas Ambersky' next task sends you back to Ranshalla in Winterspring, behind the route now: skip it.
goto|Portal to Darnassus|map=Teldrassil|mapid=1438|x=55.9|y=89.3|era=1|radius=30
accept|The New Frontier|qid=1047|npc=Herald Moonstalker|map=Darnassus|mapid=1457|x=41|y=44|note=Herald Moonstalker stands by the Temple of the Moon.
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30
turnin|The New Frontier|qid=1047|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6|note=Fandral stands at the top of the druids' building of the Cenarion Enclave; Mathrengyl Bearwalker, next, is lower down inside it. Arch Druid Fandral Staghelm, upstairs
accept|The New Frontier|qid=6761|npc=Arch Druid Fandral Staghelm|map=Darnassus|mapid=1457|x=35.1|y=9.6
goto|Cenarion Enclave|map=Darnassus|mapid=1457|x=35.8|y=11.6|era=1|radius=30
turnin|The New Frontier|qid=6761|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Mathrengyl Bearwalker, upstairs
accept|Rabine Saturna|qid=6762|npc=Mathrengyl Bearwalker|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Rabine Saturna in Moonglade: Mount Hyjal's Moonglade errand takes you to her, in the next guide; keep it
train|Train at your class trainer|map=Darnassus|mapid=1457|x=35.4|y=8.4|note=Ironforge has no druid trainer|class=DRUID
goto|Portal to Teldrassil|map=Darnassus|mapid=1457|x=29.1|y=41.2|era=1|radius=30
goto|Rut'theran Village flight master|map=Teldrassil|mapid=1438|x=58.4|y=93.9|era=1|radius=30
fly|Auberdine
goto|Boat to Menethil Harbor|map=Darkshore|mapid=1439|x=32.4|y=43.8|era=1|radius=30
goto|Menethil Harbor flight master|map=Wetlands|mapid=1437|x=9.5|y=59.7|era=1|radius=30
fly|Ironforge
turnin|A Little Slime Goes a Long Way|qid=4512|npc=Laris Geardawdle|map=Ironforge|mapid=1455|x=75.5|y=23.4|note=Laris Geardawdle, Hall of Explorers
note|Laris Geardawdle' next task fills his jars in Un'Goro, behind the route now: skip it.
accept|Taking Back Silithus|qid=8275|npc=Cenarion Emissary Jademoon|map=Ironforge|mapid=1455|x=58.2|y=46.8|note=Bubulo Acerbus and Mistina Steelshield each take sixty Wool, sixty Silk and sixty Mageweave, then sixty Runecloth: hand in what you carry (or buy at the Auction House), skip the rest. Cenarion Emissary Jademoon, by the flight master where you land: for Windcaller Proudhorn in Silithus, on the last guide; keep it
turnin|Return to Tymor|qid=3461|npc=Tymor|map=Ironforge|mapid=1455|x=31.4|y=4.8|note=Tymor, Mystic Ward
accept|The Sovereign Imperative|qid=7261|npc=Lieutenant Rotimer|map=Ironforge|mapid=1455|x=32.4|y=63.3|note=Lieutenant Rotimer: for Lieutenant Haggerdin, on the way to Chillwind Camp
turnin|A Donation of Wool|qid=7807|npc=Bubulo Acerbus|map=Ironforge|mapid=1455|x=73.6|y=47.9
turnin|A Donation of Silk|qid=7808|npc=Bubulo Acerbus|map=Ironforge|mapid=1455|x=73.6|y=47.9
turnin|A Donation of Mageweave|qid=7809|npc=Bubulo Acerbus|map=Ironforge|mapid=1455|x=73.6|y=47.9
turnin|A Donation of Runecloth|qid=7811|npc=Bubulo Acerbus|map=Ironforge|mapid=1455|x=73.6|y=47.9
turnin|A Donation of Wool|qid=7802|npc=Mistina Steelshield|map=Ironforge|mapid=1455|x=43.1|y=32.2
turnin|A Donation of Silk|qid=7803|npc=Mistina Steelshield|map=Ironforge|mapid=1455|x=43.1|y=32.2
turnin|A Donation of Mageweave|qid=7804|npc=Mistina Steelshield|map=Ironforge|mapid=1455|x=43.1|y=32.2
turnin|A Donation of Runecloth|qid=7805|npc=Mistina Steelshield|map=Ironforge|mapid=1455|x=43.1|y=32.2
train|Train at your class trainer|map=Ironforge|mapid=1455|x=47.2|y=13.7|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
accept|A Call to Arms: The Plaguelands!|qid=5090|npc=Courier Hammerfall|map=Ironforge|mapid=1455|x=40.6|y=38.2|note=Without the Burning Steppes guide's Chillwind Camp quests: Courier Hammerfall walks the ring of Ironforge and sends you to Commander Ashlam Valorfist, whose camp this guide visits next. Chillwind's chain starts with it.
goto|Ironforge flight master|map=Ironforge|mapid=1455|x=55.9|y=47.9|era=1|radius=30
fly|Southshore
turnin|Thicker Than Water|qid=96812|npc=Orphan Matron Aria|map=Alterac Mountains|mapid=1416|x=21.6|y=73|note=Ride north from Southshore into Alterac and west to the walls of Dalaran: Orphan Matron Aria stands outside them.
turnin|The Sovereign Imperative|qid=7261|npc=Lieutenant Haggerdin|map=Alterac Mountains|mapid=1416|x=39.5|y=81.3|note=Lieutenant Haggerdin camps beside the road north to Chillwind Camp.
note|Get the flight path at Chillwind Camp|npc=Bibilfaz Featherwhistle|map=Western Plaguelands|mapid=1422|x=43|y=85|note=Without the Burning Steppes guide's Chillwind Camp quests: Commander Ashlam Valorfist stands in the middle of the camp. His Clear the Way opens the camp's chain.
turnin|A Call to Arms: The Plaguelands!|qid=5090|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
accept|Clear the Way|qid=5092|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
complete|Clear the Way|qid=5092|map=Western Plaguelands|mapid=1422|x=47.4|y=84.3|era=1|note=Skeletal Flayers and Slavering Ghouls (50) roam the fields just north of the camp. Careful: These undead notice you from far away, and other undead nearby join the fight when one is pulled. Kill 10 Skeletal Flayer; Kill 10 Slavering Ghoul
turnin|Clear the Way|qid=5092|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9|note=Back to the camp: Valorfist, then High Priestess MacDonnell beside him.
accept|The Scourge Cauldrons|qid=5215|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
turnin|The Scourge Cauldrons|qid=5215|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4
accept|Target: Felstone Field|qid=5216|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4|note=Felstone Field's cauldron, later in this guide
note|Get the flight path at Chillwind Camp|npc=Bibilfaz Featherwhistle|map=Western Plaguelands|mapid=1422|x=42.9|y=84.9|note=Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master.
turnin|The Everlook Report|qid=6028|npc=Argent Officer Pureheart|map=Western Plaguelands|mapid=1422|x=42.9|y=83.6
accept|A Plague Upon Thee|qid=5903|npc=Nathaniel Dumah|map=Western Plaguelands|mapid=1422|x=43.3|y=84.8|note=Nathaniel Dumah: the termites come later, in the Plaguewood
accept|All Along the Watchtowers|qid=5097|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9|note=Commander Ashlam Valorfist: the watchtowers stand around Andorhal, on the way to Felstone Field
turnin|Argent Dawn Commission|qid=5401|npc=Argent Officer Pureheart|map=Western Plaguelands|mapid=1422|x=42.9|y=83.6|note=No Argent Dawn Commission yet? Pureheart gives you one here: the scourgestone quests need it.
complete|All Along the Watchtowers|qid=5097|map=Western Plaguelands|mapid=1422|x=40|y=71.6|era=1|note=Use the Beacon Torch at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp, on the way to Felstone Field. Careful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the Fallen Hero of the Horde (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass. Use Beacon Torch; Kill Andorhal Tower One: Mark Andorhal Tower One with the Beacon Torch; Kill Andorhal Tower Two: Mark Andorhal Tower Two with the Beacon Torch; Kill Andorhal Tower Three: Mark Andorhal Tower Three with the Beacon Torch; Kill Andorhal Tower Four: Mark Andorhal Tower Four with the Beacon Torch
complete|Target: Felstone Field|qid=5216|map=Western Plaguelands|mapid=1422|x=36.9|y=57.4|era=1|note=West of Andorhal to Felstone Field: Cauldron Lord Bilemaw (53) guards the cauldron among the Jabbering Ghouls (54). Janice Felstone's ghost wanders by the farmhouse at the field's edge, upstairs; her parcel lies inside the house: take it for Stormwind, at the end of this guide. Collect Felstone Field Cauldron Key from Cauldron Lord Bilemaw
turnin|Target: Felstone Field|qid=5216|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=37.3|y=57.2
accept|Return to Chillwind Camp|qid=5217|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=37.3|y=57.2|why=Starts at an object: Scourge Cauldron
accept|Better Late Than Never|qid=5021|npc=Janice Felstone|map=Western Plaguelands|mapid=1422|x=38.3|y=54.1|note=Janice Felstone, upstairs in the farmhouse
turnin|Better Late Than Never|qid=5021|npc=Janice's Parcel|map=Western Plaguelands|mapid=1422|x=38.7|y=55.3|note=Janice's Parcel, inside
accept|Better Late Than Never|qid=5022|npc=Janice's Parcel|map=Western Plaguelands|mapid=1422|x=38.7|y=55.3|why=Starts at an object: Janice's Parcel|note=For Stormwind: keep it
turnin|Return to Chillwind Camp|qid=5217|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4|note=Back to Chillwind Camp.
accept|Target: Dalson's Tears|qid=5219|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4|note=The cauldron is at Dalson's Tears
turnin|All Along the Watchtowers|qid=5097|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
accept|Alas, Andorhal|qid=211|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9|note=Araj the Summoner is a level 61 elite
note|Collect 20 Minion's Scourgestone from Skeletal Flayer|map=Western Plaguelands|mapid=1422|x=47.4|y=84.3|era=1|note=Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the Argent Dawn Commission (equip it as a trinket first). Careful: These undead notice you from far away, and other undead nearby join the fight when one is pulled. Careful: The Eye of Naxxramas (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts.
accept|Little Pamela|qid=5142|npc=Marlene Redpath|map=Western Plaguelands|mapid=1422|x=49|y=78.8|note=On the road east out of Chillwind Camp, Marlene Redpath's farmhouse stands on Sorrow Hill: her Little Pamela goes to the ghost in Darrowshire, the next stop. Marlene Redpath: keep it for Darrowshire
goto|Into Eastern Plaguelands|map=Eastern Plaguelands|mapid=1423|x=8.8|y=66.2|era=1|radius=30|note=Follow the southern road east out of the Western Plaguelands.
turnin|Little Pamela|qid=5142|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78|note=The ruins of Darrowshire lie south of the road. Pamela Redpath's ghost plays by the ruined house at the south end.
accept|Pamela's Doll|qid=5149|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78
goto|Pamela Redpath's doll|map=Eastern Plaguelands|mapid=1423|x=36.4|y=90.8|era=1|radius=30|note=The three doll pieces are in the ruined houses of Darrowshire. Picking one up can call out ghosts.
complete|Pamela's Doll|qid=5149|map=Eastern Plaguelands|mapid=1423|x=36.4|y=90.8|era=1|note=Use Pamela's Doll's Head
turnin|Pamela's Doll|qid=5149|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78
accept|Auntie Marlene|qid=5152|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78|note=Auntie Marlene, back in the Western Plaguelands: keep it
accept|Uncle Carlin|qid=5241|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78|note=Carlin Redpath at Light's Hope Chapel, on this guide's second ride east: keep it
turnin|Auntie Marlene|qid=5152|npc=Marlene Redpath|map=Western Plaguelands|mapid=1422|x=49.1|y=78.6|note=Ride back west along the road to Marlene Redpath's farmhouse; Joseph Redpath's monument is just north of it. Upstairs
accept|A Strange Historian|qid=5153|npc=Marlene Redpath|map=Western Plaguelands|mapid=1422|x=49|y=78.8|note=Chromie in Andorhal, later on this loop: keep it
complete|A Strange Historian|qid=5153|map=Western Plaguelands|mapid=1422|x=49.6|y=76.7|era=1|note=Collect Joseph's Wedding Ring from Joseph Redpath's Monument: Joseph's Wedding Ring, at the monument
accept|The Wildlife Suffers Too|qid=4984|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.8|note=Mulgris Deepriver stands by the farm at the Writhing Haunt, north of Marlene Redpath. Inside
note|Collect 10 Invader's Scourgestone from Cauldron Lord Razarch: Invader's Scourgestone: wear the Argent Dawn Commission while you kill|map=Western Plaguelands|mapid=1422|x=52.9|y=66.1|era=1
complete|The Wildlife Suffers Too|qid=4984|map=Western Plaguelands|mapid=1422|x=51.1|y=64.3|era=1|note=Kill 8 Diseased Wolf
turnin|The Wildlife Suffers Too|qid=4984|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.5|note=Inside
accept|The Wildlife Suffers Too|qid=4985|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.5
complete|The Wildlife Suffers Too|qid=4985|map=Western Plaguelands|mapid=1422|x=55.2|y=64.5|era=1|note=The Diseased Grizzlies (55-56) roam the woods around the Writhing Haunt, east and north of Mulgris Deepriver. Kill 8 Diseased Grizzly
turnin|The Wildlife Suffers Too|qid=4985|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.8|note=Inside
note|Mulgris Deepriver' next task goes to the druids of Darnassus, behind the route now: skip it.
turnin|Mrs. Dalson's Diary|qid=5058|npc=Mrs. Dalson's Diary|map=Western Plaguelands|mapid=1422|x=47.7|y=50.7|note=Ride north-west to the Dalson farm. The diary lies in the barn; a wandering skeleton carries the outhouse key, and Farmer Dalson waits in the outhouse with the cabinet key. The Scourge Cauldron stands just south-west of the farmhouse, and its Cauldron Lord beside it carries the key.
note|Collect Dalson Outhouse Key from Wandering Skeleton|map=Western Plaguelands|mapid=1422|x=47.7|y=49.9|era=1
turnin|Locked Away|qid=5059|npc=Outhouse|map=Western Plaguelands|mapid=1422|x=48|y=49.6
note|Collect Dalson Cabinet Key from Farmer Dalson|map=Western Plaguelands|mapid=1422|x=48.2|y=49.7|era=1
turnin|Locked Away|qid=5060|npc=Locked Cabinet|map=Western Plaguelands|mapid=1422|x=47.3|y=49.7|note=Locked Cabinet, in the farmhouse; inside
complete|Target: Dalson's Tears|qid=5219|map=Western Plaguelands|mapid=1422|x=46.1|y=52.6|era=1|note=Collect Dalson's Tears Cauldron Key from Cauldron Lord Malvinious
turnin|Target: Dalson's Tears|qid=5219|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=46|y=52
accept|Return to Chillwind Camp|qid=5220|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=46|y=52|why=Starts at an object: Scourge Cauldron
turnin|Minion's Scourgestones|qid=5402|npc=Argent Officer Pureheart|map=Western Plaguelands|mapid=1422|x=42.9|y=83.6|note=Ride back south to Chillwind Camp.
turnin|Invader's Scourgestones|qid=5403|npc=Argent Officer Pureheart|map=Western Plaguelands|mapid=1422|x=42.9|y=83.6
turnin|Return to Chillwind Camp|qid=5220|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4|note=Ride back south from Dalson's Tears to the camp.
accept|Target: Writhing Haunt|qid=5222|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4
level|55
accept|Scholomance|qid=5533|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9|note=Commander Ashlam Valorfist (from level 55)
turnin|Scholomance|qid=5533|npc=Alchemist Arbington|map=Western Plaguelands|mapid=1422|x=42.7|y=83.8
accept|Skeletal Fragments|qid=5537|npc=Alchemist Arbington|map=Western Plaguelands|mapid=1422|x=42.7|y=83.8|note=The skeletons of Andorhal, next on this guide
turnin|A Strange Historian|qid=5153|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=North to Chromie in the ruined inn on the west side of Andorhal. Upstairs
accept|The Annals of Darrowshire|qid=5154|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8
accept|A Matter of Time|qid=4971|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8
complete|The Annals of Darrowshire|qid=5154|map=Western Plaguelands|mapid=1422|x=43.4|y=68.8|era=1|note=The Annals of Darrowshire is one of the musty tomes in the town hall. Every skeleton in town drops Skeletal Fragments. Careful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets: let them pass. Araj the Summoner is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal. Collect Annals of Darrowshire from Musty Tome
complete|Skeletal Fragments|qid=5537|map=Western Plaguelands|mapid=1422|x=42.7|y=70|era=1|note=Collect 15 Skeletal Fragments from Skeletal Executioner
complete|Alas, Andorhal|qid=211|map=Western Plaguelands|mapid=1422|x=45.3|y=69.2|era=1|note=Collect Araj's Phylactery Shard from Araj's Phylactery
complete|A Matter of Time|qid=4971|map=Western Plaguelands|mapid=1422|x=45.1|y=62.3|era=1|note=Use the Temporal Displacer by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another. Careful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets. Use Temporal Displacer; Kill 15 Temporal Parasite
turnin|A Matter of Time|qid=4971|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=Upstairs
accept|Counting Out Time|qid=4972|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8
turnin|The Annals of Darrowshire|qid=5154|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8
accept|Brother Carlin|qid=5210|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=Brother Carlin, at Light's Hope Chapel: keep it
complete|Counting Out Time|qid=4972|map=Western Plaguelands|mapid=1422|x=40.2|y=66.6|era=1|note=Small lockboxes lie in the rubble all over Andorhal; each holds a watch. Careful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth. Collect 5 Andorhal Watch from Small Lockbox
turnin|Counting Out Time|qid=4972|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=Upstairs
complete|Target: Writhing Haunt|qid=5222|map=Western Plaguelands|mapid=1422|x=52.9|y=66.1|era=1|note=The cauldron sits at the Writhing Haunt, by Mulgris Deepriver' farm, east of Andorhal. Collect Writhing Haunt Cauldron Key from Cauldron Lord Razarch
turnin|Target: Writhing Haunt|qid=5222|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=52.8|y=65.8
accept|Return to Chillwind Camp|qid=5223|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=52.8|y=65.8|why=Starts at an object: Scourge Cauldron
turnin|Return to Chillwind Camp|qid=5223|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4
accept|Target: Gahrron's Withering|qid=5225|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4|note=Gahrron's Withering's cauldron, on this guide's ride north-east
turnin|Alas, Andorhal|qid=211|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
turnin|Skeletal Fragments|qid=5537|npc=Alchemist Arbington|map=Western Plaguelands|mapid=1422|x=42.7|y=83.8
note|Arbington's next task goes to Gadgetzan, behind the route now: skip it.
note|Sell and repair|map=Western Plaguelands|mapid=1422|x=42.8|y=83.8
goto|Chillwind Camp flight master|map=Western Plaguelands|mapid=1422|x=42.9|y=85|era=1|radius=30|note=Fly to Stormwind for Highlord Bolvar's errand for SI:7 and Janice Felstone's parcel, then straight back.
fly|Stormwind
accept|The First and the Last|qid=6182|npc=Highlord Bolvar Fordragon|map=Stormwind|mapid=1453|x=79.9|y=38.6
turnin|The First and the Last|qid=6182|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.7|note=Master Mathias Shaw, in SI:7
accept|Honor the Dead|qid=6183|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.7
turnin|Honor the Dead|qid=6183|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.7
accept|Flint Shadowmore|qid=6184|npc=Master Mathias Shaw|map=Stormwind|mapid=1453|x=78.3|y=70.7|note=Flint Shadowmore at Chillwind Camp, on the flight back
turnin|Better Late Than Never|qid=5022|npc=Royal Factor Bathrilor|map=Stormwind|mapid=1453|x=57.2|y=48.2|note=Clavicus Knavingham takes sixty Silk, sixty Mageweave and sixty Runecloth: hand in what you carry (or buy at the Auction House), skip the rest.
accept|Good Natured Emma|qid=5048|npc=Royal Factor Bathrilor|map=Stormwind|mapid=1453|x=57.2|y=48.2
turnin|Good Natured Emma|qid=5048|npc=Ol' Emma|map=Stormwind|mapid=1453|x=60.2|y=56.9|note=Ol' Emma, who walks the canals
note|Emma's charm goes back to Janice Felstone in the Western Plaguelands, out of the way now: skip it.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=51.2|y=45.9|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
turnin|A Donation of Silk|qid=7793|npc=Clavicus Knavingham|map=Stormwind|mapid=1453|x=53.8|y=81.3|note=Clavicus Knavingham, in the Trade District
turnin|A Donation of Mageweave|qid=7794|npc=Clavicus Knavingham|map=Stormwind|mapid=1453|x=53.8|y=81.3
turnin|A Donation of Wool|qid=7791|npc=Clavicus Knavingham|map=Stormwind|mapid=1453|x=53.8|y=81.3
turnin|A Donation of Runecloth|qid=7795|npc=Clavicus Knavingham|map=Stormwind|mapid=1453|x=53.8|y=81.3
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.1|era=1|radius=30
fly|Chillwind Camp
turnin|Flint Shadowmore|qid=6184|npc=Flint Shadowmore|map=Western Plaguelands|mapid=1422|x=43.6|y=84.5|era=1
accept|The Eastern Plagues|qid=6185|npc=Flint Shadowmore|map=Western Plaguelands|mapid=1422|x=43.6|y=84.5|era=1|note=The agents' remains lie at the Marris Stead in the Eastern Plaguelands, on this guide's ride east
accept|Unfinished Business|qid=6004|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1|note=Ride north up the road to the Northridge lumber mill; Kirsta Deepshadow hides at the camp's edge.
complete|Unfinished Business|qid=6004|map=Western Plaguelands|mapid=1422|x=49.9|y=41.5|era=1|note=The Scarlet Medics, Hunters, Knights and Mages patrol the lumber camp and the road toward Hearthglen. Kill 2 Scarlet Mage; Kill 2 Scarlet Hunter; Kill 2 Scarlet Medic; Kill 2 Scarlet Knight
turnin|Unfinished Business|qid=6004|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1
accept|Unfinished Business|qid=6023|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1
complete|Unfinished Business|qid=6023|map=Western Plaguelands|mapid=1422|x=57.8|y=36.1|era=1|note=Huntsman Radley (56) walks the Northridge camp east of Kirsta Deepshadow; Cavalier Durgen (57) guards the tower at Hearthglen's southern approach. Careful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight. Kill Huntsman Radley; Kill Cavalier Durgen
turnin|Unfinished Business|qid=6023|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1|note=Kirsta Deepshadow hides at the lumber camp's edge.
accept|Unfinished Business|qid=6025|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1
complete|Unfinished Business|qid=6025|map=Western Plaguelands|mapid=1422|x=45.8|y=18.3|era=1|note=Climb the hill west of Hearthglen to look down on the town. Careful: Sentinels posted at the gate can detect stealthed players. Additional sentinels are found within the town, and an elite walks a patrol route nearby. Overlook Hearthglen from a high vantage point
turnin|Unfinished Business|qid=6025|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1
accept|Demon Dogs|qid=5542|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.5|note=Ride east to the border river: Tirion Fordring lives in a small hut on the bank. His hunts are in the Plaguewood and Terrordale, at the end of this guide's ride east.
accept|Blood Tinged Skies|qid=5543|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.3
accept|Carrion Grubbage|qid=5544|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.3
complete|Target: Gahrron's Withering|qid=5225|map=Western Plaguelands|mapid=1422|x=62.2|y=59.1|era=1|note=Ride south from Tirion Fordring's hut to Gahrron's Withering. Cauldron Lord Soulwrath (58) guards the cauldron. Careful: Soulwrath is level 58, a level over you here: clear the ghouls around the cauldron first and pull him alone. Collect Gahrron's Withering Cauldron Key from Cauldron Lord Soulwrath
turnin|Target: Gahrron's Withering|qid=5225|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=62.4|y=58.6
accept|Return to Chillwind Camp|qid=5226|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=62.4|y=58.6|why=Starts at an object: Scourge Cauldron|note=For High Priestess MacDonnell at Chillwind Camp, at the end of this guide
complete|The Eastern Plagues|qid=6185|map=Eastern Plaguelands|mapid=1423|x=24.3|y=68.1|note=Ride east into the Eastern Plaguelands: the Marris Stead is the farm north of the southern road, north-west of Darrowshire. The three agents' remains are bone outlines on the ground: one by the road south of the farm, one on the hill east of the house, one on the mound in front of it. Careful: Nathanos Blightcaller (level 62 elite) and his elite hounds stand in front of the house: take the remains on the mound from the side and do not pull him. You don't have to fight him. Collect SI:7 Insignia (Rutger) from Mangled Human Remains; Collect SI:7 Insignia (Turyen) from Mangled Human Remains; Collect SI:7 Insignia (Fredo) from Mangled Human Remains; SI:7 Insignia (Rutger); SI:7 Insignia (Fredo); SI:7 Insignia (Turyen); The Blightcaller Uncovered: Close enough to see the Blightcaller in front of the house
complete|Blood Tinged Skies|qid=5543|map=Eastern Plaguelands|mapid=1423|x=23.9|y=60.5|note=Ride east along the southern road across the Eastern Plaguelands to Light's Hope Chapel: Plaguehound Runts and Plaguebats roam beside it. Careful: Gargantuan Plaguebats (60) fly among the smaller bats near the western border: take the Plaguebats of your level. Kill 30 Plaguebat
complete|Demon Dogs|qid=5542|map=Eastern Plaguelands|mapid=1423|x=20.8|y=60.5|note=Kill 20 Plaguehound Runt
note|Get the flight path at Light's Hope Chapel|npc=Khaelyn Steelwing|map=Eastern Plaguelands|mapid=1423|x=71.7|y=49.6
turnin|Uncle Carlin|qid=5241|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50
note|Carlin Redpath's next task, at Corin's Crossing, is among Scourge of 57-60: skip it.
turnin|Brother Carlin|qid=5210|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50
accept|Villains of Darrowshire|qid=5181|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50
turnin|Duke Nicholas Zverenhoff|qid=6030|npc=Duke Nicholas Zverenhoff|map=Eastern Plaguelands|mapid=1423|x=71.5|y=50
accept|The Restless Souls|qid=5281|npc=Caretaker Alen|map=Eastern Plaguelands|mapid=1423|x=69.9|y=53.5|note=Caretaker Alen, by the graves south of the chapel: Egan is in Terrordale, at the end of this ride: keep it
note|Caretaker Alen's Zaeldarr the Outcast is a group quest in the Undercroft (a level 54 elite).
accept|Heroes of Darrowshire|qid=5168|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50|note=The libram is inside Hearthglen among elite Scarlet guards, and Redpath's Shield among Haunting Visions at Gahrron's Withering: a group quest.
complete|Villains of Darrowshire|qid=5181|map=Eastern Plaguelands|mapid=1423|x=46.8|y=55.5|note=West into the middle of the zone: Marduk's sword lies in the Infectis Scar and Horgus' skull at Blackwood Lake, north of it, each where ghosts fight; grown Plaguehounds hunt the plains between. Collect Shattered Sword of Marduk; Collect Skull of Horgus from Horgus' Skull: Skull of Horgus; underwater
complete|Demon Dogs|qid=5542|map=Eastern Plaguelands|mapid=1423|x=45.4|y=52.2|note=Kill 5 Plaguehound
complete|Carrion Grubbage|qid=5544|map=Eastern Plaguelands|mapid=1423|x=44|y=43.9|note=Collect 15 Slab of Carrion Worm Meat from Carrion Devourer
turnin|Villains of Darrowshire|qid=5181|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50|note=Back east to Carlin Redpath at the chapel.
turnin|Troubled Spirits of Kel'Theril|qid=5245|npc=Aurora Skycaller|map=Eastern Plaguelands|mapid=1423|x=46.5|y=16.1|note=Ride north-west to Quel'Lithien Lodge, at the edge of the Plaguewood.
complete|A Plague Upon Thee|qid=5903|map=Eastern Plaguelands|mapid=1423|x=42.2|y=23.9|note=The Frenzied Plaguehounds are level 57-58, so pulling more than one is dangerous. Use Empty Termite Jar; Collect 100 Plagueland Termites from Large Termite Mound
complete|Demon Dogs|qid=5542|map=Eastern Plaguelands|mapid=1423|x=41.6|y=23.1|note=Kill 5 Frenzied Plaguehound
complete|Carrion Grubbage|qid=5544|map=Eastern Plaguelands|mapid=1423|x=42.4|y=21.3|note=Collect 15 Slab of Carrion Worm Meat from Carrion Devourer
accept|Augustus' Receipt Book|qid=6164|npc=Augustus the Touched|map=Eastern Plaguelands|mapid=1423|x=11.3|y=26.5|note=Augustus the Touched lives in the ruined hut in Terrordale, and his receipt book lies in the ruined inn nearby. Egan stands by Augustus the Touched' hut. Careful: a Nerubian Overseer (60, elite) walks Terrordale and the Terrorweb Tunnel south-west of it. Look for him before you ride in, and wait for him to pass. Inside
turnin|The Restless Souls|qid=5281|npc=Egan|map=Eastern Plaguelands|mapid=1423|x=11.4|y=26.5
complete|Augustus' Receipt Book|qid=6164|map=Eastern Plaguelands|mapid=1423|x=14|y=24.2|note=Collect Augustus' Receipt Book: Upstairs
turnin|Augustus' Receipt Book|qid=6164|npc=Augustus the Touched|map=Eastern Plaguelands|mapid=1423|x=11.3|y=26.5|note=Inside
turnin|Blood Tinged Skies|qid=5543|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.3|note=Cross the river west to Tirion Fordring's hut. Careful: the short way from Terrordale to Tirion Fordring is the Terrorweb Tunnel, whose south mouth opens by his hut: Crypt Fiends, Walkers, Horrors and Slayers (53-58) stand close together inside. Pull them one at a time, or ride round by the road outside it.
turnin|Carrion Grubbage|qid=5544|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.3
turnin|Demon Dogs|qid=5542|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.3
accept|Redemption|qid=5742|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.3
complete|Redemption|qid=5742|map=Eastern Plaguelands|mapid=1423|x=5.2|y=35.6|note=Talk to Tirion Fordring
turnin|Redemption|qid=5742|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7|note=Listen to his story
accept|Of Forgotten Memories|qid=5781|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7|note=Of Forgotten Memories is a group quest: Mercutio Filthgorger (57, elite) and his adds in the Undercroft.
complete|Of Forgotten Memories|qid=5781|map=Eastern Plaguelands|mapid=1423|x=23.9|y=74.2|note=Cross the river south-east to the Undercroft, the crypt in the south-west of the zone. Careful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot. Collect Taelan's Hammer from Mercutio Filthgorger: Taelan's Hammer, from Mercutio Filthgorger (57, elite)
turnin|Of Forgotten Memories|qid=5781|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
accept|Of Lost Honor|qid=5845|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
note|Of Lost Honor's symbol lies in the lake south of the Plaguewood: your group fetches it before the ride back to Chillwind Camp.
complete|Heroes of Darrowshire|qid=5168|map=Western Plaguelands|mapid=1422|x=42.5|y=19|era=1|note=Careful: Scarlet Paladins (55-56) and priests guard Davil's Libram inside Hearthglen's town hall. They are elite, and a Scarlet High Clerist (63, elite) stands near the book. Go in with your group; stay out of the Clerist's reach. Collect Davil's Libram: Davil's Libram; inside
complete|Heroes of Darrowshire|qid=5168|map=Western Plaguelands|mapid=1422|x=63.8|y=57.2|era=1|note=The shield lies east of the barn at Gahrron's Withering. Take your group around the barn to reach it. Collect Redpath's Shield
turnin|Heroes of Darrowshire|qid=5168|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50|note=Back to Carlin Redpath at Light's Hope Chapel with your group.
goto|The lake for Of Lost Honor|map=Eastern Plaguelands|mapid=1423|x=71.3|y=34|era=1|radius=30|note=Ride to the lake south of the Plaguewood, north-west of Light's Hope Chapel.
complete|Of Lost Honor|qid=5845|map=Eastern Plaguelands|mapid=1423|x=62.5|y=26.8|note=Collect Symbol of Lost Honor: Underwater
turnin|Of Lost Honor|qid=5845|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7|note=West across the zone to Tirion Fordring's hut on the way back to Chillwind Camp.
goto|Chillwind Camp|map=Western Plaguelands|mapid=1422|x=43.4|y=84.8|era=1|radius=30|note=Ride south-west through the Western Plaguelands to Chillwind Camp.
turnin|A Plague Upon Thee|qid=5903|npc=Nathaniel Dumah|map=Western Plaguelands|mapid=1422|x=43.3|y=84.8
note|Dumah's next task sets a barrel down at Northridge, behind you now: skip it.
turnin|Return to Chillwind Camp|qid=5226|npc=High Priestess MacDonnell|map=Western Plaguelands|mapid=1422|x=42.9|y=84.4
turnin|Mission Accomplished!|qid=5237|npc=Commander Ashlam Valorfist|map=Western Plaguelands|mapid=1422|x=42.7|y=83.9
turnin|The Eastern Plagues|qid=6185|npc=Flint Shadowmore|map=Western Plaguelands|mapid=1422|x=43.6|y=84.5|era=1
accept|The Blightcaller Cometh|qid=6186|npc=Flint Shadowmore|map=Western Plaguelands|mapid=1422|x=43.6|y=84.5|era=1|note=Highlord Bolvar in Stormwind, on the way out of this guide
goto|Chillwind Camp flight master|map=Western Plaguelands|mapid=1422|x=42.9|y=85|era=1|radius=30
fly|Stormwind
turnin|The Blightcaller Cometh|qid=6186|npc=Highlord Bolvar Fordragon|map=Stormwind|mapid=1453|x=79.9|y=38.6|note=Highlord Bolvar Fordragon, in Stormwind Keep
turnin|Better Late Than Never|qid=5022|npc=Royal Factor Bathrilor|map=Stormwind|mapid=1453|x=57.2|y=48.2|note=Without the flight to Stormwind at 56 earlier in this guide: Janice Felstone's parcel goes to Royal Factor Bathrilor in the Trade District, then Ol' Emma takes her own errand on the canals. Clavicus Knavingham takes sixty Silk, sixty Mageweave and sixty Runecloth: hand in what you carry (or buy at the Auction House), skip the rest.
accept|Good Natured Emma|qid=5048|npc=Royal Factor Bathrilor|map=Stormwind|mapid=1453|x=57.2|y=48.2
turnin|Good Natured Emma|qid=5048|npc=Ol' Emma|map=Stormwind|mapid=1453|x=60.2|y=56.9|note=Ol' Emma, who walks the canals
note|Emma's charm goes back to Janice Felstone in the Western Plaguelands, behind you now: skip it.
train|Train at your class trainer|map=Stormwind|mapid=1453|x=51.2|y=45.9|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
turnin|A Donation of Silk|qid=7793|npc=Clavicus Knavingham|map=Stormwind|mapid=1453|x=53.8|y=81.3|note=Clavicus Knavingham, in the Trade District
turnin|A Donation of Mageweave|qid=7794|npc=Clavicus Knavingham|map=Stormwind|mapid=1453|x=53.8|y=81.3
turnin|A Donation of Wool|qid=7791|npc=Clavicus Knavingham|map=Stormwind|mapid=1453|x=53.8|y=81.3
turnin|A Donation of Runecloth|qid=7795|npc=Clavicus Knavingham|map=Stormwind|mapid=1453|x=53.8|y=81.3
goto|Stormwind flight master|map=Stormwind|mapid=1453|x=66.3|y=62.1|era=1|radius=30
fly|Menethil Harbor
goto|Boat to Theramore|map=Wetlands|mapid=1437|x=5.1|y=63.6|era=1|radius=30|note=Take the boat to Theramore: Mount Hyjal, the next guide, starts with the flight to Everlook.
]==], "builtin")

J:RegisterText([==[
#guide|id=AP_ALLIANCE_50_60_06_SILITHUS|title=Silithus|bracket=50-60|faction=Alliance|levels=58-60|zone=Silithus|confidence=external|source=polestar
accept|Unfrozen Deliveries|qid=93406|npc=Innkeeper Vizzie|map=Winterspring|mapid=1452|x=61.3|y=38.9|note=Back from Mount Hyjal in Everlook: Innkeeper Vizzie's mail went astray in the hills east of town, where the Ice Thistle yetis carry it off.
complete|Unfrozen Deliveries|qid=93406|map=Winterspring|mapid=1452|x=64|y=39.8|era=1|note=The Ice Thistle yetis (53-57) in the hills east of Everlook carry the Missing Mail: take it from the ones at the edge of the hills. Collect 4 Missing Mail from Ice Thistle Yeti
turnin|Unfrozen Deliveries|qid=93406|npc=Innkeeper Vizzie|map=Winterspring|mapid=1452|x=61.3|y=38.9
goto|Maethrya, the Alliance flight master|map=Winterspring|mapid=1452|x=62.3|y=36.6|era=1|radius=30|note=Fly to Marshal's Refuge in Un'Goro Crater, the way into Silithus.
fly|Marshal's Refuge
goto|Into Silithus|map=Silithus|mapid=1451|x=81.5|y=19.5|era=1|radius=30|note=Ride west from Marshal's Refuge to the crater's north-western pass into Silithus.
turnin|Wasteland|qid=1124|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9|note=Layo Starstrike stands at Valor's Rest, where the pass comes out.
accept|The Spirits of Southwind|qid=1125|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9
accept|The Spirits of Southwind|qid=1125|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9|note=Layo Starstrike stands at Valor's Rest, where the pass comes out.
goto|Cenarion Hold|map=Silithus|mapid=1451|x=51.6|y=38.6|era=1|radius=30
note|Get the flight path at Cenarion Hold|npc=Cloud Skydancer|map=Silithus|mapid=1451|x=50.6|y=34.5|note=Ride on west to Cenarion Hold. Beetix Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|Deadly Desert Venom|qid=8277|npc=Beetix Ficklespragg|map=Silithus|mapid=1451|x=51.7|y=38.6
turnin|Taking Back Silithus|qid=8275|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
accept|Securing the Supply Lines|qid=8280|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
accept|The Twilight Mystery|qid=8284|npc=Geologist Larksbane|map=Silithus|mapid=1451|x=49.6|y=37.3|note=Geologist Larksbane: the tablet fragments come from the Twilight dig
accept|Secret Communication|qid=8318|npc=Bor Wildmane|map=Silithus|mapid=1451|x=48.6|y=37.8|era=1|note=Bor Wildmane: his Twilight texts come from the dig
complete|Securing the Supply Lines|qid=8280|map=Silithus|mapid=1451|x=51.4|y=32|era=1|note=Dredge Strikers dig in the dunes north-west of the hold; Stonelash Scorpids and Sand Skitterers roam all around. Careful: Brood of Nozdormu (62, elite) guard the Caverns of Time's mouth in the south-west, around 21,82: stay out of there. Kill 15 Dredge Striker
complete|Deadly Desert Venom|qid=8277|map=Silithus|mapid=1451|x=51|y=30.3|era=1|note=Collect 8 Sand Skitterer Fang from Sand Skitterer; Collect 8 Stonelash Scorpid Stinger from Stonelash Scorpid
turnin|Deadly Desert Venom|qid=8277|npc=Beetix Ficklespragg|map=Silithus|mapid=1451|x=51.7|y=38.6|note=Back to Cenarion Hold. Beetix Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|Noggle's Last Hope|qid=8278|npc=Beetix Ficklespragg|map=Silithus|mapid=1451|x=51.7|y=38.6|note=Beetix Ficklespragg, upstairs
turnin|Securing the Supply Lines|qid=8280|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
accept|Stepping Up Security|qid=8281|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
complete|Noggle's Last Hope|qid=8278|map=Silithus|mapid=1451|x=43.4|y=45|era=1|note=From the hold, west into the sands: Dredge Crushers dig there; Stonelash Pincers, Flayers and Rock Stalkers hunt the same sands. Collect 3 Stonelash Pincer Stinger from Stonelash Pincer; Collect 3 Rock Stalker Fang from Rock Stalker; Collect 3 Stonelash Flayer Stinger from Stonelash Flayer
complete|Stepping Up Security|qid=8281|map=Silithus|mapid=1451|x=44.2|y=48.2|era=1|note=Kill 20 Dredge Crusher: Dredge Crusher walks around here: look inside the circle on the map
turnin|Stepping Up Security|qid=8281|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1|note=Beetix Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
turnin|Noggle's Last Hope|qid=8278|npc=Beetix Ficklespragg|map=Silithus|mapid=1451|x=51.7|y=38.6
accept|Noggle's Lost Satchel|qid=8282|npc=Noggle Ficklespragg|map=Silithus|mapid=1451|x=51.6|y=38.5|era=1|note=Noggle Ficklespragg, upstairs beside Beetix Ficklespragg
accept|Dearest Natalia|qid=8304|npc=Commander Mar'alith|map=Silithus|mapid=1451|x=49.2|y=34.2|era=1|note=Commander Mar'alith (from level 58): Bronzebeard's Encampment comes later, on the way south
note|Sell and repair|map=Silithus|mapid=1451|x=51.2|y=38.9|era=1
complete|Secret Communication|qid=8318|map=Silithus|mapid=1451|x=41.8|y=44.1|era=1|note=The Twilight's Hammer dig fills the north-west corner: tablet fragments lie on the ground and the Dust Stormers and Desert Rumblers carry them too. Every cultist can drop an Encrypted Twilight Text: keep twenty, ten for Bor Wildmane and ten for Hermit Ortell later. Careful: take the texts from the Twilight Avengers and Geolords; leave the Twilight Flamereavers (60) and stay out of the hive's mouth, where the Hive'Ashi elites (59-60) wait. The Hive'Ashi silithids sometimes drop Brann Bronzebeard's Lost Letter: keep it for Bronzebeard's Encampment in the south. Collect 10 Encrypted Twilight Text from Twilight Avenger: Twilight's Hammer cultists
complete|The Twilight Mystery|qid=8284|map=Silithus|mapid=1451|x=22|y=14.5|era=1|note=Collect 8 Twilight Tablet Fragment: Twilight Tablet Fragments
turnin|Secret Communication|qid=8318|npc=Bor Wildmane|map=Silithus|mapid=1451|x=48.6|y=37.8|era=1
turnin|The Twilight Mystery|qid=8284|npc=Geologist Larksbane|map=Silithus|mapid=1451|x=49.6|y=37.3
accept|The Deserter|qid=8285|npc=Geologist Larksbane|map=Silithus|mapid=1451|x=49.6|y=37.3
complete|The Spirits of Southwind|qid=1125|map=Silithus|mapid=1451|x=60.4|y=50.1|era=1|note=The tortured druids and sentinels haunt the ruined village east of the hold. Kill 8 Tortured Druid; Kill 8 Tortured Sentinel
turnin|The Spirits of Southwind|qid=1125|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9|note=Ride north-east to Layo Starstrike at Valor's Rest.
accept|Hive in the Tower|qid=1126|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9
complete|Hive in the Tower|qid=1126|map=Silithus|mapid=1451|x=60.2|y=52.4|era=1|note=Ride back south-west to the Hive'Ashi tower in Southwind Village; climb it and kill the ambushers that rise for the encrusted object. Collect Encrusted Silithid Object from Hive'Ashi Ambusher
turnin|Hive in the Tower|qid=1126|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9
note|Layo Starstrike's next task goes to Moonglade: skip it.
turnin|The Deserter|qid=8285|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1|note=The hermit hides among the rocks south-east of Southwind Village. Below ground
accept|The Twilight Lexicon|qid=8279|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1
complete|Noggle's Lost Satchel|qid=8282|map=Silithus|mapid=1451|x=44.6|y=91.4|era=1|note=Ride south-west to the dwarves' camp near the southern mountains and question Frankal Stonebridge and Rutgar Glyphshaper. Noggle Ficklespragg's satchel lies in the sand south-east of the camp, where Deathclasp, an elite scorpid, patrols: grab it while he is away. Collect Noggle's Satchel
complete|Dearest Natalia|qid=8304|map=Silithus|mapid=1451|x=40.8|y=88.9|era=1|note=Talk to Frankal Stonebridge; Talk to Rutgar Glyphshaper
accept|Brann Bronzebeard's Lost Letter|qid=8308|note=From a Hive'Ashi silithid: for Rutgar Glyphshaper at Bronzebeard's Encampment
turnin|Brann Bronzebeard's Lost Letter|qid=8308|npc=Rutgar Glyphshaper|map=Silithus|mapid=1451|x=41.3|y=88.5|era=1
complete|The Twilight Lexicon|qid=8279|map=Silithus|mapid=1451|x=16.1|y=86.4|era=1|note=Careful: the Twilight Keepers are level 60: clear the cultists around each one first and fight the keeper at full health. Twilight Keeper Exeter holds the cultists' camp in the far south-west. Collect Twilight Lexicon - Chapter 2 from Twilight Keeper Exeter
complete|The Twilight Lexicon|qid=8279|map=Silithus|mapid=1451|x=26.4|y=36.6|era=1|note=Ride north along the west side to Mayna's small camp. Careful: Mayna is level 60: clear her camp first and fight her at full health. Collect Twilight Lexicon - Chapter 1 from Twilight Keeper Mayna
complete|The Twilight Lexicon|qid=8279|map=Silithus|mapid=1451|x=40.9|y=42.2|era=1|note=Havunth's camp sits just west of Cenarion Hold. Careful: Havunth is level 60: clear his camp first and fight him at full health. Collect Twilight Lexicon - Chapter 3 from Twilight Keeper Havunth
turnin|The Twilight Lexicon|qid=8279|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1|note=Ride back south-east to the hermit. Below ground
accept|A Terrible Purpose|qid=8287|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1
accept|True Believers|qid=8323|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1|note=Hand him the ten texts you kept
turnin|True Believers|qid=8323|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1
turnin|Noggle's Lost Satchel|qid=8282|npc=Noggle Ficklespragg|map=Silithus|mapid=1451|x=51.6|y=38.5|era=1|note=Noggle Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
turnin|Dearest Natalia|qid=8304|npc=Commander Mar'alith|map=Silithus|mapid=1451|x=49.2|y=34.2|era=1
turnin|A Terrible Purpose|qid=8287|npc=Commander Mar'alith|map=Silithus|mapid=1451|x=49.2|y=34.2|era=1
level|60|note=Cenarion Hold's last hand-ins can leave a player who followed only this route short of 60 (up to about a level for the slowest; most players less). With a group: run the Scholomance dungeon or the Stratholme dungeon, in the Plaguelands by Chillwind Camp and Light's Hope Chapel. Alone: the Twilight's Hammer camps of Silithus's north-west (Twilight Avengers 57-59 and Geolords 58-60; leave the Flamereavers, 60) and the Stonelash Flayers and Rock Stalkers (57-59) around Cenarion Hold are at your level. Cenarion Hold's repeatable quests open only at 60.
]==], "builtin")

