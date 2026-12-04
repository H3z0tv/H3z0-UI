-- Generated from Polestar 0.4.4.2 (https://github.com/fitzforge/polestar), GPL-3.0: route order, steps, tips, quest IDs, NPCs and
-- coordinates (its data folders' notices: EG Link CC BY 4.0, CMaNGOS, VMaNGOS/pfQuest, ForeverTDB, QuestieDB and the game's tables).
-- Converted to Pathfinder's guide format. Do not edit by hand: convert the next Polestar release again.

local J = H3z0UI_SB.Journey

J:RegisterText([==[
#guide|id=HP_HORDE_ORC_01_DUROTAR|title=Durotar|bracket=1-10|faction=Horde|levels=1-12|zone=Durotar|confidence=external|source=polestar|races=Orc|next=HP_HORDE_03_SILVERPINE_FOREST
accept|Your Place in the World|qid=4641|npc=Kaltunk|map=Durotar|mapid=1411|x=43.2|y=68.5|note=Gornek waits inside the Den, the building just west of Kaltunk. Kaltunk, where you start
turnin|Your Place in the World|qid=4641|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Inside
accept|Cutting Teeth|qid=788|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4
accept|Wayward Weapons|qid=97279|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4
accept|Vile Familiars|qid=1485|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|class=WARLOCK
complete|Cutting Teeth|qid=788|map=Durotar|mapid=1411|x=42.7|y=71.6|era=1|note=The weapons lie around the Den and the training grounds; the Mottled Boars roam the whole valley floor. Kill 10 Mottled Boar
complete|Wayward Weapons|qid=97279|map=Durotar|mapid=1411|x=43.1|y=71.7|era=1|note=Collect 6 Abandoned Training Weapon
goto|The Den|map=Durotar|mapid=1411|x=42.4|y=68.6|era=1|radius=30
accept|Vile Familiars|qid=792|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID|note=Gornek stands just inside the cave mouth; Kzan Thornslash at the back of the cave behind him.
train|Train at your class trainer|map=Durotar|mapid=1411|x=42.8|y=69.2
turnin|Cutting Teeth|qid=788|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek, inside
accept|Simple Parchment|qid=2383|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Simple Parchment|race=Orc|class=WARRIOR
accept|Etched Parchment|qid=3087|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Etched Parchment|race=Orc|class=HUNTER
accept|Encrypted Parchment|qid=3088|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Encrypted Parchment|race=Orc|class=ROGUE
accept|Rune-Inscribed Parchment|qid=3089|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Rune-Inscribed Parchment|race=Orc|class=SHAMAN
accept|Glyphic Parchment|qid=98576|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Glyphic Parchment|race=Orc|class=MAGE
accept|Tainted Parchment|qid=3090|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Tainted Parchment|race=Orc|class=WARLOCK
accept|Sting of the Scorpid|qid=789|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4
turnin|Tainted Parchment|qid=3090|npc=Nartok|map=Durotar|mapid=1411|x=40.6|y=68.4|note=Nartok, the warlock trainer at the back of the cave|race=Orc|class=WARLOCK
turnin|Encrypted Parchment|qid=3088|npc=Rwag|map=Durotar|mapid=1411|x=41.2|y=68|note=Rwag, the rogue trainer in the Den|race=Orc|class=ROGUE
turnin|Simple Parchment|qid=2383|npc=Frang|map=Durotar|mapid=1411|x=42.8|y=69.4|note=Frang, the warrior trainer beside the Den|race=Orc|class=WARRIOR
turnin|Etched Parchment|qid=3087|npc=Jen'shan|map=Durotar|mapid=1411|x=42.8|y=69.2|note=Jen'shan, the hunter trainer beside the Den|race=Orc|class=HUNTER
turnin|Rune-Inscribed Parchment|qid=3089|npc=Shikrik|map=Durotar|mapid=1411|x=42.4|y=68.9|note=Shikrik, the shaman trainer beside the Den|race=Orc|class=SHAMAN
turnin|Glyphic Parchment|qid=98576|npc=Mai'ah|map=Durotar|mapid=1411|x=42.5|y=69.1|note=Mai'ah, the mage trainer, at the entrance to the Den|race=Orc|class=MAGE
turnin|Wayward Weapons|qid=97279|npc=Kzan Thornslash|map=Durotar|mapid=1411|x=40.4|y=68|note=Kzan Thornslash, at the back of the cave; below ground
accept|Galgar's Cactus Apple Surprise|qid=4402|npc=Galgar|map=Durotar|mapid=1411|x=42.7|y=67.3|note=Galgar, by the cooking fire
accept|Sarkoth|qid=790|npc=Hana'zua|map=Durotar|mapid=1411|x=40.5|y=62.7|note=Hana'zua lies wounded at the foot of the hills north-west of the Den.
complete|Sting of the Scorpid|qid=789|map=Durotar|mapid=1411|x=40.2|y=62.1|era=1|note=The Scorpid Workers roam the slope south of Hana'zua; pick the Cactus Apples by the cactuses on the way. The Vile Familiars swarm the slope below the Burning Blade Coven, the cave on the valley's north side. Collect 10 Scorpid Worker Tail from Sarkoth
complete|Galgar's Cactus Apple Surprise|qid=4402|map=Durotar|mapid=1411|x=39.6|y=62.9|era=1|note=Collect 10 Cactus Apple
complete|Vile Familiars|qid=792|map=Durotar|mapid=1411|x=43.8|y=58.3|era=1|note=Kill 12 Vile Familiar|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
complete|Vile Familiars|qid=1485|map=Durotar|mapid=1411|x=43.8|y=58.3|era=1|note=Collect 6 Vile Familiar Head from Vile Familiar|class=WARLOCK
train|Train at your class trainer|map=Durotar|mapid=1411|x=41.2|y=68|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|note=Alodan the Hopeful in Thunder Bluff; Valley of Trials has no paladin trainer|class=PALADIN
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|note=Sheal Runetotem in Mulgore; Valley of Trials has no druid trainer|class=DRUID
turnin|Sting of the Scorpid|qid=789|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek, inside
turnin|Vile Familiars|qid=1485|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|class=WARLOCK
turnin|Vile Familiars|qid=792|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
accept|Vile Familiars|qid=1499|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|class=WARLOCK
turnin|Vile Familiars|qid=1499|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1|class=WARLOCK
accept|Burning Blade Medallion|qid=794|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1
accept|Lazy Peons|qid=5441|npc=Foreman Thazz'ril|map=Durotar|mapid=1411|x=44.5|y=68.7|note=Foreman Thazz'ril, at the lumber pile east of the Den
turnin|Galgar's Cactus Apple Surprise|qid=4402|npc=Galgar|map=Durotar|mapid=1411|x=42.7|y=67.3
complete|Lazy Peons|qid=5441|map=Durotar|mapid=1411|x=45|y=69.1|era=1|note=Use Foreman's Blackjack; Kill 5 Lazy Peon: Wake Lazy Peons with the Foreman's Blackjack
turnin|Lazy Peons|qid=5441|npc=Foreman Thazz'ril|map=Durotar|mapid=1411|x=44.5|y=68.7
accept|Thazz'ril's Pick|qid=6394|npc=Foreman Thazz'ril|map=Durotar|mapid=1411|x=44.5|y=68.7
complete|Sarkoth|qid=790|map=Durotar|mapid=1411|x=40.5|y=66.8|era=1|note=Sarkoth, a large scorpid (level 4), prowls the slope just west of the Den, below Hana'zua, on the way north to the Burning Blade Coven. Collect Sarkoth's Mangled Claw from Sarkoth
turnin|Sarkoth|qid=790|npc=Hana'zua|map=Durotar|mapid=1411|x=40.5|y=62.7
accept|Sarkoth|qid=804|npc=Hana'zua|map=Durotar|mapid=1411|x=40.5|y=62.7
turnin|Sarkoth|qid=804|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Back to the Den: Gornek takes Sarkoth's claw and Canaga Earthcaller, just outside, has Call of Earth now that you are level 4. Gornek, inside|class=SHAMAN
accept|Call of Earth|qid=1516|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|class=SHAMAN
goto|Burning Blade Coven|map=Durotar|mapid=1411|x=45|y=56|era=1|radius=30
complete|Thazz'ril's Pick|qid=6394|map=Durotar|mapid=1411|x=43.7|y=53.8|era=1|note=Inside the cave, go straight on at the first split, then right and follow the stream on your left to the waterfall: the pick glows by the water, behind a column of rock. Collect Thazz'ril's Pick
complete|Burning Blade Medallion|qid=794|map=Durotar|mapid=1411|x=42.7|y=53|era=1|note=Inside the cave, keep to the right wall all the way round, over the stream: Yarrog Baneshadow waits at the end. Collect Burning Blade Medallion from Yarrog Baneshadow: Below ground
complete|Call of Earth|qid=1516|map=Durotar|mapid=1411|x=42.5|y=53.5|era=1|note=Felstalkers roam the slope below the cave, on the valley's north side. Collect 2 Felstalker Hoof from Felstalker|class=SHAMAN
goto|The Den|map=Durotar|mapid=1411|x=42.4|y=68.6|era=1|radius=30
turnin|Call of Earth|qid=1516|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|class=SHAMAN
accept|Call of Earth|qid=1517|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|class=SHAMAN
turnin|Burning Blade Medallion|qid=794|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1
accept|Report to Sen'jin Village|qid=805|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1
turnin|Sarkoth|qid=804|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek, inside|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
accept|The Adventurer|qid=96652|npc=Lost Journal|map=Durotar|mapid=1411|x=42.7|y=69.2|why=Starts at an object: Lost Journal|note=the Lost Journal on the ground beside her
train|Train at your class trainer|map=Durotar|mapid=1411|x=42.8|y=69.2
turnin|Thazz'ril's Pick|qid=6394|npc=Foreman Thazz'ril|map=Durotar|mapid=1411|x=44.5|y=68.7
note|Use Earth Sapta|map=Durotar|mapid=1411|x=44.1|y=76.4|era=1|class=SHAMAN|note=Only the Earth Sapta shows the Minor Manifestation of Earth on Spirit Rock.
turnin|Call of Earth|qid=1517|npc=Minor Manifestation of Earth|map=Durotar|mapid=1411|x=44|y=76.1|note=Minor Manifestation of Earth, on Spirit Rock|class=SHAMAN
accept|Call of Earth|qid=1518|npc=Minor Manifestation of Earth|map=Durotar|mapid=1411|x=44|y=76.1|class=SHAMAN
turnin|Call of Earth|qid=1518|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|note=Canaga Earthcaller: Stoneskin Totem and your Earth Totem|class=SHAMAN
accept|A Peon's Burden|qid=2161|npc=Ukor|map=Durotar|mapid=1411|x=52|y=68.3|note=Ukor stands on the road at the valley's eastern exit.
accept|A Pain in the Neck|qid=96873|npc=Pa'zula|map=Durotar|mapid=1411|x=56.6|y=73.7|note=Careful: Ukorsbane (8) is elite and walks among the Ridgeshade spiders in the camp south of Razor Hill: pull the spiders away from him. Pa'zula: enchanters only, the residue is disenchanted from Hexed Pendants
accept|Practical Prey|qid=817|npc=Vel'rin Fang|map=Durotar|mapid=1411|x=55.9|y=74.1
accept|Legging It|qid=96821|npc=Vel'rin Fang|map=Durotar|mapid=1411|x=55.9|y=74.1
accept|A Solvent Spirit|qid=818|npc=Master Vornal|map=Durotar|mapid=1411|x=55.9|y=74.3
turnin|Report to Sen'jin Village|qid=805|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
accept|Forgotten Loa Idols|qid=97225|npc=Master Vornal|map=Durotar|mapid=1411|x=55.9|y=74.3
train|Train at your class trainer|map=Durotar|mapid=1411|x=56.2|y=75.1|note=Un'Thuwa, the mage trainer in Sen'jin|class=MAGE
accept|Minshina's Skull|qid=808|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
accept|Zalazane|qid=826|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
accept|Report to Orgnil|qid=823|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
accept|Bloodtalon Matriarch|qid=97223|npc=Xar'Ti|map=Durotar|mapid=1411|x=55.2|y=75.5
accept|Thwarting Kolkar Aggression|qid=786|npc=Lar Prowltusk|map=Durotar|mapid=1411|x=54.6|y=74.9|era=1
complete|Legging It|qid=96821|map=Durotar|mapid=1411|x=53|y=67.4|era=1|note=Kill 6 Ridgeshade Creeper; Kill 6 Ridgeshade Lurker
turnin|The Adventurer|qid=96652|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk camps just south of Razor Hill. Sit by his campfire (/sit) until the Boosted Rest buff appears. With a profession learned, Brakk also offers its Camping 101, which its trainer takes: in Razor Hill, by Sen'jin Village for fishing, or in Orgrimmar at the start of the next guide.
accept|The Great Outdoors|qid=96604|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4
complete|The Great Outdoors|qid=96604|map=Durotar|mapid=1411|x=52.1|y=47.4|era=1|note=Sit near the campfire (Optional); Gain the Boosted Rest buff
turnin|The Great Outdoors|qid=96604|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4
accept|Camping 101: Cooking|qid=96655|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4
accept|Camping 101: Mining|qid=97907|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Krunn takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Krunn
accept|Camping 101: Engineering|qid=97902|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Mukdrak takes it once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Mukdrak
accept|Camping 101: First Aid|qid=97903|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Rawrk takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Rawrk
accept|Camping 101: Skinning|qid=97908|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Thuwd
accept|Camping 101: Leatherworking|qid=97906|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Karolek
accept|Camping 101: Herbalism|qid=97905|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Jandi
accept|Camping 101: Enchanting|qid=97901|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Jhag
accept|Camping 101: Alchemy|qid=97899|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Whuut
accept|Camping 101: Fishing|qid=97904|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Lau'Tiki takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Lau'Tiki, on the shore south of Sen'jin
accept|For Honor|qid=96822|npc=Turroc|map=Durotar|mapid=1411|x=54|y=42.8|note=Turroc, on the east side of town; inside
turnin|Report to Orgnil|qid=823|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Vanquish the Betrayers|qid=784|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
turnin|Legging It|qid=96821|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
accept|Break a Few Eggs|qid=815|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
train|Train at your class trainer|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5|note=Cook Torka: Camping 101 asks you to learn it
complete|Camping 101: Cooking|qid=96655|map=Durotar|mapid=1411|x=51.1|y=42.5|era=1|note=Cook Torka
turnin|Camping 101: Cooking|qid=96655|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
turnin|A Peon's Burden|qid=2161|npc=Innkeeper Grosk|map=Durotar|mapid=1411|x=51.4|y=41.6|note=Innkeeper Grosk, inside
home|Razor Hill|npc=Innkeeper Grosk|map=Durotar|mapid=1411|x=51.4|y=41.6
accept|Carry Your Weight|qid=791|npc=Furl Scornbrow|map=Durotar|mapid=1411|x=49.8|y=40.4|note=Furl Scornbrow, in the watchtower
complete|Camping 101: Mining|qid=97907|map=Durotar|mapid=1411|x=51.8|y=40.9|era=1|note=Raise your mining skill to 20
turnin|Camping 101: Mining|qid=97907|npc=Krunn|map=Durotar|mapid=1411|x=51.8|y=40.9|note=Krunn: Camping 101: Mining
complete|Camping 101: Engineering|qid=97902|map=Durotar|mapid=1411|x=52.2|y=40.8|era=1|note=Raise your engineering skill to 20
turnin|Camping 101: Engineering|qid=97902|npc=Mukdrak|map=Durotar|mapid=1411|x=52.1|y=40.8|note=Mukdrak: Camping 101: Engineering
complete|Camping 101: First Aid|qid=97903|map=Durotar|mapid=1411|x=54.2|y=41.9|era=1|note=Raise your first aid skill to 20
turnin|Camping 101: First Aid|qid=97903|npc=Rawrk|map=Durotar|mapid=1411|x=54.1|y=41.9|note=Rawrk: Camping 101: First Aid
accept|Camping 101: Tailoring|qid=96102|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Snang
accept|Camping 101: Blacksmithing|qid=97900|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Dwukk takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Dwukk
complete|For Honor|qid=96822|map=Durotar|mapid=1411|x=56.6|y=53|era=1|note=The keep stands on the coast south-east of Razor Hill. The raiders' axe, bow and shield lie on its outskirts. Sailors and marines drop the Canvas Scraps. Collect Raider's Shield; Collect Raider's Bow; Collect Raider's Battleaxe
complete|Carry Your Weight|qid=791|map=Durotar|mapid=1411|x=56.6|y=53|era=1|note=Collect 8 Canvas Scraps from Kul Tiras Sailor
complete|Vanquish the Betrayers|qid=784|map=Durotar|mapid=1411|x=56.6|y=53|era=1|note=Kill 10 Kul Tiras Sailor; Kill 8 Kul Tiras Marine
goto|Kul Tiras Sailor|map=Durotar|mapid=1411|x=56.6|y=55.5|era=1|radius=30|note=Top up here to level 7 before Lieutenant Benedict (8) and the marines at the top of the keep.
level|7|note=grind on Kul Tiras Sailor
complete|Vanquish the Betrayers|qid=784|map=Durotar|mapid=1411|x=59.7|y=58.3|era=1|note=Lieutenant Benedict waits at the top of the keep; his key opens the chest beside him, which holds the Aged Envelope. Kill Lieutenant Benedict: Upstairs
note|Collect Aged Envelope from Benedict's Chest: Upstairs|map=Durotar|mapid=1411|x=59.3|y=57.6|era=1
accept|The Admiral's Orders|qid=830
turnin|Vanquish the Betrayers|qid=784|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5|note=Back north-west to Razor Hill: Gar'Thok first, then Furl Scornbrow in the watchtower, then Orgnil Soulscar and Turroc on the way out east to the shore.
turnin|The Admiral's Orders|qid=830|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
accept|The Admiral's Orders|qid=831|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
accept|From The Wreckage....|qid=825|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
turnin|Carry Your Weight|qid=791|npc=Furl Scornbrow|map=Durotar|mapid=1411|x=49.8|y=40.4
accept|Dark Storms|qid=806|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
turnin|For Honor|qid=96822|npc=Turroc|map=Durotar|mapid=1411|x=54|y=42.8|note=Turroc, inside
train|Train at your class trainer|map=Durotar|mapid=1411|x=54.2|y=43|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,WARLOCK
complete|From The Wreckage....|qid=825|map=Durotar|mapid=1411|x=61.9|y=42.3|era=1|note=The gnomish toolboxes lie in the wreckage along the shore east and south-east of Razor Hill. Follow the shore south to Sen'jin. Makrura and surf crawlers line the beaches north-east of Sen'jin. Collect 3 Gnomish Tools from Gnomish Toolbox: Underwater
complete|A Solvent Spirit|qid=818|map=Durotar|mapid=1411|x=60.3|y=43.3|era=1|note=Collect 8 Crawler Mucus from Pygmy Surf Crawler; Collect 4 Intact Makrura Eye from Makrura Shellhide: Underwater
complete|Break a Few Eggs|qid=815|map=Durotar|mapid=1411|x=67.7|y=69.8|era=1|note=Collect 3 Taillasher Egg from Taillasher Eggs
turnin|A Solvent Spirit|qid=818|npc=Master Vornal|map=Durotar|mapid=1411|x=55.9|y=74.3|note=Through Sen'jin on the way west to Kolkar Crag: Master Vornal takes the eyes and mucus now.
accept|Lost in the Shadows|qid=99123|npc=Pal'juh|map=Durotar|mapid=1411|x=46.3|y=78.7|era=1|note=Kolkar Crag lies west of Sen'jin. The three attack plans sit on the ground among the centaur tents. Pal'juh is held at the crag as well.
goto|Kolkar Crag|map=Durotar|mapid=1411|x=46.3|y=78.7|era=1|radius=30|note=Free Pal'juh and see her safely out of the crag
complete|Lost in the Shadows|qid=99123|note=Escort Pal'juh out of Kolkar Crag.
complete|Thwarting Kolkar Aggression|qid=786|map=Durotar|mapid=1411|x=46.2|y=78.9|era=1|note=Click Attack Plan: Orgrimmar; Click Attack Plan: Sen'jin Village; Click Attack Plan: Valley of Trials
turnin|Thwarting Kolkar Aggression|qid=786|npc=Lar Prowltusk|map=Durotar|mapid=1411|x=54.4|y=76.2|era=1|note=Back east to Sen'jin on the way to the Echo Isles.
turnin|Lost in the Shadows|qid=99123|npc=Master Vornal|map=Durotar|mapid=1411|x=55.9|y=74.3
complete|Bloodtalon Matriarch|qid=97223|map=Durotar|mapid=1411|x=68.8|y=71.8|era=1|note=Wade across to the northern Echo Isle. The Matriarch prowls among the raptors there. Durotar Tigers roam the isle as well as the shore south of Sen'jin, and the Taillasher eggs sit in nests on the isles and along the beach. Collect Bloodtalon Matriarch Eggs from Bloodtalon Matriarch
complete|Practical Prey|qid=817|map=Durotar|mapid=1411|x=69|y=72.4|era=1|note=Collect 4 Durotar Tiger Fur from Durotar Tiger
goto|Durotar Tiger|map=Durotar|mapid=1411|x=65.5|y=83|era=1|radius=30|note=Top up here to level 9 before the southern isles: the Voodoo and Hexed Trolls there are 8-9 and Zalazane is 10.
level|9|note=grind on Durotar Tiger
complete|Forgotten Loa Idols|qid=97225|map=Durotar|mapid=1411|x=65.1|y=82.3|era=1|note=Head south through the isles. The Loa idols lie all over the southern isles; Voodoo and Hexed Trolls hold them and drop the Hexed Pendants. Zalazane and Minshina's cage are on the southernmost isle. Careful: the trolls stand close together and the Voodoo Trolls cast from range: pull one at a time. Zalazane himself is level 10. Collect 8 Forgotten Loa Idol
complete|A Pain in the Neck|qid=96873|note=Luminous Residue
complete|Zalazane|qid=826|map=Durotar|mapid=1411|x=65.9|y=82.8|era=1|note=Kill 8 Voodoo Troll; Kill 8 Hexed Troll; Collect Zalazane's Head from Zalazane
complete|Minshina's Skull|qid=808|map=Durotar|mapid=1411|x=67.4|y=87.8|era=1|note=Collect Minshina's Skull from Imprisoned Darkspear
note|Deathskip to Sen'jin Village|map=Durotar|mapid=1411|x=57.2|y=73.3|era=1|note=Die to the mobs at 66.9,87.2 (Voodoo Troll): a death there sends you to this graveyard. Release your spirit and take the Spirit Healer's resurrection.
turnin|Minshina's Skull|qid=808|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
turnin|Zalazane|qid=826|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
turnin|Forgotten Loa Idols|qid=97225|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
turnin|A Pain in the Neck|qid=96873|npc=Pa'zula|map=Durotar|mapid=1411|x=56.6|y=73.7
turnin|Practical Prey|qid=817|npc=Vel'rin Fang|map=Durotar|mapid=1411|x=55.9|y=74.1
turnin|Bloodtalon Matriarch|qid=97223|npc=Xar'Ti|map=Durotar|mapid=1411|x=55.2|y=75.5
train|Train at your class trainer|map=Durotar|mapid=1411|x=56.2|y=75.1|note=Un'Thuwa, the mage trainer in Sen'jin|class=MAGE
complete|Camping 101: Fishing|qid=97904|map=Durotar|mapid=1411|x=53.2|y=81.5|era=1|note=Raise your fishing skill to 20
turnin|Camping 101: Fishing|qid=97904|npc=Lau'Tiki|map=Durotar|mapid=1411|x=53.2|y=81.5|note=Lau'Tiki: Camping 101: Fishing
accept|A Missing Hand|qid=99048|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
turnin|From The Wreckage....|qid=825|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
accept|Encroachment|qid=837|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
turnin|Break a Few Eggs|qid=815|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
accept|This Fruit Could Bite Back|qid=96825|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
complete|Camping 101: Blacksmithing|qid=97900|map=Durotar|mapid=1411|x=52|y=40.6|era=1|note=Raise your blacksmithing skill to 20
turnin|Camping 101: Blacksmithing|qid=97900|npc=Dwukk|map=Durotar|mapid=1411|x=52|y=40.6|note=Dwukk: Camping 101: Blacksmithing
train|Train at your class trainer|map=Durotar|mapid=1411|x=51.9|y=43.7|class=ROGUE,PRIEST
goto|Razormane Quilboar|map=Durotar|mapid=1411|x=50.1|y=49|era=1|radius=30|class=HUNTER,SHAMAN|note=Top up here to level 10: your class quest at Razor Hill needs level 10. The prickly pears for This Fruit Could Bite Back grow by these huts: pick them while you grind.
level|10|note=grind on Razormane Quilboar|class=HUNTER,SHAMAN
train|Train at your class trainer|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER,SHAMAN
accept|Conscript of the Horde|qid=840|npc=Takrin Pathseeker|map=Durotar|mapid=1411|x=50.8|y=43.6|note=Takrin Pathseeker: Kargal Battlescar is on the way to Kranal Fiss|class=SHAMAN
accept|Taming the Beast|qid=6062|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
accept|Call of Fire|qid=2983|npc=Swart|map=Durotar|mapid=1411|x=54.4|y=42.5|class=SHAMAN
turnin|Conscript of the Horde|qid=840|npc=Kargal Battlescar|map=The Barrens|mapid=1413|x=62.2|y=19.3|class=SHAMAN|note=West over the Southfury River bridge: Kargal Battlescar stands at Far Watch Post above it, on your way to Kranal Fiss.
goto|Kranal Fiss|map=The Barrens|mapid=1413|x=56|y=19.9|era=1|radius=30|class=SHAMAN
turnin|Call of Fire|qid=1522|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=1523|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=2984|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=2983|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN|note=West over the Southfury River bridge, past Far Watch Post and on along the ridge: Kranal Fiss stands alone above the Razormane camp.
accept|Call of Fire|qid=1524|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=1524|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|class=SHAMAN|note=Back over the bridge and south along the Durotar bank of the river to where a narrow trail climbs the mountain: Telf Joolam keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail.
accept|Call of Fire|qid=1525|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|class=SHAMAN
complete|This Fruit Could Bite Back|qid=96825|map=Durotar|mapid=1411|x=43.5|y=50.7|era=1|note=Quilboars and scouts hold the huts west of town, where the prickly pears grow; dustrunners and battleguards hold the camps farther west. Collect 8 Prickly Pear Fruit
complete|Encroachment|qid=837|map=Durotar|mapid=1411|x=43.2|y=50.6|era=1|note=Kill 4 Razormane Quilboar; Kill 4 Razormane Scout; Kill 4 Razormane Dustrunner; Kill 4 Razormane Battleguard
accept|Winds in the Desert|qid=834|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9|note=Head north-east to the road toward Orgrimmar. Rezlak camps beside it; the stolen sacks lie along the road south of him.
complete|Winds in the Desert|qid=834|map=Durotar|mapid=1411|x=49.1|y=22.6|era=1|note=Collect 5 Sack of Supplies from Stolen Supply Sack
turnin|Winds in the Desert|qid=834|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
accept|Securing the Lines|qid=835|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
complete|Securing the Lines|qid=835|map=Durotar|mapid=1411|x=51.4|y=20.9|era=1|note=Savages and Storm Witches nest in Drygulch Ravine, east of Rezlak. A Storm Witch drops the Dull Storm Orb. Shamans: the Burning Blade Cultists by Dustwind Cave, at the ravine's south end, drop the Reagent Pouch. Kill 12 Dustwind Savage; Kill 8 Dustwind Storm Witch
accept|A Simmering Storm|qid=97281
complete|Call of Fire|qid=1525|map=Durotar|mapid=1411|x=52.2|y=24.5|era=1|note=Collect Reagent Pouch from Burning Blade Cultist|class=SHAMAN
note|Deathskip to Northern Durotar|map=Durotar|mapid=1411|x=47.4|y=17.9|era=1|note=Die to the mobs at 52.0,21.4 (Dustwind Storm Witch): a death there sends you to this graveyard. Release your spirit and take the Spirit Healer's resurrection.
turnin|Securing the Lines|qid=835|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
turnin|A Simmering Storm|qid=97281|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
accept|Stormy Potential|qid=97282|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
complete|Stormy Potential|qid=97282|map=Durotar|mapid=1411|x=43.6|y=24.1|era=1|note=Thunder Lizards and Lightning Hides graze on Thunder Ridge, just west and south-west of Rezlak. Careful: Halikor, a level 12 elite, roams Thunder Ridge among the lizards: watch for him before you pull. Collect 5 Charged Thunder Lizard Organ from Lightning Hide
turnin|Stormy Potential|qid=97282|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
accept|Lost But Not Forgotten|qid=816|npc=Misha Tor'kren|map=Durotar|mapid=1411|x=43.1|y=30.2|note=Misha's hut stands south of the lizards. The crocolisks along the Southfury River to the west carry Kron's Amulet. Inside
complete|Lost But Not Forgotten|qid=816|map=Durotar|mapid=1411|x=35.2|y=30.1|era=1|note=Collect Kron's Amulet from Dreadmaw Crocolisk
turnin|Lost But Not Forgotten|qid=816|npc=Misha Tor'kren|map=Durotar|mapid=1411|x=43.1|y=30.2
goto|Thunder Lizard|map=Durotar|mapid=1411|x=39.6|y=29.2|era=1|radius=30|note=Top up here to level 11 before Fizzle Darkstorm (12) and his imp: the Thunder Lizards (9-10) graze on the ridge just west of Misha's hut.
level|11|note=grind on Thunder Lizard
complete|Taming the Beast|qid=6062|map=Durotar|mapid=1411|x=42|y=31.5|era=1|note=Fizzle holds the Burning Blade camp on Thunder Ridge, just north of Misha's hut. Hunters: tame a Dire Mottled Boar with the Taming Rod on the way. Careful: Burning Blade cultists surround Fizzle, some linked so they aggro in pairs, and they respawn quickly. Careful: Halikor, a level 12 elite, roams Thunder Ridge among the lizards: watch for him before you pull. Kill Dire Mottled Boar: Tame it with the Taming Rod|class=HUNTER
complete|Dark Storms|qid=806|map=Durotar|mapid=1411|x=42.1|y=26.7|era=1|note=Collect Fizzle's Claw from Fizzle Darkstorm
turnin|A Missing Hand|qid=99048|npc=Heglan Shadeeye|map=Durotar|mapid=1411|x=58.6|y=45.5|note=Heglan Shadeeye stands on the shore east of Razor Hill. The trident, banner and dagger lie on the beach around him.
accept|Threat from Below|qid=99049|npc=Heglan Shadeeye|map=Durotar|mapid=1411|x=58.6|y=45.5
complete|Threat from Below|qid=99049|map=Durotar|mapid=1411|x=58.9|y=44.4|era=1|note=Collect Orcish Dagger from Abandoned Dagger; Collect Broken Bone Trident from Abandoned Dagger; Collect Banner Scrap from Abandoned Dagger
train|Train at your class trainer|map=Durotar|mapid=1411|x=54.4|y=42.5|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,WARLOCK
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|note=Alodan the Hopeful in Thunder Bluff; Razor Hill has no paladin trainer|class=PALADIN
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|note=Sheal Runetotem in Mulgore; Razor Hill has no druid trainer|class=DRUID
turnin|Encroachment|qid=837|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5|note=Back to Razor Hill: Gar'Thok, then Orgnil Soulscar.
turnin|This Fruit Could Bite Back|qid=96825|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
turnin|Taming the Beast|qid=6062|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
accept|Veteran Uzzek|qid=1505|npc=Tarshaw Jaggedscar|map=Durotar|mapid=1411|x=54.1|y=42.4|note=Tarshaw Jaggedscar, inside: for Uzzek at Far Watch Post, on the way out|class=WARRIOR
accept|Gan'rul's Summons|qid=1506|npc=Ophek|map=Durotar|mapid=1411|x=54.4|y=41.3|era=1|note=Ophek, by the inn: for Gan'rul Bloodeye in Orgrimmar|class=WARLOCK
accept|Taming the Beast|qid=6083|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
turnin|Dark Storms|qid=806|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Margoz|qid=828|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
turnin|Threat from Below|qid=99049|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Threat from Below|qid=99051|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Conscript of the Horde|qid=840|npc=Takrin Pathseeker|map=Durotar|mapid=1411|x=50.8|y=43.6|note=Takrin Pathseeker: Kargal Battlescar stands at Far Watch Post, on the The Barrens guide's road|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
train|Train at your class trainer|map=Durotar|mapid=1411|x=51.8|y=43.5|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,WARLOCK
complete|Threat from Below|qid=99051|map=Durotar|mapid=1411|x=58.9|y=27|era=1|note=North-east to the beach below Drygulch Ravine, north of Heglan Shadeeye: Spitelash Scouts and Attendants hold it. Hunters: tame a Surf Crawler on the beach. Collect 9 Naga Spinefin from Spitelash Scout
complete|Taming the Beast|qid=6083|map=Durotar|mapid=1411|x=58.9|y=28.3|era=1|note=Kill Surf Crawler: Tame it with the Taming Rod|class=HUNTER
turnin|Margoz|qid=828|npc=Margoz|map=Durotar|mapid=1411|x=56.3|y=20.1|note=Margoz camps on the hill west of the naga beach, south of Skull Rock.
accept|Skull Rock|qid=827|npc=Margoz|map=Durotar|mapid=1411|x=56.3|y=20.1
goto|Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.3|era=1|radius=30|class=WARLOCK
turnin|Gan'rul's Summons|qid=1506|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3|class=WARLOCK|note=Orgrimmar's main gate is just west of Skull Rock. Gan'rul Bloodeye stands in the Cleft of Shadow, the canyon under the Valley of Strength.
accept|Creature of the Void|qid=1501|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3|class=WARLOCK
train|Train at your class trainer|npc=Hanashi|map=Orgrimmar|mapid=1454|x=81.2|y=19.9|class=WARLOCK|note=While you're here: learn Staves from Hanashi (Valley of Honor, 10 silver); a staff carries more spell stats than a one-hander while you level.
accept|Meal Appeal|qid=97246|npc=Thatog|map=Orgrimmar|mapid=1454|x=55.6|y=71.9|note=Orgrimmar's main gate is just west of Skull Rock. Thatog stands by the bank in the Valley of Strength; Borstan's Firepit is a few steps north.
turnin|Meal Appeal|qid=97246|npc=Borstan|map=Orgrimmar|mapid=1454|x=57.3|y=53.5
accept|Favorite Food|qid=97249|npc=Borstan|map=Orgrimmar|mapid=1454|x=57.3|y=53.5
accept|Yelmak's Medley|qid=97242|npc=Kor'geld|map=Orgrimmar|mapid=1454|x=56.2|y=34.5|note=On through the Drag: Kor'geld and Yelmak run the alchemy shop; Whuut is next door.
complete|Yelmak's Medley|qid=97242|map=Orgrimmar|mapid=1454|x=66.2|y=28.6|era=1|note=The cattails and speargrass grow along the water in the Valley of Honor, east of the Drag. Collect 2 Handful of Cattails from Cattail; Collect 4 Speargrass Cuttings from Speargrass
turnin|Yelmak's Medley|qid=97242|npc=Kor'geld|map=Orgrimmar|mapid=1454|x=56.4|y=34.2
accept|Whuut's the Rush|qid=97275|npc=Yelmak|map=Orgrimmar|mapid=1454|x=56.4|y=34.1
turnin|Whuut's the Rush|qid=97275|npc=Whuut|map=Orgrimmar|mapid=1454|x=55.8|y=33.3
accept|Hidden Enemies|qid=5726|npc=Thrall|map=Orgrimmar|mapid=1454|x=32|y=37.7|note=Grommash Hold stands in the Valley of Wisdom at the end of the Drag: Thrall sits on his throne, Nazgrel stands beside the door.
turnin|The Admiral's Orders|qid=831|npc=Nazgrel|map=Orgrimmar|mapid=1454|x=32.3|y=36.2|note=Nazgrel, in Grommash Hold: The Admiral's Orders
turnin|Favorite Food|qid=97249|npc=Migi|map=Orgrimmar|mapid=1454|x=36.7|y=29.3|note=Thra and Migi sit behind Grommash Hold; the Smooth Boulders lie around them.
accept|Rocks to Rests|qid=97326|npc=Thra|map=Orgrimmar|mapid=1454|x=36.7|y=29.2
complete|Rocks to Rests|qid=97326|map=Orgrimmar|mapid=1454|x=38.5|y=26.9|era=1|note=Collect 8 Smooth Boulder
turnin|Rocks to Rests|qid=97326|npc=Thra|map=Orgrimmar|mapid=1454|x=39|y=27.9
goto|Skull Rock|map=Durotar|mapid=1411|x=53.1|y=9.4|era=1|radius=30
goto|Skull Rock|map=Durotar|mapid=1411|x=55|y=10|era=1|radius=30
complete|Skull Rock|qid=827|map=Durotar|mapid=1411|x=55|y=9.8|era=1|note=Burning Blade cultists hold the caves of Skull Rock; any of them drops a Searing Collar. Gazz'uz, a level 14 warlock, stands deep inside and drops the Eye of Burning Shadow. Careful: voidwalkers fight beside the Burning Blade cultists in Skull Rock and Gazz'uz (14) waits at the back with his own: pull one cultist at a time near the entrance for the collars. The Eye of Burning Shadow is optional: leave Gazz'uz unless you are 13 or have a friend. Collect 6 Searing Collar from Burning Blade Fanatic: Below ground
complete|Hidden Enemies|qid=5726|map=Durotar|mapid=1411|x=55|y=9.8|era=1|note=Collect Lieutenant's Insignia from Burning Blade Apprentice: Lieutenant's Insignia, from the same cultists; below ground
accept|Burning Shadows|qid=832
complete|Creature of the Void|qid=1501|map=Durotar|mapid=1411|x=51.6|y=9.7|era=1|note=The Burning Blade Stash stands in Skull Rock, among the cultists you just fought. Collect Tablet of Verga from Burning Blade Stash|class=WARLOCK
turnin|Skull Rock|qid=827|npc=Margoz|map=Durotar|mapid=1411|x=56.3|y=20.1
accept|Neeru Fireblade|qid=829|npc=Margoz|map=Durotar|mapid=1411|x=56.3|y=20.1
turnin|Threat from Below|qid=99051|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|class=WARRIOR,HUNTER|note=Back to Razor Hill: Thotar's next beast and Uzzek's road to Far Watch Post start here. Everyone else hands Threat from Below to Orgnil Soulscar when the The Barrens guide passes Razor Hill on its way out.
turnin|Taming the Beast|qid=6083|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
accept|Taming the Beast|qid=6082|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
turnin|Threat from Below|qid=99051|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|note=Orgnil Soulscar: Threat from Below, if not handed in yet
accept|Threat from Below|qid=99052|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|note=Orgnil Soulscar: Aggor the Young, an elite sea giant
complete|Threat from Below|qid=99052|map=Durotar|mapid=1411|x=59.2|y=17.6|era=1|note=Aggor the Young, a young sea giant, walks Durotar's north coast, north of the naga beach. Aggor the Young is elite: grouping up is advised. Collect Aggor's Belt from Aggor the Young
turnin|Threat from Below|qid=99052|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|note=Orgnil Soulscar, back in Razor Hill
complete|Taming the Beast|qid=6082|map=Durotar|mapid=1411|x=51|y=37.7|era=1|note=Armored Scorpids crawl over the plains west of Razor Hill. Tame one, then return to Thotar. Kill Armored Scorpid: Tame it with the Taming Rod|class=HUNTER
turnin|Taming the Beast|qid=6082|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|note=Thotar: Tame Beast|class=HUNTER
accept|Training the Beast|qid=6081|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|note=Thotar: Ormak Grimshot in Orgrimmar teaches Beast Training|class=HUNTER
turnin|Conscript of the Horde|qid=840|npc=Kargal Battlescar|map=The Barrens|mapid=1413|x=62.2|y=19.3|class=WARRIOR|note=West from Razor Hill over the Southfury River bridge: Kargal Battlescar and Uzzek stand together at Far Watch Post above it. From there the road north through Durotar leads to Orgrimmar.
turnin|Veteran Uzzek|qid=1505|npc=Uzzek|map=The Barrens|mapid=1413|x=61.4|y=21.1|class=WARRIOR
accept|Path of Defense|qid=1498|npc=Uzzek|map=The Barrens|mapid=1413|x=61.4|y=21.1|class=WARRIOR
complete|Path of Defense|qid=1498|map=Durotar|mapid=1411|x=41.3|y=24.4|era=1|note=Thunder Lizards and Lightning Hides graze on Thunder Ridge, beside the road north to Orgrimmar; any of them can drop a Singed Scale. Uzzek takes it when the next guide passes Far Watch Post. Careful: Halikor, a level 12 elite, roams Thunder Ridge among the lizards: watch for him before you pull. Collect 5 Singed Scale from Lightning Hide|class=WARRIOR
goto|Ormak Grimshot|map=Orgrimmar|mapid=1454|x=66|y=18.5|era=1|radius=30|class=HUNTER
turnin|Training the Beast|qid=6081|npc=Ormak Grimshot|map=Orgrimmar|mapid=1454|x=66|y=18.4|note=Head to Orgrimmar's main gate, just west of Skull Rock. Ormak Grimshot stands with the hunter trainers in the Valley of Honor. Ormak Grimshot: Beast Training|class=HUNTER
train|Train at your class trainer|npc=Hanashi|map=Orgrimmar|mapid=1454|x=81.2|y=19.9|class=HUNTER|note=While you're here: learn Staves from Hanashi (Valley of Honor, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
goto|Orgrimmar's Valley of Strength|map=Orgrimmar|mapid=1454|x=55.6|y=72.3|era=1|radius=30|note=Head to Orgrimmar's main gate, just west of Skull Rock (Warriors: north along the road from Far Watch Post). The next guide starts in Orgrimmar: Neeru Fireblade takes the cultists' quest, the trainers teach your new ranks, and the zeppelin leaves from the towers outside the gate for Tirisfal Glades and Silverpine Forest. The Barrens come after Silverpine.
turnin|Creature of the Void|qid=1501|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|class=WARLOCK|note=Gan'rul Bloodeye stands in the Cleft of Shadow, the canyon under the Valley of Strength. Hand him the Tablet of Verga, then use the Glyphs of Summoning on the summoning circle beside him and defeat the voidwalker to bind it. Careful: the voidwalker you summon hits hard and it is the fight Warlocks die to most in Orgrimmar: start at full health and mana, send your imp in, keep Corruption and Immolate on it, and use a healthstone if you have one.
accept|The Binding|qid=1504|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|class=WARLOCK
note|Use Glyphs of Summoning|map=Orgrimmar|mapid=1454|x=49.3|y=50|era=1|class=WARLOCK
complete|The Binding|qid=1504|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1|note=Kill Summoned Voidwalker|class=WARLOCK
turnin|The Binding|qid=1504|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|note=Gan'rul Bloodeye: Summon Voidwalker|class=WARLOCK
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_SKYBORNE_01_ZEPHRAS_ISLE|title=Zephras Isle|bracket=1-10|faction=Horde|levels=1-15|zone=Zephras Isle|confidence=external|source=polestar|races=Skyborne|next=HP_HORDE_03_SILVERPINE_FOREST
accept|Coming of Age|qid=92460|npc=Ailee Farheart|map=Zephras Isle|mapid=2521|x=42.8|y=23.5|note=You wake in Thendal Village, in the north of the isle. Ailee Farheart stands by the path, Rorian the Dayseeker at the village centre.
turnin|Coming of Age|qid=92460|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|Harmony in Balance|qid=92461|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|Infestation Investigation|qid=92462|npc=Elatrell Featherlight|map=Zephras Isle|mapid=2521|x=43.4|y=24.8
complete|Harmony in Balance|qid=92461|map=Zephras Isle|mapid=2521|x=43.2|y=25.2|note=Pesky Cirrusflies and Juvenile Vuldren roam the grove just south-east of the village. Kill 8 Juvenile Vuldren
complete|Infestation Investigation|qid=92462|map=Zephras Isle|mapid=2521|x=43.7|y=27|note=Kill 8 Pesky Cirrusfly
turnin|Infestation Investigation|qid=92462|npc=Elatrell Featherlight|map=Zephras Isle|mapid=2521|x=43.4|y=24.8|note=Halaan Hawk-Eye and Myriaal Mistwake stand at the top of the watchtower, a few steps north-east of Elatrell Featherlight.
accept|The Cirrusfly Queen|qid=92463|npc=Elatrell Featherlight|map=Zephras Isle|mapid=2521|x=43.4|y=24.8
accept|The Anchors of Zephras|qid=94414|npc=Halaan Hawk-Eye|map=Zephras Isle|mapid=2521|x=43.7|y=24.1
complete|The Anchors of Zephras|qid=94414|map=Zephras Isle|mapid=2521|x=43.8|y=24.1|note=Halaan Hawk-Eye: talk to Halaan Hawk-Eye
turnin|The Anchors of Zephras|qid=94414|npc=Halaan Hawk-Eye|map=Zephras Isle|mapid=2521|x=43.7|y=24.1
accept|Falling With Style|qid=92474|npc=Myriaal Mistwake|map=Zephras Isle|mapid=2521|x=43.6|y=24.1
note|Cast Walk on Air|note=Walk on Air floats down from the top of the watchtower to Rorian the Dayseeker, west of the tower.
complete|Falling With Style|qid=92474|map=Zephras Isle|mapid=2521|x=43.7|y=24.1|note=Use Walk on Air
accept|The Gift of Skysight|qid=92598|npc=Ventaari Brightwish|map=Zephras Isle|mapid=2521|x=42.5|y=24.4
turnin|Harmony in Balance|qid=92461|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
turnin|Falling With Style|qid=92474|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|Elemental Unrest|qid=92464|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|The Warrior's Path|qid=92532|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: the Crumpled Note|class=WARRIOR
accept|The Way of the Hunter|qid=92482|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: a note from your trainer|class=HUNTER
accept|Embracing the Elements|qid=92484|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: examine the Humming Recall Crystal|class=SHAMAN
accept|A Student of Nature|qid=92485|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: A Student of Nature|class=DRUID
accept|At Home in the Shadows|qid=92483|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4|note=Rorian the Dayseeker: read the Simple Note|class=ROGUE
turnin|Embracing the Elements|qid=92484|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|note=Windshaper Boro, beside Rorian the Dayseeker|class=SHAMAN
turnin|A Student of Nature|qid=92485|npc=Xyton Silverwind|map=Zephras Isle|mapid=2521|x=41.6|y=23.3|note=Xyton Silverwind, the druid trainer, on the ground floor of the tree behind Rorian the Dayseeker|class=DRUID
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=41.6|y=23.3|note=Boro and Xyton Silverwind, while you stand beside them|class=SHAMAN,DRUID
accept|Harvesting Windstones|qid=93552|npc=Dalia the Collector|map=Zephras Isle|mapid=2521|x=43.3|y=24
complete|Harvesting Windstones|qid=93552|map=Zephras Isle|mapid=2521|x=43.4|y=23.8|note=The Raw Windstones are blue crystals on the slopes around the village. Collect 15 Windstone Cluster from Raw Windstone
turnin|Harvesting Windstones|qid=93552|npc=Dalia the Collector|map=Zephras Isle|mapid=2521|x=43.3|y=24
turnin|Elemental Unrest|qid=92464|npc=Yala Windwatcher|map=Zephras Isle|mapid=2521|x=47.2|y=21.9|note=Yala Windwatcher stands at the Thendal Standing Stones, east of the village. Roiling Winds and Al'Aketh Converts gather just north of her. The Elemental Convergence is just north-east of her: cast your Skysight racial ability next to it.
accept|Agitators|qid=92465|npc=Yala Windwatcher|map=Zephras Isle|mapid=2521|x=47.2|y=21.9
complete|Agitators|qid=92465|map=Zephras Isle|mapid=2521|x=47.2|y=22|note=Kill 7 Al'Aketh Convert; Kill 6 Roiling Winds
complete|The Gift of Skysight|qid=92598|map=Zephras Isle|mapid=2521|x=48.3|y=20.6|note=Click Elemental Convergence: Cast Skysight near the Elemental Convergence
turnin|Agitators|qid=92465|npc=Yala Windwatcher|map=Zephras Isle|mapid=2521|x=47.2|y=21.9
accept|Return to Rorian|qid=92469|npc=Yala Windwatcher|map=Zephras Isle|mapid=2521|x=47.2|y=21.9
complete|The Cirrusfly Queen|qid=92463|map=Zephras Isle|mapid=2521|x=47.2|y=28.4|note=The queen hovers at the south-east end of the grove, on your way back from the stones. Kill Cirrusfly Queen
turnin|The Cirrusfly Queen|qid=92463|npc=Elatrell Featherlight|map=Zephras Isle|mapid=2521|x=43.4|y=24.8
turnin|The Gift of Skysight|qid=92598|npc=Ventaari Brightwish|map=Zephras Isle|mapid=2521|x=42.5|y=24.4
turnin|Return to Rorian|qid=92469|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
accept|Aetheen of the Gales|qid=92471|npc=Rorian the Dayseeker|map=Zephras Isle|mapid=2521|x=42|y=23.4
turnin|The Way of the Hunter|qid=92482|npc=Tai'ree Farsight|map=Zephras Isle|mapid=2521|x=42.4|y=23.8|note=Tai'ree Farsight, beside Rorian the Dayseeker|class=HUNTER
turnin|At Home in the Shadows|qid=92483|npc=Akeri Duskblade|map=Zephras Isle|mapid=2521|x=43.7|y=24.3|note=Akeri Duskblade, in the watchtower|class=ROGUE
turnin|The Warrior's Path|qid=92532|npc=Blademaster Ren|map=Zephras Isle|mapid=2521|x=43.6|y=24.2|note=Blademaster Ren, in the watchtower|class=WARRIOR
turnin|Aetheen of the Gales|qid=92471|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|Foul Matriarch|qid=92470|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|Call of Earth|qid=92466|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|note=Windshaper Boro: Call of Earth|class=SHAMAN
accept|Aggressive Encroachment|qid=92473|npc=Valreaa Valewind|map=Zephras Isle|mapid=2521|x=42.3|y=25.1
complete|Aggressive Encroachment|qid=92473|map=Zephras Isle|mapid=2521|x=41.4|y=26.4|note=Scrawny Ursera prowl the slopes south-west of the village, on the way to Hanaa Nightwind. The Ursera den is west of the village. Urs'anah, their matriarch, sits at its far end. Collect 6 Scrawny Ursera Claw from Scrawny Ursera
complete|Foul Matriarch|qid=92470|map=Zephras Isle|mapid=2521|x=41.2|y=26.1|note=Kill 8 Ursera Scavenger: Below ground; Collect Head of Urs'anah from Urs'anah: Below ground
turnin|Aggressive Encroachment|qid=92473|npc=Valreaa Valewind|map=Zephras Isle|mapid=2521|x=42.3|y=25.1|note=Back up from the den to Valreaa Valewind and Aetheen of the Gales in the village before heading south-west to Hanaa Nightwind: the road from her camp leads on south to Shen'dar.
turnin|Foul Matriarch|qid=92470|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|The Next Step|qid=92472|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|The Adventurer|qid=96638|npc=Aetheen of the Gales|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=42.7|y=23.6
accept|Al'Aketh Thugs|qid=92544|npc=Hanaa Nightwind|map=Zephras Isle|mapid=2521|x=38.2|y=30.3|note=Hanaa Nightwind waits in Thendal Grove, south-west of the village. The Al'Aketh camp is just beyond her; Malduko Cloudcrush leads it. Careful: Malduko Cloudcrush casts shocks; drag him clear of the other cultists before fighting so they don't join in.
complete|Al'Aketh Thugs|qid=92544|map=Zephras Isle|mapid=2521|x=38.1|y=30.8|note=Kill 6 Al'Aketh Brute; Kill 4 Al'Aketh Neophyte; Kill Malduko Cloudcrush
complete|Call of Earth|qid=92466|map=Zephras Isle|mapid=2521|x=38.1|y=30.8|note=Collect Signet of Akir from Al'Aketh Brute: Signet of Akir: the Al'Aketh in Hanaa Nightwind's camp carry it|class=SHAMAN
turnin|Al'Aketh Thugs|qid=92544|npc=Hanaa Nightwind|map=Zephras Isle|mapid=2521|x=38.2|y=30.3
turnin|Call of Earth|qid=92466|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|class=SHAMAN|note=Back to Boro in Thendal Village with the Signet.
accept|Call of Earth|qid=92467|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|class=SHAMAN
turnin|Call of Earth|qid=92467|npc=Minor Manifestation of Earth|map=Zephras Isle|mapid=2521|x=49.7|y=23.9|note=drink the Earth Sapta at the Rise of Spirits, just east of the village, to see the Minor Manifestation of Earth|class=SHAMAN
accept|Call of Earth|qid=92468|npc=Minor Manifestation of Earth|map=Zephras Isle|mapid=2521|x=49.7|y=23.9|class=SHAMAN
turnin|Call of Earth|qid=92468|npc=Windshaper Boro|map=Zephras Isle|mapid=2521|x=42.7|y=23.6|note=Windshaper Boro: Stoneskin Totem and your Earth Totem|class=SHAMAN
turnin|The Next Step|qid=92472|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5|note=Follow the road south to Shen'dar Village, in the middle of the isle. Constable Aonda stands on its east side, Illaya Amberwind in the middle, Coriella Calmbreeze just north-west of her, Raan Wildwind by the campfire on the west side. With a profession learned, Raan Wildwind also offers its Camping 101: its trainer stands in the village. The Strange Hermit has his own for engineers.
accept|Welcome to Shen'dar Village|qid=92514|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|The Windshapers|qid=92595|npc=Illaya Amberwind|map=Zephras Isle|mapid=2521|x=43.5|y=44.7
complete|The Windshapers|qid=92595|map=Zephras Isle|mapid=2521|x=43.5|y=44.8|note=Talk to Illaya Amberwind: talk to Illaya Amberwind
turnin|The Windshapers|qid=92595|npc=Illaya Amberwind|map=Zephras Isle|mapid=2521|x=43.5|y=44.7
accept|Meddlesome Mages|qid=94411|npc=Illaya Amberwind|map=Zephras Isle|mapid=2521|x=43.5|y=44.7
complete|Welcome to Shen'dar Village|qid=92514|map=Zephras Isle|mapid=2521|x=43.5|y=44.8|note=Talk to Illaya Amberwind; Talk to Coriella Calmbreeze
turnin|The Adventurer|qid=96638|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7
accept|The Great Outdoors|qid=96101|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7
complete|The Great Outdoors|qid=96101|map=Zephras Isle|mapid=2521|x=41.7|y=44.8|note=Sit near the campfire (Optional); Gain the Boosted Rest buff: /sit by Raan Wildwind's campfire until you get Boosted Rest
turnin|The Great Outdoors|qid=96101|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7
accept|Camping 101: Cooking|qid=96646|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7
accept|Camping 101: Skinning|qid=97971|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Mendalass Tattermend takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: First Aid|qid=97965|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Naleeia Tattermend takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: Leatherworking|qid=97969|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Indari Sunseam takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: Mining|qid=97970|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Messana Crestwind takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: Alchemy|qid=97963|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Nyassa Swiftdraught takes it once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: Blacksmithing|qid=97964|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Aedi Thriceforged takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: Fishing|qid=97967|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Fenn Fairweather takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: Herbalism|qid=97968|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Halassa Fernbreeze takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: Tailoring|qid=97972|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Taleen Shimmerthread takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile.
accept|Camping 101: Enchanting|qid=98284|npc=Raan Wildwind|map=Zephras Isle|mapid=2521|x=41.6|y=44.7|note=Nasalanna Windsinger takes it once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile.
turnin|Welcome to Shen'dar Village|qid=92514|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|The Criminal Element|qid=92517|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Hippogryph Harassment|qid=92516|npc=Teeri Wellwind|map=Zephras Isle|mapid=2521|x=44.4|y=44.9
accept|Pilfered Windstones|qid=93319|npc=Teeri Wellwind|map=Zephras Isle|mapid=2521|x=44.4|y=44.9
accept|The Problem With Prideclaws|qid=92515|npc=Indari Sunseam|map=Zephras Isle|mapid=2521|x=44.6|y=44.5
accept|A Little Beauty|qid=93951|npc=Taleen Shimmerthread|map=Zephras Isle|mapid=2521|x=44.8|y=44.2
train|Train at your class trainer|npc=Zerril Softbreeze|map=Zephras Isle|mapid=2521|x=43.8|y=43.9|note=Zerril Softbreeze: Camping 101 asks you to learn it
complete|Camping 101: Cooking|qid=96646|map=Zephras Isle|mapid=2521|x=43.9|y=43.9|note=Zerril Softbreeze
turnin|Camping 101: Cooking|qid=96646|npc=Zerril Softbreeze|map=Zephras Isle|mapid=2521|x=43.8|y=43.9
accept|Restocking the Larders|qid=92553|npc=Zerril Softbreeze|map=Zephras Isle|mapid=2521|x=43.8|y=43.9
complete|Camping 101: Skinning|qid=97971|map=Zephras Isle|mapid=2521|x=43.3|y=43.4|note=Raise your skinning skill to 20
turnin|Camping 101: Skinning|qid=97971|npc=Mendalass Tattermend|map=Zephras Isle|mapid=2521|x=43.2|y=43.5
complete|Camping 101: First Aid|qid=97965|map=Zephras Isle|mapid=2521|x=43.1|y=46.3|note=Raise your first aid skill to 20
turnin|Camping 101: First Aid|qid=97965|npc=Naleeia Tattermend|map=Zephras Isle|mapid=2521|x=43.1|y=46.3
complete|Camping 101: Leatherworking|qid=97969|map=Zephras Isle|mapid=2521|x=44.7|y=44.5|note=Raise your leatherworking skill to 20
turnin|Camping 101: Leatherworking|qid=97969|npc=Indari Sunseam|map=Zephras Isle|mapid=2521|x=44.6|y=44.5
complete|Camping 101: Mining|qid=97970|map=Zephras Isle|mapid=2521|x=44.8|y=44.6|note=Raise your mining skill to 20
turnin|Camping 101: Mining|qid=97970|npc=Messana Crestwind|map=Zephras Isle|mapid=2521|x=44.7|y=44.5
complete|Camping 101: Alchemy|qid=97963|map=Zephras Isle|mapid=2521|x=43.7|y=43.4|note=Raise your alchemy skill to 20
turnin|Camping 101: Alchemy|qid=97963|npc=Nyassa Swiftdraught|map=Zephras Isle|mapid=2521|x=43.7|y=43.4
complete|Camping 101: Blacksmithing|qid=97964|map=Zephras Isle|mapid=2521|x=44.9|y=44.4|note=Raise your blacksmithing skill to 20
turnin|Camping 101: Blacksmithing|qid=97964|npc=Aedi Thriceforged|map=Zephras Isle|mapid=2521|x=44.8|y=44.4
complete|Camping 101: Fishing|qid=97967|map=Zephras Isle|mapid=2521|x=45|y=48.4|note=Raise your fishing skill to 20
turnin|Camping 101: Fishing|qid=97967|npc=Fenn Fairweather|map=Zephras Isle|mapid=2521|x=44.9|y=48.4
complete|Camping 101: Herbalism|qid=97968|map=Zephras Isle|mapid=2521|x=43|y=43.5|note=Raise your herbalism skill to 20
turnin|Camping 101: Herbalism|qid=97968|npc=Halassa Fernbreeze|map=Zephras Isle|mapid=2521|x=43|y=43.5
complete|Camping 101: Tailoring|qid=97972|map=Zephras Isle|mapid=2521|x=44.8|y=44.2|note=Raise your tailoring skill to 20
turnin|Camping 101: Tailoring|qid=97972|npc=Taleen Shimmerthread|map=Zephras Isle|mapid=2521|x=44.8|y=44.2
complete|Camping 101: Enchanting|qid=98284|map=Zephras Isle|mapid=2521|x=43.2|y=43.2|note=Raise your enchanting skill to 20
turnin|Camping 101: Enchanting|qid=98284|npc=Nasalanna Windsinger|map=Zephras Isle|mapid=2521|x=43.2|y=43.2
complete|Restocking the Larders|qid=92553|map=Zephras Isle|mapid=2521|x=42.1|y=39.4|note=Prideclaws and Galestriders share the meadows around Shen'dar Village; the Galestriders graze thickest just west of it. They drop both the Small Eggs and the Strider Meat for Zerril Softbreeze. Collect 3 Small Egg from Hippogryph Protector; Collect 8 Strider Meat from Galestrider
turnin|Restocking the Larders|qid=92553|npc=Zerril Softbreeze|map=Zephras Isle|mapid=2521|x=43.8|y=43.9|note=Zerril Softbreeze, Teeri Wellwind, Taleen Shimmerthread, Danarii Bellowveil and Constable Aonda all stand in Shen'dar Village. If you are still short of Strider Meat, the Galestriders graze just west of the village; the Al'Aketh camps south and south-east of it are a level or two higher.
complete|The Problem With Prideclaws|qid=92515|map=Zephras Isle|mapid=2521|x=41.4|y=42.4|note=The apprentices practise north-east of the village. The bandit camps are north-east of the village; "Badwind" Bennic holds the top camp. Bandits carry the stolen windstones. Collect 10 Prideclaw Pelt from Prideclaw
complete|Meddlesome Mages|qid=94411|map=Zephras Isle|mapid=2521|x=45.1|y=41.7|note=Kill 6 High Order Apprentice
complete|Pilfered Windstones|qid=93319|map=Zephras Isle|mapid=2521|x=46.8|y=40.6|note=Collect 10 Pilfered Windstone from Highlands Bandit
complete|The Criminal Element|qid=92517|map=Zephras Isle|mapid=2521|x=46.8|y=40.6|note=Kill 10 Highlands Bandit; Kill "Badwind" Bennic: Below ground
accept|WANTED: Vulgara the Insatiable|qid=93318|npc=Bounty Available: Vulgara the Insatiable!|map=Zephras Isle|mapid=2521|x=43.3|y=45.9|why=Starts at an object: Bounty Available: Vulgara the Insatiable!|note=the bounty board
turnin|The Criminal Element|qid=92517|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Infiltrating the Cult|qid=93036|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
turnin|Infiltrating the Cult|qid=93036|npc=Sania Silverstream|map=Zephras Isle|mapid=2521|x=44.8|y=45.4
accept|Falaath Village|qid=92529|npc=Sania Silverstream|map=Zephras Isle|mapid=2521|x=44.8|y=45.4
turnin|The Problem With Prideclaws|qid=92515|npc=Indari Sunseam|map=Zephras Isle|mapid=2521|x=44.6|y=44.5
turnin|Pilfered Windstones|qid=93319|npc=Teeri Wellwind|map=Zephras Isle|mapid=2521|x=44.4|y=44.9
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=44.9|y=45.1
turnin|Meddlesome Mages|qid=94411|npc=Illaya Amberwind|map=Zephras Isle|mapid=2521|x=43.5|y=44.7
complete|WANTED: Vulgara the Insatiable|qid=93318|map=Zephras Isle|mapid=2521|x=42.7|y=52.8|note=Vulgara the Insatiable lurks south of the village, among the Prideclaws. Vulgara the Insatiable is elite: grouping up is advised. Collect Vulgara's Head from Vulgara the Insatiable
turnin|Falaath Village|qid=92529|npc=Missionary Jasaan|map=Zephras Isle|mapid=2521|x=46.8|y=56.2|note=Falaath Village lies south of Shen'dar. Missionary Jasaan meets you at its edge; search the wardrobe in the house behind him.
accept|Among the Faithful|qid=92528|npc=Missionary Jasaan|map=Zephras Isle|mapid=2521|x=46.8|y=56.2
complete|Among the Faithful|qid=92528|map=Zephras Isle|mapid=2521|x=48.8|y=53.9|note=Wardrobe: search the wardrobe
turnin|Among the Faithful|qid=92528|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5|note=Constable Aonda waits in Shen'dar Village for what you found in the wardrobe.
accept|Havoc in the Highlands|qid=92550|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|The Western Watch|qid=93926|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Stolen Supplies|qid=92551|npc=Danarii Bellowveil|map=Zephras Isle|mapid=2521|x=45.1|y=45.2
complete|Havoc in the Highlands|qid=92550|map=Zephras Isle|mapid=2521|x=47.9|y=53.6|note=Back at Falaath Village: Stormcallers and Living Lightning fill the village, the Supply Caches stand among the houses and Commander Cyclas waits at its south-east end. Kill 4 Living Lightning; Kill 6 Al'Aketh Stormcaller; Collect Commander Cyclas's Head from Commander Cyclas
complete|Stolen Supplies|qid=92551|map=Zephras Isle|mapid=2521|x=48.1|y=54.5|note=Collect 10 Stolen Shen'dar Supplies from Supply Cache
turnin|WANTED: Vulgara the Insatiable|qid=93318|npc=Danarii Bellowveil|map=Zephras Isle|mapid=2521|x=45.1|y=45.2
complete|The Western Watch|qid=93926|map=Zephras Isle|mapid=2521|x=42.3|y=62.1|note=Head south-west to the West Pylon Watchtower. Peacekeeper Vaaniel is at the top; the Bloody Note lies beside him. Talk to Peacekeeper Vaaniel: talk to Peacekeeper Vaaniel
turnin|The Western Watch|qid=93926|npc=Peacekeeper Vaaniel|map=Zephras Isle|mapid=2521|x=42.3|y=62.1
accept|A Last Request|qid=93927|npc=Peacekeeper Vaaniel|map=Zephras Isle|mapid=2521|x=42.3|y=62.1
complete|A Last Request|qid=93927|map=Zephras Isle|mapid=2521|x=42.4|y=62.1|note=Collect Bloody Note
complete|A Last Request|qid=93927|map=Zephras Isle|mapid=2521|x=41.5|y=63|note=Aanders and the fallen guards are just south-west of the tower. Take Raani's feather and the Shadowsong signet from the bodies. Kill Skypriest Aanders; Collect Raani's Lucky Feather from Raani Windgazer; Collect Shadowsong Family Signet from Arvensus Shadowsong
complete|Hippogryph Harassment|qid=92516|map=Zephras Isle|mapid=2521|x=40.8|y=59.1|note=The hippogryph nests are north-west of the West Pylon Watchtower, west of Falaath Village. The Matriarch sits at their western end; Hippogryph Down lies on the ground around the nests. Kill 8 Hippogryph Youth; Kill 6 Hippogryph Protector; Kill Hippogryph Matriarch
complete|A Little Beauty|qid=93951|map=Zephras Isle|mapid=2521|x=37.6|y=58.2|note=Collect 8 Hippogryph Down
turnin|Hippogryph Harassment|qid=92516|npc=Teeri Wellwind|map=Zephras Isle|mapid=2521|x=44.4|y=44.9
turnin|A Little Beauty|qid=93951|npc=Taleen Shimmerthread|map=Zephras Isle|mapid=2521|x=44.8|y=44.2
turnin|Stolen Supplies|qid=92551|npc=Danarii Bellowveil|map=Zephras Isle|mapid=2521|x=45.1|y=45.2
turnin|Havoc in the Highlands|qid=92550|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
turnin|A Last Request|qid=93927|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|To Valanaar|qid=92579|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Deliver the Signet|qid=93948|npc=Constable Aonda|map=Zephras Isle|mapid=2521|x=45.6|y=45.5
accept|Al'Aketh Assassins|qid=98512|npc=Fendaal Windstone|map=Zephras Isle|mapid=2521|x=56.7|y=61|note=On the road south-east to Valanaar, Fendaal Windstone watches the Al'Aketh Assassins just north of him.
complete|Al'Aketh Assassins|qid=98512|map=Zephras Isle|mapid=2521|x=57|y=60.8|note=Kill 10 Al'Aketh Assassin
turnin|Al'Aketh Assassins|qid=98512|npc=Fendaal Windstone|map=Zephras Isle|mapid=2521|x=56.7|y=61
turnin|Deliver the Signet|qid=93948|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talaanis Shadowsong, upstairs
turnin|To Valanaar|qid=92579|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia Stormfist, upstairs
accept|The Grand Skyseer|qid=92700|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
accept|Bugged|qid=93949|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
accept|The Fate of a Loved One|qid=94897|npc=Ealaane Nimbuswalker|map=Zephras Isle|mapid=2521|x=65.9|y=74.4
accept|Aid For The Refugees|qid=94896|npc=Ealaane Nimbuswalker|map=Zephras Isle|mapid=2521|x=65.9|y=74.4
accept|Unnerving Silence|qid=94484|npc=Lotheluum Starbreeze|map=Zephras Isle|mapid=2521|x=63.9|y=75.1
complete|Bugged|qid=93949|map=Zephras Isle|mapid=2521|x=63.9|y=75.7|note=Skyhoppers hop about the fields just west of Valennia. Kill 8 Skyhopper
turnin|Bugged|qid=93949|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia Stormfist, upstairs
turnin|The Grand Skyseer|qid=92700|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
accept|A Grand Adventure|qid=92708|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
accept|The Broken Construct|qid=93735|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
complete|A Grand Adventure|qid=92708|map=Zephras Isle|mapid=2521|x=59.1|y=79.7|note=Ayessa Dawnsinger: talk to Ayessa Dawnsinger
turnin|A Grand Adventure|qid=92708|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
accept|Unwelcome Spirits|qid=93736|npc=Endaria Mistgaze|map=Zephras Isle|mapid=2521|x=58.1|y=78.3
home|Valanaar|npc=Donaal Downbreeze|map=Zephras Isle|mapid=2521|x=62.1|y=72.6|note=Nyalah Brightfire waits inside a house on Valanaar's western edge; Alvarion Windfield is close by. Innkeeper Donaal Downbreeze, by the west gate
accept|Blood Tithe|qid=92679|npc=Alvarion Windfield|map=Zephras Isle|mapid=2521|x=62.1|y=73.3
complete|Blood Tithe|qid=92679|map=Zephras Isle|mapid=2521|x=62.1|y=73.3|note=Talk to Alvarion Windfield: Listen to Alvarion Windfield's story
level|10|class=HUNTER
accept|Taming the Beast|qid=94978|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|note=Quel'ana Quickgale, a few steps west of Nyalah Brightfire: Taming the Beast, the first rod|class=HUNTER
accept|Crab Season|qid=93317|npc=Nyalah Brightfire|map=Zephras Isle|mapid=2521|x=60.6|y=72.7|note=Nyalah Brightfire, inside
turnin|The Broken Construct|qid=93735|npc=Riaani Nightwind|map=Zephras Isle|mapid=2521|x=59|y=73|note=Riaani Nightwind stands in the Gustberry Lowlands just north-west of town.
accept|The Broken Construct|qid=93737|npc=Riaani Nightwind|map=Zephras Isle|mapid=2521|x=59|y=73
complete|The Broken Construct|qid=93737|map=Zephras Isle|mapid=2521|x=59|y=73|note=Talk to Riaani Nightwind: Listen to Riaani Nightwind
level|10|class=WARRIOR
accept|The Skybreaker Bulwark|qid=94003|npc=Seena Skybreaker|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|note=Seena Skybreaker, beside Riaani Nightwind: The Skybreaker Bulwark|class=WARRIOR
level|10|class=SHAMAN|note=Sessaria Skystride stands beside Ayessa Dawnsinger near the west gate, on your way out to the orchard. Call of Fire starts at Olariaan Swiftburn's Shrine of Flames, just south-east of the orchard.
accept|Call of Fire|qid=97243|npc=Sessaria Skystride|map=Zephras Isle|mapid=2521|x=58.2|y=78.6|note=Sessaria Skystride: Call of Fire|class=SHAMAN
complete|Blood Tithe|qid=92679|map=Zephras Isle|mapid=2521|x=46.7|y=82|note=Windfield Orchard is west of Valanaar along the coast road. Talk to Aamelia Windfield
turnin|Blood Tithe|qid=92679|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
accept|Make Yourself Useful|qid=92682|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
accept|Flutterfly Dust|qid=92683|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
accept|Ornery Ornery Galestriders|qid=92684|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
complete|Make Yourself Useful|qid=92682|map=Zephras Isle|mapid=2521|x=47.1|y=83.1|note=Stormapples and flutterfly dust lie all over the orchard; Hungry Bandits raid it. Galestriders graze in the fields east of it. The broken construct floats at the orchard's north edge. Collect 10 Ripe Stormapple: Ripe Stormapples; Kill 5 Hungry Bandit: Hungry Bandits
complete|Ornery Ornery Galestriders|qid=92684|map=Zephras Isle|mapid=2521|x=49.2|y=81.8|note=Collect 7 Lowlands Galestrider Tenderloin from Ornery Galestrider
complete|Flutterfly Dust|qid=92683|map=Zephras Isle|mapid=2521|x=49|y=81.6|note=Collect 5 Flutterfly Dust
accept|What Is My Purpose?|qid=92698|npc=Malfunctioning Cyclone Construct|map=Zephras Isle|mapid=2521|x=48.9|y=78.7
turnin|Call of Fire|qid=97243|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|note=Olariaan Swiftburn, at the Shrine of Flames just south-east of the orchard|class=SHAMAN
accept|Call of Fire|qid=97244|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|class=SHAMAN
turnin|Make Yourself Useful|qid=92682|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
turnin|Ornery Ornery Galestriders|qid=92684|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
turnin|Flutterfly Dust|qid=92683|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
turnin|What Is My Purpose?|qid=92698|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
accept|The Hills Have Eyes|qid=92685|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
complete|The Hills Have Eyes|qid=92685|map=Zephras Isle|mapid=2521|x=46.7|y=81.8|note=The Highwayman Bandits hold the hills north of Windfield Orchard; they drop the Blood-Stained Bandit Masks. Collect 7 Blood-Stained Bandit Mask from Bandit Highwayman
complete|The Broken Construct|qid=93737|map=Zephras Isle|mapid=2521|x=44.7|y=76.8|note=Collect Air Construct Core from Construct Parts
turnin|The Hills Have Eyes|qid=92685|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
accept|Standing Our Ground|qid=92693|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=46.7|y=82
complete|Standing Our Ground|qid=92693|map=Zephras Isle|mapid=2521|x=46.7|y=81.9|note=Talk to Aamelia Windfield: Tell Aamelia Windfield you're ready; Kill Ferauu the Bludgeon
turnin|Standing Our Ground|qid=92693|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=47.3|y=79.9
accept|Deliver the News|qid=92703|npc=Aamelia Windfield|map=Zephras Isle|mapid=2521|x=47.3|y=79.9
complete|Crab Season|qid=93317|map=Zephras Isle|mapid=2521|x=51.6|y=71.9|note=The Crystallized Lightning lies in a cave in the hills north-west of Riaani Nightwind. Collect 6 Windsong Crawler Meat from Windsong Crawler
complete|The Broken Construct|qid=93737|map=Zephras Isle|mapid=2521|x=51.4|y=67.5|note=Collect Crystallized Lightning from Construct Parts: Below ground
complete|Taming the Beast|qid=94978|map=Zephras Isle|mapid=2521|x=51.6|y=71.9|note=Kill Windsong Crawler: tame one with Quel'ana Quickgale's first Taming Rod while you are among them|class=HUNTER
complete|The Broken Construct|qid=93737|map=Zephras Isle|mapid=2521|x=52.8|y=51.6|note=The Enchanted Gyrozephyrs lie under water far to the north, east of Shen'dar Village and south-west of Windsong Lake. Collect Enchanted Gyrozephyr from Construct Parts: Underwater
turnin|Deliver the News|qid=92703|npc=Alvarion Windfield|map=Zephras Isle|mapid=2521|x=62.1|y=73.3
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=63.9|y=75.1|class=WARRIOR,HUNTER,ROGUE,SHAMAN,DRUID
train|Train at your class trainer|map=Durotar|mapid=1411|x=40.6|y=68.4|note=Rupert Boch in Tirisfal Glades; Valanaar has no warlock trainer|class=WARLOCK
turnin|Crab Season|qid=93317|npc=Nyalah Brightfire|map=Zephras Isle|mapid=2521|x=60.6|y=72.7|note=Nyalah Brightfire, inside
turnin|The Broken Construct|qid=93737|npc=Riaani Nightwind|map=Zephras Isle|mapid=2521|x=59|y=73
accept|The Broken Construct|qid=93738|npc=Riaani Nightwind|map=Zephras Isle|mapid=2521|x=59|y=73
turnin|Taming the Beast|qid=94978|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER|note=Quel'ana Quickgale takes back the first Taming Rod and hands you two more, one at a time: Ornery Galestriders and Vuldren Alphas roam the fields just north of her. Tame each with its rod and bring the rod back to her. Quel'dora Quickgale, beside her, teaches Beast Training.
accept|Taming the Beast|qid=94979|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER
complete|Taming the Beast|qid=94979|map=Zephras Isle|mapid=2521|x=59.9|y=69.8|note=Kill Ornery Galestrider: Tame Ornery Galestrider|class=HUNTER
turnin|Taming the Beast|qid=94979|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER
accept|Taming the Beast|qid=94013|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER
complete|Taming the Beast|qid=94013|map=Zephras Isle|mapid=2521|x=61.6|y=68.8|note=Kill Vuldren Alpha: Tame Vuldren Alpha|class=HUNTER
turnin|Taming the Beast|qid=94013|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|note=Quel'ana Quickgale: Tame Beast|class=HUNTER
accept|Training the Beast|qid=94050|npc=Quel'ana Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.6|class=HUNTER
turnin|Training the Beast|qid=94050|npc=Quel'dora Quickgale|map=Zephras Isle|mapid=2521|x=59.6|y=72.5|note=Quel'dora Quickgale: Beast Training|class=HUNTER
turnin|The Broken Construct|qid=93738|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8|note=Belathaan Brightwish waits on the road north of Valanaar, towards the Shrine of Akir.
accept|A Firm Response|qid=93746|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
complete|A Firm Response|qid=93746|map=Zephras Isle|mapid=2521|x=59.9|y=57|note=Kill Belathaan Brightwish
complete|Call of Fire|qid=97244|map=Zephras Isle|mapid=2521|x=64.4|y=63.7|note=Collect Faladiel's Heart from Skypriest Faladiel: Skypriest Faladiel, on the hill south-east of Belathaan Brightwish, west of the falls above the East Pylon Watchtower|class=SHAMAN
turnin|A Firm Response|qid=93746|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
accept|In Service of Zephras|qid=92871|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
accept|Blood for Blood|qid=93740|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
goto|Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.2|radius=30|class=SHAMAN
turnin|Call of Fire|qid=97244|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|class=SHAMAN|note=Take Faladiel's Heart to Olariaan Swiftburn at the Shrine of Flames, south-west of Valanaar, then head west into the Shen'dar Highlands: Kuramaa's home is in the hills south of the Windsong Crawlers' lakes.
accept|Call of Fire|qid=97245|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|class=SHAMAN
complete|Call of Fire|qid=97245|map=Zephras Isle|mapid=2521|x=42.4|y=68.8|note=Collect Kuramaa's Mask from Kuramaa|class=SHAMAN
goto|The Eternal Flame|map=Zephras Isle|mapid=2521|x=51.2|y=86.2|radius=30|class=SHAMAN
turnin|Call of Fire|qid=97245|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|class=SHAMAN|note=Once taken, the Eternal Flame lasts six minutes, so the walk to the Brazier of Eternal Flame beside Sessaria Skystride in Valanaar has no room for detours. If it runs out, the quest can be taken again from Olariaan Swiftburn.
accept|Call of Fire|qid=97257|npc=Olariaan Swiftburn|map=Zephras Isle|mapid=2521|x=51.2|y=86.1|class=SHAMAN
complete|Call of Fire|qid=97257|map=Zephras Isle|mapid=2521|x=58.4|y=78.8|note=Use Torch of Eternal Flame; Brazier of Offering; Brazier of Eternal Flame|class=SHAMAN
turnin|Call of Fire|qid=97257|npc=Sessaria Skystride|map=Zephras Isle|mapid=2521|x=58.2|y=78.6|note=Sessaria Skystride: Searing Totem, your Fire Totem and the Totem of Charged Flames|class=SHAMAN
turnin|In Service of Zephras|qid=92871|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Upstairs
accept|Tower Defense|qid=93320|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
accept|The Great Ursera Spirit|qid=94006|npc=Lotheluum Starbreeze|map=Zephras Isle|mapid=2521|x=63.9|y=75.1|class=DRUID|note=Lotheluum Starbreeze stands on Valanaar's east side. Urs'endris waits by the falls just north of the East Pylon Watchtower: leave town to the north, climb the ridge east of the road and glide down to him with Walk on Air.
turnin|The Great Ursera Spirit|qid=94006|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.7|y=61.6|class=DRUID
accept|Strength and Mercy|qid=94638|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.7|y=61.6|class=DRUID
turnin|Tower Defense|qid=93320|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1|note=Head north-east to the East Pylon Watchtower. The Al'Aketh camp is just west of it, with Commander Belguilos at its north end. Every cultist can drop a windstone charm.
accept|Disrupting Logistics|qid=92642|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
accept|Breaking the Breaker|qid=92645|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
complete|Disrupting Logistics|qid=92642|map=Zephras Isle|mapid=2521|x=65|y=66.7|note=Kill 4 Al'Aketh Healer; Kill 8 Al'Aketh Brawler
complete|Breaking the Breaker|qid=92645|map=Zephras Isle|mapid=2521|x=65.6|y=65.6|note=Kill Commander Belguilos
complete|Blood for Blood|qid=93740|map=Zephras Isle|mapid=2521|x=65.2|y=65.4|note=Collect 10 Al'Aketh Windstone Charm from Al'Aketh Preacher
turnin|Disrupting Logistics|qid=92642|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
turnin|Breaking the Breaker|qid=92645|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
accept|Return to Valanaar|qid=92880|npc=Yorana Windyreed|map=Zephras Isle|mapid=2521|x=69.6|y=67.1
turnin|Blood for Blood|qid=93740|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
turnin|Return to Valanaar|qid=92880|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia Stormfist, upstairs
accept|The High Elder's Request|qid=92881|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
turnin|The High Elder's Request|qid=92881|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talaanis Shadowsong, upstairs
accept|The Turncoat|qid=92643|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
complete|The Turncoat|qid=92643|map=Zephras Isle|mapid=2521|x=56|y=58.8|note=The turncoat's house is in the Gustberry Lowlands north-west of Valanaar, just north of Fendaal Windstone. Find the secluded house in Shen'dar Highlands; Dead Cultist: search the dead cultist in the house
turnin|The Turncoat|qid=92643|npc=Dead Cultist|map=Zephras Isle|mapid=2521|x=56|y=58.8|note=Dead Cultist, inside
accept|Unfortunate News|qid=92644|npc=Dead Cultist|map=Zephras Isle|mapid=2521|x=56|y=58.8
complete|Strength and Mercy|qid=94638|map=Zephras Isle|mapid=2521|x=54.5|y=63.8|note=Ur'endra has her lair in a cave in the bluffs just south of the turncoat's house, where the Shen'dar Highlands meet the Gustberry Lowlands. Kill Ur'endra|class=DRUID
turnin|Unfortunate News|qid=92644|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talaanis Shadowsong, upstairs
accept|The Cult's True Plans|qid=94568|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
complete|The Cult's True Plans|qid=94568|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talaanis Shadowsong: talk to Talaanis Shadowsong
turnin|The Cult's True Plans|qid=94568|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
accept|Desperate Times|qid=92640|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
complete|Desperate Times|qid=92640|map=Zephras Isle|mapid=2521|x=66.1|y=76.7|note=Valennia asks you to hear out both leaders: Ayessa Dawnsinger of the Horde and Elaadrin Evengale of the Alliance. Elaadrin Evengale's name shows red to you, but he talks to you all the same, and the quest needs both. Talk to Valennia Stormfist: Upstairs; Talk to Ayessa Dawnsinger; Talk to Elaadrin Evengale
turnin|Desperate Times|qid=92640|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
accept|Prepare for Battle|qid=93065|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=66.1|y=76.7
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=63.9|y=75.1
complete|Prepare for Battle|qid=93065|map=Zephras Isle|mapid=2521|x=61.2|y=71|note=Talk to Valennia Stormfist: talk to Valennia Stormfist
turnin|Prepare for Battle|qid=93065|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=61.1|y=71
accept|Making Our Move|qid=92947|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=61.1|y=71
complete|The Skybreaker Bulwark|qid=94003|map=Zephras Isle|mapid=2521|x=56.5|y=50.5|note=Zaal Stormshield holds the Skybreaker Bulwark on the west side of the shrine. Collect Skybreaker Bulwark from Zaal Stormshield|class=WARRIOR
turnin|Strength and Mercy|qid=94638|npc=Urs'endris|map=Zephras Isle|mapid=2521|x=69.7|y=61.6|note=On your way north from Valennia, Urs'endris waits by the falls north-east of you, just north of the East Pylon Watchtower: from the ridge above them, glide down with Walk on Air. Urs'endris: Bear Form|class=DRUID
turnin|Unnerving Silence|qid=94484|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1|note=Head north into Shadowgale Forest; Elegael Thornpaw camps at its southern edge.
accept|Tears of the Lady|qid=94485|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|Feathers for Binding|qid=94486|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|Unwanted and Unworthy|qid=94487|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
complete|Tears of the Lady|qid=94485|map=Zephras Isle|mapid=2521|x=61.8|y=38.8|note=Lady's Tear Moss grows around Elegael Thornpaw's camp and Shriekings fly over it. The Al'Aketh camp east of her holds the Bloody Heirloom. Collect 8 Lady's Tear Moss
complete|Unwanted and Unworthy|qid=94487|map=Zephras Isle|mapid=2521|x=62|y=39|note=Collect 10 Bloody Heirloom from Al'Aketh Footsoldier
complete|Feathers for Binding|qid=94486|map=Zephras Isle|mapid=2521|x=60.9|y=39.2|note=Collect 20 Pristine Shriekling Feather from Shadowgale Shriekling
turnin|Tears of the Lady|qid=94485|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
turnin|Unwanted and Unworthy|qid=94487|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
turnin|Feathers for Binding|qid=94486|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|The Ties That Bind|qid=94488|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|The Wounds of Betrayal|qid=94489|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|Mercy Falls on Deaf Ears|qid=93165|npc=Vayn Moongaze|map=Zephras Isle|mapid=2521|x=63.6|y=36.2|note=Commander Haalien, Jorel Windsinger and Naaleos Leafwhisper are in the cult camp east of Elegael Thornpaw. Vayn Moongaze stands at its edge. Haalien also drops a Ripped Missive: read it to start the next quest. For The Wounds of Betrayal, enter the Nightfang Den, heal 7 injured druids and find Jorel Windsinger.
complete|The Ties That Bind|qid=94488|map=Zephras Isle|mapid=2521|x=65.5|y=36.3|note=Collect Commander Haalien's Severed Head from Commander Haalien
complete|The Wounds of Betrayal|qid=94489|map=Zephras Isle|mapid=2521|x=65|y=35|note=Kill Naaleos Leafwhisper: Below ground; Talk to Jorel Windsinger: Below ground
complete|Mercy Falls on Deaf Ears|qid=93165|map=Zephras Isle|mapid=2521|x=63.7|y=37.1|note=Collect 5 Al'Aketh Cultist's Ear from Al'Aketh Preacher
turnin|Mercy Falls on Deaf Ears|qid=93165|npc=Vayn Moongaze|map=Zephras Isle|mapid=2521|x=63.6|y=36.2
accept|Ripped Missive|qid=94490
turnin|The Ties That Bind|qid=94488|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
turnin|The Wounds of Betrayal|qid=94489|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
turnin|Ripped Missive|qid=94490|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|The Fate of the Den|qid=94491|npc=Elegael Thornpaw|map=Zephras Isle|mapid=2521|x=61.7|y=39.1
accept|The Strange Hermit|qid=93159|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=The hermit lives at Windsong Lake's west shore.
complete|The Strange Hermit|qid=93159|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=Talk to Strange Hermit: talk to Strange Hermit
turnin|The Strange Hermit|qid=93159|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
accept|The Forest's Bounty|qid=93160|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
accept|Free the Hollows|qid=93172|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
accept|Camping 101: Engineering|qid=98285|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=The Strange Hermit has a Camping 101 for engineers too, and takes it back once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile.
complete|The Forest's Bounty|qid=93160|map=Zephras Isle|mapid=2521|x=55.6|y=39.2|note=Zephyrseed cones grow south of the hermit; the Wind Hollows drift east of the lake and also drop the Wind Hollow Essences for Endaria Mistgaze's Unwelcome Spirits. The refugees' belongings lie along the north shore of Windsong Lake; Resaan Nimbuswalker is at its north-west end. Collect 8 Zephyrseed from Zephyrseed Cone
complete|Free the Hollows|qid=93172|map=Zephras Isle|mapid=2521|x=56.7|y=35.3|note=Kill 10 Wind Hollow
complete|Unwelcome Spirits|qid=93736|map=Zephras Isle|mapid=2521|x=56.9|y=34.5|note=Collect 10 Wind Hollow Essence from Wind Hollow
complete|Aid For The Refugees|qid=94896|map=Zephras Isle|mapid=2521|x=56.8|y=34|note=Collect 8 Abandoned Belongings
complete|The Fate of a Loved One|qid=94897|map=Zephras Isle|mapid=2521|x=57|y=29.4|note=Collect Resaan's Heirloom from Resaan Nimbuswalker
turnin|The Forest's Bounty|qid=93160|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
turnin|Free the Hollows|qid=93172|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9
complete|Camping 101: Engineering|qid=98285|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=Raise your engineering skill to 20: talk to the Strange Hermit
turnin|Camping 101: Engineering|qid=98285|npc=Strange Hermit|map=Zephras Isle|mapid=2521|x=54|y=38.9|note=Strange Hermit: Camping 101: Engineering
complete|Making Our Move|qid=92947|map=Zephras Isle|mapid=2521|x=64|y=52.1|note=The Shrine of Akir is north of Valanaar. Fight through the guards up to Hyusaa Quickbreeze at its east side. Kill 7 Al'Aketh Guardian; Kill 7 Al'Aketh Spiritcaller; Kill 7 Al'Aketh Blademaster; Talk to Hyusaa Quickbreeze
turnin|Making Our Move|qid=92947|npc=Hyusaa Quickbreeze|map=Zephras Isle|mapid=2521|x=63.7|y=50.5
accept|The Inner Sanctum|qid=93958|npc=Hyusaa Quickbreeze|map=Zephras Isle|mapid=2521|x=63.7|y=50.5
turnin|The Inner Sanctum|qid=93958|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=65.2|y=50.3|note=Valennia Stormfist, upstairs
accept|Confront Lorthuna|qid=92646|npc=Valennia Stormfist|map=Zephras Isle|mapid=2521|x=65.2|y=50.3
goto|Portal to Rohashi Spires|map=Zephras Isle|mapid=2521|x=65.6|y=50.3|radius=30
goto|Confront Lorthuna|map=Zephras Isle|mapid=2521|x=74.9|y=53|radius=30|note=Take the Portal to Rohashi Spires in the shrine up to the heights. Fight east along the ledge to the Peacekeepers at its end, ride the wind current up to the upper terrace and tell Elaadrin Evengale you are ready. Leave the Portal to Valanaar up there alone until Rohash has withdrawn; then it takes you straight back to town.
complete|Confront Lorthuna|qid=92646|map=Zephras Isle|mapid=2521|x=74.8|y=53.4|note=Confront Lorthuna
turnin|Confront Lorthuna|qid=92646|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
accept|The Fate of Zephras|qid=93836|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
turnin|Unwelcome Spirits|qid=93736|npc=Endaria Mistgaze|map=Zephras Isle|mapid=2521|x=58.1|y=78.3|note=Endaria Mistgaze, beside Ayessa Dawnsinger
turnin|The Skybreaker Bulwark|qid=94003|npc=Seena Skybreaker|map=Zephras Isle|mapid=2521|x=59.8|y=72.8|note=Seena Skybreaker stands beside Riaani Nightwind, just north-west of Valanaar. Seena Skybreaker: Defensive Stance|class=WARRIOR
complete|The Fate of Zephras|qid=93836|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Ayessa Dawnsinger sends you on to Kalimdor. The skycutter at the dock on Valanaar's south-west edge flies to northern Mulgore, where Alaana Stormwalker waits. Talk to Talaanis Shadowsong: talk to Talaanis Shadowsong
turnin|The Fate of Zephras|qid=93836|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5|note=Talaanis Shadowsong, upstairs
accept|What Comes Next|qid=93090|npc=Talaanis Shadowsong|map=Zephras Isle|mapid=2521|x=66.2|y=76.5
turnin|Aid For The Refugees|qid=94896|npc=Ealaane Nimbuswalker|map=Zephras Isle|mapid=2521|x=65.9|y=74.4
turnin|The Fate of a Loved One|qid=94897|npc=Ealaane Nimbuswalker|map=Zephras Isle|mapid=2521|x=65.9|y=74.4
turnin|The Fate of the Den|qid=94491|npc=Lotheluum Starbreeze|map=Zephras Isle|mapid=2521|x=63.9|y=75.1
train|Train at your class trainer|map=Zephras Isle|mapid=2521|x=63.9|y=75.1
turnin|What Comes Next|qid=93090|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
accept|The Earthen Ring|qid=95349|npc=Ayessa Dawnsinger|map=Zephras Isle|mapid=2521|x=59.1|y=79.8
goto|Leave Zephras Isle to Mulgore|map=Zephras Isle|mapid=2521|x=57.9|y=80.8|radius=30
turnin|The Earthen Ring|qid=95349|npc=Alaana Stormwalker|map=Mulgore|mapid=1412|x=33.3|y=22.5|note=You leave the isle for good. Alaana Stormwalker waits where the airship lands.
accept|Welcome to Azeroth|qid=95350|npc=Alaana Stormwalker|map=Mulgore|mapid=1412|x=33.3|y=22.5|note=Alaana Stormwalker: keep it: Thrall in Orgrimmar, at the start of the next guide
accept|Child of Nature|qid=94911|npc=Muln Earthfury|map=Mulgore|mapid=1412|x=33.3|y=22.5|note=Muln Earthfury, by the landing: for Turak Runetotem in Thunder Bluff|class=DRUID
level|12|note=Clarice Foster stands in the Pools of Vision, the cave under Spirit Rise: go down inside, the arrow cannot tell the floors apart.
accept|Until Death Do Us Part|qid=264|npc=Clarice Foster|map=Thunder Bluff|mapid=1456|x=28.1|y=25.5
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.6|y=20.7|era=1|class=PALADIN,PRIEST,MAGE
note|Get the flight path at Thunder Bluff|npc=Tal|map=Thunder Bluff|mapid=1456|x=46.5|y=49.7|note=Eylah Sunhorn wants tauren incense, made from four parts that Nida Winterhoof the herbalist, Nata Dawnstrider the enchanting supplier, Mahu the leatherworking supplier and Naal Mistrunner the cooking supplier sell.
accept|Traditions of the Bluff|qid=97485|npc=Eylah Sunhorn|map=Thunder Bluff|mapid=1456|x=38.4|y=55.7
note|Buy Bundle of Herbs from Nida Winterhoof|map=Thunder Bluff|mapid=1456|x=49.2|y=40|note=Bundle of Herbs, from Nida Winterhoof
note|Buy Bundle of Dried Cedar Twigs from Nata Dawnstrider|map=Thunder Bluff|mapid=1456|x=45.5|y=39|note=Bundle of Dried Cedar Twigs, from Nata Dawnstrider
note|Buy Sinew Thread from Mahu|map=Thunder Bluff|mapid=1456|x=43.7|y=44.2|note=Sinew Thread, from Mahu
note|Buy Ceremonial Flint and Tinder from Naal Mistrunner|map=Thunder Bluff|mapid=1456|x=50.7|y=51.9|note=Ceremonial Flint and Tinder, from Naal Mistrunner
complete|Traditions of the Bluff|qid=97485|note=Use Bundle of Herbs
turnin|Child of Nature|qid=94911|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=75|y=28.3|class=DRUID|note=Turak Runetotem trains druids on Elder Rise. He teaches you Teleport: Moonglade; Dendrite Starblaze's welcome waits for your Cat Form trip at about 21, in the Barrens guide.
accept|Moonglade|qid=94913|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=75|y=28.3|class=DRUID
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|class=DRUID
complete|Traditions of the Bluff|qid=97485|map=Thunder Bluff|mapid=1456|x=53.3|y=87.9|note=Use the Prepared Incense at the ceremonial mat and burner on the south-facing cliff of Hunter Rise. Use Prepared Incense: Spread the Prepared Incense off Hunter Rise
turnin|Traditions of the Bluff|qid=97485|npc=Eylah Sunhorn|map=Thunder Bluff|mapid=1456|x=38.3|y=56.3
train|Train at your class trainer|npc=Ansekhwa|map=Thunder Bluff|mapid=1456|x=40.5|y=62.5|class=WARRIOR|note=While you're here: learn Two-Handed Maces from Ansekhwa (10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Ansekhwa|map=Thunder Bluff|mapid=1456|x=40.5|y=62.5|class=HUNTER|note=While you're here: learn Staves from Ansekhwa (10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
fly|Orgrimmar|note=Tal, the wind rider master on the central mesa, flies you to Orgrimmar: Skyborne know that flight from the start. The Camp Taurajo and Crossroads flight paths come in the Barrens guide.
accept|Winds in the Desert|qid=834|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9|note=Leave Orgrimmar by the main gate and follow the road south: Rezlak camps beside it, below Drygulch Ravine. The stolen sacks lie along the road just east of him.
complete|Winds in the Desert|qid=834|map=Durotar|mapid=1411|x=49.1|y=22.6|note=Collect 5 Sack of Supplies from Stolen Supply Sack
turnin|Winds in the Desert|qid=834|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
accept|Securing the Lines|qid=835|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
complete|Securing the Lines|qid=835|map=Durotar|mapid=1411|x=51.4|y=20.9|era=1|note=Savages and Storm Witches nest in Drygulch Ravine, east of Rezlak. A Storm Witch drops the Dull Storm Orb, which starts A Simmering Storm. Kill 12 Dustwind Savage; Kill 8 Dustwind Storm Witch
accept|A Simmering Storm|qid=97281
turnin|Securing the Lines|qid=835|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9|note=Back to Rezlak by the road.
turnin|A Simmering Storm|qid=97281|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
goto|Orgrimmar's Valley of Strength|map=Orgrimmar|mapid=1454|x=55.6|y=72.3|radius=30|note=Back north up the road to Orgrimmar's main gate, a few hundred yards away. The next guide starts in Orgrimmar: Thrall takes Welcome to Azeroth, and the zeppelin leaves for Tirisfal Glades and Silverpine Forest.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_TAUREN_01_MULGORE|title=Mulgore|bracket=1-10|faction=Horde|levels=1-13|zone=Mulgore|confidence=external|source=polestar|races=Tauren|next=HP_HORDE_03_SILVERPINE_FOREST
accept|The Hunt Begins|qid=747|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.4|y=77.5|note=You start on the mesa of Camp Narache. Grull Hawkwind and the chief stand by the big tent in the middle.
accept|A Humble Task|qid=752|npc=Chief Hawkwind|map=Mulgore|mapid=1412|x=43.9|y=76.7|note=Chief Hawkwind, inside
turnin|A Humble Task|qid=752|npc=Greatmother Hawkwind|map=Mulgore|mapid=1412|x=48.7|y=80.9|note=Greatmother Hawkwind sits by the tent on the camp's eastern edge; the Water Pitcher stands next to her.
accept|A Humble Task|qid=753|npc=Greatmother Hawkwind|map=Mulgore|mapid=1412|x=48.7|y=80.9
complete|A Humble Task|qid=753|map=Mulgore|mapid=1412|x=48.8|y=81.1|note=Collect Water Pitcher
complete|The Hunt Begins|qid=747|map=Mulgore|mapid=1412|x=49.7|y=82.5|note=Plainstriders roam the mesa all around the camp: take their meat and feathers on the way back to Grull Hawkwind. Collect 7 Plainstrider Meat from Plainstrider; Collect 7 Plainstrider Feather from Plainstrider
turnin|The Hunt Begins|qid=747|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.5|y=77.4
accept|The Hunt Continues|qid=750|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.5|y=77.4
accept|Simple Note|qid=3091|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.5|y=77.4|note=Grull Hawkwind: Simple Note|class=WARRIOR
accept|Etched Note|qid=3092|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.5|y=77.4|note=Grull Hawkwind: Etched Note|class=HUNTER
accept|Rune-Inscribed Note|qid=3093|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.5|y=77.4|note=Grull Hawkwind: Rune-Inscribed Note|class=SHAMAN
accept|Verdant Note|qid=3094|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.5|y=77.4|note=Grull Hawkwind: Verdant Note|class=DRUID
turnin|Simple Note|qid=3091|npc=Harutt Thunderhorn|map=Mulgore|mapid=1412|x=43.7|y=76.8|note=Harutt Thunderhorn, the warrior trainer; inside|class=WARRIOR
turnin|Etched Note|qid=3092|npc=Lanka Farshot|map=Mulgore|mapid=1412|x=43.9|y=76.3|note=Lanka Farshot, the hunter trainer|class=HUNTER
turnin|Rune-Inscribed Note|qid=3093|npc=Meela Dawnstrider|map=Mulgore|mapid=1412|x=44.6|y=76.6|note=Meela Dawnstrider, the shaman trainer in camp|class=SHAMAN
turnin|Verdant Note|qid=3094|npc=Gart Mistrunner|map=Mulgore|mapid=1412|x=44.6|y=76.6|note=Gart Mistrunner, the druid trainer beside him|class=DRUID
train|Train at your class trainer|map=Mulgore|mapid=1412|x=44.6|y=76.6
turnin|A Humble Task|qid=753|npc=Chief Hawkwind|map=Mulgore|mapid=1412|x=43.9|y=76.7|note=Inside
accept|Rites of the Earthmother|qid=755|npc=Chief Hawkwind|map=Mulgore|mapid=1412|x=43.9|y=76.7
accept|A Task Unfinished|qid=1656|npc=Antur Fallow|map=Mulgore|mapid=1412|x=39.1|y=81.2|note=Antur Fallow stands at the west end of the camp, at the north-west corner of the hills where the Mountain Cougars prowl: take his quest, then hunt the cougars south through the hills towards the Seer's tent at their foot.
complete|The Hunt Continues|qid=750|map=Mulgore|mapid=1412|x=41.1|y=81.7|note=Collect 10 Mountain Cougar Pelt from Mountain Cougar
turnin|Rites of the Earthmother|qid=755|npc=Seer Graytongue|map=Mulgore|mapid=1412|x=42.5|y=90.1|note=The Seer's tent stands at the foot of the cougars' hills.
accept|Grace of An'she and Mu'sha|qid=95805|npc=Seer Graytongue|map=Mulgore|mapid=1412|x=42.5|y=90.1
accept|Rite of Strength|qid=757|npc=Seer Graytongue|map=Mulgore|mapid=1412|x=42.5|y=90.1
turnin|Grace of An'she and Mu'sha|qid=95805|npc=Ritual Fire|map=Mulgore|mapid=1412|x=56.5|y=88.7|note=The incense burns out in ten minutes: run straight east along the southern hills to the Ritual Fire.
turnin|The Hunt Continues|qid=750|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.5|y=77.4|note=Back north-west up to Camp Narache.
accept|The Battleboars|qid=780|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.5|y=77.4
accept|Break Sharptusk!|qid=3376|npc=Brave Windfeather|map=Mulgore|mapid=1412|x=44.5|y=77.3|note=Brave Windfeather, next to Grull Hawkwind; walks around Camp Narache: look inside the circle on the map
train|Train at your class trainer|map=Mulgore|mapid=1412|x=44.6|y=76.6
complete|The Battleboars|qid=780|map=Mulgore|mapid=1412|x=50.3|y=77.6|note=Battleboars graze north of the shrine; the Bristleback quilboar hold the ravine to the north-east. Chief Sharptusk Thornmantle stands at its eastern end, and the Dirt-stained Map lies on the ground in the camp. Collect 8 Battleboar Snout from Battleboar; Collect 8 Battleboar Flank from Battleboar
complete|Rite of Strength|qid=757|map=Mulgore|mapid=1412|x=55.8|y=78.6|note=Collect 12 Bristleback Belt from Bristleback Quilboar
complete|Break Sharptusk!|qid=3376|map=Mulgore|mapid=1412|x=61|y=78|note=Collect Chief Sharptusk Thornmantle's Head from Chief Sharptusk Thornmantle
note|Collect Dirt-stained Map: Below ground|map=Mulgore|mapid=1412|x=59.8|y=82.1
accept|Attack on Camp Narache|qid=781
note|Deathskip to Red Cloud Mesa|map=Mulgore|mapid=1412|x=42.6|y=78.1|era=1|note=Die to the mobs at 63.7,78.4 (Bristleback Battleboar): a death there sends you to this graveyard. Release your spirit and take the Spirit Healer's resurrection.
turnin|The Battleboars|qid=780|npc=Grull Hawkwind|map=Mulgore|mapid=1412|x=44.4|y=77.6|note=Back west to the camp.
turnin|Break Sharptusk!|qid=3376|npc=Brave Windfeather|map=Mulgore|mapid=1412|x=44.4|y=77.7|note=Brave Windfeather walks around Camp Narache: look inside the circle on the map
turnin|Attack on Camp Narache|qid=781|npc=Chief Hawkwind|map=Mulgore|mapid=1412|x=43.9|y=76.7
turnin|Rite of Strength|qid=757|npc=Chief Hawkwind|map=Mulgore|mapid=1412|x=43.9|y=76.7|note=Inside
accept|Rites of the Earthmother|qid=763|npc=Chief Hawkwind|map=Mulgore|mapid=1412|x=43.9|y=76.7
accept|The Adventurer|qid=96659|npc=Chief Hawkwind|map=Mulgore|mapid=1412|x=43.9|y=76.7
accept|Call of Earth|qid=1519|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|class=SHAMAN|note=Seer Ravenfeather stands in Camp Narache. Call of Earth needs level 4, which you reach with the turn-ins here.
complete|Call of Earth|qid=1519|map=Mulgore|mapid=1412|x=56.6|y=78.3|note=Back east to Brambleblade Ravine: the Bristleback Shamans stand among the quilboar there. Collect 2 Ritual Salve from Bristleback Shaman|class=SHAMAN
turnin|Call of Earth|qid=1519|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|class=SHAMAN|note=Only the Earth Sapta shows the Minor Manifestation of Earth, on the mesa east of the camp.
accept|Call of Earth|qid=1520|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|class=SHAMAN
note|Use Earth Sapta|map=Mulgore|mapid=1412|x=51.9|y=80.3|class=SHAMAN
turnin|Call of Earth|qid=1520|npc=Minor Manifestation of Earth|map=Mulgore|mapid=1412|x=51.9|y=80.3|class=SHAMAN
accept|Call of Earth|qid=1521|npc=Minor Manifestation of Earth|map=Mulgore|mapid=1412|x=51.9|y=80.3|class=SHAMAN
turnin|Call of Earth|qid=1521|npc=Seer Ravenfeather|map=Mulgore|mapid=1412|x=44.3|y=76.8|note=Seer Ravenfeather: Stoneskin Totem and your Earth Totem|class=SHAMAN
turnin|The Adventurer|qid=96659|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Kaga Wildhoof waits on the road just south of Bloodhoof Village, north out of Red Cloud Mesa, and sitting by her campfire gives Boosted Rest. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the Thunder Bluff stop, or in the western Barrens for engineering.
accept|The Great Outdoors|qid=96605|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3
complete|The Great Outdoors|qid=96605|map=Mulgore|mapid=1412|x=46.2|y=67.3|note=Sit near the campfire (Optional); Gain the Boosted Rest buff: /sit by Kaga's campfire until you get Boosted Rest
turnin|The Great Outdoors|qid=96605|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3
accept|Camping 101: Cooking|qid=96661|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3
accept|Camping 101: Skinning|qid=97936|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Yonn Deepcut takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Yonn Deepcut
accept|Camping 101: Leatherworking|qid=97934|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Chaw Stronghide takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Chaw Stronghide
accept|Camping 101: First Aid|qid=97931|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Vira Younghoof takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Vira Younghoof
accept|Camping 101: Fishing|qid=97932|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Uthan Stillwater takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Uthan Stillwater
accept|Camping 101: Herbalism|qid=97933|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Komin Winterhoof takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Komin Winterhoof
accept|Camping 101: Mining|qid=97935|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Brek Stonehoof takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Brek Stonehoof
accept|Camping 101: Alchemy|qid=97927|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Kray takes it once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Kray
accept|Camping 101: Blacksmithing|qid=97928|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Thrag Stonehoof takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Thrag Stonehoof
accept|Camping 101: Enchanting|qid=97929|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Mot Dawnstrider takes it once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Mot Dawnstrider
accept|Camping 101: Tailoring|qid=97937|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Vhan takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Vhan
accept|Camping 101: Engineering|qid=97930|npc=Kaga Wildhoof|map=Mulgore|mapid=1412|x=46.1|y=67.3|note=Twizwick Sprocketgrind takes it once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile. Kaga Wildhoof: for Twizwick Sprocketgrind, in the western Barrens
accept|Dangers of the Windfury|qid=743|npc=Ruul Eagletalon|map=Mulgore|mapid=1412|x=46.5|y=64.9|note=Krang Stonehoof's quest: beat three Novice Warriors (or players in duels) next to him.
home|Bloodhoof Village|npc=Innkeeper Kauth|map=Mulgore|mapid=1412|x=45.9|y=64.2
turnin|A Task Unfinished|qid=1656|npc=Innkeeper Kauth|map=Mulgore|mapid=1412|x=45.9|y=64.2
accept|Longwalker Malah|qid=99079|npc=Brave Wildrunner|map=Mulgore|mapid=1412|x=45.6|y=63.4|note=Brave Wildrunner walks around Bloodhoof Village: look inside the circle on the map
accept|Poison Water|qid=748|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
accept|Sparring Match|qid=99108|npc=Krang Stonehoof|map=Mulgore|mapid=1412|x=48.2|y=63.8
complete|Sparring Match|qid=99108|map=Mulgore|mapid=1412|x=48.4|y=63.6|note=Kill 3 Novice Warrior
turnin|Sparring Match|qid=99108|npc=Krang Stonehoof|map=Mulgore|mapid=1412|x=48.2|y=63.8
accept|Swoop Hunting|qid=761|npc=Harken Windtotem|map=Mulgore|mapid=1412|x=47.6|y=62.7
accept|Sharing the Land|qid=745|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
turnin|Rites of the Earthmother|qid=763|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
accept|Rite of Vision|qid=767|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
turnin|Rite of Vision|qid=767|npc=Zarlman Two-Moons|map=Mulgore|mapid=1412|x=46.8|y=61.3
accept|Rite of Vision|qid=771|npc=Zarlman Two-Moons|map=Mulgore|mapid=1412|x=46.8|y=61.3
accept|Chakuyak|qid=96130|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6
accept|Mazzranache|qid=766|npc=Maur Raincaller|map=Mulgore|mapid=1412|x=46.2|y=60.8
train|Train at your class trainer|npc=Pyall Silentstride|map=Mulgore|mapid=1412|x=44.9|y=61.6|note=Pyall Silentstride: Camping 101 asks you to learn it
complete|Camping 101: Cooking|qid=96661|map=Mulgore|mapid=1412|x=44.9|y=61.6|note=Pyall Silentstride
turnin|Camping 101: Cooking|qid=96661|npc=Pyall Silentstride|map=Mulgore|mapid=1412|x=44.9|y=61.6
accept|Dwarven Digging|qid=746|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
complete|Camping 101: Skinning|qid=97936|map=Mulgore|mapid=1412|x=45|y=61.4|note=Raise your skinning skill to 20
turnin|Camping 101: Skinning|qid=97936|npc=Yonn Deepcut|map=Mulgore|mapid=1412|x=45|y=61.5|note=Yonn Deepcut, beside Pyall Silentstride: Camping 101: Skinning
complete|Camping 101: Leatherworking|qid=97934|map=Mulgore|mapid=1412|x=44.9|y=61.5|note=Raise your leatherworking skill to 20
turnin|Camping 101: Leatherworking|qid=97934|npc=Chaw Stronghide|map=Mulgore|mapid=1412|x=44.9|y=61.5|note=Chaw Stronghide, beside Pyall Silentstride: Camping 101: Leatherworking
complete|Camping 101: First Aid|qid=97931|map=Mulgore|mapid=1412|x=46.1|y=64|note=Raise your first aid skill to 20
turnin|Camping 101: First Aid|qid=97931|npc=Vira Younghoof|map=Mulgore|mapid=1412|x=46|y=63.9|note=Vira Younghoof: Camping 101: First Aid
complete|Camping 101: Fishing|qid=97932|map=Mulgore|mapid=1412|x=44.2|y=63.8|note=Raise your fishing skill to 20
turnin|Camping 101: Fishing|qid=97932|npc=Uthan Stillwater|map=Mulgore|mapid=1412|x=44.1|y=63.8|note=Uthan Stillwater: Camping 101: Fishing
complete|Poison Water|qid=748|map=Mulgore|mapid=1412|x=41.6|y=63.7|note=Prairie Wolves, Wiry Swoops and Adult Plainstriders roam the plains around the village; the plains just south of it, toward the well, hold them without the Elder Plainstriders (8-9) and Prairie Wolf Alphas (9-10) that roam farther out. Collect 6 Prairie Wolf Paw from Prairie Wolf; Collect 4 Plainstrider Talon
complete|Swoop Hunting|qid=761|map=Mulgore|mapid=1412|x=41.1|y=62.2|note=Collect 8 Trophy Swoop Quill from Wiry Swoop
complete|Mazzranache|qid=766|map=Mulgore|mapid=1412|x=41.1|y=62.2|note=Collect Swoop Gizzard from Wiry Swoop; Collect Plainstrider Scale; Collect Prairie Wolf Heart from Chakuyak
complete|Rite of Vision|qid=771|map=Mulgore|mapid=1412|x=50.2|y=66.4|era=1|note=Collect 2 Ambercorn; Collect 2 Well Stone: Well Stone, 170 yd east
train|Train at your class trainer|map=Mulgore|mapid=1412|x=48.2|y=63.8
turnin|Poison Water|qid=748|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
accept|Winterhoof Cleansing|qid=754|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
turnin|Swoop Hunting|qid=761|npc=Harken Windtotem|map=Mulgore|mapid=1412|x=47.6|y=62.7
turnin|Rite of Vision|qid=771|npc=Zarlman Two-Moons|map=Mulgore|mapid=1412|x=46.8|y=61.3
accept|Rite of Vision|qid=772|npc=Zarlman Two-Moons|map=Mulgore|mapid=1412|x=46.8|y=61.3
complete|Winterhoof Cleansing|qid=754|map=Mulgore|mapid=1412|x=53.7|y=66.2|era=1|note=The well lies south-east of the village. Morin Cloudstalker camps beside it, and Longwalker Malah stands on the Rolling Plains a little east. Use Winterhoof Cleansing Totem
accept|The Ravaged Caravan|qid=749|npc=Morin Cloudstalker|map=Mulgore|mapid=1412|x=54.8|y=64.3|note=Morin Cloudstalker walks around here: look inside the circle on the map
turnin|Longwalker Malah|qid=99079|npc=Malah Longwind|map=Mulgore|mapid=1412|x=57.5|y=63.2|note=Longwalker Malah
accept|Grim Tidings|qid=99081|npc=Malah Longwind|map=Mulgore|mapid=1412|x=57.5|y=63.2
turnin|Winterhoof Cleansing|qid=754|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
accept|Thunderhorn Totem|qid=756|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
turnin|Grim Tidings|qid=99081|npc=Brave Wildrunner|map=Mulgore|mapid=1412|x=46.9|y=63.8|note=Brave Wildrunner walks around Bloodhoof Village: look inside the circle on the map
accept|Our Ancient Enemy|qid=99101|npc=Brave Wildrunner|map=Mulgore|mapid=1412|x=46.9|y=63.8
turnin|Our Ancient Enemy|qid=99101|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
accept|Drive Them Out|qid=99080|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
complete|Thunderhorn Totem|qid=756|map=Mulgore|mapid=1412|x=44.6|y=54.1|note=Chakuyak, a lone wolf, prowls the plains west of the village. Prairie Stalkers and Flatland Cougars roam the plains north and west of it. Careful: Ghost Howl (12, a rare white wolf) roams the plains too: leave it be. Collect 6 Stalker Claws from Prairie Stalker; Collect 6 Cougar Claws from Flatland Cougar
complete|Mazzranache|qid=766|map=Mulgore|mapid=1412|x=44.7|y=52.7|note=Collect Flatland Cougar Femur from Flatland Cougar
complete|Chakuyak|qid=96130|map=Mulgore|mapid=1412|x=39.5|y=66.2|note=Collect Chakuyak's Pelt from Chakuyak
turnin|Thunderhorn Totem|qid=756|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6|note=Ahab Wheathoof stands at the north edge of the village. Kyle wants Tender Strider Meat from plainstriders.
accept|Thunderhorn Cleansing|qid=758|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
turnin|Mazzranache|qid=766|npc=Maur Raincaller|map=Mulgore|mapid=1412|x=46.2|y=60.8
turnin|Chakuyak|qid=96130|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6
accept|Kyle's Gone Missing!|qid=99411|npc=Ahab Wheathoof|map=Mulgore|mapid=1412|x=47.2|y=57.7
complete|Thunderhorn Cleansing|qid=758|map=Mulgore|mapid=1412|x=44.6|y=45.4|era=1|note=The well lies north of the village. Adult Plainstriders graze around it: they drop the Tender Strider Meat for Kyle. Use Thunderhorn Cleansing Totem
note|Collect Tender Strider Meat from Adult Plainstrider|map=Mulgore|mapid=1412|x=44.5|y=47.2
complete|Kyle's Gone Missing!|qid=99411|map=Mulgore|mapid=1412|x=47.8|y=63.1|era=1|note=Use Tender Strider Meat: Kyle the Frenzied runs around the village: give him the Tender Strider Meat
turnin|Kyle's Gone Missing!|qid=99411|npc=Ahab Wheathoof|map=Mulgore|mapid=1412|x=47.2|y=57.7|note=Ahab Wheathoof, at the north end of the village
turnin|Thunderhorn Cleansing|qid=758|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
accept|Wildmane Totem|qid=759|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
turnin|The Ravaged Caravan|qid=749|npc=Sealed Supply Crate|map=Mulgore|mapid=1412|x=51.8|y=53.4|note=The wrecked caravan lies north-east of the village, east of the road to Thunder Bluff.
accept|The Ravaged Caravan|qid=751|npc=Sealed Supply Crate|map=Mulgore|mapid=1412|x=51.8|y=53.4|why=Starts at an object: Sealed Supply Crate
turnin|The Ravaged Caravan|qid=751|npc=Morin Cloudstalker|map=Mulgore|mapid=1412|x=50.3|y=62.9|note=South to the Winterhoof Water Well, south-east of the village. Morin Cloudstalker walks around here: look inside the circle on the map
accept|The Venture Co.|qid=764|npc=Morin Cloudstalker|map=Mulgore|mapid=1412|x=50.3|y=62.9
complete|The Venture Co.|qid=764|map=Mulgore|mapid=1412|x=56.7|y=53.2|note=The goblins work the hills north-east of the well, around the mine's mouth: the Workers and Supervisors outside are all The Venture Co. needs. Prairie Wolf Alphas roam among the wolves on the plains on the way. Careful: stay out of the mine itself, where the goblins stand close together and Supervisor Fizsprocket is level 12. Kill 14 Venture Co. Worker; Kill 6 Venture Co. Supervisor
complete|Wildmane Totem|qid=759|map=Mulgore|mapid=1412|x=58.8|y=60.1|note=Collect 8 Prairie Alpha Tooth from Prairie Wolf Alpha
complete|Drive Them Out|qid=99080|map=Mulgore|mapid=1412|x=62.8|y=60.8|note=South-east to the Galak camp on the plains east of the well; Herak leads them. Careful: Herak the Pillager is level 11: clear the centaurs around him first and fight him alone. Kill 6 Galak Centaur; Kill 4 Galak Outrunner; Collect Herak's Head from Herak the Pillager
turnin|The Venture Co.|qid=764|npc=Morin Cloudstalker|map=Mulgore|mapid=1412|x=54.8|y=64.3|note=Back west to the Winterhoof Water Well. Morin Cloudstalker walks around here: look inside the circle on the map
turnin|Wildmane Totem|qid=759|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
accept|Wildmane Cleansing|qid=760|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
turnin|Drive Them Out|qid=99080|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
accept|The High Chieftain|qid=99082|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4|note=Baine Bloodhoof, for Cairne Bloodhoof in Thunder Bluff
complete|Wildmane Cleansing|qid=760|map=Mulgore|mapid=1412|x=42.8|y=14.2|era=1|note=Cross north-west past Thunder Bluff to the Wildmane Water Well in the far north of Mulgore. Use Wildmane Cleansing Totem
turnin|Rite of Vision|qid=772|npc=Seer Wiserunner|map=Mulgore|mapid=1412|x=34.3|y=43.2|note=Seer Wiserunner stands at the edge of the Bael'dun Digsite, south of the well. Below ground
accept|Rite of Wisdom|qid=773|npc=Seer Wiserunner|map=Mulgore|mapid=1412|x=34.3|y=43.2
complete|Dangers of the Windfury|qid=743|map=Mulgore|mapid=1412|x=33.5|y=46.8|note=The Windfury harpies hold Windfury Ridge, north and west of the well. Collect 8 Windfury Talon from Windfury Wind Witch
note|Collect 5 Prospector's Pick from Bael'dun Digger|map=Mulgore|mapid=1412|x=33.7|y=52.7|note=The dwarves of the Bael'dun Digsite carry the Prospector's Picks.
complete|Dwarven Digging|qid=746|map=Mulgore|mapid=1412|x=33.1|y=54.8|era=1|note=Use Prospector's Pick; Collect 5 Broken Tools from Forge: Broken Tools, at the digsite forge
complete|Sharing the Land|qid=745|map=Mulgore|mapid=1412|x=33.8|y=63.1|note=The Palemane gnolls hold Palemane Rock, south of the digsite and west of Bloodhoof. Perith Stormhoof is held in their camp: lead him out. Kill 10 Palemane Tanner; Kill 8 Palemane Skinner: Palemane Skinner walks around Bristleback Retreat: look inside the circle on the map; Kill 5 Palemane Poacher: Palemane Poacher, below ground
accept|The Longwalkers|qid=98430|npc=Perith Stormhoof|map=Mulgore|mapid=1412|x=33.1|y=65.8
complete|The Longwalkers|qid=98430|note=Escort Perith Stormhoof out of Palemane Rock
accept|The Hunter's Way|qid=861|npc=Skorn Whitecloud|map=Mulgore|mapid=1412|x=46|y=63.4
train|Train at your class trainer|map=Mulgore|mapid=1412|x=47.4|y=62.9
turnin|Dangers of the Windfury|qid=743|npc=Ruul Eagletalon|map=Mulgore|mapid=1412|x=46.5|y=64.9
turnin|Dwarven Digging|qid=746|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
turnin|Sharing the Land|qid=745|npc=Baine Bloodhoof|map=Mulgore|mapid=1412|x=46.6|y=63.4
turnin|Wildmane Cleansing|qid=760|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6
accept|Thunderhorn's Report|qid=98435|npc=Mull Thunderhorn|map=Mulgore|mapid=1412|x=47.4|y=63.6|note=Mull Thunderhorn, for Hamuul in Thunder Bluff
accept|Taming the Beast|qid=6061|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|class=HUNTER|note=Yaw Sharpmane stands at the north end of Bloodhoof Village. Tame with the Taming Rod: an Adult Plainstrider on the plains, a Prairie Stalker north of the village, a Swoop to the north-west.
complete|Taming the Beast|qid=6061|map=Mulgore|mapid=1412|x=42.9|y=59.1|note=Kill Adult Plainstrider: Tame it with the Taming Rod|class=HUNTER
turnin|Taming the Beast|qid=6061|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|class=HUNTER
accept|Taming the Beast|qid=6087|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|class=HUNTER
complete|Taming the Beast|qid=6087|map=Mulgore|mapid=1412|x=44.6|y=54.1|note=Kill Prairie Stalker: Tame it with the Taming Rod|class=HUNTER
turnin|Taming the Beast|qid=6087|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|class=HUNTER
accept|Taming the Beast|qid=6088|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|class=HUNTER
complete|Taming the Beast|qid=6088|map=Mulgore|mapid=1412|x=45.5|y=54.6|note=Kill Swoop: Tame it with the Taming Rod|class=HUNTER
turnin|Taming the Beast|qid=6088|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|note=Tame Beast|class=HUNTER
accept|Training the Beast|qid=6089|npc=Yaw Sharpmane|map=Mulgore|mapid=1412|x=46.8|y=59.6|class=HUNTER
accept|A Sacred Burial|qid=833|npc=Lorekeeper Raintotem|map=Mulgore|mapid=1412|x=56.9|y=34.6|note=Head north to Red Rocks, east of Thunder Bluff. Lorekeeper Raintotem stands at the foot of the rocks; the Bristleback Interlopers dig at the burial ground and the Ancestral Spirit waits on top.
turnin|Rite of Wisdom|qid=773|npc=Ancestral Spirit|map=Mulgore|mapid=1412|x=58.2|y=30.6
accept|Journey into Thunder Bluff|qid=775|npc=Ancestral Spirit|map=Mulgore|mapid=1412|x=58.2|y=30.6
complete|A Sacred Burial|qid=833|map=Mulgore|mapid=1412|x=58.2|y=30.3|note=Kill 8 Bristleback Interloper
complete|The Hunter's Way|qid=861|map=Mulgore|mapid=1412|x=59|y=32.8|note=Collect 4 Flatland Prowler Claw from Flatland Prowler: Flatland Prowler Claw: Flatland Prowlers roam the plains around Red Rocks
turnin|A Sacred Burial|qid=833|npc=Lorekeeper Raintotem|map=Mulgore|mapid=1412|x=56.9|y=34.6
goto|Cairne Bloodhoof's tent|map=Thunder Bluff|mapid=1456|x=60.3|y=51.7|era=1|radius=30
turnin|Journey into Thunder Bluff|qid=775|npc=Cairne Bloodhoof|map=Thunder Bluff|mapid=1456|x=60.2|y=51.7|note=Ride a lift up to the mesas. Tal keeps the wind riders on the central rise; Cairne Bloodhoof stands in the great tent there.
turnin|The High Chieftain|qid=99082|npc=Cairne Bloodhoof|map=Thunder Bluff|mapid=1456|x=60.2|y=51.7
turnin|The Longwalkers|qid=98430|npc=Cairne Bloodhoof|map=Thunder Bluff|mapid=1456|x=60.2|y=51.7
accept|Traditions of the Bluff|qid=97485|npc=Eylah Sunhorn|map=Thunder Bluff|mapid=1456|x=38.5|y=56|note=Eylah Sunhorn wants tauren incense, made from four parts that Nida Winterhoof the herbalist, Nata Dawnstrider the enchanting supplier, Mahu the leatherworking supplier and Naal Mistrunner the cooking supplier sell.
accept|Preparation for Ceremony|qid=744|npc=Eyahn Eagletalon|map=Thunder Bluff|mapid=1456|x=37.8|y=58.6|note=Eyahn Eagletalon, beside Eylah Sunhorn
note|Buy Bundle of Herbs from Nida Winterhoof|map=Thunder Bluff|mapid=1456|x=49.2|y=40|note=Bundle of Herbs, from Nida Winterhoof
note|Buy Bundle of Dried Cedar Twigs from Nata Dawnstrider|map=Thunder Bluff|mapid=1456|x=45.5|y=39|note=Bundle of Dried Cedar Twigs, from Nata Dawnstrider
note|Buy Sinew Thread from Mahu|map=Thunder Bluff|mapid=1456|x=43.7|y=44.2|note=Sinew Thread, from Mahu
note|Buy Ceremonial Flint and Tinder from Naal Mistrunner|map=Thunder Bluff|mapid=1456|x=50.7|y=51.9|note=Ceremonial Flint and Tinder, from Naal Mistrunner
complete|Traditions of the Bluff|qid=97485|note=Use Bundle of Herbs
home|Thunder Bluff|npc=Innkeeper Pala|map=Thunder Bluff|mapid=1456|x=45.8|y=63.9|note=Innkeeper Pala, at the south end of the central rise: the hearth from Moonglade brings you back here|class=DRUID
accept|Heeding the Call|qid=5926|npc=Innkeeper Pala|map=Thunder Bluff|mapid=1456|x=45.8|y=63.9|note=Innkeeper Pala: Heeding the Call, for Turak Runetotem on Elder Rise|class=DRUID
note|Get the flight path at Thunder Bluff|npc=Tal|map=Thunder Bluff|mapid=1456|x=46.7|y=50.6
complete|Camping 101: Herbalism|qid=97933|map=Mulgore|mapid=1412|x=40|y=25.1|era=1|note=Raise your herbalism skill to 20
turnin|Camping 101: Herbalism|qid=97933|npc=Komin Winterhoof|map=Thunder Bluff|mapid=1456|x=49.9|y=39.9|note=Komin Winterhoof: Camping 101: Herbalism
complete|Camping 101: Mining|qid=97935|map=Mulgore|mapid=1412|x=36.8|y=28.6|era=1|note=Raise your mining skill to 20
turnin|Camping 101: Mining|qid=97935|npc=Brek Stonehoof|map=Thunder Bluff|mapid=1456|x=34.6|y=57.5|note=Brek Stonehoof: Camping 101: Mining
complete|Camping 101: Alchemy|qid=97927|map=Mulgore|mapid=1412|x=39.3|y=23.8|era=1|note=Raise your alchemy skill to 20
turnin|Camping 101: Alchemy|qid=97927|npc=Kray|map=Thunder Bluff|mapid=1456|x=46.9|y=34.2|note=Kray: Camping 101: Alchemy
complete|Camping 101: Blacksmithing|qid=97928|map=Mulgore|mapid=1412|x=37.8|y=28.4|era=1|note=Raise your blacksmithing skill to 20
turnin|Camping 101: Blacksmithing|qid=97928|npc=Thrag Stonehoof|map=Thunder Bluff|mapid=1456|x=39.4|y=56.3|note=Thrag Stonehoof: Camping 101: Blacksmithing
complete|Camping 101: Enchanting|qid=97929|map=Mulgore|mapid=1412|x=38.9|y=24.7|era=1|note=Raise your enchanting skill to 20
turnin|Camping 101: Enchanting|qid=97929|npc=Mot Dawnstrider|map=Thunder Bluff|mapid=1456|x=44.8|y=38.7|note=Mot Dawnstrider: Camping 101: Enchanting
complete|Camping 101: Tailoring|qid=97937|map=Mulgore|mapid=1412|x=38.8|y=25.9|era=1|note=Raise your tailoring skill to 20
turnin|Camping 101: Tailoring|qid=97937|npc=Vhan|map=Thunder Bluff|mapid=1456|x=43.9|y=44.5|note=Vhan: Camping 101: Tailoring
complete|Traditions of the Bluff|qid=97485|map=Thunder Bluff|mapid=1456|x=53.3|y=87.9|era=1|note=Use the Prepared Incense at the ceremonial mat and burner on the south-facing cliff of Hunter Rise. Use Prepared Incense: Spread the Prepared Incense off Hunter Rise
turnin|The Hunter's Way|qid=861|npc=Melor Stonehoof|map=Thunder Bluff|mapid=1456|x=61|y=80.9
accept|Sergra Darkthorn|qid=860|npc=Melor Stonehoof|map=Thunder Bluff|mapid=1456|x=61|y=80.9|note=Melor Stonehoof: for Sergra Darkthorn at the Crossroads
accept|Veteran Uzzek|qid=1505|npc=Torm Ragetotem|map=Thunder Bluff|mapid=1456|x=57.6|y=87.1|class=WARRIOR
turnin|Training the Beast|qid=6089|npc=Holt Thunderhorn|map=Thunder Bluff|mapid=1456|x=57.3|y=89|note=Holt Thunderhorn, beside Torm Ragetotem|class=HUNTER
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=57.1|y=89.1|class=WARRIOR,HUNTER
turnin|Traditions of the Bluff|qid=97485|npc=Eylah Sunhorn|map=Thunder Bluff|mapid=1456|x=38.5|y=56
train|Train at your class trainer|npc=Ansekhwa|map=Thunder Bluff|mapid=1456|x=40.7|y=62.2|class=WARRIOR|note=While you're here: learn Two-Handed Maces from Ansekhwa (10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Ansekhwa|map=Thunder Bluff|mapid=1456|x=40.7|y=62.2|class=HUNTER|note=While you're here: learn Staves from Ansekhwa (10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=22.9|y=20.5|class=SHAMAN
train|Train at your class trainer|map=Durotar|mapid=1411|x=41.2|y=68|note=Rwag in Durotar; Mulgore has no rogue trainer|class=ROGUE
train|Train at your class trainer|map=Durotar|mapid=1411|x=40.6|y=68.4|note=Nartok in Durotar; Mulgore has no warlock trainer|class=WARLOCK
complete|Preparation for Ceremony|qid=744|map=Mulgore|mapid=1412|x=32.5|y=30.4|note=Collect 6 Azure Feather from Windfury Sorceress; Collect 6 Bronze Feather from Windfury Matriarch
level|12|note=Clarice Foster stands in the Pools of Vision, the cave under Spirit Rise: go down inside, the arrow cannot tell the floors apart.
accept|Until Death Do Us Part|qid=264|npc=Clarice Foster|map=Thunder Bluff|mapid=1456|x=28.1|y=25.5
accept|Call of Fire|qid=1523|npc=Xanis Flameweaver|map=Thunder Bluff|mapid=1456|x=25.3|y=21.2|note=Xanis Flameweaver, a few steps from Clarice Foster on Spirit Rise|class=SHAMAN
turnin|Preparation for Ceremony|qid=744|npc=Eyahn Eagletalon|map=Thunder Bluff|mapid=1456|x=37.8|y=58.6
turnin|Thunderhorn's Report|qid=98435|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.1|y=29
accept|The Barrens Oases|qid=886|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.1|y=29|note=Arch Druid Hamuul Runetotem: for Tonga Runetotem at the Crossroads
turnin|Heeding the Call|qid=5926|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.9|y=27.4|class=DRUID|note=Turak Runetotem trains druids in the Cenarion Circle's tent on Elder Rise.
accept|Moonglade|qid=5922|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.9|y=27.4|class=DRUID
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|class=DRUID
turnin|Moonglade|qid=5922|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|class=DRUID|note=Cast Teleport: Moonglade. Dendrite Starblaze is in Nighthaven; the Great Bear Spirit sits in the north-western woods. Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|Great Bear Spirit|qid=5930|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|class=DRUID
complete|Great Bear Spirit|qid=5930|map=Moonglade|mapid=1450|x=39.1|y=27.5|era=1|note=Seek out the Great Bear Spirit and learn what it has to share with you about the nature of the bear.|class=DRUID
turnin|Great Bear Spirit|qid=5930|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|class=DRUID
accept|Back to Thunder Bluff|qid=5932|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|class=DRUID
turnin|Back to Thunder Bluff|qid=5932|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|class=DRUID|note=Cross to Elder Rise.
accept|Body and Heart|qid=6002|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|class=DRUID
note|Use Cenarion Lunardust|map=Mulgore|mapid=1412|x=71.7|y=65|era=1|class=DRUID|note=The stone stands in the pass out of Mulgore, on your way east. Use the Cenarion Lunardust there and defeat Lunaclaw.
complete|Body and Heart|qid=6002|note=Lunaclaw Spirit|class=DRUID
goto|Into Mulgore|map=Mulgore|mapid=1412|x=42.3|y=21.7|era=1|radius=30|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=From Elder Rise, take Thunder Bluff's north lift down: at its foot the way runs east along the ledge, then south-east across Mulgore to the Barrens.
goto|Into Barrens|map=Barrens|mapid=1413|x=41.9|y=58.6|era=1|radius=30
accept|Journey to the Crossroads|qid=854|npc=Kirge Sternhorn|map=Barrens|mapid=1413|x=44.9|y=58.7|note=Kirge Sternhorn stands at Camp Taurajo, where the road from Mulgore meets the Gold Road north to the Crossroads. Kirge Sternhorn: for Thork at the Crossroads
note|Get the flight path at Camp Taurajo|npc=Omusa Thunderhorn|map=Barrens|mapid=1413|x=44.4|y=59.1
complete|Camping 101: Engineering|qid=97930|map=Mulgore|mapid=1412|x=58.6|y=39.4|note=Raise your engineering skill to 20
turnin|Camping 101: Engineering|qid=97930|npc=Twizwick Sprocketgrind|map=Mulgore|mapid=1412|x=58.6|y=39.4|note=Twizwick Sprocketgrind: Camping 101: Engineering
goto|The Crossroads|map=Barrens|mapid=1413|x=52.2|y=31|era=1|radius=30
turnin|The Barrens Oases|qid=886|npc=Tonga Runetotem|map=Barrens|mapid=1413|x=52.2|y=31.9|note=Leave Mulgore by the south-eastern pass and follow the road to the Crossroads. Tonga Runetotem stands at the south gate, Sergra Darkthorn by the inn, Devrak on the tower platform. The Crossroads' own quests come after Silverpine Forest, in the Barrens guide.
turnin|Sergra Darkthorn|qid=860|npc=Sergra Darkthorn|map=Barrens|mapid=1413|x=52.2|y=31
turnin|Journey to the Crossroads|qid=854|npc=Thork|map=Barrens|mapid=1413|x=51.5|y=30.8|note=Thork, by the wind rider tower
note|Get the flight path at Crossroads|npc=Devrak|map=Barrens|mapid=1413|x=51.5|y=30.3
accept|A Bundle of Hides|qid=6361|npc=Jahan Hawkwing|map=Barrens|mapid=1413|x=51.2|y=29.1|class=DRUID|note=Jahan Hawkwing sells armor on the north side of the Crossroads. His bundle goes to Devrak, who sends it with you on the flight to Thunder Bluff you take for Turak Runetotem anyway.
turnin|A Bundle of Hides|qid=6361|npc=Devrak|map=Barrens|mapid=1413|x=51.5|y=30.3|note=Devrak, the wind rider master|class=DRUID
accept|Ride to Thunder Bluff|qid=6362|npc=Devrak|map=Barrens|mapid=1413|x=51.5|y=30.3|class=DRUID
fly|Thunder Bluff|class=DRUID
turnin|Ride to Thunder Bluff|qid=6362|npc=Ahanu|map=Thunder Bluff|mapid=1456|x=45.6|y=55.8|note=Ahanu, by the wind riders on the central rise|class=DRUID
accept|Tal the Wind Rider Master|qid=6363|npc=Ahanu|map=Thunder Bluff|mapid=1456|x=45.7|y=55.8|class=DRUID
turnin|Tal the Wind Rider Master|qid=6363|npc=Tal|map=Thunder Bluff|mapid=1456|x=46.7|y=50.6|class=DRUID
accept|Return to Jahan|qid=6364|npc=Tal|map=Thunder Bluff|mapid=1456|x=46.7|y=50.6|class=DRUID
turnin|Body and Heart|qid=6002|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=75|y=28.3|note=Turak Runetotem, Elder Rise|class=DRUID
fly|Crossroads|class=DRUID
turnin|Return to Jahan|qid=6364|npc=Jahan Hawkwing|map=Barrens|mapid=1413|x=51.2|y=29.1|class=DRUID
turnin|Call of Fire|qid=1522|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=2983|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=2984|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=1523|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN|note=Kranal Fiss stands alone on the ridge above the Razormane camp, north-east of the Crossroads on the road to Far Watch Post.
accept|Call of Fire|qid=1524|npc=Kranal Fiss|map=Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Veteran Uzzek|qid=1505|npc=Uzzek|map=Barrens|mapid=1413|x=61.4|y=21.1|class=WARRIOR|note=Far Watch Post sits above the Southfury River bridge on the road to Orgrimmar: Uzzek stands beside Kargal Battlescar.
accept|Path of Defense|qid=1498|npc=Uzzek|map=Barrens|mapid=1413|x=61.4|y=21.1|class=WARRIOR
turnin|Call of Fire|qid=1524|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|class=SHAMAN|note=Over the bridge below Far Watch Post and south along the Durotar bank of the river to where a narrow trail climbs the mountain: Telf Joolam keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail.
accept|Call of Fire|qid=1525|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|class=SHAMAN
complete|Path of Defense|qid=1498|map=Durotar|mapid=1411|x=39.1|y=31.3|era=1|note=Thunder Lizards and Lightning Hides graze on Thunder Ridge, beside the road north to Orgrimmar; any of them can drop a Singed Scale. Uzzek takes them when the next guide passes Far Watch Post. Careful: Halikor, a level 12 elite, roams Thunder Ridge among the lizards: watch for him before you pull. Collect 5 Singed Scale from Lightning Hide|class=WARRIOR
accept|Winds in the Desert|qid=834|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9|note=Rezlak camps beside the road north to Orgrimmar, below Drygulch Ravine. The stolen sacks lie along the road just east of him.
complete|Winds in the Desert|qid=834|map=Durotar|mapid=1411|x=49.1|y=22.6|era=1|note=Collect 5 Sack of Supplies from Stolen Supply Sack
turnin|Winds in the Desert|qid=834|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
accept|Securing the Lines|qid=835|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
complete|Securing the Lines|qid=835|map=Durotar|mapid=1411|x=51.4|y=20.9|era=1|note=Savages and Storm Witches nest in Drygulch Ravine, east of Rezlak. A Storm Witch drops the Dull Storm Orb, which starts A Simmering Storm. Shamans: the Burning Blade Cultists by Dustwind Cave, at the ravine's south end, drop the Reagent Pouch. The Fire Tar comes from the Razormane on the next guide's first visit to their camp. Kill 12 Dustwind Savage; Kill 8 Dustwind Storm Witch
accept|A Simmering Storm|qid=97281
complete|Call of Fire|qid=1525|map=Durotar|mapid=1411|x=52.2|y=24.5|era=1|note=Collect Reagent Pouch from Burning Blade Cultist|class=SHAMAN
turnin|Securing the Lines|qid=835|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9|note=Back to Rezlak by the road.
turnin|A Simmering Storm|qid=97281|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
goto|Orgrimmar's Valley of Strength|map=Orgrimmar|mapid=1454|x=55.6|y=72.3|era=1|radius=30|note=From Rezlak's camp, go on to Orgrimmar's main gate, a few hundred yards away. The next guide starts in Orgrimmar and takes the zeppelin to Tirisfal Glades and Silverpine Forest.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_TROLL_01_DUROTAR|title=Durotar|bracket=1-10|faction=Horde|levels=1-12|zone=Durotar|confidence=external|source=polestar|races=Troll|next=HP_HORDE_03_SILVERPINE_FOREST
accept|Your Place in the World|qid=4641|npc=Kaltunk|map=Durotar|mapid=1411|x=43.2|y=68.5|note=Gornek waits inside the Den, the building just west of Kaltunk. Kaltunk, where you start
turnin|Your Place in the World|qid=4641|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Inside
accept|Cutting Teeth|qid=788|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4
accept|Wayward Weapons|qid=97279|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4
accept|Vile Familiars|qid=1485|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|class=WARLOCK
complete|Cutting Teeth|qid=788|map=Durotar|mapid=1411|x=42.7|y=71.6|era=1|note=The weapons lie around the Den and the training grounds; the Mottled Boars roam the whole valley floor. Kill 10 Mottled Boar
complete|Wayward Weapons|qid=97279|map=Durotar|mapid=1411|x=43.1|y=71.7|era=1|note=Collect 6 Abandoned Training Weapon
goto|The Den|map=Durotar|mapid=1411|x=42.4|y=68.6|era=1|radius=30
accept|Vile Familiars|qid=792|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID|note=Gornek stands just inside the cave mouth; Kzan Thornslash at the back of the cave behind him.
train|Train at your class trainer|map=Durotar|mapid=1411|x=42.8|y=69.2
turnin|Cutting Teeth|qid=788|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek, inside
accept|Simple Tablet|qid=3065|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Simple Tablet|race=Troll|class=WARRIOR
accept|Etched Tablet|qid=3082|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Etched Tablet|race=Troll|class=HUNTER
accept|Encrypted Tablet|qid=3083|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Encrypted Tablet|race=Troll|class=ROGUE
accept|Hallowed Tablet|qid=3085|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Hallowed Tablet|race=Troll|class=PRIEST
accept|Rune-Inscribed Tablet|qid=3084|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Rune-Inscribed Tablet|race=Troll|class=SHAMAN
accept|Glyphic Tablet|qid=3086|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Glyphic Tablet|race=Troll|class=MAGE
accept|Tainted Tablet|qid=98575|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek: Tainted Tablet|race=Troll|class=WARLOCK
accept|Sting of the Scorpid|qid=789|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4
turnin|Tainted Tablet|qid=98575|npc=Nartok|map=Durotar|mapid=1411|x=40.6|y=68.4|race=Troll|class=WARLOCK
turnin|Encrypted Tablet|qid=3083|npc=Rwag|map=Durotar|mapid=1411|x=41.2|y=68|race=Troll|class=ROGUE
turnin|Simple Tablet|qid=3065|npc=Frang|map=Durotar|mapid=1411|x=42.8|y=69.4|race=Troll|class=WARRIOR
turnin|Etched Tablet|qid=3082|npc=Jen'shan|map=Durotar|mapid=1411|x=42.8|y=69.2|race=Troll|class=HUNTER
turnin|Hallowed Tablet|qid=3085|npc=Ken'jai|map=Durotar|mapid=1411|x=42.4|y=68.8|note=Ken'jai, the priest trainer at the Den|race=Troll|class=PRIEST
turnin|Rune-Inscribed Tablet|qid=3084|npc=Shikrik|map=Durotar|mapid=1411|x=42.4|y=68.9|race=Troll|class=SHAMAN
turnin|Glyphic Tablet|qid=3086|npc=Mai'ah|map=Durotar|mapid=1411|x=42.5|y=69.1|race=Troll|class=MAGE
turnin|Wayward Weapons|qid=97279|npc=Kzan Thornslash|map=Durotar|mapid=1411|x=40.4|y=68|note=Kzan Thornslash, at the back of the cave; below ground
accept|Galgar's Cactus Apple Surprise|qid=4402|npc=Galgar|map=Durotar|mapid=1411|x=42.7|y=67.3|note=Galgar, by the cooking fire
accept|Sarkoth|qid=790|npc=Hana'zua|map=Durotar|mapid=1411|x=40.5|y=62.7|note=Hana'zua lies wounded at the foot of the hills north-west of the Den.
complete|Sting of the Scorpid|qid=789|map=Durotar|mapid=1411|x=40.2|y=62.1|era=1|note=The Scorpid Workers roam the slope south of Hana'zua; pick the Cactus Apples by the cactuses on the way. The Vile Familiars swarm the slope below the Burning Blade Coven, the cave on the valley's north side. Collect 10 Scorpid Worker Tail from Sarkoth
complete|Galgar's Cactus Apple Surprise|qid=4402|map=Durotar|mapid=1411|x=39.6|y=62.9|era=1|note=Collect 10 Cactus Apple
complete|Vile Familiars|qid=792|map=Durotar|mapid=1411|x=43.8|y=58.3|era=1|note=Kill 12 Vile Familiar|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
complete|Vile Familiars|qid=1485|map=Durotar|mapid=1411|x=43.8|y=58.3|era=1|note=Collect 6 Vile Familiar Head from Vile Familiar|class=WARLOCK
turnin|Galgar's Cactus Apple Surprise|qid=4402|npc=Galgar|map=Durotar|mapid=1411|x=42.7|y=67.3|note=Galgar stands just outside the Den's entrance.
train|Train at your class trainer|map=Durotar|mapid=1411|x=42.4|y=68.8|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|note=Alodan the Hopeful in Thunder Bluff; Valley of Trials has no paladin trainer|class=PALADIN
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|note=Sheal Runetotem in Mulgore; Valley of Trials has no druid trainer|class=DRUID
turnin|Sting of the Scorpid|qid=789|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4
turnin|Vile Familiars|qid=1485|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|class=WARLOCK
turnin|Vile Familiars|qid=792|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
accept|Vile Familiars|qid=1499|npc=Ruzan|map=Durotar|mapid=1411|x=42.6|y=68.9|class=WARLOCK
turnin|Vile Familiars|qid=1499|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1|class=WARLOCK
accept|Burning Blade Medallion|qid=794|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1
accept|Lazy Peons|qid=5441|npc=Foreman Thazz'ril|map=Durotar|mapid=1411|x=44.5|y=68.7|note=Foreman Thazz'ril, at the lumber pile east of the Den
complete|Lazy Peons|qid=5441|map=Durotar|mapid=1411|x=45|y=69.1|era=1|note=Use Foreman's Blackjack; Kill 5 Lazy Peon: Wake Lazy Peons with the Foreman's Blackjack
turnin|Lazy Peons|qid=5441|npc=Foreman Thazz'ril|map=Durotar|mapid=1411|x=44.5|y=68.7
accept|Thazz'ril's Pick|qid=6394|npc=Foreman Thazz'ril|map=Durotar|mapid=1411|x=44.5|y=68.7
complete|Sarkoth|qid=790|map=Durotar|mapid=1411|x=40.5|y=66.8|era=1|note=Sarkoth, a large scorpid (level 4), prowls the slope just west of the Den, below Hana'zua, on the way north to the Burning Blade Coven. Collect Sarkoth's Mangled Claw from Sarkoth
turnin|Sarkoth|qid=790|npc=Hana'zua|map=Durotar|mapid=1411|x=40.5|y=62.7
accept|Sarkoth|qid=804|npc=Hana'zua|map=Durotar|mapid=1411|x=40.5|y=62.7
turnin|Sarkoth|qid=804|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Back to the Den: Gornek takes Sarkoth's claw and Canaga Earthcaller, just outside, has Call of Earth now that you are level 4. Gornek, inside|class=SHAMAN
accept|Call of Earth|qid=1516|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|class=SHAMAN
goto|Burning Blade Coven|map=Durotar|mapid=1411|x=45|y=56|era=1|radius=30
complete|Thazz'ril's Pick|qid=6394|map=Durotar|mapid=1411|x=43.7|y=53.8|era=1|note=Inside the cave, go straight on at the first split, then right and follow the stream on your left to the waterfall: the pick glows by the water, behind a column of rock. Collect Thazz'ril's Pick
complete|Burning Blade Medallion|qid=794|map=Durotar|mapid=1411|x=42.7|y=53|era=1|note=Inside the cave, keep to the right wall all the way round, over the stream: Yarrog Baneshadow waits at the end. Collect Burning Blade Medallion from Yarrog Baneshadow: Below ground
complete|Call of Earth|qid=1516|map=Durotar|mapid=1411|x=42.5|y=53.5|era=1|note=Felstalkers roam the slope below the cave, on the valley's north side. Collect 2 Felstalker Hoof from Felstalker|class=SHAMAN
turnin|Thazz'ril's Pick|qid=6394|npc=Foreman Thazz'ril|map=Durotar|mapid=1411|x=44.5|y=68.7|note=Foreman Thazz'ril first, just east of the Den as you come down from the cave; then inside the Den (Gornek, your trainer, Ken'jai), and Zureetha Fargaze and Canaga Earthcaller at the entrance on the way out east to Ukor.
turnin|Sarkoth|qid=804|npc=Gornek|map=Durotar|mapid=1411|x=42|y=68.4|note=Gornek, inside|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
train|Train at your class trainer|map=Durotar|mapid=1411|x=42.4|y=68.8
accept|In Favor of Spirituality|qid=5649|npc=Ken'jai|map=Durotar|mapid=1411|x=42.4|y=68.8|note=Ken'jai, the priest trainer at the Den: for Tai'jin in Razor Hill|race=Troll|class=PRIEST
turnin|Burning Blade Medallion|qid=794|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1
accept|Report to Sen'jin Village|qid=805|npc=Zureetha Fargaze|map=Durotar|mapid=1411|x=42.8|y=69.1
accept|The Adventurer|qid=96652|npc=Lost Journal|map=Durotar|mapid=1411|x=42.7|y=69.2|why=Starts at an object: Lost Journal|note=the Lost Journal on the ground beside her
turnin|Call of Earth|qid=1516|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|class=SHAMAN
accept|Call of Earth|qid=1517|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|class=SHAMAN
note|Use Earth Sapta|map=Durotar|mapid=1411|x=44.1|y=76.4|era=1|class=SHAMAN|note=Only the Earth Sapta shows the Minor Manifestation of Earth on Spirit Rock.
turnin|Call of Earth|qid=1517|npc=Minor Manifestation of Earth|map=Durotar|mapid=1411|x=44|y=76.1|note=Minor Manifestation of Earth, on Spirit Rock|class=SHAMAN
accept|Call of Earth|qid=1518|npc=Minor Manifestation of Earth|map=Durotar|mapid=1411|x=44|y=76.1|class=SHAMAN
turnin|Call of Earth|qid=1518|npc=Canaga Earthcaller|map=Durotar|mapid=1411|x=42.4|y=69.1|note=Canaga Earthcaller: Stoneskin Totem and your Earth Totem|class=SHAMAN
accept|A Peon's Burden|qid=2161|npc=Ukor|map=Durotar|mapid=1411|x=52|y=68.3|note=Ukor stands on the road at the valley's eastern exit.
accept|Legging It|qid=96821|npc=Vel'rin Fang|map=Durotar|mapid=1411|x=55.9|y=74.1|note=Follow the road east out of the valley to Sen'jin Village on the coast. Careful: Ukorsbane (8) is elite and walks among the Ridgeshade spiders in the camp south of Razor Hill: pull the spiders away from him.
accept|A Pain in the Neck|qid=96873|npc=Pa'zula|map=Durotar|mapid=1411|x=56.6|y=73.7|note=Pa'zula: enchanters only, the residue is disenchanted from Hexed Pendants
accept|Practical Prey|qid=817|npc=Vel'rin Fang|map=Durotar|mapid=1411|x=55.9|y=74.1
accept|A Solvent Spirit|qid=818|npc=Master Vornal|map=Durotar|mapid=1411|x=55.9|y=74.3
turnin|Report to Sen'jin Village|qid=805|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
accept|Forgotten Loa Idols|qid=97225|npc=Master Vornal|map=Durotar|mapid=1411|x=55.9|y=74.3
train|Train at your class trainer|map=Durotar|mapid=1411|x=56.2|y=75.1|note=Un'Thuwa, the mage trainer in Sen'jin|class=MAGE
accept|Minshina's Skull|qid=808|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
accept|Zalazane|qid=826|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
accept|Report to Orgnil|qid=823|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
accept|Bloodtalon Matriarch|qid=97223|npc=Xar'Ti|map=Durotar|mapid=1411|x=55.2|y=75.5
accept|Thwarting Kolkar Aggression|qid=786|npc=Lar Prowltusk|map=Durotar|mapid=1411|x=54.6|y=74.9|era=1
complete|Legging It|qid=96821|map=Durotar|mapid=1411|x=53|y=67.4|era=1|note=Kill 6 Ridgeshade Creeper; Kill 6 Ridgeshade Lurker
turnin|The Adventurer|qid=96652|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk camps just south of Razor Hill. Sit by his campfire (/sit) until the Boosted Rest buff appears. With a profession learned, Brakk also offers its Camping 101, which its trainer takes: in Razor Hill, by Sen'jin Village for fishing, or in Orgrimmar at the start of the next guide.
accept|The Great Outdoors|qid=96604|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4
complete|The Great Outdoors|qid=96604|map=Durotar|mapid=1411|x=52.1|y=47.4|era=1|note=Sit near the campfire (Optional); Gain the Boosted Rest buff
turnin|The Great Outdoors|qid=96604|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4
accept|Camping 101: Cooking|qid=96655|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4
accept|Camping 101: Mining|qid=97907|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Krunn takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Krunn
accept|Camping 101: Engineering|qid=97902|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Mukdrak takes it once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Mukdrak
accept|Camping 101: First Aid|qid=97903|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Rawrk takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Rawrk
accept|Camping 101: Skinning|qid=97908|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Thuwd
accept|Camping 101: Leatherworking|qid=97906|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Karolek
accept|Camping 101: Herbalism|qid=97905|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Jandi
accept|Camping 101: Enchanting|qid=97901|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Jhag
accept|Camping 101: Alchemy|qid=97899|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Whuut
accept|Camping 101: Fishing|qid=97904|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Lau'Tiki takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Lau'Tiki, on the shore south of Sen'jin
accept|For Honor|qid=96822|npc=Turroc|map=Durotar|mapid=1411|x=54|y=42.8|note=Priests: Garments of Spirituality counts only Lesser Heal (Rank 2). Tai'jin trains priests too: learn it from her now if you have not yet. Turroc, on the east side of town; inside
turnin|In Favor of Spirituality|qid=5649|npc=Tai'jin|map=Durotar|mapid=1411|x=54.2|y=43|note=Tai'jin, in the barracks beside Turroc|race=Troll|class=PRIEST
accept|Garments of Spirituality|qid=5648|npc=Tai'jin|map=Durotar|mapid=1411|x=54.2|y=43|race=Troll|class=PRIEST
turnin|Report to Orgnil|qid=823|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Vanquish the Betrayers|qid=784|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
turnin|Legging It|qid=96821|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
accept|Break a Few Eggs|qid=815|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
train|Train at your class trainer|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5|note=Cook Torka: Camping 101 asks you to learn it
complete|Camping 101: Cooking|qid=96655|map=Durotar|mapid=1411|x=51.1|y=42.5|era=1|note=Cook Torka
turnin|Camping 101: Cooking|qid=96655|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
turnin|A Peon's Burden|qid=2161|npc=Innkeeper Grosk|map=Durotar|mapid=1411|x=51.4|y=41.6|note=Innkeeper Grosk, inside
home|Razor Hill|npc=Innkeeper Grosk|map=Durotar|mapid=1411|x=51.4|y=41.6
accept|Carry Your Weight|qid=791|npc=Furl Scornbrow|map=Durotar|mapid=1411|x=49.8|y=40.4|note=Furl Scornbrow, in the watchtower
complete|Camping 101: Mining|qid=97907|map=Durotar|mapid=1411|x=51.8|y=40.9|era=1|note=Raise your mining skill to 20
turnin|Camping 101: Mining|qid=97907|npc=Krunn|map=Durotar|mapid=1411|x=51.8|y=40.9|note=Krunn: Camping 101: Mining
complete|Camping 101: Engineering|qid=97902|map=Durotar|mapid=1411|x=52.2|y=40.8|era=1|note=Raise your engineering skill to 20
turnin|Camping 101: Engineering|qid=97902|npc=Mukdrak|map=Durotar|mapid=1411|x=52.1|y=40.8|note=Mukdrak: Camping 101: Engineering
complete|Camping 101: First Aid|qid=97903|map=Durotar|mapid=1411|x=54.2|y=41.9|era=1|note=Raise your first aid skill to 20
turnin|Camping 101: First Aid|qid=97903|npc=Rawrk|map=Durotar|mapid=1411|x=54.1|y=41.9|note=Rawrk: Camping 101: First Aid
accept|Camping 101: Tailoring|qid=96102|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Brakk: for Snang
accept|Camping 101: Blacksmithing|qid=97900|npc=Brakk|map=Durotar|mapid=1411|x=52|y=47.4|note=Dwukk takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile. Brakk: for Dwukk
complete|Garments of Spirituality|qid=5648|map=Durotar|mapid=1411|x=53.1|y=46.5|era=1|note=Grunt Kor'ja kneels behind the rocks just off the road south of Razor Hill, on your way to the keep. Cast Lesser Heal (Rank 2) on her, then Power Word: Fortitude: Rank 1 of Lesser Heal does not count. Kill Grunt Kor'ja: Heal and fortify Grunt Kor'ja|race=Troll|class=PRIEST
complete|For Honor|qid=96822|map=Durotar|mapid=1411|x=56.6|y=53|era=1|note=The keep stands on the coast south-east of Razor Hill. The raiders' axe, bow and shield lie on its outskirts. Sailors and marines drop the Canvas Scraps. Collect Raider's Shield; Collect Raider's Bow; Collect Raider's Battleaxe
complete|Carry Your Weight|qid=791|map=Durotar|mapid=1411|x=56.6|y=53|era=1|note=Collect 8 Canvas Scraps from Kul Tiras Sailor
complete|Vanquish the Betrayers|qid=784|map=Durotar|mapid=1411|x=56.6|y=53|era=1|note=Kill 10 Kul Tiras Sailor; Kill 8 Kul Tiras Marine
goto|Kul Tiras Sailor|map=Durotar|mapid=1411|x=56.6|y=55.5|era=1|radius=30|note=Top up here to level 7 before Lieutenant Benedict (8) and the marines at the top of the keep.
level|7|note=grind on Kul Tiras Sailor
complete|Vanquish the Betrayers|qid=784|map=Durotar|mapid=1411|x=59.7|y=58.3|era=1|note=Lieutenant Benedict waits at the top of the keep; his key opens the chest beside him, which holds the Aged Envelope. Kill Lieutenant Benedict: Upstairs
note|Collect Aged Envelope from Benedict's Chest: Upstairs|map=Durotar|mapid=1411|x=59.3|y=57.6|era=1
accept|The Admiral's Orders|qid=830
turnin|Vanquish the Betrayers|qid=784|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5|note=Back north-west to Razor Hill: Gar'Thok first, then Furl Scornbrow in the watchtower, then Orgnil Soulscar and Turroc on the way out east to the shore.
turnin|The Admiral's Orders|qid=830|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
accept|The Admiral's Orders|qid=831|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
accept|From The Wreckage....|qid=825|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
turnin|Carry Your Weight|qid=791|npc=Furl Scornbrow|map=Durotar|mapid=1411|x=49.8|y=40.4
accept|Dark Storms|qid=806|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
turnin|For Honor|qid=96822|npc=Turroc|map=Durotar|mapid=1411|x=54|y=42.8|note=Turroc, inside
turnin|Garments of Spirituality|qid=5648|npc=Tai'jin|map=Durotar|mapid=1411|x=54.2|y=43|note=Tai'jin, beside Turroc: the Juju Hex Robes|race=Troll|class=PRIEST
train|Train at your class trainer|map=Durotar|mapid=1411|x=54.2|y=43|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,WARLOCK
complete|From The Wreckage....|qid=825|map=Durotar|mapid=1411|x=61.9|y=42.3|era=1|note=Makrura and surf crawlers line the beaches north-east of Sen'jin; the Taillasher eggs sit in nests along the beach. The gnomish toolboxes lie in the wreckage along the shore east and south-east of Razor Hill. Follow the shore south to Sen'jin. Collect 3 Gnomish Tools from Gnomish Toolbox: Underwater
complete|A Solvent Spirit|qid=818|map=Durotar|mapid=1411|x=60.3|y=43.3|era=1|note=Collect 8 Crawler Mucus from Pygmy Surf Crawler; Collect 4 Intact Makrura Eye from Makrura Shellhide: Underwater
complete|Break a Few Eggs|qid=815|map=Durotar|mapid=1411|x=67.7|y=69.8|era=1|note=Collect 3 Taillasher Egg from Taillasher Eggs
turnin|A Solvent Spirit|qid=818|npc=Master Vornal|map=Durotar|mapid=1411|x=55.9|y=74.3|note=Through Sen'jin on the way west to Kolkar Crag: Master Vornal takes the eyes and mucus now.
accept|Lost in the Shadows|qid=99123|npc=Pal'juh|map=Durotar|mapid=1411|x=46.3|y=78.7|era=1|note=Kolkar Crag lies west of Sen'jin. The three attack plans sit on the ground among the centaur tents. Pal'juh is held at the crag as well.
goto|Kolkar Crag|map=Durotar|mapid=1411|x=46.3|y=78.7|era=1|radius=30|note=Free Pal'juh and see her safely out of the crag
complete|Lost in the Shadows|qid=99123|note=Escort Pal'juh out of Kolkar Crag.
complete|Thwarting Kolkar Aggression|qid=786|map=Durotar|mapid=1411|x=46.2|y=78.9|era=1|note=Click Attack Plan: Orgrimmar; Click Attack Plan: Sen'jin Village; Click Attack Plan: Valley of Trials
turnin|Thwarting Kolkar Aggression|qid=786|npc=Lar Prowltusk|map=Durotar|mapid=1411|x=54.4|y=76.2|era=1|note=Back east to Sen'jin on the way to the Echo Isles.
turnin|Lost in the Shadows|qid=99123|npc=Master Vornal|map=Durotar|mapid=1411|x=55.9|y=74.3
complete|Bloodtalon Matriarch|qid=97223|map=Durotar|mapid=1411|x=68.8|y=71.8|era=1|note=Wade across to the northern Echo Isle. The Matriarch prowls among the raptors there; Durotar Tigers roam the isle and the shore south of Sen'jin. Collect Bloodtalon Matriarch Eggs from Bloodtalon Matriarch
complete|Practical Prey|qid=817|map=Durotar|mapid=1411|x=69|y=72.4|era=1|note=Collect 4 Durotar Tiger Fur from Durotar Tiger
goto|Durotar Tiger|map=Durotar|mapid=1411|x=65.5|y=83|era=1|radius=30|note=Top up here to level 9 before the southern isles: the Voodoo and Hexed Trolls there are 8-9 and Zalazane is 10.
level|9|note=grind on Durotar Tiger
complete|A Pain in the Neck|qid=96873|note=Head south through the isles. The Loa idols lie all over the southern isles; Voodoo and Hexed Trolls hold them and drop the Hexed Pendants. Zalazane and Minshina's cage are on the southernmost isle. Careful: the trolls stand close together and the Voodoo Trolls cast from range: pull one at a time. Zalazane himself is level 10. Wade back west to the shore south of Sen'jin when the isles are done. Luminous Residue
complete|Zalazane|qid=826|map=Durotar|mapid=1411|x=65.9|y=82.8|era=1|note=Kill 8 Voodoo Troll; Kill 8 Hexed Troll; Collect Zalazane's Head from Zalazane
complete|Forgotten Loa Idols|qid=97225|map=Durotar|mapid=1411|x=66.8|y=83.2|era=1|note=Collect 8 Forgotten Loa Idol
complete|Minshina's Skull|qid=808|map=Durotar|mapid=1411|x=67.4|y=87.8|era=1|note=Collect Minshina's Skull from Imprisoned Darkspear
turnin|A Pain in the Neck|qid=96873|npc=Pa'zula|map=Durotar|mapid=1411|x=56.6|y=73.7
turnin|Practical Prey|qid=817|npc=Vel'rin Fang|map=Durotar|mapid=1411|x=55.9|y=74.1
turnin|Zalazane|qid=826|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
turnin|Minshina's Skull|qid=808|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
turnin|Forgotten Loa Idols|qid=97225|npc=Master Gadrin|map=Durotar|mapid=1411|x=55.9|y=74.8
turnin|Bloodtalon Matriarch|qid=97223|npc=Xar'Ti|map=Durotar|mapid=1411|x=55.2|y=75.5
train|Train at your class trainer|map=Durotar|mapid=1411|x=56.2|y=75.1|note=Un'Thuwa, the mage trainer in Sen'jin|class=MAGE
complete|Camping 101: Fishing|qid=97904|map=Durotar|mapid=1411|x=53.2|y=81.5|era=1|note=Raise your fishing skill to 20
turnin|Camping 101: Fishing|qid=97904|npc=Lau'Tiki|map=Durotar|mapid=1411|x=53.2|y=81.5|note=Lau'Tiki: Camping 101: Fishing
accept|A Missing Hand|qid=99048|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Encroachment|qid=837|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
turnin|From The Wreckage....|qid=825|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5
turnin|Break a Few Eggs|qid=815|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
accept|This Fruit Could Bite Back|qid=96825|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
complete|Camping 101: Blacksmithing|qid=97900|map=Durotar|mapid=1411|x=52|y=40.6|era=1|note=Raise your blacksmithing skill to 20
turnin|Camping 101: Blacksmithing|qid=97900|npc=Dwukk|map=Durotar|mapid=1411|x=52|y=40.6|note=Dwukk: Camping 101: Blacksmithing
train|Train at your class trainer|map=Durotar|mapid=1411|x=51.9|y=43.7|class=ROGUE
goto|Razormane Quilboar|map=Durotar|mapid=1411|x=50.1|y=49|era=1|radius=30|class=HUNTER,SHAMAN|note=Top up here to level 10: your class quest at Razor Hill needs level 10. The prickly pears for This Fruit Could Bite Back grow by these huts: pick them while you grind.
level|10|note=grind on Razormane Quilboar|class=HUNTER,SHAMAN
train|Train at your class trainer|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER,SHAMAN
accept|Conscript of the Horde|qid=840|npc=Takrin Pathseeker|map=Durotar|mapid=1411|x=50.8|y=43.6|note=Takrin Pathseeker: Kargal Battlescar is on the way to Kranal Fiss|class=SHAMAN
accept|Taming the Beast|qid=6062|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
accept|Call of Fire|qid=2983|npc=Swart|map=Durotar|mapid=1411|x=54.4|y=42.5|class=SHAMAN
turnin|Conscript of the Horde|qid=840|npc=Kargal Battlescar|map=The Barrens|mapid=1413|x=62.2|y=19.3|class=SHAMAN|note=West over the Southfury River bridge: Kargal Battlescar stands at Far Watch Post above it, on your way to Kranal Fiss.
goto|Kranal Fiss|map=The Barrens|mapid=1413|x=56|y=19.9|era=1|radius=30|class=SHAMAN
turnin|Call of Fire|qid=1522|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=1523|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=2984|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=2983|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN|note=West over the Southfury River bridge, past Far Watch Post and on along the ridge: Kranal Fiss stands alone above the Razormane camp.
accept|Call of Fire|qid=1524|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|class=SHAMAN
turnin|Call of Fire|qid=1524|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|class=SHAMAN|note=Back over the bridge and south along the Durotar bank of the river to where a narrow trail climbs the mountain: Telf Joolam keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail.
accept|Call of Fire|qid=1525|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|class=SHAMAN
complete|This Fruit Could Bite Back|qid=96825|map=Durotar|mapid=1411|x=43.5|y=50.7|era=1|note=Quilboars and scouts hold the huts west of town, where the prickly pears grow; dustrunners and battleguards hold the camps farther west. Collect 8 Prickly Pear Fruit
complete|Encroachment|qid=837|map=Durotar|mapid=1411|x=43.2|y=50.6|era=1|note=Kill 4 Razormane Quilboar; Kill 4 Razormane Scout; Kill 4 Razormane Dustrunner; Kill 4 Razormane Battleguard
accept|Winds in the Desert|qid=834|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9|note=Head north-east to the road toward Orgrimmar. Rezlak camps beside it; the stolen sacks lie along the road south of him.
complete|Winds in the Desert|qid=834|map=Durotar|mapid=1411|x=49.1|y=22.6|era=1|note=Collect 5 Sack of Supplies from Stolen Supply Sack
turnin|Winds in the Desert|qid=834|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
accept|Securing the Lines|qid=835|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
complete|Securing the Lines|qid=835|map=Durotar|mapid=1411|x=51.4|y=20.9|era=1|note=Savages and Storm Witches nest in Drygulch Ravine, east of Rezlak. A Storm Witch drops the Dull Storm Orb. Shamans: the Burning Blade Cultists by Dustwind Cave, at the ravine's south end, drop the Reagent Pouch. Kill 12 Dustwind Savage; Kill 8 Dustwind Storm Witch
accept|A Simmering Storm|qid=97281
complete|Call of Fire|qid=1525|map=Durotar|mapid=1411|x=52.2|y=24.5|era=1|note=Collect Reagent Pouch from Burning Blade Cultist|class=SHAMAN
note|Deathskip to Northern Durotar|map=Durotar|mapid=1411|x=47.4|y=17.9|era=1|note=Die to the mobs at 52.0,21.4 (Dustwind Storm Witch): a death there sends you to this graveyard. Release your spirit and take the Spirit Healer's resurrection.
turnin|Securing the Lines|qid=835|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
turnin|A Simmering Storm|qid=97281|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
accept|Stormy Potential|qid=97282|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
complete|Stormy Potential|qid=97282|map=Durotar|mapid=1411|x=43.6|y=24.1|era=1|note=Thunder Lizards and Lightning Hides graze on Thunder Ridge, just west and south-west of Rezlak. Careful: Halikor, a level 12 elite, roams Thunder Ridge among the lizards: watch for him before you pull. Collect 5 Charged Thunder Lizard Organ from Lightning Hide
turnin|Stormy Potential|qid=97282|npc=Rezlak|map=Durotar|mapid=1411|x=46.3|y=22.9
accept|Lost But Not Forgotten|qid=816|npc=Misha Tor'kren|map=Durotar|mapid=1411|x=43.1|y=30.2|note=Misha's hut stands south of the lizards. The crocolisks along the Southfury River to the west carry Kron's Amulet. Inside
complete|Lost But Not Forgotten|qid=816|map=Durotar|mapid=1411|x=35.2|y=30.1|era=1|note=Collect Kron's Amulet from Dreadmaw Crocolisk
turnin|Lost But Not Forgotten|qid=816|npc=Misha Tor'kren|map=Durotar|mapid=1411|x=43.1|y=30.2
goto|Thunder Lizard|map=Durotar|mapid=1411|x=39.6|y=29.2|era=1|radius=30|note=Top up here to level 11 before Fizzle Darkstorm (12) and his imp: the Thunder Lizards (9-10) graze on the ridge just west of Misha's hut.
level|11|note=grind on Thunder Lizard
complete|Taming the Beast|qid=6062|map=Durotar|mapid=1411|x=42|y=31.5|era=1|note=Fizzle holds the Burning Blade camp on Thunder Ridge, just north of Misha's hut. Hunters: tame a Dire Mottled Boar with the Taming Rod on the way. Careful: Burning Blade cultists surround Fizzle, some linked so they aggro in pairs, and they respawn quickly. Careful: Halikor, a level 12 elite, roams Thunder Ridge among the lizards: watch for him before you pull. Kill Dire Mottled Boar: Tame it with the Taming Rod|class=HUNTER
complete|Dark Storms|qid=806|map=Durotar|mapid=1411|x=42.1|y=26.7|era=1|note=Collect Fizzle's Claw from Fizzle Darkstorm
turnin|A Missing Hand|qid=99048|npc=Heglan Shadeeye|map=Durotar|mapid=1411|x=58.6|y=45.5|note=Heglan Shadeeye stands on the shore east of Razor Hill. The trident, banner and dagger lie on the beach around him.
accept|Threat from Below|qid=99049|npc=Heglan Shadeeye|map=Durotar|mapid=1411|x=58.6|y=45.5
complete|Threat from Below|qid=99049|map=Durotar|mapid=1411|x=58.9|y=44.4|era=1|note=Collect Orcish Dagger from Abandoned Dagger; Collect Broken Bone Trident from Abandoned Dagger; Collect Banner Scrap from Abandoned Dagger
train|Train at your class trainer|map=Durotar|mapid=1411|x=54.4|y=42.5|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,WARLOCK
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|note=Alodan the Hopeful in Thunder Bluff; Razor Hill has no paladin trainer|class=PALADIN
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|note=Sheal Runetotem in Mulgore; Razor Hill has no druid trainer|class=DRUID
turnin|Encroachment|qid=837|npc=Gar'Thok|map=Durotar|mapid=1411|x=51.9|y=43.5|note=Back to Razor Hill: Gar'Thok, then Orgnil Soulscar.
turnin|This Fruit Could Bite Back|qid=96825|npc=Cook Torka|map=Durotar|mapid=1411|x=51|y=42.5
turnin|Taming the Beast|qid=6062|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
accept|Veteran Uzzek|qid=1505|npc=Tarshaw Jaggedscar|map=Durotar|mapid=1411|x=54.1|y=42.4|note=Tarshaw Jaggedscar, inside: for Uzzek at Far Watch Post, on the way out|class=WARRIOR
accept|Gan'rul's Summons|qid=1506|npc=Ophek|map=Durotar|mapid=1411|x=54.4|y=41.3|era=1|note=Ophek, by the inn: for Gan'rul Bloodeye in Orgrimmar|class=WARLOCK
accept|Hex of Weakness|qid=5654|npc=Tai'jin|map=Durotar|mapid=1411|x=54.2|y=43|note=Tai'jin, for Ur'kyo in Orgrimmar: keep it|race=Troll|class=PRIEST
accept|Taming the Beast|qid=6083|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
turnin|Dark Storms|qid=806|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Margoz|qid=828|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
turnin|Threat from Below|qid=99049|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Threat from Below|qid=99051|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1
accept|Conscript of the Horde|qid=840|npc=Takrin Pathseeker|map=Durotar|mapid=1411|x=50.8|y=43.6|note=Takrin Pathseeker: Kargal Battlescar stands at Far Watch Post, on the The Barrens guide's road|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
train|Train at your class trainer|map=Durotar|mapid=1411|x=51.8|y=43.5|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,WARLOCK
complete|Threat from Below|qid=99051|map=Durotar|mapid=1411|x=58.9|y=27|era=1|note=North-east to the beach below Drygulch Ravine, north of Heglan Shadeeye: Spitelash Scouts and Attendants hold it. Hunters: tame a Surf Crawler on the beach. Collect 9 Naga Spinefin from Spitelash Scout
complete|Taming the Beast|qid=6083|map=Durotar|mapid=1411|x=58.9|y=28.3|era=1|note=Kill Surf Crawler: Tame it with the Taming Rod|class=HUNTER
turnin|Margoz|qid=828|npc=Margoz|map=Durotar|mapid=1411|x=56.3|y=20.1|note=Margoz camps on the hill west of the naga beach, south of Skull Rock.
accept|Skull Rock|qid=827|npc=Margoz|map=Durotar|mapid=1411|x=56.3|y=20.1
goto|Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.3|era=1|radius=30|class=WARLOCK
turnin|Gan'rul's Summons|qid=1506|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3|class=WARLOCK|note=Orgrimmar's main gate is just west of Skull Rock. Gan'rul Bloodeye stands in the Cleft of Shadow, the canyon under the Valley of Strength.
accept|Creature of the Void|qid=1501|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3|class=WARLOCK
train|Train at your class trainer|npc=Hanashi|map=Orgrimmar|mapid=1454|x=81.2|y=19.9|class=WARLOCK|note=While you're here: learn Staves from Hanashi (Valley of Honor, 10 silver); a staff carries more spell stats than a one-hander while you level.
accept|Meal Appeal|qid=97246|npc=Thatog|map=Orgrimmar|mapid=1454|x=55.6|y=71.9|note=Orgrimmar's main gate is just west of Skull Rock. Thatog stands by the bank in the Valley of Strength; Borstan's Firepit is a few steps north.
turnin|Meal Appeal|qid=97246|npc=Borstan|map=Orgrimmar|mapid=1454|x=57.3|y=53.5
accept|Favorite Food|qid=97249|npc=Borstan|map=Orgrimmar|mapid=1454|x=57.3|y=53.5
accept|Yelmak's Medley|qid=97242|npc=Kor'geld|map=Orgrimmar|mapid=1454|x=56.2|y=34.5|note=On through the Drag: Kor'geld and Yelmak run the alchemy shop; Whuut is next door.
complete|Yelmak's Medley|qid=97242|map=Orgrimmar|mapid=1454|x=66.2|y=28.6|era=1|note=The cattails and speargrass grow along the water in the Valley of Honor, east of the Drag. Collect 2 Handful of Cattails from Cattail; Collect 4 Speargrass Cuttings from Speargrass
turnin|Yelmak's Medley|qid=97242|npc=Kor'geld|map=Orgrimmar|mapid=1454|x=56.4|y=34.2
accept|Whuut's the Rush|qid=97275|npc=Yelmak|map=Orgrimmar|mapid=1454|x=56.4|y=34.1
turnin|Whuut's the Rush|qid=97275|npc=Whuut|map=Orgrimmar|mapid=1454|x=55.8|y=33.3
accept|Hidden Enemies|qid=5726|npc=Thrall|map=Orgrimmar|mapid=1454|x=32|y=37.7|note=Grommash Hold stands in the Valley of Wisdom at the end of the Drag: Thrall sits on his throne, Nazgrel stands beside the door.
turnin|The Admiral's Orders|qid=831|npc=Nazgrel|map=Orgrimmar|mapid=1454|x=32.3|y=36.2|note=Nazgrel, in Grommash Hold: The Admiral's Orders
turnin|Favorite Food|qid=97249|npc=Migi|map=Orgrimmar|mapid=1454|x=36.7|y=29.3|note=Thra and Migi sit behind Grommash Hold; the Smooth Boulders lie around them.
accept|Rocks to Rests|qid=97326|npc=Thra|map=Orgrimmar|mapid=1454|x=36.7|y=29.2
complete|Rocks to Rests|qid=97326|map=Orgrimmar|mapid=1454|x=38.5|y=26.9|era=1|note=Collect 8 Smooth Boulder
turnin|Rocks to Rests|qid=97326|npc=Thra|map=Orgrimmar|mapid=1454|x=39|y=27.9
goto|Skull Rock|map=Durotar|mapid=1411|x=53.1|y=9.4|era=1|radius=30
goto|Skull Rock|map=Durotar|mapid=1411|x=55|y=10|era=1|radius=30
complete|Skull Rock|qid=827|map=Durotar|mapid=1411|x=55|y=9.8|era=1|note=Burning Blade cultists hold the caves of Skull Rock; any of them drops a Searing Collar. Gazz'uz, a level 14 warlock, stands deep inside and drops the Eye of Burning Shadow. Careful: voidwalkers fight beside the Burning Blade cultists in Skull Rock and Gazz'uz (14) waits at the back with his own: pull one cultist at a time near the entrance for the collars. The Eye of Burning Shadow is optional: leave Gazz'uz unless you are 13 or have a friend. Collect 6 Searing Collar from Burning Blade Fanatic: Below ground
complete|Hidden Enemies|qid=5726|map=Durotar|mapid=1411|x=55|y=9.8|era=1|note=Collect Lieutenant's Insignia from Burning Blade Apprentice: Lieutenant's Insignia, from the same cultists; below ground
accept|Burning Shadows|qid=832
complete|Creature of the Void|qid=1501|map=Durotar|mapid=1411|x=51.6|y=9.7|era=1|note=The Burning Blade Stash stands in Skull Rock, among the cultists you just fought. Collect Tablet of Verga from Burning Blade Stash|class=WARLOCK
turnin|Skull Rock|qid=827|npc=Margoz|map=Durotar|mapid=1411|x=56.3|y=20.1
accept|Neeru Fireblade|qid=829|npc=Margoz|map=Durotar|mapid=1411|x=56.3|y=20.1
turnin|Threat from Below|qid=99051|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|class=WARRIOR,HUNTER|note=Back to Razor Hill: Thotar's next beast and Uzzek's road to Far Watch Post start here. Everyone else hands Threat from Below to Orgnil Soulscar when the The Barrens guide passes Razor Hill on its way out.
turnin|Taming the Beast|qid=6083|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
accept|Taming the Beast|qid=6082|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|class=HUNTER
turnin|Threat from Below|qid=99051|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|note=Orgnil Soulscar: Threat from Below, if not handed in yet
accept|Threat from Below|qid=99052|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|note=Orgnil Soulscar: Aggor the Young, an elite sea giant
complete|Threat from Below|qid=99052|map=Durotar|mapid=1411|x=59.2|y=17.6|era=1|note=Aggor the Young, a young sea giant, walks Durotar's north coast, north of the naga beach. Aggor the Young is elite: grouping up is advised. Collect Aggor's Belt from Aggor the Young
turnin|Threat from Below|qid=99052|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|note=Orgnil Soulscar, back in Razor Hill
complete|Taming the Beast|qid=6082|map=Durotar|mapid=1411|x=51|y=37.7|era=1|note=Armored Scorpids crawl over the plains west of Razor Hill. Tame one, then return to Thotar. Kill Armored Scorpid: Tame it with the Taming Rod|class=HUNTER
turnin|Taming the Beast|qid=6082|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|note=Thotar: Tame Beast|class=HUNTER
accept|Training the Beast|qid=6081|npc=Thotar|map=Durotar|mapid=1411|x=51.8|y=43.5|note=Thotar: Ormak Grimshot in Orgrimmar teaches Beast Training|class=HUNTER
turnin|Conscript of the Horde|qid=840|npc=Kargal Battlescar|map=The Barrens|mapid=1413|x=62.2|y=19.3|class=WARRIOR|note=West from Razor Hill over the Southfury River bridge: Kargal Battlescar and Uzzek stand together at Far Watch Post above it. From there the road north through Durotar leads to Orgrimmar.
turnin|Veteran Uzzek|qid=1505|npc=Uzzek|map=The Barrens|mapid=1413|x=61.4|y=21.1|class=WARRIOR
accept|Path of Defense|qid=1498|npc=Uzzek|map=The Barrens|mapid=1413|x=61.4|y=21.1|class=WARRIOR
complete|Path of Defense|qid=1498|map=Durotar|mapid=1411|x=41.3|y=24.4|era=1|note=Thunder Lizards and Lightning Hides graze on Thunder Ridge, beside the road north to Orgrimmar; any of them can drop a Singed Scale. Uzzek takes it when the next guide passes Far Watch Post. Careful: Halikor, a level 12 elite, roams Thunder Ridge among the lizards: watch for him before you pull. Collect 5 Singed Scale from Lightning Hide|class=WARRIOR
goto|Ormak Grimshot|map=Orgrimmar|mapid=1454|x=66|y=18.5|era=1|radius=30|class=HUNTER
turnin|Training the Beast|qid=6081|npc=Ormak Grimshot|map=Orgrimmar|mapid=1454|x=66|y=18.4|note=Head to Orgrimmar's main gate, just west of Skull Rock. Ormak Grimshot stands with the hunter trainers in the Valley of Honor. Ormak Grimshot: Beast Training|class=HUNTER
train|Train at your class trainer|npc=Hanashi|map=Orgrimmar|mapid=1454|x=81.2|y=19.9|class=HUNTER|note=While you're here: learn Staves from Hanashi (Valley of Honor, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
goto|Orgrimmar's Valley of Strength|map=Orgrimmar|mapid=1454|x=55.6|y=72.3|era=1|radius=30|note=Head to Orgrimmar's main gate, just west of Skull Rock (Warriors: north along the road from Far Watch Post). The next guide starts in Orgrimmar: Neeru Fireblade takes the cultists' quest, the trainers teach your new ranks, and the zeppelin leaves from the towers outside the gate for Tirisfal Glades and Silverpine Forest. The Barrens come after Silverpine.
turnin|Creature of the Void|qid=1501|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|class=WARLOCK|note=Gan'rul Bloodeye stands in the Cleft of Shadow, the canyon under the Valley of Strength. Hand him the Tablet of Verga, then use the Glyphs of Summoning on the summoning circle beside him and defeat the voidwalker to bind it. Careful: the voidwalker you summon hits hard and it is the fight Warlocks die to most in Orgrimmar: start at full health and mana, send your imp in, keep Corruption and Immolate on it, and use a healthstone if you have one.
accept|The Binding|qid=1504|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|class=WARLOCK
note|Use Glyphs of Summoning|map=Orgrimmar|mapid=1454|x=49.3|y=50|era=1|class=WARLOCK
complete|The Binding|qid=1504|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1|note=Kill Summoned Voidwalker|class=WARLOCK
turnin|The Binding|qid=1504|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|note=Gan'rul Bloodeye: Summon Voidwalker|class=WARLOCK
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_UNDEAD_01_TIRISFAL_GLADES|title=Tirisfal Glades|bracket=1-10|faction=Horde|levels=1-13|zone=Tirisfal Glades|confidence=external|source=polestar|races=Scourge|next=HP_HORDE_03_SILVERPINE_FOREST
accept|Rude Awakening|qid=363|npc=Undertaker Mordo|map=Tirisfal Glades|mapid=1420|x=30.2|y=71.8|note=You rise in the crypt at the south end of Deathknell. Undertaker Mordo waits just outside.
turnin|Rude Awakening|qid=363|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Follow the path north into Deathknell; Sarvis stands in front of the church. Inside
accept|The Mindless Ones|qid=364|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2
accept|Piercing the Veil|qid=1470|npc=Venya Marthand|map=Tirisfal Glades|mapid=1420|x=30.9|y=66.3|class=WARLOCK
complete|The Mindless Ones|qid=364|map=Tirisfal Glades|mapid=1420|x=30.7|y=64.2|era=1|note=The zombies shamble around the graveyard and the houses just east of the church. Kill 8 Mindless Zombie; Kill 8 Wretched Zombie
turnin|The Mindless Ones|qid=364|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Inside
accept|Rattling the Rattlecages|qid=3901|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2
accept|Simple Scroll|qid=3095|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Shadow Priest Sarvis: Simple Scroll|class=WARRIOR
accept|Encrypted Scroll|qid=3096|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Shadow Priest Sarvis: Encrypted Scroll|class=ROGUE
accept|Hallowed Scroll|qid=3097|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Shadow Priest Sarvis: Hallowed Scroll|class=PRIEST
accept|Glyphic Scroll|qid=3098|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Shadow Priest Sarvis: Glyphic Scroll|class=MAGE
accept|Tainted Scroll|qid=3099|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Shadow Priest Sarvis: Tainted Scroll|class=WARLOCK
accept|A Difficult Path|qid=98601|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Shadow Priest Sarvis: the scroll for Aramis Hammerhand|class=PALADIN
accept|The Damned|qid=376|npc=Novice Elreth|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.1|note=Novice Elreth, beside the church; inside
turnin|Simple Scroll|qid=3095|npc=Dannal Stern|map=Tirisfal Glades|mapid=1420|x=32.5|y=65.5|note=Dannal Stern, the warrior trainer; inside|class=WARRIOR
turnin|Encrypted Scroll|qid=3096|npc=David Trias|map=Tirisfal Glades|mapid=1420|x=32.4|y=65.6|note=David Trias, the rogue trainer|class=ROGUE
turnin|Hallowed Scroll|qid=3097|npc=Dark Cleric Duesten|map=Tirisfal Glades|mapid=1420|x=31|y=66.1|note=Dark Cleric Duesten, the priest trainer in the church|class=PRIEST
turnin|Glyphic Scroll|qid=3098|npc=Isabella|map=Tirisfal Glades|mapid=1420|x=30.9|y=66.1|note=Isabella, the mage trainer, in the church|class=MAGE
turnin|Tainted Scroll|qid=3099|npc=Maximillion|map=Tirisfal Glades|mapid=1420|x=30.9|y=66.3|note=Maximillion, the warlock trainer|class=WARLOCK
turnin|A Difficult Path|qid=98601|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|class=PALADIN
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|note=The Deathknell trainers stand around the church
accept|Rediscovering the Light|qid=90902|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|class=PALADIN
goto|Injured Deathguard|map=Tirisfal Glades|mapid=1420|x=31.6|y=65.8|era=1|radius=30|class=PALADIN|note=Rediscovering the Light: the Injured Deathguard lie around the church. Heal five of them with Holy Light.
complete|Rediscovering the Light|qid=90902|note=Heal 5 Injured Deathguard|class=PALADIN
complete|Rattling the Rattlecages|qid=3901|map=Tirisfal Glades|mapid=1420|x=33|y=63|era=1|note=Rattlecage Skeletons wander the ruined houses in the north half of Deathknell. Young Scavengers and Duskbats roam all around the village; the Ragged Scavengers and Mangy Duskbats are on its east side. Novice Elreth wants their paws and wings: kill them as you meet them while you clear the skeletons. Kill 12 Rattlecage Skeleton
complete|Piercing the Veil|qid=1470|map=Tirisfal Glades|mapid=1420|x=33|y=63|era=1|note=Collect 3 Rattlecage Skull from Rattlecage Skeleton|class=WARLOCK
complete|The Damned|qid=376|map=Tirisfal Glades|mapid=1420|x=34.6|y=62.5|era=1|note=Collect 6 Scavenger Paw from Ragged Scavenger; Collect 6 Duskbat Wing from Mangy Duskbat
turnin|The Damned|qid=376|npc=Novice Elreth|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.1|note=Novice Elreth, inside
turnin|Rediscovering the Light|qid=90902|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|note=Aramis Hammerhand: Holy Light, once five Injured Deathguard are healed|class=PALADIN
turnin|Piercing the Veil|qid=1470|npc=Venya Marthand|map=Tirisfal Glades|mapid=1420|x=30.9|y=66.3|note=Venya Marthand: Summon Imp|class=WARLOCK
accept|Marla's Last Wish|qid=6395|npc=Novice Elreth|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.1
turnin|Rattling the Rattlecages|qid=3901|npc=Shadow Priest Sarvis|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.2|note=Shadow Priest Sarvis, inside
accept|A Light in the Darkness|qid=98389|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|note=Aramis Hammerhand, inside
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=31|y=66.3
accept|Scavenging Deathknell|qid=3902|npc=Deathguard Saltain|map=Tirisfal Glades|mapid=1420|x=31.6|y=65.5
accept|Night Web's Hollow|qid=380|npc=Executor Arren|map=Tirisfal Glades|mapid=1420|x=32.1|y=66|note=Executor Arren, in the church
complete|Scavenging Deathknell|qid=3902|map=Tirisfal Glades|mapid=1420|x=33|y=65.4|era=1|note=The Equipment Boxes lie beside the ruined houses in the north of Deathknell. Collect 6 Scavenged Goods from Equipment Boxes
turnin|Scavenging Deathknell|qid=3902|npc=Deathguard Saltain|map=Tirisfal Glades|mapid=1420|x=31.6|y=65.5
accept|Coming to Terms|qid=91208|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|class=PALADIN
complete|Coming to Terms|qid=91208|map=Tirisfal Glades|mapid=1420|x=27.7|y=63.9|note=Coming to Terms: the Frightened Paladin fled into the hills west of the church, on the way to Night Web's Hollow. Talk to Frightened Paladin: Offer aid to the Frightened Paladin|class=PALADIN
complete|Night Web's Hollow|qid=380|map=Tirisfal Glades|mapid=1420|x=27.9|y=60.5|era=1|note=Head west to the cave. The Young Night Web Spiders sit outside; the Night Web Spiders and the cocooned Webbed Forsaken are inside. Careful: A low-level character can die quickly if it pulls several Night Web Spiders in the cave at the same time. Kill 10 Young Night Web Spider; Kill 8 Night Web Spider: Below ground
goto|Night Web's Hollow|map=Tirisfal Glades|mapid=1420|x=26|y=60|era=1|radius=30
complete|A Light in the Darkness|qid=98389|map=Tirisfal Glades|mapid=1420|x=26.2|y=60.3|era=1|note=Kill 6 Webbed Forsaken: attack the cocoons inside the cave to free them; below ground
turnin|A Light in the Darkness|qid=98389|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|note=Aramis Hammerhand, inside
turnin|Coming to Terms|qid=91208|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|class=PALADIN
accept|Continue Your Training|qid=91209|npc=Aramis Hammerhand|map=Tirisfal Glades|mapid=1420|x=31|y=66.3|class=PALADIN
turnin|Night Web's Hollow|qid=380|npc=Executor Arren|map=Tirisfal Glades|mapid=1420|x=32.1|y=66
accept|The Scarlet Crusade|qid=381|npc=Executor Arren|map=Tirisfal Glades|mapid=1420|x=32.1|y=66
complete|The Scarlet Crusade|qid=381|map=Tirisfal Glades|mapid=1420|x=35.9|y=68.6|era=1|note=The Scarlet Converts and Initiates hold the farm east of Deathknell. Samuel Fipps wanders between the farmhouses: his remains are for Marla's Last Wish. Collect 12 Scarlet Armband from Scarlet Convert
note|Collect Samuel's Remains from Samuel Fipps: Samuel's Remains, from Samuel Fipps|map=Tirisfal Glades|mapid=1420|x=36.7|y=61.6|era=1
complete|Marla's Last Wish|qid=6395|map=Tirisfal Glades|mapid=1420|x=31.2|y=65.1|era=1|note=Marla's Grave is in the Deathknell graveyard, beside the church. Use Samuel's Remains; Click Marla's Grave
turnin|Marla's Last Wish|qid=6395|npc=Novice Elreth|map=Tirisfal Glades|mapid=1420|x=30.8|y=66.1|note=Novice Elreth, inside
turnin|The Scarlet Crusade|qid=381|npc=Executor Arren|map=Tirisfal Glades|mapid=1420|x=32.1|y=66
accept|The Red Messenger|qid=382|npc=Executor Arren|map=Tirisfal Glades|mapid=1420|x=32.1|y=66
complete|The Red Messenger|qid=382|map=Tirisfal Glades|mapid=1420|x=36.6|y=68.5|era=1|note=Meven Korgal stands at the south end of the Scarlet farm. Careful: He is flanked by two Scarlet guards, one a convert and the other an initiate, who may join the fight. Collect Scarlet Crusade Documents from Meven Korgal
turnin|The Red Messenger|qid=382|npc=Executor Arren|map=Tirisfal Glades|mapid=1420|x=32.1|y=66
accept|Vital Intelligence|qid=383|npc=Executor Arren|map=Tirisfal Glades|mapid=1420|x=32.1|y=66
accept|The Adventurer|qid=96656|npc=Executor Arren|map=Tirisfal Glades|mapid=1420|x=32.1|y=66
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=31|y=66.1|class=PRIEST|note=Dark Cleric Duesten, the priest trainer in the church, sends you to Dark Cleric Beryl in Brill. Train Lesser Heal (Rank 2) from him now: the wounded guard Beryl sends you to needs it.
accept|In Favor of Darkness|qid=5651|npc=Dark Cleric Duesten|map=Tirisfal Glades|mapid=1420|x=31|y=66.1|note=Dark Cleric Duesten: for Dark Cleric Beryl in Brill|class=PRIEST
accept|A Rogue's Deal|qid=8|npc=Calvin Montague|map=Tirisfal Glades|mapid=1420|x=38.1|y=56.8|note=Leave Deathknell by the road north-east. Calvin Montague stands by the farmhouse at the Solliden Farmstead; Deathguard Simmer stands by the road just past it.
accept|Fields of Grief|qid=365|npc=Deathguard Simmer|map=Tirisfal Glades|mapid=1420|x=40.8|y=54.2
goto|Decrepit Darkhound|map=Tirisfal Glades|mapid=1420|x=40|y=54|era=1|radius=30|note=Top up here to level 6 before the pumpkins: the Tirisfal Farmers and Scarlet Warriors in the fields are 6-7. The Decrepit Darkhounds (5-6) roam the hills just east of the farm.
level|6|note=grind on Decrepit Darkhound
complete|Fields of Grief|qid=365|map=Tirisfal Glades|mapid=1420|x=37.3|y=50.7|era=1|note=The pumpkins grow in the Scarlet-held fields just north-west of the farmhouse. Careful: Farmers stand close to the pumpkins, so you can pull more than one at once. Scarlet mobs are found around the edges of the farm and a bit to the northwest. Farmer Solliden (8, rare) walks the field. Collect 10 Tirisfal Pumpkin
accept|Gordo's Task|qid=5481|npc=Gordo|map=Tirisfal Glades|mapid=1420|x=53.4|y=52.4|note=Gordo, the big abomination, walks the road from here east past Cold Hearth Manor almost to Brill, and back: if he isn't at the arrow, follow the road east until you meet him. The Gloom Weed grows along the road around him.
complete|Gordo's Task|qid=5481|map=Tirisfal Glades|mapid=1420|x=43.1|y=54.7|era=1|note=Collect 3 Gloom Weed
accept|A Putrid Task|qid=404|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5|note=Deathguard Dillinger and Deathguard Bartholomew stand at the west end of Brill, where the road from Solliden comes in.
accept|Sticks and Bones|qid=86784|npc=Deathguard Bartholomew|map=Tirisfal Glades|mapid=1420|x=58.5|y=51.4|era=1|note=Deathguard Bartholomew, beside Dillinger
turnin|Gordo's Task|qid=5481|npc=Junior Apothecary Holland|map=Tirisfal Glades|mapid=1420|x=58.3|y=50.3|note=Holland walks around the north side of Brill, a few steps from Dillinger. Junior Apothecary Holland walks around Brill: look inside the circle on the map
accept|Doom Weed|qid=5482|npc=Junior Apothecary Holland|map=Tirisfal Glades|mapid=1420|x=58.3|y=50.3
complete|Sticks and Bones|qid=86784|map=Tirisfal Glades|mapid=1420|x=56.5|y=53.5|era=1|note=The Dry Branches lie on the ground around the south-west edge of Brill. Collect 6 Dry Branch
turnin|The Adventurer|qid=96656|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Eleanor camps just south-west of town. With a profession learned, she also offers its Camping 101, which its trainer takes: in Brill, east of Brill for fishing, at Linnea's camp, or in the Undercity in the next guide.
accept|The Great Outdoors|qid=96607|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4
complete|The Great Outdoors|qid=96607|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.5|era=1|note=Sit near the campfire (Optional); Gain the Boosted Rest buff: /sit by her campfire until you get Boosted Rest
turnin|The Great Outdoors|qid=96607|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4
accept|Camping 101: Cooking|qid=96658|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4
turnin|Sticks and Bones|qid=86784|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4
accept|Camping 101: First Aid|qid=97955|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Nurse Neela takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile. Eleanor: for Nurse Neela
accept|Camping 101: Enchanting|qid=97953|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Vance Undergloom takes it once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile. Eleanor: for Vance Undergloom
accept|Camping 101: Herbalism|qid=97957|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Faruza takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile. Eleanor: for Faruza
accept|Camping 101: Alchemy|qid=97951|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Carolai Anise takes it once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile. Eleanor: for Carolai Anise
accept|Camping 101: Skinning|qid=97960|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Rand Rhobart takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile. Eleanor: for Rand Rhobart
accept|Camping 101: Leatherworking|qid=97958|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Shelene Rhobart takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile. Eleanor: for Shelene Rhobart
accept|Camping 101: Tailoring|qid=97961|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Bowen Brisboise takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile. Eleanor: for Bowen Brisboise
accept|Camping 101: Mining|qid=97959|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Eleanor: for Brom Killian
accept|Camping 101: Blacksmithing|qid=97952|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Eleanor: for Basil Frye
accept|Camping 101: Engineering|qid=97954|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Eleanor: for Graham Van Talen
accept|Camping 101: Fishing|qid=97956|npc=Eleanor Shackleton|map=Tirisfal Glades|mapid=1420|x=57.2|y=55.4|note=Clyde Kellen takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile. Eleanor: for Clyde Kellen
turnin|Fields of Grief|qid=365|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Apothecary Johaan is in the apothecary's house on the west side of the square, Executor Zygand in front of the inn with the Wanted poster beside him, Magistrate Sevren in the town hall on the square's north side. The inn comes last, in one go. Apothecary Johaan, inside
accept|Fields of Grief|qid=407|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3
accept|A New Plague|qid=367|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3
turnin|Continue Your Training|qid=91209|npc=Shari Stilwell|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6|note=Shari Stilwell, the Paladin trainer|class=PALADIN
turnin|Vital Intelligence|qid=383|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9|note=Executor Zygand, in front of the inn
accept|At War With The Scarlet Crusade|qid=427|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
accept|Discipline|qid=99134|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
accept|Patience|qid=99141|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
accept|Graverobbers|qid=358|npc=Magistrate Sevren|map=Tirisfal Glades|mapid=1420|x=61.1|y=50.8|note=Magistrate Sevren, in the town hall
complete|Camping 101: Herbalism|qid=97957|map=Tirisfal Glades|mapid=1420|x=59.8|y=52.1|era=1|note=Raise your herbalism skill to 20
turnin|Camping 101: Herbalism|qid=97957|npc=Faruza|map=Tirisfal Glades|mapid=1420|x=59.7|y=52.1|note=Faruza, beside Johaan: Camping 101: Herbalism
complete|Camping 101: Alchemy|qid=97951|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.2|era=1|note=Raise your alchemy skill to 20
turnin|Camping 101: Alchemy|qid=97951|npc=Carolai Anise|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Carolai Anise, beside Johaan: Camping 101: Alchemy
accept|That Shadowvale Green Elixir|qid=95314|npc=Carolai Anise|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=From level 7 Carolai Anise, beside Johaan in the apothecary's house, offers her elixir quest; below 7 it waits for the next Brill visit. Carolai Anise, beside Johaan; inside
goto|Brill|map=Tirisfal Glades|mapid=1420|x=60.6|y=52|era=1|radius=30|note=Use the Executor's Motivator on five idle Deathguards around town
complete|Discipline|qid=99134|map=Tirisfal Glades|mapid=1420|x=60.6|y=52|era=1|note=Use Executor's Motivator; Motivate 5 Deathguards
turnin|Discipline|qid=99134|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
home|Gallows' End Tavern|npc=Innkeeper Renee|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.1|note=Everything here is inside the inn, through its door on the south side: Innkeeper Renee at the bar, William Pickman at the north end of the ground floor, the Captured Scarlet Zealot in the cellar under that end, and Cain Firesong (mages), Dark Cleric Beryl (priests), Rupert Boch (warlocks) and Marion Call (rogues) upstairs: take the stairs inside, the arrow cannot tell the floors apart.
turnin|A Rogue's Deal|qid=8|npc=Innkeeper Renee|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.1
train|Train at your class trainer|npc=William Pickman|map=Tirisfal Glades|mapid=1420|x=61.7|y=51.4|note=William Pickman, at the inn's north end: Camping 101 asks you to learn it
complete|Camping 101: Cooking|qid=96658|map=Tirisfal Glades|mapid=1420|x=61.8|y=51.5|era=1|note=William Pickman
turnin|Camping 101: Cooking|qid=96658|npc=William Pickman|map=Tirisfal Glades|mapid=1420|x=61.7|y=51.4
goto|The cellar stairs|map=Tirisfal Glades|mapid=1420|x=61.7|y=51.5|era=1|radius=30|note=The Captured Scarlet Zealot is in the cellar under the inn's north end. The stairs down start at the west side of that end: go down them, then turn east to him.
turnin|Fields of Grief|qid=407|npc=Captured Scarlet Zealot|map=Tirisfal Glades|mapid=1420|x=61.9|y=51.3|note=Back up from the cellar: Cain Firesong (mages), Dark Cleric Beryl (priests), Rupert Boch (warlocks) and Marion Call (rogues) are upstairs, Austil de Mon (warriors) on the ground floor; take the stairs inside, the arrow cannot tell the floors apart. The Captured Scarlet Zealot, in the inn's cellar
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=61.7|y=52|note=The Brill trainers are in the inn (Austil de Mon downstairs, the rest upstairs); Shari Stilwell, the Paladin trainer, by the square
turnin|In Favor of Darkness|qid=5651|npc=Dark Cleric Beryl|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.1|note=Dark Cleric Beryl, upstairs|class=PRIEST
accept|Garments of Darkness|qid=5650|npc=Dark Cleric Beryl|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.1|class=PRIEST
complete|Camping 101: First Aid|qid=97955|map=Tirisfal Glades|mapid=1420|x=61.8|y=52.8|era=1|note=Raise your first aid skill to 20
turnin|Camping 101: First Aid|qid=97955|npc=Nurse Neela|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.8|note=Nurse Neela, by the bar: Camping 101: First Aid
complete|Camping 101: Enchanting|qid=97953|map=Tirisfal Glades|mapid=1420|x=61.8|y=51.6|era=1|note=Raise your enchanting skill to 20
turnin|Camping 101: Enchanting|qid=97953|npc=Vance Undergloom|map=Tirisfal Glades|mapid=1420|x=61.7|y=51.6|note=Vance Undergloom: Camping 101: Enchanting
accept|The Haunted Mills|qid=362|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3|note=Still in the inn: from level 7 Coleman Farthing on the ground floor and Gretchen Dedmar upstairs offer their quests; below 7 they wait for the next Brill visit. Coleman Farthing, in the inn
accept|Deaths in the Family|qid=354|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3
accept|The Chill of Death|qid=375|npc=Gretchen Dedmar|map=Tirisfal Glades|mapid=1420|x=61.8|y=52.7|note=Gretchen Dedmar, upstairs
complete|Patience|qid=99141|map=Tirisfal Glades|mapid=1420|x=65.2|y=60.3|era=1|note=Follow the road south-east from Brill past the zeppelin towers. Linnea, Kristof and Shelene Rhobart camp by the road. Collect Kristof's Report: Ask Deathguard Kristof for his report
accept|Hides for the Forsaken|qid=97558|npc=Shelene Rhobart|map=Tirisfal Glades|mapid=1420|x=65.3|y=60.1
accept|Rear Guard Patrol|qid=356|npc=Deathguard Linnea|map=Tirisfal Glades|mapid=1420|x=65.4|y=60.2
complete|Camping 101: Skinning|qid=97960|map=Tirisfal Glades|mapid=1420|x=65.6|y=60|era=1|note=Raise your skinning skill to 20
turnin|Camping 101: Skinning|qid=97960|npc=Rand Rhobart|map=Tirisfal Glades|mapid=1420|x=65.5|y=60|note=Rand Rhobart, beside Shelene Rhobart: Camping 101: Skinning
complete|Camping 101: Leatherworking|qid=97958|map=Tirisfal Glades|mapid=1420|x=65.4|y=60.1|era=1|note=Raise your leatherworking skill to 20
turnin|Camping 101: Leatherworking|qid=97958|npc=Shelene Rhobart|map=Tirisfal Glades|mapid=1420|x=65.3|y=60.1|note=Shelene Rhobart: Camping 101: Leatherworking
complete|Patience|qid=99141|map=Tirisfal Glades|mapid=1420|x=58.2|y=51.5|era=1|note=Back up the road and through Brill to its west end. Collect Dillinger's Report: Ask Deathguard Dillinger for his report
complete|A Putrid Task|qid=404|map=Tirisfal Glades|mapid=1420|x=56.1|y=49.9|era=1|note=Rotting Dead and Ravaged Corpses shamble through the fields just west of Brill; Decrepit Darkhounds roam there and on west along the road toward Gordo. Johaan wants their blood, Shelene Rhobart their hides. Collect 7 Putrid Claw from Rotting Dead
complete|A New Plague|qid=367|map=Tirisfal Glades|mapid=1420|x=51.1|y=50.5|era=1|note=Collect 5 Darkhound Blood from Decrepit Darkhound
complete|Hides for the Forsaken|qid=97558|map=Tirisfal Glades|mapid=1420|x=51.1|y=50.5|era=1|note=Collect 6 Darkhound Hide from Decrepit Darkhound
complete|Camping 101: Tailoring|qid=97961|map=Tirisfal Glades|mapid=1420|x=52.6|y=55.5|era=1|note=Raise your tailoring skill to 20
turnin|Camping 101: Tailoring|qid=97961|npc=Bowen Brisboise|map=Tirisfal Glades|mapid=1420|x=52.5|y=55.6|note=Bowen Brisboise, by the road west of Brill: Camping 101: Tailoring
complete|Patience|qid=99141|map=Tirisfal Glades|mapid=1420|x=53.8|y=53.1|era=1|note=Gordo walks the long road west of Brill, past Cold Hearth Manor, and back: the arrow follows his road west until you meet him. Collect Gordo's Report: Ask Gordo for his report
accept|A Rogue's Deal|qid=590|npc=Calvin Montague|map=Tirisfal Glades|mapid=1420|x=38.1|y=56.8|note=Calvin Montague stands by the farmhouse at the Solliden Farmstead, on the way to the Crusader's Outpost. Calvin Montague, by the farmhouse: talk to him for the duel; he offers it once Innkeeper Renee has his letter
complete|A Rogue's Deal|qid=590|map=Tirisfal Glades|mapid=1420|x=38.2|y=56.8|era=1|note=Calvin Montague: Beat Calvin Montague in the duel
turnin|A Rogue's Deal|qid=590|npc=Calvin Montague|map=Tirisfal Glades|mapid=1420|x=38.1|y=56.8
complete|At War With The Scarlet Crusade|qid=427|map=Tirisfal Glades|mapid=1420|x=34.1|y=51.4|era=1|note=Scarlet Warriors guard the outpost north-west of the pumpkin fields. Bareth Dawnstone is held inside: talk to him and stay with him until he is out. Careful: Scarlet Warriors are level 6-7 and not elite. Once their health falls to 15% they run off to bring help, so more of them may join the fight. Kill 10 Scarlet Warrior
accept|Seeking Refuge|qid=99144|npc=Bareth Dawnstone|map=Tirisfal Glades|mapid=1420|x=31.8|y=45.9|era=1|note=Bareth Dawnstone, on the top floor
goto|Crusader's Outpost|map=Tirisfal Glades|mapid=1420|x=32|y=46.3|era=1|radius=30|note=Escort Bareth Dawnstone out of the outpost
complete|Seeking Refuge|qid=99144|note=Escort Bareth Dawnstone out of Crusader's Outpost
turnin|A Putrid Task|qid=404|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5|note=Back east along the road to Brill. Cain Firesong (mages), Dark Cleric Beryl (priests), Rupert Boch (warlocks) and Marion Call (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart.
accept|The Mills Overrun|qid=426|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5
turnin|A New Plague|qid=367|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Apothecary Johaan, inside
accept|A New Plague|qid=368|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3
accept|That Shadowvale Green Elixir|qid=95314|npc=Carolai Anise|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Carolai Anise, beside Johaan; inside
turnin|Seeking Refuge|qid=99144|npc=Shari Stilwell|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6
turnin|At War With The Scarlet Crusade|qid=427|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
accept|At War With The Scarlet Crusade|qid=370|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
turnin|Patience|qid=99141|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
accept|Proof of Demise|qid=374|npc=Deathguard Burgess|map=Tirisfal Glades|mapid=1420|x=60.8|y=52
note|Buy Coarse Thread from Abigail Shiel|map=Tirisfal Glades|mapid=1420|x=60.9|y=52.5|note=Coarse Thread from Abigail Shiel, for Gretchen
accept|The Haunted Mills|qid=362|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3|note=Coleman Farthing, in the inn
accept|Deaths in the Family|qid=354|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3
accept|The Chill of Death|qid=375|npc=Gretchen Dedmar|map=Tirisfal Glades|mapid=1420|x=61.8|y=52.7|note=Gretchen Dedmar, upstairs
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=61.9|y=52.5
complete|Garments of Darkness|qid=5650|map=Tirisfal Glades|mapid=1420|x=59.2|y=46.5|era=1|note=Deathguard Kel kneels by the north gate of Brill's graveyard, on your way north. Cast Lesser Heal (Rank 2) on him, then Power Word: Fortitude: Fortitude first does not count. Kill Deathguard Kel: Heal and fortify Deathguard Kel|class=PRIEST
complete|The Chill of Death|qid=375|map=Tirisfal Glades|mapid=1420|x=60.5|y=43.1|era=1|note=Greater Duskbats (6-7) fly over the fields around Brill and along the road north: Gretchen wants their pelts, Shelene Rhobart their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder. The Doom Weed grows in the graveyard fields just north of Brill, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor. The Rot Hide Mongrels hold the hills further north, around Garren's Haunt. Leave Maggot Eye (level 11) in his hut for now: the guide comes back for him after Agamand Mills. The Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for Shelene Rhobart. Straight north of Brill the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by. Collect 5 Duskbat Pelt from Vampiric Duskbat
complete|Hides for the Forsaken|qid=97558|map=Tirisfal Glades|mapid=1420|x=60.5|y=43.1|era=1|note=Collect 8 Duskbat Wing Membrane from Greater Duskbat; Collect 3 Vile Fin Murloc Skin from Vile Fin Muckdweller
complete|Doom Weed|qid=5482|map=Tirisfal Glades|mapid=1420|x=58.6|y=41.4|era=1|note=Collect 10 Doom Weed
complete|Graverobbers|qid=358|map=Tirisfal Glades|mapid=1420|x=57.7|y=41.9|era=1|note=Kill 8 Rot Hide Graverobber; Collect 8 Embalming Ichor from Rot Hide Graverobber; Kill 5 Rot Hide Mongrel: Rot Hide Mongrel walks around Garren's Haunt: look inside the circle on the map
complete|A New Plague|qid=368|map=Tirisfal Glades|mapid=1420|x=60.8|y=28.4|era=1|note=Collect 5 Vile Fin Scale from Vile Fin Puddlejumper
turnin|Doom Weed|qid=5482|npc=Junior Apothecary Holland|map=Tirisfal Glades|mapid=1420|x=59.2|y=46.8|note=Cain Firesong (mages), Dark Cleric Beryl (priests), Rupert Boch (warlocks) and Marion Call (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart. Junior Apothecary Holland walks around Brill: look inside the circle on the map
accept|Tomb Weed|qid=99142|npc=Junior Apothecary Holland|map=Tirisfal Glades|mapid=1420|x=59.2|y=46.8
turnin|A New Plague|qid=368|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Apothecary Johaan, inside
accept|A New Plague|qid=369|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3
accept|A Second Home|qid=91282|npc=Shari Stilwell|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6|note=Shari Stilwell, the Paladin trainer: A Second Home, to Bandarion Keep|class=PALADIN
turnin|Graverobbers|qid=358|npc=Magistrate Sevren|map=Tirisfal Glades|mapid=1420|x=61.1|y=50.8|note=Magistrate Sevren, inside
accept|Forsaken Duties|qid=359|npc=Magistrate Sevren|map=Tirisfal Glades|mapid=1420|x=61.1|y=50.8
note|Buy Coarse Thread from Abigail Shiel|map=Tirisfal Glades|mapid=1420|x=60.9|y=52.5|note=Coarse Thread from Abigail Shiel, for Gretchen
turnin|The Chill of Death|qid=375|npc=Gretchen Dedmar|map=Tirisfal Glades|mapid=1420|x=61.8|y=52.7|note=Gretchen Dedmar, upstairs
turnin|Garments of Darkness|qid=5650|npc=Dark Cleric Beryl|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.1|note=Dark Cleric Beryl, upstairs: the Acolyte's Sacrificial Robes|class=PRIEST
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.1
accept|The Argent Emissary|qid=96895|npc=Deathguard Terrence|map=Tirisfal Glades|mapid=1420|x=61.4|y=53.4|era=1|note=From level 10 Deathguard Terrence offers The Argent Emissary: Hadric Harlson waits at Linnea's camp, the next stop. Below 10 it waits for the Brill visit after Agamand Mills.
turnin|Forsaken Duties|qid=359|npc=Deathguard Linnea|map=Tirisfal Glades|mapid=1420|x=65.4|y=60.2|note=Follow the road south-east from Brill past the zeppelin towers.
accept|Return to the Magistrate|qid=360|npc=Deathguard Linnea|map=Tirisfal Glades|mapid=1420|x=65.4|y=60.2
turnin|Hides for the Forsaken|qid=97558|npc=Shelene Rhobart|map=Tirisfal Glades|mapid=1420|x=65.3|y=60.1
turnin|The Argent Emissary|qid=96895|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61|note=Hadric Harlson stands at the camp beside Linnea.
accept|The Cult of the Damned|qid=96897|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61
accept|Remnants of War|qid=96898|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61
turnin|Return to the Magistrate|qid=360|npc=Magistrate Sevren|map=Tirisfal Glades|mapid=1420|x=61.1|y=50.8|note=Back up the road to Brill, on the way north-west to Agamand Mills. The Wanted poster for Maggot Eye stands beside Executor Zygand, in front of the inn. Inside
accept|WANTED: Maggot Eye|qid=398|npc=Wanted!|map=Tirisfal Glades|mapid=1420|x=60.6|y=51.6|why=Starts at an object: Wanted!|note=The Wanted poster beside Zygand
complete|The Haunted Mills|qid=362|map=Tirisfal Glades|mapid=1420|x=47.2|y=40|era=1|note=Follow the road north-west to Agamand Mills. Devlin Agamand walks the graveyard south of the mills; Nissa, Gregor and Thurman Agamand haunt the mills themselves. Rattlecage and Cracked Skull Soldiers drop the ribs, Darkeye Bonecasters the skulls, and any of them may drop A Letter to Yvette. Careful: Rotting undead and Darkeye Bonecasters near the Agamands can join a fight as adds. Collect Devlin's Remains from Devlin Agamand
complete|The Mills Overrun|qid=426|map=Tirisfal Glades|mapid=1420|x=45.8|y=40.4|era=1|note=Collect 5 Notched Rib from Rattlecage Soldier; Collect 3 Blackened Skull from Darkeye Bonecaster
complete|Deaths in the Family|qid=354|map=Tirisfal Glades|mapid=1420|x=49.7|y=36.3|era=1|note=Collect Nissa's Remains from Nissa Agamand: Nissa Agamand; upstairs; Collect Thurman's Remains from Thurman Agamand; Collect Gregor's Remains from Gregor Agamand
accept|A Letter Undelivered|qid=361|note=Only if the letter dropped
complete|WANTED: Maggot Eye|qid=398|map=Tirisfal Glades|mapid=1420|x=58.7|y=30.8|era=1|note=On the way back to Brill, Garren's Haunt is the Rot Hide camp on the hill east of the mills, south of the shore. Maggot Eye stands in the hut. Careful: Maggot Eye is level 11 and gnoll guards stand outside the hut and can join the fight: clear them one at a time first. If you slip past them and fight him inside, he fights alone. Collect Maggot Eye's Paw from Maggot Eye: Maggot Eye's Paw; inside
turnin|WANTED: Maggot Eye|qid=398|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9|note=Cain Firesong (mages), Dark Cleric Beryl (priests), Rupert Boch (warlocks) and Marion Call (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart. Executor Zygand, in front of the inn
turnin|The Mills Overrun|qid=426|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5
accept|Ulag the Cleaver|qid=1819|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5|class=WARRIOR
turnin|The Haunted Mills|qid=362|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3|note=Coleman Farthing, in the inn
turnin|Deaths in the Family|qid=354|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3
accept|Speak with Sevren|qid=355|npc=Coleman Farthing|map=Tirisfal Glades|mapid=1420|x=61.7|y=52.3
turnin|A Letter Undelivered|qid=361|npc=Yvette Farthing|map=Tirisfal Glades|mapid=1420|x=61.5|y=52.6|note=Yvette Farthing, in the inn
accept|Speak with Anastasia|qid=1881|npc=Cain Firesong|map=Tirisfal Glades|mapid=1420|x=61.9|y=52.5|note=Cain Firesong: Anastasia Hartwell in the Undercity takes it|class=MAGE
accept|Halgar's Summons|qid=1478|npc=Ageron Kargal|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.7|note=Ageron Kargal: Carendin Halgar in the Undercity takes it|class=WARLOCK
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=61.6|y=52.4
turnin|Speak with Sevren|qid=355|npc=Magistrate Sevren|map=Tirisfal Glades|mapid=1420|x=61.1|y=50.8|note=Magistrate Sevren, in the town hall
accept|The Argent Emissary|qid=96895|npc=Deathguard Terrence|map=Tirisfal Glades|mapid=1420|x=61.4|y=53.4|era=1|note=Deathguard Terrence, if you were below 10 on the last Brill visit
note|Click Mausoleum Trigger|map=Tirisfal Glades|mapid=1420|x=59.2|y=48.5|era=1|class=WARRIOR|note=Ulag the Cleaver waits in the mausoleum on the hill just north of town, and the gate's trigger lets him out.
complete|Ulag the Cleaver|qid=1819|map=Tirisfal Glades|mapid=1420|x=59.5|y=48.3|era=1|note=Kill Ulag the Cleaver|class=WARRIOR
turnin|Ulag the Cleaver|qid=1819|npc=Deathguard Dillinger|map=Tirisfal Glades|mapid=1420|x=58.1|y=51.5|note=Deathguard Dillinger: Defensive Stance|class=WARRIOR
note|Get the flight path at Undercity|npc=Michael Garrett|map=Undercity|mapid=1458|x=63.1|y=48.5|class=WARLOCK|note=Walk south from Brill to the Ruins of Lordaeron and down into the Undercity. Carendin Halgar stands in the Magic Quarter. The Scarlet camp is just west of the ruins.
turnin|Halgar's Summons|qid=1478|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.6|y=26.4|note=Carendin Halgar: he offers Creature of the Void only once this is handed in|class=WARLOCK
accept|Creature of the Void|qid=1473|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.6|y=26.4|class=WARLOCK
note|Get the flight path at Undercity|npc=Michael Garrett|map=Undercity|mapid=1458|x=63.5|y=48.2|class=MAGE|note=Walk south from Brill to the Ruins of Lordaeron and down into the Undercity. Anastasia Hartwell stands in the Magic Quarter. The Scarlet camp is just west of the ruins.
turnin|Speak with Anastasia|qid=1881|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=84.7|y=10.4|class=MAGE
accept|The Balnir Farmstead|qid=1882|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=84.7|y=10.4|class=MAGE
goto|The Scarlet camp|map=Tirisfal Glades|mapid=1420|x=51.7|y=67.6|era=1|radius=30|class=MAGE,WARLOCK
complete|Proof of Demise|qid=374|map=Tirisfal Glades|mapid=1420|x=52|y=68.1|era=1|note=Follow the road south-west from Brill to the Scarlet Crusade camp. Captain Perrine stands at its south end; every Scarlet there can drop a ring. Collect 10 Scarlet Insignia Ring from Scarlet Zealot
complete|At War With The Scarlet Crusade|qid=370|map=Tirisfal Glades|mapid=1420|x=52|y=68.1|era=1|note=Kill 3 Scarlet Zealot: Scarlet Zealot walks around here: look inside the circle on the map; Kill 3 Scarlet Missionary; Kill Captain Perrine
complete|Creature of the Void|qid=1473|map=Tirisfal Glades|mapid=1420|x=51.1|y=67.6|era=1|note=Perrine's Chest stands beside Captain Perrine at the camp's south end. Collect Egalin's Grimoire from Perrine's Chest|class=WARLOCK
turnin|At War With The Scarlet Crusade|qid=370|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
accept|At War With The Scarlet Crusade|qid=371|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
turnin|Proof of Demise|qid=374|npc=Deathguard Burgess|map=Tirisfal Glades|mapid=1420|x=60.8|y=52
turnin|The Argent Emissary|qid=96895|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61|note=Hadric Harlson stands at Deathguard Linnea's camp, on the road to the cult's farm.
accept|The Cult of the Damned|qid=96897|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61
accept|Remnants of War|qid=96898|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61
complete|Rear Guard Patrol|qid=356|map=Tirisfal Glades|mapid=1420|x=74.2|y=62.8|era=1|note=Follow the road east past the cult's farm. Bleeding Horrors and Wandering Spirits haunt the graves on the east side of the farmstead, where the Tomb Weed grows: Linnea wants eight of each. The Scarlet Friars camp just north-east of the graves; Captain Vachon stands among them. The spiders lurk in the woods at the far east end of the glades. Careful: Riptear (13) is elite and prowls west and north of the Scarlet Friars' camp: watch for him before you pull. Kill 8 Bleeding Horror; Kill 8 Wandering Spirit
complete|Tomb Weed|qid=99142|map=Tirisfal Glades|mapid=1420|x=74.5|y=62|era=1|note=Collect 5 Tomb Weed
complete|The Balnir Farmstead|qid=1882|map=Tirisfal Glades|mapid=1420|x=77.3|y=61.7|era=1|note=Collect Balnir Snapdragons: Balnir Snapdragons, in the farmstead's garden|class=MAGE
complete|At War With The Scarlet Crusade|qid=371|map=Tirisfal Glades|mapid=1420|x=76.1|y=57.2|era=1|note=Kill 5 Scarlet Friar; Kill Captain Vachon
complete|A New Plague|qid=369|map=Tirisfal Glades|mapid=1420|x=82.4|y=54.8|era=1|note=Collect 4 Vicious Night Web Spider Venom from Vicious Night Web Spider
complete|Remnants of War|qid=96898|map=Tirisfal Glades|mapid=1420|x=68.2|y=64.6|era=1|note=On the way back west, the Cult of the Damned holds the farm just south-east of Deathguard Linnea's camp. The Necrotic Crystal Fragments lie on the ground among the cultists, and the cultists carry some too. Careful: the cultists (10-12) stand close together and the Neophytes cast: pull one at a time from the edge of the farm. Collect 12 Necrotic Crystal Fragment from Naxxramas Crystal Fragment
complete|The Cult of the Damned|qid=96897|map=Tirisfal Glades|mapid=1420|x=68.2|y=64.6|era=1|note=Kill 8 Dark Enforcer; Kill 8 Dark Neophyte
turnin|The Cult of the Damned|qid=96897|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61
turnin|Remnants of War|qid=96898|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61
accept|Bandarion Keep|qid=96899|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61
turnin|Rear Guard Patrol|qid=356|npc=Deathguard Linnea|map=Tirisfal Glades|mapid=1420|x=65.4|y=60.2
turnin|A New Plague|qid=369|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Back up the road to Brill. Cain Firesong (mages), Dark Cleric Beryl (priests), Rupert Boch (warlocks) and Marion Call (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart. Apothecary Johaan, inside
accept|A New Plague|qid=492|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3
accept|Delivery to Silverpine Forest|qid=445|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Apothecary Johaan: for Renferrel at the Sepulcher
turnin|At War With The Scarlet Crusade|qid=371|npc=Executor Zygand|map=Tirisfal Glades|mapid=1420|x=60.5|y=51.9
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6
turnin|A New Plague|qid=492|npc=Captured Mountaineer|map=Tirisfal Glades|mapid=1420|x=61.9|y=51.3|note=The Captured Mountaineer, in the inn's cellar
turnin|Tomb Weed|qid=99142|npc=Junior Apothecary Holland|map=Tirisfal Glades|mapid=1420|x=58.3|y=50.3|note=Junior Apothecary Holland walks around Brill: look inside the circle on the map
complete|Camping 101: Fishing|qid=97956|map=Tirisfal Glades|mapid=1420|x=67.1|y=50.9|era=1|note=Raise your fishing skill to 20
turnin|Camping 101: Fishing|qid=97956|npc=Clyde Kellen|map=Tirisfal Glades|mapid=1420|x=67.1|y=50.9|note=Clyde Kellen, east of Brill: Camping 101: Fishing
turnin|Bandarion Keep|qid=96899|npc=Leonid Barthalomew the Revered|map=Tirisfal Glades|mapid=1420|x=22|y=44.8|note=North-west from Brill past Agamand Mills to the Whispering Forest. Leonid stands just north of Hilda the Breaker's camp. Hilda the Breaker and Ephram Barbaro camp at the forest's edge just south of Leonid. Every class can take both quests once A Righteous Cause is handed in (level 10). They send you into the cellar under Shadowvale, the next stop.
accept|A Righteous Cause|qid=96896|npc=Leonid Barthalomew the Revered|map=Tirisfal Glades|mapid=1420|x=22|y=44.8
turnin|A Righteous Cause|qid=96896|npc=Leonid Barthalomew the Revered|map=Tirisfal Glades|mapid=1420|x=22|y=44.8|note=Listen to Leonid and Danitha Morr, then talk to him again
accept|As Above, So Below|qid=99152|npc=Hilda the Breaker|map=Tirisfal Glades|mapid=1420|x=21.8|y=47.1
accept|The One That Got Away|qid=99153|npc=Ephram Barbaro|map=Tirisfal Glades|mapid=1420|x=20.1|y=46.6
turnin|A Second Home|qid=91282|npc=Breton Samuels|map=Tirisfal Glades|mapid=1420|x=21.8|y=45.4|class=PALADIN|note=Breton Samuels waits at the keep's gate beside Leonid.
accept|Murlocs at the Gates|qid=91285|npc=Breton Samuels|map=Tirisfal Glades|mapid=1420|x=21.8|y=45.4|class=PALADIN
complete|Murlocs at the Gates|qid=91285|map=Tirisfal Glades|mapid=1420|x=25.6|y=45|era=1|note=The Vile Fin murlocs lurk on the bluffs just east of the keep and in the camps around the lake to the south-west, on the way down to Shadowvale. Kill 8 Vile Fin Attacker: Vile Fin Attackers; Kill 8 Vile Fin Seer: Vile Fin Seers|class=PALADIN
goto|the basement under the ruined house|map=Tirisfal Glades|mapid=1420|x=12.9|y=65.7|era=1|radius=30|note=Shadowvale is the hollow at the west edge of the glades, south-west of the Whispering Forest. Go down into the big basement under the ruined house (only a floor and a few pillars left, not the two-storey house): the bottles lie on its floor among the Shadowvale Lurchers and Mystics.
complete|That Shadowvale Green Elixir|qid=95314|map=Tirisfal Glades|mapid=1420|x=11.8|y=66.5|era=1|note=Collect 8 Bottle of Whispering Elixir from Bottle: Below ground
complete|The One That Got Away|qid=99153|map=Tirisfal Glades|mapid=1420|x=9.7|y=69.4|era=1|note=Collect Glowing Crystal Fragment: the Glowing Crystal Fragment, at the basement's south end
complete|As Above, So Below|qid=99152|map=Tirisfal Glades|mapid=1420|x=9.8|y=69.7|era=1|note=Collect 6 Faintly Glowing Bone from Shadowvale Lurcher: the Shadowvale Lurchers and Mystics drop the bones; below ground
turnin|The One That Got Away|qid=99153|npc=Ephram Barbaro|map=Tirisfal Glades|mapid=1420|x=20.1|y=46.6|note=Back up to the forest's edge south of the keep's gate: Hilda the Breaker and Ephram Barbaro take the bones and the crystal.
turnin|As Above, So Below|qid=99152|npc=Hilda the Breaker|map=Tirisfal Glades|mapid=1420|x=21.8|y=47.1
turnin|Murlocs at the Gates|qid=91285|npc=Breton Samuels|map=Tirisfal Glades|mapid=1420|x=21.8|y=45.4|class=PALADIN|note=Ephram Barbaro and Hilda the Breaker at the forest's edge, Breton Samuels at the gate, Jorin Croge and Ander Solliden nearby, Danitha Morr inside.
accept|Touring the Grounds|qid=91294|npc=Breton Samuels|map=Tirisfal Glades|mapid=1420|x=21.8|y=45.4|class=PALADIN
complete|Touring the Grounds|qid=91294|map=Tirisfal Glades|mapid=1420|x=21.8|y=47.1|note=Talk to Hilda the Breaker; Talk to Jorin Croge; Talk to Ander Solliden|class=PALADIN
turnin|Touring the Grounds|qid=91294|npc=Danitha Morr|map=Tirisfal Glades|mapid=1420|x=22|y=44.7|note=Danitha Morr, inside the keep|class=PALADIN
note|Get the flight path at Undercity|npc=Michael Garrett|map=Undercity|mapid=1458|x=63.1|y=48.5|class=PRIEST|note=The Undercity is under the Ruins of Lordaeron, beside the zeppelin towers. Carendin Halgar is in the Magic Quarter: use the Runes of Summoning on the summoning circle beside him and defeat the voidwalker. Aelthalyste is in the War Quarter. Anastasia Hartwell is in the Magic Quarter too.
turnin|Creature of the Void|qid=1473|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.6|y=26.4|class=WARLOCK
accept|The Binding|qid=1471|npc=Carendin Halgar|map=Undercity|mapid=1458|x=84.6|y=26.4|class=WARLOCK
note|Use Runes of Summoning|map=Undercity|mapid=1458|x=86.6|y=27.1|era=1|class=WARLOCK
complete|The Binding|qid=1471|map=Undercity|mapid=1458|x=86.6|y=27.1|era=1|note=Kill Summoned Voidwalker|class=WARLOCK
turnin|The Binding|qid=1471|npc=Carendin Halgar|map=Undercity|mapid=1458|x=85.2|y=26.1|note=Carendin Halgar: Summon Voidwalker|class=WARLOCK
turnin|Touch of Weakness|qid=5658|npc=Aelthalyste|map=Undercity|mapid=1458|x=49.2|y=18.5|note=Aelthalyste: Touch of Weakness|class=PRIEST
turnin|The Balnir Farmstead|qid=1882|npc=Anastasia Hartwell|map=Undercity|mapid=1458|x=84.7|y=10.4|note=Anastasia Hartwell: The Balnir Farmstead|class=MAGE
goto|Brill|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.2|era=1|radius=30|class=PRIEST,MAGE,WARLOCK
turnin|That Shadowvale Green Elixir|qid=95314|npc=Carolai Anise|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Carolai Anise, inside
note|The next guide walks south from Brill into Silverpine Forest.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_03_SILVERPINE_FOREST|title=Silverpine Forest|bracket=10-20|faction=Horde|levels=12-17|zone=Silverpine Forest|confidence=external|source=polestar|next=HP_HORDE_02_THE_BARRENS
note|Get the flight path at Orgrimmar|npc=Doras|map=Orgrimmar|mapid=1454|x=45.2|y=63.7|race=Orc,Troll,Tauren,Skyborne|note=Walk in by the main gate. Doras, the wind rider master, stands on the tower in the Valley of Strength; Innkeeper Gryshka keeps the inn below it, Thatog stands by the bank. Bind here: the Hearthstone brings you back from Silverpine Forest beside the zeppelin towers and the road to the Barrens.
home|Orgrimmar|npc=Innkeeper Gryshka|map=Orgrimmar|mapid=1454|x=53.9|y=68.9|race=Orc,Troll,Tauren,Skyborne
accept|Meal Appeal|qid=97246|npc=Thatog|map=Orgrimmar|mapid=1454|x=55.6|y=71.9|race=Orc,Troll,Tauren,Skyborne
turnin|Meal Appeal|qid=97246|npc=Borstan|map=Orgrimmar|mapid=1454|x=57.3|y=53.5|race=Orc,Troll,Tauren,Skyborne|note=Borstan's Firepit is a few steps north.
accept|Favorite Food|qid=97249|npc=Borstan|map=Orgrimmar|mapid=1454|x=57.3|y=53.5|race=Orc,Troll,Tauren,Skyborne
turnin|Neeru Fireblade|qid=829|npc=Neeru Fireblade|map=Orgrimmar|mapid=1454|x=49.6|y=50.4|race=Orc,Troll|note=The Cleft of Shadow is the canyon under the Valley of Strength; Neeru Fireblade stands at its far end.
accept|Ak'Zeloth|qid=809|npc=Neeru Fireblade|map=Orgrimmar|mapid=1454|x=49.6|y=50.4|note=Neeru Fireblade: Ak'Zeloth stands at Far Watch Post, on the next guide's road to the Crossroads|race=Orc,Troll
turnin|Burning Shadows|qid=832|npc=Neeru Fireblade|map=Orgrimmar|mapid=1454|x=49.6|y=50.4|note=Neeru Fireblade: Burning Shadows, from the Eye of Burning Shadow in Durotar|race=Orc,Troll
accept|Ak'Zeloth|qid=809|npc=Neeru Fireblade|map=Orgrimmar|mapid=1454|x=49.6|y=50.4|note=Neeru Fireblade stands at the far end of the Cleft of Shadow, the canyon under the Valley of Strength. Neeru Fireblade: Ak'Zeloth stands at Far Watch Post, on the next guide's road to the Crossroads|race=Orc,Troll
accept|Yelmak's Medley|qid=97242|npc=Kor'geld|map=Orgrimmar|mapid=1454|x=56|y=34.4|race=Orc,Troll,Tauren,Skyborne|note=Kor'geld and Yelmak run the alchemy shop in the Drag; Whuut is next door.
complete|Camping 101: Herbalism|qid=97905|map=Orgrimmar|mapid=1454|x=55.6|y=39.5|era=1|note=Jandi, the herbalism trainer, keeps her shop in the Drag. Raise your herbalism skill to 20|race=Orc,Troll
turnin|Camping 101: Herbalism|qid=97905|npc=Jandi|map=Orgrimmar|mapid=1454|x=55.3|y=39.6|note=Jandi: Camping 101, from Brakk's campfire in Durotar|race=Orc,Troll
complete|Camping 101: Enchanting|qid=97901|map=Orgrimmar|mapid=1454|x=53.5|y=38.5|era=1|note=Jhag, the enchanting trainer, works in the Drag. Raise your enchanting skill to 20|race=Orc,Troll
turnin|Camping 101: Enchanting|qid=97901|npc=Jhag|map=Orgrimmar|mapid=1454|x=53.5|y=38.6|note=Jhag: Camping 101, from Brakk's campfire in Durotar|race=Orc,Troll
complete|Yelmak's Medley|qid=97242|map=Orgrimmar|mapid=1454|x=66.2|y=28.6|era=1|note=The cattails and speargrass grow along the water in the Valley of Honor, east of the Drag. Collect 2 Handful of Cattails from Cattail; Collect 4 Speargrass Cuttings from Speargrass|race=Orc,Troll,Tauren,Skyborne
complete|Camping 101: Skinning|qid=97908|map=Orgrimmar|mapid=1454|x=63.4|y=45.4|era=1|note=Thuwd, the skinning trainer, stands in the Valley of Honor. Raise your skinning skill to 20|race=Orc,Troll
turnin|Camping 101: Skinning|qid=97908|npc=Thuwd|map=Orgrimmar|mapid=1454|x=63.2|y=45.4|note=Thuwd: Camping 101, from Brakk's campfire in Durotar|race=Orc,Troll
complete|Camping 101: Leatherworking|qid=97906|map=Orgrimmar|mapid=1454|x=62.8|y=44.1|era=1|note=Karolek, the leatherworking trainer, works in the Valley of Honor. Raise your leatherworking skill to 20|race=Orc,Troll
turnin|Camping 101: Leatherworking|qid=97906|npc=Karolek|map=Orgrimmar|mapid=1454|x=62.9|y=44.1|note=Karolek: Camping 101, from Brakk's campfire in Durotar|race=Orc,Troll
complete|Camping 101: Tailoring|qid=96102|map=Orgrimmar|mapid=1454|x=62.9|y=49.2|era=1|note=Snang, the tailoring trainer, is in the Valley of Honor. Raise your tailoring skill to 20|race=Orc,Troll
turnin|Camping 101: Tailoring|qid=96102|npc=Snang|map=Orgrimmar|mapid=1454|x=62.7|y=49.2|note=Snang: Camping 101, from Brakk's campfire in Durotar|race=Orc,Troll
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=48.3|y=47.1|race=Orc,Troll,Tauren,Skyborne|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Train while you are in the city: Druids and Paladins have no trainer here. Troll Priests: train with Ur'kyo in the Valley of Spirits, who takes Hex of Weakness.
turnin|Hex of Weakness|qid=5654|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.6|y=87.3|note=Ur'kyo: Hex of Weakness|race=Troll|class=PRIEST
train|Train at your class trainer|npc=Sayoc|map=Orgrimmar|mapid=1454|x=81.3|y=19.5|race=Orc,Troll,Tauren,Skyborne|class=WARRIOR|note=While you're here: learn Two-Handed Axes from Sayoc (Valley of Honor, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Hanashi|map=Orgrimmar|mapid=1454|x=81.4|y=19.6|race=Orc,Troll,Tauren,Skyborne|class=HUNTER|note=While you're here: learn Staves from Hanashi (Valley of Honor, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
train|Train at your class trainer|npc=Hanashi|map=Orgrimmar|mapid=1454|x=81.4|y=19.6|race=Orc,Troll,Tauren,Skyborne|class=PRIEST|note=While you're here: learn Staves from Hanashi (Valley of Honor, 10 silver); a staff carries more spell stats than a one-hander while you level.
train|Train at your class trainer|npc=Hanashi|map=Orgrimmar|mapid=1454|x=81.4|y=19.6|race=Orc,Troll,Tauren,Skyborne|class=WARLOCK|note=While you're here: learn Staves from Hanashi (Valley of Honor, 10 silver); a staff carries more spell stats than a one-hander while you level.
turnin|Yelmak's Medley|qid=97242|npc=Kor'geld|map=Orgrimmar|mapid=1454|x=56.4|y=34.2|race=Orc,Troll,Tauren,Skyborne
accept|Whuut's the Rush|qid=97275|npc=Yelmak|map=Orgrimmar|mapid=1454|x=56.4|y=34.1|race=Orc,Troll,Tauren,Skyborne
turnin|Whuut's the Rush|qid=97275|npc=Whuut|map=Orgrimmar|mapid=1454|x=55.8|y=33.3|race=Orc,Troll,Tauren,Skyborne
complete|Camping 101: Alchemy|qid=97899|map=Orgrimmar|mapid=1454|x=55.8|y=32.9|era=1|note=Whuut, the alchemy trainer, stands next door to Kor'geld. Raise your alchemy skill to 20|race=Orc,Troll
turnin|Camping 101: Alchemy|qid=97899|npc=Whuut|map=Orgrimmar|mapid=1454|x=55.7|y=32.8|note=Whuut: Camping 101, from Brakk's campfire in Durotar|race=Orc,Troll
turnin|Favorite Food|qid=97249|npc=Migi|map=Orgrimmar|mapid=1454|x=36.8|y=29|race=Orc,Troll,Tauren,Skyborne|note=Thra and Migi sit behind Grommash Hold in the Valley of Wisdom; the Smooth Boulders lie around them.
accept|Rocks to Rests|qid=97326|npc=Thra|map=Orgrimmar|mapid=1454|x=36.7|y=29.2|race=Orc,Troll,Tauren,Skyborne
complete|Rocks to Rests|qid=97326|map=Orgrimmar|mapid=1454|x=38.5|y=26.9|era=1|note=Collect 8 Smooth Boulder|race=Orc,Troll,Tauren,Skyborne
turnin|Rocks to Rests|qid=97326|npc=Thra|map=Orgrimmar|mapid=1454|x=39|y=27.9|race=Orc,Troll,Tauren,Skyborne
turnin|Welcome to Azeroth|qid=95350|npc=Thrall|map=Orgrimmar|mapid=1454|x=31.9|y=37.4|note=Thrall stands in Grommash Hold. He offers Journey to the Crossroads and Exploring the Horde once Welcome to Azeroth is handed in. Thrall, inside Grommash Hold|race=Skyborne
accept|Journey to the Crossroads|qid=98024|npc=Thrall|map=Orgrimmar|mapid=1454|x=31.9|y=37.4|note=Thrall: keep it, Thork at the Crossroads in the Barrens guide|race=Skyborne
accept|Exploring the Horde|qid=93739|npc=Thrall|map=Orgrimmar|mapid=1454|x=31.9|y=37.4|note=Thrall: Exploring the Horde, a tour of the Horde's leaders|race=Skyborne
complete|Exploring the Horde|qid=93739|map=Orgrimmar|mapid=1454|x=32.3|y=36.2|note=Talk to Nazgrel: Speak with Nazgrel, in Grommash Hold; Talk to Vol'jin: Speak with Vol'jin, in Grommash Hold|race=Skyborne
turnin|The Admiral's Orders|qid=831|npc=Nazgrel|map=Orgrimmar|mapid=1454|x=32.6|y=36|note=Nazgrel, in Grommash Hold|race=Orc,Troll
turnin|Hidden Enemies|qid=5726|npc=Thrall|map=Orgrimmar|mapid=1454|x=31.9|y=37.4|race=Orc,Troll|note=Thrall, on his throne in Grommash Hold, takes the Lieutenant's Insignia from Skull Rock. His next errand is only a word with Neeru Fireblade, on this guide's last Orgrimmar walk.
accept|Hidden Enemies|qid=5727|npc=Thrall|map=Orgrimmar|mapid=1454|x=31.9|y=37.4|race=Orc,Troll|note=Thrall sits on his throne in Grommash Hold. His next errand is only a word with Neeru Fireblade, on this guide's last Orgrimmar walk.
goto|Zeppelin to Undercity|map=Durotar|mapid=1411|x=50.8|y=13.5|era=1|radius=30|race=Orc,Troll,Tauren,Skyborne
accept|The Argent Emissary|qid=96895|npc=Deathguard Terrence|map=Tirisfal Glades|mapid=1420|x=61.4|y=53.4|era=1|race=Orc,Troll,Tauren,Skyborne|note=Brill is a short walk north up the road from the zeppelin towers: Deathguard Terrence stands by the road into town, Apothecary Johaan in the apothecary's house on the west side of the square; Paladins: Shari Stilwell trains you in town.
accept|Delivery to Silverpine Forest|qid=445|npc=Apothecary Johaan|map=Tirisfal Glades|mapid=1420|x=59.4|y=52.3|note=Apothecary Johaan, inside|race=Orc,Troll,Tauren,Skyborne
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6|note=Shari Stilwell, in Brill|race=Orc,Troll,Tauren,Skyborne|class=PALADIN
turnin|The Argent Emissary|qid=96895|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61|race=Orc,Troll,Tauren,Skyborne|note=Back down the road past the zeppelin towers and east to Deathguard Linnea's camp: Hadric Harlson stands beside her.
accept|The Cult of the Damned|qid=96897|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61|race=Orc,Troll,Tauren,Skyborne
accept|Remnants of War|qid=96898|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61|race=Orc,Troll,Tauren,Skyborne
complete|The Cult of the Damned|qid=96897|map=Tirisfal Glades|mapid=1420|x=66.2|y=63.4|era=1|note=The cultists camp a short walk south-east of Hadric Harlson. Dark Neophytes and Dark Enforcers drop the Necrotic Crystal Fragments; more fragments, black crystals, lie on the ground among the tents. Kill 8 Dark Neophyte; Kill 8 Dark Enforcer|race=Orc,Troll,Tauren,Skyborne
complete|Remnants of War|qid=96898|map=Tirisfal Glades|mapid=1420|x=66.4|y=63.5|era=1|note=Collect 12 Necrotic Crystal Fragment from Naxxramas Crystal Fragment|race=Orc,Troll,Tauren,Skyborne
turnin|The Cult of the Damned|qid=96897|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61|race=Orc,Troll,Tauren,Skyborne
turnin|Remnants of War|qid=96898|npc=Hadric Harlson|map=Tirisfal Glades|mapid=1420|x=65.8|y=61|race=Orc,Troll,Tauren,Skyborne
goto|The Sepulcher|map=Silverpine Forest|mapid=1421|x=44|y=40.9|era=1|radius=30
accept|Supplying the Sepulcher|qid=6321|npc=Deathguard Podrig|map=Silverpine Forest|mapid=1421|x=43.4|y=41.5|race=Scourge|note=The Sepulcher is the Forsaken crypt-town in the middle of the forest. Everyone you need stands around the crypt entrance; Karos Razok, the bat handler, is just east of it.
note|Get the flight path at The Sepulcher|npc=Karos Razok|map=Silverpine Forest|mapid=1421|x=45.5|y=42.6
turnin|Supplying the Sepulcher|qid=6321|npc=Karos Razok|map=Silverpine Forest|mapid=1421|x=45.5|y=42.6|race=Scourge
accept|Ride to the Undercity|qid=6323|npc=Karos Razok|map=Silverpine Forest|mapid=1421|x=45.5|y=42.6|note=Karos Razok: Gordon Wendham in the Undercity, at the end of this guide; no need to buy the flight|race=Scourge
accept|Border Crossings|qid=477|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41
accept|Prove Your Worth|qid=421|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8
accept|Lost Deathstalkers|qid=428|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9|note=High Executor Hadrec, below ground
accept|The Dead Fields|qid=437|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9
turnin|Delivery to Silverpine Forest|qid=445|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9|note=Apothecary Renferrel: Delivery to Silverpine Forest
accept|A Recipe For Death|qid=447|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9|note=Apothecary Renferrel: bear hearts from the Grizzled Bears all over the forest, the spiders' blood in the north-west hills later
turnin|Until Death Do Us Part|qid=264|npc=Yuriv's Tombstone|map=Silverpine Forest|mapid=1421|x=44.1|y=42.5|race=Skyborne,Tauren|note=Until Death Do Us Part is handed in at Yuriv's Tombstone, a grave a few steps south of the crypt entrance, not to a person.
turnin|Border Crossings|qid=477|npc=Dalaran Crate|map=Silverpine Forest|mapid=1421|x=49.8|y=60.2|note=Follow the road south. The Dalaran Crate sits beside it, north of Pyrewood. Careful: Dalaran Apprentices (13) stand around the crate: pull them one at a time before you open it.
accept|Maps and Runes|qid=478|npc=Dalaran Crate|map=Silverpine Forest|mapid=1421|x=49.8|y=60.2|why=Starts at an object: Dalaran Crate
complete|The Dead Fields|qid=437|map=Silverpine Forest|mapid=1421|x=45|y=21|era=1|note=North of the The Sepulcher. Nightlash haunts the The Dead Field: kill it, then walk across the field. Careful: Nightlash (14) rises once you have killed rot hide gnolls in the field: fight her with full health. Collect Essence of Nightlash from Nightlash; Essence of Nightlash; Enter the Dead Fields
turnin|Lost Deathstalkers|qid=428|npc=Rane Yorick|map=Silverpine Forest|mapid=1421|x=53.3|y=13.5|note=Follow the road north-east to the Yoricks' house at Malden's Orchard.
accept|Wild Hearts|qid=429|npc=Rane Yorick|map=Silverpine Forest|mapid=1421|x=53.3|y=13.5
complete|Wild Hearts|qid=429|map=Silverpine Forest|mapid=1421|x=54.9|y=13.6|era=1|note=Mottled Worgs prowl the hills around the house. Collect 3 Discolored Worg Heart from Mottled Worg
accept|Escorting Erland|qid=435|npc=Deathstalker Erland|map=Silverpine Forest|mapid=1421|x=56.1|y=9.2|note=Deathstalker Erland waits north-east of the house. Escort him back to Rane Yorick; worgs attack on the way. Deathstalker Erland, inside
complete|Escorting Erland|qid=435|note=Erland must reach Rane Yorick
turnin|Escorting Erland|qid=435|npc=Rane Yorick|map=Silverpine Forest|mapid=1421|x=53.3|y=13.5
accept|The Deathstalkers' Report|qid=449|npc=Rane Yorick|map=Silverpine Forest|mapid=1421|x=53.3|y=13.5
complete|Prove Your Worth|qid=421|map=Silverpine Forest|mapid=1421|x=53|y=26.7|era=1|note=Kill 5 Moonrage Whitescalp
turnin|Maps and Runes|qid=478|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41
accept|Dalar's Analysis|qid=481|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41
turnin|Dalar's Analysis|qid=481|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8
turnin|Prove Your Worth|qid=421|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8
accept|Arugal's Folly|qid=422|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8|note=Dalar Dawnweaver: his books lie in the Valgan's Field farmhouse, on the walk north
accept|Dalaran's Intentions|qid=482|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8
turnin|The Dead Fields|qid=437|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9|note=High Executor Hadrec, below ground
accept|The Decrepit Ferry|qid=438|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9
turnin|The Deathstalkers' Report|qid=449|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9
accept|Speak with Renferrel|qid=3221|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9
turnin|Speak with Renferrel|qid=3221|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9
accept|Zinge's Delivery|qid=1359|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9|note=Apothecary Renferrel: Zinge in the Undercity, on the way to the zeppelin at the end
turnin|Wild Hearts|qid=429|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9
accept|Return to Quinn|qid=430|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9
turnin|Dalaran's Intentions|qid=482|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41
note|Allister's Ambermill Investigations is for the ride through Silverpine at 22; leave it.
complete|Arugal's Folly|qid=422|map=Silverpine Forest|mapid=1421|x=52.8|y=28.6|era=1|note=On the road north, the farmhouse at Valgan's Field: go upstairs, the Dusty Spellbooks lie on the floor in the back room. Looting them brings a Moonrage Darkrunner. Collect Remedy of Arugal from Dusty Spellbooks: Dusty Spellbooks; upstairs
turnin|Return to Quinn|qid=430|npc=Quinn Yorick|map=Silverpine Forest|mapid=1421|x=53.4|y=12.7|note=North again to the Yoricks' house. Quinn Yorick, inside
accept|Wild Eyes|qid=91920|npc=Quinn Yorick|map=Silverpine Forest|mapid=1421|x=53.4|y=12.7
complete|Wild Eyes|qid=91920|map=Silverpine Forest|mapid=1421|x=61.1|y=14.5|era=1|note=Follow the lake shore south-east from the Yoricks' house: the Vile Fin Shredders and Tidehunters along it drop the murloc eyes. Collect 3 Murloc Eye from Vile Fin Shredder
turnin|The Decrepit Ferry|qid=438|npc=Corpse Laden Boat|map=Silverpine Forest|mapid=1421|x=58.3|y=34.9|note=Follow the lake shore south from the murlocs: the Corpse Laden Boat lies at the ferry landing.
accept|Rot Hide Clues|qid=439|npc=Corpse Laden Boat|map=Silverpine Forest|mapid=1421|x=58.3|y=34.9|why=Starts at an object: Corpse Laden Boat
turnin|Wild Eyes|qid=91920|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9|note=From the ferry back west up the road to the The Sepulcher.
accept|Return to Quinn (Again)|qid=91921|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9|note=Apothecary Renferrel: for Quinn, on the road north at the end
turnin|Arugal's Folly|qid=422|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8|note=Dalar Dawnweaver, just north of Allister
accept|Arugal's Folly|qid=423|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8
turnin|Rot Hide Clues|qid=439|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9|note=High Executor Hadrec, below ground
accept|The Engraved Ring|qid=440|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9|note=Magistrate Sevren in Brill, on the way to the zeppelin at the end
complete|Arugal's Folly|qid=423|map=Silverpine Forest|mapid=1421|x=38.8|y=25.5|era=1|note=North-west of the The Sepulcher the Moonrage Gluttons and Darksouls roam the hills between the road and the lake; their shackles drop from them. Past them, farther north-west, Moss Stalkers and Mist Creepers bleed the Skittering Blood, and Giant Grizzled Bears roam among them for the hearts (any Grizzled Bear in the forest drops one). Collect 6 Glutton Shackle from Moonrage Glutton: Glutton Shackle, from the Moonrage Gluttons; Collect 3 Darksoul Shackle from Moonrage Darksoul: Darksoul Shackle, from the Moonrage Darksouls
complete|A Recipe For Death|qid=447|map=Silverpine Forest|mapid=1421|x=35|y=15.5|era=1|note=Collect 6 Skittering Blood from Moss Stalker: Skittering Blood, from the Moss Stalkers and Mist Creepers; Collect 6 Grizzled Bear Heart from Giant Grizzled Bear
turnin|Arugal's Folly|qid=423|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8|note=Back south-east to the The Sepulcher.
turnin|Return to Quinn (Again)|qid=91921|npc=Quinn Yorick|map=Silverpine Forest|mapid=1421|x=53.4|y=12.7|note=Take the road north toward Tirisfal Glades: the Yoricks' house at Malden's Orchard is on the way. Ivar the Foul lurks a short walk west of it. Quinn Yorick, inside
accept|Ivar the Foul|qid=425|npc=Rane Yorick|map=Silverpine Forest|mapid=1421|x=53.3|y=13.5
complete|Ivar the Foul|qid=425|map=Silverpine Forest|mapid=1421|x=51.5|y=13.9|era=1|note=Collect Ivar's Head from Ivar the Foul: Inside
turnin|Ivar the Foul|qid=425|npc=Rane Yorick|map=Silverpine Forest|mapid=1421|x=53.3|y=13.5
goto|Brill|map=Tirisfal Glades|mapid=1420|x=61.3|y=50.8|era=1|radius=30
turnin|The Engraved Ring|qid=440|npc=Magistrate Sevren|map=Tirisfal Glades|mapid=1420|x=61.1|y=50.8|note=Brill is a short walk north up the road from the zeppelin towers; Magistrate Sevren is in the town hall. Inside
accept|Raleigh and the Undercity|qid=441|npc=Magistrate Sevren|map=Tirisfal Glades|mapid=1420|x=61.1|y=50.8
goto|Ruins of Lordaeron|map=Tirisfal Glades|mapid=1420|x=61.8|y=76.1|era=1|radius=30
turnin|Ride to the Undercity|qid=6323|npc=Gordon Wendham|map=Undercity|mapid=1458|x=61.7|y=41.7|note=The Undercity lies under the Ruins of Lordaeron, beside the zeppelin towers. Raleigh Andrean stands at the inn by the way down; Alessandro Luca on the way down to the Apothecarium, where Doctor Martin Felben and Apothecary Zinge stand beside Master Apothecary Faranell. Gordon Wendham, the weapon merchant beside the bat handler|race=Scourge
accept|Michael Garrett|qid=6322|npc=Gordon Wendham|map=Undercity|mapid=1458|x=61.8|y=41.5|race=Scourge
note|Get the flight path at Undercity|npc=Michael Garrett|map=Undercity|mapid=1458|x=62.9|y=47.9
turnin|Michael Garrett|qid=6322|npc=Michael Garrett|map=Undercity|mapid=1458|x=62.9|y=47.9|note=Michael Garrett, the bat handler|race=Scourge
accept|Return to Podrig|qid=6324|npc=Michael Garrett|map=Undercity|mapid=1458|x=62.9|y=47.9|note=Michael Garrett: keep Gordon's Crate, Podrig takes it on the next stop at the The Sepulcher, at 22|race=Scourge
turnin|Raleigh and the Undercity|qid=441|npc=Raleigh Andrean|map=Undercity|mapid=1458|x=62.4|y=44
accept|Prompt Potion Runner|qid=97891|npc=Alessandro Luca|map=Undercity|mapid=1458|x=59.1|y=54.6
turnin|Prompt Potion Runner|qid=97891|npc=Doctor Martin Felben|map=Undercity|mapid=1458|x=46.5|y=73.3|note=Doctor Martin Felben, in the Apothecarium
turnin|Zinge's Delivery|qid=1359|npc=Apothecary Zinge|map=Undercity|mapid=1458|x=49.8|y=68.7|note=Apothecary Zinge, in the Apothecarium
turnin|A Recipe For Death|qid=447|npc=Master Apothecary Faranell|map=Undercity|mapid=1458|x=49.1|y=69.3|note=Master Apothecary Faranell, beside Zinge
accept|Sample for Helbrim|qid=1358|npc=Apothecary Zinge|map=Undercity|mapid=1458|x=49.8|y=68.7|note=Apothecary Zinge: Helbrim at the Crossroads, in the next guide
train|Train at your class trainer|map=Undercity|mapid=1458|x=47.4|y=15.2|note=Garen Largo, the Undercity's paladin trainer|class=PALADIN
complete|Camping 101: Mining|qid=97959|map=Undercity|mapid=1458|x=56|y=37.5|era=1|note=Brom Killian, the mining trainer, works in the Undercity. Raise your mining skill to 20|race=Scourge
turnin|Camping 101: Mining|qid=97959|npc=Brom Killian|map=Undercity|mapid=1458|x=55.9|y=37.2|note=Brom Killian: Camping 101, from Eleanor Shackleton's campfire in Tirisfal|race=Scourge
complete|Camping 101: Blacksmithing|qid=97952|map=Undercity|mapid=1458|x=60.2|y=29.1|era=1|note=Basil Frye, the blacksmithing trainer, works in the Undercity. Raise your blacksmithing skill to 20|race=Scourge
turnin|Camping 101: Blacksmithing|qid=97952|npc=Basil Frye|map=Undercity|mapid=1458|x=60.2|y=29.1|note=Basil Frye: Camping 101, from Eleanor Shackleton's campfire in Tirisfal|race=Scourge
complete|Camping 101: Engineering|qid=97954|map=Undercity|mapid=1458|x=75.3|y=73.1|era=1|note=Graham Van Talen, the engineering trainer, works in the Undercity. Raise your engineering skill to 20|race=Scourge
turnin|Camping 101: Engineering|qid=97954|npc=Graham Van Talen|map=Undercity|mapid=1458|x=75.4|y=73|note=Graham Van Talen: Camping 101, from Eleanor Shackleton's campfire in Tirisfal|race=Scourge
complete|Exploring the Horde|qid=93739|map=Undercity|mapid=1458|x=58|y=91.8|era=1|note=Lady Sylvanas Windrunner holds court in the Royal Quarter. Talk to Lady Sylvanas Windrunner: Speak with Lady Sylvanas Windrunner, in the Royal Quarter: Exploring the Horde|race=Skyborne
goto|Zeppelin to Orgrimmar|map=Tirisfal Glades|mapid=1420|x=60.7|y=58.9|era=1|radius=30
goto|Orgrimmar's Valley of Strength|map=Orgrimmar|mapid=1454|x=55.6|y=72.3|era=1|radius=30
accept|Meal Appeal|qid=97246|npc=Thatog|map=Orgrimmar|mapid=1454|x=55.7|y=72.3|note=Walk in through the main gate. Thatog stands in the Valley of Strength.
note|Get the flight path at Orgrimmar|npc=Doras|map=Orgrimmar|mapid=1454|x=45.3|y=64.2
turnin|Meal Appeal|qid=97246|npc=Borstan|map=Orgrimmar|mapid=1454|x=57.1|y=53.4|note=Borstan's Firepit is a few steps north.
accept|Favorite Food|qid=97249|npc=Borstan|map=Orgrimmar|mapid=1454|x=57.1|y=53.4
complete|Hidden Enemies|qid=5727|map=Orgrimmar|mapid=1454|x=49.6|y=50.4|note=The Cleft of Shadow is the canyon under the Valley of Strength; Neeru Fireblade stands at its far end. Tell him what Thrall found. Talk to Neeru Fireblade
accept|Slaying the Beast|qid=5761|npc=Neeru Fireblade|map=Orgrimmar|mapid=1454|x=49.6|y=50.4|note=For your Ragefire Chasm run: the Cleft of Shadow is the canyon under the Valley of Strength; Neeru Fireblade stands at its far end, next to the Ragefire Chasm portal.
goto|Ragefire Chasm|map=Orgrimmar|mapid=1454|x=52.6|y=49|era=1|radius=30|note=Ragefire Chasm is a dungeon for a group of five, about levels 13 to 18, and a full run takes 30 to 45 minutes. Its portal is in the Cleft of Shadow, beside Neeru Fireblade. Inside: past Oggleflint and his troggs, Taragaman the Hungerer waits in the lava cave and drops his heart. Jergosh the Invoker and Bazzalan, further in, are for Hidden Enemies' Ragefire part, which this route leaves out.
complete|Slaying the Beast|qid=5761|note=Taragaman the Hungerer's Heart: Slaying the Beast: Taragaman the Hungerer's Heart
turnin|Slaying the Beast|qid=5761|npc=Neeru Fireblade|map=Orgrimmar|mapid=1454|x=49.6|y=50.4|note=Back out through the portal: Neeru Fireblade stands beside it.
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=48.3|y=47.1|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
accept|Yelmak's Medley|qid=97242|npc=Kor'geld|map=Orgrimmar|mapid=1454|x=56|y=34.4|note=Kor'geld and Yelmak run the alchemy shop in the Drag; Whuut is next door.
complete|Yelmak's Medley|qid=97242|map=Orgrimmar|mapid=1454|x=66.2|y=28.6|era=1|note=The cattails and speargrass grow along the water in the Valley of Honor, east of the Drag. Collect 2 Handful of Cattails from Cattail; Collect 4 Speargrass Cuttings from Speargrass
train|Train at your class trainer|npc=Sayoc|map=Orgrimmar|mapid=1454|x=81.3|y=19.5|class=PALADIN|note=While you're here: learn Two-Handed Axes from Sayoc (Valley of Honor, 10 silver); two-handers level a Paladin fastest.
turnin|Yelmak's Medley|qid=97242|npc=Kor'geld|map=Orgrimmar|mapid=1454|x=56.4|y=34.2
accept|Whuut's the Rush|qid=97275|npc=Yelmak|map=Orgrimmar|mapid=1454|x=56.4|y=34.1
turnin|Whuut's the Rush|qid=97275|npc=Whuut|map=Orgrimmar|mapid=1454|x=55.8|y=33.3
turnin|Favorite Food|qid=97249|npc=Migi|map=Orgrimmar|mapid=1454|x=36.8|y=29|note=Thra and Migi sit behind Grommash Hold in the Valley of Wisdom; the Smooth Boulders lie around them. The next guide walks from here to Razor Hill, then Far Watch Post and the Crossroads.
accept|Rocks to Rests|qid=97326|npc=Thra|map=Orgrimmar|mapid=1454|x=36.7|y=29.2
complete|Rocks to Rests|qid=97326|map=Orgrimmar|mapid=1454|x=38.5|y=26.9|era=1|note=Collect 8 Smooth Boulder
turnin|Rocks to Rests|qid=97326|npc=Thra|map=Orgrimmar|mapid=1454|x=39|y=27.9
turnin|Hidden Enemies|qid=5727|npc=Thrall|map=Orgrimmar|mapid=1454|x=31.9|y=37.4|note=Thrall waits in Grommash Hold, beside Thra and Migi.
accept|The Spirits of Stonetalon|qid=1061|npc=Zor Lonetree|map=Orgrimmar|mapid=1454|x=38.6|y=38.3|note=Zor Lonetree: Seereth Stonebreak, on the road into Stonetalon in the next guide
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_02_THE_BARRENS|title=The Barrens|bracket=10-20|faction=Horde|levels=14-23|zone=The Barrens|confidence=external|source=polestar|next=HP_HORDE_05_STONETALON_MOUNTAINS
accept|Conscript of the Horde|qid=840|npc=Takrin Pathseeker|map=Durotar|mapid=1411|x=50.8|y=43.6|note=Leave Orgrimmar by the main gate and follow the road south through Durotar. Before it turns west to the Southfury River bridge, step east into Razor Hill: Takrin Pathseeker stands on the west side of town, Orgnil Soulscar in the middle. Takrin Pathseeker: Kargal Battlescar at Far Watch Post, on the way|race=Tauren,Scourge,Skyborne
turnin|Threat from Below|qid=99051|npc=Orgnil Soulscar|map=Durotar|mapid=1411|x=52.1|y=43.1|note=Orgnil Soulscar stands in the middle of Razor Hill. Orgnil Soulscar: Threat from Below, from Durotar's naga beach|race=Orc,Troll
goto|Far Watch Post|map=The Barrens|mapid=1413|x=62.3|y=19.4|era=1|radius=30
turnin|Path of Defense|qid=1498|npc=Uzzek|map=The Barrens|mapid=1413|x=61.4|y=21.1|race=Orc,Troll|class=WARRIOR|note=Uzzek stands at Far Watch Post with Kargal Battlescar and Ak'Zeloth.
turnin|Conscript of the Horde|qid=840|npc=Kargal Battlescar|map=The Barrens|mapid=1413|x=62.2|y=19.3|note=Back west to the road and over the Southfury River bridge: Far Watch Post sits just above it on the The Barrens side. Kargal Battlescar, Ak'Zeloth and Uzzek stand together.
accept|Crossroads Conscription|qid=842|npc=Kargal Battlescar|map=The Barrens|mapid=1413|x=62.2|y=19.3
turnin|Ak'Zeloth|qid=809|npc=Ak'Zeloth|map=The Barrens|mapid=1413|x=62.3|y=20.1|note=Ak'Zeloth, beside Kargal Battlescar: from Neeru Fireblade in Orgrimmar|race=Orc,Troll
accept|Thun'grim Firegaze|qid=1502|npc=Uzzek|map=The Barrens|mapid=1413|x=61.4|y=21.1|race=Orc,Troll|class=WARRIOR
turnin|Path of Defense|qid=1498|npc=Uzzek|map=The Barrens|mapid=1413|x=61.4|y=21.1|race=Tauren|class=WARRIOR|note=Leave Orgrimmar by the main gate and follow the road south through Durotar, then west over the Southfury River bridge: Uzzek stands at Far Watch Post just above it, on the road to the Crossroads.
accept|Thun'grim Firegaze|qid=1502|npc=Uzzek|map=The Barrens|mapid=1413|x=61.4|y=21.1|race=Tauren|class=WARRIOR|note=Uzzek stands at Far Watch Post, just above the Southfury River bridge.
accept|Meats to Orgrimmar|qid=6365|npc=Zargh|map=The Barrens|mapid=1413|x=52.6|y=29.8|race=Orc,Troll|note=You arrive from Far Watch Post. Zargh and Sergra Darkthorn stand by the inn, Helbrim and Gazrog by the north gate; Devrak, Thork and Darsok Swiftdagger on the tower platform.
turnin|Crossroads Conscription|qid=842|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31|race=Orc,Troll
accept|Plainstrider Menace|qid=844|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31|race=Orc,Troll
accept|Raptor Thieves|qid=869|npc=Gazrog|map=The Barrens|mapid=1413|x=51.9|y=30.3|race=Orc,Troll
turnin|Sample for Helbrim|qid=1358|npc=Apothecary Helbrim|map=The Barrens|mapid=1413|x=51.4|y=30.2|note=Apothecary Helbrim: Sample for Helbrim, from Zinge|race=Orc,Troll
accept|Wharfmaster Dizzywig|qid=1492|npc=Apothecary Helbrim|map=The Barrens|mapid=1413|x=51.4|y=30.2|race=Orc,Troll
accept|Fungal Spores|qid=848|npc=Apothecary Helbrim|map=The Barrens|mapid=1413|x=51.4|y=30.2|race=Orc,Troll
turnin|Meats to Orgrimmar|qid=6365|npc=Devrak|map=The Barrens|mapid=1413|x=51.5|y=30.3|note=Devrak, on the tower|race=Orc,Troll
note|Get the flight path at Crossroads|npc=Devrak|map=The Barrens|mapid=1413|x=51.5|y=30.3|race=Orc,Troll
accept|Disrupt the Attacks|qid=871|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8|race=Orc,Troll
accept|Harpy Raiders|qid=867|npc=Darsok Swiftdagger|map=The Barrens|mapid=1413|x=51.6|y=30.9|note=Darsok Swiftdagger: the harpies come later, in the Dry Hills|race=Orc,Troll
accept|Supplies for the Crossroads|qid=5041|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Thork's supply crates lie in the Razormane camp's north-east, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone. Thork, on the tower|race=Orc,Troll
turnin|Thun'grim Firegaze|qid=1502|npc=Thun'grim Firegaze|map=The Barrens|mapid=1413|x=57.2|y=30.3|race=Orc,Troll,Tauren|class=WARRIOR|note=Thun'grim Firegaze camps beside the road east toward Ratchet.
accept|Forged Steel|qid=1503|npc=Thun'grim Firegaze|map=The Barrens|mapid=1413|x=57.2|y=30.3|race=Orc,Troll,Tauren|class=WARRIOR
complete|Forged Steel|qid=1503|map=The Barrens|mapid=1413|x=55|y=26.6|era=1|note=The Razormane camp lies east of the Crossroads. Warriors: the Stolen Iron Chest stands in the camp. Shamans: the quilboar drop the Fire Tar. Careful: The chest stands next to a broken wagon, guarded by a pair of Razormanes, including hunters that can pull more quilboar into the fight. Collect Forged Steel Bars from Stolen Iron Chest|race=Orc,Troll,Tauren|class=WARRIOR
complete|Call of Fire|qid=1525|map=The Barrens|mapid=1413|x=55.1|y=26.6|era=1|note=Collect Fire Tar from Razormane Water Seeker|race=Orc,Troll,Tauren|class=SHAMAN
complete|Disrupt the Attacks|qid=871|map=The Barrens|mapid=1413|x=54.9|y=26.7|era=1|note=While you are in the camp: Thork's Water Seekers and Thornweavers in its western half, the Hunters in the middle, and, if you took his supplies with a group, the supply crates at its eastern end. Careful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time. Kill 8 Razormane Water Seeker; Kill 8 Razormane Thornweaver; Kill 3 Razormane Hunter|race=Orc,Troll|class=WARRIOR,SHAMAN
complete|Supplies for the Crossroads|qid=5041|map=The Barrens|mapid=1413|x=58.8|y=25.8|era=1|note=With your group: the supply crates sit at the camp's eastern end. Careful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand beside the crates. Collect Crossroads' Supply Crates|race=Orc,Troll|class=WARRIOR,SHAMAN
goto|Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=59|era=1|radius=30|race=Orc,Troll,Tauren|class=SHAMAN
turnin|Call of Fire|qid=1525|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|race=Orc,Troll,Tauren|class=SHAMAN|note=Telf Joolam's shrine is back east over the bridge and up the trail, and he makes Fire Sapta from the tar and pouch. The Sapta shows the Minor Manifestation of Fire by the brazier next to him, and its Glowing Ember goes into the brazier.
accept|Call of Fire|qid=1526|npc=Telf Joolam|map=Durotar|mapid=1411|x=38.5|y=58.9|race=Orc,Troll,Tauren|class=SHAMAN
complete|Call of Fire|qid=1526|map=Durotar|mapid=1411|x=38.5|y=58.9|era=1|note=Use Fire Sapta; Collect Glowing Ember from Minor Manifestation of Fire|race=Orc,Troll,Tauren|class=SHAMAN
turnin|Call of Fire|qid=1526|npc=Brazier of the Dormant Flame|map=Durotar|mapid=1411|x=38.9|y=58.2|race=Orc,Troll,Tauren|class=SHAMAN
accept|Call of Fire|qid=1527|npc=Brazier of the Dormant Flame|map=Durotar|mapid=1411|x=38.9|y=58.2|why=Starts at an object: Brazier of the Dormant Flame|race=Orc,Troll,Tauren|class=SHAMAN
goto|Kranal Fiss|map=The Barrens|mapid=1413|x=56|y=19.9|era=1|radius=30|race=Orc,Troll,Tauren|class=SHAMAN
turnin|Call of Fire|qid=1527|npc=Kranal Fiss|map=The Barrens|mapid=1413|x=55.9|y=20|note=Kranal Fiss: Searing Totem, your Fire Totem and the Totem of Charged Flames|race=Orc,Troll,Tauren|class=SHAMAN
turnin|Forged Steel|qid=1503|npc=Thun'grim Firegaze|map=The Barrens|mapid=1413|x=57.2|y=30.3|race=Orc,Troll,Tauren|class=WARRIOR
turnin|Crossroads Conscription|qid=842|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31|note=The Crossroads is your base for this guide. Everyone you need stands within a few steps of the inn: Sergra Darkthorn by the inn, Helbrim and Gazrog by the north gate, then up the tower to Devrak, the wind rider master, Thork and Darsok Swiftdagger, and Tonga Runetotem at the south gate on the way out. Sergra Darkthorn: Crossroads Conscription, from Far Watch Post|race=Tauren,Scourge,Skyborne
accept|Plainstrider Menace|qid=844|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
home|The Crossroads|npc=Innkeeper Boorand Plainswind|map=The Barrens|mapid=1413|x=51.9|y=29.9
turnin|Sample for Helbrim|qid=1358|npc=Apothecary Helbrim|map=The Barrens|mapid=1413|x=51.4|y=30.2|note=Apothecary Helbrim: Sample for Helbrim, from Zinge|race=Tauren,Scourge,Skyborne
accept|Wharfmaster Dizzywig|qid=1492|npc=Apothecary Helbrim|map=The Barrens|mapid=1413|x=51.4|y=30.2
accept|Fungal Spores|qid=848|npc=Apothecary Helbrim|map=The Barrens|mapid=1413|x=51.4|y=30.2
accept|Raptor Thieves|qid=869|npc=Gazrog|map=The Barrens|mapid=1413|x=51.9|y=30.3
note|Get the flight path at Crossroads|npc=Devrak|map=The Barrens|mapid=1413|x=51.5|y=30.3
turnin|Journey to the Crossroads|qid=98024|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8|note=Thork, at the top of the tower|race=Skyborne
accept|Disrupt the Attacks|qid=871|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8
accept|Harpy Raiders|qid=867|npc=Darsok Swiftdagger|map=The Barrens|mapid=1413|x=51.6|y=30.9|note=Darsok Swiftdagger: the harpies come later, in the Dry Hills
accept|The Forgotten Pools|qid=870|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9
accept|Supplies for the Crossroads|qid=5041|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Thork's supply crates lie in the Razormane camp's north-east, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone. Thork, on the tower
complete|Raptor Thieves|qid=869|map=The Barrens|mapid=1413|x=52.9|y=33|era=1|note=Sunscale raptors roam the plains north and east of the Crossroads, and about three in four drop a head: kill the ones you pass on the way. Careful: Sunscale Screechers call nearby allies within 30 yd once below 30% health. Collect 12 Raptor Head from Sunscale Screecher
complete|Plainstrider Menace|qid=844|map=The Barrens|mapid=1413|x=52.9|y=33.6|era=1|note=Plainstriders roam the plains all over the The Barrens, and about one in four drops a beak: kill the ones you pass on the way. Collect 7 Plainstrider Beak from Greater Plainstrider
complete|Disrupt the Attacks|qid=871|map=The Barrens|mapid=1413|x=54.9|y=26.7|era=1|note=In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates (with a group only) sit at its eastern end. Plainstriders here count toward the beaks. Careful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time. Kill 8 Razormane Water Seeker; Kill 8 Razormane Thornweaver; Kill 3 Razormane Hunter
complete|Supplies for the Crossroads|qid=5041|map=The Barrens|mapid=1413|x=58.8|y=25.8|era=1|note=With your group: the supply crates sit at the camp's eastern end. Careful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand beside the crates. Collect Crossroads' Supply Crates
complete|Plainstrider Menace|qid=844|map=The Barrens|mapid=1413|x=52.7|y=21.1|era=1|note=Still short of seven? Plainstriders are thickest on the plains north of the Crossroads, along the road north. Collect 7 Plainstrider Beak from Fleeting Plainstrider
turnin|Plainstrider Menace|qid=844|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
accept|The Zhevra|qid=845|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
turnin|Disrupt the Attacks|qid=871|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8
turnin|Supplies for the Crossroads|qid=5041|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8
accept|The Disruption Ends|qid=872|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Kreenig Snarlsnout and the Geomancers and Defenders of The Disruption Ends stand in the camp's eastern half, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone.
complete|The Zhevra|qid=845|map=The Barrens|mapid=1413|x=56.3|y=32.6|era=1|note=Zhevra Runners graze along the road east toward Ratchet: take their hooves on the way out. Collect 4 Zhevra Hooves from Zhevra Runner
accept|Southsea Freebooters|qid=887|npc=Gazlowe|map=The Barrens|mapid=1413|x=62.6|y=36.3|note=Follow the road south-east to Ratchet on the coast: Gazlowe and Wrenix the Wretched at the north end of town, Sputtervalve and Bragok, Mebok Mizzyrix and the WANTED poster, then Wharfmaster Dizzywig on the dock on the way out south. Gazlowe, upstairs
accept|Parts and Pieces|qid=97253|npc=Wrenix the Wretched|map=The Barrens|mapid=1413|x=63|y=36.4
accept|Samophlange|qid=894|npc=Sputtervalve|map=The Barrens|mapid=1413|x=62.9|y=37.2|note=Sputtervalve: the console is in the Sludge Fen, later
note|Get the flight path at Ratchet|npc=Bragok|map=The Barrens|mapid=1413|x=63|y=37.1|race=Orc,Skyborne,Tauren,Troll,Scourge
accept|Raptor Horns|qid=865|npc=Mebok Mizzyrix|map=The Barrens|mapid=1413|x=62.3|y=37.6|note=Mebok Mizzyrix, beside the WANTED poster: the Sunscale raptors come on the next Ratchet stop, at 18
accept|WANTED: Baron Longshore|qid=895|npc=WANTED|map=The Barrens|mapid=1413|x=62.6|y=37.5|why=Starts at an object: WANTED|note=The WANTED poster: Baron Longshore comes on the next Ratchet stop too
turnin|Wharfmaster Dizzywig|qid=1492|npc=Wharfmaster Dizzywig|map=The Barrens|mapid=1413|x=63.3|y=38.4|note=Wharfmaster Dizzywig, on the dock
accept|Miner's Fortune|qid=896|npc=Wharfmaster Dizzywig|map=The Barrens|mapid=1413|x=63.3|y=38.4|note=Wharfmaster Dizzywig: the emerald comes from the Boulder Lode Mine, later
note|Keep Mebok Mizzyrix's Raptor Horns and Baron Longshore for the next Ratchet stop, at 18: Scytheclaws you meet on the plains before then drop the horns too.
complete|Southsea Freebooters|qid=887|map=The Barrens|mapid=1413|x=63.6|y=43.4|era=1|note=The pirates camp on the beach south of Ratchet: the piles of complicated parts lie in the sand among them. Baron Longshore (16) stands at the camp's southern end: leave him for the next Ratchet stop. Kill 12 Southsea Brigand; Kill 6 Southsea Cannoneer
complete|Parts and Pieces|qid=97253|map=The Barrens|mapid=1413|x=62.2|y=43.9|era=1|note=Collect 5 Handful of Complicated Parts from Pile of Complicated Parts
turnin|Southsea Freebooters|qid=887|npc=Gazlowe|map=The Barrens|mapid=1413|x=62.6|y=36.3|note=Gazlowe, upstairs
accept|The Missing Shipment|qid=890|npc=Gazlowe|map=The Barrens|mapid=1413|x=62.6|y=36.3
turnin|Parts and Pieces|qid=97253|npc=Wrenix the Wretched|map=The Barrens|mapid=1413|x=63|y=36.4
turnin|The Missing Shipment|qid=890|npc=Wharfmaster Dizzywig|map=The Barrens|mapid=1413|x=63.3|y=38.4
accept|The Missing Shipment|qid=892|npc=Wharfmaster Dizzywig|map=The Barrens|mapid=1413|x=63.3|y=38.4
turnin|The Missing Shipment|qid=892|npc=Gazlowe|map=The Barrens|mapid=1413|x=62.6|y=36.3
accept|Stolen Booty|qid=888|npc=Gazlowe|map=The Barrens|mapid=1413|x=62.6|y=36.3|note=Gazlowe: the crates lie at the south end of the beach camp, on the next Ratchet stop at 18
goto|Ratchet flight master|map=The Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30
fly|Crossroads
turnin|The Zhevra|qid=845|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
accept|Prowlers of the Barrens|qid=903|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
accept|Chol'aruk the Ravener|qid=97003|npc=Gur'ak|map=The Barrens|mapid=1413|x=52.6|y=29.1|note=Gur'ak stands on the north-east side of the Crossroads. Chol'aruk the Ravener is a group quest: Chol'aruk is a level 20 elite boar in the Razormane's Thorn Hill cave, east of the town, where the route goes back for Kreenig Snarlsnout later.
accept|Centaur Bracers|qid=855|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4|note=West to Regthar Deathgate's watch post on the Kolkar border.
accept|Kolkar Leaders|qid=850|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4
complete|Centaur Bracers|qid=855|map=The Barrens|mapid=1413|x=44.6|y=27.8|era=1|note=The pools lie just north of Regthar Deathgate. Walk into the water to explore them; the Laden Mushrooms for Helbrim grow around them. Kill every Kolkar you pass for bracers. Barak Kodobane stands in the Kolkar camp west of the pools. Careful: the Kolkar stand in packs around their camp west of the pools, and the Stormers cast from range: pull them one at a time from the edge. When anyone starts Regthar Deathgate's Counterattack!, Kolkar Invaders (16-17) and Warlord Krom'zar (20, elite) charge his watch post: keep away from it until the attack is over. Collect 15 Centaur Bracers from Kolkar Invader
complete|The Forgotten Pools|qid=870|map=The Barrens|mapid=1413|x=45.3|y=22.8|era=1|note=Explore the waters of the Forgotten Pools
complete|Fungal Spores|qid=848|map=The Barrens|mapid=1413|x=45.5|y=22.4|era=1|note=Collect 4 Fungal Spores from Laden Mushroom
complete|Kolkar Leaders|qid=850|map=The Barrens|mapid=1413|x=42.8|y=23.5|era=1|note=Collect Kodobane's Head from Barak Kodobane
turnin|Centaur Bracers|qid=855|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4
turnin|Kolkar Leaders|qid=850|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4
accept|Verog the Dervish|qid=851|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4|note=Regthar Deathgate: Verog the Dervish comes out when you kill the Kolkar at the Stagnant Oasis, later
complete|Prowlers of the Barrens|qid=903|map=The Barrens|mapid=1413|x=44.2|y=31.2|era=1|note=West to the Dry Hills. Any Witchwing harpy drops a talon: keep to the eastern slopes, where the Witchwing Harpies and Roguefeathers (14-15) nest; the Slayers and Windcallers (16-17) hold the western hills. Savannah Prowlers hunt the plains between Regthar Deathgate and the hills: take their claws on the way. Careful: There are 2 Witchwing Ambushers (level 17-18). They stay stealthed with Sneak while out of combat. Collect 7 Prowler Claws from Savannah Prowler
complete|Harpy Raiders|qid=867|map=The Barrens|mapid=1413|x=40.6|y=16.8|era=1|note=Collect 8 Witchwing Talon from Witchwing Harpy
turnin|Samophlange|qid=894|npc=Control Console|map=The Barrens|mapid=1413|x=52.3|y=11.6|note=The Control Console stands at the Venture Co. research site west of the Sludge Fen. Close the three valves around the drill, use the console again, then take the Console Key from Tinkerer Sniggles beside it. Careful: Several guards stand within aggro range of the valves, respawn in under about 3 minutes, and run at low health to bring back help; nearby mobs also join if you use a valve while they are close.
accept|Samophlange|qid=900|npc=Control Console|map=The Barrens|mapid=1413|x=52.3|y=11.6|why=Starts at an object: Control Console
complete|Samophlange|qid=900|map=The Barrens|mapid=1413|x=52.3|y=11.6|era=1|note=Click Main Control Valve; Click Fuel Control Valve; Click Regulator Valve
turnin|Samophlange|qid=900|npc=Control Console|map=The Barrens|mapid=1413|x=52.3|y=11.6
accept|Samophlange|qid=901|npc=Control Console|map=The Barrens|mapid=1413|x=52.3|y=11.6|why=Starts at an object: Control Console
complete|Samophlange|qid=901|map=The Barrens|mapid=1413|x=52.8|y=10.4|era=1|note=Collect Console Key from Tinkerer Sniggles: Inside
turnin|Samophlange|qid=901|npc=Control Console|map=The Barrens|mapid=1413|x=52.3|y=11.6
accept|Samophlange|qid=902|npc=Control Console|map=The Barrens|mapid=1413|x=52.3|y=11.6|why=Starts at an object: Control Console|note=Sputtervalve in Ratchet: on the next Ratchet stop
complete|The Disruption Ends|qid=872|map=The Barrens|mapid=1413|x=56.7|y=24.6|era=1|note=Back to the Razormane camp. Geomancers and Defenders hold its eastern half; Kreenig Snarlsnout walks among them. Careful: Razormane Flesheaters and Berserkers (18-19) are elites in the camp's north-east, near Kreenig Snarlsnout and the supply crates, and Chol'aruk (20, elite) lies in the cave under Thorn Hill beside them: pull Kreenig Snarlsnout and the quilboar away from them one at a time, and leave the cave alone unless you are in a group. Kill 8 Razormane Defender; Kill 8 Razormane Geomancer; Collect Kreenig Snarlsnout's Tusk from Kreenig Snarlsnout
complete|Chol'aruk the Ravener|qid=97003|map=The Barrens|mapid=1413|x=57.7|y=27.4|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Chol'aruk (level 20 elite) needs a group of 3 and sits deep in the cave under Thorn Hill, past the Razormane Flesheaters and Berserkers (18-19, elite). Skip it if you are alone. Collect Chol'aruk's Head from Chol'aruk
turnin|Prowlers of the Barrens|qid=903|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31|note=Sergra Darkthorn by the inn first, then Helbrim by the north gate, Thork and Darsok Swiftdagger on the tower platform, Mankrik by the inn, and Tonga Runetotem at the south gate last. His seed test waits for the Verog the Dervish pass at the Stagnant Oasis: go straight on north-west to the Dry Hills. After the spores Helbrim offers Apothecary Zamah, a delivery to Thunder Bluff within 45 minutes: this route doesn't go there, so leave it (Druids take it on the next Crossroads stop, right before their flight to Thunder Bluff).
accept|Echeyakee|qid=881|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
turnin|Fungal Spores|qid=848|npc=Apothecary Helbrim|map=The Barrens|mapid=1413|x=51.4|y=30.2
turnin|Harpy Raiders|qid=867|npc=Darsok Swiftdagger|map=The Barrens|mapid=1413|x=51.6|y=30.9
accept|Harpy Lieutenants|qid=875|npc=Darsok Swiftdagger|map=The Barrens|mapid=1413|x=51.6|y=30.9
accept|Lost in Battle|qid=4921|npc=Mankrik|map=The Barrens|mapid=1413|x=51.9|y=31.6|note=Mankrik: his wife lies at the north edge of the Bristleback camps, later
accept|Consumed by Hatred|qid=899|npc=Mankrik|map=The Barrens|mapid=1413|x=51.9|y=31.6
turnin|The Forgotten Pools|qid=870|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9
accept|The Stagnant Oasis|qid=877|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9|note=Tonga Runetotem: the bubbling fissure at the Stagnant Oasis, on the Verog the Dervish pass
turnin|The Disruption Ends|qid=872|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8
turnin|Chol'aruk the Ravener|qid=97003|npc=Gur'ak|map=The Barrens|mapid=1413|x=52.6|y=29.1
complete|Harpy Lieutenants|qid=875|map=The Barrens|mapid=1413|x=40.2|y=16|era=1|note=North-west to the Dry Hills: the Witchwing Slayers hold their western end; they wear the rings. Careful: Some stealthed harpy ambushers wait in the area and stay hidden until you get close. A level 19 elite harpy also patrols there. Collect 6 Harpy Lieutenant Ring from Witchwing Slayer
note|Collect Chen's Empty Keg|map=The Barrens|mapid=1413|x=37.9|y=16.2|era=1
accept|Chen's Empty Keg|qid=819
accept|Bruised Pride and Lion Hides|qid=95494|npc=Vrang Wildgore|map=The Barrens|mapid=1413|x=43.7|y=12.2|note=East from the keg toward Echeyakee: Vrang Wildgore camps below the hills, and his errands lie in the plains beside his camp.
accept|Vrang's Game|qid=95507|npc=Vrang Wildgore|map=The Barrens|mapid=1413|x=43.7|y=12.2
complete|Bruised Pride and Lion Hides|qid=95494|map=The Barrens|mapid=1413|x=45|y=14.5|era=1|note=Savannah Patriarchs roam the plains east of Vrang Wildgore's camp, and the Sprung Traps lie among them. Collect 6 Savannah Lion Hide from Savannah Matriarch
complete|Vrang's Game|qid=95507|map=The Barrens|mapid=1413|x=45.3|y=14|era=1|note=Collect 8 Trapped Game from Sprung Trap
turnin|Bruised Pride and Lion Hides|qid=95494|npc=Vrang Wildgore|map=The Barrens|mapid=1413|x=43.7|y=12.2
turnin|Vrang's Game|qid=95507|npc=Vrang Wildgore|map=The Barrens|mapid=1413|x=43.7|y=12.2
accept|The Hermit Tanner|qid=95495|npc=Vrang Wildgore|map=The Barrens|mapid=1413|x=43.7|y=12.2|note=Walton, the hermit on the ridge behind Vrang Wildgore: on the next Dry Hills visit, with Serena Bloodfeather
complete|Echeyakee|qid=881|map=The Barrens|mapid=1413|x=55.8|y=17.1|era=1|note=South-east on the way back to the Crossroads: Echeyakee, a white lion, prowls the plains north of the Razormane camp. Careful: Savannah Huntresses roam around the lair. They respawn quickly and often join the fight alongside Echeyakee, so clear them out before you blow the horn. Sunscale raptors here count toward the heads. Use Horn of Echeyakee; Collect Echeyakee's Hide from Echeyakee
complete|Raptor Thieves|qid=869|map=The Barrens|mapid=1413|x=56.5|y=13.5|era=1|note=Still short of twelve? Sunscale Screechers are thickest on the open plains just north of Echeyakee's lair: finish there, then head back south-west to the Crossroads, keeping west of the Razormane camp. Collect 12 Raptor Head from Sunscale Screecher
turnin|Raptor Thieves|qid=869|npc=Gazrog|map=The Barrens|mapid=1413|x=51.9|y=30.3|note=In from the north gate: Gazrog first, Sergra Darkthorn by the inn, then up to Darsok Swiftdagger and Thork on the tower platform, where the flight master stands.
accept|Stolen Silver|qid=3281|npc=Gazrog|map=The Barrens|mapid=1413|x=51.9|y=30.3|note=Gazrog: the Stolen Silver, in a raptor nest north-west of Northwatch Hold
accept|Apothecary Zamah|qid=853|npc=Apothecary Helbrim|map=The Barrens|mapid=1413|x=51.4|y=30.2|note=Apothecary Helbrim: 45 minutes, for Zamah on the Thunder Bluff step next|class=DRUID
turnin|Echeyakee|qid=881|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
accept|The Angry Scytheclaws|qid=905|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31|note=Sergra Darkthorn: the raptor nests south of the Crossroads
turnin|Harpy Lieutenants|qid=875|npc=Darsok Swiftdagger|map=The Barrens|mapid=1413|x=51.6|y=30.9
accept|Serena Bloodfeather|qid=876|npc=Darsok Swiftdagger|map=The Barrens|mapid=1413|x=51.6|y=30.9|note=Darsok Swiftdagger, on the tower: Serena Bloodfeather leads the harpies in the Dry Hills
accept|Report to Kadrak|qid=6541|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8|note=Thork, on the tower, from level 17. Keep it: Kadrak at the Mor'shan Rampart, next guide
fly|Thunder Bluff|class=DRUID|note=Fly from the Crossroads to Thunder Bluff. Apothecary Zamah waits in the Pools of Vision, the cave under Spirit Rise: hand in the spores there first, while their time runs. Then Turak Runetotem trains you on Elder Rise.
turnin|Apothecary Zamah|qid=853|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=22.9|y=20.9|note=Apothecary Zamah, in the Pools of Vision|class=DRUID
train|Train at your class trainer|map=Mulgore|mapid=1412|x=33.4|y=22.2|class=DRUID
accept|A Lesson to Learn|qid=27|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=75|y=28.3|race=Tauren,Skyborne|class=DRUID
accept|Lessons Anew|qid=6126|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=75|y=28.3|note=Turak Runetotem: Lessons Anew|race=Tauren,Skyborne|class=DRUID
goto|Cast Teleport: Moonglade|map=Moonglade|mapid=1450|x=56.3|y=32.5|era=1|radius=30|race=Tauren,Skyborne|class=DRUID
turnin|A Lesson to Learn|qid=27|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Tauren,Skyborne|class=DRUID|note=Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart. The Shrine Baubles lie on the bed of Lake Elune'ara and fade within minutes: swim one straight to the Shrine of Remulos on the north-west shore, use it there and speak to Tajarri. Trial of the Lake runs on a timer: no teleport or Hearthstone until Tajarri has it.
turnin|Lessons Anew|qid=6126|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Tauren,Skyborne|class=DRUID
accept|The Principal Source|qid=6127|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|note=The Principal Source: Dreadmist Peak, next guide|race=Tauren,Skyborne|class=DRUID
accept|Trial of the Lake|qid=28|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Tauren,Skyborne|class=DRUID
note|Collect Shrine Bauble from Bauble Container: Shrine Bauble, from a Bauble Container in the lake|map=Moonglade|mapid=1450|x=54.7|y=46.5|era=1|race=Tauren,Skyborne|class=DRUID
note|Use Shrine Bauble: At the Shrine of Remulos|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|race=Tauren,Skyborne|class=DRUID
complete|Trial of the Lake|qid=28|note=Shrine Of Remulos|race=Tauren,Skyborne|class=DRUID
turnin|Trial of the Lake|qid=28|npc=Tajarri|map=Moonglade|mapid=1450|x=36.3|y=40.1|note=Tajarri, at the Shrine of Remulos|race=Tauren,Skyborne|class=DRUID
accept|Trial of the Sea Lion|qid=30|npc=Tajarri|map=Moonglade|mapid=1450|x=36.3|y=40.1|note=Trial of the Sea Lion, carried: one half pendant in the Sludge Fen in this guide, the other underwater off Silverpine on the way to Hillsbrad at 21; the pendant is handed in after Hillsbrad|race=Tauren,Skyborne|class=DRUID
fly|Thunder Bluff|note=Bunthen Plainswind in Nighthaven flies druids there|race=Tauren,Skyborne|class=DRUID
fly|Ratchet|class=DRUID|note=Fly from Thunder Bluff straight on to Ratchet.
goto|Crossroads flight master|map=The Barrens|mapid=1413|x=51.5|y=30.4|era=1|radius=30|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
fly|Ratchet|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
accept|WANTED: Bruuz|qid=92706|npc=WANTED|map=The Barrens|mapid=1413|x=62.6|y=37.5|why=Starts at an object: WANTED|note=WANTED poster
accept|Smart Drinks|qid=1491|npc=Mebok Mizzyrix|map=The Barrens|mapid=1413|x=62.3|y=37.6|note=For your Wailing Caverns run: Mebok Mizzyrix's next errand, Smart Drinks.
turnin|Chen's Empty Keg|qid=819|npc=Brewmaster Drohn|map=The Barrens|mapid=1413|x=62.2|y=38.4
turnin|Samophlange|qid=902|npc=Sputtervalve|map=The Barrens|mapid=1413|x=62.9|y=37.2
accept|Ziz Fizziks|qid=1483|npc=Sputtervalve|map=The Barrens|mapid=1413|x=62.9|y=37.2|note=Sputtervalve: keep it, Ziz Fizziks is on the Webwinder Path in Stonetalon, at the end of this guide
accept|Wenikee Boltbucket|qid=3921|npc=Sputtervalve|map=The Barrens|mapid=1413|x=62.9|y=37.2|note=Sputtervalve: Wenikee Boltbucket stands on the road north of the Crossroads, on the way to the Sludge Fen
note|Sell and repair|map=The Barrens|mapid=1413|x=62.2|y=37.5
complete|WANTED: Bruuz|qid=92706|map=The Barrens|mapid=1413|x=63.7|y=38.7|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Bruuz (level 20 elite) needs a group of 2. Skip it if you are alone. Collect Bruuz's Dorsal Fin from Bruuz
turnin|WANTED: Bruuz|qid=92706|npc=Gazlowe|map=The Barrens|mapid=1413|x=62.6|y=36.3|note=Gazlowe stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
note|Collect 3 Sunscale Feather from Sunscale Lashtail|map=The Barrens|mapid=1413|x=61.2|y=34|era=1|note=Sunscale Scytheclaws guard the three nests. Most Sunscale raptors drop a Sunscale Feather, and each nest takes one.
complete|The Angry Scytheclaws|qid=905|map=The Barrens|mapid=1413|x=52.6|y=46.1|era=1|note=Use Sunscale Feather; Click Blue Raptor Nest; Click Yellow Raptor Nest; Click Red Raptor Nest
complete|Raptor Horns|qid=865|map=The Barrens|mapid=1413|x=52.6|y=46|era=1|note=Sunscale Scytheclaws hunt the plains around the Raptor Grounds; they drop the horns. Mebok Mizzyrix takes them back in Ratchet; any still missing come with Vrang Wildgore's hills later. South-east toward the coast: the stolen silver lies in a raptor nest north-west of Northwatch Hold. Collect 5 Intact Raptor Horn from Sunscale Scytheclaw
complete|Stolen Silver|qid=3281|map=The Barrens|mapid=1413|x=58|y=53.9|era=1|note=Collect Stolen Silver
complete|Stolen Booty|qid=888|map=The Barrens|mapid=1413|x=62.6|y=49.6|era=1|note=East to the beach, at the south end of the pirate camp: the crate of boots and the fragile crate with the lens sit there, and Baron Longshore (16) stands beside them. Collect Shipment of Boots from Drizzlik's Emporium; Collect Telescopic Lens from Fragile - Do Not Drop
complete|WANTED: Baron Longshore|qid=895|map=The Barrens|mapid=1413|x=63.3|y=49|era=1|note=Collect Baron Longshore's Head from Baron Longshore
turnin|Raptor Horns|qid=865|npc=Mebok Mizzyrix|map=The Barrens|mapid=1413|x=62.3|y=37.6|note=Back north along the beach to Ratchet. Mebok Mizzyrix, beside the WANTED poster
accept|Smart Drinks|qid=1491|npc=Mebok Mizzyrix|map=The Barrens|mapid=1413|x=62.3|y=37.6|note=For your Wailing Caverns run: Mebok Mizzyrix's next errand, Smart Drinks.
turnin|Stolen Booty|qid=888|npc=Gazlowe|map=The Barrens|mapid=1413|x=62.6|y=36.3|note=Gazlowe stands upstairs in his building: go up inside, the arrow cannot tell the floors apart. Gazlowe, upstairs
turnin|WANTED: Baron Longshore|qid=895|npc=Gazlowe|map=The Barrens|mapid=1413|x=62.6|y=36.3
goto|Ratchet flight master|map=The Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30
fly|Crossroads
turnin|The Angry Scytheclaws|qid=905|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
accept|Jorn Skyseer|qid=3261|npc=Sergra Darkthorn|map=The Barrens|mapid=1413|x=52.2|y=31
turnin|Stolen Silver|qid=3281|npc=Gazrog|map=The Barrens|mapid=1413|x=51.9|y=30.3
complete|The Principal Source|qid=6127|map=The Barrens|mapid=1413|x=48.4|y=18.9|era=1|note=Hula'mahi beside Tonga Runetotem sells Earthroot, three at a time until he restocks. Use Empty Dreadmist Peak Sampler; Collect Filled Dreadmist Peak Sampler from Dreadmist Peak Pool|race=Tauren,Skyborne|class=DRUID
turnin|The Principal Source|qid=6127|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9|race=Tauren,Skyborne|class=DRUID
accept|Gathering the Cure|qid=6128|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9|race=Tauren,Skyborne|class=DRUID
complete|Gathering the Cure|qid=6128|map=The Barrens|mapid=1413|x=54.8|y=40.1|era=1|note=Lost Barrens Kodos roam the plains around the Kolkar camp north-west of Regthar Deathgate; herbalists pick Earthroot there too. Collect 5 Kodo Horn from Lost Barrens Kodo; Collect 5 Earthroot|race=Tauren,Skyborne|class=DRUID
complete|Raptor Horns|qid=865|map=The Barrens|mapid=1413|x=44.7|y=14.3|era=1|note=North to the Dry Hills: Serena Bloodfeather leads the Witchwing harpies in the hills to the west. Careful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols. Collect 5 Intact Raptor Horn from Sunscale Scytheclaw: Raptor Horns, if still open: Sunscale Scytheclaws prowl among the lions below Vrang Wildgore's camp
complete|Serena Bloodfeather|qid=876|map=The Barrens|mapid=1413|x=39.2|y=12.2|era=1|note=Collect Serena's Head from Serena Bloodfeather
turnin|The Hermit Tanner|qid=95495|npc=Walton|map=The Barrens|mapid=1413|x=42|y=11.4|note=Walton, the hermit, stands on the ridge behind Vrang Wildgore's camp.
accept|Trouble in the Valley|qid=95621|npc=Walton|map=The Barrens|mapid=1413|x=42|y=11.4
complete|Trouble in the Valley|qid=95621|map=The Barrens|mapid=1413|x=41.8|y=15.6|era=1|note=Corporal Adamore and his marines hold the wrecked caravan south of Walton. The marines are linked: pulling one calls the rest. Pull from the edge and run; they leash short, so you can thin the camp one at a time before tackling the Corporal. Collect Benedict's Orders from Corporal Adamore
turnin|Trouble in the Valley|qid=95621|npc=Walton|map=The Barrens|mapid=1413|x=42|y=11.4
accept|Unwelcome Guests|qid=95508|npc=Walton|map=The Barrens|mapid=1413|x=42|y=11.4
complete|Unwelcome Guests|qid=95508|note=Assist Walton: Assist Walton: stay by him when Terry Longdrink and the Kul Tiras marines come up the ridge
turnin|Unwelcome Guests|qid=95508|npc=Walton|map=The Barrens|mapid=1413|x=42|y=11.4
turnin|Wenikee Boltbucket|qid=3921|npc=Wenikee Boltbucket|map=The Barrens|mapid=1413|x=49|y=11.2|note=East from Walton toward the Sludge Fen: Wenikee Boltbucket stands at the camp on the road north of the Crossroads.
accept|Nugget Slugs|qid=3922|npc=Wenikee Boltbucket|map=The Barrens|mapid=1413|x=49|y=11.2
accept|Ignition|qid=858|npc=Wizzlecrank's Shredder|map=The Barrens|mapid=1413|x=56.5|y=7.4|note=Wizzlecrank's Shredder stands inside the Venture Co. camp in the Sludge Fen; Supervisor Lugwizzle carries the key.
complete|Ignition|qid=858|map=The Barrens|mapid=1413|x=56.3|y=8.6|era=1|note=Collect Ignition Key from Supervisor Lugwizzle
turnin|Ignition|qid=858|npc=Wizzlecrank's Shredder|map=The Barrens|mapid=1413|x=56.5|y=7.4
accept|The Escape|qid=863|npc=Wizzlecrank's Shredder|map=The Barrens|mapid=1413|x=56.5|y=7.4
note|Collect Half Pendant of Aquatic Agility from Strange Lockbox|map=The Barrens|mapid=1413|x=56.7|y=8.3|era=1|race=Tauren,Skyborne|class=DRUID|note=The Strange Lockbox lies at the north edge of the Sludge Fen, by the Venture Co. tower. It holds the Half Pendant of Aquatic Agility for Trial of the Sea Lion.
goto|The Escape|map=The Barrens|mapid=1413|x=55.4|y=7.7|era=1|radius=30|note=Wizzlecrank drives his shredder out of the camp: stay with him and kill whatever attacks him. Sputtervalve takes it in Ratchet. Careful: The route leads west and climbs a ramp. Once you reach the top, two Venture Company mobs ambush you.
complete|The Escape|qid=863|note=Escort Wizzlecrank out of the Venture Co. drill site
complete|Nugget Slugs|qid=3922|map=The Barrens|mapid=1413|x=55.5|y=8|era=1|note=The tool buckets with the slugs lie around the Venture Co. drill site in the Sludge Fen. Collect 15 Nugget Slug from Tool Bucket
complete|Miner's Fortune|qid=896|map=The Barrens|mapid=1413|x=59.6|y=3.8|era=1|note=The Venture Co. Overseers and Enforcers at the mine in the north-east corner of the zone drop the Cats Eye Emerald. Collect Cats Eye Emerald from Venture Co. Overseer
turnin|Nugget Slugs|qid=3922|npc=Wenikee Boltbucket|map=The Barrens|mapid=1413|x=49|y=11.2|note=West from the mine to Wenikee Boltbucket's camp, then south down the road to the Crossroads.
accept|Rilli Greasygob|qid=3923|npc=Wenikee Boltbucket|map=The Barrens|mapid=1413|x=49|y=11.2|note=Keep it: Rilli Greasygob is in Orgrimmar's Valley of Honor, on the Orgrimmar trip at 20|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|Serena Bloodfeather|qid=876|npc=Darsok Swiftdagger|map=The Barrens|mapid=1413|x=51.6|y=30.9|note=South down the road to the Crossroads: Darsok Swiftdagger stands on the tower platform, Tonga Runetotem at the south gate.
accept|Letter to Jin'Zil|qid=1060|npc=Darsok Swiftdagger|map=The Barrens|mapid=1413|x=51.6|y=30.9
turnin|Gathering the Cure|qid=6128|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9|race=Tauren,Skyborne|class=DRUID
accept|Curing the Sick|qid=6129|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9|note=He gives you the Curative Animal Salve|race=Tauren,Skyborne|class=DRUID
complete|Verog the Dervish|qid=851|map=The Barrens|mapid=1413|x=53.1|y=41.7|era=1|note=Verog the Dervish doesn't wander on his own: he comes out when you kill the Kolkar centaurs at the Stagnant Oasis. Collect Verog's Head from Verog the Dervish
complete|The Stagnant Oasis|qid=877|map=The Barrens|mapid=1413|x=55.6|y=42.8|era=1|note=Use Dried Seeds; Click Bubbling Fissure: Underwater
complete|Curing the Sick|qid=6129|map=The Barrens|mapid=1413|x=56.9|y=39|era=1|note=Use Curative Animal Salve; Kill 10 Sickly Gazelle: Sickly Gazelle: use the Curative Animal Salve on them; they roam the plains all around the Crossroads|race=Tauren,Skyborne|class=DRUID
complete|Lost in Battle|qid=4921|map=The Barrens|mapid=1413|x=49.3|y=50.3|era=1|note=The Bristleback quilboar camps spread over the plains north of Camp Taurajo, either side of the Gold Road. Mankrik's wife lies at their north edge, on your way south. Leave the quilboar for now: Mangletooth in Camp Taurajo wants the same camps cleared. Lakota'mani, a grey kodo (level 22), sometimes wanders here: his hoof starts a quest. Leave him alone below level 21. Talk to Beaten Corpse
accept|Tribes at War|qid=878|npc=Mangletooth|map=The Barrens|mapid=1413|x=44.5|y=59.2|note=Follow the Gold Road south to Camp Taurajo. Mangletooth, in the cage
note|Get the flight path at Camp Taurajo|npc=Omusa Thunderhorn|map=The Barrens|mapid=1413|x=44.4|y=59.1
turnin|Jorn Skyseer|qid=3261|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1
accept|Ishamuhale|qid=882|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1
complete|Tribes at War|qid=878|map=The Barrens|mapid=1413|x=45.1|y=55.3|era=1|note=Back north into the Bristleback camps. Any Bristleback can drop a tusk for Mankrik, so collect them while you kill these for Mangletooth. Keep one Blood Shard. Kill 6 Bristleback Water Seeker; Kill 12 Bristleback Thornweaver; Kill 12 Bristleback Geomancer
complete|Consumed by Hatred|qid=899|map=The Barrens|mapid=1413|x=43.8|y=48.2|era=1|note=Collect 60 Bristleback Quilboar Tusk from Bristleback Water Seeker
turnin|Tribes at War|qid=878|npc=Mangletooth|map=The Barrens|mapid=1413|x=44.5|y=59.2
accept|Blood Shards of Agamaggan|qid=5052|npc=Mangletooth|map=The Barrens|mapid=1413|x=44.5|y=59.2
complete|Blood Shards of Agamaggan|qid=5052|map=The Barrens|mapid=1413|x=43.2|y=55.7|era=1|note=Collect Blood Shard from Bristleback Geomancer
accept|Lakota'mani|qid=883
goto|Bristleback Geomancers|map=The Barrens|mapid=1413|x=41.6|y=45.8|era=1|radius=30|class=WARRIOR,ROGUE,PRIEST,SHAMAN,WARLOCK|note=Orgrimmar's level 20 class quests come right after the Crossroads, and they are offered only from 20. Still short of 20? The Bristleback Geomancers (19-20) hold Agama'gor around you: kill them until level 20. Or, with a group, run the Wailing Caverns dungeon instead.
level|20|note=grind on Bristleback Geomancer|class=WARRIOR,ROGUE,PRIEST,SHAMAN,WARLOCK
turnin|The Stagnant Oasis|qid=877|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9|note=North up the Gold Road to the Crossroads: Tonga Runetotem at the south gate, Mankrik by the inn, Korran west of the north gate. Keep the Blood Shard: Mangletooth takes it on the next stop in Camp Taurajo.
accept|Altered Beings|qid=880|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9|note=Tonga Runetotem: the Oasis Snapjaws at Lushwater Oasis, with Hezrul Bloodmark after the Orgrimmar trip
turnin|Consumed by Hatred|qid=899|npc=Mankrik|map=The Barrens|mapid=1413|x=51.9|y=31.6
turnin|Lost in Battle|qid=4921|npc=Mankrik|map=The Barrens|mapid=1413|x=51.9|y=31.6
accept|Her Name Is Olgra|qid=95774|npc=Mankrik|map=The Barrens|mapid=1413|x=51.9|y=31.6|note=Mankrik offers Her Name Is Olgra once Lost in Battle is handed in
note|Korran's Egg Hunt waits for this guide's last Crossroads stop: its eggs come on the next The Barrens guide's walk south, at about 25.
fly|Orgrimmar|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Train your level 20 ranks in Orgrimmar now: fly from Devrak on the Crossroads' tower.
train|Train at your class trainer|map=Durotar|mapid=1411|x=40.6|y=68.4|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Sorek is in the Valley of Honor, Searn Firewarder in the Valley of Wisdom.
accept|Speak with Ruga|qid=1823|npc=Sorek|map=Orgrimmar|mapid=1454|x=80.3|y=32.3|class=WARRIOR
accept|Call of Water|qid=1528|npc=Searn Firewarder|map=Orgrimmar|mapid=1454|x=38.2|y=37.8|class=SHAMAN
turnin|Rilli Greasygob|qid=3923|npc=Rilli Greasygob|map=Orgrimmar|mapid=1454|x=76.2|y=24.4|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Rilli Greasygob stands by the Valley of Honor's water, east of the Drag.
accept|The Shattered Salute|qid=2460|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43.2|y=53.6|class=ROGUE
complete|The Shattered Salute|qid=2460|note=Shenthul|class=ROGUE
turnin|The Shattered Salute|qid=2460|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43.2|y=53.6|class=ROGUE
accept|Deep Cover|qid=2458|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43.2|y=53.6|note=Deep Cover: Taskmaster Fizzule, by the Sludge Fen on the next guide's walk north|class=ROGUE
turnin|Hex of Weakness|qid=5654|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.6|y=87.3|note=Ur'kyo stands in the Valley of Spirits on the city's west side. Ur'kyo: Hex of Weakness|race=Troll|class=PRIEST
accept|Devourer of Souls|qid=1507|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|class=WARLOCK|note=The Cleft of Shadow is the canyon under the Valley of Strength.
turnin|Devourer of Souls|qid=1507|npc=Cazul|map=Orgrimmar|mapid=1454|x=47.4|y=46.6|note=Cazul, a few steps away|class=WARLOCK
accept|Blind Cazul|qid=1508|npc=Cazul|map=Orgrimmar|mapid=1454|x=47.4|y=46.6|class=WARLOCK
turnin|Blind Cazul|qid=1508|npc=Zankaja|map=Orgrimmar|mapid=1454|x=37.1|y=59.4|note=Zankaja, Valley of Strength|class=WARLOCK
accept|News of Dogran|qid=1509|npc=Zankaja|map=Orgrimmar|mapid=1454|x=37.1|y=59.4|class=WARLOCK
turnin|Shadowguard|qid=5680|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.6|y=87.3|note=Ur'kyo stands in the Valley of Spirits, on the city's west side. Ur'kyo: Shadowguard|race=Troll|class=PRIEST
accept|Dark Sacrifice|qid=5646|npc=Ur'kyo|map=Orgrimmar|mapid=1454|x=35.6|y=87.3|note=Ur'kyo: Aelthalyste in the Undercity, two guides on|race=Scourge|class=PRIEST
goto|Crossroads flight master|map=The Barrens|mapid=1413|x=51.5|y=30.4|era=1|radius=30|class=PALADIN
fly|Camp Taurajo|class=PALADIN|note=Train your level 20 ranks: Alodan the Hopeful teaches Paladins in Thunder Bluff; Orgrimmar has no Paladin trainer. You have no flight path there yet: fly to Camp Taurajo, head west through Mulgore and up a lift, and take the flight path from Tal on the central rise.
note|Get the flight path at Thunder Bluff|npc=Tal|map=Thunder Bluff|mapid=1456|x=46.8|y=50|class=PALADIN
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|class=PALADIN
goto|Crossroads flight master|map=The Barrens|mapid=1413|x=51.5|y=30.4|era=1|radius=30|class=DRUID
fly|Thunder Bluff|class=DRUID|note=Fly from the Crossroads to Thunder Bluff and train your level 20 ranks: Turak Runetotem is on Elder Rise. Cat Form and Cure Poison follow in Moonglade on the same trip, then Bunthen Plainswind flies you back here and on to Ratchet.
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|class=DRUID
level|20|class=DRUID
accept|The Great Cat Spirit|qid=98340|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|race=Skyborne,Tauren|class=DRUID
turnin|Curing the Sick|qid=6129|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|race=Tauren,Skyborne|class=DRUID|note=Cast Teleport: Moonglade. Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart.
accept|Power over Poison|qid=6130|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Tauren,Skyborne|class=DRUID
goto|Cast Teleport: Moonglade|map=Moonglade|mapid=1450|x=56.3|y=32.5|era=1|radius=30|race=Skyborne|class=DRUID
turnin|The Great Cat Spirit|qid=98340|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Skyborne,Tauren|class=DRUID|note=Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart.
accept|The Great Cat Spirit|qid=98405|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Tauren|class=DRUID
accept|The Great Windborne Cat Spirit|qid=98341|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Skyborne|class=DRUID
turnin|Moonglade|qid=94913|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|note=Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart. Dendrite Starblaze: the welcome from Turak Runetotem|race=Skyborne|class=DRUID
turnin|The Great Cat Spirit|qid=98405|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|race=Tauren|class=DRUID|note=Tauren: the Great Cat Spirit waits on the southern hill above the bridge. Skyborne: the Avatar of Saeyleenan stands south of the twin bridges. Then the dens east of the lake: leave your form, click the statue at the entrance for five minutes of stealth, keep clear of the spirits inside and take one of each relic; the Relic of the Silent Shadow lies at the foot of the white cat statue. Careful: the spirits are Territorial Terrans (level 60) that kill whoever they see: stay off their paths, and click the statue again before the stealth runs out.
accept|The Great Cat Spirit|qid=98342|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|race=Tauren|class=DRUID
turnin|The Great Windborne Cat Spirit|qid=98341|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|race=Skyborne|class=DRUID
accept|The Great Windborne Cat Spirit|qid=98404|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|race=Skyborne|class=DRUID
complete|The Great Cat Spirit|qid=98342|map=Moonglade|mapid=1450|x=72.4|y=66|era=1|note=Collect Relic of the Fang; Collect Relic of the Claw; Collect Relic of the Silent Shadow|race=Tauren|class=DRUID
complete|The Great Windborne Cat Spirit|qid=98404|map=Moonglade|mapid=1450|x=72.4|y=66|era=1|note=Collect Relic of the Fang; Collect Relic of the Claw; Collect Relic of the Silent Shadow|race=Skyborne|class=DRUID
turnin|The Great Cat Spirit|qid=98342|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|race=Tauren|class=DRUID
accept|Blessings of the Great Cat Spirit|qid=98739|npc=Great Cat Spirit|map=Moonglade|mapid=1450|x=54.5|y=75|era=1|race=Tauren|class=DRUID
turnin|The Great Windborne Cat Spirit|qid=98404|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|race=Skyborne|class=DRUID
accept|Blessings of the Great Windborne Cat Spirit|qid=98738|npc=Avatar of Saeyleenan|map=Moonglade|mapid=1450|x=44|y=73.4|race=Skyborne|class=DRUID
turnin|Blessings of the Great Cat Spirit|qid=98739|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|note=Dendrite Starblaze stands upstairs in his building in Nighthaven: go up inside, the arrow cannot tell the floors apart. Dendrite Starblaze, Nighthaven|race=Tauren|class=DRUID
turnin|Blessings of the Great Windborne Cat Spirit|qid=98738|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Skyborne|class=DRUID
accept|To Thunder Bluff|qid=98362|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|race=Skyborne,Tauren|class=DRUID
fly|Thunder Bluff|note=Bunthen Plainswind in Nighthaven flies druids there|class=DRUID
turnin|Power over Poison|qid=6130|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|note=Turak Runetotem: Cure Poison|race=Tauren,Skyborne|class=DRUID
turnin|To Thunder Bluff|qid=98362|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|note=Turak Runetotem: Cat Form|race=Skyborne,Tauren|class=DRUID
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|class=PALADIN,DRUID|note=Fly from Thunder Bluff on to Ratchet.
fly|Ratchet|class=PALADIN,DRUID
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Fly on to Ratchet from Doras on the tower in the Valley of Strength.
fly|Ratchet|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|Miner's Fortune|qid=896|npc=Wharfmaster Dizzywig|map=The Barrens|mapid=1413|x=63.3|y=38.4
turnin|The Escape|qid=863|npc=Sputtervalve|map=The Barrens|mapid=1413|x=62.9|y=37.2
turnin|Raptor Horns|qid=865|npc=Mebok Mizzyrix|map=The Barrens|mapid=1413|x=62.3|y=37.6
accept|The Guns of Northwatch|qid=891|npc=Captain Thalo'thas Brightsun|map=The Barrens|mapid=1413|x=62.2|y=39
note|Sell and repair|map=The Barrens|mapid=1413|x=62.2|y=38.4
complete|The Guns of Northwatch|qid=891|map=The Barrens|mapid=1413|x=62|y=51.7|era=1|note=South along the beach past the pirate camp to Northwatch Hold, on the coast. The Theramore Marines and Preservers (15-16) drop the medals; Captain Fairmount (20) and the two cannoneers (19) stand in the keep and on its walls. Careful: Each named target is linked to a healer and guards, and Fairmount has three extra marines with her. Killing the healer first makes the fight easier. Collect 10 Theramore Medal from Theramore Marine; Kill Captain Fairmount: On the top floor; Kill Cannoneer Whessan: On the top floor; Kill Cannoneer Smythe: Upstairs
accept|Free From the Hold|qid=898|npc=Gilthares Firebough|map=The Barrens|mapid=1413|x=61.9|y=54.9|note=Gilthares Firebough is chained inside the hold. Talk to him to start the escort and stay close: Theramore soldiers attack on the way out. He walks you back to Ratchet. Inside
goto|Ratchet|map=The Barrens|mapid=1413|x=62.3|y=39.1|era=1|radius=30
complete|Free From the Hold|qid=898|note=Escort Gilthares Firebough back to Ratchet
turnin|Free From the Hold|qid=898|npc=Captain Thalo'thas Brightsun|map=The Barrens|mapid=1413|x=62.2|y=39
turnin|The Guns of Northwatch|qid=891|npc=Captain Thalo'thas Brightsun|map=The Barrens|mapid=1413|x=62.2|y=39
accept|Smart Drinks|qid=1491|npc=Mebok Mizzyrix|map=The Barrens|mapid=1413|x=62.3|y=37.6|note=Your Wailing Caverns quests, if you have not taken them yet: Mebok Mizzyrix beside the WANTED poster, Crane Operator Bigglefuzz on the dock by the flight master. The run is later in this guide, after Hezrul Bloodmark.
accept|Trouble at the Docks|qid=959|npc=Crane Operator Bigglefuzz|map=The Barrens|mapid=1413|x=63|y=37.6
turnin|Call of Water|qid=1528|npc=Islen Waterseer|map=The Barrens|mapid=1413|x=65.8|y=43.8|class=SHAMAN|note=Islen Waterseer waits on the hill south of Ratchet, on your way north.
accept|Call of Water|qid=1530|npc=Islen Waterseer|map=The Barrens|mapid=1413|x=65.8|y=43.8|class=SHAMAN
note|Collect Fresh Zhevra Carcass from Zhevra Runner: Fresh Zhevra Carcass, from any zhevra; Zhevra Chargers graze around the tree|map=The Barrens|mapid=1413|x=61.3|y=50.1|era=1|note=Ishamuhale, a big Sunscale raptor, only comes to a fresh kill: loot a Fresh Zhevra Carcass from a zhevra, then use it at the Dead Tree north-west of Ratchet, north of the road to the Crossroads, and be ready when he arrives.
complete|Ishamuhale|qid=882|map=The Barrens|mapid=1413|x=60|y=30.2|era=1|note=Use Fresh Zhevra Carcass: At the Dead Tree: summons Ishamuhale; Collect Ishamuhale's Fang from Ishamuhale
turnin|News of Dogran|qid=1509|npc=Gazrog|map=The Barrens|mapid=1413|x=51.9|y=30.3|note=Gazrog, by the Crossroads' north gate|class=WARLOCK
accept|News of Dogran|qid=1510|npc=Gazrog|map=The Barrens|mapid=1413|x=51.9|y=30.3|class=WARLOCK
goto|Ken'zigla|map=Stonetalon Mountains|mapid=1442|x=73.3|y=95.1|era=1|radius=30|race=Orc,Troll,Scourge|class=WARLOCK
turnin|News of Dogran|qid=1510|npc=Ken'zigla|map=Stonetalon Mountains|mapid=1442|x=73.2|y=95.1|class=WARLOCK
turnin|Letter to Jin'Zil|qid=1060|npc=Witch Doctor Jin'Zil|map=Stonetalon Mountains|mapid=1442|x=74.5|y=97.8|class=WARLOCK
level|20|class=WARLOCK|note=Ken'zigla lives in Malaka'jin, the troll village just inside Stonetalon at the end of the road west from Regthar Deathgate.
accept|Ken'zigla's Draught|qid=1511|npc=Ken'zigla|map=Stonetalon Mountains|mapid=1442|x=73.2|y=95.1|class=WARLOCK
goto|Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4|era=1|radius=30|race=Orc,Troll,Scourge|class=WARLOCK
turnin|Verog the Dervish|qid=851|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4
accept|Hezrul Bloodmark|qid=852|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4
complete|Hezrul Bloodmark|qid=852|map=The Barrens|mapid=1413|x=46|y=41.1|era=1|note=Hezrul Bloodmark leads the Kolkar on the west shore of Lushwater Oasis, south of Regthar Deathgate. He walks that shore, from about 46,36 in the north to 46,42 in the south: if he isn't at the arrow, follow the shore until you meet him. Hand his head to Regthar Deathgate on your last Crossroads stop. Oasis Snapjaws crawl in the oasis' water there: their shells are for Tonga Runetotem. Collect Hezrul's Head from Hezrul Bloodmark
complete|Altered Beings|qid=880|map=The Barrens|mapid=1413|x=45.9|y=40.4|era=1|note=Collect 8 Altered Snapjaw Shell from Oasis Snapjaw
accept|Deviate Hides|qid=1486|npc=Nalpak|map=The Barrens|mapid=1413|x=46|y=35.7|era=1|note=For your Wailing Caverns run: Nalpak and Ebru stand in a hidden cave in the rocks above the entrance, at the north end of the oasis' west shore: climb up from the west side. Follow the arrow up.
accept|Deviate Eradication|qid=1487|npc=Ebru|map=The Barrens|mapid=1413|x=46|y=35.7|era=1
goto|Wailing Caverns|map=The Barrens|mapid=1413|x=46|y=36.5|era=1|radius=30|note=Wailing Caverns is a dungeon for a group of five, about levels 17 to 24, and a full run takes about an hour. Its mouth is just north of Hezrul Bloodmark's shore, at the north end of Lushwater Oasis, under Nalpak's cave. In the caves before the portal: Mad Magglish, stealthed, with the 99-Year-Old Port (he moves between a few spots and comes back slowly: leave him if he's gone). Inside: the Deviates for Ebru, and their hides for Nalpak (they drop rarely: one run may not be enough, so leave the rest for another run), Wailing Essence from the Ectoplasms. After the four Fanglords, the Disciple of Naralex at the entrance leads you to Naralex: Mutanus the Devourer drops the Glowing Shard: its quest (someone in Ratchet, then Falla Sagewind above the caverns) is not on this route; the Dungeons page's hand-in guide takes it.
complete|Deviate Hides|qid=1486|map=The Barrens|mapid=1413|x=46|y=36.4|era=1|note=Collect 20 Deviate Hide from Deviate Coiler
complete|Deviate Eradication|qid=1487|note=Deviate Ravager; Deviate Viper; Deviate Shambler; Deviate Dreadfang: Deviate Eradication
complete|Smart Drinks|qid=1491|map=The Barrens|mapid=1413|x=46|y=33.9|era=1|note=Collect 6 Wailing Essence from Devouring Ectoplasm: Wailing Essence: the Ectoplasms
complete|Trouble at the Docks|qid=959|map=The Barrens|mapid=1413|x=45.7|y=33.6|era=1|note=Collect 99-Year-Old Port from Mad Magglish: 99-Year-Old Port: Mad Magglish
turnin|Deviate Hides|qid=1486|npc=Nalpak|map=The Barrens|mapid=1413|x=46|y=35.7|era=1|note=Back out of the caverns and up to the cave above the entrance.
turnin|Deviate Eradication|qid=1487|npc=Ebru|map=The Barrens|mapid=1413|x=46|y=35.7|era=1
complete|Her Name Is Olgra|qid=95774|map=The Barrens|mapid=1413|x=49.8|y=45.7|era=1|note=On the way back down the Gold Road to Camp Taurajo: the Razormane Raiders among the Bristleback camps, either side of the road north of the camp, carry Olgra's Adornments. Hand them to Mankrik on your last Crossroads stop. Collect 4 Olgra's Adornments from Razormane Raider
turnin|Ishamuhale|qid=882|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1|note=Down the Gold Road to Camp Taurajo again.
accept|Enraged Thunder Lizards|qid=907|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1
accept|The Ashenvale Hunt|qid=6382|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1|note=Keep it: Senani Thunderheart in Ashenvale, next guide
turnin|Speak with Ruga|qid=1823|npc=Ruga Ragetotem|map=The Barrens|mapid=1413|x=44.7|y=59.4|note=Ruga Ragetotem, inside|class=WARRIOR
turnin|Ken'zigla's Draught|qid=1511|npc=Grunt Logmar|map=The Barrens|mapid=1413|x=44.6|y=59.2|class=WARLOCK
accept|Dogran's Captivity|qid=1515|npc=Grunt Logmar|map=The Barrens|mapid=1413|x=44.6|y=59.2|class=WARLOCK
turnin|Blood Shards of Agamaggan|qid=5052|npc=Mangletooth|map=The Barrens|mapid=1413|x=44.5|y=59.2|note=Mangletooth, in the cage
turnin|Lakota'mani|qid=883|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1
goto|Grunt Dogran|map=The Barrens|mapid=1413|x=43.3|y=47.9|era=1|radius=30|class=WARLOCK
turnin|Dogran's Captivity|qid=1515|npc=Grunt Dogran|map=The Barrens|mapid=1413|x=43.3|y=47.9|class=WARLOCK|note=Dogran is chained up in the quilboar camp west of the road.
accept|Love's Gift|qid=1512|npc=Grunt Dogran|map=The Barrens|mapid=1413|x=43.3|y=47.9|note=Keep it: Gan'rul Bloodeye in Orgrimmar, on the next guide's Orgrimmar stop|class=WARLOCK
complete|Enraged Thunder Lizards|qid=907|map=The Barrens|mapid=1413|x=43.5|y=49.2|era=1|note=Thunderheads graze on the plains just south of Camp Taurajo. Owatanka, a blue thunder lizard (level 24), roams among them: his Tailspike starts a quest. Leave him alone below level 23. Collect 3 Thunder Lizard Blood from Stormsnout
accept|Owatanka|qid=884
turnin|Enraged Thunder Lizards|qid=907|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1|note=Warriors: take Trial at the Field of Giants from Ruga Ragetotem now: it runs for 30 minutes from the accept. The antennae come first, at the Silithid Mounds south of the camp, then straight back to Ruga Ragetotem; the thunderhawks after.
accept|Cry of the Thunderhawk|qid=913|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1
turnin|Owatanka|qid=884|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1
accept|Trial at the Field of Giants|qid=1824|npc=Ruga Ragetotem|map=The Barrens|mapid=1413|x=44.7|y=59.4|note=Ruga Ragetotem, inside|class=WARRIOR
complete|Trial at the Field of Giants|qid=1824|map=The Barrens|mapid=1413|x=45.1|y=69|era=1|note=The antennae vanish fifteen minutes after they drop: kill the Silithid Swarmers and Creepers at the Silithid Mounds in the Field of Giants, south of Camp Taurajo, until you have five, then take them straight to Ruga Ragetotem in Camp Taurajo, before the thunderhawks. Careful: Silithid Swarmers (level 21-22) cast Silithid Swarm both in and out of combat, which brings several small adds; Silithid Creepers (level 20-21) periodically cast Silithid Creeper Egg in combat, which spawns extra adds. A Silithid Harvester (24, rare) also wanders the mounds: leave it. Collect 5 Twitching Antenna from Silithid Creeper: Twitching Antennae from the silithid|class=WARRIOR
turnin|Trial at the Field of Giants|qid=1824|npc=Ruga Ragetotem|map=The Barrens|mapid=1413|x=44.7|y=59.4|note=Back north into Camp Taurajo before the antennae fade: Ruga Ragetotem is inside. Ruga Ragetotem, inside|class=WARRIOR
accept|Speak with Thun'grim|qid=1825|npc=Ruga Ragetotem|map=The Barrens|mapid=1413|x=44.7|y=59.4|class=WARRIOR
complete|Cry of the Thunderhawk|qid=913|map=The Barrens|mapid=1413|x=44.5|y=61.6|era=1|note=Thunderhawk Cloudscrapers circle over the plains south of the camp. Collect Thunderhawk Wings from Thunderhawk Hatchling
turnin|Call of Water|qid=1530|npc=Brine|map=The Barrens|mapid=1413|x=43.4|y=77.5|class=SHAMAN|note=Brine's hut is on the ridge above the quilboar watering hole, south of Camp Taurajo.
accept|Call of Water|qid=1535|npc=Brine|map=The Barrens|mapid=1413|x=43.4|y=77.5|class=SHAMAN
complete|Call of Water|qid=1535|map=The Barrens|mapid=1413|x=44.3|y=76.8|era=1|note=Use Empty Brown Waterskin; Collect Filled Brown Waterskin from Quilboar Watering Hole: Fill the Empty Brown Waterskin at the quilboar watering hole|class=SHAMAN
turnin|Call of Water|qid=1535|npc=Brine|map=The Barrens|mapid=1413|x=43.4|y=77.5|class=SHAMAN
accept|Call of Water|qid=1536|npc=Brine|map=The Barrens|mapid=1413|x=43.4|y=77.5|note=Keep it: the Spring Well is beside Tarren Mill, on the Hillsbrad guide|class=SHAMAN
turnin|Cry of the Thunderhawk|qid=913|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1|note=Back north into Camp Taurajo on the way to the Crossroads: Jorn takes the thunderhawk wings.
turnin|Altered Beings|qid=880|npc=Tonga Runetotem|map=The Barrens|mapid=1413|x=52.2|y=31.9|note=North up the Gold Road to the Crossroads: Tonga Runetotem at the south gate, Mankrik by the inn, Korran west of the north gate.
turnin|Her Name Is Olgra|qid=95774|npc=Mankrik|map=The Barrens|mapid=1413|x=51.9|y=31.6
accept|Egg Hunt|qid=868|npc=Korran|map=The Barrens|mapid=1413|x=51|y=29.6|note=Korran, west of the north gate: keep Egg Hunt, its eggs lie on the next The Barrens guide's walk south from Camp Taurajo, at about 25
turnin|Speak with Thun'grim|qid=1825|npc=Thun'grim Firegaze|map=The Barrens|mapid=1413|x=57.2|y=30.3|class=WARRIOR|note=Thun'grim Firegaze camps beside the road east of the Crossroads.
note|He offers Brutal Armor next (1838, level 30): it needs Razorfen Kraul and sends you all over Kalimdor and the Eastern Kingdoms. The Warrior class guide Brutal Armor covers it.|class=WARRIOR
turnin|Hezrul Bloodmark|qid=852|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4
accept|Counterattack!|qid=4021|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4
complete|Counterattack!|qid=4021|map=The Barrens|mapid=1413|x=44.4|y=28.1|era=1|note=Speak to Regthar Deathgate again to start the attack: the Kolkar charge the bunkers just west of him in waves. Fight beside the grunts until Warlord Krom'zar (elite, 20) arrives with two bodyguards, usually from the south, then click the banner over his body. Collect Piece of Krom'zar's Banner from Krom'zar's Banner
turnin|Counterattack!|qid=4021|npc=Regthar Deathgate|map=The Barrens|mapid=1413|x=45.3|y=28.4
goto|Seereth Stonebreak's camp|map=The Barrens|mapid=1413|x=35.3|y=27.9|era=1|radius=30
turnin|The Spirits of Stonetalon|qid=1061|npc=Seereth Stonebreak|map=The Barrens|mapid=1413|x=35.2|y=27.8|note=Seereth Stonebreak and Makaba Flathoof share the camp on the road west to Stonetalon.
accept|Goblin Invaders|qid=1062|npc=Seereth Stonebreak|map=The Barrens|mapid=1413|x=35.2|y=27.8|note=Seereth Stonebreak: the Venture loggers at Windshear Crag
accept|Avenge My Village|qid=6548|npc=Makaba Flathoof|map=The Barrens|mapid=1413|x=35.1|y=27.8
complete|Avenge My Village|qid=6548|map=Stonetalon Mountains|mapid=1442|x=81.7|y=87.4|era=1|note=The Grimtotem camp is just north of Makaba Flathoof, a short walk off the road: Ruffians and Mercenaries stand among the tents. Kill 8 Grimtotem Ruffian; Kill 6 Grimtotem Mercenary
turnin|Avenge My Village|qid=6548|npc=Makaba Flathoof|map=The Barrens|mapid=1413|x=35.1|y=27.8|note=Back down to Makaba Flathoof.
accept|Kill Grundig Darkcloud|qid=6629|npc=Makaba Flathoof|map=The Barrens|mapid=1413|x=35.1|y=27.8|note=Grundig Darkcloud waits up the Webwinder Path
goto|Malaka'jin|map=Stonetalon Mountains|mapid=1442|x=73.3|y=95.1|era=1|radius=30
turnin|Letter to Jin'Zil|qid=1060|npc=Witch Doctor Jin'Zil|map=Stonetalon Mountains|mapid=1442|x=74.5|y=97.8|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID|note=Follow the road on west from Seereth Stonebreak into Stonetalon. The troll village of Malaka'jin sits at the entrance of the canyon.
accept|Blood Feeders|qid=6461|npc=Xen'Zilla|map=Stonetalon Mountains|mapid=1442|x=71.2|y=95|note=Xen'Zilla: the spiders along the Webwinder Path
complete|Kill Grundig Darkcloud|qid=6629|map=Stonetalon Mountains|mapid=1442|x=73.7|y=86.1|era=1|note=North up the road from Malaka'jin: Grundig Darkcloud and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers and Venomspitters lurk in the webs on both sides of the path all the way up. Kill Grundig Darkcloud; Kill 6 Grimtotem Brute
complete|Blood Feeders|qid=6461|map=Stonetalon Mountains|mapid=1442|x=68.8|y=88.6|era=1|note=Kill 10 Deepmoss Creeper; Kill 7 Deepmoss Venomspitter
turnin|Ziz Fizziks|qid=1483|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=The road climbs north as the Webwinder Path. Ziz Fizziks has a hut where the road forks east to Windshear Crag. Ziz Fizziks, inside
accept|Super Reaper 6000|qid=1093|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6
complete|Super Reaper 6000|qid=1093|map=Stonetalon Mountains|mapid=1442|x=62.5|y=53.8|era=1|note=East of Ziz, the Venture Company is clear-cutting Windshear Crag; one of the Operators carries the blueprints. Collect Super Reaper 6000 Blueprints from Venture Co. Operator
complete|Goblin Invaders|qid=1062|map=Stonetalon Mountains|mapid=1442|x=61.5|y=55.3|era=1|note=Kill 15 Venture Co. Logger: Venture Co. Loggers, all over the clear-cut
accept|Gerenzo's Orders|qid=1090|npc=Piznik|map=Stonetalon Mountains|mapid=1442|x=71.8|y=60|note=Piznik's defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone. Piznik mines at the bottom of the Windshear Mine on the east side of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails. Piznik, below ground
complete|Gerenzo's Orders|qid=1090|note=Piznik
turnin|Gerenzo's Orders|qid=1090|npc=Piznik|map=Stonetalon Mountains|mapid=1442|x=71.8|y=60
accept|Gerenzo's Orders|qid=1092|npc=Piznik|map=Stonetalon Mountains|mapid=1442|x=71.8|y=60
turnin|Gerenzo's Orders|qid=1092|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=Ziz Fizziks, inside
turnin|Super Reaper 6000|qid=1093|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=Ziz Fizziks, inside
accept|Further Instructions|qid=1094|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=Ziz Fizziks: for Sputtervalve, beside Ratchet's flight master at the end of the The Barrens & Stonetalon guide
accept|Protect Kaya|qid=6523|npc=Kaya Flathoof|map=Stonetalon Mountains|mapid=1442|x=73.5|y=85.6|era=1|note=On the way back down the Webwinder Path, Kaya Flathoof is held in Grundig Darkcloud's hut at the bend in the road. Once you take her quest she walks straight off south-east to Camp Aparaje, the burned village, without waiting: stay close, or the quest fails. Careful: Three Grimtotems ambush her at the burned village and go for her, not you: pull them off her and kill their caster quickly. Kaya Flathoof, inside Grundig Darkcloud's hut
complete|Protect Kaya|qid=6523|map=Stonetalon Mountains|mapid=1442|x=77.1|y=90.8|era=1|note=Kaya Escorted to Camp Aparaje
turnin|Blood Feeders|qid=6461|npc=Xen'Zilla|map=Stonetalon Mountains|mapid=1442|x=71.2|y=95|note=West from the burned village to Malaka'jin: Xen'Zilla stands just outside it, before the village.
goto|Seereth Stonebreak's camp|map=The Barrens|mapid=1413|x=35.3|y=27.9|era=1|radius=30
turnin|Goblin Invaders|qid=1062|npc=Seereth Stonebreak|map=The Barrens|mapid=1413|x=35.2|y=27.8|note=East along the road to Seereth Stonebreak and Makaba Flathoof's camp, on the way back out of Stonetalon.
accept|The Elder Crone|qid=1063|npc=Seereth Stonebreak|map=The Barrens|mapid=1413|x=35.2|y=27.8|note=Seereth Stonebreak: The Elder Crone, Magatha in Thunder Bluff, on the next guide's way back from Zoram'gar
turnin|Kill Grundig Darkcloud|qid=6629|npc=Makaba Flathoof|map=The Barrens|mapid=1413|x=35.1|y=27.8
turnin|Protect Kaya|qid=6523|npc=Makaba Flathoof|map=The Barrens|mapid=1413|x=35.1|y=27.8
accept|Kaya's Alive|qid=6401|npc=Makaba Flathoof|map=The Barrens|mapid=1413|x=35.1|y=27.8|note=Makaba Flathoof: keep it, Tammra Windfield at Sun Rock Retreat in the The Barrens & Stonetalon guide
note|The next guide goes north-east across the The Barrens to the Mor'shan Rampart and Ashenvale.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_05_STONETALON_MOUNTAINS|title=Ashenvale & Silverpine Forest|bracket=20-30|faction=Horde|levels=22-23|zone=Ashenvale|confidence=external|source=polestar|next=HP_HORDE_06_HILLSBRAD_FOOTHILLS
note|Use Flare Gun|map=Barrens|mapid=1413|x=55.4|y=5.6|era=1|class=ROGUE|note=On the way north from Seereth's camp, the Venture Co. tower is north of the Sludge Fen, east of the road. Fizzule attacks anyone who comes near without the signal: two flares from Flare Gun, then a /salute.
turnin|Deep Cover|qid=2458|npc=Taskmaster Fizzule|map=Barrens|mapid=1413|x=55.4|y=5.4|class=ROGUE
accept|Mission: Possible But Not Probable|qid=2478|npc=Taskmaster Fizzule|map=Barrens|mapid=1413|x=55.4|y=5.4|class=ROGUE
note|Mission: Possible But Not Probable is for level 23 or more: the tower's drones are 25 and Gallywix a 23 elite. Do it when you can, with a group, from the Class guide Poisons (Horde).|class=ROGUE
turnin|Report to Kadrak|qid=6541|npc=Kadrak|map=Barrens|mapid=1413|x=48.1|y=5.4|note=From Seereth's camp head north-east across the Barrens to the road north of the Crossroads; Rogues coming from Fizzule's tower head west to it. Kadrak stands on the watch tower of the Mor'shan Rampart where the road enters Ashenvale.
goto|The road north to Splintertree Post|map=Ashenvale|mapid=1440|x=71.1|y=68.1|era=1|radius=30
note|Get the flight path at Splintertree Post|npc=Vhulgra|map=Ashenvale|mapid=1440|x=73.1|y=61.5|note=Splintertree Post is just north up the road. Coming in from the south, the flight master and Senani Thunderheart's hunt board at Night Run come first, then the vendors. Kuray'bin at the lumber camp offers Ashenvale Outrunners: leave it for the next Ashenvale visit, at 26.
turnin|The Ashenvale Hunt|qid=6382|npc=Senani Thunderheart|map=Ashenvale|mapid=1440|x=73.7|y=61.3
turnin|The Ashenvale Hunt|qid=6383|npc=Senani Thunderheart|map=Ashenvale|mapid=1440|x=73.7|y=61.3
note|Senani Thunderheart's hunt targets Ursangous and Shadumbra are for the next Ashenvale visit, at 26; Sharptalon (31) only from level 30.
note|Sell and repair|map=Ashenvale|mapid=1440|x=73.5|y=60.4
complete|Ashenvale Outrunners|qid=6503|map=Ashenvale|mapid=1440|x=72.5|y=69.5|era=1|note=The night elf Ashenvale Outrunners (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them. Kill 9 Ashenvale Outrunner
turnin|Ashenvale Outrunners|qid=6503|npc=Kuray'bin|map=Ashenvale|mapid=1440|x=71.1|y=68.2|note=Back to Kuray'bin at the lumber camp, on the road north to Splintertree.
accept|Never Coming Back|qid=98251|npc=Va'xug Firefure|map=Ashenvale|mapid=1440|x=40.4|y=61.5|era=1|note=On the way west, Va'xug Firefure is stuck in a ravine south of the main road, south-east of Astranaar. Shadowhorn Stags and Ashenvale Bears roam the woods all around it.
complete|Never Coming Back|qid=98251|map=Ashenvale|mapid=1440|x=40|y=63.5|era=1|note=Kill 6 Shadowhorn Stag; Kill 6 Ashenvale Bear
turnin|Never Coming Back|qid=98251|npc=Va'xug Firefure|map=Ashenvale|mapid=1440|x=40.4|y=61.4
accept|A Void Path|qid=98252|npc=Va'xug Firefure|map=Ashenvale|mapid=1440|x=40.4|y=61.4
complete|A Void Path|qid=98252|map=Ashenvale|mapid=1440|x=38.2|y=58.1|era=1|note=Steer Va'xug Firefure's Eye of Kilrogg out of the ravine to the main road within four minutes; if the channel breaks, ask Va'xug Firefure again. Eye of Kilrogg guided to the road
turnin|A Void Path|qid=98252|npc=Eye of Kilrogg|map=Ashenvale|mapid=1440|x=38.2|y=58.1|era=1|note=Eye of Kilrogg, on the road
note|Get the flight path at Zoram'gar Outpost|npc=Andruk|map=Ashenvale|mapid=1440|x=12.1|y=33.8|note=Head west along the main road across Ashenvale, past Astranaar (Alliance: keep to the road), to the coast. Zoram'gar Outpost is on the Zoram Strand in the north-west: Marukai and Muglash stand around it, the Warsong Runner beside the flight master. Its other quests, Thistlefur's among them, are for the next visit, at 26.
accept|Naga at the Zoram Strand|qid=6442|npc=Marukai|map=Ashenvale|mapid=1440|x=11.7|y=35
accept|Vorsha the Lasher|qid=6641|npc=Muglash|map=Ashenvale|mapid=1440|x=12|y=34.6|note=Muglash: take it last, his escort starts at once
goto|Naga brazier|map=Ashenvale|mapid=1440|x=9.6|y=27.6|era=1|radius=30|note=Muglash walks north up the strand to a naga brazier. Put the brazier out, then guard him through the naga waves until Vorsha the Lasher is dead; the Wrathtail naga drop the heads Marukai wants.
complete|Vorsha the Lasher|qid=6641|note=Vorsha the Lasher
complete|Naga at the Zoram Strand|qid=6442|map=Ashenvale|mapid=1440|x=8.9|y=29.1|era=1|note=Every Wrathtail naga along the strand north of the outpost drops heads. Collect 20 Wrathtail Head from Wrathtail Sea Witch
turnin|Vorsha the Lasher|qid=6641|npc=Warsong Runner|map=Ashenvale|mapid=1440|x=12.1|y=34.2|note=Back to the outpost.
turnin|Naga at the Zoram Strand|qid=6442|npc=Marukai|map=Ashenvale|mapid=1440|x=11.7|y=35
goto|Zoram'gar Outpost flight master|map=Ashenvale|mapid=1440|x=12.2|y=33.8|era=1|radius=30|note=The Elder Crone first: fly to Thunder Bluff from the Zoram'gar Outpost flight master. Magatha Grimtotem and Apothecary Zamah send you to Apothecary Lydon in Tarren Mill, the next guide's base, and Thunder Bluff's flight path takes you on to Orgrimmar.
fly|Thunder Bluff
goto|Zoram'gar Outpost flight master|map=Ashenvale|mapid=1440|x=12.2|y=33.8|era=1|radius=30|race=Orc,Troll,Scourge|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=The Elder Crone first: fly to Camp Taurajo from the Zoram'gar Outpost flight master and walk on to Thunder Bluff. Magatha Grimtotem and Apothecary Zamah send you to Apothecary Lydon in Tarren Mill, the next guide's base, and Thunder Bluff's flight path takes you on to Orgrimmar.
fly|Camp Taurajo|race=Orc,Troll,Scourge|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
goto|Thunder Bluff's central rise|map=Thunder Bluff|mapid=1456|x=47|y=49.8|era=1|radius=30|race=Orc,Troll,Scourge|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=From Camp Taurajo follow the road west through the gate into Mulgore, then north past Bloodhoof Village to Thunder Bluff; a lift at the foot of the bluffs takes you up.
note|Get the flight path at Thunder Bluff|npc=Tal|map=Thunder Bluff|mapid=1456|x=47|y=49.7|note=Tal, the wind rider master, stands on the central rise: take his flight path if you don't have it. Magatha Grimtotem stands on Elder Rise to the east; Apothecary Zamah in the Pools of Vision, the caves under Spirit Rise to the west.
turnin|The Elder Crone|qid=1063|npc=Magatha Grimtotem|map=Thunder Bluff|mapid=1456|x=69.7|y=31.1|note=Magatha Grimtotem, Elder Rise
accept|Forsaken Aid|qid=1064|npc=Magatha Grimtotem|map=Thunder Bluff|mapid=1456|x=69.7|y=31.1
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|note=Turak Runetotem, Elder Rise|class=DRUID
turnin|Forsaken Aid|qid=1064|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=23.1|y=21|note=Apothecary Zamah, Pools of Vision
accept|Journey to Tarren Mill|qid=1065|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=23.1|y=21|note=Apothecary Zamah: her note is for Apothecary Lydon in Tarren Mill, next guide
accept|Forsaken Aid|qid=1064|npc=Magatha Grimtotem|map=Thunder Bluff|mapid=1456|x=69.7|y=31.1|note=The Elder Crone's errand is already with Magatha Grimtotem: take Forsaken Aid from her on Elder Rise, for Apothecary Zamah in the Pools of Vision, under Spirit Rise. Magatha Grimtotem, Elder Rise
turnin|Forsaken Aid|qid=1064|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=23.1|y=21|note=Apothecary Zamah, Pools of Vision
accept|Journey to Tarren Mill|qid=1065|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=23.1|y=21|note=Apothecary Zamah: her note is for Apothecary Lydon in Tarren Mill, next guide
accept|Journey to Tarren Mill|qid=1065|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=23.1|y=21|note=Forsaken Aid is already with Apothecary Zamah: take her note for Tarren Mill in the Pools of Vision, under Spirit Rise. Apothecary Zamah: her note is for Apothecary Lydon in Tarren Mill, next guide
goto|Thunder Bluff's central rise|map=Thunder Bluff|mapid=1456|x=47|y=49.8|era=1|radius=30|note=Back up to Tal on the central rise and fly to Orgrimmar.
fly|Orgrimmar
goto|Zoram'gar Outpost flight master|map=Ashenvale|mapid=1440|x=12.2|y=33.8|era=1|radius=30|note=Fly to Orgrimmar from the Zoram'gar Outpost flight master.
fly|Orgrimmar
train|Train at your class trainer|map=Mulgore|mapid=1412|x=33.4|y=22.2|note=Sheal Runetotem in Mulgore; Orgrimmar has no druid trainer|class=DRUID
train|Train at your class trainer|map=Mulgore|mapid=1412|x=33.6|y=22.5|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|Love's Gift|qid=1512|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.3|y=45.5|class=WARLOCK|note=Gan'rul Bloodeye stands in the Cleft of Shadow. Use Dogran's Pendant on the summoning circle there and defeat the succubus to bind her.
accept|The Binding|qid=1513|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.3|class=WARLOCK
note|Use Dogran's Pendant|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1|class=WARLOCK
complete|The Binding|qid=1513|map=Orgrimmar|mapid=1454|x=49.4|y=50|era=1|note=Kill Summoned Succubus|class=WARLOCK
turnin|The Binding|qid=1513|npc=Gan'rul Bloodeye|map=Orgrimmar|mapid=1454|x=48.2|y=45.9|class=WARLOCK
turnin|Mission: Possible But Not Probable|qid=2478|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43|y=53.3|note=If you did Mission: Possible But Not Probable with a group, Shenthul in the Cleft of Shadow takes it now. Shenthul, Cleft of Shadow|class=ROGUE
accept|Hinott's Assistance|qid=2479|npc=Shenthul|map=Orgrimmar|mapid=1454|x=43|y=53.3|note=Serge Hinott in Tarren Mill teaches Poisons: keep it|class=ROGUE
goto|Zeppelin to Undercity|map=Durotar|mapid=1411|x=50.8|y=13.5|era=1|radius=30
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|class=PALADIN|note=Shari Stilwell trains Paladins in Brill, a short walk north up the road from the zeppelin towers. Come back down the same road for Silverpine.
accept|Light's Justice|qid=92421|npc=Morbin Lightbane|map=Undercity|mapid=1458|x=57.9|y=89.5|note=For your Ruins of Lordaeron run: the zeppelin lands beside the ruins. Walk into the Undercity through them and down to the Royal Quarter: Morbin Lightbane stands there, near Lady Sylvanas Windrunner.
goto|Ruins of Lordaeron|map=Tirisfal Glades|mapid=1420|x=63.2|y=67.5|radius=30|note=The Ruins of Lordaeron is a dungeon for a group of five, about levels 15 to 22, in the ruined city above the Undercity: its portal is in the ruins you walked through. Inside: every undead can drop Intact Limbs for Morbin Lightbane, so clear as you go. The Baron can drop an Abominable Head, which starts a quest for Master Apothecary Faranell, and a Crest of Lordaeron found inside starts one for Oran Snakewrithe: both are in the Undercity, on this route's next stop there.
complete|Light's Justice|qid=92421|map=Tirisfal Glades|mapid=1420|x=63.2|y=67.5|note=Intact Limbs: Light's Justice: the Intact Limbs, inside
goto|The Sepulcher|map=Silverpine Forest|mapid=1421|x=44|y=40.9|era=1|radius=30|note=Out of the ruins, take the road south through Tirisfal into Silverpine Forest and on to the The Sepulcher.
note|Collect Half Pendant of Aquatic Endurance from Strange Lockbox: Half Pendant of Aquatic Endurance, from the Strange Lockbox|map=Silverpine Forest|mapid=1421|x=29.5|y=29.4|era=1|race=Tauren,Skyborne|class=DRUID|note=From the zeppelin towers, run south into Silverpine and west past the Dead Field to the coast: the Strange Lockbox lies at the bottom of very deep water there, beside an air fissure where you can breathe. Watch your breath on the way down. It holds the Half Pendant of Aquatic Endurance for Trial of the Sea Lion. Then on to the The Sepulcher.
accept|Journey to Hillsbrad Foothills|qid=493|npc=Apothecary Renferrel|map=Silverpine Forest|mapid=1421|x=42.8|y=40.9|note=Down the road through Silverpine to the The Sepulcher: from the zeppelin towers, south through Tirisfal; from the Strange Lockbox, south-east from the coast to the road. Shadow Priest Allister and Apothecary Renferrel stand by the crypt entrance. Apothecary Renferrel: Lydon in Tarren Mill, next guide
accept|Watching the Roads|qid=95981|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41
accept|Beren's Peril|qid=516|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41|note=Shadow Priest Allister: Beren's Peril, south-east of Ambermill
accept|Ambermill Investigations|qid=479|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41|note=Shadow Priest Allister: Ambermill's pendants, on the same roads
turnin|Return to Podrig|qid=6324|npc=Deathguard Podrig|map=Silverpine Forest|mapid=1421|x=43.4|y=41.5|race=Scourge|note=Deathguard Podrig stands just west of the crypt entrance: hand him Gordon's Crate from the Undercity.
accept|Deathstalkers in Shadowfang|qid=1098|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9|note=For your Shadowfang Keep run, at the end of the Hillsbrad guide: High Executor Hadrec stands below ground in the crypt. High Executor Hadrec, below ground
complete|Watching the Roads|qid=95981|map=Silverpine Forest|mapid=1421|x=64.8|y=49.8|era=1|note=South down the road past Pyrewood: Dalaran Watchers and Wizards patrol the roads around Ambermill, and south-west of the town the Ravenclaw Drudgers and Guardians haunt the ruins of Beren's Peril in the south-east of the forest. Careful: High Order Mages (30) walk the same roads among the Watchers and Wizards: leave them. Kill 8 Dalaran Wizard; Kill 8 Dalaran Watcher
complete|Beren's Peril|qid=516|map=Silverpine Forest|mapid=1421|x=59.7|y=69.9|era=1|note=Kill 6 Ravenclaw Guardian: Below ground; Kill 6 Ravenclaw Drudger
complete|Ambermill Investigations|qid=479|map=Silverpine Forest|mapid=1421|x=61.6|y=69|era=1|note=On the roads around Ambermill, step into the town's outskirts: Protectors guard them and Mages the town; both drop pendants. Careful: each Mage (15) fights with a Dalaran Serpent (15) beside it: pull one Mage at a time from the outskirts. Stay out of the middle, where Archmage Ataeric (22) stands. Collect 8 Dalaran Pendant from Dalaran Mage
accept|The Offering Stone|qid=95884|note=The Ravenclaw undead haunt the ruins of Beren's Peril, east of the road in the south-east of the forest; a Ravenclaw Guardian drops the Note Scrap that leads to the Offering Stone. An elite spirit (20) often stands beside the Offering Stone: pull the Ravenclaws away from the stone before you fight them. Note Scrap, from a Ravenclaw Guardian
turnin|The Offering Stone|qid=95884|npc=Offering Stone|map=Silverpine Forest|mapid=1421|x=58.1|y=69.8|era=1
accept|The Tortured Soul|qid=95883|npc=Offering Stone|map=Silverpine Forest|mapid=1421|x=58|y=69.8|why=Starts at an object: Offering Stone|note=the Offering Stone offers The Tortured Soul once the Note Scrap is in; below ground
complete|The Tortured Soul|qid=95883|map=Silverpine Forest|mapid=1421|x=58.1|y=69.9|era=1|note=Collect Tortured Soul from Ravenclaw Drudger: Tortured Soul, from the Tortured Souls among the ruins; below ground
turnin|The Tortured Soul|qid=95883|npc=Offering Stone|map=Silverpine Forest|mapid=1421|x=58|y=69.8|note=Below ground
goto|Offering Stone|map=Silverpine Forest|mapid=1421|x=58.1|y=69.8|era=1|radius=30|note=The quest hands you a Tortured Soul: use it beside the Offering Stone to offer your blood, then kill the elite spirit that answers. The Tortured Soul is elite: grouping up is advised.
accept|The Offering of Blood|qid=95885|npc=Offering Stone|map=Silverpine Forest|mapid=1421|x=58|y=69.8|why=Starts at an object: Offering Stone|note=Below ground
complete|The Offering of Blood|qid=95885|map=Silverpine Forest|mapid=1421|x=58.2|y=69.8|era=1|note=Kill Tortured Soul
turnin|The Offering of Blood|qid=95885|npc=Offering Stone|map=Silverpine Forest|mapid=1421|x=58|y=69.8|note=Below ground
goto|The road east to Southpoint Tower|map=Hillsbrad Foothills|mapid=1424|x=20.8|y=47.4|era=1|radius=30
accept|Time To Strike|qid=494|npc=Deathstalker Lesh|map=Hillsbrad Foothills|mapid=1424|x=20.7|y=47.3|note=Back on the road south. Where it turns east into Hillsbrad, Deathstalker Lesh waits at Southpoint Tower. Deathstalker Lesh: Darthalia in Tarren Mill
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_06_HILLSBRAD_FOOTHILLS|title=Hillsbrad Foothills|bracket=20-30|faction=Horde|levels=23-25|zone=Hillsbrad Foothills|confidence=external|source=polestar|next=HP_HORDE_04_THE_BARRENS
note|Get the flight path at Tarren Mill|npc=Zarise|map=Hillsbrad Foothills|mapid=1424|x=60.1|y=18.5|note=Tarren Mill is the base for this guide, with a return here between each loop. Everyone stands around the town square.
complete|Call of Water|qid=1536|map=Hillsbrad Foothills|mapid=1424|x=62.2|y=20.8|era=1|note=Use Empty Red Waterskin; Collect Filled Red Waterskin from Spring Well: Fill the Empty Red Waterskin at the Spring Well beside the inn|class=SHAMAN
accept|Elixir of Pain|qid=501|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1
accept|Elixir of Suffering|qid=496|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1
turnin|Journey to Hillsbrad Foothills|qid=493|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1
turnin|Journey to Tarren Mill|qid=1065|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1|note=Apothecary Lydon: Zamah's note
accept|Blood of Innocents|qid=1066|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1|note=Apothecary Lydon: the vials come from the Syndicate Shadow Mages on the way to Durnholde
turnin|Time To Strike|qid=494|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
accept|Battle of Hillsbrad|qid=527|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
accept|WANTED: Syndicate Personnel|qid=549|npc=WANTED|map=Hillsbrad Foothills|mapid=1424|x=62.5|y=20.6|why=Starts at an object: WANTED|note=The WANTED poster by the inn
accept|The Rescue|qid=498|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.1|y=20.6|note=Krusk, inside
home|Tarren Mill|npc=Innkeeper Shay|map=Hillsbrad Foothills|mapid=1424|x=62.6|y=19.1
turnin|Hinott's Assistance|qid=2479|npc=Serge Hinott|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=19.1|class=ROGUE|note=After returning Mission: Possible But Not Probable to Shenthul, bring Hinott's Assistance to Serge Hinott in Tarren Mill. Stay beside him until the brewing objective completes, then hand in the follow-up to learn Poisons. Finish it even if the Zanzil poison has already been removed; removing the debuff alone does not teach the skill.
accept|Hinott's Assistance|qid=2480|npc=Serge Hinott|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=19.1|class=ROGUE
complete|Hinott's Assistance|qid=2480|note=Cure Completed|class=ROGUE
turnin|Hinott's Assistance|qid=2480|npc=Serge Hinott|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=19.1|note=Serge Hinott: Poisons|class=ROGUE
note|Poison chain unfinished? Resume your current stage in the Class guide Poisons (Horde); completed quests do not need restarting. Arrange a group for Gallywix, finish the Hinott follow-up, then return to this leveling guide.|class=ROGUE
complete|Elixir of Suffering|qid=496|map=Hillsbrad Foothills|mapid=1424|x=54.3|y=39.6|era=1|note=West of Tarren Mill, Gray Bears, Forest Moss Creepers and Starving Mountain Lions roam the hills on the way down to the farms. The creepers drop Creeper Ichor rarely; you need only one. Collect 10 Gray Bear Tongue from Vicious Gray Bear; Collect Creeper Ichor from Forest Moss Creeper
complete|Battle of Hillsbrad|qid=527|map=Hillsbrad Foothills|mapid=1424|x=36.4|y=39.8|era=1|note=The farms east of Hillsbrad town. Farmer Ray works the field by the northern farmhouse, Farmer Getz the one further south-east; Farmhands and Farmers are everywhere. Farmer Kalaba tends the field south of the farms. Careful: Kirin Tor Guards (55) stand north of the farms, on the road up toward Alterac: keep to the fields. Kill 6 Hillsbrad Farmer; Kill 6 Hillsbrad Farmhand; Kill Farmer Ray; Kill Farmer Getz
complete|Elixir of Pain|qid=501|map=Hillsbrad Foothills|mapid=1424|x=54.3|y=39.6|era=1|note=Careful: When one lion is attacked, nearby lions come to its aid, and the Vicious Black Bears sharing those fields can also join the fight. Collect 10 Mountain Lion Blood from Starving Mountain Lion
turnin|Battle of Hillsbrad|qid=527|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
accept|Battle of Hillsbrad|qid=528|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
turnin|Elixir of Pain|qid=501|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1|note=Apothecary Lydon, inside
accept|Elixir of Pain|qid=502|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1
turnin|Elixir of Suffering|qid=496|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1|note=Apothecary Lydon, inside
accept|Elixir of Suffering|qid=499|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1
turnin|Elixir of Suffering|qid=499|npc=Umpi|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.2|note=Umpi, next to Lydon; inside
turnin|Elixir of Pain|qid=502|npc=Stanley|map=Hillsbrad Foothills|mapid=1424|x=33|y=36.1|note=Stanley is Farmer Ray's dog, at the northern farmhouse in Hillsbrad Fields.
complete|Battle of Hillsbrad|qid=528|map=Hillsbrad Foothills|mapid=1424|x=30.3|y=40.3|era=1|note=The Peasants work the fields south of the farmhouses. Careful: A fleeing peasant that reaches the town hall can bring back many adds, including Hillsbrad footmen; snares, roots or similar effects keep them from escaping. Kirin Tor Guards (55) stand north of the farms, on the road up toward Alterac: keep to the fields. Kill 15 Hillsbrad Peasant
turnin|Battle of Hillsbrad|qid=528|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
note|Darthalia's next Battle of Hillsbrad, Samsa's Souvenirs of Death and Lydon's Elixir of Agony are for the next visit, at about 30.
complete|WANTED: Syndicate Personnel|qid=549|map=Hillsbrad Foothills|mapid=1424|x=66.1|y=45.6|era=1|note=Drull and Tog'thar are chained inside Durnholde Keep's courtyard buildings. Their locks need keys: Jailor Eston carries the Dull Iron Key and Jailor Marlgen the Burnished Gold Key, both in the keep. Kill them, then open both locks. From Tarren Mill go south-east into the hills on the way to Durnholde Keep. Rogues, Watchmen and Shadow Mages hold the camps along the way; the Shadow Mages carry Lydon's Vials of Innocent Blood. Kill 10 Syndicate Rogue; Kill 10 Syndicate Watchman: Syndicate Watchman walks around here: look inside the circle on the map
note|Collect Dull Iron Key from Jailor Eston: Dull Iron Key, from Jailor Eston|map=Hillsbrad Foothills|mapid=1424|x=75.3|y=41.7|era=1
note|Collect Burnished Gold Key from Jailor Marlgen: Burnished Gold Key, from Jailor Marlgen|map=Hillsbrad Foothills|mapid=1424|x=78|y=40.2|era=1
complete|The Rescue|qid=498|map=Hillsbrad Foothills|mapid=1424|x=75.3|y=41.5|era=1|note=Click Locked ball and chain: Drull's ball and chain; Click Locked ball and chain: Tog'thar's ball and chain
complete|Blood of Innocents|qid=1066|map=Hillsbrad Foothills|mapid=1424|x=80.1|y=39.7|era=1|note=Collect 5 Vial of Innocent Blood from Syndicate Shadow Mage: Vial of Innocent Blood, from the Syndicate Shadow Mages
turnin|The Rescue|qid=498|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.4|y=20.8|note=Krusk, inside
turnin|WANTED: Syndicate Personnel|qid=549|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.4|y=20.5
turnin|Blood of Innocents|qid=1066|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1
accept|Return to Thunder Bluff|qid=1067|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1|note=Apothecary Lydon: his toxin is for Apothecary Zamah, on the Barrens & Stonetalon guide's Thunder Bluff stop
goto|Tarren Mill flight master|map=Hillsbrad Foothills|mapid=1424|x=60.2|y=18.8|era=1|radius=30|note=From Tarren Mill fly to the The Sepulcher: Shadow Priest Allister stands by the crypt entrance.
fly|The Sepulcher
turnin|Watching the Roads|qid=95981|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41
turnin|Ambermill Investigations|qid=479|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41|note=Shadow Priest Allister: Ambermill's pendants
turnin|Beren's Peril|qid=516|npc=Shadow Priest Allister|map=Silverpine Forest|mapid=1421|x=43.9|y=41|note=Shadow Priest Allister: Beren's Peril
accept|Deathstalkers in Shadowfang|qid=1098|npc=High Executor Hadrec|map=Silverpine Forest|mapid=1421|x=43.3|y=40.9|note=For your Shadowfang Keep run: High Executor Hadrec stands below ground in the crypt, Dalar Dawnweaver just north of Allister. High Executor Hadrec, below ground
accept|Arugal Must Die|qid=1014|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8
goto|Shadowfang Keep|map=Silverpine Forest|mapid=1421|x=44.8|y=67.8|era=1|radius=30|note=Shadowfang Keep is a dungeon for a group of five, about levels 20 to 30, and a full run takes about an hour. Follow the road south from the The Sepulcher: the keep stands on the hill above Pyrewood Village, its gate at the top of the path. Inside: Rethilgore first; the Deathstalker freed from the cells after him opens the courtyard door, and Deathstalker Vincent lies just inside the courtyard, to the right: hand Deathstalkers in Shadowfang in to him there. Then Razorclaw the Butcher, Baron Silverlaine, Commander Springvale, Odo the Blindwatcher, Fenrus the Devourer and Wolf Master Nandos; Archmage Arugal at the top drops his head for Dalar Dawnweaver.
complete|Arugal Must Die|qid=1014|note=Head of Arugal: Arugal Must Die: the Head of Arugal
turnin|Arugal Must Die|qid=1014|npc=Dalar Dawnweaver|map=Silverpine Forest|mapid=1421|x=44.1|y=39.8|note=Back north up the road to the The Sepulcher: Dalar Dawnweaver stands just north of Allister.
fly|Undercity|note=Fly on from Karos Razok, the bat handler just east of the crypt, to the Undercity.
turnin|Dark Sacrifice|qid=5646|npc=Aelthalyste|map=Undercity|mapid=1458|x=49.1|y=18.3|note=Aelthalyste stands in the War Quarter. Aelthalyste: Dark Sacrifice|race=Scourge|class=PRIEST
train|Train at your class trainer|map=Undercity|mapid=1458|x=49|y=18.3|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK|note=Train and restock in the Undercity before the zeppelin.
note|Sell and repair|map=Undercity|mapid=1458|x=58.6|y=32.1
turnin|Unending Torment|qid=97288|npc=Master Apothecary Faranell|map=Undercity|mapid=1458|x=48.8|y=68.7|note=The Abominable Head from the Ruins of Lordaeron: Faranell takes it here. Master Apothecary Faranell, in the Apothecarium
turnin|Light's Justice|qid=92421|npc=Morbin Lightbane|map=Undercity|mapid=1458|x=57.8|y=88.9|note=Your Ruins of Lordaeron limbs: Morbin Lightbane stands in the Royal Quarter, just past the Apothecarium.
turnin|Crest of Lordaeron|qid=95204|npc=Oran Snakewrithe|map=Undercity|mapid=1458|x=73.1|y=33.3|note=The Crest of Lordaeron from your Ruins of Lordaeron run: Oran Snakewrithe takes it.
train|Train at your class trainer|npc=Archibald|map=Undercity|mapid=1458|x=57.1|y=32.3|class=WARRIOR|note=While you're here: learn Two-Handed Swords from Archibald (War Quarter, 10 silver); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Archibald|map=Undercity|mapid=1458|x=57.1|y=32.3|class=WARRIOR|note=While you're here: learn Polearms from Archibald (War Quarter, 1 gold); two-handers level a Warrior fastest.
train|Train at your class trainer|npc=Archibald|map=Undercity|mapid=1458|x=57.1|y=32.3|class=PALADIN|note=While you're here: learn Two-Handed Swords from Archibald (War Quarter, 10 silver); two-handers level a Paladin fastest.
train|Train at your class trainer|npc=Archibald|map=Undercity|mapid=1458|x=57.1|y=32.3|class=HUNTER|note=While you're here: learn Polearms from Archibald (War Quarter, 1 gold); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
train|Train at your class trainer|npc=Archibald|map=Undercity|mapid=1458|x=57.1|y=32.3|class=ROGUE|note=While you're here: learn Swords from Archibald (War Quarter, 10 silver); a sword in the main hand levels a Rogue steadily.
complete|Trial of the Sea Lion|qid=30|map=Moonglade|mapid=1450|x=36|y=41.4|era=1|note=Dendrite Starblaze is upstairs in his building in Nighthaven, and the arrow cannot tell the floors apart. Use Half Pendant of Aquatic Agility; Collect Pendant of the Sea Lion from Shrine Of Remulos: Pendant of the Sea Lion: use a half at the Shrine of Remulos|race=Tauren,Skyborne|class=DRUID
turnin|Trial of the Sea Lion|qid=30|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=Tauren,Skyborne|class=DRUID
accept|Aquatic Form|qid=31|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.4|race=Tauren,Skyborne|class=DRUID|note=Take Aquatic Form from Dendrite Starblaze, who stands upstairs in his building. Then Bunthen Plainswind in Nighthaven flies druids to Thunder Bluff: Turak Runetotem is on Elder Rise.
fly|Thunder Bluff|note=Bunthen Plainswind in Nighthaven flies druids there|race=Tauren,Skyborne|class=DRUID
turnin|Aquatic Form|qid=31|npc=Turak Runetotem|map=Thunder Bluff|mapid=1456|x=76.2|y=27.6|note=Turak Runetotem: Aquatic Form|race=Tauren,Skyborne|class=DRUID
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.3|y=27.6|race=Tauren,Skyborne|class=DRUID|note=Train with Turak Runetotem. Apothecary Zamah, in the Pools of Vision under Spirit Rise, takes Lydon's toxin if you carry it. Before you fly on, Tah Winterhoof and Zangen Stonehoof, a short walk east of the wind rider master, give two quests worked on the next guides' walks; then fly on to the Crossroads, where the next guide starts.
turnin|Return to Thunder Bluff|qid=1067|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=23.1|y=21|note=Apothecary Zamah, Pools of Vision|race=Tauren,Skyborne|class=DRUID
accept|The Flying Machine Airport|qid=1086|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=23.1|y=21|note=Apothecary Zamah: the Toxic Fogger, for Windshear Crag in the next guide|race=Tauren,Skyborne|class=DRUID
accept|Pigments for Paints|qid=97538|npc=Tah Winterhoof|map=Thunder Bluff|mapid=1456|x=53.8|y=47.4|note=Tah Winterhoof: Pigments for Paints, the Mirkweed in Mirkfallon Lake by Sun Rock|race=Tauren,Skyborne|class=DRUID
accept|The Sacred Flame|qid=1195|npc=Zangen Stonehoof|map=Thunder Bluff|mapid=1456|x=54.7|y=50.9|note=Zangen Stonehoof: The Sacred Flame, the phial from Ashenvale's Laughing Sisters|race=Tauren,Skyborne|class=DRUID
fly|Crossroads|race=Tauren,Skyborne|class=DRUID
goto|Zeppelin to Orgrimmar|map=Tirisfal Glades|mapid=1420|x=60.7|y=58.9|era=1|radius=30
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=38.7|y=36.6|class=HUNTER,SHAMAN|note=Train before you fly on: the next guide flies from here.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_04_THE_BARRENS|title=The Barrens & Stonetalon Mountains|bracket=20-30|faction=Horde|levels=24-27|zone=The Barrens|confidence=external|source=polestar|next=HP_HORDE_07_ASHENVALE
fly|Thunder Bluff|note=Fly to Thunder Bluff (without its flight path the arrow goes by Camp Taurajo and Mulgore): two of its elders give quests worked on this guide's and the next guide's walks, and Apothecary Zamah takes Lydon's toxin.
turnin|Return to Thunder Bluff|qid=1067|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=22.9|y=20.9|note=Apothecary Zamah stands in the Pools of Vision, the caves under Spirit Rise, west of Tal.
accept|The Flying Machine Airport|qid=1086|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=22.8|y=21|note=Apothecary Zamah: the Toxic Fogger goes on the Venture Co. Copter Pad at Windshear Crag, on this guide's Windshear trip
accept|The Flying Machine Airport|qid=1086|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=22.8|y=21|note=The toxin is already with Apothecary Zamah: take The Flying Machine Airport from her in the Pools of Vision, under Spirit Rise. Apothecary Zamah: the Toxic Fogger goes on the Venture Co. Copter Pad at Windshear Crag, on this guide's Windshear trip
note|Get the flight path at Thunder Bluff|npc=Tal|map=Thunder Bluff|mapid=1456|x=46.5|y=49.7|note=Tal, the wind rider master, stands on the central rise: take his flight path if you don't have it. Tah Winterhoof and Zangen Stonehoof stand a short walk east of him.
accept|Pigments for Paints|qid=97538|npc=Tah Winterhoof|map=Thunder Bluff|mapid=1456|x=53.7|y=47.7|note=Tah Winterhoof: the Mirkweed grows in Mirkfallon Lake, by Sun Rock
accept|The Sacred Flame|qid=1195|npc=Zangen Stonehoof|map=Thunder Bluff|mapid=1456|x=54.7|y=50.9|note=Zangen Stonehoof: the phial comes from Ashenvale, next guide
fly|Camp Taurajo|note=Fly to Camp Taurajo: Tal on Thunder Bluff's central rise, or the Crossroads' wind rider master if you start this guide there.
accept|Weapons of Choice|qid=893|npc=Tatternack Steelforge|map=The Barrens|mapid=1413|x=45.1|y=57.7|note=The flight lands at Camp Taurajo's wind rider master. Tatternack Steelforge stands at the north edge of the camp, Jorn Skyseer and Mangletooth (in the cage) in the middle. Tatternack Steelforge, at the north edge of the camp
accept|Mahren Skyseer|qid=874|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1
accept|Betrayal from Within|qid=879|npc=Mangletooth|map=The Barrens|mapid=1413|x=44.5|y=59.2|note=Mangletooth, in the cage
home|Camp Taurajo|npc=Innkeeper Byula|map=The Barrens|mapid=1413|x=45.5|y=59
accept|Wrongly Blamed, Justly Corrected|qid=97250|npc=Grunt Logmar|map=The Barrens|mapid=1413|x=44.6|y=59.2|note=Grunt Logmar stands by the flight master. His Outraged Pillager (23) is elite: grouping up is advised; the two Encroaching Soldiers are not. Grunt Logmar: the soldiers and the pillager camp just east of Gann Stonespire, on the way south
complete|Egg Hunt|qid=868|map=The Barrens|mapid=1413|x=44.9|y=69.4|era=1|note=Silithid Swarmers defend the mounds and release many tiny adds that interrupt spells, and damage shields such as Thorns kill those adds in one hit. Use Digging Claw; Collect 12 Silithid Egg from Silithid Mound
goto|Brine|map=The Barrens|mapid=1413|x=43.4|y=77.4|era=1|radius=30|class=SHAMAN
turnin|Call of Water|qid=1536|npc=Brine|map=The Barrens|mapid=1413|x=43.4|y=77.5|note=Brine's hut stands on the ridge above the quilboar watering hole, south of Camp Taurajo, on the way to Bael Modan. Brine: the red waterskin from Tarren Mill|class=SHAMAN
accept|Call of Water|qid=1534|npc=Brine|map=The Barrens|mapid=1413|x=43.4|y=77.5|note=Brine: the blue waterskin is filled in Ashenvale, next guide|class=SHAMAN
accept|Gann's Reclamation|qid=843|npc=Gann Stonespire|map=The Barrens|mapid=1413|x=45.8|y=78.1|note=Gann Stonespire walks the road south toward Bael Modan, between about 46,75 and 46,81: if he isn't at the arrow, follow the road until you meet him. Sulhasa sits up in the tree just east of the road at 47.9,77.5. Gann Stonespire walks around Blackthorn Ridge: look inside the circle on the map
accept|Field to Clear|qid=98093|npc=Sulhasa|map=The Barrens|mapid=1413|x=47.8|y=77.6|era=1|note=Sulhasa, up in the tree just east of Gann Stonespire
complete|Wrongly Blamed, Justly Corrected|qid=97250|map=The Barrens|mapid=1413|x=48.8|y=77|era=1|note=A few steps east of Sulhasa's tree, a small camp: two Encroaching Soldiers and the Outraged Pillager for Logmar. The Outraged Pillager is elite: grouping up is advised. Kill 2 Encroaching Soldier; Kill Outraged Pillager
complete|Gann's Reclamation|qid=843|map=The Barrens|mapid=1413|x=47.1|y=83.9|era=1|note=South of Gann, the Bael'dun dwarves dig at Bael Modan. Excavators and Foremen work the pit; Prospector Khazgorm (26) carries the journal: pull him alone. Careful: Excavators (level 21-22) and Foremen (level 22-23) run off for help once they fall to 15% health, so more dwarves can join the fight. Kill 15 Bael'dun Excavator; Kill 5 Bael'dun Foreman: Bael'dun Foreman walks around Bael Modan: look inside the circle on the map; Collect Khazgorm's Journal from Prospector Khazgorm
complete|Betrayal from Within|qid=879|map=The Barrens|mapid=1413|x=43.8|y=83.3|era=1|note=West of Gann, the Razormane hold Blackthorn Ridge. Kuz is on the east side, Nak to the south, Lok Orcbane at the west end. Lok (25) and the Warfrenzies (24-25) are a few levels above you; Hagg Taurenbane, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. Washte Pawne, a rare red wind serpent, flies over the ridge: its feather starts a quest. Careful: Razormane Stalkers move around in stealth and hit with Sinister Strike, so they can join a fight without warning. Collect Nak's Skull from Nak; Collect Lok's Skull from Lok Orcbane; Collect Kuz's Skull from Kuz
complete|Weapons of Choice|qid=893|map=The Barrens|mapid=1413|x=43.8|y=82.8|era=1|note=Collect Charred Razormane Wand from Razormane Seer; Collect Razormane War Shield from Razormane Warfrenzy; Collect Razormane Backstabber from Razormane Pathfinder
accept|Washte Pawne|qid=885
goto|Blackthorn Ridge|map=The Barrens|mapid=1413|x=42.5|y=81|era=1|radius=30
complete|Field to Clear|qid=98093|map=The Barrens|mapid=1413|x=45.3|y=79|era=1|note=On the way back east to Gann Stonespire: Hecklefang Stalkers and Stormhide lizards roam the plain between the ridge and his camp. Careful: Qiraji Lieutenants (28, elite) sometimes stand on that plain: give them a wide berth. Kill 7 Hecklefang Stalker: Hecklefang Stalker walks around Southern Barrens: look inside the circle on the map; Kill 7 Stormhide
turnin|Gann's Reclamation|qid=843|npc=Gann Stonespire|map=The Barrens|mapid=1413|x=45.8|y=78.7|note=Gann Stonespire walks around Blackthorn Ridge: look inside the circle on the map
accept|Revenge of Gann|qid=846|npc=Gann Stonespire|map=The Barrens|mapid=1413|x=45.8|y=78.7
turnin|Field to Clear|qid=98093|npc=Sulhasa|map=The Barrens|mapid=1413|x=47.8|y=77.6|era=1
complete|Revenge of Gann|qid=846|map=The Barrens|mapid=1413|x=48.5|y=83.8|era=1|note=The Bael'dun Soldiers, Riflemen and Officers guard the fortress on the east side of the dig; all three items drop from them. General Twinbraid (30) and his Officers stand on the bottom floor: work the soldiers and riflemen on the upper levels and keep away from him. Careful: Riflemen (level 24-25) Shoot from 5-30 yd, so nearby ones can join a fight from range. Collect 6 Nitroglycerin from Bael'dun Soldier; Collect 6 Wood Pulp from Bael'dun Soldier; Collect 6 Sodium Nitrate from Bael'dun Soldier
turnin|Revenge of Gann|qid=846|npc=Gann Stonespire|map=The Barrens|mapid=1413|x=46.1|y=81.3|note=Gann Stonespire walks around Blackthorn Ridge: look inside the circle on the map
accept|Revenge of Gann|qid=849|npc=Gann Stonespire|map=The Barrens|mapid=1413|x=46.1|y=81.3
complete|Revenge of Gann|qid=849|map=The Barrens|mapid=1413|x=47|y=85.6|era=1|note=The Explosive Stick of Gann destroys the dwarves' flying machine, on its platform inside the dig site. Use Explosive Stick of Gann; Click Bael Modan Flying Machine
turnin|Revenge of Gann|qid=849|npc=Gann Stonespire|map=The Barrens|mapid=1413|x=46.1|y=81.3|note=Gann Stonespire walks around Blackthorn Ridge: look inside the circle on the map
goto|Camp Taurajo|map=The Barrens|mapid=1413|x=45.6|y=59|era=1|radius=30|note=North up the road to Camp Taurajo: your hearthstone takes you there if it is ready.
turnin|Betrayal from Within|qid=879|npc=Mangletooth|map=The Barrens|mapid=1413|x=44.5|y=59.2
accept|Betrayal from Within|qid=906|npc=Mangletooth|map=The Barrens|mapid=1413|x=44.5|y=59.2
turnin|Washte Pawne|qid=885|npc=Jorn Skyseer|map=The Barrens|mapid=1413|x=44.8|y=59.1
note|Sell and repair|map=The Barrens|mapid=1413|x=45.1|y=59
turnin|Weapons of Choice|qid=893|npc=Tatternack Steelforge|map=The Barrens|mapid=1413|x=45.1|y=57.7
turnin|Wrongly Blamed, Justly Corrected|qid=97250|npc=Grunt Logmar|map=The Barrens|mapid=1413|x=44.6|y=59.2|note=Grunt Logmar, beside the flight master
goto|Camp Taurajo flight master|map=The Barrens|mapid=1413|x=44.5|y=59.1|era=1|radius=30
fly|Crossroads
turnin|Betrayal from Within|qid=906|npc=Thork|map=The Barrens|mapid=1413|x=51.5|y=30.8|note=Thork, at the top of the tower
turnin|Egg Hunt|qid=868|npc=Korran|map=The Barrens|mapid=1413|x=51|y=29.6|note=Korran, west of the north gate
goto|Crossroads flight master|map=The Barrens|mapid=1413|x=51.5|y=30.4|era=1|radius=30
fly|Ratchet
turnin|Further Instructions|qid=1094|npc=Sputtervalve|map=The Barrens|mapid=1413|x=62.9|y=37.2|note=Sputtervalve stands beside the flight master you land at. His new orders go back to Ziz Fizziks on the Webwinder Path, later in this guide. Sputtervalve: Further Instructions, from Ziz Fizziks
accept|Further Instructions|qid=1095|npc=Sputtervalve|map=The Barrens|mapid=1413|x=62.9|y=37.2|note=Sputtervalve: for Ziz Fizziks, on the way up the Webwinder Path
accept|Further Instructions|qid=1095|npc=Sputtervalve|map=The Barrens|mapid=1413|x=62.9|y=37.2|note=Sputtervalve stands beside the flight master. His new orders go back to Ziz Fizziks on the Webwinder Path, later in this guide. Sputtervalve: for Ziz Fizziks, on the way up the Webwinder Path
turnin|Smart Drinks|qid=1491|npc=Mebok Mizzyrix|map=The Barrens|mapid=1413|x=62.3|y=37.6|note=Wailing Caverns quests still in your log: Mebok Mizzyrix stands beside the WANTED poster, Bigglefuzz on the dock by the flight master.
turnin|Trouble at the Docks|qid=959|npc=Crane Operator Bigglefuzz|map=The Barrens|mapid=1413|x=63|y=37.6|note=Crane Operator Bigglefuzz, on the dock
turnin|Mahren Skyseer|qid=874|npc=Mahren Skyseer|map=The Barrens|mapid=1413|x=65.8|y=43.8|note=Mahren Skyseer camps on the shore just north of Ratchet's flight master.
accept|Isha Awak|qid=873|npc=Mahren Skyseer|map=The Barrens|mapid=1413|x=65.8|y=43.8
complete|Isha Awak|qid=873|map=The Barrens|mapid=1413|x=65.5|y=47.2|era=1|note=Isha Awak, a big threshadon, swims in the shallows off the Merchant Coast, east of Mahren Skyseer. Collect Heart of Isha Awak from Isha Awak
turnin|Isha Awak|qid=873|npc=Mahren Skyseer|map=The Barrens|mapid=1413|x=65.8|y=43.8
accept|Shredding Machines|qid=1068|npc=Seereth Stonebreak|map=The Barrens|mapid=1413|x=35.2|y=27.8|note=Follow the road west past Regthar's bunkers: Seereth Stonebreak camps beside it at the edge of Stonetalon. Seereth Stonebreak: XT:9 and XT:4 roam east of Ziz Fizziks, on the way back down from Sun Rock
goto|The road west past Seereth Stonebreak's camp|map=The Barrens|mapid=1413|x=35.3|y=27.9|era=1|radius=30
accept|Jin'Zil's Forest Magic|qid=1058|npc=Witch Doctor Jin'Zil|map=Stonetalon Mountains|mapid=1442|x=74.5|y=97.8|note=Follow the road on west past Seereth Stonebreak's camp into Stonetalon: Witch Doctor Jin'Zil waits below ground in Malaka'jin, at the foot of the Webwinder Path. Witch Doctor Jin'Zil, below ground
turnin|Further Instructions|qid=1095|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=Up the Webwinder Path to Ziz Fizziks' hut, where the road forks east to Windshear Crag: Sputtervalve's orders are for him. Ziz Fizziks, inside
accept|Gerenzo Wrenchwhistle|qid=1096|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=Ziz Fizziks: Gerenzo Wrenchwhistle, at the top of the Venture Co. tower on Windshear Crag
note|Keep Gerenzo Wrenchwhistle (27) and Seereth Stonebreak's robots: Windshear Crag comes in one trip on the way back down from Sun Rock.
accept|Trouble in the Deeps|qid=6562|npc=Tsunaman|map=Stonetalon Mountains|mapid=1442|x=47.4|y=64.2|note=On up the Webwinder Path from Ziz Fizziks' hut to Sun Rock Retreat. Tsunaman: Je'neu Sancrea at Zoram'gar, next guide
accept|Elemental War|qid=6393|npc=Tsunaman|map=Stonetalon Mountains|mapid=1442|x=47.4|y=64.2
accept|Calling in the Reserves|qid=5881|npc=Maggran Earthbinder|map=Stonetalon Mountains|mapid=1442|x=47.1|y=61.1|note=Maggran Earthbinder: Grish is at the Great Lift, on the next guide's way into Thousand Needles
accept|Bloodfury Trinkets|qid=86576|npc=Maggran Earthbinder|map=Stonetalon Mountains|mapid=1442|x=47.1|y=61.1|note=Maggran Earthbinder: Glittering Sunstones from the Bloodfury harpies
accept|Harpies Threaten|qid=6282|npc=Maggran Earthbinder|map=Stonetalon Mountains|mapid=1442|x=47.1|y=61.1
accept|Cycle of Rebirth|qid=6301|npc=Tammra Windfield|map=Stonetalon Mountains|mapid=1442|x=47.4|y=58.4
accept|Cenarius' Legacy|qid=1087|npc=Braelyn Firehand|map=Stonetalon Mountains|mapid=1442|x=45.9|y=60.3|note=Braelyn Firehand, outside the gate
note|Get the flight path at Sun Rock Retreat|npc=Tharm|map=Stonetalon Mountains|mapid=1442|x=45|y=59.8
note|Sell and repair|map=Stonetalon Mountains|mapid=1442|x=45.2|y=59.1
turnin|Kaya's Alive|qid=6401|npc=Tammra Windfield|map=Stonetalon Mountains|mapid=1442|x=47.4|y=58.4|note=Tammra Windfield stands by the bonfire inside Sun Rock: Makaba's news that Kaya is alive is for her.
complete|Cycle of Rebirth|qid=6301|map=Stonetalon Mountains|mapid=1442|x=49.6|y=45.1|era=1|note=The Gaea Seeds lie in the grass around the southern shore of Mirkfallon Lake, north of Sun Rock. Careful: Pridewings around the lake can aggro as a linked group. Collect 10 Gaea Seed
complete|Pigments for Paints|qid=97538|map=Stonetalon Mountains|mapid=1442|x=48.5|y=40.2|era=1|note=The Mirkweed grows on the bottom of Mirkfallon Lake, off the same southern shore: dive to the plants and the Dried Mirkweed Piles; both give pods. Watch your breath. Collect 30 Mirkweed Pods from Mirkweed
complete|Jin'Zil's Forest Magic|qid=1058|map=Stonetalon Mountains|mapid=1442|x=46.8|y=38.2|era=1|note=Follow the road north toward Stonetalon Peak. Antlered Coursers graze along the way; the Sap Beasts, Twilight Runners and Fey Dragons roam the woods below the Peak, and the Cenarion druids hold the grove there. Collect 30 Courser Eye from Great Courser; Collect 5 Stonetalon Sap from Sap Beast; Collect 5 Twilight Whisker from Twilight Runner; Collect Fey Dragon Scale from Fey Dragon
complete|Cenarius' Legacy|qid=1087|map=Stonetalon Mountains|mapid=1442|x=38.3|y=13.3|era=1|note=Kill 4 Daughter of Cenarius; Kill 4 Son of Cenarius; Kill 4 Cenarion Botanist
turnin|Cycle of Rebirth|qid=6301|npc=Tammra Windfield|map=Stonetalon Mountains|mapid=1442|x=47.4|y=58.4
accept|New Life|qid=6381|npc=Tammra Windfield|map=Stonetalon Mountains|mapid=1442|x=47.4|y=58.4
turnin|Cenarius' Legacy|qid=1087|npc=Braelyn Firehand|map=Stonetalon Mountains|mapid=1442|x=45.9|y=60.3
note|Braelyn Firehand's next quest, Ordanus, is on the Alliance side of Ashenvale. Skip it.
complete|Elemental War|qid=6393|map=Stonetalon Mountains|mapid=1442|x=37.3|y=60.5|era=1|note=The Charred Vale is south-west of Sun Rock, and its fire elementals drop Incendrites. Bloodfury Harpies and Ambushers nest on the north side, Slayers and Roguefeathers to the south. Careful: Burning Destroyers, Scorched Basilisks and Bloodfury Storm Witches are level 27, and the valley floor is crowded. Collect 10 Incendrites from Rogue Flame Spirit
complete|Bloodfury Trinkets|qid=86576|map=Stonetalon Mountains|mapid=1442|x=35.3|y=63.2|era=1|note=Collect 15 Glittering Sunstone from Bloodfury Windcaller: Glittering Sunstone, from any Bloodfury harpy
complete|Harpies Threaten|qid=6282|map=Stonetalon Mountains|mapid=1442|x=35.2|y=63.2|era=1|note=Kill 7 Bloodfury Harpy; Kill 7 Bloodfury Roguefeather; Kill 7 Bloodfury Slayer; Kill 7 Bloodfury Ambusher
complete|New Life|qid=6381|map=Stonetalon Mountains|mapid=1442|x=35.2|y=63.7|era=1|note=Use Enchanted Gaea Seeds; Click Gaea Dirt Mound: Gaea Dirt Mounds
turnin|New Life|qid=6381|npc=Tammra Windfield|map=Stonetalon Mountains|mapid=1442|x=47.4|y=58.4
turnin|Harpies Threaten|qid=6282|npc=Maggran Earthbinder|map=Stonetalon Mountains|mapid=1442|x=47.4|y=61
turnin|Bloodfury Trinkets|qid=86576|npc=Mor'rogal|map=Stonetalon Mountains|mapid=1442|x=47.1|y=64.1|note=Mor'rogal, beside Tsunaman
turnin|Elemental War|qid=6393|npc=Tsunaman|map=Stonetalon Mountains|mapid=1442|x=47.1|y=64.3|note=Tsunaman, up on the ledge
complete|Shredding Machines|qid=1068|map=Stonetalon Mountains|mapid=1442|x=64.1|y=56.6|era=1|note=Back down the Webwinder Path to Ziz Fizziks' hut, then east along the road toward Windshear Crag: XT:9 patrols the road just east of the fork, XT:4 the slopes further north-east below the crag. Both are lone shredder robots; they roam, so follow the road until you meet them. Kill XT:9; Kill XT:4
complete|Gerenzo Wrenchwhistle|qid=1096|map=Stonetalon Mountains|mapid=1442|x=64.5|y=40.3|era=1|note=On east to Windshear Crag, past where XT:4 roams: Gerenzo Wrenchwhistle (27) stands at the top of the Venture Co. tower. Clear the Venture Co. on the way up. His Mechanical Arm is for Ziz. Collect Gerenzo's Mechanical Arm from Gerenzo Wrenchwhistle: Gerenzo's Mechanical Arm, from Gerenzo Wrenchwhistle
complete|The Flying Machine Airport|qid=1086|map=Stonetalon Mountains|mapid=1442|x=66.4|y=45.5|era=1|note=Zamah takes the fogger back at the next guide's Thunder Bluff stop. Use Toxic Fogger; Place the Toxic Fogger; Venture Co. Copter Pad: Place the Toxic Fogger on the Venture Co. Copter Pad
turnin|Gerenzo Wrenchwhistle|qid=1096|npc=Ziz Fizziks|map=Stonetalon Mountains|mapid=1442|x=58.9|y=62.6|note=Back west to Ziz Fizziks' hut, on the way down to Malaka'jin. Ziz Fizziks, inside
turnin|Jin'Zil's Forest Magic|qid=1058|npc=Witch Doctor Jin'Zil|map=Stonetalon Mountains|mapid=1442|x=74.5|y=97.8|note=On down the Webwinder Path to Malaka'jin. Witch Doctor Jin'Zil, below ground
turnin|Shredding Machines|qid=1068|npc=Seereth Stonebreak|map=The Barrens|mapid=1413|x=35.2|y=27.8|note=East along the road from Malaka'jin to Seereth Stonebreak's camp.
note|The next guide flies to Zoram'gar Outpost: hearth to Camp Taurajo if your hearthstone is ready, or walk on east to the Crossroads' flight master.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_07_ASHENVALE|title=Ashenvale & Thousand Needles|bracket=20-30|faction=Horde|levels=27-29|zone=Ashenvale|confidence=external|source=polestar|next=HP_HORDE_30_40_01_HILLSBRAD_FOOTHILLS
fly|Zoram'gar Outpost|note=East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to Zoram'gar Outpost. If your hearthstone is ready, hearth to Camp Taurajo and fly from there instead.
turnin|Trouble in the Deeps|qid=6562|npc=Je'neu Sancrea|map=Ashenvale|mapid=1440|x=11.5|y=34.3|note=Je'neu Sancrea, Karang Amakkar and Mitsuwa stand in the outpost.
accept|The Essence of Aku'Mai|qid=6563|npc=Je'neu Sancrea|map=Ashenvale|mapid=1440|x=11.5|y=34.3
accept|Between a Rock and a Thistlefur|qid=216|npc=Karang Amakkar|map=Ashenvale|mapid=1440|x=11.8|y=34.5
accept|Troll Charm|qid=6462|npc=Mitsuwa|map=Ashenvale|mapid=1440|x=11.6|y=34.9|note=Mitsuwa: the troll charms are in Thistlefur Hold, east of the outpost
accept|Amongst the Ruins|qid=6921|npc=Je'neu Sancrea|map=Ashenvale|mapid=1440|x=11.5|y=34.3|note=For your Blackfathom Deeps run, in the same tunnels as the Sapphires: Je'neu Sancrea's ruins errand. Look for a group now if you have none yet.
goto|Blackfathom Deeps ruins|map=Ashenvale|mapid=1440|x=14.5|y=14.2|era=1|radius=30|note=The way to the Sapphires is through the sunken ruins at the north end of the strand: go down the stairs into the pit.
complete|The Essence of Aku'Mai|qid=6563|map=Ashenvale|mapid=1440|x=13.6|y=13.1|era=1|note=The Sapphires are blue crystals on the walls of the tunnels leading to the Blackfathom Deeps portal, underground and outside the instance: swim down from the pit, under the wall, into the cave. The satyrs and naga in the tunnels are elite: grouping up is advised. The crystals respawn quickly, so there is no need to go deep. Collect 20 Sapphire of Aku'Mai
goto|Blackfathom Deeps|map=Ashenvale|mapid=1440|x=14.5|y=14.2|era=1|radius=30|note=Blackfathom Deeps is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. Its portal is a little further along the tunnels you are in, past the Sapphires. Inside, the Fathom Stone lies under the water of the Moonshrine Ruins' pool, beneath the walkway, among crabs, and opening it for the Fathom Core brings Baron Aquanis. His Strange Water Globe and the Damp Note the Tide Priestesses sometimes drop each start a quest for Je'neu Sancrea. Argent Guard Thaelrid, by a campfire in an underwater side room off Ghamoo-ra's room, offers Blackfathom Villainy (Twilight Lord Kelris' head, for Bashana Runetotem on Thunder Bluff's Elder Rise).
complete|Amongst the Ruins|qid=6921|note=Click Fathom Stone; Fathom Core: Amongst the Ruins: the Fathom Core, from the Fathom Stone
complete|Between a Rock and a Thistlefur|qid=216|map=Ashenvale|mapid=1440|x=31.7|y=38|era=1|note=East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold. Careful: A Shaman at 15% health or lower runs off to find help, which can pull extra furbolgs. Kill 12 Thistlefur Avenger; Kill 12 Thistlefur Shaman
complete|Troll Charm|qid=6462|map=Ashenvale|mapid=1440|x=39.4|y=33.5|era=1|note=Inside the hold, Troll Chests lie along the tunnels. Collect 8 Troll Charm from Troll Chest: Below ground
accept|Freedom to Ruul|qid=6482|npc=Ruul Snowhoof|map=Ashenvale|mapid=1440|x=41.4|y=34.5|note=Ruul Snowhoof is held deep inside Thistlefur Hold: free him and protect him all the way out, then he runs home to Night Run. Careful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where Dal Bloodclaw roams. Ruul Snowhoof, below ground
complete|Freedom to Ruul|qid=6482|note=Escort Ruul from the Thistlefurs.
note|Je'neu Sancrea offers a Blackfathom Deeps quest next; leave it unless you have a group.|note=Back west to Zoram'gar from Thistlefur before heading east for good.
turnin|The Essence of Aku'Mai|qid=6563|npc=Je'neu Sancrea|map=Ashenvale|mapid=1440|x=11.5|y=34.3
turnin|Between a Rock and a Thistlefur|qid=216|npc=Karang Amakkar|map=Ashenvale|mapid=1440|x=11.8|y=34.5
turnin|Troll Charm|qid=6462|npc=Mitsuwa|map=Ashenvale|mapid=1440|x=11.6|y=34.9
accept|King of the Foulweald|qid=6621|npc=Karang Amakkar|map=Ashenvale|mapid=1440|x=11.8|y=34.5|note=Karang Amakkar: a banner defence in the Foulweald, east of Mystral Lake: furbolg waves, then Chief Murgut
turnin|Amongst the Ruins|qid=6921|npc=Je'neu Sancrea|map=Ashenvale|mapid=1440|x=11.5|y=34.3
turnin|Baron Aquanis|qid=6922|npc=Je'neu Sancrea|map=Ashenvale|mapid=1440|x=11.5|y=34.3
turnin|Allegiance to the Old Gods|qid=6564|npc=Je'neu Sancrea|map=Ashenvale|mapid=1440|x=11.5|y=34.3|note=Je'neu Sancrea then offers the next part, Allegiance to the Old Gods: it is for a second run, so leave it.
complete|Call of Water|qid=1534|map=Ashenvale|mapid=1440|x=33.5|y=67.5|era=1|note=Ursangous roams the Ruins of Stardust. Use Empty Blue Waterskin; Collect Filled Blue Waterskin from Ruins of Stardust Fountain|class=SHAMAN
note|Collect Ursangous's Paw from Ursangous|map=Ashenvale|mapid=1440|x=39.8|y=65.2|era=1|note=Follow the main road east past Astranaar (Alliance: keep to the road). Ursangous, a big grizzly, roams the Ruins of Stardust south of the road, west of Mystral Lake. His paw starts the next hunt quest.
accept|Ursangous's Paw|qid=23
complete|King of the Foulweald|qid=6621|map=Ashenvale|mapid=1440|x=56.4|y=63.5|era=1|note=The Foulweald furbolgs hold the woods east of Mystral Lake, south of the road. Place Karang's Banner on the Foulweald Totem Mound and guard it: the furbolgs come to tear it down. Chief Murgut comes last; his totem drops in the basket. Use Karang's Banner; Collect Murgut's Totem from Murgut's Totem Basket
accept|Torek's Assault|qid=6544|npc=Torek|map=Ashenvale|mapid=1440|x=68.3|y=75.3|note=Keep east on the road. Torek waits south-west of the Warsong lumber camp. He and his grunts storm the Silverwing Outpost: let them take aggro and stay with Torek until Duriel Moonfire is dead.
complete|Torek's Assault|qid=6544|note=Take Silverwing Outpost.
accept|Ashenvale Outrunners|qid=6503|npc=Kuray'bin|map=Ashenvale|mapid=1440|x=71.1|y=68.2|note=From the Silverwing Outpost head north-east to the Warsong lumber camp on the road: Kuray'bin stands there.
complete|Ashenvale Outrunners|qid=6503|map=Ashenvale|mapid=1440|x=72.5|y=69.5|era=1|note=The night elf Ashenvale Outrunners (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them. Kill 9 Ashenvale Outrunner
turnin|Ashenvale Outrunners|qid=6503|npc=Kuray'bin|map=Ashenvale|mapid=1440|x=71.1|y=68.2|note=Back to Kuray'bin at the lumber camp, on the road north to Splintertree.
turnin|Torek's Assault|qid=6544|npc=Ertog Ragetusk|map=Ashenvale|mapid=1440|x=73|y=62.5
accept|Satyr Horns|qid=6441|npc=Pixel|map=Ashenvale|mapid=1440|x=73|y=61.4
turnin|The Ashenvale Hunt|qid=6383|npc=Senani Thunderheart|map=Ashenvale|mapid=1440|x=73.7|y=61.3|note=Senani Thunderheart keeps the hunt board at Night Run, by the flight master: take The Ashenvale Hunt and hand it straight back. Ursangous, Sharptalon and Shadumbra drop their trophies only after it.
turnin|Ursangous's Paw|qid=23|npc=Senani Thunderheart|map=Ashenvale|mapid=1440|x=73.7|y=61.3
accept|Stonetalon Standstill|qid=25|npc=Mastok Wrilehiss|map=Ashenvale|mapid=1440|x=73.6|y=60
turnin|Freedom to Ruul|qid=6482|npc=Yama Snowhoof|map=Ashenvale|mapid=1440|x=74|y=60.9|note=Yama Snowhoof, inside the inn
accept|The Lost Pages|qid=6504|npc=Gurda Ragescar|map=Ashenvale|mapid=1440|x=69.9|y=71.1|note=Gurda Ragescar: only if you carry the manual pages
turnin|The Lost Pages|qid=6504|npc=Gurda Ragescar|map=Ashenvale|mapid=1440|x=69.9|y=71.1
note|Sell and repair|map=Ashenvale|mapid=1440|x=73.5|y=60.4
complete|Satyr Horns|qid=6441|map=Ashenvale|mapid=1440|x=66.7|y=57.2|era=1|note=North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning. Collect 16 Satyr Horns from Felmusk Shadowstalker
note|Collect Shadumbra's Head from Shadumbra|map=Ashenvale|mapid=1440|x=60.4|y=52.2|era=1|note=Shadumbra, a shadow panther, stalks the woods around Raynewood Retreat, west of the Felmusk camp. Her head starts the next hunt quest.
accept|Shadumbra's Head|qid=24
note|Collect Etched Phial from Laughing Sister: Etched Phial, from a Laughing Sister|map=Ashenvale|mapid=1440|x=59|y=56.1|era=1|note=The Laughing Sisters, dryads, wander Raynewood Retreat around Shadumbra's woods; one of them drops Zangen Stonehoof's Etched Phial, which can take several kills.
complete|The Sacred Flame|qid=1195|map=Ashenvale|mapid=1440|x=60.2|y=72.9|era=1|note=South from Raynewood, the moonwell sits in a hollow west of the river, hard to see from the road; Mystral Lake is west of it. Use the Etched Phial at the moonwell to fill it. Use Etched Phial: Etched Phial, at the Ashenvale Moonwell; Collect Filled Etched Phial from Ashenvale Moonwell
note|Collect Befouled Water Globe from Tideress|map=Ashenvale|mapid=1440|x=46|y=70|era=1|note=Back south-west to Mystral Lake. Tideress, a corrupted water elemental, drifts around the lake's island and under the water. She drops the Befouled Water Globe only once you have Stonetalon Standstill from Mastok Wrilehiss; it starts a quest for Splintertree.
accept|The Befouled Element|qid=1918
complete|Stonetalon Standstill|qid=25|map=Ashenvale|mapid=1440|x=46.1|y=69.9|era=1|note=Befouled Water Elementals drift around the lake's shores; the gazebo stands on the island, overlooking the Alliance outpost. Kill 12 Befouled Water Elemental: Underwater; Befouled Water Elemental; Scout the gazebo on Mystral Lake that overlooks the nearby Alliance outpost.
goto|Gazebo|map=Ashenvale|mapid=1440|x=48.9|y=69.6|era=1|radius=30
note|Collect Ursangous's Paw from Ursangous|map=Ashenvale|mapid=1440|x=39.8|y=65.2|era=1|note=West of Mystral Lake, Ursangous, a big grizzly, roams the Ruins of Stardust: his paw now drops for you.
accept|Ursangous's Paw|qid=23
note|Collect Sharptalon's Claw from Sharptalon|map=Ashenvale|mapid=1440|x=75|y=70.1|era=1|note=On the way back north-east to Splintertree: Sharptalon prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest. Careful: Sharptalon is a level 31 nightsaber and hits hard: pull her alone, away from the Outrunners.
accept|Sharptalon's Claw|qid=2
turnin|Ursangous's Paw|qid=23|npc=Senani Thunderheart|map=Ashenvale|mapid=1440|x=73.7|y=61.3
turnin|Shadumbra's Head|qid=24|npc=Senani Thunderheart|map=Ashenvale|mapid=1440|x=73.7|y=61.3
turnin|Sharptalon's Claw|qid=2|npc=Senani Thunderheart|map=Ashenvale|mapid=1440|x=73.7|y=61.3
turnin|The Hunt Completed|qid=247|npc=Senani Thunderheart|map=Ashenvale|mapid=1440|x=73.7|y=61.3|note=Senani Thunderheart: The Hunt Completed, once Sharptalon's Claw is in
turnin|Satyr Horns|qid=6441|npc=Pixel|map=Ashenvale|mapid=1440|x=73|y=61.4
turnin|Stonetalon Standstill|qid=25|npc=Mastok Wrilehiss|map=Ashenvale|mapid=1440|x=73.6|y=60
turnin|The Befouled Element|qid=1918|npc=Mastok Wrilehiss|map=Ashenvale|mapid=1440|x=73.6|y=60
accept|Je'neu of the Earthen Ring|qid=824|npc=Mastok Wrilehiss|map=Ashenvale|mapid=1440|x=73.6|y=60
fly|Zoram'gar Outpost
turnin|King of the Foulweald|qid=6621|npc=Karang Amakkar|map=Ashenvale|mapid=1440|x=11.8|y=34.5
turnin|Je'neu of the Earthen Ring|qid=824|npc=Je'neu Sancrea|map=Ashenvale|mapid=1440|x=11.5|y=34.3
goto|Zoram'gar Outpost flight master|map=Ashenvale|mapid=1440|x=12.2|y=33.8|era=1|radius=30|note=Fly to Thunder Bluff from Zoram'gar. If you don't know its flight path, fly to Camp Taurajo and walk north through Mulgore instead.
fly|Thunder Bluff
goto|North of Thunder Bluff|map=Mulgore|mapid=1412|x=40.6|y=22.2|era=1|radius=30|race=Orc,Troll,Scourge|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK,DRUID|note=The Earthen Ring camp and its three quests stand up on Skywatcher Plateau, north of Thunder Bluff. Fly to Thunder Bluff if you know its flight path and take a lift down, else fly to Camp Taurajo and walk north through Mulgore; the arrow then leads round to the plateau's north end and up onto it.
goto|Skywatcher Plateau|map=Mulgore|mapid=1412|x=30.5|y=8.2|era=1|radius=30|race=Orc,Troll,Scourge|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK,DRUID
accept|Stronger than Steel|qid=96260|npc=Yorn Grimtotem|map=Mulgore|mapid=1412|x=32.4|y=20|note=The Earthen Ring camp stands north of the bluffs: Mazu'kon, Yorn Grimtotem and Muln Earthfury. From Thunder Bluff, take a lift down; coming on foot from Camp Taurajo, keep north past the bluffs.
accept|Talkin' bout Toxins, Mon|qid=96241|npc=Mazu'kon|map=Mulgore|mapid=1412|x=32.5|y=20.6
accept|Defending the Dead|qid=96259|npc=Muln Earthfury|map=Mulgore|mapid=1412|x=33.3|y=22.5|note=Muln Earthfury: The Broodmother comes once this is handed in
complete|Stronger than Steel|qid=96260|map=Mulgore|mapid=1412|x=33.1|y=15.8|note=Broodmother Valraxx (30, elite) at the north end of Gloomrise is for a group doing The Broodmother, and her Bloody Parchment starts A Darker Truth. Collect 3 Crystalline Silk from Gloomrise Spinner: Crystalline Silk, from Gloomrise Spinners
complete|Defending the Dead|qid=96259|map=Mulgore|mapid=1412|x=33.1|y=14.8|note=Kill 5 Gloomrise Soldier; Kill 10 Gloomrise Hatchling
complete|Talkin' bout Toxins, Mon|qid=96241|map=Mulgore|mapid=1412|x=33.6|y=12.8|note=Use Toxin Extractor; Collect 5 Gloomrise Toxin Sample from Gnawed Corpse: Gloomrise Toxin Samples, from the Gnawed Corpses
turnin|Stronger than Steel|qid=96260|npc=Yorn Grimtotem|map=Mulgore|mapid=1412|x=32.4|y=20|note=Muln Earthfury offers The Broodmother only once Defending the Dead is handed in.
turnin|Talkin' bout Toxins, Mon|qid=96241|npc=Mazu'kon|map=Mulgore|mapid=1412|x=32.5|y=20.6
turnin|Defending the Dead|qid=96259|npc=Muln Earthfury|map=Mulgore|mapid=1412|x=33.3|y=22.5
accept|The Broodmother|qid=96261|npc=Muln Earthfury|map=Mulgore|mapid=1412|x=33.3|y=22.5
complete|The Broodmother|qid=96261|map=Mulgore|mapid=1412|x=33.7|y=6.8|note=Broodmother Valraxx sits at the north end of Gloomrise; her Bloody Parchment starts A Darker Truth. Broodmother Valraxx is elite: grouping up is advised. Kill Broodmother Valraxx
accept|A Darker Truth|qid=96294
turnin|The Broodmother|qid=96261|npc=Muln Earthfury|map=Mulgore|mapid=1412|x=33.3|y=22.5|note=Back south to the camp, then up into Thunder Bluff for the flight to Camp Taurajo.
turnin|A Darker Truth|qid=96294|npc=Muln Earthfury|map=Mulgore|mapid=1412|x=33.3|y=22.5
train|Train at your class trainer|map=Mulgore|mapid=1412|x=33.4|y=22.2|class=WARRIOR,PALADIN,HUNTER,PRIEST,SHAMAN,MAGE,DRUID
turnin|The Flying Machine Airport|qid=1086|npc=Apothecary Zamah|map=Thunder Bluff|mapid=1456|x=22.9|y=20.9|note=Apothecary Zamah stands in the Pools of Vision, the caves under Spirit Rise, west of Tal.
goto|Thunder Bluff's central rise|map=Thunder Bluff|mapid=1456|x=47|y=49.8|era=1|radius=30
note|Get the flight path at Thunder Bluff|npc=Tal|map=Thunder Bluff|mapid=1456|x=47|y=49.7|note=Into Thunder Bluff by a lift: Tal, the wind rider master, stands on the central rise. Take his flight path if you don't know it yet.
complete|Exploring the Horde|qid=93739|map=Thunder Bluff|mapid=1456|x=59.7|y=51.6|note=Talk to Cairne Bloodhoof: Speak with Cairne Bloodhoof, in Thunder Bluff: Exploring the Horde|race=Skyborne
turnin|The Sacred Flame|qid=1195|npc=Zangen Stonehoof|map=Thunder Bluff|mapid=1456|x=55.3|y=51.2|note=Zangen Stonehoof stands a short walk east of Tal.
accept|The Sacred Flame|qid=1196|npc=Zangen Stonehoof|map=Thunder Bluff|mapid=1456|x=55.3|y=51.2|note=Zangen Stonehoof: Rau Cliffrunner at Freewind Post, later in this guide
accept|The Sacred Flame|qid=1196|npc=Zangen Stonehoof|map=Thunder Bluff|mapid=1456|x=55.3|y=51.2|note=The phial is already with Zangen Stonehoof: take The Sacred Flame from him, a short walk east of Tal. Zangen Stonehoof: Rau Cliffrunner at Freewind Post, later in this guide
turnin|Pigments for Paints|qid=97538|npc=Tah Winterhoof|map=Thunder Bluff|mapid=1456|x=54.3|y=47.6|note=Tah Winterhoof stands beside Zangen Stonehoof, east of Tal.
train|Train at your class trainer|npc=Ansekhwa|map=Thunder Bluff|mapid=1456|x=41|y=62.1|class=WARRIOR|note=While you're here: learn Two-Handed Maces from Ansekhwa (10 silver); two-handers level a Warrior fastest.
accept|Steelsnap|qid=1131|npc=Melor Stonehoof|map=Thunder Bluff|mapid=1456|x=61.2|y=80.3|note=Melor Stonehoof stands on Hunter Rise, the southern rise, beside the hunter trainers: Steelsnap prowls the far north-west of Thousand Needles, beyond Whitereach Post, later in this guide.
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30
fly|Camp Taurajo
accept|A New Ore Sample|qid=1153|npc=Tatternack Steelforge|map=Barrens|mapid=1413|x=45.1|y=57.7|note=Tatternack Steelforge works at his forge a few steps from the flight master: his ore sample comes from the Gravelsnout kobolds west of Whitereach Post, later in this guide.
turnin|Call of Water|qid=1534|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5|class=SHAMAN|note=Brine's hut stands on the ridge above the quilboar watering hole south of Camp Taurajo, on the road to the Great Lift.
accept|Call of Water|qid=220|npc=Brine|map=Barrens|mapid=1413|x=43.4|y=77.5|note=for Islen Waterseer, south of Ratchet: next guide|class=SHAMAN
turnin|Calling in the Reserves|qid=5881|npc=Grish Longrunner|map=Thousand Needles|mapid=1441|x=31.9|y=22|note=Grish Longrunner and Brave Moonhorn wait at the top of the Great Lift: Maggran's letter is for Grish Longrunner, and Moonhorn's message goes down to Freewind Post with you.
accept|Message to Freewind Post|qid=4542|npc=Brave Moonhorn|map=Thousand Needles|mapid=1441|x=32.1|y=22.1|note=Brave Moonhorn, at the top of the lift: Cliffwatcher Longhorn at Freewind Post
goto|Freewind Post's lift|map=Thousand Needles|mapid=1441|x=44.9|y=48.9|era=1|radius=30
note|Get the flight path at Freewind Post|npc=Nyse|map=Thousand Needles|mapid=1441|x=45|y=49.1|note=Ride the lift down, then follow the road east through the canyons to Freewind Post, a Tauren village on top of the mesas. Its lift is on the north side.
accept|Wind Rider|qid=4767|npc=Elu|map=Thousand Needles|mapid=1441|x=45|y=48.9|note=Elu, by the wind rider master
accept|Alien Egg|qid=4821|npc=Hagar Lightninghoof|map=Thousand Needles|mapid=1441|x=44.6|y=50.2
turnin|Message to Freewind Post|qid=4542|npc=Cliffwatcher Longhorn|map=Thousand Needles|mapid=1441|x=45.5|y=50.7
accept|Pacify the Centaur|qid=4841|npc=Cliffwatcher Longhorn|map=Thousand Needles|mapid=1441|x=45.5|y=50.7
accept|WANTED: Arnak Grimtotem|qid=5147|npc=Wanted Poster - Arnak Grimtotem|map=Thousand Needles|mapid=1441|x=45.9|y=50.8|why=Starts at an object: Wanted Poster - Arnak Grimtotem|note=The Wanted poster beside Cliffwatcher Longhorn
note|Jandia's two harpy quests come on the next Freewind stop; their den is on the way back from Whitereach Post.
turnin|The Sacred Flame|qid=1196|npc=Rau Cliffrunner|map=Thousand Needles|mapid=1441|x=46.1|y=51.6|note=Rau Cliffrunner stands in Freewind Post: Zangen Stonehoof's filled phial is for him.
accept|The Sacred Flame|qid=1197|npc=Rau Cliffrunner|map=Thousand Needles|mapid=1441|x=46.1|y=51.6|note=Rau Cliffrunner: the Ancient Brazier in Splithoof Hold, among the Galak camps
complete|Alien Egg|qid=4821|map=Thousand Needles|mapid=1441|x=37.6|y=56.1|era=1|note=Take the lift down. The egg lies in a nest on the canyon floor in one of three spots: south-east of the mesas (52.3,55.2), east (56.4,50.4) or south-west (37.6,56.1). Collect Alien Egg
complete|Pacify the Centaur|qid=4841|map=Thousand Needles|mapid=1441|x=45.5|y=43.5|era=1|note=The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone Galak Messenger walks a long path between the camps: if you meet him, kill him, his note starts a quest for Whitereach Post. Don't wait for him. Careful: storm elementals roam the canyon floor around the camps: Stormheart (30), the Ravaging Tempests (40) and Ailgrha Splittusk (38), all elite. Keep clear of them. Kill 12 Galak Scout; Kill 10 Galak Wrangler; Kill 6 Galak Windchaser
accept|Assassination Plot|qid=4881
complete|The Sacred Flame|qid=1197|map=Thousand Needles|mapid=1441|x=42|y=31.5|era=1|note=A short walk north of the Galak camps, the cave of Splithoof Hold leads down to its deepest chamber, where the Ancient Brazier burns. Use the Filled Etched Phial on it, then loot the Cloven Hoof at once: the flame only stays out briefly, and if it relights the phial is gone. Then east to Dorn Plainstalker's mesa. Careful: Two Galak Flame Guards (30) stand by the brazier and a centaur guard walks the cave: pull them away one at a time before you douse the flame. Use Filled Etched Phial: Filled Etched Phial, at the Ancient Brazier; Collect Cloven Hoof from Ancient Brazier: Cloven Hoof, from the Ancient Brazier
accept|Test of Faith|qid=1149|npc=Dorn Plainstalker|map=Thousand Needles|mapid=1441|x=53.9|y=41.6|note=Dorn Plainstalker stands on a mesa top east of the Galak camps. Taking his Test of Faith puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death. Dorn Plainstalker, below ground
complete|Test of Faith|qid=1149|map=Thousand Needles|mapid=1441|x=26.4|y=32.9|era=1|note=the end of the planks
turnin|Test of Faith|qid=1149|npc=Dorn Plainstalker|map=Thousand Needles|mapid=1441|x=53.9|y=41.6
accept|Test of Endurance|qid=1150|npc=Dorn Plainstalker|map=Thousand Needles|mapid=1441|x=53.9|y=41.6|note=Dorn Plainstalker: Grenka Bloodscreech, in the harpy den west of the post
note|Test of Endurance (Grenka Bloodscreech, 31) waits for the next Freewind visit, at about 30: keep it.
turnin|Pacify the Centaur|qid=4841|npc=Cliffwatcher Longhorn|map=Thousand Needles|mapid=1441|x=45.5|y=50.7
accept|Grimtotem Spying|qid=5064|npc=Cliffwatcher Longhorn|map=Thousand Needles|mapid=1441|x=45.5|y=50.7
turnin|Alien Egg|qid=4821|npc=Hagar Lightninghoof|map=Thousand Needles|mapid=1441|x=44.6|y=50.2
accept|Serpent Wild|qid=4865|npc=Hagar Lightninghoof|map=Thousand Needles|mapid=1441|x=44.6|y=50.2
home|Freewind Post|npc=Innkeeper Abeqwa|map=Thousand Needles|mapid=1441|x=46|y=51.4|note=Innkeeper Abeqwa, beside Jandia
accept|Stop the Screeching|qid=98070|npc=Jandia|map=Thousand Needles|mapid=1441|x=46.1|y=51.6|note=Jandia, inside the inn: Roguefeather Den, south-west of the post, on the way back from Whitereach
accept|Stolen Freewind Supplies|qid=98069|npc=Jandia|map=Thousand Needles|mapid=1441|x=46.1|y=51.6
turnin|The Sacred Flame|qid=1197|npc=Rau Cliffrunner|map=Thousand Needles|mapid=1441|x=46.1|y=51.6
complete|Grimtotem Spying|qid=5064|map=Thousand Needles|mapid=1441|x=39.3|y=41.5|era=1|note=West of Freewind, the Grimtotem camps below Darkcloud Pinnacle. The Secret Notes are in Document Chests at the south-east, south-west and north-west camps. Click Document Chest: Document Chest, south-east camp; Click Document Chest: Document Chest, south-west camp; Click Document Chest: Document Chest, north-west camp
goto|Grimtotem camps below Darkcloud Pinnacle|map=Thousand Needles|mapid=1441|x=35|y=31.5|era=1|radius=30|note=Short of 28? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to Lakota Windsong. Past it, this step skips itself. Or, with a group, run the Blackfathom Deeps dungeon instead.
level|28|note=grind on Grimtotem Stomper
complete|WANTED: Arnak Grimtotem|qid=5147|map=Thousand Needles|mapid=1441|x=38.1|y=26.9|era=1|note=Great Lift detour warning: the arrow may miss the path up Darkcloud Pinnacle. If you are on the canyon floor, follow the path and rope bridges up Darkcloud Pinnacle. Arnak Grimtotem (29) stands among his guards there: clear the guards, then Arnak Grimtotem. Collect Arnak's Hoof from Arnak Grimtotem
accept|Free at Last|qid=4904|npc=Lakota Windsong|map=Thousand Needles|mapid=1441|x=38|y=26.4|era=1|note=Lakota Windsong is held captive beside where Arnak Grimtotem stood: free her and protect her on the walk down; Grimtotem ambushers come at you on the way.
complete|Free at Last|qid=4904|note=Escort Lakota Windsong from the Darkcloud Pinnacle.
complete|Wind Rider|qid=4767|map=Thousand Needles|mapid=1441|x=18|y=41.6|era=1|note=West of Whitereach the wyverns nest on the Highperch cliffs; the eggs lie in the nests. Careful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them. Collect 10 Highperch Wyvern Egg
accept|Homeward Bound|qid=4770|npc=Pao'ka Swiftmountain|map=Thousand Needles|mapid=1441|x=17.8|y=40.6|note=Pao'ka Swiftmountain waits on the east side of the nesting grounds: free him and keep him alive on the walk back to Whitereach Post.
complete|Homeward Bound|qid=4770|note=Escort Pao'ka from Highperch
turnin|Homeward Bound|qid=4770|npc=Motega Firemane|map=Thousand Needles|mapid=1441|x=21.3|y=32.4
turnin|Serpent Wild|qid=4865|npc=Motega Firemane|map=Thousand Needles|mapid=1441|x=21.3|y=32.4
accept|Sacred Fire|qid=5062|npc=Motega Firemane|map=Thousand Needles|mapid=1441|x=21.3|y=32.4|note=Motega Firemane: the Incendia Agave grows among the Grimtotem camps below Darkcloud Pinnacle, on the way back east
turnin|Assassination Plot|qid=4881|npc=Kanati Greycloud|map=Thousand Needles|mapid=1441|x=21.3|y=32.3|note=Only if the Galak Messenger dropped his plot for you: Kanati Greycloud stands at Whitereach Post.
accept|Protect Kanati Greycloud|qid=4966|npc=Kanati Greycloud|map=Thousand Needles|mapid=1441|x=21.3|y=32.3
accept|Hypercapacitor Gizmo|qid=5151|npc=Wizlo Bearingshiner|map=Thousand Needles|mapid=1441|x=21.3|y=32.5
complete|Hypercapacitor Gizmo|qid=5151|map=Thousand Needles|mapid=1441|x=22.8|y=24.6|era=1|note=The Enraged Panther is a level 30 elite. Most classes can solo it at level 32, but some may need a group. Use Panther Cage Key; Collect Hypercapacitor Gizmo from Enraged Panther
complete|Protect Kanati Greycloud|qid=4966|map=Thousand Needles|mapid=1441|x=21.2|y=32.1|era=1|note=Galak Assassin: Kill the Galak Assassin that comes for Kanati Greycloud
turnin|Protect Kanati Greycloud|qid=4966|npc=Kanati Greycloud|map=Thousand Needles|mapid=1441|x=21.2|y=32
turnin|Hypercapacitor Gizmo|qid=5151|npc=Wizlo Bearingshiner|map=Thousand Needles|mapid=1441|x=21.3|y=32.5
complete|Steelsnap|qid=1131|map=Thousand Needles|mapid=1441|x=17.8|y=19.8|era=1|note=North-west of Whitereach Post the Gravelsnout Diggers and Surveyors dig in the far western hills; one of them drops the ore sample. Steelsnap, a lone hyena, prowls the same hills with the Pesterhide Snarlers: his rib is Melor Stonehoof's. Careful: Steelsnap is level 30 and the kobolds 28-29: pull them one at a time. Collect Steelsnap's Rib from Steelsnap
complete|A New Ore Sample|qid=1153|map=Thousand Needles|mapid=1441|x=12.9|y=14.7|era=1|note=Collect Unrefined Ore Sample from Gravelsnout Surveyor: Ore Sample, from the Gravelsnout Diggers and Surveyors
complete|Sacred Fire|qid=5062|map=Thousand Needles|mapid=1441|x=33.3|y=33.4|era=1|note=Back east past Whitereach Post: the Incendia Agave grows on the ground among the Grimtotem camps below Darkcloud Pinnacle. Start with the three plants close together at the camps' north-western edge, where the arrow points, and stay on that side; the agave comes back while you work. Careful: the Ravaging elementals (38-40) and Ailgrha Splittusk (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them. Collect 10 Incendia Agave
complete|Stop the Screeching|qid=98070|map=Thousand Needles|mapid=1441|x=27.4|y=47.4|era=1|note=South of Darkcloud Pinnacle the Screeching harpies hold Roguefeather Den; Jandia's stolen supplies lie on the ground around it. Careful: the harpies (28-29) stand in packs and the Windcallers cast from range: pull at the edge. Grenka Bloodscreech (31) waits deeper in the den: leave her for Dorn Plainstalker's Test of Endurance at about 30, in the next guide. Kill 5 Screeching Roguefeather; Kill 5 Screeching Windcaller; Kill 5 Screeching Harpy
complete|Stolen Freewind Supplies|qid=98069|map=Thousand Needles|mapid=1441|x=27|y=51.9|era=1|note=Collect 8 Stolen Freewind Supplies: Stolen Freewind Supplies, on the ground around the den
turnin|Wind Rider|qid=4767|npc=Elu|map=Thousand Needles|mapid=1441|x=44.8|y=49.1|note=Back east to Freewind Post.
turnin|WANTED: Arnak Grimtotem|qid=5147|npc=Cliffwatcher Longhorn|map=Thousand Needles|mapid=1441|x=45.5|y=50.7
turnin|Grimtotem Spying|qid=5064|npc=Cliffwatcher Longhorn|map=Thousand Needles|mapid=1441|x=45.5|y=50.7
turnin|Free at Last|qid=4904|npc=Thalia Amberhide|map=Thousand Needles|mapid=1441|x=46|y=51.5|note=Thalia Amberhide, inside
turnin|Stop the Screeching|qid=98070|npc=Jandia|map=Thousand Needles|mapid=1441|x=46.1|y=51.6|note=Jandia, inside the inn
turnin|Stolen Freewind Supplies|qid=98069|npc=Jandia|map=Thousand Needles|mapid=1441|x=46.1|y=51.6
note|Keep Dorn Plainstalker's Test of Endurance: Grenka comes with the next Freewind visit, at about 30.
goto|Freewind Post flight master|map=Thousand Needles|mapid=1441|x=45|y=49.1|era=1|radius=30
fly|Thunder Bluff
turnin|Steelsnap|qid=1131|npc=Melor Stonehoof|map=Thunder Bluff|mapid=1456|x=61.2|y=80.6|note=Melor Stonehoof on Hunter Rise takes Steelsnap's rib.
turnin|Sacred Fire|qid=5062|npc=Magatha Grimtotem|map=Thunder Bluff|mapid=1456|x=69.9|y=31.3|note=Magatha Grimtotem stands on the Elder Rise, east across the bridges. Her next quest, Arikara, goes back to Darkcloud Pinnacle and Whitereach: leave it, the route does not go back there.
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30
fly|Camp Taurajo
turnin|A New Ore Sample|qid=1153|npc=Tatternack Steelforge|map=Barrens|mapid=1413|x=45.1|y=57.7|note=Tatternack Steelforge takes the ore sample beside the flight master. The next guide flies on from here.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_30_40_01_HILLSBRAD_FOOTHILLS|title=Hillsbrad Foothills|bracket=20-30|faction=Horde|levels=29-31|zone=Hillsbrad Foothills|confidence=external|source=polestar|next=HP_HORDE_30_40_02_THOUSAND_NEEDLES
goto|Camp Taurajo flight master|map=Barrens|mapid=1413|x=44.4|y=59.1|era=1|radius=30|note=Coming from the Thousand Needles guide, you stand beside Camp Taurajo's flight master: this guide flies on from here.
fly|Ratchet|class=SHAMAN|note=Fly to Ratchet (from Camp Taurajo if you come from the Thousand Needles guide, else from the flight master nearest you). Islen Waterseer camps on the coast a short walk south of the town; fly on to the Crossroads from Ratchet.
turnin|Call of Water|qid=220|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer: your Water Sapta, for the brazier|class=SHAMAN
accept|Call of Water|qid=63|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|class=SHAMAN
goto|Ratchet flight master|map=Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30|class=SHAMAN
fly|Crossroads|class=SHAMAN
fly|Crossroads|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID|note=Fly to the Crossroads: from Camp Taurajo if you come from the Thousand Needles guide, else from the flight master nearest you.
accept|The Swarm Grows|qid=1145|npc=Korran|map=Barrens|mapid=1413|x=51|y=29.6|note=Korran stands beside the Crossroads flight master. The Swarm Grows is offered from level 29. Korran: for Belgrom Rockmaul in Orgrimmar
goto|Crossroads flight master|map=Barrens|mapid=1413|x=51.5|y=30.4|era=1|radius=30
fly|Orgrimmar
turnin|Exploring the Horde|qid=93739|npc=Thrall|map=Orgrimmar|mapid=1454|x=31.8|y=37.8|note=Thrall waits in Grommash Hold, in the Valley of Wisdom. Thrall, Grommash Hold, if you carry it|race=Skyborne
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=38|y=36.5|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Train your new spells.
turnin|The Swarm Grows|qid=1145|npc=Belgrom Rockmaul|map=Orgrimmar|mapid=1454|x=74.9|y=34.3|note=Belgrom Rockmaul stands in the Valley of Honor, on the way out to the main gate.
accept|The Swarm Grows|qid=1146|npc=Belgrom Rockmaul|map=Orgrimmar|mapid=1454|x=74.9|y=34.3|note=for Moktar Krin in the Shimmering Flats, next guide
goto|Zeppelin to Undercity|map=Durotar|mapid=1411|x=50.8|y=13.5|era=1|radius=30
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|class=PALADIN|note=Garen Largo trains Paladins in the Undercity.
goto|Undercity flight master|map=Undercity|mapid=1458|x=63.1|y=48.3|era=1|radius=30|class=SHAMAN
fly|The Sepulcher|class=SHAMAN|note=Fly to the Sepulcher. The Brazier of Everfount stands on the hill just south-west of it: beat the Corrupt Manifestation of Water beside it, place its bracers in the brazier, speak to the Minor Manifestation of Water and keep the Shard of Water for Islen Waterseer. Fly on to Tarren Mill from the Sepulcher.
complete|Call of Water|qid=63|map=Silverpine Forest|mapid=1421|x=38.5|y=44.4|era=1|note=Use Water Sapta: Water Sapta: drink it by the standing stone to see the elemental; Collect Corrupt Manifestation's Bracers from Corrupt Minor Manifestation of Water|class=SHAMAN
turnin|Call of Water|qid=63|npc=Brazier of Everfount|map=Silverpine Forest|mapid=1421|x=38.1|y=44.6|class=SHAMAN
accept|Call of Water|qid=100|npc=Brazier of Everfount|map=Silverpine Forest|mapid=1421|x=38.1|y=44.6|why=Starts at an object: Brazier of Everfount|class=SHAMAN
turnin|Call of Water|qid=100|npc=Minor Manifestation of Water|map=Silverpine Forest|mapid=1421|x=38.6|y=44.5|class=SHAMAN
accept|Call of Water|qid=96|npc=Minor Manifestation of Water|map=Silverpine Forest|mapid=1421|x=38.6|y=44.5|note=for Islen Waterseer, next guide|class=SHAMAN
goto|Sepulcher flight master|map=Silverpine Forest|mapid=1421|x=45.6|y=42.4|era=1|radius=30|class=SHAMAN
fly|Tarren Mill|class=SHAMAN
goto|Undercity flight master|map=Undercity|mapid=1458|x=63.1|y=48.3|era=1|radius=30|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
fly|Tarren Mill|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK,DRUID
accept|Dangerous!|qid=567|npc=Dangerous!|map=Hillsbrad Foothills|mapid=1424|x=62.5|y=19.7|why=Starts at an object: Dangerous!|note=The Dangerous! poster hangs by the inn; Apothecary Lydon stands inside it. Christoph Jeffcoat, the cook by the inn, wants turtle meat and sells the spices for it. Dangerous!, the poster by the inn
accept|Elixir of Agony|qid=509|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1|note=Apothecary Lydon, inside
accept|Soothing Turtle Bisque|qid=7321|npc=Christoph Jeffcoat|map=Hillsbrad Foothills|mapid=1424|x=62.2|y=19.2|note=Christoph Jeffcoat: Soothing Turtle Bisque, the Snapjaws of the river south of town
note|Buy Soothing Spices from Christoph Jeffcoat|map=Hillsbrad Foothills|mapid=1424|x=62.2|y=19.2|note=Soothing Spices, from Christoph Jeffcoat
accept|Battle of Hillsbrad|qid=527|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.3|y=20.1|note=You missed Darthalia's first errands, from the 23-25 Hillsbrad guide: they come first now. They are a few levels below you and quick, and they open the rest of the Battle of Hillsbrad in this guide.
accept|The Rescue|qid=498|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.1|y=20.6|note=Krusk wants his two scouts freed from Durnholde Keep. Krusk, inside
complete|Battle of Hillsbrad|qid=527|map=Hillsbrad Foothills|mapid=1424|x=36.4|y=39.8|era=1|note=West past the hills to the farms east of Hillsbrad town. Farmer Ray works the field by the northern farmhouse, Farmer Getz the one further south-east; Farmhands and Farmers are everywhere. Careful: Kirin Tor Guards (55) patrol Hillsbrad's fields and roads and attack the Horde: keep an eye out for them and stay out of their way. Kill 6 Hillsbrad Farmer; Kill 6 Hillsbrad Farmhand; Kill Farmer Ray; Kill Farmer Getz
turnin|Battle of Hillsbrad|qid=527|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3|note=Back east to Tarren Mill.
accept|Battle of Hillsbrad|qid=528|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
complete|Battle of Hillsbrad|qid=528|map=Hillsbrad Foothills|mapid=1424|x=35.4|y=42|era=1|note=Back to the fields: the Peasants work south of the farmhouses. Careful: A fleeing peasant that reaches the town hall can bring back adds; snares or roots keep them from escaping. Kill 15 Hillsbrad Peasant
turnin|Battle of Hillsbrad|qid=528|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
accept|Battle of Hillsbrad|qid=529|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
note|Collect Dull Iron Key from Jailor Eston: Dull Iron Key, from Jailor Eston|map=Hillsbrad Foothills|mapid=1424|x=75.3|y=41.7|era=1|note=South-east of Tarren Mill. Drull and Tog'thar are chained in the keep's courtyard buildings, and each lock needs its key: Jailor Eston carries the Dull Iron Key for Drull's, Jailor Marlgen the Burnished Gold Key for Tog'thar's, both in the keep. Kill them first, then open both locks.
note|Collect Burnished Gold Key from Jailor Marlgen: Burnished Gold Key, from Jailor Marlgen|map=Hillsbrad Foothills|mapid=1424|x=78|y=40.2|era=1
complete|The Rescue|qid=498|map=Hillsbrad Foothills|mapid=1424|x=79.8|y=39.6|era=1|note=Click Locked ball and chain: Tog'thar's ball and chain; Click Locked ball and chain: Drull's ball and chain
turnin|The Rescue|qid=498|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.4|y=20.8|note=Back to Tarren Mill. Krusk, inside
complete|Soothing Turtle Bisque|qid=7321|map=Hillsbrad Foothills|mapid=1424|x=67.8|y=28|era=1|note=South from Tarren Mill along the river: Snapjaws (29-31) sun themselves on its banks all the way down to the hills above Southshore. Some of them carry Turtle Meat. Collect 10 Turtle Meat from Snapjaw: Turtle Meat, from the Snapjaws
complete|Elixir of Agony|qid=509|map=Hillsbrad Foothills|mapid=1424|x=64.2|y=61.4|era=1|note=South of the river's bend, the Mudsnout gnolls (26-28) camp in the hills above Dun Garok; the blossoms grow among their tents. The Shamans heal and call their friends: pull them first. Collect 6 Mudsnout Blossoms from Mudsnout Blossom
goto|North of Southshore|map=Hillsbrad Foothills|mapid=1424|x=60|y=42|era=1|radius=30|note=From the blossoms, back north along the river and then west to Hillsbrad town, well north of Southshore (its guards are 55).
complete|Battle of Hillsbrad|qid=529|map=Hillsbrad Foothills|mapid=1424|x=32.1|y=44.4|era=1|note=West across the foothills to Hillsbrad town: the smithy stands in the middle of it. Blacksmith Verringtan and his apprentices work at the forge; the Shipment of Iron is stacked beside it. Citizen Wilkes walks the west side of the town; Farmer Kalaba works the field south-east of the town. Kill Blacksmith Verringtan; Kill 4 Hillsbrad Apprentice Blacksmith; Collect Shipment of Iron: Inside
complete|Dangerous!|qid=567|map=Hillsbrad Foothills|mapid=1424|x=30.6|y=40.5|era=1|note=Kill Citizen Wilkes: Citizen Wilkes, on the west side of the town; Kill Farmer Kalaba
turnin|Battle of Hillsbrad|qid=529|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3|note=Back east to Tarren Mill.
accept|Battle of Hillsbrad|qid=532|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
turnin|Elixir of Agony|qid=509|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1|note=Apothecary Lydon, inside
accept|Elixir of Agony|qid=513|npc=Apothecary Lydon|map=Hillsbrad Foothills|mapid=1424|x=61.4|y=19.1|note=for Master Apothecary Faranell, on the Undercity stop at the end of this guide
accept|Helcular's Revenge|qid=552|npc=Novice Thaivand|map=Hillsbrad Foothills|mapid=1424|x=63.7|y=19.6|note=Novice Thaivand, in the town: Helcular's Rod, from the yetis on the way to the town hall
accept|Souvenirs of Death|qid=546|npc=Deathguard Samsa|map=Hillsbrad Foothills|mapid=1424|x=62|y=19.8|note=Deathguard Samsa, beside Christoph Jeffcoat: Hillsbrad Human Skulls, from the townsfolk and miners this guide fights next
complete|Helcular's Revenge|qid=552|map=Hillsbrad Foothills|mapid=1424|x=44.5|y=29.4|era=1|note=West of Tarren Mill, the Cave and Ferocious Yetis (30-32) fill the Foothill Caverns in the hills; about one in sixteen carries the rod. Stay in these caverns: the Mountain and Giant Yetis (32-34) of the cave further north carry it too, but they hit hard and come in pairs. Collect Helcular's Rod from Cave Yeti
complete|Battle of Hillsbrad|qid=532|map=Hillsbrad Foothills|mapid=1424|x=32.1|y=42.4|era=1|note=On to Hillsbrad town, south-west of the yeti caves. The town hall is on the town's west side: Magistrate Burnside (30) and Clerk Horrace Whitesteed are inside with the Town Registry; the Proclamation is pinned up beside it. Councilmen walk the town. Every Hillsbrad human you kill from here on can drop a skull for Samsa: keep them. Kill 5 Hillsbrad Councilman; Click Hillsbrad Proclamation: Hillsbrad Proclamation, inside; Collect Hillsbrad Town Registry: Inside; Kill Magistrate Burnside: Inside
complete|Dangerous!|qid=567|map=Hillsbrad Foothills|mapid=1424|x=29.5|y=42.4|era=1|note=Kill Clerk Horrace Whitesteed: Inside
turnin|Battle of Hillsbrad|qid=532|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3|note=Back east to Tarren Mill.
accept|Battle of Hillsbrad|qid=539|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3
turnin|Helcular's Revenge|qid=552|npc=Novice Thaivand|map=Hillsbrad Foothills|mapid=1424|x=63.7|y=19.6
note|Thaivand's next errand, the flames, sends you among the Mountain and Giant Yetis (32-34) and to Helcular's grave inside Southshore: leave it.
accept|The Grave Knight|qid=96986|npc=Melisara|map=Hillsbrad Foothills|mapid=1424|x=62.5|y=20.6|note=For your City of Dalaran run, later in this guide: Melisara stands in Tarren Mill, a short walk east of Magus Wordeen Voidglare.
goto|City of Dalaran|map=Alterac Mountains|mapid=1416|x=12.8|y=62.2|radius=30|note=The City of Dalaran is a dungeon for a group of five, about levels 28 to 33, under the violet dome. Without the Dalaran Sewer Key, go in through the sewer pipe north-west of the crater: the arrow leads there. Inside: Atrexis the Grave Knight is Melisara's. Rexxie Copperclutch, in the sewer, gives Opportunistic Education and takes it back there.
complete|The Grave Knight|qid=96986|map=Alterac Mountains|mapid=1416|x=12.8|y=62.2|note=Atrexis the Grave Knight: The Grave Knight: Atrexis, inside
goto|Azurelode Mine|map=Hillsbrad Foothills|mapid=1424|x=27.6|y=59.6|era=1|radius=30|note=Head south-west past Hillsbrad town to the Azurelode Mine. The miners work inside the Azurelode Mine, below the hill: go in at its mouth on the west side, where the arrow leads first. Miners (26-27) work the tunnels; Foreman Bonds (30) and Miner Hackett (29) are deep inside. Keep killing Miners until Samsa's thirty skulls are in your bags: most Hillsbrad humans drop one.
complete|Battle of Hillsbrad|qid=539|map=Hillsbrad Foothills|mapid=1424|x=27|y=58|era=1|note=Kill 10 Hillsbrad Miner; Kill Foreman Bonds: Inside Azurelode Mine
complete|Dangerous!|qid=567|map=Hillsbrad Foothills|mapid=1424|x=31.8|y=52.7|era=1|note=Kill Miner Hackett
complete|Souvenirs of Death|qid=546|map=Hillsbrad Foothills|mapid=1424|x=30.9|y=56.3|era=1|note=Collect 30 Hillsbrad Human Skull from Hillsbrad Foreman: Hillsbrad Human Skull, from the Miners and every Hillsbrad human
complete|Soothing Turtle Bisque|qid=7321|map=Hillsbrad Foothills|mapid=1424|x=68|y=24|era=1|note=Still short of ten Turtle Meat? The Snapjaws line the river just east of Tarren Mill, a short way from town. Collect 10 Turtle Meat from Snapjaw
turnin|Soothing Turtle Bisque|qid=7321|npc=Christoph Jeffcoat|map=Hillsbrad Foothills|mapid=1424|x=62.2|y=19.2|note=North-east back to Tarren Mill, passing well north of Southshore (its guards are 55).
turnin|Battle of Hillsbrad|qid=539|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.3|y=20.1|note=High Executor Darthalia: her next Battle of Hillsbrad, and Deathguard Humbert's sword, are elite group quests at Dun Garok: take them only with a group
turnin|Dangerous!|qid=567|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.3|y=20.1
turnin|Souvenirs of Death|qid=546|npc=Deathguard Samsa|map=Hillsbrad Foothills|mapid=1424|x=62|y=19.8
accept|Infiltration|qid=533|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.1|y=20.6|note=Krusk, inside: Infiltration, worked on the 38-39 visit (its Syndicate are 32-35)
note|Keep Infiltration in your log: its Syndicate (32-35) are over you now, and the 38-39 guide (Alterac and Arathi) works it on its first Tarren Mill loop.
goto|Snapjaws|map=Hillsbrad Foothills|mapid=1424|x=68|y=24|era=1|radius=30|note=Magus Wordeen Voidglare's quests in the inn and Alliance Relations in Orgrimmar, the next guide's first stop, are offered from level 30. Still short of 30 after these hand-ins? The Snapjaws (29-31) line the river just east and south of Tarren Mill: kill them until level 30, then walk back into town. Or, with a group, run the Excavation Site dungeon (in the Wetlands) instead.
level|30|note=grind on Snapjaw
accept|Prison Break In|qid=544|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.8|note=Magus Wordeen Voidglare and Keeper Bel'varil are inside the inn, Tallow just outside it. Their quests are offered from level 30; below it, the 38-39 guide's first Tarren Mill stop takes them. Magus Wordeen Voidglare, inside: Prison Break In, for the 38-39 visit (the Dalaran crater's traitors are 33-35)
accept|Key to the City|qid=93680|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.8|note=Magus Wordeen Voidglare: Key to the City, with Prison Break In on the 38-39 visit
accept|Stone Tokens|qid=556|npc=Keeper Bel'varil|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.9|note=Keeper Bel'varil, inside: Stone Tokens, with the crater on the 38-39 visit
accept|The Hammer May Fall|qid=676|npc=Tallow|map=Hillsbrad Foothills|mapid=1424|x=61.8|y=19.6|note=Tallow, outside the inn: the Boulderfist ogres (32-34) on the 38-39 Arathi visit
note|Keep these in your log: their camps are two to four levels over you now, and the 38-39 guide works them on its first Tarren Mill loop and in Hammerfall.
turnin|The Grave Knight|qid=96986|npc=Melisara|map=Hillsbrad Foothills|mapid=1424|x=62.5|y=20.6|note=The Grave Knight from your City of Dalaran run: Melisara, a short walk east of Magus Wordeen Voidglare.
accept|Battle of Hillsbrad|qid=541|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.1|y=20.3|note=Darthalia's last battle is at Dun Garok, the dwarven keep south-east of Southshore: every dwarf there is elite (28-32), Captain Ironhill too. Great XP if you have a group for it.
accept|Humbert's Sword|qid=547|npc=Deathguard Humbert|map=Hillsbrad Foothills|mapid=1424|x=62.6|y=20.3|note=Deathguard Humbert's sword drops from the same Dun Garok dwarves (about one in twelve).
complete|Battle of Hillsbrad|qid=541|map=Hillsbrad Foothills|mapid=1424|x=71.2|y=79|era=1|note=Clear Dun Garok from the gate in; the dwarves run for help at 30% health. Kill 10 Dun Garok Mountaineer; Kill 8 Dun Garok Rifleman; Kill 4 Dun Garok Priest; Kill Captain Ironhill
complete|Humbert's Sword|qid=547|map=Hillsbrad Foothills|mapid=1424|x=71.2|y=79|era=1|note=Collect Humbert's Sword from Dun Garok Priest
turnin|Battle of Hillsbrad|qid=541|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.4|y=20.5
accept|Battle of Hillsbrad|qid=550|npc=High Executor Darthalia|map=Hillsbrad Foothills|mapid=1424|x=62.4|y=20.5|note=for Varimathras in the Undercity, at the end of this guide
turnin|Humbert's Sword|qid=547|npc=Deathguard Humbert|map=Hillsbrad Foothills|mapid=1424|x=62.6|y=20.3
goto|Tarren Mill flight master|map=Hillsbrad Foothills|mapid=1424|x=60.1|y=18.6|era=1|radius=30
fly|Undercity
turnin|Elixir of Agony|qid=513|npc=Master Apothecary Faranell|map=Undercity|mapid=1458|x=48.7|y=69.3|note=Master Apothecary Faranell stands in the Apothecarium, in the Royal Quarter.
note|Faranell's next Elixir of Agony needs a Lesser Troll's Blood Elixir (Alchemy) and the Hillsbrad coast: leave it.
turnin|Battle of Hillsbrad|qid=550|npc=Varimathras|map=Undercity|mapid=1458|x=55.9|y=91.5|note=Varimathras stands beside Sylvanas in the Royal Quarter. Varimathras: Darthalia's commendation
accept|Thundering Hearts|qid=97985|npc=Calder Gray|map=Undercity|mapid=1458|x=49.4|y=70.7|note=Calder Gray stands in the Apothecarium. His Thundering Hearts is for Stormheart, a level 30 elite who walks the canyon east of Freewind Post, on the next guide's way to the Shimmering Flats. Calder Gray: back to him on the next Undercity stop, at about 38
train|Train at your class trainer|map=Undercity|mapid=1458|x=47.5|y=19.3|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK|note=Train while you are in the Undercity: the trainers stand in the War Quarter, the Rogues' Quarter and the Magic Quarter (Paladins: Garen Largo).
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_30_40_02_THOUSAND_NEEDLES|title=Thousand Needles & Desolace|bracket=30-40|faction=Horde|levels=30-34|zone=Thousand Needles|confidence=external|source=polestar|next=HP_HORDE_30_40_03_STRANGLETHORN_VALE
goto|Zeppelin to Orgrimmar|map=Tirisfal Glades|mapid=1420|x=60.7|y=58.8|era=1|radius=30
accept|Alliance Relations|qid=1431|npc=Craven Drok|map=Orgrimmar|mapid=1454|x=46.2|y=50.4|era=1|note=The zeppelin lands at the tower outside Orgrimmar's main gate. Craven Drok walks the Drag: if he isn't at the arrow, look along its streets to the south-west. Keldran stands in the Valley of Spirits on the west side of the city. Craven Drok: offered from level 30
turnin|Alliance Relations|qid=1431|npc=Keldran|map=Orgrimmar|mapid=1454|x=22.5|y=54
accept|Alliance Relations|qid=1432|npc=Keldran|map=Orgrimmar|mapid=1454|x=22.5|y=54|note=for Takata Steelblade in Desolace, later in this guide
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=38|y=36.5|class=HUNTER,SHAMAN|note=Train while you are in the city.
accept|Call of Air|qid=1531|npc=Searn Firewarder|map=Orgrimmar|mapid=1454|x=37.9|y=37.6|note=Searn Firewarder stands in the Valley of Wisdom. Searn Firewarder: for Prate Cloudseer by Freewind Post, later in this guide|class=SHAMAN
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|note=Korran's The Swarm Grows needed level 29 on the last guide's Crossroads stop: take it now, on a short flight to the Crossroads and back.
fly|Crossroads
accept|The Swarm Grows|qid=1145|npc=Korran|map=Barrens|mapid=1413|x=51|y=29.6|note=Korran stands beside the Crossroads flight master. Korran: for Belgrom Rockmaul in Orgrimmar
goto|Crossroads flight master|map=Barrens|mapid=1413|x=51.5|y=30.4|era=1|radius=30
fly|Orgrimmar
turnin|The Swarm Grows|qid=1145|npc=Belgrom Rockmaul|map=Orgrimmar|mapid=1454|x=75.1|y=34.1|note=Belgrom Rockmaul stands in the Valley of Honor.
accept|The Swarm Grows|qid=1146|npc=Belgrom Rockmaul|map=Orgrimmar|mapid=1454|x=75.2|y=34.1|note=for Moktar Krin in the Shimmering Flats, later in this guide
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30
fly|Thunder Bluff|class=DRUID|note=Fly from Orgrimmar to Thunder Bluff and train with Turak Runetotem on Elder Rise; fly on to Freewind Post from there.
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|class=DRUID
fly|Ratchet|class=SHAMAN|note=Fly from Orgrimmar to Ratchet. Islen Waterseer camps on the coast a short walk south of the town; fly on to Freewind Post from Ratchet.
turnin|Call of Water|qid=96|npc=Islen Waterseer|map=Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer: Healing Stream Totem and your Water Totem|class=SHAMAN
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|class=DRUID
fly|Freewind Post|class=DRUID
goto|Ratchet flight master|map=Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30|class=SHAMAN
fly|Freewind Post|class=SHAMAN
fly|Freewind Post|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,MAGE,WARLOCK
turnin|Call of Air|qid=1531|npc=Prate Cloudseer|map=Thousand Needles|mapid=1441|x=53.5|y=42.7|note=Prate Cloudseer hides in a small cave in the canyon wall north-east of the post, on the way east. Prate Cloudseer: your Air Totem|class=SHAMAN
note|Prate Cloudseer also starts Elemental Aid (Razorfen Kraul), the 33-40 chain to The Tempest's Weapons: forever/class/shaman/call-of-air-horde.|class=SHAMAN
accept|Test of Faith|qid=1149|npc=Dorn Plainstalker|map=Thousand Needles|mapid=1441|x=53.9|y=41.6|note=You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it. Dorn Plainstalker waits on the mesa just north-east of Freewind Post, across the rope bridges. For the Test of Faith, walk off the end of the planks beside him: you land safely.
complete|Test of Faith|qid=1149
turnin|Test of Faith|qid=1149|npc=Dorn Plainstalker|map=Thousand Needles|mapid=1441|x=53.9|y=41.6
accept|Test of Endurance|qid=1150|npc=Dorn Plainstalker|map=Thousand Needles|mapid=1441|x=53.9|y=41.6|note=Dorn Plainstalker waits on the mesa just north-east of Freewind Post, across the rope bridges. Dorn Plainstalker: Grenka Bloodscreech, in the harpy den west of the post
accept|Stop the Screeching|qid=98070|npc=Jandia|map=Thousand Needles|mapid=1441|x=46.1|y=51.6|note=Jandia, the trade supplies vendor, stands inside Freewind Post's inn. The previous guide works her harpies; this is for a character who arrives without them. Jandia: the Screeching harpies of Roguefeather Den
accept|Stolen Freewind Supplies|qid=98069|npc=Jandia|map=Thousand Needles|mapid=1441|x=46.1|y=51.6|note=Jandia: her stolen supplies lie in the same harpy den
complete|Stop the Screeching|qid=98070|map=Thousand Needles|mapid=1441|x=28.5|y=50.2|era=1|note=West of Freewind Post, below Darkcloud Pinnacle, the harpies of Roguefeather Den (28-30). Grenka Bloodscreech (31) walks among them: thin out the harpies around her before you pull her, for Dorn Plainstalker's claw. Jandia's harpies and Stolen Freewind Supplies (on the ground along the foot of the cliff and in the cave up on top) are here for a character who didn't do them in the Ashenvale & Thousand Needles guide. Kill 5 Screeching Roguefeather; Kill 5 Screeching Windcaller; Kill 5 Screeching Harpy
complete|Stolen Freewind Supplies|qid=98069|map=Thousand Needles|mapid=1441|x=27|y=51.9|era=1|note=Collect 8 Stolen Freewind Supplies: Stolen Freewind Supplies, on the ground around the den
complete|Test of Endurance|qid=1150|map=Thousand Needles|mapid=1441|x=26.8|y=55.4|era=1|note=Collect Grenka's Claw from Grenka Bloodscreech: Grenka's Claw, from Grenka Bloodscreech
turnin|Stop the Screeching|qid=98070|npc=Jandia|map=Thousand Needles|mapid=1441|x=46.1|y=51.6|note=Back east to Freewind Post. Jandia, inside the inn
turnin|Stolen Freewind Supplies|qid=98069|npc=Jandia|map=Thousand Needles|mapid=1441|x=46.1|y=51.6|note=Jandia, inside the inn
turnin|Test of Endurance|qid=1150|npc=Dorn Plainstalker|map=Thousand Needles|mapid=1441|x=53.9|y=41.6|note=Back across to Dorn Plainstalker's mesa north-east of the post, then take the lift down to the canyon floor. Dorn Plainstalker's next test, Rok'Alim the Pounder, is an elite: leave it.
complete|Thundering Hearts|qid=97985|map=Thousand Needles|mapid=1441|x=60.5|y=57.8|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Stormheart is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back. Stormheart walks the canyon road east of Freewind Post's lift, on the way to the salt flats: kill him for his heart. Collect Stormheart's Still-beating Heart from Stormheart: Stormheart's Still-beating Heart, from Stormheart
turnin|The Swarm Grows|qid=1146|npc=Moktar Krin|map=Thousand Needles|mapid=1441|x=67.5|y=64|note=Take the lift down and follow the canyon east. Moktar Krin camps on the north-western edge of the salt flats.
accept|The Swarm Grows|qid=1147|npc=Moktar Krin|map=Thousand Needles|mapid=1441|x=67.5|y=64
accept|The Swarm Grows|qid=1147|npc=Moktar Krin|map=Thousand Needles|mapid=1441|x=67.5|y=64|note=The Swarm Grows' second part is already handed in: take the third part from Moktar Krin, on the north-western edge of the salt flats.
accept|Rocket Car Parts|qid=1110|npc=Kravel Koalbeard|map=Thousand Needles|mapid=1441|x=77.7|y=77.2|note=The goblins and gnomes of the Mirage Raceway are neutral and give quests to both factions.
accept|Hemet Nesingwary|qid=5762|npc=Kravel Koalbeard|map=Thousand Needles|mapid=1441|x=77.7|y=77.2|note=Kravel Koalbeard's crate for Hemet Nesingwary in Stranglethorn, later on the route
accept|Salt Flat Venom|qid=1104|npc=Fizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.2
accept|Hardened Shells|qid=1105|npc=Wizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.1
accept|Load Lightening|qid=1176|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
accept|A Bump in the Road|qid=1175|npc=Trackmaster Zherin|map=Thousand Needles|mapid=1441|x=81.5|y=77.9
complete|A Bump in the Road|qid=1175|map=Thousand Needles|mapid=1441|x=75.7|y=57.3|era=1|note=North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell. Careful: Scavengers and Vultures use Execute when your health is low. The Sparkleshell Snappers (34-35) crowd round a half-buried ship in the north-east and are over you here: the Tortoises of the western flats drop the shells just as often, so stay with them. Take the venom from the Reavers (31-32) of the north half and leave the Scorpid Terrors (33-34) further south. Kill 10 Saltstone Basilisk
complete|Hardened Shells|qid=1105|map=Thousand Needles|mapid=1441|x=74.7|y=56.4|era=1|note=Collect 9 Hardened Tortoise Shell from Sparkleshell Tortoise: Hardened Tortoise Shell, from the Sparkleshell Tortoises of the western flats
complete|Load Lightening|qid=1176|map=Thousand Needles|mapid=1441|x=87.9|y=65.4|era=1|note=Collect 10 Hollow Vulture Bone from Salt Flats Vulture
complete|Rocket Car Parts|qid=1110|map=Thousand Needles|mapid=1441|x=74.7|y=56.4|era=1|note=Collect 30 Rocket Car Parts from Rocket Car Rubble: Rocket Car Rubble, all over the northern flats: pick it on the western flats, away from the Snappers
complete|Salt Flat Venom|qid=1104|map=Thousand Needles|mapid=1441|x=74.7|y=56.4|era=1|note=Collect 6 Salty Scorpid Venom from Scorpid Reaver: Salt Flat Venom, from the Scorpid Reavers of the north half
turnin|Rocket Car Parts|qid=1110|npc=Kravel Koalbeard|map=Thousand Needles|mapid=1441|x=77.7|y=77.2|note=South-west back to the raceway.
accept|Wharfmaster Dizzywig|qid=1111|npc=Kravel Koalbeard|map=Thousand Needles|mapid=1441|x=77.7|y=77.2|note=Kravel Koalbeard: his parts order goes to Wharfmaster Dizzywig in Ratchet, later on the route
turnin|Salt Flat Venom|qid=1104|npc=Fizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.2
turnin|Hardened Shells|qid=1105|npc=Wizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.1
accept|Martek the Exiled|qid=1106|npc=Fizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.2|note=Fizzle Brassbolts: his letter goes to Martek in the Badlands, at 39
turnin|Load Lightening|qid=1176|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
accept|Goblin Sponsorship|qid=1178|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9|note=Pozzik: for Gazlowe in Ratchet, later on the route
goto|Scorpid Reavers|map=Thousand Needles|mapid=1441|x=75|y=60|era=1|radius=30|note=The flats' south and the silithid dig are 32-35, Desolace's quests 32-38. Still below 32 after the raceway's hand-ins? Back north on the flats, the Scorpid Reavers (31-32) roam among the basilisks and tortoises: kill them until level 32; leave the Sparkleshell Snappers (34-35) and the Scorpid Terrors (33-34) alone. Or, with a group, run the Razorfen Kraul dungeon instead.
level|32|note=grind on Scorpid Reaver
complete|A Bump in the Road|qid=1175|map=Thousand Needles|mapid=1441|x=78.4|y=87.9|era=1|note=South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats. Careful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together. Kill 10 Saltstone Crystalhide; Kill 6 Saltstone Gazer
complete|The Swarm Grows|qid=1147|map=Thousand Needles|mapid=1441|x=69.8|y=83.3|era=1|note=West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a Cracked Silithid Carapace: open it. Careful: Hive Drones call for help when they fall to 20% health, and the Silithid Ravager (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth. Kill 5 Silithid Searcher; Kill 5 Silithid Hive Drone; Kill 5 Silithid Invader
note|Collect Cracked Silithid Carapace from Silithid Searcher|map=Thousand Needles|mapid=1441|x=64.5|y=85.8|era=1
accept|Parts of the Swarm|qid=1148
complete|Parts of the Swarm|qid=1148|map=Thousand Needles|mapid=1441|x=64.5|y=85.8|era=1|note=Keep killing silithid at the dig site for the heart, the talons and the carapaces. Collect Silithid Heart from Silithid Hive Drone; Collect 5 Silithid Talon from Silithid Hive Drone; Collect 3 Intact Silithid Carapace from Silithid Hive Drone
turnin|The Swarm Grows|qid=1147|npc=Moktar Krin|map=Thousand Needles|mapid=1441|x=67.5|y=64|note=North from the dig to Moktar Krin's camp on the western edge of the flats.
turnin|A Bump in the Road|qid=1175|npc=Trackmaster Zherin|map=Thousand Needles|mapid=1441|x=81.5|y=77.9|note=East to the raceway, on the way south to Gadgetzan.
goto|Gadgetzan|map=Tanaris|mapid=1446|x=51.6|y=26|era=1|radius=30|note=South from the raceway over the Tanaris border to Gadgetzan, the walled goblin town: learn its flight path and fly back to Freewind Post from there, which is quicker than the walk west across the flats, and the next guides fly straight to Gadgetzan.
note|Get the flight path at Gadgetzan|npc=Bulkrek Ragefist|map=Tanaris|mapid=1446|x=51.6|y=25.4
fly|Freewind Post
accept|Family Tree|qid=5361|npc=Cliffwatcher Longhorn|map=Thousand Needles|mapid=1441|x=45.5|y=50.7|note=Cliffwatcher Longhorn stands in the middle of the post, on the way to the flight master. Cliffwatcher Longhorn: for Nataka Longhorn in Desolace, next
note|Sell and repair|map=Thousand Needles|mapid=1441|x=44.9|y=50.5
goto|Freewind Post flight master|map=Thousand Needles|mapid=1441|x=45|y=49.1|era=1|radius=30
fly|Sun Rock Retreat
goto|Scrabblescrew's Camp|map=Desolace|mapid=1443|x=60.9|y=61.9|era=1|radius=30
accept|Kodo Roundup|qid=5561|npc=Smeed Scrabblescrew|map=Desolace|mapid=1443|x=60.8|y=61.8|note=Head south out of Stonetalon into Desolace and follow the road south to Smeed Scrabblescrew's camp.
accept|Khan Dez'hepah|qid=1365|npc=Felgur Twocuts|map=Desolace|mapid=1443|x=56.2|y=59.5|note=Felgur Twocuts stands in the post, Nataka Longhorn up on its rise; Takata Steelblade and Maurin Bonesplitter wait on the rise west of it, above the Kodo Graveyard.
turnin|Family Tree|qid=5361|npc=Nataka Longhorn|map=Desolace|mapid=1443|x=55.3|y=55.7|note=Nataka Longhorn, up on the rise
turnin|Alliance Relations|qid=1432|npc=Takata Steelblade|map=Desolace|mapid=1443|x=52.5|y=54.3
accept|Alliance Relations|qid=1433|npc=Takata Steelblade|map=Desolace|mapid=1443|x=52.5|y=54.3
accept|Befouled by Satyr|qid=1434|npc=Takata Steelblade|map=Desolace|mapid=1443|x=52.5|y=54.3
turnin|Alliance Relations|qid=1433|npc=Maurin Bonesplitter|map=Desolace|mapid=1443|x=52.1|y=53.4
accept|The Burning of Spirits|qid=1435|npc=Maurin Bonesplitter|map=Desolace|mapid=1443|x=52.1|y=53.4
accept|Sceptre of Light|qid=5741|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1|note=From the rise, north-west across the plain to the ruined tower of Ethel Rethor: Azore Aldamort waits inside. His errand is in Thunder Axe Fortress, the next stop; he takes it back on the walk up the coast later in this guide.
complete|The Burning of Spirits|qid=1435|map=Desolace|mapid=1443|x=55|y=26.5|era=1|note=Thunder Axe Fortress is to the east. The Burning Gem fills one Infused Burning Gem from a Burning Blade cultist brought low before it dies. The Burning Blade Seer stands on the fortress's top floor with the Sceptre. The cultists also drop a Flayed Demon Skin now and then (1-5%), which starts a quest. The red Hand of Iruxos Crystal waits: its Demon Spirit is 37, and the second Desolace visit comes back for it. Use Burning Gem; Collect 15 Infused Burning Gem from Burning Blade Adept
complete|Sceptre of Light|qid=5741|map=Desolace|mapid=1443|x=55.2|y=30.1|era=1|note=Collect Sceptre of Light from Burning Blade Seer: On the top floor
accept|The Corrupter|qid=1480
complete|Befouled by Satyr|qid=1434|map=Desolace|mapid=1443|x=70.9|y=16.6|era=1|note=East from the fortress along the northern hills to the satyrs' ruins of Sargeron. The Shadowstalkers walk unseen. Careful: Hatefury Rogues use Hide when they spawn, so they are stealthed until you find them. Kill 7 Hatefury Rogue; Kill 7 Hatefury Felsworn; Kill 7 Hatefury Betrayer; Kill 7 Hatefury Hellcaller
complete|Khan Dez'hepah|qid=1365|map=Desolace|mapid=1443|x=73.2|y=41.8|era=1|note=South to Kolkar Village. Khan Dez'hepah (35) walks among the tents on the east side with a Battle Lord or two (32-33): clear around him, then pull him alone at full health. Careful: Khan Dez'hepah is level 35, about two levels over you here, and Kolkar Battle Lords call nearby allies within 30 yd once they fall to 20% health. Collect Khan Dez'hepah's Head from Khan Dez'hepah
turnin|Befouled by Satyr|qid=1434|npc=Takata Steelblade|map=Desolace|mapid=1443|x=52.5|y=54.3|note=South-west down the road to the post: Takata Steelblade and Maurin Bonesplitter on the rise west of it, Felgur Twocuts and Gurda Wildmane side by side in the post.
turnin|The Burning of Spirits|qid=1435|npc=Maurin Bonesplitter|map=Desolace|mapid=1443|x=52.1|y=53.4
turnin|The Corrupter|qid=1480|npc=Maurin Bonesplitter|map=Desolace|mapid=1443|x=52.1|y=53.4
accept|Alliance Relations|qid=1436|npc=Takata Steelblade|map=Desolace|mapid=1443|x=52.5|y=54.3|note=Takata Steelblade: for Keldran in Orgrimmar, next guide
note|Takata Steelblade's next errand sends you after a demon lord with an elite guard, and Maurin Bonesplitter's next Corrupter errand back to Sargeron: leave them.
turnin|Khan Dez'hepah|qid=1365|npc=Felgur Twocuts|map=Desolace|mapid=1443|x=56.2|y=59.5
accept|Centaur Bounty|qid=1366|npc=Felgur Twocuts|map=Desolace|mapid=1443|x=56.2|y=59.5|note=Felgur Twocuts: the Magram centaurs south-east of the post, after Smeed Scrabblescrew's kodos
accept|Carved Centaur Totems|qid=93225|npc=Gurda Wildmane|map=Desolace|mapid=1443|x=56.2|y=59.6|note=Gurda Wildmane: her totems drop from the same Magram centaurs
note|Use Kodo Kombobulator: on an Aged, Dying or Ancient Kodo in the graveyard; don't kill it|map=Desolace|mapid=1443|x=51|y=58.5|era=1|note=Use Smeed Scrabblescrew's Kodo Kombobulator on an Aged, Dying or Ancient Kodo in the graveyard and walk the tamed kodo back to Smeed Scrabblescrew. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a Kodo Apparition (37-38) that hits hard.
complete|Kodo Roundup|qid=5561|map=Desolace|mapid=1443|x=60.6|y=61.6|era=1|note=Talk to Aged Kodo: the tamed kodo, at Smeed Scrabblescrew's camp: talk to it, five times
turnin|Kodo Roundup|qid=5561|npc=Smeed Scrabblescrew|map=Desolace|mapid=1443|x=60.8|y=61.8
complete|Centaur Bounty|qid=1366|map=Desolace|mapid=1443|x=66|y=71|era=1|note=South-east of Smeed's camp, the Magram centaurs camp in the hills. The Scouts and Outrunners (32-33) and the Wranglers (33-34) hold the camp's north-western edge; any centaur can drop an ear for Felgur Twocuts and a Carved Centaur Totem for Gurda. Careful on the way: Scorpashi Venomlashes (38-39) and Dread Rippers (39-40) roam the ground just west of the camp's edge: give them room. Careful: the Stormers and Pack Runners (34-35), Marauders and Maulers (35-36) and the Bonepaws (37-38) hold the middle and south of the camp: stay on its north-western edge and pull one at a time. Collect 15 Centaur Ear from Magram Windchaser: Centaur Ear, from the Magram Scouts, Outrunners and Wranglers
complete|Carved Centaur Totems|qid=93225|map=Desolace|mapid=1443|x=66|y=71|era=1|note=Collect 5 Carved Centaur Totem from Magram Windchaser: Carved Centaur Totem, from the same centaurs
turnin|Centaur Bounty|qid=1366|npc=Felgur Twocuts|map=Desolace|mapid=1443|x=56.2|y=59.5|note=Back north-west to the post, on your way west.
turnin|Carved Centaur Totems|qid=93225|npc=Gurda Wildmane|map=Desolace|mapid=1443|x=56.2|y=59.6
home|Shadowprey Village|npc=Innkeeper Sikewa|map=Desolace|mapid=1443|x=24|y=68.2|note=Head west to the troll village on the coast, keeping clear of the Gelkis Village on the way.
accept|Hunting in Stranglethorn|qid=5763|npc=Roon Wildmane|map=Desolace|mapid=1443|x=25|y=72.3|note=Roon Wildmane: for Hemet Nesingwary in Stranglethorn, next guide
accept|Clam Bait|qid=6142|npc=Mai'Lahii|map=Desolace|mapid=1443|x=22.6|y=71.9
note|Get the flight path at Shadowprey Village|npc=Thalon|map=Desolace|mapid=1443|x=21.5|y=74.2
accept|Other Fish to Fry|qid=6143|npc=Drulzegar Skraghook|map=Desolace|mapid=1443|x=23.2|y=72.9|note=Drulzegar Skraghook stands at the village's south end, near Mai'Lahii. At your level his Other Fish to Fry fits the walk north along the coast: the southern half of Sar'theris Strand, from level 34.
turnin|Sceptre of Light|qid=5741|npc=Azore Aldamort|map=Desolace|mapid=1443|x=38.8|y=27.1|note=North along the coast, then inland to Azore Aldamort's tower. The coast's clams and naga come next, on one walk north to Ranazjar Isle.
note|Azore Aldamort's next errand, the Book of the Ancients, needs Lord Kragaru (38) out on Ranazjar Isle: leave it, he is over your level.
accept|Claim Rackmore's Treasure!|qid=6161|npc=Rackmore's Log|map=Desolace|mapid=1443|x=36.1|y=30.3|why=Starts at an object: Rackmore's Log|note=Rackmore's Log lies on the ground just south-west of Azore Aldamort's tower, on the way down to the shore, and its two keys drop only while its quest is in the log.
complete|Clam Bait|qid=6142|map=Desolace|mapid=1443|x=30.6|y=31.9|era=1|note=West to the shore. Giant Softshell Clams lie in the shallows and the Enraged Reef Crawlers walk the beach: each clam you open on the sea floor, and some crawlers, give a Soft-shelled Clam. Open each one in your bags for its meat. The Drysnap Crawlers and Pincers on the same beach carry Rackmore's Silver Key, about one in seven. Click Giant Softshell Clam: Giant Softshell Clams, on the sea floor; Use Soft-shelled Clam: Soft-shelled Clam: open it in your bags; Collect 10 Soft-shelled Clam Meat from Enraged Reef Crawler: Underwater
complete|Claim Rackmore's Treasure!|qid=6161|map=Desolace|mapid=1443|x=33.4|y=30.1|era=1|note=Collect Rackmore's Silver Key from Drysnap Crawler: Rackmore's Silver Key, from the Drysnap crabs
complete|Claim Rackmore's Treasure!|qid=6161|map=Desolace|mapid=1443|x=28.4|y=7.9|era=1|note=Keep north to Sar'theris Strand for Rackmore's Golden Key: any Slitherblade can drop it. Careful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second Desolace visit, at about 37. Collect Rackmore's Golden Key from Accursed Slitherblade: Rackmore's Golden Key, from the Slitherblade naga
complete|Other Fish to Fry|qid=6143|map=Desolace|mapid=1443|x=32.2|y=21.5|era=1|note=Stay in the southern half of the strand, where Rackmore's key drops: eight Myrmidons (34-35) walk there among the Naga, Sorceresses and Warriors (32-34). Careful: the northern half belongs to the Sea Witches (35-36, casters) and, at its tip, the Tidehunters (36-37): keep south of the middle of the beach. Kill 7 Slitherblade Myrmidon: Slitherblade Myrmidon, in the strand's southern half; Kill 7 Slitherblade Naga; Kill 5 Slitherblade Sorceress
turnin|Claim Rackmore's Treasure!|qid=6161|npc=Rackmore's Chest|map=Desolace|mapid=1443|x=30|y=8.7|era=1|note=Swim out to Ranazjar Isle off the far northern tip: Rackmore's Chest stands on the shore beside the Serpent Statue. Open it with both keys; leave the statue alone.
turnin|Clam Bait|qid=6142|npc=Mai'Lahii|map=Desolace|mapid=1443|x=22.6|y=71.9|note=Hearth to Shadowprey (you bound it on the way in), or walk back south along the coast.
note|Taiga's Hand of Iruxos, Drulzegar Skraghook's Other Fish to Fry (unless you did it on the strand) and Desolace's other 37-40 quests wait for the second visit, at about 37: the next guides fly to Orgrimmar and take the zeppelin to Stranglethorn Vale.
turnin|Other Fish to Fry|qid=6143|npc=Drulzegar Skraghook|map=Desolace|mapid=1443|x=23.2|y=72.9|note=Drulzegar Skraghook, near Mai'Lahii
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_30_40_03_STRANGLETHORN_VALE|title=Stranglethorn Vale|bracket=30-40|faction=Horde|levels=34-36|zone=Stranglethorn Vale|confidence=external|source=polestar|next=HP_HORDE_30_40_04_DUSTWALLOW_MARSH
fly|Orgrimmar|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
fly|Thunder Bluff|class=DRUID|note=Fly from Shadowprey Village to Thunder Bluff and train with Turak Runetotem on Elder Rise; fly on to Orgrimmar from there.
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=29.9|class=DRUID
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|class=DRUID
fly|Orgrimmar|class=DRUID
turnin|Alliance Relations|qid=1436|npc=Keldran|map=Orgrimmar|mapid=1454|x=22.2|y=53.3|note=Keldran stands in the Valley of Spirits on the west side of the city.
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=38|y=36.5|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Train while you are in the city.
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|note=Booty Bay first: the goblins' boat sails there from Ratchet, and every Booty Bay quest is for the north of the vale, which you then walk up into.
fly|Ratchet
turnin|Goblin Sponsorship|qid=1178|npc=Gazlowe|map=Barrens|mapid=1413|x=62.6|y=36.3|note=Gazlowe waits upstairs in the house by the flight master; Wharfmaster Dizzywig stands on the docks, beside the boat. Gazlowe, upstairs
accept|Goblin Sponsorship|qid=1180|npc=Gazlowe|map=Barrens|mapid=1413|x=62.6|y=36.3|note=Gazlowe: for Wharfmaster Lozgil in Booty Bay, where the boat goes
turnin|Wharfmaster Dizzywig|qid=1111|npc=Wharfmaster Dizzywig|map=Barrens|mapid=1413|x=63.3|y=38.4|note=Wharfmaster Dizzywig, on the docks
note|Dizzywig's parts go back to Kravel in the Shimmering Flats, off the route: leave them.
goto|Boat to Booty Bay|map=Barrens|mapid=1413|x=63.4|y=38.5|era=1|radius=30
turnin|Goblin Sponsorship|qid=1180|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5|note=Wharfmaster Lozgil stands on the pier where the boat docks. Drizzlik's shop is in the building east of the inn; Crank Fizzlebub is on the inn's bottom floor, Baron Revilgaz, Kebok and Krazek upstairs, Gringer the flight master on the upper deck. Wharfmaster Lozgil, on the pier
accept|Goblin Sponsorship|qid=1181|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5
accept|Supply and Demand|qid=575|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Drizzlik, inside
note|Sell and repair|map=Stranglethorn Vale|mapid=1434|x=28.1|y=77.5
accept|Singing Blue Shards|qid=605|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Crank Fizzlebub, inside, on the bottom floor
turnin|Goblin Sponsorship|qid=1181|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz, upstairs
accept|Hostile Takeover|qid=213|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, upstairs
accept|Bloodscalp Ears|qid=189|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2
accept|Investigate the Camp|qid=201|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, upstairs
note|Get the flight path at Booty Bay|npc=Gringer|map=Stranglethorn Vale|mapid=1434|x=26.8|y=77.1
accept|The Defense of Grom'gol|qid=568|npc=Commander Aggro'gosh|map=Stranglethorn Vale|mapid=1434|x=32.1|y=28.8|note=Leave Booty Bay through the tunnel and follow the road north to Grom'gol, the orc camp on the west side of the vale. Stay on the road: the jungle beside it is above your level.
accept|Trollbane|qid=638|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8|note=Nimboya: for Arathi, later on the route
accept|Hunt for Yenniku|qid=581|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8
accept|The Vile Reef|qid=629|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
accept|Bloody Bone Necklaces|qid=596|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
note|Get the flight path at Grom'gol|npc=Thysta|map=Stranglethorn Vale|mapid=1434|x=32.5|y=29.3
accept|Welcome to the Jungle|qid=583|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=Follow the road north out of Grom'gol; Nesingwary's hunting camp sits on the hill north-east of the river. Krazek wants it investigated: walk among its tents. From here on, keep every page of The Green Hills of Stranglethorn you loot: Barnil Stonepot takes them on your next Stranglethorn visit.
turnin|Welcome to the Jungle|qid=583|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
turnin|Hemet Nesingwary|qid=5762|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
turnin|Hunting in Stranglethorn|qid=5763|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|Raptor Mastery|qid=194|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|Tiger Mastery|qid=185|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Panther Mastery|qid=190|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
complete|Investigate the Camp|qid=201|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.6|era=1|note=Locate the hunters' camp
complete|Supply and Demand|qid=575|map=Stranglethorn Vale|mapid=1434|x=34.6|y=10.5|era=1|note=River Crocolisks lie along the river below the camp. Young Stranglethorn Tigers prowl west of the camp, Young Panthers east of it. Head west past the camp. Stranglethorn Raptors (33-34) hunt the clearings, and the Bloodscalp trolls hold the ruins on the coast: every Bloodscalp can drop a tusk. A Pendant of Myzrael is a very rare drop from them: if one drops, read it. Careful: The troll camps have many patrolling mobs, so other trolls often join a fight. Collect 2 Large River Crocolisk Skin from River Crocolisk
complete|Tiger Mastery|qid=185|map=Stranglethorn Vale|mapid=1434|x=34.1|y=11.3|era=1|note=Kill 10 Young Stranglethorn Tiger
complete|Panther Mastery|qid=190|map=Stranglethorn Vale|mapid=1434|x=39.8|y=11|era=1|note=Kill 10 Young Panther
complete|Hunt for Yenniku|qid=581|map=Stranglethorn Vale|mapid=1434|x=34.3|y=14.6|era=1|note=Collect 9 Bloodscalp Tusk from Bloodscalp Warrior
accept|Crystal in the Mountains|qid=635
turnin|Tiger Mastery|qid=185|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Tiger Mastery|qid=186|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
turnin|Panther Mastery|qid=190|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Panther Mastery|qid=191|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
complete|Tiger Mastery|qid=186|map=Stranglethorn Vale|mapid=1434|x=45|y=15|era=1|note=Stranglethorn Tigers (32) roam the hills west of the camp and east of it toward the lake: the arrow takes the eastern ones, on your way to the geologists. Panthers (32) roam the clearings west and south-west of the camp. The Venture Co. Geologists (34-36), who carry the Tumbled Crystals, work the camps by Lake Nazferiti, south-east of the camp. Careful: Venture Co. Agents (39) stand among the geologists in the western camps by the Venture Co. house: work the eastern camps, away from them. Kill 10 Stranglethorn Tiger
complete|Hostile Takeover|qid=213|map=Stranglethorn Vale|mapid=1434|x=46.3|y=21.4|era=1|note=Collect 8 Tumbled Crystal from Venture Co. Geologist: Tumbled Crystals, from the geologists of the eastern camps
complete|Panther Mastery|qid=191|map=Stranglethorn Vale|mapid=1434|x=30.4|y=11.3|era=1|note=Kill 10 Panther
turnin|Panther Mastery|qid=191|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Panther Mastery|qid=192|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=The Shadowmaw Panthers come much later, by Grom'gol
turnin|Tiger Mastery|qid=186|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Tiger Mastery|qid=187|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
complete|Tiger Mastery|qid=187|map=Stranglethorn Vale|mapid=1434|x=34|y=17.6|era=1|note=The Elder Stranglethorn Tigers (34-35) roam the hills south-west of the camp. Careful: Troll camps are close to the tiger area, and trolls can join a fight if you pull carelessly. Kill 10 Elder Stranglethorn Tiger
turnin|Tiger Mastery|qid=187|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=Back north to the camp.
accept|Tiger Mastery|qid=188|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=Ajeck Rouack: Sin'Dall (37) comes at the end of this guide, from level 36
accept|Anything of Value|qid=97328|npc=Thoroughly Scavenged Supplies|map=Stranglethorn Vale|mapid=1434|x=31.5|y=12.8|era=1|why=Starts at an object: Thoroughly Scavenged Supplies|note=On the walk west from Nesingwary's camp, a pile of Thoroughly Scavenged Supplies lies by the path: it starts Anything of Value, whose Stolen Shipments lie in the Ruins of Zul'Kunda on the coast ahead.
complete|Singing Blue Shards|qid=605|map=Stranglethorn Vale|mapid=1434|x=33.7|y=6.4|era=1|note=West past the camp, Crystal Spine Basilisks (34-35) sit on the rocks; every Bloodscalp in the village beyond can drop an ear. Leave Sin'Dall, the level 37 tiger on the hilltop south-west of the camp, for now: he is two over you here, and this guide comes back to him at its end, from level 36. Careful: The raptor nest has young raptors that join the fight when you attack the adults. Collect 10 Singing Crystal Shard from Stone Maw Basilisk
complete|Bloodscalp Ears|qid=189|map=Stranglethorn Vale|mapid=1434|x=31.4|y=11.4|era=1|note=Collect 15 Bloodscalp Ear from Bloodscalp Scavenger
complete|Raptor Mastery|qid=194|map=Stranglethorn Vale|mapid=1434|x=27.8|y=14.3|era=1|note=Kill 10 Stranglethorn Raptor
accept|Where's the Key?|qid=97329|npc=Zimmix Sputterspark|map=Stranglethorn Vale|mapid=1434|x=23.5|y=12.8|era=1|note=Zimmix Sputterspark is held at the east edge of the Ruins of Zul'Kunda; the Stolen Shipments lie among the ruins around him. The Bloodscalp Scouts, Hunters and Mystics (34-35) there carry his Primitive Key: Wharfmaster Lozgil in Booty Bay takes the shipments. Careful: Bloodscalp Berserkers and Headhunters (36-37) and Witch Doctors (37, casters) hold the ruins north and west of Zimmix Sputterspark, close to the northern shipments (around 24.9,9.6): pick the shipments in the southern ruins by Zimmix Sputterspark first, and pull one at a time if you go north.
complete|Anything of Value|qid=97328|map=Stranglethorn Vale|mapid=1434|x=24.2|y=12.2|era=1|note=Collect 8 Stolen Shipment: Stolen Shipments, in the ruins
complete|Where's the Key?|qid=97329|map=Stranglethorn Vale|mapid=1434|x=23.9|y=12.2|era=1|note=Collect Primitive Key from Bloodscalp Mystic: Primitive Key, from the Bloodscalp Scouts, Hunters and Mystics
turnin|Where's the Key?|qid=97329|npc=Zimmix Sputterspark|map=Stranglethorn Vale|mapid=1434|x=23.4|y=12.8
accept|Zimmix's Great Escape|qid=97331|npc=Zimmix Sputterspark|map=Stranglethorn Vale|mapid=1434|x=23.4|y=12.8|note=Lead Zimmix Sputterspark out of the ruins and keep him alive: Lozgil takes the news once he is safe.
complete|Zimmix's Great Escape|qid=97331|map=Stranglethorn Vale|mapid=1434|x=26.8|y=11.4|era=1|note=Escort Zimmix Sputterspark to safety
note|Escort Zimmix Sputterspark out of the ruins and keep him alive: Lozgil takes the news once he is safe.
turnin|Raptor Mastery|qid=194|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|Raptor Mastery|qid=195|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
complete|Raptor Mastery|qid=195|map=Stranglethorn Vale|mapid=1434|x=32.4|y=23.2|era=1|note=On your way back south to Grom'gol, the Lashtail Raptors (35-36) hunt the jungle between the camp and Grom'gol: they count for Hemet and for Commander Aggro'gosh. Careful: the 36s can be two over you: pull them one at a time. Carnivorous Weeds (36-38) are rooted in the jungle south of the raptors: walk around them. Kill 10 Lashtail Raptor
complete|The Defense of Grom'gol|qid=568|map=Stranglethorn Vale|mapid=1434|x=32.4|y=23.2|era=1|note=Kill 15 Lashtail Raptor
turnin|The Defense of Grom'gol|qid=568|npc=Commander Aggro'gosh|map=Stranglethorn Vale|mapid=1434|x=32.1|y=28.8|note=Commander Aggro'gosh stands in the middle of Grom'gol, Nimboya near the zeppelin tower, Far Seer Mok'thardin beside the flight master.
accept|The Defense of Grom'gol|qid=569|npc=Commander Aggro'gosh|map=Stranglethorn Vale|mapid=1434|x=32.1|y=28.8
turnin|Hunt for Yenniku|qid=581|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8
accept|Headhunting|qid=582|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8
accept|Mok'thardin's Enchantment|qid=570|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1|note=Far Seer Mok'thardin: the Shadowmaw claws and the tigress fang come at the end of this guide
goto|Grom'gol flight master|map=Stranglethorn Vale|mapid=1434|x=32.5|y=29.3|era=1|radius=30
fly|Booty Bay
turnin|Supply and Demand|qid=575|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Drizzlik's shop is in the building east of the inn; Crank Fizzlebub is on the inn's bottom floor, Baron Revilgaz, Kebok and Krazek upstairs beside the flight master. Wharfmaster Lozgil stands on the pier. Drizzlik, inside
accept|Some Assembly Required|qid=577|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5
turnin|Singing Blue Shards|qid=605|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Crank Fizzlebub, inside
turnin|Hostile Takeover|qid=213|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, upstairs
turnin|Bloodscalp Ears|qid=189|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2
turnin|Investigate the Camp|qid=201|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, upstairs
turnin|Anything of Value|qid=97328|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5|note=Wharfmaster Lozgil, on the pier: the Stolen Shipments
turnin|Zimmix's Great Escape|qid=97331|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5|note=Wharfmaster Lozgil: Zimmix Sputterspark is safe
goto|Booty Bay flight master|map=Stranglethorn Vale|mapid=1434|x=26.8|y=77|era=1|radius=30
fly|Grom'gol
goto|Elder Stranglethorn Tigers|map=Stranglethorn Vale|mapid=1434|x=31.8|y=19.2|era=1|radius=30|note=The Vile Reef's and Zul'Kunda's quests are next, with Bloodscalp Headhunters of 36-37. Still below 35 after Booty Bay's hand-ins? The Elder Stranglethorn Tigers (34-35) roam the hills north of Grom'gol, below Nesingwary's camp: kill them until level 35. The Lashtail Raptors (35-36) beside them are a level higher.
level|35|note=grind on Elder Stranglethorn Tiger
complete|The Vile Reef|qid=629|map=Stranglethorn Vale|mapid=1434|x=24.8|y=22.9|era=1|note=North-west of Grom'gol the Vile Reef lies under the water off the coast. The Tablet Shard rests on the sea floor by the sunken ruins; watch your breath and the murlocs. Collect Tablet Shard from Gri'lek the Wanderer: Underwater
complete|Bloody Bone Necklaces|qid=596|map=Stranglethorn Vale|mapid=1434|x=28.8|y=19.9|era=1|note=The Bloodscalp Headhunters (36-37) in the village on the coast carry the shrunken heads. Careful: the 37s can be two over you: pull them one at a time from the village's edge, never into the middle with the Witch Doctors. The Bloodscalp trolls hold the ruins up the coast north of the reef and the village beyond; every one can drop a Bloody Bone Necklace. Keep looting pages of The Green Hills of Stranglethorn. Collect 25 Bloody Bone Necklace from Bloodscalp Axe Thrower
complete|Headhunting|qid=582|map=Stranglethorn Vale|mapid=1434|x=24.7|y=10.5|era=1|note=Collect 20 Shrunken Head from Bloodscalp Headhunter
turnin|Headhunting|qid=582|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8
turnin|Bloody Bone Necklaces|qid=596|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
turnin|The Vile Reef|qid=629|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
note|Sell and repair|map=Stranglethorn Vale|mapid=1434|x=32.3|y=27.9
complete|Mok'thardin's Enchantment|qid=570|map=Stranglethorn Vale|mapid=1434|x=36|y=34|era=1|note=East of the Mosh'Ogg hills, Shadowmaw Panthers (37-38) stalk the jungle towards the lake; the Stranglethorn Tigresses roam the same ground and now and then drop a pristine fang. Snapjaw Crocolisks line the river just west of the jungle; keep their skins for Drizzlik. Careful: Shadowmaw Panthers (level 37-38) and Elder Shadowmaw Panthers (level 42-43) use Sneak while out of combat, so they remain hidden until you get near them; the 38s can be two over you: pull them one at a time and leave the Elders alone. Collect 8 Shadowmaw Claw from Shadowmaw Panther; Collect Pristine Tigress Fang from Stranglethorn Tigress
complete|Panther Mastery|qid=192|map=Stranglethorn Vale|mapid=1434|x=41.3|y=34.8|era=1|note=Kill 10 Shadowmaw Panther
complete|Some Assembly Required|qid=577|map=Stranglethorn Vale|mapid=1434|x=39.9|y=28.4|era=1|note=Collect 5 Snapjaw Crocolisk Skin from Snapjaw Crocolisk
complete|The Defense of Grom'gol|qid=569|map=Stranglethorn Vale|mapid=1434|x=37.9|y=30.2|era=1|note=The Mosh'Ogg ogres camp in the hills just east of Grom'gol, on your way back. Kill 10 Brutes and 5 Witch Doctors (36-37); pull them one at a time. Careful: the 37s can be two over you: take them from the camp's western edge, never two together. Kill 10 Mosh'Ogg Brute; Kill 5 Mosh'Ogg Witch Doctor
turnin|The Defense of Grom'gol|qid=569|npc=Commander Aggro'gosh|map=Stranglethorn Vale|mapid=1434|x=32.1|y=28.8|note=Back to Grom'gol.
turnin|Mok'thardin's Enchantment|qid=570|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1
accept|Mok'thardin's Enchantment|qid=572|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1|note=Far Seer Mok'thardin: for the Stranglethorn Vale & Swamp of Sorrows guide, at about 40
accept|Bloodscalp Clan Heads|qid=584|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8|note=Nimboya: for the Stranglethorn Vale & Swamp of Sorrows guide, at about 40
note|After Sin'Dall, back here: the next guide takes the zeppelin to Orgrimmar from the tower on the west side of the camp.
goto|Snapjaw Crocolisks|map=Stranglethorn Vale|mapid=1434|x=38.4|y=31|era=1|radius=30|note=Dustwallow's quests are 35-38, and Sin'Dall (37) is next. Still below 36 after Grom'gol's hand-ins? The Snapjaw Crocolisks (35-36) line the river just east of the camp, below the Mosh'Ogg hills: kill them until level 36. Leave the Mosh'Ogg ogres (36-37) above them alone.
level|36|note=grind on Snapjaw Crocolisk
complete|Tiger Mastery|qid=188|map=Stranglethorn Vale|mapid=1434|x=31.8|y=16.4|era=1|note=North from Grom'gol to the hilltop just south-west of Nesingwary's camp: Sin'Dall prowls there alone. Careful: Sin'Dall (37) is a level over you: pull him at full health, clear of the Elder Stranglethorn Tigers (34-35) on the hill's slopes. Collect Paw of Sin'Dall from Sin'Dall
turnin|Tiger Mastery|qid=188|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6|note=North to Ajeck Rouack in Nesingwary's camp, then back south to Grom'gol's zeppelin tower.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_30_40_04_DUSTWALLOW_MARSH|title=Dustwallow Marsh & Desolace|bracket=30-40|faction=Horde|levels=36-37|zone=Dustwallow Marsh|confidence=external|source=polestar|next=HP_HORDE_30_40_05_ARATHI_HIGHLANDS
goto|Zeppelin to Orgrimmar|map=Stranglethorn Vale|mapid=1434|x=31.4|y=29.9|era=1|radius=30
goto|The middle of Orgrimmar|map=Orgrimmar|mapid=1454|x=51.5|y=45.6|era=1|radius=30|note=The Orgrimmar and Crossroads stops are on the way for players coming from the previous guide; opened with none of its quests in the log, the guide starts in Dustwallow Marsh.
note|Buy 3 Soothing Spices|map=Orgrimmar|mapid=1454|x=57.6|y=53.1|note=Soothing Spices, for "Swamp Eye" Jarl
accept|The Islander|qid=1718|npc=Sorek|map=Orgrimmar|mapid=1454|x=80.1|y=32.3|note=Sorek, Valley of Honor: for Fray Island, later in this guide (offered from level 30)|class=WARRIOR
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30
fly|Crossroads
turnin|Parts of the Swarm|qid=1148|npc=Korran|map=Barrens|mapid=1413|x=51|y=29.6|note=Korran stands beside the Crossroads flight master.
accept|Parts of the Swarm|qid=1184|npc=Korran|map=Barrens|mapid=1413|x=51|y=29.6|note=for Belgrom Rockmaul in Orgrimmar, at the end of this guide
goto|Crossroads flight master|map=Barrens|mapid=1413|x=51.5|y=30.4|era=1|radius=30
fly|Camp Taurajo
goto|Shady Rest Inn|map=Dustwallow Marsh|mapid=1445|x=29.7|y=47.6|era=1|radius=30
accept|Suspicious Hoofprints|qid=1268|npc=Hoofprints|map=Dustwallow Marsh|mapid=1445|x=29.6|y=47.6|why=Starts at an object: Hoofprints|note=Head east from Camp Taurajo along the road into the marsh. The burned-out Shady Rest Inn stands beside it just past the border; the shield, the badge and the hoofprints are in and beside the ruin.
accept|The Black Shield|qid=1251|npc=Black Shield|map=Dustwallow Marsh|mapid=1445|x=29.6|y=48.5|why=Starts at an object: Black Shield
accept|Lieutenant Paval Reethe|qid=1269|npc=Theramore Guard Badge|map=Dustwallow Marsh|mapid=1445|x=29.7|y=48.2|why=Starts at an object: Theramore Guard Badge
goto|Brackenwall Village|map=Dustwallow Marsh|mapid=1445|x=35.1|y=38.3|era=1|radius=30
accept|Hungry!|qid=1177|npc=Mudcrush Durtfeet|map=Dustwallow Marsh|mapid=1445|x=35.1|y=38.2|note=Take the road north at the fork to the ogre village of Brackenwall. Mudcrush Durtfeet, at the south edge of the village where the road comes in
turnin|Lieutenant Paval Reethe|qid=1269|npc=Krog|map=Dustwallow Marsh|mapid=1445|x=36.3|y=31.8
turnin|The Black Shield|qid=1251|npc=Krog|map=Dustwallow Marsh|mapid=1445|x=36.3|y=31.8
accept|The Black Shield|qid=1321|npc=Krog|map=Dustwallow Marsh|mapid=1445|x=36.3|y=31.8
turnin|Suspicious Hoofprints|qid=1268|npc=Krog|map=Dustwallow Marsh|mapid=1445|x=36.3|y=31.8
note|Get the flight path at Brackenwall Village|npc=Shardi|map=Dustwallow Marsh|mapid=1445|x=35.5|y=31.9
accept|Theramore Spies|qid=1201|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6
turnin|The Black Shield|qid=1321|npc=Do'gol|map=Dustwallow Marsh|mapid=1445|x=36.5|y=30.9
accept|The Black Shield|qid=1322|npc=Do'gol|map=Dustwallow Marsh|mapid=1445|x=36.5|y=30.9
accept|Stinky's Escape|qid=1270|npc="Stinky" Ignatz|map=Dustwallow Marsh|mapid=1445|x=46.8|y=17.5|note=Head north to Witch Hill. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it.
complete|Stinky's Escape|qid=1270|note=Help Stinky find Bogbean Leaves
complete|Hungry!|qid=1177|map=Dustwallow Marsh|mapid=1445|x=53.8|y=15.2|era=1|note=The Mirefin murlocs crowd the coast east and north-east of Witch Hill; every kind drops heads. Collect 12 Mirefin Head from Mirefin Murloc
accept|The Lost Report|qid=1238|npc=Loose Dirt|map=Dustwallow Marsh|mapid=1445|x=55.4|y=25.9|why=Starts at an object: Loose Dirt|note=Jarl lives in the Swamplight Manor south-east of Witch Hill. Loose Dirt, beside the manor
accept|Soothing Spices|qid=1218|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
note|Buy 3 Soothing Spices|map=Barrens|mapid=1413|x=55.1|y=32.1|note=Soothing Spices, if you did not buy them in Orgrimmar
turnin|Soothing Spices|qid=1218|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
accept|Jarl Needs Eyes|qid=1206|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
complete|The Black Shield|qid=1322|map=Dustwallow Marsh|mapid=1445|x=56.3|y=23.8|era=1|note=Head west back across the marsh. The Darkfang Lurkers (36-37) and Venomspitters (37-38) on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely. The Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes. Work its outer edge, where the Spiders and Recluses (35-37) stand: the Lurkers and Silkspinners (37-39) deeper in are two or three over you. Careful: Darkfang Lurkers (level 36-37) use Sneak to stealth while out of combat and cast Poison once fighting. Careful: Stealthed spiders in the same area will attack you on sight. Careful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them. Collect 6 Acidic Venom Sac from Darkfang Lurker: Every Darkfang spider drops them: Lurkers, Spiders, Venomspitters and the Giant Darkfang Spiders
complete|Jarl Needs Eyes|qid=1206|map=Dustwallow Marsh|mapid=1445|x=35.1|y=24.3|era=1|note=Collect 40 Unpopped Darkmist Eye from Darkmist Spider
complete|Theramore Spies|qid=1201|map=Dustwallow Marsh|mapid=1445|x=38|y=23.6|era=1|note=Kill 9 Theramore Infiltrator
turnin|The Lost Report|qid=1238|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6
turnin|Theramore Spies|qid=1201|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6
accept|The Theramore Docks|qid=1202|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6
turnin|The Black Shield|qid=1322|npc=Do'gol|map=Dustwallow Marsh|mapid=1445|x=36.5|y=30.9
accept|The Black Shield|qid=1323|npc=Do'gol|map=Dustwallow Marsh|mapid=1445|x=36.5|y=30.9
turnin|The Black Shield|qid=1323|npc=Krog|map=Dustwallow Marsh|mapid=1445|x=36.3|y=31.8
accept|Questioning Reethe|qid=1273|npc=Ogron|map=Dustwallow Marsh|mapid=1445|x=40.9|y=36.6|note=On the way east, Ogron waits in the Quagmire east of the village. Follow him to Reethe and keep him alive through the fight that breaks out: Private Hallan and Theramore Skirmishers (36) join it.
complete|Questioning Reethe|qid=1273|map=Dustwallow Marsh|mapid=1445|x=42.6|y=38.1|era=1|note=Question Reethe with Ogron
accept|The Severed Head|qid=1239|npc=Loose Dirt|map=Dustwallow Marsh|mapid=1445|x=55.4|y=25.9|why=Starts at an object: Loose Dirt|note=On east to the Swamplight Manor. Loose Dirt, now that Nazeer Bloodpike has read the report
turnin|Jarl Needs Eyes|qid=1206|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
accept|Jarl Needs a Blade|qid=1203|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2|note=only if you carry a Moonsteel Broadsword (Blacksmithing or the Auction House)
turnin|Jarl Needs a Blade|qid=1203|npc="Swamp Eye" Jarl|map=Dustwallow Marsh|mapid=1445|x=55.4|y=26.2
complete|The Theramore Docks|qid=1202|map=Dustwallow Marsh|mapid=1445|x=71.5|y=51.2|era=1|note=South-east from the manor to Theramore Isle: the Captain's Footlocker lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer. Young Murk Threshers (40-41) circle in the water around the docks: grab the footlocker and swim straight out. Collect Captain's Documents from Captain's Footlocker: Underwater
turnin|Hungry!|qid=1177|npc=Mudcrush Durtfeet|map=Dustwallow Marsh|mapid=1445|x=35.1|y=38.2|note=Head back west to Brackenwall with the head: Mudcrush Durtfeet stands at the south edge of the village where the road comes in, Nazeer Bloodpike and Krog in the village.
turnin|The Theramore Docks|qid=1202|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6
turnin|The Severed Head|qid=1239|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6
accept|The Troll Witchdoctor|qid=1240|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6|note=For Kin'weelay at Grom'gol, in the Stranglethorn Vale & Swamp of Sorrows guide
turnin|Questioning Reethe|qid=1273|npc=Krog|map=Dustwallow Marsh|mapid=1445|x=36.3|y=31.8
goto|Drywallow Crocolisks|map=Dustwallow Marsh|mapid=1445|x=44.5|y=24.8|era=1|radius=30|note=Desolace's last quests are 36-39. Still below 36 after Brackenwall's hand-ins? The Drywallow Crocolisks (35-36) along the river east of the village are the closest at your level: kill them until level 36.
level|36|note=grind on Drywallow Crocolisk
goto|Brackenwall Village flight master|map=Dustwallow Marsh|mapid=1445|x=35.6|y=31.8|era=1|radius=30
fly|Ratchet
turnin|Stinky's Escape|qid=1270|npc=Mebok Mizzyrix|map=Barrens|mapid=1413|x=62.3|y=37.6|note=Mebok Mizzyrix stands below Gazlowe's house by the flight master, towards the docks.
turnin|The Islander|qid=1718|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1|class=WARRIOR|note=Head south along the coast from Ratchet to Fray Island. Klannoc Macleod stands by the arena: step on the grate to start the fight; the challengers come one at a time, then Big Will (33).
accept|The Affray|qid=1719|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1|class=WARRIOR
complete|The Affray|qid=1719|map=Barrens|mapid=1413|x=68.6|y=48.7|era=1|note=Big Will; Step on the grate to begin the Affray|class=WARRIOR
turnin|The Affray|qid=1719|npc=Klannoc Macleod|map=Barrens|mapid=1413|x=68.6|y=49.1|note=Klannoc Macleod: Berserker Stance|class=WARRIOR
goto|Ratchet flight master|map=Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30|class=WARRIOR|note=Back north along the coast to Ratchet's flight master.
fly|Shadowprey Village|note=Fly to Shadowprey Village from the flight master you are next to: Ratchet's, or Brackenwall's if you had no errand in Ratchet.
accept|Other Fish to Fry|qid=6143|npc=Drulzegar Skraghook|map=Desolace|mapid=1443|x=23.2|y=72.9|note=Taiga Wisemane and Drulzegar Skraghook stand in the village. Drulzegar Skraghook: the Slitherblade of Sar'theris Strand, on the way back from Thunder Axe Fortress
accept|Hand of Iruxos|qid=5381|npc=Taiga Wisemane|map=Desolace|mapid=1443|x=25.7|y=68.2|note=Taiga Wisemane: the Hand of Iruxos, at Thunder Axe Fortress later on this visit
accept|Hate the Hatefury|qid=97265|npc=Aka'rai|map=Desolace|mapid=1443|x=25.3|y=67.2|note=Aka'rai stands by the path out of Shadowprey Village, on your way east: her Hatefury satyrs are at Sargeron, past Thunder Axe Fortress later on this visit.
accept|Carved Centaur Totems|qid=93225|npc=Gurda Wildmane|map=Desolace|mapid=1443|x=56.2|y=59.6|note=East along the road to Ghost Walker Post; Gurda Wildmane stands beside Felgur Twocuts.
accept|Centaur Bounty|qid=1366|npc=Felgur Twocuts|map=Desolace|mapid=1443|x=56.2|y=59.5|note=Felgur Twocuts: his Centaur Bounty, from the same Maraudine as Gurda's totems
complete|Carved Centaur Totems|qid=93225|map=Desolace|mapid=1443|x=33|y=54|era=1|note=West of the post, the Maraudine centaurs hold the Valley of Spears; every Maraudine can drop a Carved Centaur Totem and an ear for Felgur Twocuts's Centaur Bounty. Stay with the Scouts and Wranglers (36-38) at the valley's eastern edge; the Maulers and Windchasers (38-39) a little further in are up to two over you at 37: pull them one at a time. Careful: Khan Hratha and the Rock Worms (41-42, elite) hold the valley's north-western end with the Khan Guards and Marauders (39-40), and the Magram's village in the south-east has Necromancers (42-43): keep east of the arrow. Collect 5 Carved Centaur Totem from Maraudine Mauler
complete|Centaur Bounty|qid=1366|map=Desolace|mapid=1443|x=35.1|y=82.5|era=1|note=Collect 15 Centaur Ear from Gelkis Windchaser
accept|Get Me Out of Here!|qid=6132|npc=Melizza Brimbuzzle|map=Desolace|mapid=1443|x=33.9|y=53.5|era=1|note=Melizza Brimbuzzle is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley. Careful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help.
complete|Get Me Out of Here!|qid=6132|note=Melizza Brimbuzzle escorted to safety
turnin|Get Me Out of Here!|qid=6132|npc=Hornizz Brimbuzzle|map=Desolace|mapid=1443|x=47.7|y=61.8|note=Hornizz Brimbuzzle waits at the goblin camp on the west side of the Kodo Graveyard.
accept|Ghost-o-plasm Round Up|qid=6134|npc=Hornizz Brimbuzzle|map=Desolace|mapid=1443|x=47.7|y=61.8|note=Hornizz Brimbuzzle: the ghost-o-plasm, after Mannoroc Coven at the end of this visit
turnin|Carved Centaur Totems|qid=93225|npc=Gurda Wildmane|map=Desolace|mapid=1443|x=56.2|y=59.6
turnin|Centaur Bounty|qid=1366|npc=Felgur Twocuts|map=Desolace|mapid=1443|x=56.2|y=59.5
complete|Hand of Iruxos|qid=5381|map=Desolace|mapid=1443|x=55|y=26.7|era=1|note=North up the road to Thunder Axe Fortress. Clear the middle of the largest building, then use the Demon Pick on the red Hand of Iruxos Crystal there. A Demon Spirit (37) comes out: kill it for the Demon Box. The Burning Blade around it are well under you now. Use Demon Pick: Demon Pick, on the Hand of Iruxos Crystal; Collect Demon Box from Demon Spirit
complete|Hate the Hatefury|qid=97265|map=Desolace|mapid=1443|x=71.5|y=17.9|era=1|note=East from the fortress to Sargeron, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind. Kill 2 Hatefury Trickster; Kill 2 Hatefury Hellcaller; Kill 2 Hatefury Shadowstalker; Kill 2 Hatefury Felsworn; Kill 2 Hatefury Rogue
complete|Other Fish to Fry|qid=6143|map=Desolace|mapid=1443|x=34.6|y=17.6|era=1|note=West past the fortress to the coast at Sar'theris Strand: the Slitherblade Myrmidons, Naga and Sorceresses hold the beach. Pull them one at a time; the Sea Witches and Oracles (34-36) cast from range. Kill 7 Slitherblade Myrmidon; Kill 7 Slitherblade Naga; Kill 5 Slitherblade Sorceress
turnin|Hate the Hatefury|qid=97265|npc=Aka'rai|map=Desolace|mapid=1443|x=25.3|y=67.2|note=South down the coast to Shadowprey: Aka'rai first, on the path into the village; Taiga Wisemane takes the box and sends you to Mannoroc Coven with it; Drulzegar Skraghook takes the naga.
turnin|Hand of Iruxos|qid=5381|npc=Taiga Wisemane|map=Desolace|mapid=1443|x=25.7|y=68.2
accept|Portals of the Legion|qid=5581|npc=Taiga Wisemane|map=Desolace|mapid=1443|x=25.7|y=68.2
turnin|Other Fish to Fry|qid=6143|npc=Drulzegar Skraghook|map=Desolace|mapid=1443|x=23.2|y=72.9
goto|Mannoroc Coven|map=Desolace|mapid=1443|x=52|y=78|era=1|radius=30|note=The Hand of Iruxos opens the six portals' rings, and each releases a Demon Portal Guardian (38-39). Infernals, Doomguards and Burning Blade Summoners patrol near many portals and can join the fight.
complete|Portals of the Legion|qid=5581|map=Desolace|mapid=1443|x=52|y=78|era=1|note=Use Hand of Iruxos; Portals Banished
complete|Ghost-o-plasm Round Up|qid=6134|map=Desolace|mapid=1443|x=64.4|y=91.7|era=1|note=South-east of the coven, the bone fields of the Valley of Bones, where Undead Ravagers roam, at Desolace's southern edge: keep south of the Magram's village on the way. Use the Crate of Ghost Magnets at the arrow to draw the Magrami Spectres (38-39): they come in numbers, so fight them with your back to the valley's edge. They drop the ghost-o-plasm. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields just west of the arrow, well above you: use the crate at the arrow, on the valley's eastern side, and pull the spectres away from them. Use Crate of Ghost Magnets; Collect 8 Ghost-o-plasm from Magrami Spectre
turnin|Ghost-o-plasm Round Up|qid=6134|npc=Hornizz Brimbuzzle|map=Desolace|mapid=1443|x=47.7|y=61.8|note=North-west to the goblin camp on the west side of the Kodo Graveyard, back past Mannoroc Coven: keep west of the Magram's village.
turnin|Portals of the Legion|qid=5581|npc=Taiga Wisemane|map=Desolace|mapid=1443|x=25.7|y=68.2|note=Hearth to Shadowprey: your hearthstone is still bound there.
fly|Thunder Bluff|class=DRUID|note=Fly from Shadowprey Village to Thunder Bluff and train with Turak Runetotem on Elder Rise; fly on to Orgrimmar from there.
train|Train at your class trainer|map=Mulgore|mapid=1412|x=33.4|y=22.2|class=DRUID
goto|Shadowprey Village flight master|map=Desolace|mapid=1443|x=21.6|y=74|era=1|radius=30|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
fly|Orgrimmar|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|class=DRUID
fly|Orgrimmar|class=DRUID
turnin|Parts of the Swarm|qid=1184|npc=Belgrom Rockmaul|map=Orgrimmar|mapid=1454|x=75.1|y=34.1|note=Belgrom Rockmaul stands in the Valley of Honor.
turnin|Rig Wars|qid=2841|npc=Nogg|map=Orgrimmar|mapid=1454|x=75.8|y=25.5|note=Nogg's workshop is in the Valley of Honor beside Belgrom Rockmaul: hand in Rig Wars if you ran Gnomeregan.
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=67.7|y=18.1|class=HUNTER,SHAMAN|note=Train while you are in the city; everyone else trains in the Undercity, next.
note|The next guide takes the Undercity zeppelin from the tower outside the main gate.|class=HUNTER,SHAMAN
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_30_40_05_ARATHI_HIGHLANDS|title=Alterac Mountains & Arathi Highlands|bracket=30-40|faction=Horde|levels=37-39|zone=Arathi Highlands|confidence=external|source=polestar|next=HP_HORDE_30_40_06_BADLANDS
goto|Zeppelin to Undercity|map=Durotar|mapid=1411|x=50.8|y=13.5|era=1|radius=30
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=38.9|y=86|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK|note=Train while you are in the Undercity: the trainers stand in the War Quarter, the Rogues' Quarter and the Magic Quarter (Paladins: Garen Largo).
turnin|Thundering Hearts|qid=97985|npc=Calder Gray|map=Undercity|mapid=1458|x=49|y=70.2|note=Calder Gray stands in the Apothecarium. Calder Gray: Stormheart's heart from Thousand Needles
accept|To Steal From Thieves|qid=1164|npc=Genavie Callow|map=Undercity|mapid=1458|x=63.9|y=49.9|note=Warriors, Paladins, Rogues, Priests, Mages and Warlocks (not Hunters, Shamans or Druids): Genavie Callow stands beside the flight master. The Dabyrie family's farm lies on the road east through Arathi later in this guide, and your level 40 training brings you back to this flight master from Kargath: she takes the heads then. Genavie Callow, beside the flight master|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK
goto|Undercity flight master|map=Undercity|mapid=1458|x=63.1|y=48.3|era=1|radius=30
fly|Tarren Mill
accept|Infiltration|qid=533|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.2|y=20.7|note=Krusk, Magus Wordeen Voidglare and Keeper Bel'varil are inside the inn; Tallow stands outside it. Krusk, inside
accept|Prison Break In|qid=544|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.8|note=Magus Wordeen Voidglare, inside
accept|Key to the City|qid=93680|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.8|note=Magus Wordeen Voidglare: Key to the City, the Grimy Key is by the traitors
accept|Stone Tokens|qid=556|npc=Keeper Bel'varil|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.9|note=Keeper Bel'varil, inside
accept|The Hammer May Fall|qid=676|npc=Tallow|map=Hillsbrad Foothills|mapid=1424|x=61.8|y=19.6|note=Tallow: for Drum Fel in Hammerfall, later in this guide
home|Tarren Mill|npc=Innkeeper Shay|map=Hillsbrad Foothills|mapid=1424|x=62.6|y=19.1
note|Buy Southshore Stout from Innkeeper Shay|map=Hillsbrad Foothills|mapid=1424|x=62.6|y=19.1|note=Southshore Stout, for Henchman Valik
accept|Valik|qid=535|npc=Henchman Valik|map=Alterac Mountains|mapid=1416|x=57.1|y=69.4|note=Follow the road north out of Tarren Mill into the Alterac foothills: Valik waits by the Syndicate camp. He offers his errand only while you carry Krusk's Infiltration: hand him the stout at once, and his reward is the Syndicate Missive Krusk wants. A missive from the Syndicate here does the same: with one in your bags the guide passes Valik.
turnin|Valik|qid=535|npc=Henchman Valik|map=Alterac Mountains|mapid=1416|x=57.2|y=69.3
complete|Infiltration|qid=533|map=Alterac Mountains|mapid=1416|x=57.6|y=68.5|era=1|note=Only if Valik's missive didn't come your way: the Syndicate Footpads and Thieves (32-34) around the camps west of the road carry missives too; about one in three drops one. Collect Syndicate Missive from Syndicate Footpad
goto|South of the Dalaran crater's camp|map=Alterac Mountains|mapid=1416|x=22|y=93.5|era=1|radius=30|note=West along the foot of the hills, south of the road: a Kirin Tor Guard (55) walks that road from the north-east down into the traitors' camp.
complete|Prison Break In|qid=544|map=Alterac Mountains|mapid=1416|x=19.3|y=91.5|note=From the south, walk up into the camp below the violet dome of Dalaran. Ricter, Alina and Dermot (33-34) stand together in the camp, Kegan Darkmar (35) a little west of them; each carries one Bloodstone piece. The Shield Guards and Theurgists (31-33) around them drop the Worn Stone Tokens: the ones on the camp's west side are furthest from the Guard's road. Careful: Kirin Tor Guards (55) attack the Horde on sight, and one of them patrols the road that comes down into the camp from the north-east and walks right up to the traitors: he has killed many players here. Watch for him, let him walk back up the road, then pull the traitors. Many of the camp's guards stand in linked pairs and others patrol alone. Arcane Sentries (55, elite) and Kirin Tor Enforcers (55) stand around the violet dome itself: keep to the camp below the rim. Collect Bloodstone Wedge from Dermot; Collect Bloodstone Marble from Ricter; Collect Bloodstone Shard from Alina; Collect Bloodstone Oval from Kegan Darkmar
complete|Key to the City|qid=93680|map=Alterac Mountains|mapid=1416|x=16.4|y=89.3|era=1|note=Collect Grimy Key from Warden's Footlocker: Grimy Key: an object to loot, by the traitors
complete|Stone Tokens|qid=556|map=Alterac Mountains|mapid=1416|x=17.7|y=83.6|era=1|note=Collect 10 Worn Stone Token from Dalaran Shield Guard: Worn Stone Tokens, from the Shield Guards and Theurgists on the camp's west side
goto|Tarren Mill|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.9|era=1|radius=30
turnin|Infiltration|qid=533|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.1|y=20.6|note=Back east along the foothills to Tarren Mill: everything from the first loop is handed in inside the inn. Krusk, inside
accept|Gol'dir|qid=503|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.1|y=20.6
turnin|Stone Tokens|qid=556|npc=Keeper Bel'varil|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.9|note=Keeper Bel'varil, inside
accept|Bracers of Binding|qid=557|npc=Keeper Bel'varil|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.9
turnin|Prison Break In|qid=544|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.8|note=Magus Wordeen Voidglare, inside
turnin|Key to the City|qid=93680|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.8
accept|Dalaran Patrols|qid=545|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.8
goto|Gol'dir|map=Alterac Mountains|mapid=1416|x=60|y=43.7|era=1|radius=30
complete|Gol'dir|qid=503|map=Alterac Mountains|mapid=1416|x=60.4|y=43.8|era=1|note=Head north up the road past Valik's camp to Strahnbrad, the Syndicate-held village (35-37). Jailor Borhuin carries the Rusted Iron Key; Gol'dir sits in a cage in the house on the north side. Careful: Stealthed Syndicate spies roam Strahnbrad, and the buildings hold many Syndicate mobs, mages among them. Collect Rusted Iron Key from Jailor Borhuin: Inside; Rusted Iron Key; Find where Gol'dir is being held: Find where Gol'dir is held, on the top floor
turnin|Gol'dir|qid=503|npc=Gol'dir|map=Alterac Mountains|mapid=1416|x=60|y=43.9|note=Gol'dir, on the top floor
accept|Blackmoore's Legacy|qid=506|npc=Gol'dir|map=Alterac Mountains|mapid=1416|x=60|y=43.9
note|Krusk will offer Lord Aliden Perenolde (41, in his manor far up Lordamere Lake) for this: leave it, he is over your level.
complete|Dalaran Patrols|qid=545|map=Alterac Mountains|mapid=1416|x=22.4|y=58.6|era=1|note=From Strahnbrad follow the road south-west to Gallows' Corner and on west to the ruins north of the Dalaran crater, along the lake shore. The Dalaran Summoners lead Elemental Slaves; the bracers drop from the slaves. Careful: Arcane Sentries (55, elite) and Kirin Tor Guards (55) guard the dome itself and attack the Horde: work the ruins' outer edge and don't go up to the dome. Kill 8 Elemental Slave; Kill 6 Dalaran Summoner
complete|Bracers of Binding|qid=557|map=Alterac Mountains|mapid=1416|x=21.6|y=61.9|era=1|note=Collect 4 Bracers of Earth Binding from Elemental Slave
goto|Tarren Mill|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.9|era=1|radius=30|note=Hearth back to Tarren Mill (your hearthstone is bound there), or walk back south-east along the road out of Alterac.
turnin|Blackmoore's Legacy|qid=506|npc=Krusk|map=Hillsbrad Foothills|mapid=1424|x=63.1|y=20.6|note=Hearth back to Tarren Mill: your hearthstone is bound there. Krusk, inside
turnin|Bracers of Binding|qid=557|npc=Keeper Bel'varil|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.9|note=Keeper Bel'varil, inside
turnin|Dalaran Patrols|qid=545|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|mapid=1424|x=61.5|y=20.8|note=Magus Wordeen Voidglare, inside
note|The magus offers a dungeon errand next: leave it.
goto|The road east through Thoradin's Wall|map=Arathi Highlands|mapid=1417|x=32.6|y=40.4|era=1|radius=30
complete|The Hammer May Fall|qid=676|map=Arathi Highlands|mapid=1417|x=33.1|y=40.8|era=1|note=Head east out of Tarren Mill through Thoradin's Wall and follow the road east. The Boulderfist Ogres and Enforcers (32-34) camp south of the road, south of Northfold Manor; the Enforcers stay in the cave there. Kill 8 Boulderfist Ogre; Kill 10 Boulderfist Enforcer: Below ground
complete|To Steal From Thieves|qid=1164|map=Arathi Highlands|mapid=1417|x=54.2|y=38.1|era=1|note=On along the road east: the Dabyrie farm lies just north of it. Marcel Dabyrie (34) and Fardel Dabyrie (33) Dabyrie walk the farm's western yard among their Laborers and Militia (30-32); Kenata Dabyrie (35) stands at the farm's north-eastern edge. Collect Marcel's Head from Marcel Dabyrie: Marcel's Head, from Marcel Dabyrie; Collect Fardel's Head from Fardel Dabyrie: Fardel's Head, from Fardel Dabyrie; Collect Kenata's Head from Kenata Dabyrie: Kenata's Head, from Kenata Dabyrie|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK
turnin|Crystal in the Mountains|qid=635|npc=Shards of Myzrael|map=Arathi Highlands|mapid=1417|x=62.3|y=33.8|note=Follow the road east. The violet shards glow just off the road a short way west of Hammerfall.
accept|The Princess Trapped|qid=642|npc=Shards of Myzrael|map=Arathi Highlands|mapid=1417|x=62.3|y=33.8|why=Starts at an object: Shards of Myzrael
accept|Hammerfall|qid=655|npc=Gor'mul|map=Arathi Highlands|mapid=1417|x=72.6|y=33.9|note=The orc stronghold at the eastern end of the road. Urda, the wind rider master, stands by the gate. Rutherford Twing offers the Defiler's Basic Care Package only once you are Friendly with the Defilers (Arathi Basin): skip it if he doesn't offer it. Gor'mul, by the gate
note|Get the flight path at Hammerfall|npc=Urda|map=Arathi Highlands|mapid=1417|x=72.9|y=32.6
turnin|Defiler's Basic Care Package|qid=8263|npc=Rutherford Twing|map=Arathi Highlands|mapid=1417|x=73.3|y=29.7
turnin|Trollbane|qid=638|npc=Zengu|map=Arathi Highlands|mapid=1417|x=73.7|y=33.8
turnin|The Hammer May Fall|qid=676|npc=Drum Fel|map=Arathi Highlands|mapid=1417|x=74.1|y=33.8
accept|Call to Arms|qid=677|npc=Drum Fel|map=Arathi Highlands|mapid=1417|x=74.1|y=33.8
turnin|Hammerfall|qid=655|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
accept|Raising Spirits|qid=672|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
accept|Silky Sutures|qid=97539|npc=Doctor Gregory Victor|map=Arathi Highlands|mapid=1417|x=73.3|y=36.9|note=Doctor Gregory Victor, at the south gate. If Doctor Gregory Victor offers nothing, another player may be running his First Aid quest Triage: he can be busy for a few minutes. Wait, then talk to him again.
accept|Sigil of Strom|qid=639|npc=Zengu|map=Arathi Highlands|mapid=1417|x=73.7|y=33.8|note=Zengu's Sigil of Strom drops from the elite Syndicate (35-38) in Stromgarde's ruins, the west of the highlands. Great XP if you have a group for it: the route passes Stromgarde on its way to the inner circle.
complete|The Princess Trapped|qid=642|map=Arathi Highlands|mapid=1417|x=77.5|y=34.9|era=1|note=North-east of Hammerfall the Drywhisker kobolds mine the gorge; the Kobolds at the mouth and the Diggers and Surveyors deeper in all drop the Motes of Myzrael. Careful: Every kobold type runs off for help when low on health (Kobolds at 30%, Surveyors and Diggers at 15%), which can pull more of them. Collect 12 Mote of Myzrael from Drywhisker Kobold
turnin|The Princess Trapped|qid=642|npc=Iridescent Shards|map=Arathi Highlands|mapid=1417|x=84.2|y=31|note=The Iridescent Shards lie at the far end of the gorge. Below ground
accept|Stones of Binding|qid=651|npc=Iridescent Shards|map=Arathi Highlands|mapid=1417|x=84.2|y=31|why=Starts at an object: Iridescent Shards
complete|Stones of Binding|qid=651|map=Arathi Highlands|mapid=1417|x=66.9|y=29.6|era=1|note=Each Circle of Binding is a ring of standing stones; the key sits on the stone at its heart. The eastern circle is on the hills north-west of Hammerfall. Careful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East. Collect Cresting Key from Stone of East Binding
complete|Call to Arms|qid=677|map=Arathi Highlands|mapid=1417|x=71.9|y=63|era=1|note=South of Hammerfall, the Witherbark trolls hold the village in the hills. Axe Throwers guard the outer huts; the Witch Doctors and Headhunters hold the heart of the village. Careful: All three troll types flee for help at 15% health, which can pull more trolls from the nearby camps. Kill 10 Witherbark Headhunter; Kill 10 Witherbark Axe Thrower; Kill 8 Witherbark Witch Doctor
complete|Raising Spirits|qid=672|map=Arathi Highlands|mapid=1417|x=67.1|y=56.3|era=1|note=On the way back north, Highland Striders roam the hills all around Hammerfall and drop the eyes, and south of it the Plains Creepers (32-33) spin their webs in the grass; they carry the spidersilk. Collect 10 Highland Raptor Eye from Highland Thrasher
complete|Silky Sutures|qid=97539|map=Arathi Highlands|mapid=1417|x=69.5|y=50.5|era=1|note=Collect 12 Surgical Spidersilk from Plains Creeper: Surgical Spidersilk, from Plains Creepers
turnin|Silky Sutures|qid=97539|npc=Doctor Gregory Victor|map=Arathi Highlands|mapid=1417|x=73.3|y=36.9|note=Back north to Hammerfall: the doctor stands at the south gate. Doctor Gregory Victor, at the south gate. If he won't take the silk, another player may be running Triage: wait a few minutes and talk to him again.
accept|Ward Restocking|qid=92519|npc=Doctor Gregory Victor|map=Arathi Highlands|mapid=1417|x=73.3|y=36.9|note=Doctor Gregory Victor, at the south gate
turnin|Raising Spirits|qid=672|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
accept|Raising Spirits|qid=674|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
turnin|Raising Spirits|qid=674|npc=Gor'mul|map=Arathi Highlands|mapid=1417|x=72.6|y=33.9
accept|Raising Spirits|qid=675|npc=Gor'mul|map=Arathi Highlands|mapid=1417|x=72.6|y=33.9
turnin|Raising Spirits|qid=675|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
accept|Guile of the Raptor|qid=701|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
turnin|Call to Arms|qid=677|npc=Drum Fel|map=Arathi Highlands|mapid=1417|x=74.1|y=33.8
accept|Call to Arms|qid=678|npc=Drum Fel|map=Arathi Highlands|mapid=1417|x=74.1|y=33.8
complete|Call to Arms|qid=678|map=Arathi Highlands|mapid=1417|x=55.1|y=72.7|era=1|note=The Boulderfist Brutes camp outside the ogres' hall, far south-west of Hammerfall; the Magus stand among them. Pull them one at a time. Kill 10 Boulderfist Brute; Kill 4 Boulderfist Magus
complete|Guile of the Raptor|qid=701|map=Arathi Highlands|mapid=1417|x=53.1|y=68.8|era=1|note=Highland Fleshstalkers (36-37) hunt the southern highlands, a pack north of Boulderfist Hall and another on the plain to its west. Pull them one at a time. Collect 12 Raptor Heart from Highland Fleshstalker
complete|Ward Restocking|qid=92519|map=Arathi Highlands|mapid=1417|x=60.1|y=59.3|era=1|note=Apothecary Jorell's lab shack stands at Go'shek Farm, north-east of the raptors' plain on the way back to Hammerfall; the case of Packaged Tonics is inside. Collect Packaged Tonics
turnin|Ward Restocking|qid=92519|npc=Doctor Gregory Victor|map=Arathi Highlands|mapid=1417|x=73.3|y=36.9|note=Back north-east to Hammerfall. Doctor Gregory Victor, at the south gate
turnin|Guile of the Raptor|qid=701|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
accept|Guile of the Raptor|qid=702|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
turnin|Call to Arms|qid=678|npc=Drum Fel|map=Arathi Highlands|mapid=1417|x=74.1|y=33.8
turnin|Guile of the Raptor|qid=702|npc=Gor'mul|map=Arathi Highlands|mapid=1417|x=72.6|y=33.9|note=Gor'mul, by the gate
accept|Guile of the Raptor|qid=847|npc=Gor'mul|map=Arathi Highlands|mapid=1417|x=72.6|y=33.9
turnin|Guile of the Raptor|qid=847|npc=Tor'gan|map=Arathi Highlands|mapid=1417|x=74.6|y=36.3
note|Sell and repair|map=Arathi Highlands|mapid=1417|x=72.5|y=33.5
accept|Call to Arms|qid=679|npc=Drum Fel|map=Arathi Highlands|mapid=1417|x=74.1|y=33.8|note=Drum Fel's next Call to Arms and Korin Fel's The Real Threat are the elite ogres (38-40) in Stromgarde's ogre quarter, on the same group trip as the Sigil.
accept|The Real Threat|qid=680|npc=Korin Fel|map=Arathi Highlands|mapid=1417|x=74|y=33|note=Korin Fel, beside him
complete|Stones of Binding|qid=651|map=Arathi Highlands|mapid=1417|x=52.2|y=50.6|era=1|note=Head west; the outer circle stands in the middle of the highlands. Collect Thundering Key from Stone of Outer Binding
complete|Stones of Binding|qid=651|map=Arathi Highlands|mapid=1417|x=25.6|y=30.2|era=1|note=The western circle is near Thoradin's Wall, north-west of the outer one. Collect Burning Key from Stone of West Binding
turnin|Stones of Binding|qid=651|npc=Stone of Inner Binding|map=Arathi Highlands|mapid=1417|x=36.2|y=57.2|note=The inner circle lies south of the western circle, east of Stromgarde.
note|The stone's next task needs Fozruk, a level 42 elite who roams west of Hammerfall: leave it.
complete|Sigil of Strom|qid=639|map=Arathi Highlands|mapid=1417|x=27.3|y=63.8|era=1|note=West of the inner circle, Stromgarde's ruins: the Syndicate hold the east half (the Sigil drops from their Conjurors, Prowlers and Magi), the Boulderfist the west half by the Tower of Arathor (Or'Kalar waits in one of the roofless houses beside it). Collect Sigil of Strom from Syndicate Prowler
complete|Call to Arms|qid=679|map=Arathi Highlands|mapid=1417|x=20|y=67.4|era=1|note=Kill 15 Boulderfist Shaman; Kill 10 Boulderfist Lord
complete|The Real Threat|qid=680|map=Arathi Highlands|mapid=1417|x=19.5|y=67.2|era=1|note=Collect Or'Kalar's Head from Or'Kalar
accept|Land Ho!|qid=663|npc=Lolo the Lookout|map=Arathi Highlands|mapid=1417|x=31.6|y=82.7|note=Head south to the goblins' cove on the southern coast. Lolo the Lookout keeps watch on the cliff above it.
turnin|Land Ho!|qid=663|npc=Shakes O'Breen|map=Arathi Highlands|mapid=1417|x=32.1|y=81.5
accept|Deep Sea Salvage|qid=662|npc=First Mate Nilzlix|map=Arathi Highlands|mapid=1417|x=32.7|y=81.4
accept|Drowned Sorrows|qid=664|npc=Captain Steelgut|map=Arathi Highlands|mapid=1417|x=33.9|y=80.7
accept|Sunken Treasure|qid=665|npc=Professor Phizzlethorpe|map=Arathi Highlands|mapid=1417|x=33.8|y=80.6
goto|Professor Phizzlethorpe|map=Arathi Highlands|mapid=1417|x=33.9|y=80.6|era=1|radius=30|note=Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming.
complete|Sunken Treasure|qid=665|note=Defend Professor Phizzlethorpe
turnin|Sunken Treasure|qid=665|npc=Doctor Draxlegauge|map=Arathi Highlands|mapid=1417|x=33.7|y=80.5
accept|Sunken Treasure|qid=666|npc=Doctor Draxlegauge|map=Arathi Highlands|mapid=1417|x=33.7|y=80.5
complete|Drowned Sorrows|qid=664|map=Arathi Highlands|mapid=1417|x=25.4|y=85.2|era=1|note=Careful: west of the cove the Daggerspine Raiders and Sorceresses (38-40) stand close together on the shore: pull them one at a time. The two wrecks lie in the shallows off it, the charts and logs inside them; the gems lie on the sea floor around the wrecks. Careful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy. Kill 10 Daggerspine Raider: Underwater; Kill 3 Daggerspine Sorceress: Underwater
complete|Sunken Treasure|qid=666|map=Arathi Highlands|mapid=1417|x=25|y=86|era=1|note=Collect 10 Elven Gem from Calcified Elven Gem: Underwater
complete|Deep Sea Salvage|qid=662|map=Arathi Highlands|mapid=1417|x=23.5|y=84.9|era=1|note=Collect Maiden's Folly Log: Underwater; Collect Maiden's Folly Charts: Underwater; Collect Spirit of Silverpine Log: Underwater; Collect Spirit of Silverpine Charts: Underwater
turnin|Deep Sea Salvage|qid=662|npc=First Mate Nilzlix|map=Arathi Highlands|mapid=1417|x=32.7|y=81.4
turnin|Drowned Sorrows|qid=664|npc=Captain Steelgut|map=Arathi Highlands|mapid=1417|x=33.9|y=80.7
turnin|Sunken Treasure|qid=666|npc=Doctor Draxlegauge|map=Arathi Highlands|mapid=1417|x=33.7|y=80.5
accept|Sunken Treasure|qid=668|npc=Doctor Draxlegauge|map=Arathi Highlands|mapid=1417|x=33.7|y=80.5
turnin|Sunken Treasure|qid=668|npc=Shakes O'Breen|map=Arathi Highlands|mapid=1417|x=32.1|y=81.5
accept|Sunken Treasure|qid=669|npc=Shakes O'Breen|map=Arathi Highlands|mapid=1417|x=32.1|y=81.5|note=for Fleet Master Seahorn in Booty Bay, around level 41
note|The next guide crosses the Thandol Span into the Wetlands and heads for the Badlands.
turnin|Sigil of Strom|qid=639|npc=Zengu|map=Arathi Highlands|mapid=1417|x=73.7|y=33.8|note=Only if you ran Stromgarde with a group: back to Hammerfall for its hand-ins, then on to the Thandol Span.
turnin|Call to Arms|qid=679|npc=Drum Fel|map=Arathi Highlands|mapid=1417|x=74.1|y=33.8
turnin|The Real Threat|qid=680|npc=Korin Fel|map=Arathi Highlands|mapid=1417|x=74|y=33
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_30_40_06_BADLANDS|title=Badlands|bracket=30-40|faction=Horde|levels=38-39|zone=Badlands|confidence=external|source=polestar|next=HP_HORDE_40_50_01_STRANGLETHORN_VALE
goto|Valley of Fangs|map=Badlands|mapid=1418|x=42.3|y=52.8|era=1|radius=30|note=Head for the Thandol Span, the great bridge at Arathi's southern edge, cross it and follow the road south through the Wetlands to the Dun Algaz tunnel into Loch Modan. Thelsamar, the dwarf town on the road in the middle of Loch Modan, has guards who attack the Horde: leave the road before it and pass the town on the hills to its west. The road leaves Loch Modan to the south into the Badlands; follow it to the goblin camp in the Valley of Fangs.
turnin|Martek the Exiled|qid=1106|npc=Martek the Exiled|map=Badlands|mapid=1418|x=42.4|y=52.7|note=Martek the Exiled: Fizzle's letter from the Shimmering Flats
accept|Indurium|qid=1108|npc=Martek the Exiled|map=Badlands|mapid=1418|x=42.4|y=52.7
accept|Barbecued Buzzard Wings|qid=703|npc=Rigglefuzz|map=Badlands|mapid=1418|x=42.4|y=52.6
accept|Pearl Diving|qid=705|npc=Rigglefuzz|map=Badlands|mapid=1418|x=42.4|y=52.6|note=Rigglefuzz buys nine Blue Pearls (Giant Clams on the sea floor, or the Auction House): this step shows only when you carry them.
complete|Pearl Diving|qid=705|map=Badlands|mapid=1418|x=42.2|y=52.9|era=1|note=Collect 9 Blue Pearl from Giant Clam: Blue Pearl, in your bags
turnin|Pearl Diving|qid=705|npc=Rigglefuzz|map=Badlands|mapid=1418|x=42.2|y=52.9
accept|Study of the Elements: Rock|qid=710|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=26.1|y=45.8|note=Head west along the road towards Kargath; Lotwil Veriatus's camp sits in the The Dustbowl halfway there.
accept|Coolant Heads Prevail|qid=713|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=26.1|y=45.8|note=Lotwil Veriatus wants a Frost Oil (Alchemy or the Auction House): this step shows only when you carry one.
complete|Coolant Heads Prevail|qid=713|map=Badlands|mapid=1418|x=25.7|y=44.9|era=1|note=Collect Frost Oil: Frost Oil, in your bags
turnin|Coolant Heads Prevail|qid=713|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=25.7|y=44.9
accept|Gyro... What?|qid=714|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=25.7|y=44.9|note=Then a Gyrochronatom (Engineering, or the engineering supply vendors): this step shows only when you carry one.
complete|Gyro... What?|qid=714|map=Badlands|mapid=1418|x=25.7|y=44.9|era=1|note=Collect Gyrochronatom: Gyrochronatom, in your bags
turnin|Gyro... What?|qid=714|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=25.7|y=44.9
accept|Liquid Stone|qid=715|npc=Lucien Tosselwrench|map=Badlands|mapid=1418|x=25.8|y=44.3|note=Lucien, beside Lotwil Veriatus, wants a Healing Potion and a Lesser Invisibility Potion (Alchemy or the Auction House): this step shows only when you carry both.
complete|Liquid Stone|qid=715|map=Badlands|mapid=1418|x=25.8|y=44.3|era=1|note=Collect Healing Potion: Healing Potion, in your bags; Collect Lesser Invisibility Potion: Lesser Invisibility Potion, in your bags
turnin|Liquid Stone|qid=715|npc=Lucien Tosselwrench|map=Badlands|mapid=1418|x=25.8|y=44.3
note|Get the flight path at Kargath|npc=Gorrik|map=Badlands|mapid=1418|x=4.1|y=44.6|note=Kargath is the Horde fortress built into the cliffs at the zone's western edge. Neeka Bloodscar stands on Kargath's upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart.
accept|Coyote Thieves|qid=1419|npc=Neeka Bloodscar|map=Badlands|mapid=1418|x=6.4|y=47
accept|Report to Helgrum|qid=1420|npc=Neeka Bloodscar|map=Badlands|mapid=1418|x=6.4|y=47|note=for Helgrum in Stonard, around level 42
accept|Badlands Reagent Run|qid=2258|npc=Jarkal Mossmeld|map=Badlands|mapid=1418|x=2.4|y=46.2|note=Jarkal Mossmeld, inside
note|Sell and repair|map=Searing Gorge|mapid=1427|x=82|y=38.5|era=1
complete|Study of the Elements: Rock|qid=710|map=Badlands|mapid=1418|x=13.1|y=39.2|era=1|note=The small elementals drift across the flats between Kargath and Lotwil Veriatus's camp, on the road back east. Every rock elemental in the zone can drop Jarkal Mossmeld's Rock Elemental Shards. Collect 10 Small Stone Shard from Lesser Rock Elemental
complete|Badlands Reagent Run|qid=2258|map=Badlands|mapid=1418|x=13.1|y=39.2|era=1|note=Collect 5 Rock Elemental Shard from Lesser Rock Elemental
turnin|Study of the Elements: Rock|qid=710|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=25.7|y=44.9
accept|Study of the Elements: Rock|qid=711|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=25.7|y=44.9
complete|Coyote Thieves|qid=1419|map=Badlands|mapid=1418|x=28.2|y=47.6|era=1|note=The Elder Crag Coyotes and Giant Buzzards roam the basin south of the The Dustbowl. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the Badlands: give them a wide berth. Careful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time. The Buzzards (37) you kill later for Rigglefuzz's wings drop gizzards too, more rarely. Careful: Zaricotl (55, a rare buzzard) circles over the Badlands too: if you see him, keep away. Collect 30 Coyote Jawbone from Crag Coyote
complete|Badlands Reagent Run|qid=2258|map=Badlands|mapid=1418|x=28.2|y=47.6|era=1|note=Collect 10 Crag Coyote Fang from Elder Crag Coyote; Collect 5 Buzzard Gizzard from Wayward Buzzard
complete|Study of the Elements: Rock|qid=711|map=Badlands|mapid=1418|x=40.4|y=77.1|era=1|note=South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of Agmond's End; each one drops a slab. Every rock elemental can drop Jarkal Mossmeld's Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too. Collect 3 Large Stone Slab from Rock Elemental
complete|Badlands Reagent Run|qid=2258|map=Badlands|mapid=1418|x=40.4|y=75.8|era=1|note=Collect 5 Rock Elemental Shard from Rock Elemental
accept|Solution to Doom|qid=709|npc=Theldurin the Lost|map=Badlands|mapid=1418|x=51|y=76.9|note=Theldurin sits among the dwarven ruins at Agmond's End, just east of the elementals. His tablet lies just inside Uldaman's cave mouth, beside level 38 elites: a quest for a group.
complete|Indurium|qid=1108|map=Badlands|mapid=1418|x=51.2|y=71.7|era=1|note=The Stonevault troggs dig around the cave mouths south of the Valley of Fangs, on the way north from Agmond's End; the Bonesnappers and Shamans drop the flakes. The Buzzards for Rigglefuzz's wings circle the hills between the Valley of Fangs and Agmond's End. Collect 10 Indurium Flake from Stonevault Bonesnapper
complete|Barbecued Buzzard Wings|qid=703|map=Badlands|mapid=1418|x=50.1|y=77.9|era=1|note=Collect 4 Buzzard Wing from Buzzard
turnin|Barbecued Buzzard Wings|qid=703|npc=Rigglefuzz|map=Badlands|mapid=1418|x=42.3|y=53.1|note=The road north to Uldaman runs through the Valley of Fangs: Rigglefuzz and Martek the Exiled take the wings and the flakes on the way.
turnin|Indurium|qid=1108|npc=Martek the Exiled|map=Badlands|mapid=1418|x=42.2|y=53
accept|News for Fizzle|qid=1137|npc=Martek the Exiled|map=Badlands|mapid=1418|x=42.2|y=53|note=for Fizzle at the Mirage Raceway, on the way from Freewind Post to Tanaris around level 43
complete|Solution to Doom|qid=709|map=Badlands|mapid=1418|x=39.2|y=19.1|era=1|note=Keep north on the road to Uldaman's entrance, in the north of the Badlands: the chest lies just inside the cave mouth. Magregan Deepshadow and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together. Collect Tablet of Ryun'eh from Ancient Chest: Below ground
turnin|Solution to Doom|qid=709|npc=Theldurin the Lost|map=Badlands|mapid=1418|x=51.1|y=76.6|note=Head back south down the road, past the Valley of Fangs.
accept|To the Undercity for Yagyin's Digest|qid=728|npc=Theldurin the Lost|map=Badlands|mapid=1418|x=51.1|y=76.6
turnin|Study of the Elements: Rock|qid=711|npc=Lotwil Veriatus|map=Badlands|mapid=1418|x=26.1|y=45.8|note=North-west across the basin to Lotwil Veriatus's camp. Short of Jarkal's shards? The Lesser Rock Elementals (37) on the flats west of the camp drop them about one kill in five.
note|Lotwil Veriatus's next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it.
complete|Badlands Reagent Run|qid=2258|map=Badlands|mapid=1418|x=23.5|y=45.5|era=1|note=Collect 5 Rock Elemental Shard from Lesser Rock Elemental
turnin|Coyote Thieves|qid=1419|npc=Neeka Bloodscar|map=Badlands|mapid=1418|x=6.5|y=47.4|note=Head west back to Kargath. Neeka Bloodscar stands on Kargath's upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart.
turnin|Badlands Reagent Run|qid=2258|npc=Jarkal Mossmeld|map=Badlands|mapid=1418|x=2.4|y=46.2|note=Jarkal Mossmeld, inside
note|The next guide flies from Kargath to Grom'gol; Warriors, Paladins, Rogues, Priests, Mages and Warlocks go by the Undercity first, for their training and Genavie Callow.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_40_50_01_STRANGLETHORN_VALE|title=Stranglethorn Vale & Swamp of Sorrows|bracket=30-40|faction=Horde|levels=39-42|zone=Stranglethorn Vale|confidence=external|source=polestar|next=HP_HORDE_40_50_01B_RIVERGLADES
fly|Undercity|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK|note=Your level 40 training is in the Undercity: fly there from Kargath, train, and take the zeppelin from the towers outside the city to Grom'gol.
turnin|To Steal From Thieves|qid=1164|npc=Genavie Callow|map=Undercity|mapid=1458|x=63.9|y=49.4|note=Genavie Callow stands beside the flight master you land at: the Dabyrie heads from the Arathi Highlands. Genavie Callow, beside the flight master|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK
train|Train at your class trainer|map=Undercity|mapid=1458|x=83.9|y=72.1|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK
note|Skeletal horses: Zachariah Post, beside Velma Warnam in Brill.|race=Scourge|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is Velma Warnam in Brill, a short ride north of the zeppelin towers, with Zachariah Post's skeletal horses (20 gold each) beside her. Ride back to the towers for the Grom'gol zeppelin.
goto|Zeppelin to Grom'gol|map=Tirisfal Glades|mapid=1420|x=61.8|y=59.2|era=1|radius=30|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK
goto|Kargath flight master|map=Badlands|mapid=1418|x=4.1|y=44.9|era=1|radius=30|class=HUNTER,SHAMAN,DRUID
fly|Grom'gol|class=HUNTER,SHAMAN,DRUID
home|Grom'gol Base Camp|npc=Innkeeper Thulbek|map=Stranglethorn Vale|mapid=1434|x=31.4|y=29.7|note=Innkeeper Thulbek, by the flight master: hearth back here after the trainer trip at 40
turnin|The Troll Witchdoctor|qid=1240|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
accept|The Gurubashi Legends of Old|qid=95748|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7|note=Kin'weelay: the legend lies in Zul'Kunda, where this guide goes for Gan'zulah
accept|Marg Speaks|qid=1261|npc=Bubbling Cauldron|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.5|why=Starts at an object: Bubbling Cauldron|note=the Bubbling Cauldron beside Kin'weelay: Marg Speaks, for Nazeer Bloodpike in Brackenwall Village on the Dustwallow guide, where the crabs drop the pendant
accept|Split Bone Necklace|qid=598|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7|note=Kin'weelay: Split Bone Necklace, the trophy skulls stand in the Skullsplitter ruins, on this guide's second loop
accept|Grim Message|qid=2932|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8|note=Nimboya: Grim Message, for the Hinterlands, around level 48
complete|Mok'thardin's Enchantment|qid=572|map=Stranglethorn Vale|mapid=1434|x=33|y=36.5|era=1|note=The Jungle Stalkers (40-41) hunt the coast south of Grom'gol. They are well above you: pull one at a time and rest between fights. Careful: Tethis, a level 43 elite raptor, roams among the stalkers: leave him for Raptor Mastery's group step. Collect 10 Jungle Stalker Feather from Jungle Stalker
turnin|Mok'thardin's Enchantment|qid=572|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1
accept|Mok'thardin's Enchantment|qid=571|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1
goto|Grom'gol flight master|map=Stranglethorn Vale|mapid=1434|x=32.5|y=29.3|era=1|radius=30
fly|Booty Bay
turnin|Some Assembly Required|qid=577|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Drizzlik's shop is in the building east of the inn. Drizzlik: the Snapjaw skins gathered earlier; inside
accept|Excelsior|qid=628|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Gringer, the flight master, waits on Booty Bay's upper deck. The quest givers stand on the boardwalks around the harbour and in the inn. Drizzlik: the Elder Saltwater Crocolisk suns on the coast between Zul'Kunda and Grom'gol, later on this loop
turnin|Hostile Takeover|qid=213|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok stands upstairs, beside the flight master. Kebok: the Tumbled Crystals from the earlier Stranglethorn guide
accept|Skullsplitter Tusks|qid=209|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, upstairs, has his next errand now: the Skullsplitter tusks come from the trolls of Zul'Mamwe, later on this loop. Kebok, upstairs
turnin|Goblin Sponsorship|qid=1180|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5|note=Wharfmaster Lozgil, on the docks: Gazlowe's letter, if you carry it
accept|Goblin Sponsorship|qid=1181|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5
accept|Twice Misplaced Trust|qid=97332|npc=Wharfmaster Lozgil|map=Stranglethorn Vale|mapid=1434|x=26.3|y=73.5|note=Wharfmaster Lozgil: Twice Misplaced Trust, after Zimmix's rescue; the package goes to Wharfmaster Whizzbuzz at Powderfuse Port, in the Riverglades guide
accept|Scaring Shaky|qid=606|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor
turnin|Goblin Sponsorship|qid=1181|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz, on the balcony beside MacKinley
accept|Goblin Sponsorship|qid=1182|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz: Cozzle's footlocker is in his house by Lake Nazferiti, on your way north to Nesingwary
turnin|Sunken Treasure|qid=669|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9
accept|Zanzil's Secret|qid=621|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Inside
accept|Venture Company Mining|qid=600|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2
accept|Akiris by the Bundle|qid=617|npc=Privateer Bloads|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.8
note|Sell and repair|map=Stranglethorn Vale|mapid=1434|x=27.4|y=77.5
accept|The Bloodsail Buccaneers|qid=595|npc=First Mate Crazz|map=Stranglethorn Vale|mapid=1434|x=28|y=76.2
turnin|The Bloodsail Buccaneers|qid=595|npc=Bloodsail Correspondence|map=Stranglethorn Vale|mapid=1434|x=27.2|y=69.5|note=Leave town by the tunnel; the note lies in the pirates' cove just north of Booty Bay.
accept|The Bloodsail Buccaneers|qid=597|npc=Bloodsail Correspondence|map=Stranglethorn Vale|mapid=1434|x=27.2|y=69.5|why=Starts at an object: Bloodsail Correspondence
turnin|The Bloodsail Buccaneers|qid=597|npc=First Mate Crazz|map=Stranglethorn Vale|mapid=1434|x=28|y=76.2
accept|The Bloodsail Buccaneers|qid=599|npc=First Mate Crazz|map=Stranglethorn Vale|mapid=1434|x=28|y=76.2
turnin|The Bloodsail Buccaneers|qid=599|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9
complete|Mok'thardin's Enchantment|qid=571|map=Stranglethorn Vale|mapid=1434|x=33|y=66.1|era=1|note=The gorillas roam the valley around Unbagwa. The elders drop the giblets; any of them can drop a fang: if you will take Stranglethorn Fever with a group, keep ten for Unbagwa, whose Mokk (44) waits for your Stranglethorn stop at about 45. Careful: the Elder Mistvale Gorillas (40-41) stand close together in the valley: pull one at a time. Collect Aged Gorilla Sinew from Elder Mistvale Gorilla
complete|Scaring Shaky|qid=606|map=Stranglethorn Vale|mapid=1434|x=33|y=66.1|era=1|note=Collect 5 Mistvale Giblets from Elder Mistvale Gorilla
complete|Scaring Shaky|qid=606|map=Stranglethorn Vale|mapid=1434|x=33|y=66.1|era=1|note=Collect 5 Mistvale Giblets
complete|Mok'thardin's Enchantment|qid=571|map=Stranglethorn Vale|mapid=1434|x=33|y=66.1|era=1|note=Look for lone level 40 elders in this same camp for the sinew and giblets. Leave level 41 gorillas alone; don't stay just for extra fangs. Collect Aged Gorilla Sinew
complete|Scaring Shaky|qid=606|map=Stranglethorn Vale|mapid=1434|x=33|y=66.1|era=1|note=Collect 5 Mistvale Giblets
complete|Venture Company Mining|qid=600|map=Stranglethorn Vale|mapid=1434|x=42|y=46.3|era=1|note=Further north, the goblins of the Venture Co. dig at the mine east of the road; miners, foremen, surveyors and tinkerers all drop the crystals. Careful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp. Collect 10 Singing Blue Crystal from Venture Co. Strip Miner
complete|Panther Mastery|qid=192|map=Stranglethorn Vale|mapid=1434|x=41.3|y=34.8|era=1|note=Panther Mastery is still open: the Shadowmaw Panthers (37-38) stalk the jungle north of the mine, towards the Mosh'Ogg hills. They use Sneak, so they show only when you are close: pull them one at a time, and leave the Elder Shadowmaw Panthers (42-43) alone. Kill 10 Shadowmaw Panther
turnin|Mok'thardin's Enchantment|qid=571|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1
accept|Mok'thardin's Enchantment|qid=573|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1
complete|Raptor Mastery|qid=195|map=Stranglethorn Vale|mapid=1434|x=32.4|y=23.2|era=1|note=Raptor Mastery is still open: the Lashtail Raptors (35-36) hunt the jungle between Grom'gol and Nesingwary's camp, on your way north. Kill 10 Lashtail Raptor
note|Collect Cozzle's Key from Foreman Cozzle|map=Stranglethorn Vale|mapid=1434|x=42.6|y=18.4|era=1|note=On the way north, a short way east of the road: Foreman Cozzle's house stands on the north shore of Lake Nazferiti. Foreman Cozzle (38) carries the key to his footlocker, inside the house; the Venture Co. Agents (39) stand in and around it: pull them one at a time. Then on north-west to Nesingwary's camp.
complete|Goblin Sponsorship|qid=1182|map=Stranglethorn Vale|mapid=1434|x=43.3|y=20.4|era=1|note=Collect Fuel Regulator Blueprints from Cozzle's Footlocker: Cozzle's Footlocker, inside the house
turnin|Raptor Mastery|qid=195|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9|note=Head north up the road; the hunters camp on the hill above the river.
accept|Raptor Mastery|qid=196|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
turnin|Panther Mastery|qid=192|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
complete|Tiger Mastery|qid=188|map=Stranglethorn Vale|mapid=1434|x=31.8|y=16.4|era=1|note=Sin'Dall, the tiger Ajeck Rouack sent you after on your last visit, prowls the hilltop just south-west of the camp. Collect Paw of Sin'Dall from Sin'Dall
turnin|Tiger Mastery|qid=188|npc=Ajeck Rouack|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Panther Mastery|qid=193|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
accept|Welcome to the Jungle|qid=583|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.
turnin|Welcome to the Jungle|qid=583|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|The Green Hills of Stranglethorn|qid=338|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=Barnil Stonepot collects the pages of The Green Hills of Stranglethorn: the trolls of the vale drop them now and then. Take his quest; each chapter he takes once you have all its pages.
accept|Chapter I|qid=339|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=Barnil Stonepot: every page of chapter I is in your bags
turnin|Chapter I|qid=339|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
accept|Chapter II|qid=340|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=Barnil Stonepot: every page of chapter II is in your bags
turnin|Chapter II|qid=340|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
accept|Chapter III|qid=341|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=Barnil Stonepot: every page of chapter III is in your bags
turnin|Chapter III|qid=341|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
accept|Chapter IV|qid=342|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=Barnil Stonepot: every page of chapter IV is in your bags
turnin|Chapter IV|qid=342|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5
turnin|The Green Hills of Stranglethorn|qid=338|npc=Barnil Stonepot|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.5|note=Barnil Stonepot: the four chapters
complete|Bloodscalp Clan Heads|qid=584|map=Stranglethorn Vale|mapid=1434|x=23.4|y=8.1|era=1|note=West of the expedition, the Bloodscalp chiefs Gan'zulah and Nezzliok the Dire stand together in the ruins of Zul'Kunda. Clear their guards first, then pull them. On the coast between Zul'Kunda and Grom'gol an Elder Saltwater Crocolisk (level 38 elite) shares the spawns of the ordinary crocolisks: kill it if it is up and take its skin for Drizzlik. Collect Gan'zulah's Head from Gan'zulah; Collect Nezzliok's Head from Nezzliok the Dire
complete|The Gurubashi Legends of Old|qid=95748|map=Stranglethorn Vale|mapid=1434|x=23|y=12|era=1|note=Collect The Third Troll Legend from Fall of Gurubashi: from the Fall of Gurubashi, in the ruins
complete|Excelsior|qid=628|map=Stranglethorn Vale|mapid=1434|x=29.3|y=22.3|era=1|note=Collect Elder Crocolisk Skin from Elder Saltwater Crocolisk
turnin|Bloodscalp Clan Heads|qid=584|npc=Bubbling Cauldron|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.5|note=the Bubbling Cauldron, beside Nimboya
turnin|The Gurubashi Legends of Old|qid=95748|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
accept|Speaking with Nezzliok|qid=585|npc=Bubbling Cauldron|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.5|why=Starts at an object: Bubbling Cauldron
accept|Split Bone Necklace|qid=598|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7|note=Kin'weelay, if you didn't take it on the first stop: the trophy skulls stand in the Skullsplitter ruins, later on this loop
accept|Locating the Lost City|qid=95770|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7|note=Kin'weelay: the cavern entrance under the Vile Reef, west of the camp
train|Train at your class trainer|npc=Kildar|map=Orgrimmar|mapid=1454|x=69.2|y=13.1|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the Riverglades after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to Orgrimmar: Kildar teaches Orcs in the Valley of Honor, by Ogunaro Wolfrunner's kennel (wolves 20 gold each). Then hearth back to Grom'gol, or take the zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the Feralas guide passes Orgrimmar again at about 45. Kildar, riding trainer|race=Orc|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
train|Train at your class trainer|npc=Xar'Ti|map=Durotar|mapid=1411|x=55.2|y=75.5|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the Riverglades after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to Orgrimmar and go south down the Durotar road to Sen'jin Village: Xar'Ti teaches Trolls there, with Zjolnir's raptors (20 gold each). Then hearth back to Grom'gol, or take the zeppelin from Orgrimmar if your hearthstone is cooling down. Short of gold? Skip this step: the Feralas guide passes Orgrimmar again at about 45. Xar'Ti, riding trainer|race=Troll|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
train|Train at your class trainer|npc=Kar Stormsinger|map=Mulgore|mapid=1412|x=46.8|y=61.9|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the Riverglades after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to Orgrimmar, fly to Thunder Bluff and ride down to Bloodhoof Village: Kar Stormsinger teaches Tauren there, with Harb Clawhoof's kodos (20 gold each). Then hearth back to Grom'gol, or fly back to Orgrimmar for the Grom'gol zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the Feralas guide passes Thunder Bluff again at about 45. Kar Stormsinger, riding trainer|race=Tauren
train|Train at your class trainer|npc=Genn Fairweather|map=Zephras Isle|mapid=2521|x=53.8|y=81.3|note=Riding needs level 40 and costs 100 gold; learning it gives you a Galestrider, and the Riverglades after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to Orgrimmar and fly to Thunder Bluff: the skyboat to Zephras Isle leaves the cliffs south of Skywatcher Plateau, north of Thunder Bluff, about every five minutes, and Genn Fairweather teaches Skyborne at the Fairweather Stables in Valanaar. Then hearth back to Grom'gol, or go back to Orgrimmar for the Grom'gol zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the Feralas guide passes Orgrimmar again at about 45. Genn Fairweather, riding trainer, at the Fairweather Stables in Valanaar|race=Skyborne|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
train|Train at your class trainer|npc=Velma Warnam|map=Tirisfal Glades|mapid=1420|x=60|y=52.5|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the Riverglades after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to the Undercity's towers: Velma Warnam teaches the Forsaken in Brill, a short ride north, with Zachariah Post's skeletal horses (20 gold each). Then hearth back to Grom'gol, or take the zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the Feralas & Tanaris guide passes the Undercity again at about 45. Velma Warnam, riding trainer|race=Scourge|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
note|Felsteed: Zevrost in Orgrimmar, then Strahad Farsan in Ratchet, on the Feralas guide's Orgrimmar stop.|class=WARLOCK|note=Warlocks don't buy riding: your mount is the Felsteed, from your class quest. Zevrost in Orgrimmar's Cleft of Shadow starts it and Strahad Farsan in Ratchet teaches it, both on the Feralas guide's Orgrimmar stop at about 45.
complete|Locating the Lost City|qid=95770|map=Stranglethorn Vale|mapid=1434|x=21.8|y=27.6|era=1|note=Locating the Lost City: west of Grom'gol, swim out over the Vile Reef and dive to the cavern entrance in the reef; the quest completes as you find it. Leave the cavern for now: the jungle stalkers are south along the coast. Find the Drowned City Entrance: the Drowned City's entrance, underwater
complete|Raptor Mastery|qid=196|map=Stranglethorn Vale|mapid=1434|x=27.3|y=43.4|era=1|note=The stalker raptors hunt the jungle south of Grom'gol, out towards the west coast. Careful: the Jungle Stalkers (40-41) are thick here: pull one at a time and rest between fights. Kill 10 Jungle Stalker
note|The naga explorers on the coast south of here (43-44) are for Bloads and Mok'thardin: keep both quests for your Stranglethorn stop at about 45.
turnin|Scaring Shaky|qid=606|npc="Shaky" Phillipe|map=Stranglethorn Vale|mapid=1434|x=26.8|y=73.6|note=Head south to Booty Bay. Shaky Phillipe waits on the docks.
accept|Return to MacKinley|qid=607|npc="Shaky" Phillipe|map=Stranglethorn Vale|mapid=1434|x=26.8|y=73.6
turnin|Venture Company Mining|qid=600|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=Inside
turnin|Goblin Sponsorship|qid=1182|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz, on the balcony
accept|Goblin Sponsorship|qid=1183|npc=Baron Revilgaz|map=Stranglethorn Vale|mapid=1434|x=27.2|y=76.9|note=Baron Revilgaz: for Pozzik at the Mirage Raceway, on the Feralas & Tanaris guide's way
accept|Skullsplitter Tusks|qid=209|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, upstairs: the tusks come from the Skullsplitters, later on this loop
turnin|Return to MacKinley|qid=607|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor
accept|Voodoo Dues|qid=609|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note=MacKinley: keep it, the ghost pirates (43-44) wait for your Stranglethorn stop at about 45
turnin|Excelsior|qid=628|npc=Drizzlik|map=Stranglethorn Vale|mapid=1434|x=28.2|y=77.5|note=Drizzlik, inside: the Elder Crocolisk Skin
accept|Keep An Eye Out|qid=576|npc=Dizzy One-Eye|map=Stranglethorn Vale|mapid=1434|x=28.5|y=75.9|note=Dizzy One-Eye: keep it for the Wild Shore at about 45
accept|The Bloodsail Buccaneers|qid=604|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9|note=Fleet Master Seahorn: keep it for the Wild Shore at about 45
accept|Up to Snuff|qid=587|npc=Deeg|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.3|note=Deeg, on the top floor: keep it for the Wild Shore at about 45
note|Sell and repair|map=Stranglethorn Vale|mapid=1434|x=27.4|y=77.5
accept|Whiskey Slim's Lost Grog|qid=580|npc=Whiskey Slim|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.4|note=Whiskey Slim, in the inn, and "Sea Wolf" MacKinley, on the top floor, offer these quests from level 40: pick them up now. Under 40, the Feralas & Tanaris guide's Booty Bay stop offers them again. Whiskey Slim, in the inn: his bottles wash up on the Hinterlands coast, around level 48
accept|Stoley's Debt|qid=2872|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note=MacKinley, on the top floor: Stoley's Debt, for Stoley in Tanaris
accept|Stranglethorn Fever|qid=348|npc=Fin Fizracket|map=Stranglethorn Vale|mapid=1434|x=27.6|y=76.7|note=Group quest: Stranglethorn Fever ends at Witch Doctor Unbagwa in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then Mokk the Savage (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along. Fin Fizracket, beside the inn: Unbagwa's part on the Feralas guide's Grom'gol stop
note|Collect Cortello's Riddle|map=Stranglethorn Vale|mapid=1434|x=29.2|y=88.3|era=1|note=The scroll, Cortello's Riddle, lies on the decks of the three ships off the Wild Shore, crewed by pirates of 42-45 who come in pairs, with captains of 45-48: take it with a group. Its chain runs on through the Swamp of Sorrows, Dustwallow Marsh and the Hinterlands.
accept|Cortello's Riddle|qid=624|note=for a later stop in the Swamp of Sorrows
goto|Booty Bay flight master|map=Stranglethorn Vale|mapid=1434|x=26.8|y=77|era=1|radius=30|note=Fly back to Grom'gol: Zul'Mamwe's Skullsplitters are just east of it.
fly|Grom'gol
complete|Skullsplitter Tusks|qid=209|map=Stranglethorn Vale|mapid=1434|x=45.1|y=34.1|era=1|note=The warriors in the northern ruins (39-40) drop both tusks and necklaces. Pull from the edge; leave the chief and his two guards to the south alone. Collect 18 Skullsplitter Tusk
complete|Split Bone Necklace|qid=598|map=Stranglethorn Vale|mapid=1434|x=45.1|y=34.1|era=1|note=Collect 25 Split Bone Necklace
complete|Speaking with Nezzliok|qid=585|map=Stranglethorn Vale|mapid=1434|x=47.6|y=39.5|era=1|note=Look for the trophy skulls in the small ruins north of Zul'Mamwe's warriors. The last skulls are in the ruins a short walk west, on the way back to Grom'gol. Collect Zul'Mamwe Trophy from Zul'Mamwe Trophy Skulls; Collect Balia'mah Trophy from Balia'mah Trophy Skulls; Collect Ziata'jai Trophy from Ziata'jai Trophy Skulls
turnin|Split Bone Necklace|qid=598|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7|note=Head west to Grom'gol.
turnin|Locating the Lost City|qid=95770|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
turnin|Split Bone Necklace|qid=598|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
turnin|Locating the Lost City|qid=95770|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
turnin|Speaking with Nezzliok|qid=585|npc=Bubbling Cauldron|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.5
accept|Report to Rog'mar|qid=95141|npc=Commander Aggro'gosh|map=Stranglethorn Vale|mapid=1434|x=32.1|y=28.8|note=Commander Aggro'gosh: for Krom'rosh in Rog'mar, the Riverglades' Horde fort, in the next guide
note|Keep Mok'thardin's Enchantment, Zanzil's Secret and Kebok's tusks: the Skullsplitter chief, Zanzil's camps, the naga coast and Booty Bay come on your Stranglethorn stop at about 45, after the Riverglades.
goto|Nesingwary's Expedition|map=Stranglethorn Vale|mapid=1434|x=35.7|y=10.8|era=1|radius=30
turnin|Raptor Mastery|qid=196|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9|note=Head north up the road to the hunters' camp.
accept|Raptor Mastery|qid=197|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
complete|Raptor Mastery|qid=197|map=Stranglethorn Vale|mapid=1434|x=31.5|y=41.2|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Tethis is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone. Collect Talon of Tethis from Tethis
complete|Panther Mastery|qid=193|map=Stranglethorn Vale|mapid=1434|x=49.4|y=24|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Bhag'thera is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone. Collect Fang of Bhag'thera from Bhag'thera
turnin|Panther Mastery|qid=193|npc=Sir S. J. Erlgadin|map=Stranglethorn Vale|mapid=1434|x=35.5|y=10.6
turnin|Raptor Mastery|qid=197|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
accept|Big Game Hunter|qid=208|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
complete|Big Game Hunter|qid=208|map=Stranglethorn Vale|mapid=1434|x=38.2|y=35.6|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. King Bangalash is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone. Careful: Tigers and stealthed shadowmaw panthers roam close to him. Clear them before you pull him. When he is pulled, King Bangalash calls for help from creatures within 20 yd. Collect Head of Bangalash from King Bangalash
turnin|Big Game Hunter|qid=208|npc=Hemet Nesingwary|map=Stranglethorn Vale|mapid=1434|x=35.6|y=10.9
goto|Deathstalker Zraedus|map=Duskwood|mapid=1431|x=87.8|y=35.6|era=1|radius=30
accept|Nothing But The Truth|qid=1372|npc=Deathstalker Zraedus|map=Duskwood|mapid=1431|x=87.7|y=35.7
turnin|Nothing But The Truth|qid=1372|npc=Apothecary Faustin|map=Duskwood|mapid=1431|x=87.4|y=35.3
goto|Magtoor|map=Swamp of Sorrows|mapid=1435|x=26|y=31.4|era=1|radius=30
accept|Draenethyst Crystals|qid=1389|npc=Magtoor|map=Swamp of Sorrows|mapid=1435|x=26.1|y=31.3|note=Follow the road east from Duskwood through Deadwind Pass into the swamp. Magtoor waits at the Harborage, the draenei camp just off the road where it comes in from Deadwind Pass.
accept|Lack of Surplus|qid=698|npc=Dar|map=Swamp of Sorrows|mapid=1435|x=44.8|y=56.9|note=Head east to Stonard, in the reeds south of the road. Dar, inside
accept|Fresh Meat|qid=1430|npc=Dar|map=Swamp of Sorrows|mapid=1435|x=44.8|y=56.9|note=Dar, inside
note|Get the flight path at Stonard|npc=Breyk|map=Swamp of Sorrows|mapid=1435|x=45.9|y=54.8
turnin|Report to Helgrum|qid=1420|npc=Helgrum the Swift|map=Swamp of Sorrows|mapid=1435|x=47.7|y=55.1|note=Helgrum the Swift, upstairs
accept|Pool of Tears|qid=1424|npc=Fel'zerul|map=Swamp of Sorrows|mapid=1435|x=47.8|y=54.9|note=Fel'zerul, on the top floor
complete|Lack of Surplus|qid=698|map=Swamp of Sorrows|mapid=1435|x=53.6|y=56|era=1|note=The crocolisks wallow in the pools around Galen Goodward's camp and south towards Stonard; about one in four drops a flank. Collect 8 Unprepared Sawtooth Flank from Sawtooth Snapper
note|Kill Noboru the Cudgel|map=Swamp of Sorrows|mapid=1435|x=54.9|y=34.1|era=1|note=Noboru wanders the clearing south-west of the Fallow Sanctuary; his cudgel starts a quest.
note|Collect Noboru's Cudgel from Noboru the Cudgel|map=Swamp of Sorrows|mapid=1435|x=54.9|y=34.1|era=1
accept|Noboru the Cudgel|qid=1392
complete|Draenethyst Crystals|qid=1389|map=Swamp of Sorrows|mapid=1435|x=56.1|y=30.9|era=1|note=Head north-east to the Fallow Sanctuary. The crystals stand along the way up to Galen Goodward's cage. Collect 6 Draenethyst Crystal from Draenethyst Crystals
accept|Galen's Escape|qid=1393|npc=Galen Goodward|map=Swamp of Sorrows|mapid=1435|x=65.3|y=18.3|note=Galen Goodward is held in the Fallow Sanctuary in the swamp's north-east. Free him and follow him out, fighting off the swamp creatures that chase him.
complete|Galen's Escape|qid=1393|note=Escort Galen out of the Fallow Sanctuary.
turnin|Galen's Escape|qid=1393|npc=Galen's Strongbox|map=Swamp of Sorrows|mapid=1435|x=47.9|y=39.8|note=His strongbox waits at his old camp north of Stonard, on the way back west.
turnin|Noboru the Cudgel|qid=1392|npc=Magtoor|map=Swamp of Sorrows|mapid=1435|x=26.1|y=31.6|note=Head west along the road to the draenei camp at the Harborage, near the way in from Deadwind Pass.
turnin|Draenethyst Crystals|qid=1389|npc=Magtoor|map=Swamp of Sorrows|mapid=1435|x=26.1|y=31.6
complete|Pool of Tears|qid=1424|map=Swamp of Sorrows|mapid=1435|x=62.3|y=53|era=1|note=Back east along the road, past Stonard: the Atal'ai artifacts lie in the water and on the banks of the Pool of Tears. Only Sawfin Frenzies (38-40) swim there. Collect 10 Atal'ai Artifact
turnin|Lack of Surplus|qid=698|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.1|y=80.8|note=Follow the road south-east to the small Horde post on the shore: Tok'Kar takes the crocolisk flanks, and Katar stands beside him.
accept|Lack of Surplus|qid=699|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.1|y=80.8
complete|Lack of Surplus|qid=699|map=Swamp of Sorrows|mapid=1435|x=83.8|y=95.4|era=1|note=The Sawtooth Snappers (41-42) line the strand south of the post; nearly every one drops a claw. Leave the murlocs further along the shore for your next swamp visit. Careful: a Methuselah Crab (level 60) walks the south-east strand: give it a wide berth. Collect 6 Sawtooth Snapper Claw from Sawtooth Snapper
turnin|Lack of Surplus|qid=699|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.1|y=81.2
accept|Threat From the Sea|qid=1422|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.1|y=81.2
turnin|Threat From the Sea|qid=1422|npc=Katar|map=Swamp of Sorrows|mapid=1435|x=83.5|y=80.5
accept|Threat From the Sea|qid=1426|npc=Katar|map=Swamp of Sorrows|mapid=1435|x=83.5|y=80.5|note=Katar: the murlocs (41-44) wait for your next swamp visit
turnin|Pool of Tears|qid=1424|npc=Fel'zerul|map=Swamp of Sorrows|mapid=1435|x=48|y=55.1|note=Back north-west along the road to Stonard: Fel'zerul, on the top floor, takes the artifacts. Fresh Meat's crawlers and Katar's murlocs wait for your next swamp visit. Fel'zerul, on the top floor
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_40_50_01B_RIVERGLADES|title=Riverglades|bracket=40-50|faction=Horde|levels=41-44|zone=Riverglades|confidence=external|source=polestar|next=HP_HORDE_40_50_02_FERALAS
goto|Stonard flight master|map=Swamp of Sorrows|mapid=1435|x=46.1|y=54.7|radius=30|note=The Riverglades lie south of the Badlands. Fly from Stonard to Kargath: the way down into the zone starts there.
fly|Kargath
goto|Into the Riverglades|map=Badlands|mapid=1418|x=55|y=93|radius=30|note=New in Forever: this guide follows what players did in the Riverglades. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step. From Kargath, ride south-east across the Badlands to the zone's southern edge: the pass of Twilight's Shroud leads down into the Riverglades. Rog'mar, the Horde's fort, stands in the middle of the zone, east along the valley.
goto|Riverglades|map=Riverglades|mapid=2548|x=32|y=29.9|radius=30
fly|Freewind Post|note=New in Forever: this guide follows what players did in the Riverglades. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step. The Riverglades lie across the sea from Tanaris: a goblin boat sails from Steamwheedle Port, north-east of Gadgetzan, to Powderfuse Port. Fly to Freewind Post in Thousand Needles and head south-east through the Shimmering Flats to Gadgetzan. (If you already know Kargath in the Badlands, the way in through Twilight's Shroud works too.)
note|Get the flight path at Gadgetzan|npc=Bulkrek Ragefist|map=Tanaris|mapid=1446|x=51.6|y=25.4|note=Learn Gadgetzan's flight path: it saves the ride next time.
goto|Boat to Powderfuse Port|map=Tanaris|mapid=1446|x=67.6|y=23.1|radius=30|note=Steamwheedle Port is on the coast north-east of Gadgetzan: wait on the pier for the goblin boat to Powderfuse Port.
accept|Frazzlespark's Crate|qid=95062|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=New in Forever: if a step is wrong, tell us on Polestar's Discord or GitHub and name the step. Friz Frazzlespark keeps a stall at the west end of the docks. The port's other jobs are for later in this guide: this crate goes to the Horde's fort. Frazzlespark's Crate: for Krom'rosh in Rog'mar
accept|Gaseous Gold|qid=96063|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6|note=West up the road from the port: Sleebo Fizzlespout has his workshop on the hill. The gas vents are in the marsh south-west of it, on your first hunt for Neza Bloodsnout. Gaseous Gold
accept|Feathers for Fletching|qid=96107|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8|note=West to Rog'mar, the Horde's fort in the middle of the zone. Neza Bloodsnout stands on its east side, Kreza Darkthorn and Krom'rosh in the middle with Grakna, the wind rider master; Innkeeper Toka and Tan'jani on the west side. Neza Bloodsnout: Feathers for Fletching
accept|Borrowed Blades|qid=93788|npc=Kreza Darkthorn|map=Riverglades|mapid=2548|x=59.8|y=46|note=Kreza Darkthorn: Borrowed Blades
turnin|Report to Rog'mar|qid=95141|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6|note=Krom'rosh: Aggro'gosh's report from Grom'gol, if you carry it
accept|A Message in Blood|qid=93786|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6|note=A Message in Blood
accept|Food for the Taking|qid=93787|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6|note=Food for the Taking
note|Get the flight path at Rog'mar|npc=Grakna|map=Riverglades|mapid=2548|x=59.5|y=45
home|Rog'mar|npc=Innkeeper Toka|map=Riverglades|mapid=2548|x=58|y=45.1
accept|Fetch 'n' Fletch|qid=95951|npc=Tan'jani|map=Riverglades|mapid=2548|x=58|y=45.3|note=Tan'jani: Fetch 'n' Fletch
accept|On the Other Side|qid=95033|npc=Tan'jani|map=Riverglades|mapid=2548|x=58|y=45.3|note=Tan'jani: On the Other Side, for Witch Doctor Uzer'i at Camp Mojache in the Feralas guide
turnin|Frazzlespark's Crate|qid=95062|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6|note=Frazzlespark's crate from the port goes to Krom'rosh, in the middle of the fort.
accept|Gaseous Gold|qid=96063|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6|note=East of Rog'mar, on the hill above the road to Powderfuse Port: Sleebo Fizzlespout has his workshop there. The gas vents are in the marsh south-west of it, on your first hunt for Neza Bloodsnout. Gaseous Gold
complete|Feathers for Fletching|qid=96107|map=Riverglades|mapid=2548|x=68|y=47.2|note=South-east of Rog'mar the plains run down to Terral's Watch. The Low Plains Buzzards circle everywhere; a picked carcass lies in the grass (its skull starts A Feast for Buzzards), and the marsh vents are just past it. Collect 6 Plains Buzzard Feather from Low Plains Buzzard
accept|A Feast for Buzzards|qid=96103|npc=Picked Carcass|map=Riverglades|mapid=2548|x=61.7|y=58.8|note=Picked Carcass: A Feast for Buzzards
complete|Gaseous Gold|qid=96063|map=Riverglades|mapid=2548|x=62.2|y=58.9|note=Collect 8 Marsh Gas Vial
turnin|Gaseous Gold|qid=96063|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6|note=North-east to the workshop. Sleebo Fizzlespout's stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten.
accept|Rock 'em and Sock 'em|qid=96067|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6|note=Rock 'em and Sock 'em
complete|Rock 'em and Sock 'em|qid=96067|map=Riverglades|mapid=2548|x=68.2|y=48.6|note=Fight G45-B4G in a stress test of Sleebo's engine.: the stress test: beat G45-B4G beside the workshop
turnin|Rock 'em and Sock 'em|qid=96067|npc=Sleebo Fizzlespout|map=Riverglades|mapid=2548|x=68.1|y=48.6
turnin|Feathers for Fletching|qid=96107|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8|note=West back to Rog'mar's east side.
accept|Poison Tips|qid=96108|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8|note=Poison Tips
turnin|A Feast for Buzzards|qid=96103|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8
accept|Song of the Strider|qid=96104|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8|note=Song of the Strider
complete|Poison Tips|qid=96108|map=Riverglades|mapid=2548|x=61.2|y=51.8|note=The Glade Vipers hide in the long grass south-east of town; the Roving Tallstriders graze beside them. Cavalry Scout Alturin, an Alliance elite (level 45), rides the road from Terral's Watch to Wheeler's Grange along the grass's south-west edge: keep clear of him. Collect 4 Glade Viper Venom from Glade Viper
complete|Song of the Strider|qid=96104|map=Riverglades|mapid=2548|x=63.3|y=51.4|note=Collect Intact Tallstrider Beak from Roving Tallstrider
turnin|Poison Tips|qid=96108|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8
accept|A Hunter's Quiver|qid=96109|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8|note=A Hunter's Quiver
turnin|Song of the Strider|qid=96104|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8
accept|King of the Wild Plains|qid=96105|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8|note=Ombassa, an elite lion (level 41), prowls the plains south of Rog'mar, where the lions are: grouping up is advised.
complete|A Hunter's Quiver|qid=96109|map=Riverglades|mapid=2548|x=61.5|y=48.3|note=The Wildplains lions roam the plains just south of Rog'mar. Careful: Ombassa, an elite lion (level 41), prowls the same plains around 59.6,53.2: keep an eye out for him and pull the lions away from where he walks. Collect 6 Prized Lion Hide from Wildplains Huntress
complete|King of the Wild Plains|qid=96105|map=Riverglades|mapid=2548|x=59.6|y=53.6|note=Collect Ombassa's Hide from Ombassa
turnin|A Hunter's Quiver|qid=96109|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8
accept|Gnoll Infestation|qid=94532|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8|note=Gnoll Infestation
turnin|King of the Wild Plains|qid=96105|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8
accept|Snargl's Snout|qid=94533|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8|note=Snargl is an elite gnoll (level 40) who roams the south-western camps of the Bristle Hills: grouping up is advised.
accept|Bristle Hills Bandits|qid=94535|npc=Kreza Darkthorn|map=Riverglades|mapid=2548|x=59.8|y=46|note=Bristle Hills Bandits
complete|Borrowed Blades|qid=93788|map=Riverglades|mapid=2548|x=43.4|y=56.6|note=South-west across the river to the Alliance lumber camp. The lumberjacks carry the axes. Loot Wood Bundles from the Peasant Woodpiles around the camp and use them to fletch Makeshift Stickin' Spears. Ghostmaw, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass. Collect 10 Woodworker's Axe from Turner's Mill Lumberjack
note|Collect Wood Bundle from Peasant Woodpile: Wood Bundle, from the Peasant Woodpiles|map=Riverglades|mapid=2548|x=39.2|y=62.8
complete|Fetch 'n' Fletch|qid=95951|map=Riverglades|mapid=2548|x=39.2|y=62.8|note=Use Wood Bundle: Wood Bundle: fletch it into Makeshift Stickin' Spears
complete|Gnoll Infestation|qid=94532|map=Riverglades|mapid=2548|x=33.6|y=61.5|note=West into the Bristle Hills: the Redridge gnolls camp along the slopes and carry the stolen ore. Work south-west through their camps. Careful: Snargl, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him. Kill 8 Redridge Mystic; Kill 8 Redridge Trapper; Kill 6 Redridge Brute
complete|Bristle Hills Bandits|qid=94535|map=Riverglades|mapid=2548|x=33.8|y=61.3|note=Collect 40 Stolen Ore from Redridge Brute
complete|Snargl's Snout|qid=94533|map=Riverglades|mapid=2548|x=16.1|y=73.2|note=Collect Snargl's Snout from Snargl
accept|Clear 'em Out|qid=95792|npc=Gelinda Coppergleam|map=Riverglades|mapid=2548|x=30.2|y=69.2|note=South-east out of the hills: Gelinda Coppergleam, a prospector who deals with both sides, has camped by the Cinderscale dragonkin's hollow. Clear 'em Out
accept|Proof of Profit|qid=95934|npc=Gelinda Coppergleam|map=Riverglades|mapid=2548|x=30.2|y=69.2|note=Proof of Profit
complete|Clear 'em Out|qid=95792|map=Riverglades|mapid=2548|x=30|y=72.2|note=The whelps nest all over the hollow; the warriors guard its back, by the Cubic Draconia. The warriors are level 41-42: pull them one at a time. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group. Kill 8 Cinderscale Whelp; Kill 4 Cinderscale Warrior
complete|Proof of Profit|qid=95934|map=Riverglades|mapid=2548|x=30|y=73.3|note=Collect Cubic Draconia
turnin|Clear 'em Out|qid=95792|npc=Gelinda Coppergleam|map=Riverglades|mapid=2548|x=30.2|y=69.2
turnin|Proof of Profit|qid=95934|npc=Gelinda Coppergleam|map=Riverglades|mapid=2548|x=30.2|y=69.2
complete|A Message in Blood|qid=93786|map=Riverglades|mapid=2548|x=42.1|y=76.6|note=East to Meadowsbrook, the Alliance farm by the river: the farmhands work the fields and the feed satchels lie by the barns. Southern Watch, the Alliance outpost on the road, has guards: pass south of it. Careful: Ghostmaw, an elite (level 42), hunts along the river by the farm: keep an eye on the riverbank. Kill 12 Meadowsbrook Farmhand
complete|Food for the Taking|qid=93787|map=Riverglades|mapid=2548|x=44.6|y=79.8|note=Collect 6 Feed Satchel
turnin|Fetch 'n' Fletch|qid=95951|npc=Tan'jani|map=Riverglades|mapid=2548|x=58|y=45.3|note=Back to Rog'mar, where your Hearthstone is set: Tan'jani on the fort's west side first, then Krom'rosh, Gorg by the cook fire, Kreza Darkthorn and Neza Bloodsnout on your way east through the fort.
accept|Stick 'Em|qid=95955|npc=Tan'jani|map=Riverglades|mapid=2548|x=58|y=45.3|note=Stick 'Em
turnin|A Message in Blood|qid=93786|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6
turnin|Food for the Taking|qid=93787|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6
accept|A Gift From Our Enemies|qid=94480|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6|note=A Gift From Our Enemies
accept|Show Them How It's Done|qid=94483|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6|note=Show Them How It's Done
turnin|A Gift From Our Enemies|qid=94480|npc=Gorg|map=Riverglades|mapid=2548|x=58.5|y=44.6|note=Gorg, by the cook fire
accept|A Serving of Strength|qid=94481|npc=Gorg|map=Riverglades|mapid=2548|x=58.5|y=44.6|note=A Serving of Strength
turnin|Borrowed Blades|qid=93788|npc=Kreza Darkthorn|map=Riverglades|mapid=2548|x=59.8|y=46
turnin|Bristle Hills Bandits|qid=94535|npc=Kreza Darkthorn|map=Riverglades|mapid=2548|x=59.8|y=46
accept|The Goblin Trader|qid=93976|npc=Kreza Darkthorn|map=Riverglades|mapid=2548|x=59.8|y=46|note=The Goblin Trader: for Friz Frazzlespark in Powderfuse Port, keep it
turnin|Gnoll Infestation|qid=94532|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8
turnin|Snargl's Snout|qid=94533|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8
accept|WANTED: Ghostmaw|qid=95992|npc=WANTED!|map=Riverglades|mapid=2548|x=59.5|y=47|why=Starts at an object: WANTED!|note=Ghostmaw is an elite (level 42) who hunts along the river south-west of Rog'mar, by the Farholde camp you go to next: grouping up is advised. The poster hangs in the middle of the fort. the WANTED! poster
complete|A Serving of Strength|qid=94481|map=Riverglades|mapid=2548|x=60.8|y=37|note=North of the fort the Rog'mar Trainees drill: use Gorg's Hearty Stew on them. Careful: Ghostmaw, an elite (level 42), can come up from the river south of the fort: let him pass. Use Hearty Stew
turnin|A Serving of Strength|qid=94481|npc=Gorg|map=Riverglades|mapid=2548|x=58.5|y=44.6
complete|Stick 'Em|qid=95955|map=Riverglades|mapid=2548|x=51.8|y=52|note=South-west of Rog'mar the river runs between the farms: impale the Freshwater Crocolisks with Tan'jani's spears. The Alliance trains its scouts and priests at a camp on the far bank. Cavalry Scout Alturin, the Alliance elite, rides the road just east of the camp: pull the scouts and priests away from it. Careful: Ghostmaw, an elite (level 42), hunts along this river: if he comes your way, back off and let him pass. Use Makeshift Stickin' Spear: Tan'jani's spears, on the Freshwater Crocolisks in the river
complete|Show Them How It's Done|qid=94483|map=Riverglades|mapid=2548|x=48.6|y=64.6|note=Kill 8 Farholde Priest; Kill 12 Farholde Scout
complete|WANTED: Ghostmaw|qid=95992|map=Riverglades|mapid=2548|x=50|y=54.4|note=Collect Ghostmaw's Fang from Ghostmaw
turnin|Stick 'Em|qid=95955|npc=Tan'jani|map=Riverglades|mapid=2548|x=58|y=45.3
turnin|Show Them How It's Done|qid=94483|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6
turnin|WANTED: Ghostmaw|qid=95992|npc=Tan'jani|map=Riverglades|mapid=2548|x=58|y=45.3
accept|Encroaching Twilight|qid=94672|npc=Tran'gul|map=Riverglades|mapid=2548|x=59.5|y=44|note=Tran'gul stands beside Krom'rosh in the middle of Rog'mar: now that the Farholde camp has had its lesson, he has work in Sunnyglade. Encroaching Twilight
accept|Twilight Missives|qid=94680|npc=Tran'gul|map=Riverglades|mapid=2548|x=59.5|y=44|note=Twilight Missives
accept|Biting the Hand|qid=94961|npc=Fuzzle|map=Riverglades|mapid=2548|x=47.2|y=51.2|note=West of Rog'mar the Twilight cult holds the farm town of Sunnyglade. Fuzzle, a kobold who wants out, waits in a cage at the arrow. Biting the Hand, Fuzzle in his cage
complete|Encroaching Twilight|qid=94672|map=Riverglades|mapid=2548|x=46.2|y=52.7|note=The cultists fill the streets and fields; the Shadowmancers on the town's northern side carry the missives. The finger bones drop from all of them. Careful: Chogg'Zac, an elite ogre (level 41), walks the western streets of Sunnyglade, around 44-47,47-52. Pull the cultists out towards you and let him pass. Kill 8 Twilight Raider; Kill 8 Twilight Shadowmancer; Kill 8 Twilight Neophyte
complete|Twilight Missives|qid=94680|map=Riverglades|mapid=2548|x=45.3|y=54.1|note=Collect 3 Twilight Missive from Twilight Shadowmancer
complete|Biting the Hand|qid=94961|map=Riverglades|mapid=2548|x=45.3|y=54.1|note=Collect 20 Twilight Finger Bone from Twilight Shadowmancer
turnin|Biting the Hand|qid=94961|npc=Fuzzle|map=Riverglades|mapid=2548|x=47.2|y=51.2|note=Fuzzle wants out of Sunnyglade: lead him west to his treasure at the edge of town and keep the cultists off him. Fuzzle in his cage
accept|Biting the Hand|qid=94963|npc=Fuzzle|map=Riverglades|mapid=2548|x=47.2|y=51.2|note=Biting the Hand
complete|Biting the Hand|qid=94963|map=Riverglades|mapid=2548|x=41.6|y=47.7|note=Help Fuzzle escape Sunnyglade.: lead Fuzzle out of Sunnyglade to his treasure, west of the town
turnin|Biting the Hand|qid=94963|npc=Fuzzle's Treasure|map=Riverglades|mapid=2548|x=41.6|y=47.7
turnin|Encroaching Twilight|qid=94672|npc=Tran'gul|map=Riverglades|mapid=2548|x=59.5|y=44|note=East back to Rog'mar.
turnin|Twilight Missives|qid=94680|npc=Tran'gul|map=Riverglades|mapid=2548|x=59.5|y=44
accept|Digging for Answers|qid=94727|npc=Tran'gul|map=Riverglades|mapid=2548|x=59.5|y=44|note=Digging for Answers: for Clubtoe in Sunnyglade
complete|Digging for Answers|qid=94727|map=Riverglades|mapid=2548|x=49.9|y=46.9|note=West to Sunnyglade again: Clubtoe, a Twilight miner who wants out, waits inside the cave under the town's eastern edge, a floor below the street. Talk him round, then hand Tran'gul's quest in; one of the missing ogres stands a few steps west. Clubtoe: talk Clubtoe round
turnin|Digging for Answers|qid=94727|npc=Clubtoe|map=Riverglades|mapid=2548|x=49.9|y=47.1
accept|The Purple Ones|qid=95417|npc=Clubtoe|map=Riverglades|mapid=2548|x=49.9|y=47.1|note=The Purple Ones
accept|Sickening Lights|qid=95602|npc=Clubtoe|map=Riverglades|mapid=2548|x=49.9|y=47.1|note=Sickening Lights
turnin|The Purple Ones|qid=95417|npc=Twilight Brute|map=Riverglades|mapid=2548|x=49.2|y=46.8|note=Twilight Brute, a few steps west
accept|The Purple Ones|qid=95601|npc=Twilight Brute|map=Riverglades|mapid=2548|x=49.2|y=46.8|note=The Purple Ones
complete|The Purple Ones|qid=95601|map=Riverglades|mapid=2548|x=48.6|y=47.1|note=The ritualists and their empowered brutes gather at the ritual circles in the middle of Sunnyglade: wreck five of the circles. Careful: Chogg'Zac, the elite ogre (level 41), walks through here from the western streets: watch for him before each pull. Kill 5 Empowered Brute; Kill 10 Twilight Ritualist
complete|Sickening Lights|qid=95602|map=Riverglades|mapid=2548|x=47.7|y=49.9|note=Twilight Ritual Circle destroyed: destroy 5 Twilight Ritual Circles
turnin|The Purple Ones|qid=95601|npc=Clubtoe|map=Riverglades|mapid=2548|x=49.9|y=47.1
turnin|Sickening Lights|qid=95602|npc=Clubtoe|map=Riverglades|mapid=2548|x=49.9|y=47.1
accept|Twilight No More!|qid=95427|npc=Clubtoe|map=Riverglades|mapid=2548|x=49.9|y=47.1|note=Chogg'Zac, the two-headed ogre at the western edge of Sunnyglade, is an elite (level 41): grouping up is advised. Clubtoe wants both his heads, and the rest of the zone's ogre story waits on them: Land of Giants, Clugfist's quests and the Bloodmaster's Ring in Bolder'ok, then Da'grosh's camp in the west (about 21,000 XP in all). Skip him and the guide leaves those out.
complete|Twilight No More!|qid=95427|map=Riverglades|mapid=2548|x=44.9|y=51|note=Clear the cultists around him first and come in with full health and mana. Collect Chogg's Head from Chogg'Zac; Collect Zac's Head from Chogg'Zac
turnin|Twilight No More!|qid=95427|npc=Clubtoe|map=Riverglades|mapid=2548|x=49.9|y=47.1
accept|Spread the Word|qid=95418|npc=Clubtoe|map=Riverglades|mapid=2548|x=49.9|y=47.1|note=Spread the Word: for Tran'gul in Rog'mar
turnin|Spread the Word|qid=95418|npc=Tran'gul|map=Riverglades|mapid=2548|x=59.5|y=44|note=East back to Rog'mar: Clubtoe's word goes to Tran'gul, and Tran'gul's to Clugfist, the ogres' chieftain.
accept|Land of Giants|qid=95420|npc=Tran'gul|map=Riverglades|mapid=2548|x=59.5|y=44|note=Land of Giants: for Clugfist in Bolder'ok
accept|WANTED: Scoutmaster Vargas|qid=95882|npc=Wanted|map=Riverglades|mapid=2548|x=59.6|y=46.9|why=Starts at an object: Wanted|note=Scoutmaster Vargas is an elite (level 42) at the Alliance scouts' camp in the hills south-east of Na'zok, where you go next: grouping up is advised. The poster hangs in the middle of the fort; Neza Bloodsnout takes the eye, later in this guide. the Wanted poster
accept|Drive Them Back|qid=95163|npc=Na'zok|map=Riverglades|mapid=2548|x=70.6|y=28.1|note=North-east from Rog'mar up into the hills: Na'zok watches the Paletusk boars from his camp. Drive Them Back
accept|Paletusk Harvesting|qid=95162|npc=Na'zok|map=Riverglades|mapid=2548|x=70.6|y=28.1|note=Paletusk Harvesting
turnin|Land of Giants|qid=95420|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7|note=North-west to Bolder'ok, the ogres' town. Clugfist, its chieftain, sits on the hill. The ogres are friendly while you leave them alone.
accept|Might Makes Right|qid=95424|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7|note=Might Makes Right
accept|Unworthy Champion|qid=95425|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7|note=Unworthy Champion
complete|Might Makes Right|qid=95424|map=Riverglades|mapid=2548|x=67.4|y=27.2|note=The Twilight Maulers and Firecallers camp on the ridge east of Na'zok. Klunk, who carries the Skullbasher, stands among them. Just south of the ogres, Scoutmaster Vargas (an Alliance elite, level 42) and his Farholde Ambushers hold the scouts' camp: keep north of it unless you came with a group for him. Kill 7 Twilight Mauler; Kill 7 Twilight Firecaller
complete|Unworthy Champion|qid=95425|map=Riverglades|mapid=2548|x=75.5|y=27.1|note=Collect Skullbasher from Klunk: Skullbasher, from Klunk
complete|WANTED: Scoutmaster Vargas|qid=95882|map=Riverglades|mapid=2548|x=75.4|y=34.3|note=Collect Scoutmaster's Eye from Scoutmaster Vargas
complete|Drive Them Back|qid=95163|map=Riverglades|mapid=2548|x=72.4|y=39.5|note=South down the hills, round the west side of the Alliance scouts' camp: tap the Young Paletusks with Na'zok's staff to send them home; the Mature Paletusks around the hills drop the boar meat. Use Swineherd's Staff: Swineherd's Staff, on the Young Paletusks
complete|Paletusk Harvesting|qid=95162|map=Riverglades|mapid=2548|x=68.7|y=30.3|note=Collect 10 Chunk of Boar Meat: Chunk of Boar Meat, from the Mature Paletusks
turnin|Drive Them Back|qid=95163|npc=Na'zok|map=Riverglades|mapid=2548|x=70.6|y=28.1
turnin|Paletusk Harvesting|qid=95162|npc=Na'zok|map=Riverglades|mapid=2548|x=70.6|y=28.1
accept|Jom-jom's Escape|qid=94556|npc=Jom-jom|map=Riverglades|mapid=2548|x=73.4|y=24.7|note=Jom-jom waits at the back of the cave by the Twilight ogres' camp north-east of Na'zok: go all the way in to find him, then take him home to Bolder'ok and keep the cultists off him. If he falls, take the quest from him again. Jom-jom, in the cave
complete|Jom-jom's Escape|qid=94556|map=Riverglades|mapid=2548|x=64.4|y=15.6|note=Help Jom-jom reach Bolder'ok: help Jom-jom reach Bolder'ok
turnin|Jom-jom's Escape|qid=94556|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7|note=Back to Clugfist on his hill. Jezap Jinglesprocket runs the Bloodmaster's Ring just below it.
turnin|Might Makes Right|qid=95424|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7
turnin|Unworthy Champion|qid=95425|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7
accept|Clugfist's Decree|qid=95428|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7|note=Clugfist's Decree: for Krom'rosh in Rog'mar, later in this guide
accept|Bloodmaster's Ring|qid=94668|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7|note=Bloodmaster's Ring
turnin|Bloodmaster's Ring|qid=94668|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2
accept|Pay to Play|qid=94669|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=Pay to Play: the Ring's bouts, one-on-one fights with elites (41-45); a deposit first
turnin|Pay to Play|qid=94669|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=Each bout is a fight in the ring below Clugfist's hill against an elite: Buzzbeak (41), Kronk and Bonegnaw (42), Mog'thar (43), Snufflesnout (44) and Chub'chob (45). Come in rested, with full health and mana; if a bout goes wrong, Jezap Jinglesprocket offers it again.
accept|Bloodmaster's Ring|qid=94670|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=Bloodmaster's Ring: Buzzbeak
complete|Bloodmaster's Ring|qid=94670|map=Riverglades|mapid=2548|x=65.7|y=20.2|note=Buzzbeak defeated: beat Buzzbeak
turnin|Bloodmaster's Ring|qid=94670|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2
accept|Bloodmaster's Ring|qid=94739|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=Kronk
complete|Bloodmaster's Ring|qid=94739|map=Riverglades|mapid=2548|x=65.7|y=20.2|note=Kronk defeated
turnin|Bloodmaster's Ring|qid=94739|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2
accept|Bloodmaster's Ring|qid=94962|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=Bonegnaw
complete|Bloodmaster's Ring|qid=94962|map=Riverglades|mapid=2548|x=65.7|y=20.2|note=Bonegnaw defeated
turnin|Bloodmaster's Ring|qid=94962|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2
accept|Bloodmaster's Ring|qid=94964|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=Mog'thar is a level 43 elite, at or above your level here: a hard one-on-one fight in the ring, where nobody can help you. Take it only rested, with full health and mana; Gobam's and Hamur's errands and the last two bouts come after him. Mog'thar (43)
complete|Bloodmaster's Ring|qid=94964|map=Riverglades|mapid=2548|x=65.7|y=20.2|note=Mog'thar defeated
turnin|Bloodmaster's Ring|qid=94964|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2
accept|Our Ogre Friend|qid=94733|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=With Mog'thar beaten, Jezap Jinglesprocket sends you to Gobam, who keeps the Ring's beasts a few steps north-east of the ring; Hamur, just south of the ring, wants good rock. Gobam's boar treat needs Sweetberries from the pirates' slopes north of Powderfuse Port and Riverweed from the river between Rog'mar and Bolder'ok: this guide gathers both and brings you back here after the port, for the Ring's last two bouts. Jezap Jinglesprocket: Our Ogre Friend
turnin|Our Ogre Friend|qid=94733|npc=Gobam|map=Riverglades|mapid=2548|x=66.9|y=17.2
accept|A Boar's Delight|qid=94734|npc=Gobam|map=Riverglades|mapid=2548|x=66.9|y=17.2|note=A Boar's Delight
accept|Step One: Rock|qid=95183|npc=Hamur|map=Riverglades|mapid=2548|x=67.1|y=21.7|note=Hamur: Step One: Rock
complete|Step One: Rock|qid=95183|map=Riverglades|mapid=2548|x=66.4|y=25.5|note=South-east from Bolder'ok on the way down to the port: Hamur's rock piles lie in the hills just south of the town and on the slopes west of the Twilight ogres' camp. Collect 10 Good Rock from Rock Pile
turnin|The Goblin Trader|qid=93976|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=South-east down out of the hills to Powderfuse Port, the goblins' harbour on the coast. Friz Frazzlespark keeps a stall at the west end of the docks, Fimbo Greasemitz cooks by the inn, and Wharfmaster Whizzbuzz works the north pier. Friz Frazzlespark: The Goblin Trader
accept|Smuggler's Paradise|qid=95288|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=Smuggler's Paradise
accept|A Taste of the Sea|qid=95121|npc=Fimbo Greasemitz|map=Riverglades|mapid=2548|x=78.9|y=54.1|note=Fimbo Greasemitz: A Taste of the Sea
accept|WANTED: Trapclaw|qid=95254|npc=WANTED!|map=Riverglades|mapid=2548|x=78.5|y=53.9|why=Starts at an object: WANTED!|note=The WANTED! poster by the inn: Trapclaw
accept|Saltwater Savages|qid=95118|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Wharfmaster Whizzbuzz: Saltwater Savages
accept|Unfriendly Competition|qid=95119|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Unfriendly Competition
turnin|Twice Misplaced Trust|qid=97332|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Wharfmaster Whizzbuzz on the north pier takes Lozgil's Twice Reordered Package.
accept|WANTED: Old Rot-Chum|qid=95120|npc=WANTED!|map=Riverglades|mapid=2548|x=78.5|y=53.9|why=Starts at an object: WANTED!|note=Old Rot-Chum is an elite (level 42) on the south shore: grouping up is advised. The WANTED! poster by the inn
accept|Terrors From the Deep|qid=95260|npc=Painted Hide|map=Riverglades|mapid=2548|x=72.2|y=61.9|why=Starts at an object: Painted Hide|note=South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts Terrors From the Deep for Argo Brinewhistle at the docks. Painted Hide: Terrors From the Deep
complete|A Taste of the Sea|qid=95121|map=Riverglades|mapid=2548|x=72.4|y=61.5|note=Collect 12 Saltwater Murloc Eye from Murloc Warrior
complete|Saltwater Savages|qid=95118|map=Riverglades|mapid=2548|x=72.4|y=61.5|note=Kill 8 Murloc Warrior; Kill 8 Murloc Oracle
complete|WANTED: Old Rot-Chum|qid=95120|map=Riverglades|mapid=2548|x=77.4|y=72.3|note=Collect Rot-Covered Harpoon from Old Rot-Chum
turnin|Saltwater Savages|qid=95118|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers.
turnin|Terrors From the Deep|qid=95260|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4
accept|It Takes Guts|qid=95261|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4|note=It Takes Guts: the beasts' entrails come as you go; the mushrooms grow on the ridge west of the pirates
complete|It Takes Guts|qid=95261|map=Riverglades|mapid=2548|x=81.6|y=52.6|note=Most beasts in the Riverglades drop Beast Entrails for Argo Brinewhistle: the shore crawlers on this coast and the boars on the ridge west of the pirates. Careful: Old Rot-Chum (elite, 42) wanders the shore and Ghostmaw (elite, 42) the river: take your beasts away from them. Collect 15 Beast Entrails from Shore Crawler
complete|A Taste of the Sea|qid=95121|map=Riverglades|mapid=2548|x=81.6|y=52.6|note=North along the beach from the docks: the crawlers drop the meat for Fimbo Greasemitz, and their entrails count for Argo Brinewhistle. Trapclaw, a big crab, scuttles along the rocks east of the docks. Gul'gash, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away. Collect 6 Sand Crawler Meat from Sand Crawler
complete|WANTED: Trapclaw|qid=95254|map=Riverglades|mapid=2548|x=81.7|y=53.9|note=Collect Trapclaw's Pincer from Trapclaw
complete|Unfriendly Competition|qid=95119|map=Riverglades|mapid=2548|x=81.7|y=45.4|note=North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. Gul'gash walks the camp too: keep an eye out for him. Kill 10 Eastsea Buccaneer; Kill 10 Eastsea Musketeer
complete|Smuggler's Paradise|qid=95288|map=Riverglades|mapid=2548|x=83.2|y=44.5|note=Collect 8 Smuggled Goods from Eastsea Musketeer
turnin|Unfriendly Competition|qid=95119|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Back to the port, from the north pier west through the docks.
accept|Unchecked Expansion|qid=95122|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Unchecked Expansion
accept|A Blast Ye Scurvy Dogs!|qid=95123|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=A Blast Ye Scurvy Dogs!
turnin|WANTED: Trapclaw|qid=95254|npc=Fimbo Greasemitz|map=Riverglades|mapid=2548|x=78.9|y=54.1
turnin|A Taste of the Sea|qid=95121|npc=Fimbo Greasemitz|map=Riverglades|mapid=2548|x=78.9|y=54.1
turnin|Smuggler's Paradise|qid=95288|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8
accept|Smuggler's Special|qid=95293|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=Smuggler's Special: for Captain Bentcoin at the pirates' camp
turnin|WANTED: Old Rot-Chum|qid=95120|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7
complete|Unchecked Expansion|qid=95122|map=Riverglades|mapid=2548|x=77.9|y=41.5|note=North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for Gul'gash on these cliffs. Careful: the Eastsea Raiders are level 44-45, a level or two over you here: pull them one at a time from the edge of the slopes and keep clear of the camp behind them. Kill 8 Eastsea Raider; Kill 8 Eastsea Bombardier
complete|A Blast Ye Scurvy Dogs!|qid=95123|map=Riverglades|mapid=2548|x=79.8|y=33|note=Collect 5 Eastsea Powder Keg
complete|A Boar's Delight|qid=94734|map=Riverglades|mapid=2548|x=78.9|y=37.3|note=Gobam's Sweetberry bushes grow on these slopes among the raiders' powder kegs, the last one a little to the north. Collect 8 Sweetberry
turnin|Smuggler's Special|qid=95293|npc=Captain Bentcoin|map=Riverglades|mapid=2548|x=91.2|y=39.7|note=East along the cliffs to the far end of the pirates' camp: Captain Bentcoin waits by the water, Captain Haynes beside him.
accept|Smuggler's Bargain|qid=95294|npc=Captain Haynes|map=Riverglades|mapid=2548|x=91.2|y=39.8|note=Captain Haynes: Smuggler's Bargain
turnin|Unchecked Expansion|qid=95122|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Back to the port.
turnin|A Blast Ye Scurvy Dogs!|qid=95123|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7
accept|See Ya, Scallywags!|qid=95165|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=See Ya, Scallywags!
accept|Admiral Lamora|qid=95124|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Admiral Lamora
turnin|Smuggler's Bargain|qid=95294|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8
accept|Shipping and Handling|qid=95296|npc=Friz Frazzlespark|map=Riverglades|mapid=2548|x=77|y=52.8|note=Friz Frazzlespark: Shipping and Handling, for Wharfmaster Steamfizzle at Steamwheedle Port in the Feralas & Tanaris guide
complete|See Ya, Scallywags!|qid=95165|map=Riverglades|mapid=2548|x=90.9|y=39.5|note=Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north. Admiral Lamora walks the middle ship's top deck; her loot chest is below deck. Keep an eye out for Gul'gash on the way. Careful: Admiral Lamora is level 45, a level or two over you here: clear the deck around her first and come in with full health. Use Remote Explosive Charge: on board, at the arrow
complete|Admiral Lamora|qid=95124|map=Riverglades|mapid=2548|x=90.6|y=30|note=Kill Admiral Lamora; Collect Lamora's Loot
complete|It Takes Guts|qid=95261|map=Riverglades|mapid=2548|x=75.6|y=26|note=West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too. Collect 8 Rotflesh Mushroom
complete|It Takes Guts|qid=95261|map=Riverglades|mapid=2548|x=78.7|y=49.8|note=South-east back towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. Gul'gash wanders down to this beach too. Collect 15 Beast Entrails from Shore Crawler
turnin|See Ya, Scallywags!|qid=95165|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7|note=Down to the port.
turnin|Admiral Lamora|qid=95124|npc=Wharfmaster Whizzbuzz|map=Riverglades|mapid=2548|x=79.3|y=52.7
turnin|It Takes Guts|qid=95261|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4
accept|The Monster Surfaces|qid=95267|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4|note=The Monster Surfaces: a big beast in the shallows south-west of the port, near Old Rot-Chum, the elite
complete|The Monster Surfaces|qid=95267|map=Riverglades|mapid=2548|x=74.4|y=72.4|note=The Monstrous Threshadon only surfaces when called with the bait, in the shallows south-west of the port. Old Rot-Chum, an elite, walks the shore close by. Use Big Ball o' Bait; Collect Sea Monster's Head from Monstrous Threshadon: Sea Monster's Head, where the Threshadon surfaces when you call him
turnin|The Monster Surfaces|qid=95267|npc=Argo Brinewhistle|map=Riverglades|mapid=2548|x=79.8|y=52.4
complete|A Boar's Delight|qid=94734|map=Riverglades|mapid=2548|x=62.6|y=39|note=From the port, ride north-west to the river and follow it upstream towards Bolder'ok: Gobam's Riverweed grows along its banks between Rog'mar and Bolder'ok. Collect 12 Riverweed
turnin|Step One: Rock|qid=95183|npc=Hamur|map=Riverglades|mapid=2548|x=67.1|y=21.7
turnin|A Boar's Delight|qid=94734|npc=Gobam|map=Riverglades|mapid=2548|x=66.9|y=17.2|note=North up the river to Bolder'ok: Hamur just south of the ring, Gobam north-east of it, then Jezap Jinglesprocket.
accept|A Treat for a Friend|qid=94737|npc=Gobam|map=Riverglades|mapid=2548|x=66.9|y=17.2|note=A Treat for a Friend
turnin|A Treat for a Friend|qid=94737|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2
accept|Bloodmaster's Ring|qid=94965|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=Snufflesnout (44) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana. Snufflesnout (44)
complete|Bloodmaster's Ring|qid=94965|map=Riverglades|mapid=2548|x=65.7|y=20.2|note=Snufflesnout defeated
turnin|Bloodmaster's Ring|qid=94965|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2
accept|Bloodmaster's Ring|qid=95063|npc=Jezap Jinglesprocket|map=Riverglades|mapid=2548|x=65.6|y=21.2|note=Chub'chob (45) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana. Chub'chob (45)
complete|Bloodmaster's Ring|qid=95063|map=Riverglades|mapid=2548|x=65.7|y=20.2|note=Chub'chob defeated
turnin|Bloodmaster's Ring|qid=95063|npc=Clugfist|map=Riverglades|mapid=2548|x=64.4|y=14.7|note=Clugfist, on the hill
turnin|Clugfist's Decree|qid=95428|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6|note=Back to Rog'mar: from Bolder'ok south-west down the river, or from the port, where your Hearthstone is set. Krom'rosh in the middle of the fort: Clugfist's word sends him looking for Da'grosh, his warrior in the west. Krom'rosh: Clugfist's Decree
accept|The Wayward Warrior|qid=94744|npc=Krom'rosh|map=Riverglades|mapid=2548|x=59.3|y=45.6|note=The Wayward Warrior: for Da'grosh, west of Sunnyglade
turnin|WANTED: Scoutmaster Vargas|qid=95882|npc=Neza Bloodsnout|map=Riverglades|mapid=2548|x=60.5|y=47.8
fly|Kargath|note=The rest of this guide is Da'grosh's camp in the west, which waits on Chogg'Zac: without him the Riverglades end here. Back to Rog'mar from the port, where your Hearthstone is set: Grakna, the wind rider master in the middle of the fort, flies to Kargath in the Badlands, where the next guide starts.
turnin|The Wayward Warrior|qid=94744|npc=Da'grosh|map=Riverglades|mapid=2548|x=33.4|y=38|note=West from Rog'mar through Sunnyglade and on up the valley towards Twilight's Shroud: Da'grosh, Krom'rosh's wayward warrior, keeps a camp in the hills below the Twilight cult's fortress.
accept|Rumblings of Discontent|qid=95431|npc=Da'grosh|map=Riverglades|mapid=2548|x=33.4|y=38|note=Rumblings of Discontent
accept|Carving a Path|qid=94745|npc=Da'grosh|map=Riverglades|mapid=2548|x=33.4|y=38|note=Carving a Path
accept|Break Their Chains|qid=94748|npc=Da'grosh|map=Riverglades|mapid=2548|x=33.4|y=38|note=Break Their Chains
turnin|Rumblings of Discontent|qid=95431|npc=Crag'rog|map=Riverglades|mapid=2548|x=27.3|y=37|note=Crag'rog, a Bolder'ok ogre, hides in the cave west of Da'grosh's camp.
accept|Rise Up!|qid=95432|npc=Crag'rog|map=Riverglades|mapid=2548|x=27.3|y=37|note=Rise Up!
complete|Carving a Path|qid=94745|map=Riverglades|mapid=2548|x=28.2|y=37.6|note=The cult's camps fill the valley south and west of Da'grosh. Twilight Champions drop the Twilight Key that frees a captive Rog'mar Scout: free them as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. Overlord Kilgar and Executioner Morg (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. Sergeant Riftan's Alliance camp sits at the valley's south end, and its Farholde Lookouts (level 46) attack the Horde: stay north of it. Kill 8 Twilight Fanatic; Kill 8 Twilight Corrupter; Kill 8 Twilight Champion
complete|Break Their Chains|qid=94748|map=Riverglades|mapid=2548|x=29.4|y=40.5|note=Rog'mar Scout rescued: free five captive Rog'mar Scouts
complete|Rise Up!|qid=95432|map=Riverglades|mapid=2548|x=27.2|y=35.7|note=North of the camps the cult works ogre miners in a mine, and five of them can be talked into rising up against their masters. Careful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in. Talk to Ogre Miner; Ogre Miners recruited: recruit five Ogre Miners
turnin|Rise Up!|qid=95432|npc=Crag'rog|map=Riverglades|mapid=2548|x=27.3|y=37
turnin|Carving a Path|qid=94745|npc=Da'grosh|map=Riverglades|mapid=2548|x=33.4|y=38
turnin|Break Their Chains|qid=94748|npc=Da'grosh|map=Riverglades|mapid=2548|x=33.4|y=38
accept|Bring Me His Head|qid=94768|npc=Da'grosh|map=Riverglades|mapid=2548|x=33.4|y=38|note=Overlord Kilgar is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised.
complete|Bring Me His Head|qid=94768|map=Riverglades|mapid=2548|x=26.1|y=43.9|note=Collect Kilgar's Head from Overlord Kilgar
turnin|Bring Me His Head|qid=94768|npc=Da'grosh|map=Riverglades|mapid=2548|x=33.4|y=38
goto|Twilight's Shroud|map=Riverglades|mapid=2548|x=32|y=29.9|radius=30|note=The next guide flies from Kargath in the Badlands: up through Twilight's Shroud, the pass at the valley's north-west end, just north of Da'grosh's camp. Coming from Rog'mar, ride west through Sunnyglade and keep north of the Twilight camps below the pass.
note|Badlands|note=Across the Badlands to Kargath, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress.
note|Get the flight path at Kargath|npc=Gorrik|map=Badlands|mapid=1418|x=4|y=44.7
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_40_50_02_FERALAS|title=Stranglethorn Vale, Swamp of Sorrows, Tanaris & Feralas|bracket=40-50|faction=Horde|levels=44-47|zone=Feralas|confidence=external|source=polestar|next=LP_40_50_SHENDRALAS
goto|Kargath flight master|map=Badlands|mapid=1418|x=4.1|y=44.9|era=1|radius=30|note=Coming from the Riverglades: Kargath's flight master stands at the foot of the fortress.
fly|Grom'gol
goto|Stonard flight master|map=Swamp of Sorrows|mapid=1435|x=46.1|y=54.7|era=1|radius=30
fly|Grom'gol
accept|Speaking with Gan'zulah|qid=586|npc=Bubbling Cauldron|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.5|why=Starts at an object: Bubbling Cauldron|note=The flight lands at Grom'gol. Stranglethorn's harder errands, carried from your first visit, fit you now: the Skullsplitter chief, Zanzil's camps, Booty Bay's pirates, the naga coast and Mokk the Savage, before the Swamp of Sorrows and the Undercity. The Bubbling Cauldron beside Nimboya has the Skullsplitter chief's quest. the Bubbling Cauldron: Speaking with Gan'zulah
complete|Skullsplitter Tusks|qid=209|map=Stranglethorn Vale|mapid=1434|x=45.6|y=38.6|era=1|note=The hunters also drop Kebok's tusks and Kin'weelay's necklaces. Collect any you still need during the cauldron hunt. Collect 18 Skullsplitter Tusk
complete|Split Bone Necklace|qid=598|map=Stranglethorn Vale|mapid=1434|x=45.6|y=38.6|era=1|note=Collect 25 Split Bone Necklace
complete|Speaking with Gan'zulah|qid=586|map=Stranglethorn Vale|mapid=1434|x=45.6|y=38.6|era=1|note=Ride east to the Skullsplitter ruins east of the Venture Co. mine. The headhunters, berserkers and hunters roam the ruins. Ana'thek the Cruel (45) carries the Broken Armor for Speaking with Gan'zulah: he walks the south-western ruins with two guards and sometimes stands in a small cave there. Pull the guards first. Careful: Mogh the Undying, an elite troll (level 44), stands in the southern ruins around 47.7,44.3: pull the headhunters and berserkers away from him. Kill 8 Skullsplitter Hunter: Skullsplitter Hunter walks around here: look inside the circle on the map; Kill 6 Skullsplitter Headhunter; Kill 4 Skullsplitter Berserker; Collect Broken Armor of Ana'thek from Ana'thek the Cruel
turnin|Speaking with Gan'zulah|qid=586|npc=Bubbling Cauldron|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.5|note=Back west to Grom'gol. the Bubbling Cauldron
accept|The Fate of Yenniku|qid=588|npc=Bubbling Cauldron|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.5|why=Starts at an object: Bubbling Cauldron|note=the Bubbling Cauldron again: Yenniku's fate
turnin|The Fate of Yenniku|qid=588|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
accept|The Singing Crystals|qid=589|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7|note=Kin'weelay: the basilisks bask beside the road south, on the ride to Booty Bay
turnin|Split Bone Necklace|qid=598|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
complete|The Singing Crystals|qid=589|map=Stranglethorn Vale|mapid=1434|x=42.7|y=45.8|era=1|note=Ride south along the road towards Booty Bay; the basilisks bask on the rocks east of it in the middle of the jungle. Their shards drop often. Collect 3 Pulsing Blue Shard from Ironjaw Basilisk: Below ground
complete|Voodoo Dues|qid=609|map=Stranglethorn Vale|mapid=1434|x=40|y=58.2|era=1|note=On south-west to the jungle north-east of Mistvale: the three ghostly pirates haunt it beside Zanzil's camps. Maury "Club Foot" Wilkins and Jon-Jon stand together, Chucky "Ten Thumbs" further east. Every one of Zanzil's followers can carry the mixture. Careful: the Zanzil Witch Doctors (44) cast and the camps are packed: pull from the edge, one at a time. Zanzil the Outcast (46) himself stands in the southern camp around 39.6,58.6, a few steps from Chucky "Ten Thumbs"'s ghost: pull Chucky "Ten Thumbs" out to the north or east before you fight him. Collect Chucky's Huge Ring from Chucky "Ten Thumbs"; Collect Maury's Clubbed Foot from Maury "Club Foot" Wilkins; Collect Jon-Jon's Golden Spyglass from Jon-Jon the Crow
complete|Zanzil's Secret|qid=621|map=Stranglethorn Vale|mapid=1434|x=34.9|y=51.8|era=1|note=Collect 12 Zanzil's Mixture from Jon-Jon the Crow
note|Collect 10 Gorilla Fang from Elder Mistvale Gorilla|map=Stranglethorn Vale|mapid=1434|x=32.4|y=58|era=1|note=West into Mistvale: Witch Doctor Unbagwa sits among the gorillas. Any gorilla can drop a fang: hand him ten and stay by him, he calls three waves of gorillas, then Mokk the Savage. Careful: three waves of gorillas come one after another with little rest between, then Mokk the Savage. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy.
turnin|Stranglethorn Fever|qid=349|npc=Witch Doctor Unbagwa|map=Stranglethorn Vale|mapid=1434|x=35.2|y=60.5
complete|Stranglethorn Fever|qid=348|map=Stranglethorn Vale|mapid=1434|x=35|y=60.9|era=1|note=Collect Heart of Mokk from Mokk the Savage
complete|Akiris by the Bundle|qid=617|map=Stranglethorn Vale|mapid=1434|x=27.9|y=61.6|era=1|note=West to the coast: the naga explorers wade along the shore and carry the reed bundles; the Holy Spring bubbles in the hills just east of them. Follow the coast south. If you still need the Wild Shore pirates, take the road past the Booty Bay tunnel to the beach before going into town. Collect 10 Akiris Reed from Naga Explorer
complete|Mok'thardin's Enchantment|qid=573|map=Stranglethorn Vale|mapid=1434|x=27.9|y=61.6|era=1|note=Kill 10 Naga Explorer; Collect Holy Spring Water from The Holy Spring
complete|The Bloodsail Buccaneers|qid=604|map=Stranglethorn Vale|mapid=1434|x=33|y=77.2|era=1|note=From the north, take the outer shore east of the Booty Bay tunnel. Work south-west through the swashbucklers (41-43) into the camp; the charts and the orders lie in their tents and in the rowboat beside the larger camp. Stay ashore. Kill 10 Bloodsail Swashbuckler
complete|Keep An Eye Out|qid=576|map=Stranglethorn Vale|mapid=1434|x=33|y=77.2|era=1|note=Collect Dizzy's Eye
complete|Up to Snuff|qid=587|map=Stranglethorn Vale|mapid=1434|x=33|y=77.2|era=1|note=Collect 15 Snuff
complete|The Bloodsail Buccaneers|qid=604|map=Stranglethorn Vale|mapid=1434|x=29.5|y=80.8|era=1|note=Search the tents and the rowboat for both papers; if one place is empty, try the next. Neither paper is on a ship. Collect Bloodsail Charts; Collect Bloodsail Orders
turnin|Keep An Eye Out|qid=576|npc=Dizzy One-Eye|map=Stranglethorn Vale|mapid=1434|x=28.5|y=75.9
turnin|Akiris by the Bundle|qid=617|npc=Privateer Bloads|map=Stranglethorn Vale|mapid=1434|x=27.4|y=77
turnin|Zanzil's Secret|qid=621|npc=Crank Fizzlebub|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.2|note=In Booty Bay: Privateer Bloads on the docks, Crank Fizzlebub inside the inn, MacKinley, Kebok and Krazek upstairs. Crank Fizzlebub, inside
turnin|Voodoo Dues|qid=609|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor
turnin|Stranglethorn Fever|qid=348|npc=Fin Fizracket|map=Stranglethorn Vale|mapid=1434|x=27.6|y=76.7|note=Fin Fizracket, by the inn
accept|Whiskey Slim's Lost Grog|qid=580|npc=Whiskey Slim|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.4|note=Under 40 on your first Booty Bay visit? Whiskey Slim, in the inn, and "Sea Wolf" MacKinley, on the top floor, have their quests for you now. Whiskey Slim, in the inn: his bottles wash up on the Hinterlands coast, around level 48
accept|Stoley's Debt|qid=2872|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note=MacKinley, on the top floor: Stoley's Debt, for Stoley in Tanaris on this guide
accept|Stranglethorn Fever|qid=348|npc=Fin Fizracket|map=Stranglethorn Vale|mapid=1434|x=27.6|y=76.7|note=Group quest: Stranglethorn Fever ends at Witch Doctor Unbagwa in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then Mokk the Savage (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along. Fin Fizracket, beside the inn: Stranglethorn Fever
note|Collect 10 Gorilla Fang from Elder Mistvale Gorilla|map=Stranglethorn Vale|mapid=1434|x=31.1|y=67.9|era=1|note=North into Mistvale, a short ride from Booty Bay: Witch Doctor Unbagwa sits among the gorillas. Hand him ten gorilla fangs and stay by him: three waves of gorillas, then Mokk the Savage. Start at full health and mana.
turnin|Stranglethorn Fever|qid=349|npc=Witch Doctor Unbagwa|map=Stranglethorn Vale|mapid=1434|x=35.2|y=60.5
complete|Stranglethorn Fever|qid=348|map=Stranglethorn Vale|mapid=1434|x=35|y=60.9|era=1|note=Collect Heart of Mokk from Mokk the Savage
turnin|Stranglethorn Fever|qid=348|npc=Fin Fizracket|map=Stranglethorn Vale|mapid=1434|x=27.6|y=76.7|note=Fin Fizracket, by the inn
turnin|Skullsplitter Tusks|qid=209|npc=Kebok|map=Stranglethorn Vale|mapid=1434|x=27|y=77.2|note=Kebok, upstairs
accept|Tran'rek|qid=2864|npc=Krazek|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.2|note=Krazek, upstairs: for Tran'rek in Gadgetzan, later in this guide
turnin|Up to Snuff|qid=587|npc=Deeg|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.3
turnin|The Bloodsail Buccaneers|qid=604|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9
complete|The Bloodsail Buccaneers|qid=604|map=Stranglethorn Vale|mapid=1434|x=26.7|y=82.8|era=1|note=At 42 with pirate work still owed, the shore tents are the place, not the ships. Kill 10 Bloodsail Swashbuckler; Collect Bloodsail Charts; Collect Bloodsail Orders
complete|Keep An Eye Out|qid=576|map=Stranglethorn Vale|mapid=1434|x=26.7|y=82.8|era=1|note=Collect Dizzy's Eye
complete|Up to Snuff|qid=587|map=Stranglethorn Vale|mapid=1434|x=26.7|y=82.8|era=1|note=Collect 15 Snuff
turnin|Keep An Eye Out|qid=576|npc=Dizzy One-Eye|map=Stranglethorn Vale|mapid=1434|x=28.5|y=75.9
turnin|Up to Snuff|qid=587|npc=Deeg|map=Stranglethorn Vale|mapid=1434|x=26.9|y=77.3
turnin|The Bloodsail Buccaneers|qid=604|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9
goto|Booty Bay flight master|map=Stranglethorn Vale|mapid=1434|x=26.8|y=77|era=1|radius=30
fly|Grom'gol
turnin|The Singing Crystals|qid=589|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7|note=The flight lands at Grom'gol: Kin'weelay and Far Seer Mok'thardin, then back to the flight master.
turnin|Mok'thardin's Enchantment|qid=573|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1
turnin|The Singing Crystals|qid=589|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
turnin|Mok'thardin's Enchantment|qid=573|npc=Far Seer Mok'thardin|map=Stranglethorn Vale|mapid=1434|x=32.1|y=29.1
goto|Grom'gol flight master|map=Stranglethorn Vale|mapid=1434|x=32.5|y=29.3|era=1|radius=30|note=Stranglethorn's errands are done: from Grom'gol's flight master, fly on to Stonard for the swamp's coast and Misty Reed Post, which fit you now.
fly|Stonard
note|Get the flight path at Stonard|npc=Breyk|map=Swamp of Sorrows|mapid=1435|x=46|y=54.7|note=No flight path to Stonard yet: ride north-east from Grom'gol through Duskwood and Deadwind Pass into the swamp, then east along the road to Stonard, and learn its flight path.
accept|Lack of Surplus|qid=698|npc=Dar|map=Swamp of Sorrows|mapid=1435|x=44.8|y=56.9|note=The Stranglethorn & Swamp guide already finished Lack of Surplus' first part and the Pool of Tears with you; its Fresh Meat and Katar's murlocs are in your log. Starting here: Dar stands inside Stonard's great hall and Fel'zerul on its top floor. Dar, inside
accept|Fresh Meat|qid=1430|npc=Dar|map=Swamp of Sorrows|mapid=1435|x=44.8|y=56.9|note=Dar, inside
accept|Pool of Tears|qid=1424|npc=Fel'zerul|map=Swamp of Sorrows|mapid=1435|x=47.8|y=54.9|note=Fel'zerul, on the top floor
turnin|Cortello's Riddle|qid=624|npc=A Soggy Scroll|map=Swamp of Sorrows|mapid=1435|x=22.9|y=48.4|note=Ride west along the road; the scroll lies at the water's edge in the swamp's far west.
accept|Cortello's Riddle|qid=625|npc=A Soggy Scroll|map=Swamp of Sorrows|mapid=1435|x=22.9|y=48.4|why=Starts at an object: A Soggy Scroll|note=for the Musty Scroll in Dustwallow Marsh, on the Dustwallow guide
accept|Cortello's Riddle|qid=625|npc=A Soggy Scroll|map=Swamp of Sorrows|mapid=1435|x=22.9|y=48.4|why=Starts at an object: A Soggy Scroll|note=The scroll lies at the water's edge in the swamp's far west. for the Musty Scroll in Dustwallow Marsh, on the Dustwallow guide
complete|Lack of Surplus|qid=698|map=Swamp of Sorrows|mapid=1435|x=47.5|y=43|era=1|note=The crocolisks wallow in the pools around Galen's old camp, just north of Stonard, on the way back east; about one in four drops a flank. Collect 8 Unprepared Sawtooth Flank from Sawtooth Snapper
complete|Pool of Tears|qid=1424|map=Swamp of Sorrows|mapid=1435|x=62.3|y=53|era=1|note=Back east past Stonard: the Atal'ai artifacts lie in the water and on the banks of the Pool of Tears. Collect 10 Atal'ai Artifact
turnin|Lack of Surplus|qid=698|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.1|y=80.8|note=Follow the road south-east to the small Horde post on the shore: Tok'Kar and Katar.
accept|Lack of Surplus|qid=699|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.1|y=80.8
complete|Lack of Surplus|qid=699|map=Swamp of Sorrows|mapid=1435|x=83.8|y=95.4|era=1|note=The snappers line the strand south of the post. The Monstrous Crawlers walk the beaches of the east coast, few and far between: kill every one you see, the ones on the ride down from the pool too. Careful: a Methuselah Crab (level 60) walks the south-east strand: give it a wide berth. Collect 6 Sawtooth Snapper Claw from Sawtooth Snapper
complete|Fresh Meat|qid=1430|map=Swamp of Sorrows|mapid=1435|x=91.6|y=96|era=1|note=Collect 10 Monstrous Crawler Leg from Monstrous Crawler: Underwater
turnin|Lack of Surplus|qid=699|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.4|y=80.8
accept|Threat From the Sea|qid=1422|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.4|y=80.8
turnin|Threat From the Sea|qid=1422|npc=Katar|map=Swamp of Sorrows|mapid=1435|x=83.5|y=80.5
accept|Threat From the Sea|qid=1426|npc=Katar|map=Swamp of Sorrows|mapid=1435|x=83.5|y=80.5
complete|Threat From the Sea|qid=1426|map=Swamp of Sorrows|mapid=1435|x=84.3|y=85.4|era=1|note=The Marsh Murlocs live on the strand south of the post; the Inkspewers are along the shore east of it and the Flesheaters further west, around the huts on the western shore. Kill 10 Marsh Murloc; Kill 10 Marsh Flesheater: Below ground; Kill 10 Marsh Inkspewer
turnin|Threat From the Sea|qid=1426|npc=Katar|map=Swamp of Sorrows|mapid=1435|x=83.5|y=80.5
accept|Threat From the Sea|qid=1427|npc=Katar|map=Swamp of Sorrows|mapid=1435|x=83.5|y=80.5
turnin|Threat From the Sea|qid=1427|npc=Tok'Kar|map=Swamp of Sorrows|mapid=1435|x=81.4|y=80.8
accept|Continued Threat|qid=1428|npc=Katar|map=Swamp of Sorrows|mapid=1435|x=83.5|y=80.5
complete|Continued Threat|qid=1428|map=Swamp of Sorrows|mapid=1435|x=85.3|y=82.9|era=1|note=The same murloc shore again: Inkspewers east of the post, Flesheaters around the western huts, and the Oracles among both. Kill 10 Marsh Inkspewer; Kill 10 Marsh Flesheater; Kill 10 Marsh Oracle
turnin|Continued Threat|qid=1428|npc=Katar|map=Swamp of Sorrows|mapid=1435|x=83.5|y=80.5
turnin|Pool of Tears|qid=1424|npc=Fel'zerul|map=Swamp of Sorrows|mapid=1435|x=48|y=55.1|note=Fel'zerul, on the top floor
accept|The Atal'ai Exile|qid=1429|npc=Fel'zerul|map=Swamp of Sorrows|mapid=1435|x=48|y=55.1|note=for the Atal'ai Exile in the Hinterlands, around level 49
turnin|Fresh Meat|qid=1430|npc=Dar|map=Swamp of Sorrows|mapid=1435|x=44.8|y=56.9|note=Dar, inside
goto|Stonard flight master|map=Swamp of Sorrows|mapid=1435|x=46.1|y=54.7|era=1|radius=30|note=From Stonard's flight master, fly to the Undercity (by way of Kargath): Apothecary Zinge's errands and your Undercity training, then the zeppelin from the towers outside the city to Orgrimmar.
fly|Undercity
accept|Errand for Apothecary Zinge|qid=232|npc=Apothecary Zinge|map=Undercity|mapid=1458|x=49.9|y=68.2
turnin|Errand for Apothecary Zinge|qid=232|npc=Alessandro Luca|map=Undercity|mapid=1458|x=58.3|y=55.3
accept|Errand for Apothecary Zinge|qid=238|npc=Alessandro Luca|map=Undercity|mapid=1458|x=58.3|y=55.3
turnin|To the Undercity for Yagyin's Digest|qid=728|npc=Keeper Bel'dugur|map=Undercity|mapid=1458|x=54.1|y=54.4|note=Keeper Bel'dugur, on the way back to Zinge
turnin|Errand for Apothecary Zinge|qid=238|npc=Apothecary Zinge|map=Undercity|mapid=1458|x=49.7|y=67.6
accept|Into the Field|qid=243|npc=Apothecary Zinge|map=Undercity|mapid=1458|x=49.7|y=67.6
note|Collect Field Testing Kit from Alessandro Luca: the Field Testing Kit from these errands: keep it, Tanaris Field Sampling hands it back in Gadgetzan|map=Undercity|mapid=1458|x=58.3|y=55.3
accept|Lines of Communication|qid=2995|npc=Oran Snakewrithe|map=Undercity|mapid=1458|x=73.1|y=33.3|note=Oran Snakewrithe, the Royal Quarter
train|Train at your class trainer|map=Undercity|mapid=1458|x=85.1|y=14.4|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK
note|Skeletal horses: Zachariah Post, beside Velma Warnam in Brill.|race=Scourge|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is Velma Warnam in Brill, a short ride north of the zeppelin towers, with Zachariah Post's skeletal horses (20 gold each) beside her. Ride back to the towers for the Orgrimmar zeppelin.
goto|Zeppelin to Orgrimmar|map=Tirisfal Glades|mapid=1420|x=60.7|y=58.9|era=1|radius=30
goto|The middle of Orgrimmar|map=Orgrimmar|mapid=1454|x=51.5|y=45.6|era=1|radius=30
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=38.7|y=36.6|note=the Undercity's classes trained there on the way|class=HUNTER,SHAMAN
accept|Summon Felsteed|qid=3631|npc=Zevrost|map=Orgrimmar|mapid=1454|x=48.4|y=45.6|note=Zevrost, Cleft of Shadow|class=WARLOCK
note|Wolves: Ogunaro Wolfrunner, beside Kildar.|race=Orc|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount. Kildar teaches Orcs in the Valley of Honor, by Ogunaro Wolfrunner's kennel. Skyborne learn it from Genn Fairweather at the Fairweather Stables in Valanaar on Zephras Isle, with a Galestrider: the skyboat to the isle leaves the cliffs south of Skywatcher Plateau, north of Thunder Bluff, about every five minutes. Your race's other mounts are 20 gold each: Collectibles, Mounts · Level 40 has a guide for each.
note|Riding and Galestriders: Genn Fairweather, at the Fairweather Stables in Valanaar on Zephras Isle.|race=Skyborne|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID
accept|A Threat in Feralas|qid=2981|npc=Belgrom Rockmaul|map=Orgrimmar|mapid=1454|x=75|y=33.9
note|Raptors: Zjolnir, beside Xar'Ti in Sen'jin Village.|race=Troll|class=WARRIOR,PALADIN,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,DRUID|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is Xar'Ti in Sen'jin Village, a short ride south of Orgrimmar down the Durotar road, with Zjolnir's raptors (20 gold each) beside him. Ride back to Orgrimmar's flight master afterwards.
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=PALADIN,DRUID
fly|Thunder Bluff|class=PALADIN,DRUID
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
fly|Thunder Bluff|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|class=PALADIN,DRUID|note=Your trainer is in Thunder Bluff: Turak Runetotem (Druids) on Elder Rise, Alodan the Hopeful (Paladins).
goto|Bloodhoof Village|map=Mulgore|mapid=1412|x=46.8|y=62|radius=30|race=Tauren
note|Kodos: Harb Clawhoof, beside Kar Stormsinger in Bloodhoof Village.|race=Tauren|note=Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is Kar Stormsinger in Bloodhoof Village, with Harb Clawhoof's kodos (20 gold each) beside him. Ride back up to Thunder Bluff's flight master afterwards.
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|class=PALADIN,DRUID
fly|Freewind Post|class=PALADIN,DRUID
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|class=PALADIN,DRUID
fly|Gadgetzan|class=PALADIN,DRUID
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
fly|Freewind Post|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
fly|Gadgetzan|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=WARLOCK|note=Fly from Orgrimmar to Ratchet; Strahad Farsan stands on the hill above the docks.
fly|Ratchet|class=WARLOCK
turnin|Summon Felsteed|qid=3631|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|class=WARLOCK
accept|Summon Felsteed|qid=4490|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|class=WARLOCK
turnin|Summon Felsteed|qid=4490|npc=Strahad Farsan|map=Barrens|mapid=1413|x=62.6|y=35.3|class=WARLOCK
goto|Ratchet flight master|map=Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30|class=WARLOCK
fly|Freewind Post|class=WARLOCK
goto|Ratchet flight master|map=Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30|class=WARLOCK
fly|Gadgetzan|class=WARLOCK
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|race=Orc,Troll,Scourge,Skyborne|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE
fly|Freewind Post|race=Orc,Troll,Scourge,Skyborne|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|race=Orc,Troll,Scourge,Skyborne|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE
fly|Gadgetzan|race=Orc,Troll,Scourge,Skyborne|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE
fly|Freewind Post|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE
fly|Gadgetzan|race=Tauren|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE
accept|Gadgetzan Water Survey|qid=992|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5|note=Flown in: Gadgetzan's quests first, by the flight master, then the Mirage Raceway is a short ride north over the Tanaris border.
turnin|Tran'rek|qid=2864|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7
accept|Wastewander Justice|qid=1690|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
turnin|Into the Field|qid=243|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=Chief Engineer Bilgewhizzle: Apothecary Zinge's Field Testing Kit, from the Undercity
accept|Slake That Thirst|qid=379|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=Chief Engineer Bilgewhizzle: the water pouches come from the same Wastewander camps
accept|Water Pouch Bounty|qid=1707|npc=Spigot Operator Luglunket|map=Tanaris|mapid=1446|x=52.4|y=28.4
accept|Scarab Shells|qid=2865|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=For your Zul'Farrak run, in the next guide: Tran'rek wants scarab shells, and Trenton Lighthammer, a short walk from the flight master, Troll Temper from the Sandfury trolls.
accept|Troll Temper|qid=3042|npc=Trenton Lighthammer|map=Tanaris|mapid=1446|x=51.4|y=28.7
turnin|News for Fizzle|qid=1137|npc=Fizzle Brassbolts|map=Thousand Needles|mapid=1441|x=78|y=77.2|note=Flown in to Gadgetzan: the raceway is a short ride north over the Tanaris border. The road from Freewind Post to Tanaris runs past the Mirage Raceway on the Shimmering Flats: Fizzle Brassbolts is in the gnomes' camp beside the track, Pozzik and Zamek by the goblins' camp. Pozzik first, then Zamek, who runs off to keep Rizzle busy; then take Rizzle's plans from the gnomes' camp and bring them back to Pozzik. Fizzle Brassbolts: News for Fizzle, from Martek in the Badlands
turnin|Goblin Sponsorship|qid=1183|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9|note=Pozzik: Baron Revilgaz's word, from Booty Bay
accept|The Eighteenth Pilot|qid=1186|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
turnin|The Eighteenth Pilot|qid=1186|npc=Razzeric|map=Thousand Needles|mapid=1441|x=80.2|y=76.1|note=Razzeric, beside Pozzik
accept|Keeping Pace|qid=1190|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
turnin|Zamek's Distraction|qid=1191|npc=Zamek|map=Thousand Needles|mapid=1441|x=79.7|y=77
turnin|Keeping Pace|qid=1190|npc=Rizzle's Unguarded Plans|map=Thousand Needles|mapid=1441|x=77.2|y=77.4
accept|Rizzle's Schematics|qid=1194|npc=Rizzle's Unguarded Plans|map=Thousand Needles|mapid=1441|x=77.2|y=77.4|why=Starts at an object: Rizzle's Unguarded Plans
turnin|Rizzle's Schematics|qid=1194|npc=Pozzik|map=Thousand Needles|mapid=1441|x=80|y=75.9
goto|Gadgetzan|map=Tanaris|mapid=1446|x=50.2|y=27.5|era=1|radius=30
note|Get the flight path at Gadgetzan|npc=Bulkrek Ragefist|map=Tanaris|mapid=1446|x=51.6|y=25.4|note=Gadgetzan is the walled goblin town just past the Tanaris border.
accept|Gadgetzan Water Survey|qid=992|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
turnin|Tran'rek|qid=2864|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7
accept|Wastewander Justice|qid=1690|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
turnin|Into the Field|qid=243|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=Chief Engineer Bilgewhizzle: Apothecary Zinge's Field Testing Kit, from the Undercity
accept|Slake That Thirst|qid=379|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=Chief Engineer Bilgewhizzle: the water pouches come from the same Wastewander camps
accept|Water Pouch Bounty|qid=1707|npc=Spigot Operator Luglunket|map=Tanaris|mapid=1446|x=52.4|y=28.4
accept|Scarab Shells|qid=2865|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=For your Zul'Farrak run, in the next guide: Tran'rek wants scarab shells, and Trenton Lighthammer, a short walk from the flight master, Troll Temper from the Sandfury trolls.
accept|Troll Temper|qid=3042|npc=Trenton Lighthammer|map=Tanaris|mapid=1446|x=51.4|y=28.7
complete|Water Pouch Bounty|qid=1707|map=Tanaris|mapid=1446|x=59|y=23.4|era=1|note=The bandits and thieves camp in the dunes east of Gadgetzan. Every Wastewander can carry a water pouch: Luglunket wants five, and Bilgewhizzle five more. Careful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen. Collect 5 Wastewander Water Pouch from Wastewander Shadow Mage
complete|Slake That Thirst|qid=379|map=Tanaris|mapid=1446|x=59|y=23.4|era=1|note=Collect 5 Wastewander Water Pouch from Wastewander Shadow Mage
complete|Wastewander Justice|qid=1690|map=Tanaris|mapid=1446|x=59|y=23.4|era=1|note=Kill 10 Wastewander Thief; Kill 10 Wastewander Bandit
turnin|Wastewander Justice|qid=1690|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
accept|More Wastewander Justice|qid=1691|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
turnin|Water Pouch Bounty|qid=1707|npc=Spigot Operator Luglunket|map=Tanaris|mapid=1446|x=52.4|y=28.4
turnin|Slake That Thirst|qid=379|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
note|Keep the Model 4711-FTZ Power Source Bilgewhizzle gave you: it starts Tanaris Field Sampling, a two-hour timer, for the Tanaris guide at about 48, on the way back north from Scrimshank's hive.
accept|Pirate Hats Ahoy!|qid=8365|npc=Haughty Modiste|map=Tanaris|mapid=1446|x=66.5|y=22.3|note=Ride north-east to the goblin harbour on the coast.
accept|WANTED: Caliph Scorpidsting|qid=2781|npc=Wanted Poster|map=Tanaris|mapid=1446|x=66.8|y=22.3|why=Starts at an object: Wanted Poster
accept|WANTED: Andre Firebeard|qid=2875|npc=Wanted Poster|map=Tanaris|mapid=1446|x=66.8|y=22.3|why=Starts at an object: Wanted Poster
accept|Southsea Shakedown|qid=8366|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9|note=Security Chief Bilgewhizzle, inside
turnin|Stoley's Debt|qid=2872|npc=Stoley|map=Tanaris|mapid=1446|x=67|y=23.9|note=Stoley, inside
accept|Stoley's Shipment|qid=2873|npc=Stoley|map=Tanaris|mapid=1446|x=67|y=23.9
accept|Screecher Spirits|qid=3520|npc=Yeh'kinya|map=Tanaris|mapid=1446|x=66.9|y=22.4|note=Yeh'kinya: the screechers live in Feralas, on this guide's west sweep
turnin|Shipping and Handling|qid=95296|npc=Wharfmaster Steamfizzle|map=Tanaris|mapid=1446|x=67.5|y=23.1|note=Wharfmaster Steamfizzle, on the pier: Friz's errand from the Riverglades, if you carry it
complete|Southsea Shakedown|qid=8366|map=Tanaris|mapid=1446|x=70.9|y=42.5|era=1|note=South along the coast, the Southsea pirates hold the cove. Andre Firebeard and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often. Careful: Two or three pirates stand with Andre Firebeard (45), and many more pirates from the town join the fight once it starts: pull his guards away from him first. The cove's pirates sometimes drop a Pirate's Footlocker: open it, and if it holds a Ship Schedule, read it to start a quest for the Security Chief in Steamwheedle Port. Kill 10 Southsea Pirate; Kill 10 Southsea Freebooter; Kill 10 Southsea Swashbuckler; Kill 10 Southsea Dock Worker
complete|Pirate Hats Ahoy!|qid=8365|map=Tanaris|mapid=1446|x=70.9|y=42.5|era=1|note=Collect 20 Southsea Pirate Hat from Southsea Pirate
complete|Stoley's Shipment|qid=2873|map=Tanaris|mapid=1446|x=72.1|y=46.7|era=1|note=Collect Stoley's Shipment from Stolen Cargo: Upstairs
complete|WANTED: Andre Firebeard|qid=2875|map=Tanaris|mapid=1446|x=73.4|y=47.1|era=1|note=Collect Firebeard's Head from Andre Firebeard
accept|Ship Schedules|qid=2876
complete|More Wastewander Justice|qid=1691|map=Tanaris|mapid=1446|x=65.2|y=40|era=1|note=The shadow mages, rogues and assassins camp south-east of Gadgetzan. South-east of Gadgetzan the Wastewander bandits camp in the dunes; Caliph Scorpidsting stands in the eastern camp. Careful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp. Careful: Two stealthed Wastewander Rogues travel with him wherever he goes. At his spawn camp, two shadowmages and their minions are close enough to join a fight with him. Out by the towers you can fight him without them. Kill 10 Wastewander Shadow Mage; Kill 6 Wastewander Assassin; Kill 8 Wastewander Rogue
complete|WANTED: Caliph Scorpidsting|qid=2781|map=Tanaris|mapid=1446|x=61.8|y=38.2|era=1|note=Collect Caliph Scorpidsting's Head from Caliph Scorpidsting
turnin|Pirate Hats Ahoy!|qid=8365|npc=Haughty Modiste|map=Tanaris|mapid=1446|x=66.5|y=22.3|note=Ride north-east back to the port: Stoley, the Haughty Modiste and the Security Chief take what Lost Rigger Cove gave you. Gadgetzan is west of it.
turnin|Stoley's Shipment|qid=2873|npc=Stoley|map=Tanaris|mapid=1446|x=67|y=23.9|note=Stoley, inside
accept|Deliver to MacKinley|qid=2874|npc=Stoley|map=Tanaris|mapid=1446|x=67|y=23.9|note=for Booty Bay, around level 51 (40-50/06)
turnin|WANTED: Andre Firebeard|qid=2875|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9|note=Security Chief Bilgewhizzle, inside
turnin|Ship Schedules|qid=2876|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9|note=Security Chief Bilgewhizzle: the Ship Schedule, if the cove gave you one
turnin|Southsea Shakedown|qid=8366|npc=Security Chief Bilgewhizzle|map=Tanaris|mapid=1446|x=67|y=23.9
turnin|WANTED: Caliph Scorpidsting|qid=2781|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
turnin|More Wastewander Justice|qid=1691|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
note|Sell and repair|map=Tanaris|mapid=1446|x=51.4|y=28.7
goto|Gadgetzan flight master|map=Tanaris|mapid=1446|x=51.6|y=25.5|era=1|radius=30
fly|Freewind Post
goto|Camp Mojache|map=Feralas|mapid=1444|x=75.7|y=44.3|era=1|radius=30
note|Get the flight path at Camp Mojache|npc=Shyn|map=Feralas|mapid=1444|x=75.4|y=44.3
accept|Gordunni Cobalt|qid=2987|npc=Orwin Gizzmick|map=Feralas|mapid=1444|x=75.6|y=44.3
home|Camp Mojache|npc=Innkeeper Greul|map=Feralas|mapid=1444|x=74.7|y=45.3
turnin|A Threat in Feralas|qid=2981|npc=Rok Orhan|map=Feralas|mapid=1444|x=74.2|y=44.6|note=Rok Orhan walks around Camp Mojache: look inside the circle on the map
accept|The Ogres of Feralas|qid=2975|npc=Rok Orhan|map=Feralas|mapid=1444|x=74.2|y=44.6
turnin|On the Other Side|qid=95033|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6|note=Witch Doctor Uzer'i: Tan'jani's errand from the Riverglades, if you carry it
accept|A Strange Request|qid=3121|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6|note=Witch Doctor Uzer'i: for Orgrimmar, around level 47
accept|The Mark of Quality|qid=2822|npc=Jangdor Swiftstrider|map=Feralas|mapid=1444|x=74.4|y=42.9|note=Jangdor Swiftstrider, inside
accept|War on the Woodpaw|qid=2862|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
accept|A New Cloak's Sheen|qid=2973|npc=Krueg Skullsplitter|map=Feralas|mapid=1444|x=75.9|y=42.8
complete|Gordunni Cobalt|qid=2987|map=Feralas|mapid=1444|x=77.5|y=34.9|era=1|note=North of the gnolls the ogres hold a hilltop outpost; pull the ogre-magi to you. The cobalt is in the dirt mounds around the outpost, and the scroll lies on the ground inside it. Careful: Ohk'zi (level 43, elite) stands in the outpost: pull the ogres out to you, away from him. Use Orwin's Shovel on each Gordunni Dirt Mound around the outpost: the arrow goes from mound to mound. Collect 12 Gordunni Cobalt from Gordunni Dirt Mound; Use Orwin's Shovel
complete|The Ogres of Feralas|qid=2975|map=Feralas|mapid=1444|x=75.2|y=29.6|era=1|note=Kill 10 Gordunni Ogre; Kill 10 Gordunni Ogre Mage; Kill 5 Gordunni Brute
note|Collect Gordunni Scroll|map=Feralas|mapid=1444|x=75.1|y=29.6|era=1
accept|The Gordunni Scroll|qid=2978
complete|War on the Woodpaw|qid=2862|map=Feralas|mapid=1444|x=73.2|y=35.6|era=1|note=The Woodpaw gnolls camp in the hills just north-west of Mojache; any of them can drop a mane. Careful: Every Woodpaw gnoll except the Alpha runs off for help at 15% health, which can pull more gnolls into the fight. Collect 10 Woodpaw Gnoll Mane from Woodpaw Mongrel
turnin|War on the Woodpaw|qid=2862|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
accept|Alpha Strike|qid=2863|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5|note=Alpha Strike: one hour from now
turnin|The Ogres of Feralas|qid=2975|npc=Rok Orhan|map=Feralas|mapid=1444|x=75.1|y=43.8|note=Rok Orhan walks around Camp Mojache: look inside the circle on the map
turnin|The Gordunni Scroll|qid=2978|npc=Rok Orhan|map=Feralas|mapid=1444|x=75.1|y=43.8
accept|Dark Ceremony|qid=2979|npc=Rok Orhan|map=Feralas|mapid=1444|x=75.1|y=43.8
accept|The Ogres of Feralas|qid=2980|npc=Rok Orhan|map=Feralas|mapid=1444|x=75.1|y=43.8
turnin|Gordunni Cobalt|qid=2987|npc=Orwin Gizzmick|map=Feralas|mapid=1444|x=75.6|y=44.3
complete|A New Cloak's Sheen|qid=2973|map=Feralas|mapid=1444|x=70.2|y=46.6|era=1|note=The sprite darters flit over the grove just west of Mojache; nearly every one drops a wing. The Woodpaw alphas lead the camps south-west of it: kill them within the hour. Careful: Most Alphas sit in small tent camps with 2-4 other gnolls that join the fight, and other gnolls patrol between the camps. Collect 10 Iridescent Sprite Darter Wing from Sprite Darter
complete|Alpha Strike|qid=2863|map=Feralas|mapid=1444|x=66.1|y=51.6|era=1|note=Kill 5 Woodpaw Alpha
turnin|A New Cloak's Sheen|qid=2973|npc=Krueg Skullsplitter|map=Feralas|mapid=1444|x=75.9|y=42.8
accept|A Grim Discovery|qid=2974|npc=Krueg Skullsplitter|map=Feralas|mapid=1444|x=75.9|y=42.8
turnin|Alpha Strike|qid=2863|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
accept|Woodpaw Investigation|qid=2902|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
complete|A Grim Discovery|qid=2974|map=Feralas|mapid=1444|x=69.9|y=40|era=1|note=The Grimtotem tauren camp beside the sprite darters' grove; raiders, naturalists and shamans all carry horns. Careful: Namida Grimtotem (level 43, elite) stands in the camp: pull the raiders and shamans away from her. Collect 20 Grimtotem Horn from Grimtotem Raider
turnin|Woodpaw Investigation|qid=2902|npc=Woodpaw Battle Map|map=Feralas|mapid=1444|x=71.6|y=55.9|note=The battle map lies in the Woodpaw camp south of Mojache.
accept|The Battle Plans|qid=2903|npc=Woodpaw Battle Map|map=Feralas|mapid=1444|x=71.6|y=55.9|why=Starts at an object: Woodpaw Battle Map
turnin|A Grim Discovery|qid=2974|npc=Krueg Skullsplitter|map=Feralas|mapid=1444|x=75.9|y=42.8|note=Carrying Tabetha's Task? Hadoken Swiftstrider doesn't offer Stinglasher while it is in your quest log: hand it in to Tabetha in Dustwallow Marsh or abandon it first.
accept|A Grim Discovery|qid=2976|npc=Krueg Skullsplitter|map=Feralas|mapid=1444|x=75.9|y=42.8|note=for Orgrimmar, around level 47
turnin|The Battle Plans|qid=2903|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
accept|Zukk'ash Infestation|qid=7730|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
accept|Stinglasher|qid=7731|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
complete|Zukk'ash Infestation|qid=7730|map=Feralas|mapid=1444|x=76.2|y=59.2|era=1|note=The Zukk'ash hive burrows into the hills south-east of the camp; Stinglasher waits in its deepest chamber. Careful: Stinglasher is level 47: clear the hive around him and pull him alone at full health. Collect 20 Zukk'ash Carapace from Zukk'ash Worker
complete|Stinglasher|qid=7731|map=Feralas|mapid=1444|x=75.6|y=60.9|era=1|note=Collect Stinglasher's Glands from Stinglasher
complete|The Ogres of Feralas|qid=2980|map=Feralas|mapid=1444|x=61.8|y=54.6|era=1|note=Ride west from the hive to the ogre ruins below Feral Scar Vale. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb. Careful: the Mage-Lords (45-46) and the Shamans cast from range and the ruins are packed: pull one at a time from the edge. Kill 5 Gordunni Mauler: Gordunni Mauler walks around Ruins of Isildien: look inside the circle on the map; Kill 10 Gordunni Warlock; Kill 10 Gordunni Shaman
complete|Dark Ceremony|qid=2979|map=Feralas|mapid=1444|x=60.3|y=67.2|era=1|note=Collect Gordunni Orb from Gordunni Mage-Lord
complete|The Mark of Quality|qid=2822|map=Feralas|mapid=1444|x=55.9|y=58.8|era=1|note=North-west of the ruins, the yetis den in Feral Scar Vale; every yeti there can drop a thick hide. Collect 10 Thick Yeti Hide from Feral Scar Yeti
complete|Screecher Spirits|qid=3520|map=Feralas|mapid=1444|x=55.7|y=47|era=1|note=On the way back north-east towards Camp Mojache, the Rogue Vale Screechers (44-46) hunt the open ground north of Feral Scar Vale. Kill one, use Yeh'kinya's Bramble on its body before you loot it, then talk to the spirit that rises: it is friendly. Three spirits in all; Yeh'kinya takes them in Steamwheedle Port on your next Tanaris visit. Use Yeh'kinya's Bramble; Talk to Screecher Spirit
accept|Find OOX-22/FE!|qid=2766|note=Only with the distress beacon: any beast, gnoll or ogre in Feralas can drop it, about one kill in a hundred; use it to start the quest. The robot sits in a small cave on the north side of Feral Scar Vale, just north-west of the ruins. Escort it to the dock on the Forgotten Coast; yetis and gorillas ambush you on the way. Its reward waits in Booty Bay for a later visit. Careful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock.
turnin|Find OOX-22/FE!|qid=2766|npc=Homing Robot OOX-22/FE|map=Feralas|mapid=1444|x=53.3|y=55.8
accept|Rescue OOX-22/FE!|qid=2767|npc=Homing Robot OOX-22/FE|map=Feralas|mapid=1444|x=53.3|y=55.8
complete|Rescue OOX-22/FE!|qid=2767|note=Escort OOX-22/FE to the dock along the Forgotten Coast
turnin|Zukk'ash Infestation|qid=7730|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
turnin|Stinglasher|qid=7731|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5
turnin|The Mark of Quality|qid=2822|npc=Jangdor Swiftstrider|map=Feralas|mapid=1444|x=74.4|y=42.9|note=Jangdor Swiftstrider, inside
accept|Improved Quality|qid=7734|npc=Jangdor Swiftstrider|map=Feralas|mapid=1444|x=74.4|y=42.9|note=the Rage Scar yetis, on the next visit to Feralas
accept|Zukk'ash Report|qid=7732|npc=Hadoken Swiftstrider|map=Feralas|mapid=1444|x=74.9|y=42.5|note=Hadoken Swiftstrider: for Zilzibin Drumlore in Orgrimmar
turnin|The Ogres of Feralas|qid=2980|npc=Rok Orhan|map=Feralas|mapid=1444|x=75.1|y=43.8|note=Rok Orhan walks around Camp Mojache: look inside the circle on the map
turnin|Dark Ceremony|qid=2979|npc=Rok Orhan|map=Feralas|mapid=1444|x=75.1|y=43.8
accept|The Gordunni Orb|qid=3002|npc=Rok Orhan|map=Feralas|mapid=1444|x=75.1|y=43.8|note=for Orgrimmar, after Shen'dralas
note|Shen'dralas is next, a ride north from Camp Mojache into Desolace: keep your Orgrimmar hand-ins (Neeru, Zilzibin, Belgrom Rockmaul, Uthel'nay) for the flight there after it.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_40_50_03_FERALAS|title=Dustwallow Marsh|bracket=40-50|faction=Horde|levels=47-47|zone=Dustwallow Marsh|confidence=external|source=polestar|next=HP_HORDE_40_50_04_TANARIS
turnin|A Strange Request|qid=3121|npc=Neeru Fireblade|map=Orgrimmar|mapid=1454|x=49.5|y=50.4|note=From the flight master: the Cleft of Shadow, then the Drag, then the Valley of Honor. Neeru Fireblade, Cleft of Shadow
accept|Return to Witch Doctor Uzer'i|qid=3122|npc=Neeru Fireblade|map=Orgrimmar|mapid=1454|x=49.6|y=50.4
turnin|Zukk'ash Report|qid=7732|npc=Zilzibin Drumlore|map=Orgrimmar|mapid=1454|x=56.3|y=46.8|note=Zilzibin Drumlore, the Drag
accept|Ripple Recovery|qid=649|npc=Dran Droffers|map=Orgrimmar|mapid=1454|x=59.2|y=37|note=Dran Droffers, the Drag
turnin|Ripple Recovery|qid=649|npc=Malton Droffers|map=Orgrimmar|mapid=1454|x=59.4|y=36.8
accept|Ripple Recovery|qid=650|npc=Malton Droffers|map=Orgrimmar|mapid=1454|x=59.4|y=36.8|note=for the Hinterlands, around level 49
turnin|A Grim Discovery|qid=2976|npc=Belgrom Rockmaul|map=Orgrimmar|mapid=1454|x=74.9|y=34.3|note=Belgrom Rockmaul, Valley of Honor
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=79.6|y=31.3|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|The Gordunni Orb|qid=3002|npc=Uthel'nay|map=Orgrimmar|mapid=1454|x=39.1|y=86.2|note=Uthel'nay, Valley of Spirits
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=PALADIN,DRUID|note=Your trainer is in Thunder Bluff, on the way to Camp Mojache.
fly|Thunder Bluff|class=PALADIN,DRUID
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|class=PALADIN,DRUID
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30|class=PALADIN,DRUID
fly|Camp Mojache|class=PALADIN,DRUID
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Fly to Camp Mojache (or hearth there, if your hearthstone is ready: it is still bound there from the Feralas & Tanaris guide).
fly|Camp Mojache|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|Return to Witch Doctor Uzer'i|qid=3122|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.4|y=43.5
accept|Testing the Vessel|qid=3123|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6|note=for the Hinterlands owlbeasts, around level 49
accept|Natural Materials|qid=3128|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
fly|Brackenwall Village|note=No Muisek vessel to bring Uzer'i (you didn't take the Feralas & Tanaris guide's chain): fly from here straight to Brackenwall Village.
goto|Camp Mojache flight master|map=Feralas|mapid=1444|x=75.4|y=44.3|era=1|radius=30
fly|Brackenwall Village
accept|Overlord Mok'Morokk's Concern|qid=1166|npc=Overlord Mok'Morokk|map=Dustwallow Marsh|mapid=1445|x=36.2|y=31.5|note=Overlord Mok'Morokk, Tharg and Draz'Zilb (below ground) are in the village; their quests are for the Wyrmbog on this trip.
accept|Army of the Black Dragon|qid=1168|npc=Tharg|map=Dustwallow Marsh|mapid=1445|x=37.3|y=31.4
accept|Identifying the Brood|qid=1169|npc=Draz'Zilb|map=Dustwallow Marsh|mapid=1445|x=37.1|y=33|note=Draz'Zilb, below ground
goto|The Musty Scroll|map=Dustwallow Marsh|mapid=1445|x=31.1|y=66.1|era=1|radius=30
turnin|Cortello's Riddle|qid=625|npc=Musty Scroll|map=Dustwallow Marsh|mapid=1445|x=31.1|y=66|note=Ride south-west to the Musty Scroll. the Musty Scroll
accept|Cortello's Riddle|qid=626|npc=Musty Scroll|map=Dustwallow Marsh|mapid=1445|x=31.1|y=66|why=Starts at an object: Musty Scroll|note=Inside Bloodfen Burrow
accept|Cortello's Riddle|qid=626|npc=Musty Scroll|map=Dustwallow Marsh|mapid=1445|x=31.1|y=66|why=Starts at an object: Musty Scroll|note=The Musty Scroll lies to the south-west. Inside Bloodfen Burrow
accept|Whelps are the Worst!|qid=98205|npc=Drazzit Dripvalve|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7|note=South-east from the Musty Scroll to Mudsprocket, the goblin camp at the Wyrmbog's western edge: Drazzit Dripvalve and Gizzix Grimegurgle stand together in the camp. Their whelps, scales and Wyrmtail come on the same Wyrmbog loop as Brackenwall's quests.
accept|Dragon Scales, Post Burnt Tails|qid=98215|npc=Drazzit Dripvalve|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7
accept|Active Ingredient|qid=98231|npc=Gizzix Grimegurgle|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7
complete|Army of the Black Dragon|qid=1168|map=Dustwallow Marsh|mapid=1445|x=42.4|y=75.2|era=1|note=East through the Wyrmbog: the Firemane scouts and ash tails roam its northern edge with the Searing hatchlings and whelps; the scalebanes guard the dragon caves further south-east. Mok'Morokk's snuff, grog and strongbox lie in the dragonkin camps. The Wyrmtail grows in the bog just east of Mudsprocket. Kill 10 Firemane Ash Tail; Kill 5 Firemane Scalebane; Kill 15 Firemane Scout: Firemane Scout walks around The Dragonmurk: look inside the circle on the map
complete|Overlord Mok'Morokk's Concern|qid=1166|map=Dustwallow Marsh|mapid=1445|x=36.6|y=69.6|era=1|note=Collect Mok'Morokk's Strongbox: Below ground; Collect Mok'Morokk's Grog; Collect Mok'Morokk's Snuff
complete|Identifying the Brood|qid=1169|map=Dustwallow Marsh|mapid=1445|x=37.4|y=74.2|era=1|note=Collect 15 Searing Tongue from Searing Hatchling; Collect 15 Searing Heart from Searing Whelp
complete|Active Ingredient|qid=98231|map=Dustwallow Marsh|mapid=1445|x=46.2|y=80.2|era=1|note=Collect 10 Wyrmtail
complete|Whelps are the Worst!|qid=98205|map=Dustwallow Marsh|mapid=1445|x=44.8|y=78.4|era=1|note=Kill 8 Searing Hatchling; Kill 8 Searing Whelp
complete|Dragon Scales, Post Burnt Tails|qid=98215|map=Dustwallow Marsh|mapid=1445|x=44.8|y=78.4|era=1|note=Collect 20 Shed Dark Dragonscale
turnin|Whelps are the Worst!|qid=98205|npc=Drazzit Dripvalve|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7|note=Back to Mudsprocket before you ride north.
turnin|Dragon Scales, Post Burnt Tails|qid=98215|npc=Drazzit Dripvalve|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7
turnin|Active Ingredient|qid=98231|npc=Gizzix Grimegurgle|map=Dustwallow Marsh|mapid=1445|x=40.9|y=75.7
turnin|Identifying the Brood|qid=1169|npc=Draz'Zilb|map=Dustwallow Marsh|mapid=1445|x=37.1|y=33|note=Ride back north to Brackenwall. Draz'Zilb, below ground
accept|The Brood of Onyxia|qid=1170|npc=Draz'Zilb|map=Dustwallow Marsh|mapid=1445|x=37.1|y=33
turnin|Army of the Black Dragon|qid=1168|npc=Tharg|map=Dustwallow Marsh|mapid=1445|x=37.3|y=31.4
turnin|The Brood of Onyxia|qid=1170|npc=Overlord Mok'Morokk|map=Dustwallow Marsh|mapid=1445|x=36.2|y=31.5
accept|The Brood of Onyxia|qid=1171|npc=Overlord Mok'Morokk|map=Dustwallow Marsh|mapid=1445|x=36.2|y=31.5
turnin|Overlord Mok'Morokk's Concern|qid=1166|npc=Overlord Mok'Morokk|map=Dustwallow Marsh|mapid=1445|x=36.2|y=31.5
turnin|The Brood of Onyxia|qid=1171|npc=Draz'Zilb|map=Dustwallow Marsh|mapid=1445|x=37.1|y=33
accept|The Brood of Onyxia|qid=1172|npc=Draz'Zilb|map=Dustwallow Marsh|mapid=1445|x=37.1|y=33
complete|The Brood of Onyxia|qid=1172|map=Dustwallow Marsh|mapid=1445|x=48.5|y=73.6|era=1|note=The Eggs of Onyxia lie in the dragon caves in the Wyrmbog's south-east, guarded by the scalebanes; smash five. Click Egg of Onyxia
complete|Marg Speaks|qid=1261|map=Dustwallow Marsh|mapid=1445|x=54.2|y=64|era=1|note=On the way back north from the dragon caves, the Muckshell Razorclaws and Pincers (41-44) crowd the shallows just north of the caves; about one in twenty carries the Jeweled Pendant Marg Speaks asks for. Collect Jeweled Pendant from Muckshell Scrabbler
goto|Firemane Scout|map=Dustwallow Marsh|mapid=1445|x=37.5|y=68.3|era=1|radius=30|note=Overlord Mok'Morokk's challenge, back in Brackenwall, needs a group of three. Alone, grind the Firemane scouts here on the Wyrmbog's northern edge to level 45.37 before you ride back north, so you don't come back down for it. Or, with a group, run the Zul'Farrak dungeon instead.
level|45|note=grind on Firemane Scout
turnin|The Brood of Onyxia|qid=1172|npc=Draz'Zilb|map=Dustwallow Marsh|mapid=1445|x=37.1|y=33|note=Ride back north to Brackenwall. Draz'Zilb, below ground
turnin|Marg Speaks|qid=1261|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6|note=Nazeer Bloodpike: the Jeweled Pendant
accept|Report to Zor|qid=1262|npc=Nazeer Bloodpike|map=Dustwallow Marsh|mapid=1445|x=35.2|y=30.6|note=for Zor Lonetree in Orgrimmar, on the Azshara guide's Orgrimmar stop
note|Keep Natural Materials and Improved Quality: Feralas' sprites, hippogryphs, Zorbin's coast and the Rage Scar yetis come on your Feralas loop at about 51, with the Muisek chain.
accept|Challenge Overlord Mok'Morokk|qid=1173|npc=Overlord Mok'Morokk|map=Dustwallow Marsh|mapid=1445|x=36.2|y=31.5|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Challenge Overlord Mok'Morokk needs a group of 3. Skip it if you are alone: the route has you grind the XP back. Overlord Mok'Morokk is elite: grouping up is advised. Beat him down until he gives up, then report to Draz'Zilb.
complete|Challenge Overlord Mok'Morokk|qid=1173|note=Drive Overlord Mok'Morokk from Brackenwall Village
turnin|Challenge Overlord Mok'Morokk|qid=1173|npc=Draz'Zilb|map=Dustwallow Marsh|mapid=1445|x=37.1|y=33|note=Draz'Zilb, below ground
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_40_50_04_TANARIS|title=Tanaris & Searing Gorge|bracket=40-50|faction=Horde|levels=47-49|zone=Tanaris|confidence=external|source=polestar|next=HP_HORDE_40_50_05_THE_HINTERLANDS
goto|Brackenwall Village flight master|map=Dustwallow Marsh|mapid=1445|x=35.6|y=31.8|era=1|radius=30|note=Coming from Dustwallow Marsh: Brackenwall Village's flight master flies you to Gadgetzan.
fly|Gadgetzan
fly|Gadgetzan
accept|Thistleshrub Valley|qid=3362|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=The flight lands beside Tran'rek. Take the town's quests before riding west to Sandsorrow Watch. Tran'rek, beside the wind rider master
accept|The Dunemaul Compound|qid=5863|npc=Andi Lynn|map=Tanaris|mapid=1446|x=52.7|y=27.4|note=Andi Lynn: the Dunemaul Compound is on this guide's western loop
turnin|Into the Field|qid=243|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
accept|Slake That Thirst|qid=379|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
home|Gadgetzan|npc=Innkeeper Fizzgrimble|map=Tanaris|mapid=1446|x=52.4|y=27.9
accept|The Thirsty Goblin|qid=2605|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6
accept|Gadgetzan Water Survey|qid=992|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5|note=You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.
accept|Divino-matic Rod|qid=2768|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=For your Zul'Farrak run, after Sandsorrow Watch: Chief Engineer Bilgewhizzle, by the water tower, wants his Divino-matic Rod back; Tran'rek his scarab shells and Trenton Lighthammer Troll Temper, if you have not taken those yet.
accept|Scarab Shells|qid=2865|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7
accept|Troll Temper|qid=3042|npc=Trenton Lighthammer|map=Tanaris|mapid=1446|x=51.4|y=28.7
goto|Sandsorrow Watch|map=Tanaris|mapid=1446|x=39|y=29|era=1|radius=30
complete|Gadgetzan Water Survey|qid=992|map=Tanaris|mapid=1446|x=39|y=29.2|era=1|note=The water hole is in the Sandfury troll camp west of Gadgetzan. Use Untapped Dowsing Widget; Collect Tapped Dowsing Widget from Sandsorrow Watch Water Hole
goto|Zul'Farrak|map=Tanaris|mapid=1446|x=38.7|y=20.1|era=1|radius=30|note=Zul'Farrak is a dungeon for a group of five; its quests here are level 45 to 47. Its gate lies about 400 yards north of the troll camp's water hole. Inside: the Scarabs drop the shells, every Sandfury troll can drop Troll Temper, and Sergeant Bly carries the Divino-matic Rod.
complete|Scarab Shells|qid=2865|map=Tanaris|mapid=1446|x=38.7|y=20.1|era=1|note=Uncracked Scarab Shell: Scarab Shells: the Scarabs, inside
complete|Troll Temper|qid=3042|map=Tanaris|mapid=1446|x=38.7|y=20.1|era=1|note=Troll Temper: Troll Temper: the Sandfury trolls, inside
complete|Divino-matic Rod|qid=2768|map=Tanaris|mapid=1446|x=38.7|y=20.1|era=1|note=Divino-matic Rod: Divino-matic Rod: Sergeant Bly, inside
turnin|Gadgetzan Water Survey|qid=992|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5|note=Back east to Fizzledowser on the west side of Gadgetzan; Marvon Rivetseeker is south from there.
accept|Noxious Lair Investigation|qid=82|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
turnin|Scarab Shells|qid=2865|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=Your Zul'Farrak scarab shells: Tran'rek, beside the wind rider master.
turnin|Divino-matic Rod|qid=2768|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=The Divino-matic Rod: Chief Engineer Bilgewhizzle, by the water tower.
turnin|Troll Temper|qid=3042|npc=Trenton Lighthammer|map=Tanaris|mapid=1446|x=51.4|y=28.7|note=The Troll Temper: Trenton Lighthammer, a short walk from the flight master.
accept|Gahz'ridian|qid=3161|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9|note=West along the road south; Marvon Rivetseeker camps by the ruins at the Broken Pillar. Put on his Gahz'ridian Detector: it shows the buried ornaments, here and around the Dunemaul Compound.
complete|Gahz'ridian|qid=3161|map=Tanaris|mapid=1446|x=52.3|y=45.3|era=1|note=Dig up the Gahz'ridian ornaments around the Broken Pillar and north of the Dunemaul Compound. Collect 30 Gahz'ridian Ornament from Gahz'ridian
complete|Noxious Lair Investigation|qid=82|map=Tanaris|mapid=1446|x=35.8|y=42.7|era=1|note=West, the Centipaar insects swarm around their hives; any of them drops the parts. Careful: Centipaar Swarmers cast Silithid Swarm both in and out of combat, which brings small adds that interrupt you. The Sandreavers are 49-50: take the Workers and Tunnelers. Collect 5 Centipaar Insect Parts from Centipaar Worker
complete|The Dunemaul Compound|qid=5863|map=Tanaris|mapid=1446|x=39.3|y=51.2|era=1|note=South of the The Noxious Lair, on the way west to Thistleshrub Valley, the Dunemaul ogres hold their compound: the Brutes (46-48) and Enforcers (45-47) fill it, Gor'marok the Ravager (49) stands at its eastern end. Careful: Gor'marok the Ravager is one to two levels above you here, and the Ogre Mages and Warlocks (46-48) cast from range: pull from the compound's edge, one at a time, and leave Gor'marok the Ravager for last with full health. Kill 10 Dunemaul Brute; Kill 10 Dunemaul Enforcer; Kill Gor'marok the Ravager: Below ground
complete|The Thirsty Goblin|qid=2605|map=Tanaris|mapid=1446|x=29.2|y=66.1|era=1|note=West of the compound the cactus creatures fill the valley; only the Dew Collectors (47-48) carry a dew gland. Most mobs in Tanaris can drop OOX-17/TN's distress beacon, rarely: keep it if you see one. Careful: The other thistleshrub mobs in the area are level 48-50 and wander a lot, so you can easily pull extra mobs: take the Dew Collectors at the valley's edge, and leave Tran'rek's Gnarled Thistleshrubs and Rootshapers (49-50) for the Broken Pillar ride into Un'Goro at about 51. Collect Laden Dew Gland from Thistleshrub Dew Collector
accept|Tooga's Quest|qid=1560|npc=Tooga|map=Tanaris|mapid=1446|x=28.6|y=67.4|era=1|note=Tooga, a little turtle, wanders the west edge of the Thistleshrub Valley between several spots: the arrow goes from one to the next until you find him. Leave the Thistleshrubs (48-50) alone.
complete|Tooga's Quest|qid=1560|map=Tanaris|mapid=1446|x=66.6|y=25.7|era=1|note=Walk Tooga all the way to his wife Torta in Steamwheedle Port, north-east across the desert: stay close, slow down for him and fight off what attacks him. Do not mount or hearth out of his reach. Yeh'kinya stands in the port too. Lead Tooga to Torta
turnin|Tooga's Quest|qid=1560|npc=Torta|map=Tanaris|mapid=1446|x=66.5|y=25.7|note=Torta, Steamwheedle Port
turnin|Screecher Spirits|qid=3520|npc=Yeh'kinya|map=Tanaris|mapid=1446|x=66.9|y=22.4|note=Yeh'kinya, Steamwheedle Port
complete|Slake That Thirst|qid=379|map=Tanaris|mapid=1446|x=60|y=23.4|era=1|note=Careful: Shadow Mages (level 42-43) call a Voidwalker while out of combat and attack with Immolate and Shadow Bolt. Thieves can Disarm you, Rogues move around in Sneak, and Assassins use Execute once you are at 20% health or less. Collect 5 Wastewander Water Pouch from Wastewander Shadow Mage
turnin|Slake That Thirst|qid=379|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
note|Keep the Model 4711-FTZ Power Source Bilgewhizzle gave you: it starts Tanaris Field Sampling, a two-hour timer, so use it on the way back north from Scrimshank's hive.
turnin|The Dunemaul Compound|qid=5863|npc=Andi Lynn|map=Tanaris|mapid=1446|x=52.7|y=27.4|note=Andi Lynn stands a few steps from Bilgewhizzle: the Dunemaul Compound.
turnin|The Thirsty Goblin|qid=2605|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6
accept|In Good Taste|qid=2606|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6
note|Keep Tran'rek's Thistleshrub Valley: its Rootshapers (49-50) come at the Broken Pillar, on the way into Un'Goro at about 51.
turnin|In Good Taste|qid=2606|npc=Sprinkle|map=Tanaris|mapid=1446|x=51|y=26.9
accept|Sprinkle's Secret Ingredient|qid=2641|npc=Sprinkle|map=Tanaris|mapid=1446|x=51|y=26.9|note=the Violet Tragan grows in the Hinterlands, around level 48
turnin|Noxious Lair Investigation|qid=82|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Alchemist Pestlezugg, inside
accept|The Scrimshank Redemption|qid=10|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
turnin|Gahz'ridian|qid=3161|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9
complete|The Scrimshank Redemption|qid=10|map=Tanaris|mapid=1446|x=56|y=71.2|era=1|note=Further south, Junior Surveyor Scrimshank's gear lies at the mouth of a Centipaar hive. Careful: One bug guards the gear. Many bugs patrol the tunnels, some of them level 50, so fights often pull extra adds. Collect Scrimshank's Surveying Gear: Below ground
accept|Find OOX-17/TN!|qid=351|note=Only with the distress beacon: OOX-17/TN sits south-east of Scrimshank's hive. Escort it north to Steamwheedle Port; its reward waits with Oglethorpe in Booty Bay. Careful: The escort has two ambushes. Three level 47 scorpids attack near the start. Near the end, by the beach, three Wastewander humans attack: one mage and two assassins, around level 44.
turnin|Find OOX-17/TN!|qid=351|npc=Homing Robot OOX-17/TN|map=Tanaris|mapid=1446|x=60.2|y=64.7
accept|Rescue OOX-17/TN!|qid=648|npc=Homing Robot OOX-17/TN|map=Tanaris|mapid=1446|x=60.2|y=64.7
complete|Rescue OOX-17/TN!|qid=648|note=Escort OOX-17/TN to Steamwheedle Port
accept|Another Power Source?|qid=841|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=A sample can fail, so it can take several tries to get eight of each. Only without a power source (Tanaris Field Sampling abandoned, or its two hours ran out): Chief Engineer Bilgewhizzle
complete|Another Power Source?|qid=841|map=Tanaris|mapid=1446|x=59|y=23.4|era=1|note=Collect 10 Wastewander Water Pouch from Wastewander Shadow Mage: Wastewander Water Pouches, from the Wastewander camps east of Gadgetzan
turnin|Another Power Source?|qid=841|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=Chief Engineer Bilgewhizzle: a new Model 4711-FTZ Power Source
accept|Tanaris Field Sampling|qid=654|note=Use the Model 4711-FTZ Power Source: it starts the quest and its two-hour timer. No power source, or the timer ran out? Another Power Source? from Chief Engineer Bilgewhizzle trades a new one for ten Wastewander Water Pouches, from the Wastewander camps east of Gadgetzan, once Tanaris Field Sampling is out of your log.
note|Collect Untested Hyena Sample from Starving Blisterpaw|map=Tanaris|mapid=1446|x=52.9|y=32.4|era=1
complete|Tanaris Field Sampling|qid=654|map=Tanaris|mapid=1446|x=52.9|y=32.4|era=1|note=Use Untested Hyena Sample; Collect 8 Acceptable Hyena Sample; Use Untested Basilisk Sample; Collect 8 Acceptable Basilisk Sample; Use Untested Scorpid Sample; Collect 8 Acceptable Scorpid Sample
note|Collect Untested Basilisk Sample from Glasshide Basilisk|map=Tanaris|mapid=1446|x=49.6|y=34|era=1
note|Collect Untested Scorpid Sample from Scorpid Hunter|map=Tanaris|mapid=1446|x=52.9|y=30.9|era=1
turnin|Tanaris Field Sampling|qid=654|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4
accept|Return to Apothecary Zinge|qid=864|npc=Chief Engineer Bilgewhizzle|map=Tanaris|mapid=1446|x=52.3|y=28.4|note=for Apothecary Zinge in the Undercity, around level 52
turnin|The Scrimshank Redemption|qid=10|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
accept|Insect Part Analysis|qid=110|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
turnin|Insect Part Analysis|qid=110|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Alchemist Pestlezugg, inside
accept|Insect Part Analysis|qid=113|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27
turnin|Insect Part Analysis|qid=113|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5
accept|Rise of the Silithid|qid=32|npc=Senior Surveyor Fizzledowser|map=Tanaris|mapid=1446|x=50.2|y=27.5|note=for Zilzibin Drumlore in Orgrimmar, around level 50
goto|Boat to Powderfuse Port|map=Tanaris|mapid=1446|x=67.6|y=23.1|era=1|radius=30
goto|Into Searing Gorge|map=Searing Gorge|mapid=1427|x=76.6|y=56.7|era=1|radius=30
goto|The Grimesilt Dig Site|map=Searing Gorge|mapid=1427|x=65.6|y=62.2|era=1|radius=30
accept|Caught!|qid=4449|npc=Wooden Outhouse|map=Searing Gorge|mapid=1427|x=65.7|y=62.1|why=Starts at an object: Wooden Outhouse|note=From Powderfuse Port, ride into the Searing Gorge by its eastern pass, then west to the dig site. The Wooden Outhouse stands at its southern end; the Dark Iron Geologists dig just north of it. Bring the 15 Silk Cloth from Gadgetzan's Auction House: the Geologists drop it only now and then. the Wooden Outhouse
complete|Caught!|qid=4449|map=Searing Gorge|mapid=1427|x=63.9|y=60.4|era=1|note=Kill 8 Dark Iron Geologist; Collect 15 Silk Cloth from Dark Iron Geologist
turnin|Caught!|qid=4449|npc=Wooden Outhouse|map=Searing Gorge|mapid=1427|x=65.4|y=62
goto|Thorium Point|map=Searing Gorge|mapid=1427|x=37.7|y=26.5|era=1|radius=30
note|Get the flight path at Thorium Point|npc=Grisha|map=Searing Gorge|mapid=1427|x=34.9|y=30.5|note=Ride north-west across the gorge; Thorium Point is the scaffolded camp in the north-west.
accept|STOLEN: Smithing Tuyere and Lookout's Spyglass|qid=7728|npc=Wanted/Missing/Lost & Found|map=Searing Gorge|mapid=1427|x=37.5|y=26.8|why=Starts at an object: Wanted/Missing/Lost & Found|note=The Wanted/Missing/Lost & Found board
accept|JOB OPPORTUNITY: Culling the Competition|qid=7729|npc=Wanted/Missing/Lost & Found|map=Searing Gorge|mapid=1427|x=37.5|y=26.8|why=Starts at an object: Wanted/Missing/Lost & Found
accept|Curse These Fat Fingers|qid=7723|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.3|y=27.7
accept|Fiery Menace!|qid=7724|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.3|y=27.7
accept|Incendosaurs? Whateverosaur is More Like It|qid=7727|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.3|y=27.7
accept|What the Flux?|qid=7722|npc=Master Smith Burninate|map=Searing Gorge|mapid=1427|x=38.6|y=28.3
complete|JOB OPPORTUNITY: Culling the Competition|qid=7729|map=Searing Gorge|mapid=1427|x=38|y=31.9|era=1|note=Ride south from Thorium Point into the Cauldron: the Dark Iron Taskmasters and Slavers drive the slaves on the paths, and the Heavy War Golems patrol the floor below Velarok Windblade. Careful: the biggest golems are 49: pull them one at a time. Kill 15 Dark Iron Taskmaster; Kill 15 Dark Iron Slaver
complete|Curse These Fat Fingers|qid=7723|map=Searing Gorge|mapid=1427|x=44.8|y=38.7|era=1|note=Kill 20 Heavy War Golem
accept|Divine Retribution|qid=3441|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39|note=Velarok Windblade stands alone south of Thorium Point, at the edge of the Cauldron. Listen to his story.
complete|Divine Retribution|qid=3441|map=Searing Gorge|mapid=1427|x=39.1|y=39|era=1|note=Talk to Velarok Windblade
turnin|Divine Retribution|qid=3441|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39
accept|The Flawless Flame|qid=3442|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39
complete|The Flawless Flame|qid=3442|map=Searing Gorge|mapid=1427|x=40.7|y=36.7|era=1|note=Heavy War Golems patrol the Cauldron below Velarok Windblade and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the Grimesilt Outhouse Key: keep it. The Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge. The Slag Pit opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge. Careful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time. Collect 4 Heart of Flame from Blazing Elemental; Collect 4 Golem Oil from Magma Elemental
complete|Fiery Menace!|qid=7724|map=Searing Gorge|mapid=1427|x=38|y=33.3|era=1|note=Kill 20 Searing Lava Spider
complete|Incendosaurs? Whateverosaur is More Like It|qid=7727|map=Searing Gorge|mapid=1427|x=43.4|y=28.3|era=1|note=Kill 20 Incendosaur: Below ground
complete|What the Flux?|qid=7722|map=Searing Gorge|mapid=1427|x=40.5|y=35.7|era=1|note=Collect Secret Plans: Fiery Flux: Below ground: the plans, on the The Slag Pit's upper ledge
turnin|The Flawless Flame|qid=3442|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=38.9|y=38.7
accept|Forging the Shaft|qid=3443|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=38.9|y=38.7
turnin|JOB OPPORTUNITY: Culling the Competition|qid=7729|npc=Taskmaster Scrange|map=Searing Gorge|mapid=1427|x=38.8|y=27.6|note=Ride back north to Thorium Point, just past Velarok Windblade.
turnin|Incendosaurs? Whateverosaur is More Like It|qid=7727|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.8|y=27.8
turnin|Fiery Menace!|qid=7724|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.8|y=27.8
turnin|Curse These Fat Fingers|qid=7723|npc=Hansel Heavyhands|map=Searing Gorge|mapid=1427|x=38.8|y=27.8
turnin|What the Flux?|qid=7722|npc=Master Smith Burninate|map=Searing Gorge|mapid=1427|x=38.6|y=28.3
complete|Forging the Shaft|qid=3443|map=Searing Gorge|mapid=1427|x=39.9|y=27.8|era=1|note=The Dark Iron Steamsmiths work the furnaces in the middle of the Cauldron; half of them carry a Thorium Plated Dagger, one in ten the Smithing Tuyere. Slaves, Slavers and Taskmasters carry daggers too. Collect 8 Thorium Plated Dagger from Slave Worker
complete|STOLEN: Smithing Tuyere and Lookout's Spyglass|qid=7728|map=Searing Gorge|mapid=1427|x=40|y=48.3|era=1|note=Collect Smithing Tuyere from Dark Iron Steamsmith
turnin|Forging the Shaft|qid=3443|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39|y=39.3
accept|The Flame's Casing|qid=3452|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39|y=39.3|note=Velarok Windblade: The Flame's Casing, for the next guide's crossing of the gorge at about 52 (its Twilight cultists, elites 47-50, are at your level now)
note|His next request needs the Symbol of Ragnaros from elite cultists: leave it.
complete|STOLEN: Smithing Tuyere and Lookout's Spyglass|qid=7728|map=Searing Gorge|mapid=1427|x=33.7|y=51.9|era=1|note=The Dark Iron Lookouts stand on the ridges around the sentry towers south of the Cauldron; about one in ten carries the Lookout's Spyglass. Collect Lookout's Spyglass from Dark Iron Lookout
accept|The Key to Freedom|qid=4451|note=Only with the Grimesilt Outhouse Key: back east to the Wooden Outhouse at the dig site.
turnin|The Key to Freedom|qid=4451|npc=Wooden Outhouse|map=Searing Gorge|mapid=1427|x=65.3|y=62.2
turnin|STOLEN: Smithing Tuyere and Lookout's Spyglass|qid=7728|npc=Taskmaster Scrange|map=Searing Gorge|mapid=1427|x=38.8|y=27.6
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_40_50_05_THE_HINTERLANDS|title=The Hinterlands & Swamp of Sorrows|bracket=40-50|faction=Horde|levels=49-50|zone=The Hinterlands|confidence=external|source=polestar|next=HP_HORDE_40_50_06_AZSHARA
fly|Tarren Mill
goto|Gilveradin Sunchaser's camp|map=The Hinterlands|mapid=1425|x=26.7|y=48.6|era=1|radius=30
turnin|Ripple Recovery|qid=650|npc=Gilveradin Sunchaser|map=The Hinterlands|mapid=1425|x=26.6|y=48.5|note=Ride north-east from Tarren Mill into the The Hinterlands and east along the road; Gilveradin Sunchaser camps on the hill south of the elves' Quel'Danil Lodge.
accept|A Sticky Situation|qid=77|npc=Gilveradin Sunchaser|map=The Hinterlands|mapid=1425|x=26.6|y=48.5
complete|Lines of Communication|qid=2995|map=The Hinterlands|mapid=1425|x=28.6|y=46|era=1|note=The Highvale elves camp around Quel'Danil Lodge. Burn the report, the notes and the records in their camps. Rin'ji is held inside the lodge: lead him out and fight off the ambush on the way. Careful: Groups of about three elves ambush the escort, usually twice. Click Highvale Report; Click Highvale Notes; Click Highvale Records
accept|Rin'ji is Trapped!|qid=2742|npc=Rin'ji|map=The Hinterlands|mapid=1425|x=30.6|y=47
complete|Rin'ji is Trapped!|qid=2742|note=Escort Rin'ji to safety
complete|Sprinkle's Secret Ingredient|qid=2641|map=The Hinterlands|mapid=1425|x=40.6|y=59.7|era=1|note=East of the village, the violet flower grows in the hills. Collect Violet Tragan: Underwater
accept|Vilebranch Hooligans|qid=7839|npc=Smith Slagtree|map=The Hinterlands|mapid=1425|x=77.2|y=79.9|note=Follow the roads east across the The Hinterlands to the troll village on the eastern coast.
home|Revantusk Village|npc=Lard|map=The Hinterlands|mapid=1425|x=78|y=81.4
accept|Lard Lost His Lunch|qid=7840|npc=Lard|map=The Hinterlands|mapid=1425|x=78|y=81.4
note|Get the flight path at Revantusk Village|npc=Gorkas|map=The Hinterlands|mapid=1425|x=81.6|y=81.9
accept|Snapjaws, Mon!|qid=7815|npc=Katoom the Angler|map=The Hinterlands|mapid=1425|x=80.4|y=81.5
accept|Avenging the Fallen|qid=7830|npc=Huntsman Markhor|map=The Hinterlands|mapid=1425|x=79.1|y=79.6
accept|Hunt the Savages|qid=7829|npc=Huntsman Markhor|map=The Hinterlands|mapid=1425|x=79.1|y=79.6
accept|Stalking the Stalkers|qid=7828|npc=Huntsman Markhor|map=The Hinterlands|mapid=1425|x=79.1|y=79.6
accept|Message to the Wildhammer|qid=7841|npc=Otho Moji'ko|map=The Hinterlands|mapid=1425|x=79.2|y=79.1
accept|Cannibalistic Cousins|qid=7844|npc=Mystic Yayo'jin|map=The Hinterlands|mapid=1425|x=78.7|y=78.4
accept|Gammerita, Mon!|qid=7816|npc=Katoom the Angler|map=The Hinterlands|mapid=1425|x=80.3|y=81.3
accept|Separation Anxiety|qid=7849|npc=Huntsman Markhor|map=The Hinterlands|mapid=1425|x=79.1|y=79.6|note=Separation Anxiety, Kidnapped Elder Torntusk! and Dark Vessels are group quests: they send you into Jintha'Alor, whose trolls are elite (46-50). Take them with a group of three or more; skip them if you are alone, the route has you grind the experience back. Primal Torntusk stands up on top of the inn, above Lard: go up, the arrow cannot tell the levels apart.
accept|Kidnapped Elder Torntusk!|qid=7845|npc=Primal Torntusk|map=The Hinterlands|mapid=1425|x=78.1|y=81.2
accept|Dark Vessels|qid=7850|npc=Primal Torntusk|map=The Hinterlands|mapid=1425|x=78.1|y=81.2
complete|Snapjaws, Mon!|qid=7815|map=The Hinterlands|mapid=1425|x=76.2|y=84|era=1|note=The big turtles crawl along the beaches north of the village, and Whiskey Slim's bottles of port lie on the same beaches, from the village up to the The Overlook Cliffs: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it. Careful: the biggest Saltwater Snapjaws are 50: pull them one at a time. Kill 15 Saltwater Snapjaw
complete|Whiskey Slim's Lost Grog|qid=580|map=The Hinterlands|mapid=1425|x=75.9|y=83.1|era=1|note=Collect 12 Pupellyverbos Port: Pupellyverbos Port, on the beaches
complete|Gammerita, Mon!|qid=7816|map=The Hinterlands|mapid=1425|x=80.4|y=58.2|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Gammerita is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back. Gammerita walks the shore below the The Overlook Cliffs, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore. Collect Katoom's Best Lure from Gammerita
turnin|Rin'ji is Trapped!|qid=2742|npc=Rin'ji's Secret|map=The Hinterlands|mapid=1425|x=86.2|y=59.1|note=The secret lies on the The Overlook Cliffs, above the beach.
accept|Rin'ji's Secret|qid=2782|npc=Rin'ji's Secret|map=The Hinterlands|mapid=1425|x=86.2|y=59.1|why=Starts at an object: Rin'ji's Secret|note=for Oran Snakewrithe in the Undercity, around level 50
complete|Lard Lost His Lunch|qid=7840|map=The Hinterlands|mapid=1425|x=84.5|y=41.2|era=1|note=North along the coast, Lard's picnic basket is on the small island; a Vilebranch Kidnapper guards it. Collect Lard's Lunch from Vilebranch Kidnapper
turnin|Cortello's Riddle|qid=626|npc=Cortello's Treasure|map=The Hinterlands|mapid=1425|x=80.8|y=46.8|note=Underwater
complete|Stalking the Stalkers|qid=7828|map=The Hinterlands|mapid=1425|x=78|y=52.2|era=1|note=West of the island, the Vilebranch scalpers hold the temples of Agol'watha and Shaol'watha. Slagtree's tools lie at one of the temples. The Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and Skulk Rock. The Wildkin Muisek Vessel works on owlbeasts once they die, and the Skylords' Long Elegant Feathers count for Otho Moji'ko's second message (ten). Careful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use Infected Bite. When a Silvermane Howler falls to 50% health or lower, it calls for help from anything within 25 yd. Kill 15 Silvermane Stalker
complete|Vilebranch Hooligans|qid=7839|map=The Hinterlands|mapid=1425|x=72.5|y=53|era=1|note=Collect Slagtree's Lost Tools
complete|Cannibalistic Cousins|qid=7844|map=The Hinterlands|mapid=1425|x=71.9|y=48.5|era=1|note=Kill 30 Vilebranch Scalper; Kill 15 Vilebranch Soothsayer
complete|Avenging the Fallen|qid=7830|map=The Hinterlands|mapid=1425|x=71.2|y=49.8|era=1|note=Collect Skylord Plume from Razorbeak Skylord
complete|Hunt the Savages|qid=7829|map=The Hinterlands|mapid=1425|x=64.8|y=50.6|era=1|note=Kill 20 Savage Owlbeast
complete|A Sticky Situation|qid=77|map=The Hinterlands|mapid=1425|x=59.9|y=42.5|era=1|note=The crates of Hinterlands Honey Ripple lie around the abandoned Horde camp at Skulk Rock, among the oozes. Collect 10 Hinterlands Honey Ripple from Horde Supply Crate
complete|Testing the Vessel|qid=3123|map=The Hinterlands|mapid=1425|x=61|y=42.8|era=1|note=Careful: Stealthed wolves and griffons roam the Valorwind Lake area. Collect 10 Wildkin Muisek from Savage Owlbeast; Use Wildkin Muisek Vessel
note|Collect 10 Long Elegant Feather from Razorbeak Skylord|map=The Hinterlands|mapid=1425|x=61.4|y=42.4|era=1
complete|Cannibalistic Cousins|qid=7844|map=The Hinterlands|mapid=1425|x=65.3|y=44.8|era=1|note=South-west of the lake, the Vilebranch soothsayers hold the The Altar of Zul, the troll temple south of the central hills. Qiaga and Morta'gya the Keeper (elite, 50) stand at its top: take the soothsayers on the lower steps. South-west, the Silvermane Howlers roam the hills east of the Witherbark villages. Kill 30 Vilebranch Scalper; Kill 15 Vilebranch Soothsayer
complete|Stalking the Stalkers|qid=7828|map=The Hinterlands|mapid=1425|x=51.1|y=40.6|era=1|note=Kill 15 Silvermane Howler
accept|Find OOX-09/HL!|qid=485|note=Only with the distress beacon: the robot sits at the head of the river west of Skulk Rock. Escort it east to the shore beyond the The Overlook Cliffs; its reward waits with Oglethorpe in Booty Bay. Careful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand.
turnin|Find OOX-09/HL!|qid=485|npc=Homing Robot OOX-09/HL|map=The Hinterlands|mapid=1425|x=49.3|y=37.7
accept|Rescue OOX-09/HL!|qid=836|npc=Homing Robot OOX-09/HL|map=The Hinterlands|mapid=1425|x=49.3|y=37.7
complete|Rescue OOX-09/HL!|qid=836|note=Escort OOX-09/HL to the shoreline beyond Overlook Cliff
turnin|A Sticky Situation|qid=77|npc=Gilveradin Sunchaser|map=The Hinterlands|mapid=1425|x=26.6|y=48.5
accept|Ripple Delivery|qid=81|npc=Gilveradin Sunchaser|map=The Hinterlands|mapid=1425|x=26.6|y=48.5|note=for Dran Droffers in Orgrimmar, around level 50
complete|Message to the Wildhammer|qid=7841|map=The Hinterlands|mapid=1425|x=29.7|y=50|era=1|note=Back west to Quel'Danil Lodge; rangers and marksmen stay near the lodge, scouts and outrunners on the slopes south of it. Kill 15 Highvale Scout; Kill 15 Highvale Outrunner; Kill 15 Highvale Ranger; Kill 15 Highvale Marksman
complete|Separation Anxiety|qid=7849|map=The Hinterlands|mapid=1425|x=58.6|y=64.8|era=1|note=Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of Jintha'Alor. The Vessels of Tainted Blood sit on the lower terraces, and Elder Torntusk is held at the top. The trolls inside are elite: stay with your group and keep to the paths. Collect Huntsman Malkhor's Skull from Pile of Skulls; Collect Huntsman Malkhor's Bones from Pile of Bones
turnin|Kidnapped Elder Torntusk!|qid=7845|npc=Elder Torntusk|map=The Hinterlands|mapid=1425|x=59.6|y=77.8|note=Elder Torntusk, at the top of Jintha'Alor
note|His next request, going on to the The Altar of Zul, is for a group.
complete|Dark Vessels|qid=7850|map=The Hinterlands|mapid=1425|x=63.5|y=73.2|era=1|note=Collect 10 Vessel of Tainted Blood
turnin|Vilebranch Hooligans|qid=7839|npc=Smith Slagtree|map=The Hinterlands|mapid=1425|x=77.2|y=79.9
turnin|Lard Lost His Lunch|qid=7840|npc=Lard|map=The Hinterlands|mapid=1425|x=78|y=81.4|note=Lard, inside
turnin|Snapjaws, Mon!|qid=7815|npc=Katoom the Angler|map=The Hinterlands|mapid=1425|x=80.3|y=81.3
turnin|Avenging the Fallen|qid=7830|npc=Huntsman Markhor|map=The Hinterlands|mapid=1425|x=79.1|y=79.6
turnin|Hunt the Savages|qid=7829|npc=Huntsman Markhor|map=The Hinterlands|mapid=1425|x=79.1|y=79.6
turnin|Stalking the Stalkers|qid=7828|npc=Huntsman Markhor|map=The Hinterlands|mapid=1425|x=79.1|y=79.6
turnin|Message to the Wildhammer|qid=7841|npc=Otho Moji'ko|map=The Hinterlands|mapid=1425|x=79.2|y=79.1
accept|Another Message to the Wildhammer|qid=7842|npc=Otho Moji'ko|map=The Hinterlands|mapid=1425|x=79.2|y=79.1
turnin|Cannibalistic Cousins|qid=7844|npc=Mystic Yayo'jin|map=The Hinterlands|mapid=1425|x=78.7|y=78.4
turnin|Another Message to the Wildhammer|qid=7842|npc=Otho Moji'ko|map=The Hinterlands|mapid=1425|x=79.2|y=79.1
accept|The Final Message to the Wildhammer|qid=7843|npc=Otho Moji'ko|map=The Hinterlands|mapid=1425|x=79.2|y=79.1
turnin|Dark Vessels|qid=7850|npc=Primal Torntusk|map=The Hinterlands|mapid=1425|x=78.1|y=81.2|note=Primal Torntusk stands up on top of the inn, above Lard: go up, the arrow cannot tell the levels apart.
turnin|Separation Anxiety|qid=7849|npc=Huntsman Markhor|map=The Hinterlands|mapid=1425|x=79.1|y=79.6
turnin|Gammerita, Mon!|qid=7816|npc=Katoom the Angler|map=The Hinterlands|mapid=1425|x=80.3|y=81.3
goto|Saltwater Snapjaw|map=The Hinterlands|mapid=1425|x=77.8|y=68.9|era=1|radius=30|note=If you skipped Gammerita, Mon! or the Jintha'Alor group quests, grind here to level 49.02 to stay on the route's plan.
level|49|note=grind on Saltwater Snapjaw
turnin|The Atal'ai Exile|qid=1429|npc=Atal'ai Exile|map=The Hinterlands|mapid=1425|x=33.6|y=75.2|note=South-west again, the exile hides by the ruins of Shadra'Alor.
accept|Return to Fel'Zerul|qid=1444|npc=Atal'ai Exile|map=The Hinterlands|mapid=1425|x=33.6|y=75.2
goto|Grim Message|map=The Hinterlands|mapid=1425|x=23.4|y=58.1|era=1|radius=30|note=South of the lodge the Witherbark trolls hold their villages. Every one of them carries a skull: with twenty, use Nimboya's Pike to make the Laden Pike, then plant it inside the village.
note|Collect 20 Witherbark Skull from Witherbark Scalper|map=The Hinterlands|mapid=1425|x=23.1|y=58.5|era=1
note|Use Nimboya's Pike|map=The Hinterlands|mapid=1425|x=31.9|y=58|era=1
note|Use Nimboya's Laden Pike: inside Hiri'watha: it can't be planted outside a village|map=The Hinterlands|mapid=1425|x=31.9|y=58|era=1
complete|Grim Message|qid=2932|note=Place the grim message.
goto|Aerie Peak well|map=The Hinterlands|mapid=1425|x=14.3|y=48.1|era=1|radius=30|note=Aerie Peak, the Wildhammer town, is all the way west, and the message goes by the well in its centre. The town is full of Alliance guards.
complete|The Final Message to the Wildhammer|qid=7843|map=The Hinterlands|mapid=1425|x=14.3|y=48.1|era=1|note=Use Final Message to the Wildhammer; Message to the Wildhammer Delivered
turnin|The Final Message to the Wildhammer|qid=7843|npc=Otho Moji'ko|map=The Hinterlands|mapid=1425|x=79.2|y=79.1
goto|Revantusk Village flight master|map=The Hinterlands|mapid=1425|x=81.7|y=81.9|era=1|radius=30
fly|Stonard
note|Get the flight path at Stonard|npc=Breyk|map=Swamp of Sorrows|mapid=1435|x=46|y=54.7|note=No flight path to Stonard yet: the arrow takes the quickest way there (by the Grom'gol flight and the road through Duskwood and Deadwind Pass). Learn Stonard's flight path when you arrive.
turnin|Return to Fel'Zerul|qid=1444|npc=Fel'zerul|map=Swamp of Sorrows|mapid=1435|x=47.8|y=54.9|note=On the top floor
accept|Fall From Grace|qid=2784|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.3|y=65.8|note=The ghostly orc stands by the road where the swamp meets the canyon into the Blasted Lands. Listen to his story.
complete|Fall From Grace|qid=2784|map=Swamp of Sorrows|mapid=1435|x=34.3|y=66.1|era=1|note=Talk to Fallen Hero of the Horde
turnin|Fall From Grace|qid=2784|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1
accept|The Disgraced One|qid=2621|npc=Fallen Hero of the Horde|map=Swamp of Sorrows|mapid=1435|x=34.4|y=66.1|note=for Dispatch Commander Ruag in Stonard, after the Blasted Lands
accept|A Boar's Vitality|qid=2583|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.2|note=Ride west out of Stonard and south through the canyon into the Blasted Lands; the two bloodmages stand by the road just inside.
accept|The Decisive Striker|qid=2585|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
accept|Snickerfang Jowls|qid=2581|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
accept|The Basilisk's Bite|qid=2601|npc=Bloodmage Lynnore|map=Blasted Lands|mapid=1419|x=50.6|y=14.2
accept|Vulture's Vigor|qid=2603|npc=Bloodmage Lynnore|map=Blasted Lands|mapid=1419|x=50.6|y=14.2
complete|Snickerfang Jowls|qid=2581|map=Blasted Lands|mapid=1419|x=50|y=15.4|era=1|note=The five quests share the same parts: gather them all in one sweep. West of the road the Black Slayer vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills. East of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south. Careful: Scorpok Stingers (50-51) use Venom Sting; Clack the Reaver adds Knockdown. Pull the Stingers one at a time. Collect Scorpok Pincer from Scorpok Stinger; Collect 3 Snickerfang Jowl from Starving Snickerfang; Collect 2 Blasted Boar Lung from Grunter
complete|A Boar's Vitality|qid=2583|map=Blasted Lands|mapid=1419|x=50|y=15.4|era=1|note=Collect 2 Scorpok Pincer from Scorpok Stinger; Collect Basilisk Brain from Deatheye; Collect 3 Blasted Boar Lung from Grunter
complete|The Decisive Striker|qid=2585|map=Blasted Lands|mapid=1419|x=50|y=15.4|era=1|note=Collect 3 Scorpok Pincer from Scorpok Stinger; Collect 2 Vulture Gizzard from Black Slayer; Collect Blasted Boar Lung from Grunter
complete|The Basilisk's Bite|qid=2601|map=Blasted Lands|mapid=1419|x=50.2|y=17.2|era=1|note=Collect 2 Vulture Gizzard from Black Slayer; Collect 10 Basilisk Brain from Deatheye
complete|Vulture's Vigor|qid=2603|map=Blasted Lands|mapid=1419|x=50.2|y=17.2|era=1|note=Collect 10 Vulture Gizzard from Black Slayer; Collect 2 Snickerfang Jowl from Starving Snickerfang
turnin|The Basilisk's Bite|qid=2601|npc=Bloodmage Lynnore|map=Blasted Lands|mapid=1419|x=50.6|y=14.2|note=Ride back north to the bloodmages.
turnin|Vulture's Vigor|qid=2603|npc=Bloodmage Lynnore|map=Blasted Lands|mapid=1419|x=50.6|y=14.2
note|Their follow-ups ask for the same parts again for a buff item and pay no experience: leave them.
turnin|A Boar's Vitality|qid=2583|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
turnin|The Decisive Striker|qid=2585|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
turnin|Snickerfang Jowls|qid=2581|npc=Bloodmage Drazial|map=Blasted Lands|mapid=1419|x=50.5|y=14.4
turnin|The Disgraced One|qid=2621|npc=Dispatch Commander Ruag|map=Swamp of Sorrows|mapid=1435|x=47.8|y=55|note=Ride back north through the canyon to Stonard.
accept|The Missing Orders|qid=2622|npc=Dispatch Commander Ruag|map=Swamp of Sorrows|mapid=1435|x=47.8|y=55
turnin|The Missing Orders|qid=2622|npc=Bengor|map=Swamp of Sorrows|mapid=1435|x=45|y=57.2
note|Bengor's The Swamp Talker is a level 55 quest: leave it.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_40_50_06_AZSHARA|title=Stranglethorn Vale, Azshara, Feralas & Tanaris|bracket=50-60|faction=Horde|levels=50-51|zone=Azshara|confidence=external|source=polestar|next=HP_HORDE_50_60_01_UN_GORO_CRATER
goto|Stonard|map=Swamp of Sorrows|mapid=1435|x=46.1|y=54.7|era=1|radius=30
fly|Booty Bay
turnin|Rescue OOX-22/FE!|qid=2767|npc=Oglethorpe Obnoticus|map=Stranglethorn Vale|mapid=1434|x=28.3|y=76.3|note=The flight from Stonard lands on Booty Bay's upper deck. Oglethorpe Obnoticus has his workshop on the upper ring of the bay. Oglethorpe Obnoticus, inside
turnin|Rescue OOX-09/HL!|qid=836|npc=Oglethorpe Obnoticus|map=Stranglethorn Vale|mapid=1434|x=28.3|y=76.3
turnin|Rescue OOX-17/TN!|qid=648|npc=Oglethorpe Obnoticus|map=Stranglethorn Vale|mapid=1434|x=28.3|y=76.3
turnin|An OOX of Your Own|qid=3721|npc=Oglethorpe Obnoticus|map=Stranglethorn Vale|mapid=1434|x=28.3|y=76.3
turnin|Deliver to MacKinley|qid=2874|npc="Sea Wolf" MacKinley|map=Stranglethorn Vale|mapid=1434|x=27.7|y=77.1|note="Sea Wolf" MacKinley, on the top floor: Stoley's shipment from Tanaris
accept|The Bloodsail Buccaneers|qid=608|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9|note=Fleet Master Seahorn, on the balcony of the same building
turnin|Whiskey Slim's Lost Grog|qid=580|npc=Whiskey Slim|map=Stranglethorn Vale|mapid=1434|x=27.1|y=77.4|note=Whiskey Slim sits in the Booty Bay inn. Whiskey Slim, in the inn
complete|The Bloodsail Buccaneers|qid=608|map=Stranglethorn Vale|mapid=1434|x=32.9|y=88.2|era=1|note=South of Booty Bay, three Bloodsail ships lie off the Wild Shore: Captain Stillwater, Captain Keelhaul and Fleet Master Firallon each stand on a deck with their crews. Swim out and work from ship to ship. Kill Captain Stillwater; Kill Captain Keelhaul; Kill Fleet Master Firallon
turnin|The Bloodsail Buccaneers|qid=608|npc=Fleet Master Seahorn|map=Stranglethorn Vale|mapid=1434|x=27.1|y=76.9
note|Collect Monogrammed Sash from Mok'rash|map=Stranglethorn Vale|mapid=1434|x=23.3|y=72.1|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. The Monogrammed Sash needs a group of 2. Skip it if you are alone: the route has you grind the XP back.
accept|The Monogrammed Sash|qid=8552
turnin|The Monogrammed Sash|qid=8552|npc=Captain Hecklebury Smotts|map=Stranglethorn Vale|mapid=1434|x=26.6|y=73.6
accept|The Captain's Cutlass|qid=8553|npc=Captain Hecklebury Smotts|map=Stranglethorn Vale|mapid=1434|x=26.6|y=73.6
turnin|The Captain's Cutlass|qid=8553|npc=Sprogger|map=Stranglethorn Vale|mapid=1434|x=26.7|y=73.7
accept|Message in a Bottle|qid=594
turnin|Message in a Bottle|qid=594|npc=Princess Poobah|map=Stranglethorn Vale|mapid=1434|x=38.5|y=80.6
goto|Booty Bay flight master|map=Stranglethorn Vale|mapid=1434|x=26.8|y=77|era=1|radius=30
fly|Grom'gol
turnin|Grim Message|qid=2932|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8|note=The flight lands at Grom'gol Base Camp; Nimboya stands by the Bubbling Cauldron.
accept|The Mind's Eye|qid=591|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
complete|The Mind's Eye|qid=591|map=Stranglethorn Vale|mapid=1434|x=52.9|y=27.6|era=1|note=These are elite mobs: grouping up is encouraged, look for people to do it with. Mai'Zoth (level 47 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back. Careful: Two elite caster guards, around level 45, stand with Mai'Zoth and join the fight together with him. Collect Mind's Eye from Mai'Zoth: Below ground
turnin|The Mind's Eye|qid=591|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
accept|Saving Yenniku|qid=592|npc=Kin'weelay|map=Stranglethorn Vale|mapid=1434|x=32.2|y=27.7
complete|Saving Yenniku|qid=592|map=Stranglethorn Vale|mapid=1434|x=39|y=58.4|era=1|note=Use Soul Gem: while he is alive: the gem fills; don't kill him
turnin|Saving Yenniku|qid=592|npc=Nimboya|map=Stranglethorn Vale|mapid=1434|x=32.1|y=27.8
goto|Zeppelin to Orgrimmar|map=Stranglethorn Vale|mapid=1434|x=31.4|y=29.9|era=1|radius=30
turnin|Rise of the Silithid|qid=32|npc=Zilzibin Drumlore|map=Orgrimmar|mapid=1454|x=56.3|y=46.6|note=On the way through Orgrimmar to the flight master, step into the Drag: Zilzibin Drumlore takes the insect report from Tanaris. Zilzibin Drumlore, the Drag
accept|March of the Silithid|qid=4494|npc=Zilzibin Drumlore|map=Orgrimmar|mapid=1454|x=56.3|y=46.8|note=March of the Silithid needs level 50: Zilzibin Drumlore, in the Drag, gives it from then on. Under 50, it waits: if you reach 50 in Azshara, this guide brings you back for it from Valormok; else the Azshara guide at 55 offers it again.
turnin|Ripple Delivery|qid=81|npc=Dran Droffers|map=Orgrimmar|mapid=1454|x=59.2|y=37|note=The Droffers' shop is a few steps further into the Drag. Dran Droffers, the Drag
accept|Bone-Bladed Weapons|qid=4300|npc=Jes'rimon|map=Orgrimmar|mapid=1454|x=55.8|y=34|note=Jes'rimon, in The Drag, upstairs in one of its tallest buildings, has Bone-Bladed Weapons for later; then your class trainer before you leave for Azshara. Jes'rimon, upstairs in The Drag
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=48.4|y=45.6|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|Report to Zor|qid=1262|npc=Zor Lonetree|map=Orgrimmar|mapid=1454|x=39|y=38.3|note=Zor Lonetree stands in the Valley of Wisdom: Nazeer Bloodpike's report from Dustwallow Marsh.
turnin|Service to the Horde|qid=7541|npc=Zor Lonetree|map=Orgrimmar|mapid=1454|x=39|y=38.3|note=Zor Lonetree: Service to the Horde
goto|Loh'atu|map=Azshara|mapid=1447|x=11.4|y=78.2|era=1|radius=30
accept|Spiritual Unrest|qid=5535|npc=Loh'atu|map=Azshara|mapid=1447|x=11.3|y=78.1|note=Ride east along the road out of Splintertree. Loh'atu waits at the Shadowsong Shrine just off the road, a few steps west of the Alliance's Talrendis Point: come in from the west and keep clear of the Azshara Sentinels and Jarrodenus (elite).
accept|A Land Filled with Hatred|qid=5536|npc=Loh'atu|map=Azshara|mapid=1447|x=11.3|y=78.1
complete|Spiritual Unrest|qid=5535|map=Azshara|mapid=1447|x=13.5|y=73.2|era=1|note=The Highborne ghosts haunt the ruins just north of the shrine; the Haldarr satyrs camp a little further north. Kill 6 Highborne Lichling: Highborne Lichling walks around Shadowsong Shrine: look inside the circle on the map; Kill 6 Highborne Apparition
complete|A Land Filled with Hatred|qid=5536|map=Azshara|mapid=1447|x=19.1|y=64|era=1|note=Kill 2 Haldarr Felsworn; Kill 2 Haldarr Trickster; Kill 6 Haldarr Satyr
turnin|Spiritual Unrest|qid=5535|npc=Loh'atu|map=Azshara|mapid=1447|x=11.3|y=78.1|note=Back to Loh'atu at the shrine; stay west of the Talrendis Point guards.
turnin|A Land Filled with Hatred|qid=5536|npc=Loh'atu|map=Azshara|mapid=1447|x=11.3|y=78.1
note|Get the flight path at Valormok|npc=Kroum|map=Azshara|mapid=1447|x=21.9|y=49.7|note=Follow the road north to Valormok, the Horde camp.
goto|Valormok flight master|map=Azshara|mapid=1447|x=22|y=49.7|era=1|radius=30|note=You reached 50 in Azshara: fly back to Orgrimmar for March of the Silithid and your level 50 training, then on to Thunder Bluff.
fly|Orgrimmar
accept|March of the Silithid|qid=4494|npc=Zilzibin Drumlore|map=Orgrimmar|mapid=1454|x=56.3|y=46.6|note=Zilzibin Drumlore is in the Drag; your class trainer next.
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=48.4|y=45.6|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.8|era=1|radius=30
fly|Thunder Bluff
goto|Valormok flight master|map=Azshara|mapid=1447|x=22|y=49.7|era=1|radius=30
fly|Thunder Bluff
accept|Assisting Arch Druid Runetotem|qid=3762|npc=Innkeeper Pala|map=Thunder Bluff|mapid=1456|x=45.7|y=64.4|note=Fly to Thunder Bluff; it is on the way to Camp Mojache. No flight path there yet? Fly to Camp Taurajo and ride west through Mulgore. Hamuul and Magatha are on the Elder Rise; Druids and Paladins train here (Turak Runetotem, Alodan the Hopeful). Innkeeper Pala, at the inn: for Hamuul
turnin|Assisting Arch Druid Runetotem|qid=3762|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.1|y=29|note=Arch Druid Hamuul Runetotem, on the Elder Rise
accept|Un'Goro Soil|qid=3761|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.1|y=29
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=29.9|class=PALADIN,DRUID
note|Un'Goro Soil is gathered in the next guide.
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.7|y=49.9|era=1|radius=30
fly|Camp Mojache
turnin|Testing the Vessel|qid=3123|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.4|y=43.5
home|Camp Mojache|npc=Innkeeper Greul|map=Feralas|mapid=1444|x=74.7|y=45.3
accept|Hippogryph Muisek|qid=3124|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
accept|Natural Materials|qid=3128|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6|note=Witch Doctor Uzer'i, if you don't carry it yet: the materials come on this loop
accept|The Sunken Temple|qid=3380|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
accept|The Strength of Corruption|qid=4120|npc=Talo Thornhoof|map=Feralas|mapid=1444|x=76.1|y=43.7|note=Talo Thornhoof: the bears are in Felwood
accept|Vengeance on the Northspring|qid=3063|npc=Talo Thornhoof|map=Feralas|mapid=1444|x=76.1|y=43.7|note=Talo Thornhoof: the Northspring harpies, at the far end of this loop
accept|Dark Heart|qid=3062|npc=Talo Thornhoof|map=Feralas|mapid=1444|x=76.1|y=43.7|note=Dark Heart: Edana Hatetalon (level 50, elite) roosts above the Northspring harpies this loop ends at. Grouping up is advised: skip it if you are alone.
complete|Hippogryph Muisek|qid=3124|map=Feralas|mapid=1444|x=58|y=62.8|era=1|note=The hippogryphs nest on the hills south-west of the camp. Kill one, then use the Muisek Vessel on its body. Nearly every one also drops the sinew and metallic fragments for Natural Materials. Collect 10 Hippogryph Muisek from Frayfeather Hippogryph; Use Hippogryph Muisek Vessel
complete|Natural Materials|qid=3128|map=Feralas|mapid=1444|x=58|y=62.8|era=1|note=Collect 20 Resilient Sinew from Frayfeather Hippogryph; Collect 40 Metallic Fragments from Frayfeather Hippogryph
note|Collect Hippogryph Egg|map=Feralas|mapid=1444|x=58|y=76.3|era=1|note=The hippogryph nests are on the hills to the south, around the Ruins of Isildien; each holds an egg for the Egg-O-Matic.
turnin|Hippogryph Muisek|qid=3124|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
accept|Faerie Dragon Muisek|qid=3125|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
complete|Faerie Dragon Muisek|qid=3125|map=Feralas|mapid=1444|x=70.2|y=46.6|era=1|note=The faerie dragons flit around the woods just west of the camp. Use the vessel on each one you kill; they carry the Encrusted Minerals too. Collect 8 Faerie Dragon Muisek from Sprite Dragon; Use Faerie Dragon Muisek Vessel
complete|Natural Materials|qid=3128|map=Feralas|mapid=1444|x=70.2|y=46.6|era=1|note=Collect 6 Encrusted Minerals from Sprite Darter
turnin|Faerie Dragon Muisek|qid=3125|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
accept|Treant Muisek|qid=3126|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
complete|Treant Muisek|qid=3126|map=Feralas|mapid=1444|x=73.9|y=38.8|era=1|note=The treants wander the forest roads between the camp and the middle of Feralas; there are only a few, so look along the paths. They carry the Splintered Logs too. Careful: a Vale Screamer (level 60) flies over the forest west of the camp: keep clear of it. Collect 3 Treant Muisek from Wandering Forest Walker; Use Treant Muisek Vessel
complete|Natural Materials|qid=3128|map=Feralas|mapid=1444|x=73.9|y=38.8|era=1|note=Collect 2 Splintered Log from Wandering Forest Walker
turnin|Treant Muisek|qid=3126|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.4|y=43.3
accept|Mountain Giant Muisek|qid=3127|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.4|y=43.3
turnin|Natural Materials|qid=3128|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.4|y=43.3
accept|Zapped Giants|qid=7003|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4|note=Ride north-west to the Forgotten Coast; Zorbin Fandazzle waits on the dock.
accept|Fuel for the Zapping|qid=7721|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
complete|Fuel for the Zapping|qid=7721|map=Feralas|mapid=1444|x=44.9|y=48.6|era=1|note=The Sea Sprays (46-48) wash along the shore just south of the dock and drop the Water Elemental Cores, as the Sea Elementals (47-49) do. The Wave and Deep Striders (47-49) wade in the water off the same beach: zap them with Zorbin's Ultra-Shrinker first, and shrunken they lose their elite strength. The Ultra-Shrinker lasts two hours: Zorbin Fandazzle has a second round once these are done. Collect 10 Water Elemental Core from Sea Elemental: Water Elemental Core, from the Sea Sprays
complete|Zapped Giants|qid=7003|map=Feralas|mapid=1444|x=44.1|y=49.1|era=1|note=Use Zorbin's Ultra-Shrinker: Zorbin's Ultra-Shrinker, on the Wave and Deep Striders in the water; Collect 15 Miniaturization Residue from Zapped Deep Strider
turnin|Zapped Giants|qid=7003|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
turnin|Fuel for the Zapping|qid=7721|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
accept|Again With the Zapped Giants|qid=7725|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
accept|Refuel for the Zapping|qid=7726|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
complete|Mountain Giant Muisek|qid=3127|map=Feralas|mapid=1444|x=39.9|y=22.2|era=1|note=The Land Walkers and Cliff Giants roam the hills north of the dock. Zap each one with Zorbin's Ultra-Shrinker first: shrunken, they are no longer elite. Every zapped giant drops residue; use the Muisek Vessel on its body too. The Sea Elementals and Sea Sprays along the shore have the last cores. Collect 7 Mountain Giant Muisek from Zapped Land Walker; Use Mountain Giant Muisek Vessel
complete|Refuel for the Zapping|qid=7726|map=Feralas|mapid=1444|x=37.5|y=33.1|era=1|note=Collect 6 Water Elemental Core from Sea Elemental
complete|Again With the Zapped Giants|qid=7725|map=Feralas|mapid=1444|x=37.7|y=34.5|era=1|note=Collect 10 Miniaturization Residue from Zapped Wave Strider; Use Zorbin's Ultra-Shrinker
turnin|Again With the Zapped Giants|qid=7725|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
turnin|Refuel for the Zapping|qid=7726|npc=Zorbin Fandazzle|map=Feralas|mapid=1444|x=44.7|y=43.4
complete|Vengeance on the Northspring|qid=3063|map=Feralas|mapid=1444|x=40.1|y=15.5|era=1|note=The Northspring harpies nest on the ridges in the far north-west, past the giants' hills. The Windcallers heal, so kill them first and pull one at a time. Kill 4 Northspring Harpy; Kill 4 Northspring Roguefeather; Kill 4 Northspring Slayer; Kill 4 Northspring Windcaller
note|Collect Horn of Hatetalon from Northspring Harpy|map=Feralas|mapid=1444|x=38.7|y=13.9|era=1|note=Edana Hatetalon (level 50, elite) roosts on the cliff just north of the harpies' nests, with harpies around her.
complete|Dark Heart|qid=3062|map=Feralas|mapid=1444|x=40.5|y=8.6|era=1|note=Use Horn of Hatetalon; Collect Edana's Dark Heart from Edana Hatetalon
complete|Improved Quality|qid=7734|map=Feralas|mapid=1444|x=52.4|y=29.7|era=1|note=On the way back south-east towards the camp, the Rage Scar yetis live around the caves in the hills by the road. Any of them can also drop a Perfect Yeti Hide, which starts a quest of its own. Collect 10 Rage Scar Yeti Hide from Rage Scar Yeti
accept|Perfect Yeti Hide|qid=7738
turnin|Mountain Giant Muisek|qid=3127|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
accept|Weapons of Spirit|qid=3129|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
turnin|Weapons of Spirit|qid=3129|npc=Witch Doctor Uzer'i|map=Feralas|mapid=1444|x=74.3|y=43.6
turnin|Improved Quality|qid=7734|npc=Jangdor Swiftstrider|map=Feralas|mapid=1444|x=74.4|y=42.9|note=Jangdor Swiftstrider, inside
turnin|Perfect Yeti Hide|qid=7738|npc=Jangdor Swiftstrider|map=Feralas|mapid=1444|x=74.4|y=42.9
turnin|Vengeance on the Northspring|qid=3063|npc=Talo Thornhoof|map=Feralas|mapid=1444|x=76.1|y=43.7
turnin|Dark Heart|qid=3062|npc=Talo Thornhoof|map=Feralas|mapid=1444|x=76.1|y=43.7
goto|Camp Mojache flight master|map=Feralas|mapid=1444|x=75.4|y=44.3|era=1|radius=30
fly|Gadgetzan
turnin|March of the Silithid|qid=4494|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Alchemist Pestlezugg, inside
accept|Bungle in the Jungle|qid=4496|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Alchemist Pestlezugg, inside
turnin|Sprinkle's Secret Ingredient|qid=2641|npc=Sprinkle|map=Tanaris|mapid=1446|x=51|y=26.9
accept|Delivery for Marin|qid=2661|npc=Sprinkle|map=Tanaris|mapid=1446|x=51|y=26.9|note=Gadgetzan's Auction House is the last one before Un'Goro. There, A-Me 01 (Chasing A-Me 01) asks for a Mithril Casing, an Engineering item, before her escort: buy one here if you want that chain.
accept|Super Sticky|qid=4504|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=Tran'rek, beside the wind rider master
home|Gadgetzan|npc=Innkeeper Fizzgrimble|map=Tanaris|mapid=1446|x=52.4|y=27.9
turnin|The Super Egg-O-Matic|qid=2741|npc=Egg-O-Matic|map=Tanaris|mapid=1446|x=52.3|y=27|note=The Egg-O-Matic, in the middle of town
turnin|Delivery for Marin|qid=2661|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6
accept|Noggenfogger Elixir|qid=2662|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6
turnin|Noggenfogger Elixir|qid=2662|npc=Marin Noggenfogger|map=Tanaris|mapid=1446|x=51.7|y=28.6
note|Pestlezugg's samples come from Un'Goro Crater.
turnin|The Sunken Temple|qid=3380|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9|note=Ride south along the road to the Broken Pillar; Marvon Rivetseeker camps beside it. From here the road west leads down into Un'Goro Crater, where the next guide starts.
accept|The Stone Circle|qid=3444|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9
note|Keep The Stone Circle: Marvon Rivetseeker's chest is opened on a later visit.
complete|The Dunemaul Compound|qid=5863|map=Tanaris|mapid=1446|x=42.7|y=53.1|era=1|note=South of the Broken Pillar the Dunemaul ogres hold their compound, with Gor'marok the Ravager at its eastern end: Andi Lynn's quest, if you still carry it from Tanaris. Kill 10 Dunemaul Brute; Kill 10 Dunemaul Enforcer; Kill Gor'marok the Ravager: Below ground
complete|Thistleshrub Valley|qid=3362|map=Tanaris|mapid=1446|x=29.6|y=66.4|era=1|note=West from the compound, on the way to Un'Goro's ramp: Thistleshrub Valley's Gnarled Thistleshrubs and Rootshapers (49-50) are Tran'rek's, carried from your second Tanaris visit. They wander a lot: pull them one at a time. Tran'rek takes them on the next guide's Gadgetzan stop. Kill 8 Gnarled Thistleshrub; Kill 8 Thistleshrub Rootshaper
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_50_60_01_UN_GORO_CRATER|title=Un'Goro Crater, Badlands, Searing Gorge & Burning Steppes|bracket=50-60|faction=Horde|levels=51-53|zone=Un'Goro Crater|confidence=external|source=polestar|next=HP_HORDE_50_60_02_FELWOOD
goto|Marshal's Refuge|map=Un'Goro Crater|mapid=1449|x=41.9|y=2.7|era=1|radius=30
note|Get the flight path at Marshal's Refuge|npc=Gryfe|map=Un'Goro Crater|mapid=1449|x=45.1|y=5.9|note=From the Broken Pillar ride west to the long ramp that winds down into Un'Goro Crater, then follow the crater's north wall to Marshal's Refuge, a camp in the cliff caves. Everyone here is neutral.
accept|Crystals of Power|qid=4284|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, at the back of the cave; below ground
accept|Roll the Bones|qid=3882|npc=Spark Nilminer|map=Un'Goro Crater|mapid=1449|x=43.4|y=7.5
accept|Alien Ecology|qid=3883|npc=Hol'anyee Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.3
accept|Expedition Salvation|qid=3881|npc=Williden Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.2
accept|Larion and Muigin|qid=4145|npc=Larion|map=Un'Goro Crater|mapid=1449|x=45.5|y=8.6
accept|Beware of Pterrordax|qid=4501|npc=Beware of Pterrordax|map=Un'Goro Crater|mapid=1449|x=43.5|y=8.3|why=Starts at an object: Beware of Pterrordax|note=the wooden sign beside Spraggle Frock, by the flight master: the Frenzied Pterrordax (51-54) come on the pylon loop
accept|Shizzle's Flyer|qid=4503|npc=Shizzle|map=Un'Goro Crater|mapid=1449|x=44.2|y=11.4|note=Shizzle, at the refuge entrance
accept|Chasing A-Me 01|qid=4243|npc=Karna Remtravel|map=Un'Goro Crater|mapid=1449|x=46.2|y=13.4|note=Karna Remtravel, just outside
note|From here on pick up every Power Crystal (blue, green, red, yellow) and every Un'Goro Soil pile you pass: 20 for Hamuul, and 5 more for Pestlezugg if you carry Bungle in the Jungle.
complete|Super Sticky|qid=4504|map=Un'Goro Crater|mapid=1449|x=45.7|y=15.5|era=1|note=The tar pits lie just south of the refuge. Tar Beasts, Lurkers and Creepers drop the Super Sticky Tar. Careful: the Lurkers reach 54 and the Tar Lords stand among them: take the Tar Beasts (50-51) and Creepers (51-52). Collect 12 Super Sticky Tar from Tar Lord
complete|Shizzle's Flyer|qid=4503|map=Un'Goro Crater|mapid=1449|x=50.4|y=12.6|era=1|note=Pterrordax (50-52) fly over the east of the crater, from the slopes below the refuge southward; their webbed scales are for Shizzle, and Spraggle Frock's sign wants ten of them. Leave the Frenzied Pterrordax over the west for the pylon loop. Collect 8 Webbed Pterrordax Scale from Pterrordax
complete|Beware of Pterrordax|qid=4501|map=Un'Goro Crater|mapid=1449|x=50.4|y=12.6|era=1|note=Kill 10 Pterrordax
complete|Crystals of Power|qid=4284|map=Un'Goro Crater|mapid=1449|x=54|y=18.1|era=1|note=The crystal clusters stand all over the crater, many around Fire Plume Ridge. Take a few extra of each colour for the pylons. Collect 7 Red Power Crystal; Collect 7 Yellow Power Crystal; Collect 7 Green Power Crystal; Collect 7 Blue Power Crystal
complete|Larion and Muigin|qid=4145|map=Un'Goro Crater|mapid=1449|x=54.2|y=13.7|era=1|note=Ride south-west to Fire Plume Ridge, the volcano in the middle of the crater. Bloodpetal Flayers grow around its foot. South of the hot springs, Dinosaur Bones lie on the ground among the Stegodons and drop from the Diemetradons nearby, which also carry the scales Shizzle wants. Careful: the Stegodons are elites (52-53): pick the bones up around them, don't pull them; the Elder Diemetradons are 53-55, take the smaller ones. Ravasaurs hunt in packs in the south-west: their claws are for Jes'rimon, and now and then one carries a Mangled Journal (a rare drop: take its quest only if you get one). Avoid Gruff, a level 57 Stegodon. Ride south-west along the western cliffs. Bloodpetal Trappers grow in the jungle there. Careful: the biggest Trappers are 53: pull them one at a time. Kill 5 Bloodpetal Flayer; Kill 5 Bloodpetal Trapper
complete|Roll the Bones|qid=3882|map=Un'Goro Crater|mapid=1449|x=36.3|y=65.2|era=1|note=Collect 8 Dinosaur Bone
complete|Shizzle's Flyer|qid=4503|map=Un'Goro Crater|mapid=1449|x=35.6|y=61.1|era=1|note=Collect 8 Webbed Diemetradon Scale from Elder Diemetradon
complete|Expedition Salvation|qid=3881|map=Un'Goro Crater|mapid=1449|x=38.5|y=66.1|era=1|note=The expedition's lost equipment lies in the south-west jungle. Collect Research Equipment
complete|Bungle in the Jungle|qid=4496|map=Un'Goro Crater|mapid=1449|x=45.5|y=72.3|era=1|note=Careful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd. The Hive Guards (54) and the Queen stand inside the hive: work the Workers and Wasps outside it. Collect Gorishi Scent Gland from Gorishi Reaver
complete|Alien Ecology|qid=3883|map=Un'Goro Crater|mapid=1449|x=48.7|y=85.3|era=1|note=Use Unused Scraping Vial; Collect Hive Wall Sample from Gorishi Hive Hatchery
accept|Williden's Journal|qid=3884|note=Use the Mangled Journal to start it
accept|Microcrystal Contamination|qid=87494|note=Use the scale to start Microcrystal Contamination, for Torwa Pathfinder
accept|The Fare of Lar'korwi|qid=4290|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Torwa Pathfinder camps in the south-east corner of the crater.
accept|Uncanny Crystal|qid=87492|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Torwa Pathfinder: Uncanny Crystal, a short ride west of his camp
accept|The Apes of Un'Goro|qid=4289|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Torwa Pathfinder: The Apes of Un'Goro, the gorillas of the north-east plateau on the pylon loop
turnin|Microcrystal Contamination|qid=87494|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Torwa Pathfinder: Microcrystal Contamination, if the scale dropped
complete|The Fare of Lar'korwi|qid=4290|map=Un'Goro Crater|mapid=1449|x=68.9|y=57.6|era=1|note=North of Torwa, a dead Threshadon lies by the water. The Damaged Blue Crystal lies on the ground a short ride west of Torwa Pathfinder's camp. Collect Piece of Threshadon Carcass from Fresh Threshadon Carcass
complete|Uncanny Crystal|qid=87492|map=Un'Goro Crater|mapid=1449|x=66.3|y=75.2|era=1|note=Collect Damaged Blue Crystal
turnin|The Fare of Lar'korwi|qid=4290|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
turnin|Uncanny Crystal|qid=87492|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|The Scent of Lar'korwi|qid=4291|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
complete|The Scent of Lar'korwi|qid=4291|map=Un'Goro Crater|mapid=1449|x=67|y=73|era=1|note=The Lar'korwi Mates prowl the jungle north-west of Torwa Pathfinder. Collect 2 Ravasaur Pheromone Gland from Lar'korwi Mate
accept|It's a Secret to Everybody|qid=3844|npc=A Wrecked Raft|map=Un'Goro Crater|mapid=1449|x=63.2|y=68.8|why=Starts at an object: A Wrecked Raft|note=The raft lies on the shore of the south-eastern lake; the small pack sits in the water beside it.
turnin|It's a Secret to Everybody|qid=3844|npc=A Small Pack|map=Un'Goro Crater|mapid=1449|x=63|y=69|note=Underwater
accept|It's a Secret to Everybody|qid=3845|npc=A Small Pack|map=Un'Goro Crater|mapid=1449|x=63|y=69|why=Starts at an object: A Small Pack
complete|It's a Secret to Everybody|qid=3845|map=Un'Goro Crater|mapid=1449|x=63.1|y=69.1|era=1|note=Use A Small Pack; Collect Large Compass; Collect Curled Map Parchment; Collect Lion-headed Key
turnin|The Scent of Lar'korwi|qid=4291|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
complete|Larion and Muigin|qid=4145|map=Un'Goro Crater|mapid=1449|x=75.1|y=48.6|era=1|note=Ride north along the east side. Bloodpetal Lashers and Threshers fill the jungle. Kill 5 Bloodpetal Thresher
complete|Larion and Muigin|qid=4145|map=Un'Goro Crater|mapid=1449|x=73.2|y=46.3|era=1|note=The expedition's crate sits at an abandoned camp in the eastern jungle. Kill 5 Bloodpetal Lasher
complete|Expedition Salvation|qid=3881|map=Un'Goro Crater|mapid=1449|x=68.5|y=36.5|era=1|note=Collect Crate of Foodstuffs
turnin|Shizzle's Flyer|qid=4503|npc=Shizzle|map=Un'Goro Crater|mapid=1449|x=44.1|y=11.7|note=Shizzle, at the entrance
turnin|Larion and Muigin|qid=4145|npc=Larion|map=Un'Goro Crater|mapid=1449|x=45.5|y=8.9
accept|Marvon's Workshop|qid=4147|npc=Larion|map=Un'Goro Crater|mapid=1449|x=45.5|y=8.9
turnin|It's a Secret to Everybody|qid=3845|npc=Linken|map=Un'Goro Crater|mapid=1449|x=44.8|y=8
accept|It's a Secret to Everybody|qid=3908|npc=Linken|map=Un'Goro Crater|mapid=1449|x=44.8|y=8
turnin|Expedition Salvation|qid=3881|npc=Williden Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.2
turnin|Williden's Journal|qid=3884|npc=Williden Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.2
turnin|Alien Ecology|qid=3883|npc=Hol'anyee Marshal|map=Un'Goro Crater|mapid=1449|x=43.8|y=7.3
turnin|Roll the Bones|qid=3882|npc=Spark Nilminer|map=Un'Goro Crater|mapid=1449|x=43.4|y=7.5
turnin|Crystals of Power|qid=4284|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, below ground
accept|The Northern Pylon|qid=4285|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
accept|The Eastern Pylon|qid=4287|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
accept|The Western Pylon|qid=4288|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
accept|Lost!|qid=4492|npc=Spraggle Frock|map=Un'Goro Crater|mapid=1449|x=43.6|y=8.3|note=Spraggle Frock, beside the flight master: Ringo is found at the end of this loop
note|Keep Larion's Marvon's Workshop and Linken's letter for later guides.
complete|The Northern Pylon|qid=4285|map=Un'Goro Crater|mapid=1449|x=56.5|y=12.5|era=1|note=The pylon stands on the slope east of the refuge. Click Northern Crystal Pylon
turnin|Chasing A-Me 01|qid=4243|npc=A-Me 01|map=Un'Goro Crater|mapid=1449|x=67.5|y=16.8|note=The gorillas live on the north-east plateau: Torwa Pathfinder wants two pelts of each kind, and the Thunderers (52-53) are the biggest. Stay out of the deepest cave: U'cha lives there. A-Me 01, the robot on the plateau; below ground
complete|The Apes of Un'Goro|qid=4289|map=Un'Goro Crater|mapid=1449|x=67.7|y=16.6|era=1|note=Collect 2 Un'Goro Gorilla Pelt from Un'Goro Gorilla; Collect 2 Un'Goro Stomper Pelt from Un'Goro Stomper; Collect 2 Un'Goro Thunderer Pelt from Un'Goro Thunderer
note|A-Me 01 then wants a Mithril Casing, an Engineering item. Skip it unless you have one.
complete|Un'Goro Soil|qid=3761|map=Un'Goro Crater|mapid=1449|x=69.2|y=20.5|era=1|note=Careful: Gorishi Workers may call for help within 25 yd when below 45% health; silithids cast Silithid Pox and Tunnelers and the Hive Guard use Tunneler Acid. Collect 20 Un'Goro Soil from Bloodpetal Thresher
complete|Bungle in the Jungle|qid=4496|map=Un'Goro Crater|mapid=1449|x=69.2|y=20.5|era=1|note=Collect 5 Un'Goro Soil from Bloodpetal Thresher
complete|The Eastern Pylon|qid=4287|map=Un'Goro Crater|mapid=1449|x=77.2|y=50|era=1|note=Ride down the east side of the crater to the pylon on the eastern cliffs. Click Eastern Crystal Pylon
complete|Bone-Bladed Weapons|qid=4300|map=Un'Goro Crater|mapid=1449|x=72.6|y=50.6|era=1|note=Careful: There are many ravasaurs roaming the area, so you can easily pull several at the same time. Collect 8 White Ravasaur Claw from Ravasaur Hunter
turnin|The Apes of Un'Goro|qid=4289|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Torwa Pathfinder's camp is in the south-east corner, a short ride from the The Marshlands.
turnin|Microcrystal Contamination|qid=87494|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=Torwa Pathfinder: Microcrystal Contamination, if the scale dropped
complete|The Western Pylon|qid=4288|map=Un'Goro Crater|mapid=1449|x=23.9|y=59.2|era=1|note=Cross the south of the crater to the pylon on the western cliffs. Click Western Crystal Pylon
complete|Beware of Pterrordax|qid=4501|map=Un'Goro Crater|mapid=1449|x=21|y=58.4|era=1|note=The Frenzied Pterrordax fly over the western cliffs around the pylon. Careful: the biggest are 54: pull them one at a time. Kill 15 Frenzied Pterrordax
accept|Finding the Source|qid=974|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.8|y=50.5|note=Krakle the goblin sits at Golakka Hot Springs, just east of the pylon.
complete|Finding the Source|qid=974|map=Un'Goro Crater|mapid=1449|x=49.7|y=45.6|era=1|note=Living Blazes (54-55) and Scorching Elementals (53-54) roam the slopes of Fire Plume Ridge, and the path up has the fewest. Use Krakle's Thermometer; Find the hottest area of Fire Plume Ridge
turnin|Finding the Source|qid=974|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.9|y=50.2
accept|The New Springs|qid=980|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.9|y=50.2
note|Krakle sends you to Donova Snowden in Winterspring: keep it.
turnin|Lost!|qid=4492|npc=Ringo|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9|note=Ride east again to the foot of Fire Plume Ridge: Ringo sits on its eastern slope, lost and exhausted.
accept|A Little Help From My Friends|qid=4491|npc=Ringo|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9
goto|Escort Ringo|map=Un'Goro Crater|mapid=1449|x=43.7|y=8.3|era=1|radius=30|note=Ringo faints along the way to Marshal's Refuge, and Spraggle's Canteen wakes him.
complete|A Little Help From My Friends|qid=4491|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9|era=1|note=Use Spraggle's Canteen; Escort Ringo to Spraggle Frock at Marshal's Refuge
turnin|A Little Help From My Friends|qid=4491|npc=Spraggle Frock|map=Un'Goro Crater|mapid=1449|x=43.6|y=8.7|note=Marshal's Refuge: Spraggle Frock beside the flight master, J.D. Collie below ground. Spraggle Frock, beside the flight master
turnin|Beware of Pterrordax|qid=4501|npc=Spraggle Frock|map=Un'Goro Crater|mapid=1449|x=43.6|y=8.7
turnin|The Northern Pylon|qid=4285|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=Below ground
turnin|The Eastern Pylon|qid=4287|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
turnin|The Western Pylon|qid=4288|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
accept|Making Sense of It|qid=4321|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
turnin|Making Sense of It|qid=4321|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
goto|Gadgetzan|map=Tanaris|mapid=1446|x=52.5|y=27.9|era=1|radius=30
turnin|The Dunemaul Compound|qid=5863|npc=Andi Lynn|map=Tanaris|mapid=1446|x=52.7|y=27.4|note=The hearth lands in Gadgetzan: Andi Lynn takes the Dunemaul Compound.
turnin|Thistleshrub Valley|qid=3362|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7|note=Tran'rek stands beside the wind rider master.
turnin|Super Sticky|qid=4504|npc=Tran'rek|map=Tanaris|mapid=1446|x=51.5|y=26.7
turnin|Bungle in the Jungle|qid=4496|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Alchemist Pestlezugg, inside
fly|Orgrimmar|class=HUNTER,SHAMAN|note=Fly to Orgrimmar and train before the boat to Powderfuse Port: the Undercity stop later in this guide has no Hunter or Shaman trainer.
train|Train at your class trainer|map=Mulgore|mapid=1412|x=44.6|y=76.6|class=HUNTER,SHAMAN
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=HUNTER,SHAMAN
fly|Gadgetzan|class=HUNTER,SHAMAN
goto|Boat to Powderfuse Port|map=Tanaris|mapid=1446|x=67.6|y=23.1|era=1|radius=30
accept|Yuka Screwspigot|qid=4324|npc=Yorba Screwspigot|map=Tanaris|mapid=1446|x=67|y=23.9|note=Yorba Screwspigot, by the dock: for Yuka Screwspigot at Flame Crest, later in this guide
goto|Kargath|map=Badlands|mapid=1418|x=3.4|y=48.1|era=1|radius=30|note=Leave Riverglades on foot to the north-west, north of Twilight's Shroud, into the Badlands.
accept|Dreadmaul Rock|qid=3821|npc=Thal'trak Proudtusk|map=Badlands|mapid=1418|x=3.5|y=48|note=Kargath is built into the cliffs on the Badlands' west edge.
accept|KILL ON SIGHT: Dark Iron Dwarves|qid=4081|npc=WANTED|map=Badlands|mapid=1418|x=3.7|y=47.8|why=Starts at an object: WANTED|note=For your Blackrock Depths run, next, on the way through Blackrock Mountain: the WANTED poster in Kargath wants the Anvilrage dwarves inside thinned out.
accept|Disharmony of Flame|qid=3906|npc=Thunderheart|map=Badlands|mapid=1418|x=3.2|y=48.2|note=Thunderheart stands in Kargath beside the Hierophant. His Disharmony of Flame is Overmaster Pyron (52, elite), at the Blackrock Depths portal inside Blackrock Mountain, on the way through the mountain: a fight for a group.
goto|Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39|era=1|radius=30|note=Take the pass out of Kargath's west side into the Searing Gorge and ride west to Velarok Windblade, on the rim of the Cauldron south of Thorium Point.
accept|The Flame's Casing|qid=3452|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39
complete|The Flame's Casing|qid=3452|map=Searing Gorge|mapid=1427|x=23.5|y=36.5|era=1|note=The Twilight's Hammer cultists camp in the hills west of Velarok Windblade. The Symbol of Ragnaros drops from their Dark Shamans (47-48), Fire Guards (48-49) and Geomancers (49-50): elites, but two to five levels under you now, so one at a time is fine. The Idolaters (49-51) at the altar further north drop it too, more rarely: leave them alone. Collect Symbol of Ragnaros from Twilight Dark Shaman
turnin|The Flame's Casing|qid=3452|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=38.8|y=39
accept|The Torch of Retribution|qid=3453|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=38.8|y=39
complete|The Torch of Retribution|qid=3453|map=Searing Gorge|mapid=1427|x=39.1|y=39|era=1|note=Listen to Velarok Windblade's story once more. Talk to Velarok Windblade
turnin|The Torch of Retribution|qid=3453|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39|note=The Torch of Retribution lies on the ground at Velarok Windblade's feet; Squire Maltrake stands beside him.
accept|The Torch of Retribution|qid=3454|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39.1|y=39
turnin|The Torch of Retribution|qid=3454|npc=Torch of Retribution|map=Searing Gorge|mapid=1427|x=39|y=39.2
accept|Squire Maltrake|qid=3462|npc=Velarok Windblade|map=Searing Gorge|mapid=1427|x=39|y=39.3
turnin|Squire Maltrake|qid=3462|npc=Squire Maltrake|map=Searing Gorge|mapid=1427|x=39.1|y=39.3
accept|Set Them Ablaze!|qid=3463|npc=Squire Maltrake|map=Searing Gorge|mapid=1427|x=39.1|y=39.3
complete|Set Them Ablaze!|qid=3463|map=Searing Gorge|mapid=1427|x=33.3|y=54.5|era=1|note=Use Torch of Retribution; Click Sentry Brazier
turnin|Set Them Ablaze!|qid=3463|npc=Squire Maltrake|map=Searing Gorge|mapid=1427|x=39.4|y=39|note=Back north to Squire Maltrake beside Velarok Windblade.
accept|Trinkets...|qid=3481|npc=Hoard of the Black Dragonflight|map=Searing Gorge|mapid=1427|x=39|y=38.7|why=Starts at an object: Hoard of the Black Dragonflight
turnin|Trinkets...|qid=3481|npc=Hoard of the Black Dragonflight|map=Searing Gorge|mapid=1427|x=39|y=38.7|note=The Hoard of the Black Dragonflight holds a Black Dragonflight Molt: keep it for Cyrus Therepentous in the Burning Steppes
goto|Bridge into Blackrock Mountain|map=Searing Gorge|mapid=1427|x=34.8|y=83|era=1|radius=30|note=Ride south across the gorge to the long bridge into Blackrock Mountain. Inside, follow the chain walkways down and leave through the southern exit; stay off the paths to the dungeon portals.
complete|Disharmony of Flame|qid=3906|map=Searing Gorge|mapid=1427|x=25.4|y=80.1|era=1|note=With your group: Overmaster Pyron (52, elite) guards the way to the Blackrock Depths portal, down the walkways inside the mountain. Kill Overmaster Pyron
goto|Blackrock Depths|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|era=1|radius=30|note=Blackrock Depths is a dungeon for a group of five from about level 48, the biggest in the mountain: its Anvilrage dwarves are this quest's, and you need not go further in than they are. Its portal is deep inside the mountain, down the chain walkways from the bridge. Inside: the Anvilrage Guardsmen, Wardens and Footmen. Then back out of the portal and on through the mountain's southern exit to the Burning Steppes.
complete|KILL ON SIGHT: Dark Iron Dwarves|qid=4081|map=Searing Gorge|mapid=1427|x=34.8|y=85.3|era=1|note=Anvilrage Guardsman; Anvilrage Warden; Anvilrage Footman: KILL ON SIGHT: Dark Iron Dwarves: the Anvilrage dwarves, inside
note|Get the flight path at Flame Crest|npc=Vahgruk|map=Burning Steppes|mapid=1428|x=65.6|y=24.2|note=The mountain lets you out beside Blackrock Stronghold, full of 55-57 orcs. Follow the road east along the northern cliffs to the Horde camp at Flame Crest.
accept|Tablet of the Seven|qid=4296|npc=Maxwort Uberglint|map=Burning Steppes|mapid=1428|x=65.2|y=24.1
accept|Broodling Essence|qid=4726|npc=Tinkee Steamboil|map=Burning Steppes|mapid=1428|x=65.2|y=24
turnin|Yuka Screwspigot|qid=4324|npc=Yuka Screwspigot|map=Burning Steppes|mapid=1428|x=65.9|y=22
turnin|Dreadmaul Rock|qid=3821|npc=Sha'ni Proudtusk|map=Burning Steppes|mapid=1428|x=79.9|y=45.4|note=Follow the cliffs south to Dreadmaul Rock, the Firegut ogres' hill. Sha'ni Proudtusk's remains lie at its foot.
accept|Krom'Grul|qid=3822|npc=Sha'ni Proudtusk|map=Burning Steppes|mapid=1428|x=79.9|y=45.4|note=Only from level 53: her next errand is Krom'Grul (54), who walks the caves of Dreadmaul Rock among ogres of 50-53.
complete|Krom'Grul|qid=3822|map=Burning Steppes|mapid=1428|x=79.7|y=47.4|era=1|note=Krom'Grul walks the caves and mine tunnels of Dreadmaul Rock; if he isn't home, clear the ogres around the entrances until he comes back. Collect Sha'ni's Nose-Ring from Krom'Grul: Below ground
accept|A Taste of Flame|qid=4022|npc=Cyrus Therepentous|map=Burning Steppes|mapid=1428|x=94.9|y=31.6|note=Ride north-east from Dreadmaul Rock to the small cave in the far east of the Burning Steppes. Open the Hoard of the Black Dragonflight from the Searing Gorge for its Black Dragonflight Molt, then tell Cyrus Therepentous you bring proof of your deeds: no drake to fight. Careful: Volchan (60, a rare fire elemental) roams the hills around Cyrus Therepentous's cave: if he is about, wait for him to pass. Below ground
complete|A Taste of Flame|qid=4022|map=Burning Steppes|mapid=1428|x=94.4|y=31.8|era=1|note=Collect Black Dragonflight Molt from Frenzied Black Drake: Black Dragonflight Molt, from the hoard; Talk to Cyrus Therepentous
turnin|A Taste of Flame|qid=4022|npc=Cyrus Therepentous|map=Burning Steppes|mapid=1428|x=95.2|y=31.6
note|Cyrus Therepentous' next errand is in Blackrock Depths: leave it.
complete|Broodling Essence|qid=4726|map=Burning Steppes|mapid=1428|x=81|y=28|era=1|note=Ride west to the dig site. The Tablet of the Seven stands in its middle among the Thaurissan dwarves. Copy it. Black Broodlings nest in the hills just east of Flame Crest. Use Tinkee Steamboil's Draco-Incarcinatrix 900 on a broodling when it is almost dead to capture its essence. Careful: a Black Dragonspawn and a Black Drake, elites of 50-53, wander the same hills, and Volchan (60, a rare fire elemental) roams them too: pull the broodlings away from them, or bring a group. Collect 8 Broodling Essence; Use Draco-Incarcinatrix 900
complete|Tablet of the Seven|qid=4296|map=Burning Steppes|mapid=1428|x=54.1|y=40.8|era=1|note=Collect Tablet Transcript from Tablet of the Seven
turnin|Tablet of the Seven|qid=4296|npc=Maxwort Uberglint|map=Burning Steppes|mapid=1428|x=65.2|y=24.1|note=Back north-east to Flame Crest.
turnin|Broodling Essence|qid=4726|npc=Tinkee Steamboil|map=Burning Steppes|mapid=1428|x=65.2|y=24
accept|Felnok Steelspring|qid=4808|npc=Tinkee Steamboil|map=Burning Steppes|mapid=1428|x=65.2|y=24
note|Keep Tinkee Steamboil's letter: Felnok Steelspring is in Everlook, Winterspring.
fly|Kargath
turnin|Krom'Grul|qid=3822|npc=Thal'trak Proudtusk|map=Badlands|mapid=1418|x=3.4|y=48.1
turnin|Disharmony of Flame|qid=3906|npc=Thunderheart|map=Badlands|mapid=1418|x=3.2|y=48.2
turnin|KILL ON SIGHT: Dark Iron Dwarves|qid=4081|npc=Warlord Goretooth|map=Badlands|mapid=1418|x=5.7|y=47.4|note=The Anvilrage dwarves of your Blackrock Depths run: Warlord Goretooth, in Kargath.
goto|Kargath flight master|map=Badlands|mapid=1418|x=4.1|y=44.9|era=1|radius=30
fly|Undercity
accept|A Call to Arms: The Plaguelands!|qid=5094|npc=Harbinger Balthazad|map=Undercity|mapid=1458|x=67|y=42.7|note=Harbinger Balthazad, the Trade Quarter, beside the bat master
turnin|Rin'ji's Secret|qid=2782|npc=Oran Snakewrithe|map=Undercity|mapid=1458|x=73.1|y=33.3|note=Oran Snakewrithe stands in the Magic Quarter.
turnin|Oran's Gratitude|qid=8273|npc=Oran Snakewrithe|map=Undercity|mapid=1458|x=73.1|y=33.3
turnin|Lines of Communication|qid=2995|npc=Oran Snakewrithe|map=Undercity|mapid=1458|x=73.1|y=33.3|note=Oran Snakewrithe stands in the Magic Quarter. Lines of Communication's work is not in this guide: burn the Highvale Report, Notes and Records in the elves' camps around Quel'Danil Lodge, in The Hinterlands & Blasted Lands (its Highvale step). Load that guide for the arrows.
accept|Seeping Corruption|qid=3568|npc=Chemist Cuely|map=Undercity|mapid=1458|x=48.9|y=70.9|note=Chemist Cuely, the Apothecarium: a Box of Empty Vials comes with the quest. Keep four bag slots free and open it for Empty Vials Labeled #1 to #4, filled in Azshara later
turnin|Return to Apothecary Zinge|qid=864|npc=Apothecary Zinge|map=Undercity|mapid=1458|x=49.8|y=68.7|note=Apothecary Zinge, near Cuely in the Apothecarium
train|Train at your class trainer|map=Undercity|mapid=1458|x=47.5|y=19.3|class=WARRIOR,PALADIN,ROGUE,PRIEST,MAGE,WARLOCK
goto|The Bulwark|map=Tirisfal Glades|mapid=1420|x=83.3|y=72.3|era=1|radius=30
note|Equip the Argent Dawn Commission: Scourgestones only drop while you wear it.|note=Leave the Undercity and ride east along the road through Tirisfal Glades to the The Bulwark, the Forsaken fort on the border.
turnin|A Call to Arms: The Plaguelands!|qid=5094|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9
accept|Scarlet Diversions|qid=5096|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9
note|Collect Flame in a Bottle from Box of Incendiaries: Flame in a Bottle, from the Box of Incendiaries next to Derrington: Scarlet Diversions, done on the way back|map=Tirisfal Glades|mapid=1420|x=83.1|y=69.1|era=1
turnin|Argent Dawn Commission|qid=5405|npc=Argent Officer Garush|map=Tirisfal Glades|mapid=1420|x=83.1|y=68.6
note|Click Scarlet Crusade Forward Camp|map=Western Plaguelands|mapid=1422|x=40.7|y=51.9|era=1|note=The Scarlets around the tents reach level 54, and the Invokers are casters.
complete|Scarlet Diversions|qid=5096|map=Western Plaguelands|mapid=1422|x=40.7|y=51.9|era=1|note=Use Flame in a Bottle; Use Scourge Banner; Destroy the command tent and plant the Scourge banner in the camp
accept|Better Late Than Never|qid=5021|npc=Janice Felstone|map=Western Plaguelands|mapid=1422|x=38.3|y=54.1|note=Back a few steps west to Felstone Farm, the first farm along the road; Janice Felstone waits in the house. Upstairs
turnin|Better Late Than Never|qid=5021|npc=Janice's Parcel|map=Western Plaguelands|mapid=1422|x=38.7|y=55.3|note=Janice's Parcel, beside the house; inside
accept|Better Late Than Never|qid=5023|npc=Janice's Parcel|map=Western Plaguelands|mapid=1422|x=38.7|y=55.3|why=Starts at an object: Janice's Parcel
note|Keep the parcel: Royal Overseer Bauhaus is in the Undercity. The next guide starts with Mulgris Deepriver by the Writhing Haunt, south-east of here.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_50_60_02_FELWOOD|title=Azshara & Felwood|bracket=50-60|faction=Horde|levels=53-54|zone=Felwood|confidence=external|source=polestar|next=HP_HORDE_50_60_03_WINTERSPRING
accept|The Wildlife Suffers Too|qid=4984|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.7|note=He camps by the Writhing Haunt, south-east of Dalson's Tears. Inside
complete|The Wildlife Suffers Too|qid=4984|map=Western Plaguelands|mapid=1422|x=51.1|y=64.3|era=1|note=The wolves roam the fields between Andorhal, Dalson's Tears and the Writhing Haunt. Finish them on the ride back east. Careful: the biggest are 54: pull them one at a time. Kill 8 Diseased Wolf
turnin|Mrs. Dalson's Diary|qid=5058|npc=Mrs. Dalson's Diary|map=Western Plaguelands|mapid=1422|x=47.7|y=50.7|note=The diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A Wandering Skeleton carries the outhouse key; Farmer Dalson comes out when you open the outhouse and carries the cabinet key.
note|Collect Dalson Outhouse Key from Wandering Skeleton|map=Western Plaguelands|mapid=1422|x=47.7|y=49.9|era=1
note|Collect Dalson Cabinet Key from Farmer Dalson|map=Western Plaguelands|mapid=1422|x=48.1|y=49.7|era=1
turnin|Locked Away|qid=5059|npc=Outhouse|map=Western Plaguelands|mapid=1422|x=48|y=49.6
turnin|Locked Away|qid=5060|npc=Locked Cabinet|map=Western Plaguelands|mapid=1422|x=47.3|y=49.7
turnin|The Wildlife Suffers Too|qid=4984|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.5|note=Inside
note|His next hunt, the Diseased Grizzlies (55-56), waits for the Plaguelands guide's sweep at about 55.
goto|Bulwark|map=Tirisfal Glades|mapid=1420|x=83.2|y=68.5|era=1|radius=30
accept|Scarlet Diversions|qid=5096|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9|note=You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.
note|Collect Flame in a Bottle from Box of Incendiaries: Flame in a Bottle, from the Box of Incendiaries next to Derrington|map=Tirisfal Glades|mapid=1420|x=83.1|y=69.1|era=1
note|Collect Flame in a Bottle from Box of Incendiaries: Flame in a Bottle, from the Box of Incendiaries|map=Tirisfal Glades|mapid=1420|x=83.1|y=69.1|era=1|note=Scarlet Diversions needs a Flame in a Bottle to torch the command tent: take one from the Box of Incendiaries next to High Executor Derrington.
note|Click Scarlet Crusade Forward Camp|map=Western Plaguelands|mapid=1422|x=40.7|y=51.9|era=1|note=The Scarlets around the tents reach level 54, and the Invokers are casters.
complete|Scarlet Diversions|qid=5096|map=Western Plaguelands|mapid=1422|x=40.7|y=51.9|era=1|note=Use Flame in a Bottle; Use Scourge Banner; Destroy the command tent and plant the Scourge banner in the camp
turnin|Invader's Scourgestones|qid=5407|npc=Argent Officer Garush|map=Tirisfal Glades|mapid=1420|x=83.1|y=68.6|note=Ride south-west past Felstone Farm and follow the road west back to the Bulwark.
turnin|Minion's Scourgestones|qid=5408|npc=Argent Officer Garush|map=Tirisfal Glades|mapid=1420|x=83.1|y=68.6
turnin|Scarlet Diversions|qid=5096|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9
accept|All Along the Watchtowers|qid=5098|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9
accept|The Scourge Cauldrons|qid=5228|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9
turnin|The Scourge Cauldrons|qid=5228|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8
accept|Target: Felstone Field|qid=5229|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8
note|Derrington's watchtowers and Vandis' cauldron are done on a later visit: keep them.
goto|Brill|map=Tirisfal Glades|mapid=1420|x=61.8|y=59.2|era=1|radius=30
train|Train at your class trainer|map=Tirisfal Glades|mapid=1420|x=60.1|y=52.6|note=Shari Stilwell in Tirisfal Glades; Orgrimmar has no paladin trainer|class=PALADIN
goto|Zeppelin to Orgrimmar|map=Tirisfal Glades|mapid=1420|x=60.7|y=58.9|era=1|radius=30
goto|The middle of Orgrimmar|map=Orgrimmar|mapid=1454|x=51.5|y=45.6|era=1|radius=30
turnin|Bone-Bladed Weapons|qid=4300|npc=Jes'rimon|map=Orgrimmar|mapid=1454|x=55.5|y=34.1|note=Jes'rimon takes the ravasaur claws from Un'Goro; he is in The Drag, upstairs in one of its tallest buildings. Jes'rimon, upstairs in The Drag
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|note=Azshara is a short flight from Orgrimmar: its quests are 51-55, at your level now.
fly|Valormok
accept|Stealing Knowledge|qid=3517|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
accept|Betrayed|qid=3505|npc=Ag'tor Bloodfist|map=Azshara|mapid=1447|x=22.3|y=51.5
accept|Long Walks on the Beach|qid=91568|npc=Izvi Gildfizz|map=Azshara|mapid=1447|x=22.4|y=51.9
accept|Blue Gold|qid=91569|npc=Izvi Gildfizz|map=Azshara|mapid=1447|x=22.4|y=51.9|note=Izvi Gildfizz: Blue Gold, a wand from the blood elves' arcanists
complete|Stealing Knowledge|qid=3517|map=Azshara|mapid=1447|x=34.8|y=51.4|era=1|note=Ride east to the ruins on the coast. The four tablets lie among the ruins, guarded by Spitelash naga (52-55): pull them one at a time. Collect Tablet of Markri; Collect Tablet of Beth'Amara; Collect Tablet of Sael'hai; Collect Tablet of Jin'yael
complete|Seeping Corruption|qid=3568|map=Azshara|mapid=1447|x=48|y=60.6|era=1|note=Open Cuely's Box of Empty Vials in your bags for the four labelled vials. The tide pools cannot be clicked: stand in each pool and use its own vial from your bags, from Southridge Beach north up the coast; Spitelash naga patrol between them. No vials? Abandon the quest and take it again from Chemist Cuely in the Undercity. Use Empty Vial Labeled #1; Collect Filled Vial Labeled #1 from the First Tide Pool: Filled Vial Labeled #1: the tide pool on Southridge Beach; Use Empty Vial Labeled #2; Collect Filled Vial Labeled #2 from the Second Tide Pool: #2, north along the shore; Use Empty Vial Labeled #3; Collect Filled Vial Labeled #3 from the Third Tide Pool; Use Empty Vial Labeled #4; Collect Filled Vial Labeled #4 from the Fourth Tide Pool
complete|Long Walks on the Beach|qid=91568|map=Azshara|mapid=1447|x=53.7|y=41.4|era=1|note=The Makrinni Burrowers (50-51) and the buried caches on these sands also give fragments. Use Treasure Trowel 3000; Collect 10 Highborne Treasure Fragment from Loose Sand
accept|The Legashi Threat|qid=86746|npc=Ekkal|map=Azshara|mapid=1447|x=41.9|y=38.9|note=On north-east across the middle of Azshara: Ekkal camps by the road. Ekkal: The Legashi Threat, the satyrs north of the blood elves' camp
accept|Kim'jael Indeed!|qid=3601|npc=Kim'jael|map=Azshara|mapid=1447|x=53.4|y=21.8|note=Ride north-east to the goblin's camp on the cliffs above the Bay of Storms, just north of the blood elves.
complete|Betrayed|qid=3505|map=Azshara|mapid=1447|x=55.9|y=26.2|era=1|note=The blood elves camp on the cliffs in the north-east, by the Bay of Storms. Kim'jael's four pieces of equipment lie in the crates around the camp; the Blood Elf Arcanists carry Izvi Gildfizz's wand. Careful: a Blackmaw Thrall, a level 55-57 elite, stands at the west edge of the camp: work the blood elves from its east side. Kill 6 Blood Elf Reclaimer; Kill 6 Blood Elf Surveyor
complete|Kim'jael Indeed!|qid=3601|map=Azshara|mapid=1447|x=56.2|y=29.7|era=1|note=Collect Kim'Jael's Compass from Kim'jael's Equipment; Collect Kim'Jael's Scope from Kim'jael's Equipment; Collect Kim'Jael's Wizzlegoober from Kim'jael's Equipment; Collect Kim'Jael's Stuffed Chicken from Kim'jael's Equipment
complete|Blue Gold|qid=91569|map=Azshara|mapid=1447|x=64.8|y=27.8|era=1|note=Collect Mana-Siphoning Wand from Blood Elf Arcanist: Mana-Siphoning Wand, from the Blood Elf Arcanists
complete|Betrayed|qid=3505|map=Azshara|mapid=1447|x=59.5|y=31.5|era=1|note=Rimtori's camp is at the east end of the base camp. On Forever the Sin'dorei Tome beside the Kaldorei Tome of Summoning then asks for the seals of the camp's three officers. Blood Elf Reclaimer; Blood Elf Surveyor
turnin|Betrayed|qid=3505|npc=Kaldorei Tome of Summoning|map=Azshara|mapid=1447|x=59.5|y=31.3|era=1
accept|Seals of the Sin'dorei|qid=91497|npc=Sin'dorei Tome of Summoning|map=Azshara|mapid=1447|x=59.4|y=31.4|note=Sin'dorei Tome of Summoning: Seals of the Sin'dorei
complete|Seals of the Sin'dorei|qid=91497|map=Azshara|mapid=1447|x=65.2|y=27.9|era=1|note=Each of the camp's three officers (53) carries a seal: Lieutenant Suncrest in the middle of the camp, Ranger Lydrea at its eastern end, and Magister Hawkhelm, who walks its western half: take him on the east side of his walk, where the arrow points. Careful: the Blackmaw Thrall, a level 55-57 elite, stands at the camp's western edge, close to the far end of Hawkhelm's walk: wait for Hawkhelm to come back east. Collect Seal of the Warden from Lieutenant Suncrest: Seal of the Warden, from Lieutenant Suncrest; Collect Seal of the Warrior from Magister Hawkhelm: Seal of the Warrior, from Magister Hawkhelm; Collect Seal of the Ranger from Ranger Lydrea: Seal of the Ranger, from Ranger Lydrea
turnin|Seals of the Sin'dorei|qid=91497|npc=Sin'dorei Tome of Summoning|map=Azshara|mapid=1447|x=59.4|y=31.4|note=An Explosive Gambit gives the Seals of the Sin'dorei. Rimtori does not come from the Tome: the Seals of the Sin'dorei, used beside one of the camp's tall crystals, blow it up and draw her. Which crystal is linked to her is random: each of the other two summons a hostile infernal instead. She is level 55.
accept|An Explosive Gambit|qid=91500|npc=Sin'dorei Tome of Summoning|map=Azshara|mapid=1447|x=59.4|y=31.4|note=An Explosive Gambit
complete|An Explosive Gambit|qid=91500|note=Use Seals of the Sin'dorei; Collect Head of Magus Rimtori from Magus Rimtori: Use the Seals of the Sin'dorei from your bags beside a crystal: Magus Rimtori (55) comes to the explosion and drops her head|map=Azshara|mapid=1447|x=59.5|y=31.4|era=1
accept|Sin'dorei Tome of Summoning|qid=91538|npc=Sin'dorei Tome of Summoning|map=Azshara|mapid=1447|x=59.4|y=31.4|note=Sin'dorei Tome of Summoning: for Jediga in Valormok
complete|The Legashi Threat|qid=86746|map=Azshara|mapid=1447|x=57.7|y=21.6|era=1|note=The Legashi satyrs (51-52) hold the hills north of the blood elves' camp: Ekkal wants five of each kind. Careful: Prince Halanox (55, elite) stands among the satyrs at the north-east end of their hills, around 67,19: take the satyrs nearer the camp and leave him be. Kill 5 Legashi Satyr; Kill 5 Legashi Rogue; Kill 5 Legashi Hellcaller
turnin|Kim'jael Indeed!|qid=3601|npc=Kim'jael|map=Azshara|mapid=1447|x=53.4|y=21.8|note=Back north-west to Kim'jael.
accept|Kim'jael's "Missing" Equipment|qid=5534|npc=Kim'jael|map=Azshara|mapid=1447|x=53.4|y=21.8
complete|Kim'jael's "Missing" Equipment|qid=5534|map=Azshara|mapid=1447|x=47.5|y=44.5|era=1|note=Ride south to the northern edge of the Ruins of Eldarath. The Spitelash Sirens and Myrmidons (50-52) there carry Kim'jael's rune; it doesn't drop often, so work your way along the edge until it does. Collect Some Rune from Spitelash Siren
turnin|Kim'jael's "Missing" Equipment|qid=5534|npc=Kim'jael|map=Azshara|mapid=1447|x=53.4|y=21.8|note=Back north to Kim'jael with the rune, then south-west along the road.
turnin|The Legashi Threat|qid=86746|npc=Ekkal|map=Azshara|mapid=1447|x=41.9|y=38.9|note=South-west along the road: Ekkal takes the satyrs.
turnin|An Explosive Gambit|qid=91500|npc=Ag'tor Bloodfist|map=Azshara|mapid=1447|x=22.3|y=51.5|note=Ride back west to Valormok.
accept|Revenge Exacted|qid=91531|npc=Ag'tor Bloodfist|map=Azshara|mapid=1447|x=22.3|y=51.5|note=Ag'tor Bloodfist: Revenge Exacted, for Belgrom Rockmaul in Orgrimmar
turnin|Stealing Knowledge|qid=3517|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
turnin|Sin'dorei Tome of Summoning|qid=91538|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
accept|Sin'dorei Tome of Summoning|qid=91547|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5|note=Jediga: the tome goes to Zevrost in Orgrimmar
turnin|Long Walks on the Beach|qid=91568|npc=Izvi Gildfizz|map=Azshara|mapid=1447|x=22.4|y=51.9
turnin|Blue Gold|qid=91569|npc=Izvi Gildfizz|map=Azshara|mapid=1447|x=22.4|y=51.9
accept|Delivery to Jes'rimon|qid=3541|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
accept|Delivery to Andron Gant|qid=3542|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
accept|Delivery to Archmage Xylem|qid=3561|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
accept|Delivery to Magatha Grimtotem|qid=3518|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
note|Keep the deliveries: Jes'rimon, Belgrom Rockmaul and Zevrost are in Orgrimmar next, Magatha in Thunder Bluff and Andron Gant in the Undercity on the next guides.
goto|Sanath Lim-yo|map=Azshara|mapid=1447|x=28.1|y=50.1|era=1|radius=30|note=Ride east from Valormok to Sanath's camp at the foot of the cliff and get off your mount: he teleports you up to Archmage Xylem's tower.
turnin|Delivery to Archmage Xylem|qid=3561|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3|note=The apprentice at the top of the tower sends you back down. Upstairs
accept|Xylem's Payment to Jediga|qid=3565|npc=Archmage Xylem|map=Azshara|mapid=1447|x=29.3|y=40.3
turnin|Xylem's Payment to Jediga|qid=3565|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
goto|Valormok flight master|map=Azshara|mapid=1447|x=22|y=49.7|era=1|radius=30
fly|Orgrimmar
turnin|Revenge Exacted|qid=91531|npc=Belgrom Rockmaul|map=Orgrimmar|mapid=1454|x=75.1|y=34.1|note=Belgrom Rockmaul is in the Valley of Honor, Zevrost in the Cleft of Shadow, and Jes'rimon in The Drag, upstairs in one of its tallest buildings.
turnin|Sin'dorei Tome of Summoning|qid=91547|npc=Zevrost|map=Orgrimmar|mapid=1454|x=48.4|y=45.6|note=Zevrost, the Cleft of Shadow
turnin|Delivery to Jes'rimon|qid=3541|npc=Jes'rimon|map=Orgrimmar|mapid=1454|x=55.5|y=34.1|note=Jes'rimon, upstairs in The Drag
accept|Jes'rimon's Payment to Jediga|qid=3563|npc=Jes'rimon|map=Orgrimmar|mapid=1454|x=55.5|y=34.1|note=Jes'rimon: his payment goes back to Jediga, on the flight out
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=48.4|y=45.6|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|note=Sheal Runetotem in Mulgore; Orgrimmar has no druid trainer|class=DRUID
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|note=Felwood is next: fly by way of Valormok, where Jediga takes Jes'rimon's payment, then on to Splintertree Post.
fly|Valormok
turnin|Jes'rimon's Payment to Jediga|qid=3563|npc=Jediga|map=Azshara|mapid=1447|x=22.4|y=51.5
goto|Valormok flight master|map=Azshara|mapid=1447|x=22|y=49.7|era=1|radius=30
fly|Splintertree Post
goto|Emerald Sanctuary|map=Felwood|mapid=1448|x=50.9|y=81.6|era=1|radius=30
accept|Verifying the Corruption|qid=5156|npc=Taronn Redfeather|map=Felwood|mapid=1448|x=50.9|y=81.6|note=The druids' camp is just past the border.
accept|A Sampling of Putrescence|qid=86577|npc=Kelek Skykeeper|map=Felwood|mapid=1448|x=51.1|y=81.8|note=Kelek Skykeeper, beside Taronn Redfeather: A Sampling of Putrescence, the organs of Felwood's bears and wolves
accept|Forces of Jaedenar|qid=5155|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
accept|Timbermaw Ally|qid=8460|npc=Grazle|map=Felwood|mapid=1448|x=50.9|y=84.8|note=Grazle, at the south edge of the camp
accept|Cleansing Felwood|qid=4102|npc=Maybess Riverbreeze|map=Felwood|mapid=1448|x=46.7|y=83.2|note=Maybess Riverbreeze, on the west side of the camp
complete|Timbermaw Ally|qid=8460|map=Felwood|mapid=1448|x=46.3|y=89.2|era=1|note=The Deadwood furbolg village lies just south of the Sanctuary. Every Deadwood kill also raises your Timbermaw Hold reputation; keep the headdress feathers. Kill 6 Deadwood Warrior; Kill 6 Deadwood Gardener; Kill 6 Deadwood Pathfinder
complete|Forces of Jaedenar|qid=5155|map=Felwood|mapid=1448|x=38.7|y=61.9|era=1|note=Follow the road north-west. The south of Jaedenar, around its corrupted moonwell, is held by Shadow Council cultists, adepts, guardsmen and their hounds. Careful: the Spirit of Trey Lightforge (53, elite) haunts the west end of Jaedenar, around 35,60: pull the cultists and hounds away from him. Kill 4 Jaedenar Hound; Kill 4 Jaedenar Guardian; Kill 6 Jaedenar Adept; Kill 6 Jaedenar Cultist
turnin|Forces of Jaedenar|qid=5155|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
accept|Collection of the Corrupt Water|qid=5157|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
turnin|Timbermaw Ally|qid=8460|npc=Grazle|map=Felwood|mapid=1448|x=50.9|y=84.8
accept|Speak to Nafien|qid=8462|npc=Grazle|map=Felwood|mapid=1448|x=50.9|y=84.8
turnin|Feathers for Grazle|qid=8466|npc=Grazle|map=Felwood|mapid=1448|x=50.9|y=84.8
complete|Collection of the Corrupt Water|qid=5157|map=Felwood|mapid=1448|x=35.2|y=59.8|era=1|note=Back north to Jaedenar. Fill Greta's canteen at the corrupted moonwell in the middle of the southern camp. Use Empty Canteen; Collect Corrupt Moonwell Water from Corrupt Jaedenar Moonwell
note|Get the flight path at Bloodvenom Post|npc=Brakkar|map=Felwood|mapid=1448|x=34.4|y=53.9|note=The Horde camp just north of Jaedenar.
accept|A Husband's Last Battle|qid=6162|npc=Dreka'Sur|map=Felwood|mapid=1448|x=34.7|y=52.7
accept|Wild Guardians|qid=4521|npc=Trull Failbane|map=Felwood|mapid=1448|x=34.7|y=52.8|note=Trull Failbane: the owlbeasts are in Winterspring
accept|Well of Corruption|qid=4505|npc=Winna Hazzard|map=Felwood|mapid=1448|x=34.2|y=52.3
goto|Southern crater|map=Felwood|mapid=1448|x=41.6|y=43|era=1|radius=30|note=East of Bloodvenom Post, the cratered vale where the Entropic Beasts and Horrors roam. Kill two of each, then walk to each of the three fel-water craters.
goto|Western crater|map=Felwood|mapid=1448|x=40.4|y=41.2|era=1|radius=30
goto|Northern crater|map=Felwood|mapid=1448|x=42.2|y=40.3|era=1|radius=30
complete|Verifying the Corruption|qid=5156|note=Entropic Beast; Entropic Horror; Explore the craters in Shatter Scar Vale; Kill 2 Entropic Beast; Kill 2 Entropic Horror|map=Felwood|mapid=1448|x=41.7|y=40.1|era=1
accept|Stag Lord's Bauble|qid=86612|npc=Statue of Malorne|map=Felwood|mapid=1448|x=42|y=47.3|era=1|why=Starts at an object: Statue of Malorne|note=The Statue of Malorne stands just south of the vale, by the road north: its bauble starts a quest for Winna Hazzard at Bloodvenom Post.
complete|The Strength of Corruption|qid=4120|map=Felwood|mapid=1448|x=53.5|y=28.1|era=1|note=Follow the road north-east to Irontree Woods: Angerclaw Grizzlies and Felpaw Ravagers roam the woods for Talo, and their organs are Kelek Skykeeper's. Maybess Riverbreeze's Blood Amber comes from the Warpwood elementals inside Irontree Cavern, next. Kill 12 Angerclaw Grizzly; Kill 12 Felpaw Ravager
complete|A Sampling of Putrescence|qid=86577|map=Felwood|mapid=1448|x=53.5|y=28.1|era=1|note=Collect 8 Putrescent Bear Organs from Angerclaw Grizzly: Putrescent Bear Organs, from the Angerclaw bears; Collect 10 Putrescent Wolf Organs from Felpaw Ravager: Putrescent Wolf Organs, from the Felpaw wolves
complete|Cleansing Felwood|qid=4102|map=Felwood|mapid=1448|x=57.2|y=21.9|era=1|note=Collect 15 Blood Amber from Warpwood Moss Flayer: Below ground: from the Warpwood elementals inside Irontree Cavern
accept|Runecloth|qid=6031|npc=Meilosh|map=Felwood|mapid=1448|x=65.7|y=2.8|era=1|note=Only from Friendly with the Timbermaw: Meilosh, in the tunnel near its Felwood mouth, gives Runecloth then (the Timbermaw Hold reputation guide gets you there). Meilosh: keep 30 Runecloth for him; below ground
turnin|Speak to Nafien|qid=8462|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1|note=The road ends at Nafien, outside the Timbermaw Hold tunnel in the far north-east.
accept|Deadwood of the North|qid=8461|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1
complete|Deadwood of the North|qid=8461|map=Felwood|mapid=1448|x=63.7|y=6|era=1|note=Careful: Den Watchers are level 53-54 and the Deadwood Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%. If one drops a Deadwood Ritual Totem (about one kill in thirty), right-click it; don't stay to farm one. Kernda in Timbermaw Hold takes it only from Neutral with the Timbermaw (the Timbermaw Hold reputation guide gets you there): now if they already are, or on the last guide's pass of the cave. Kill 6 Deadwood Den Watcher; Kill 6 Deadwood Avenger; Kill 6 Deadwood Shaman
accept|Deadwood Ritual Totem|qid=8470
turnin|Deadwood of the North|qid=8461|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1
accept|Speak to Salfa|qid=8465|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1
turnin|Feathers for Nafien|qid=8467|npc=Nafien|map=Felwood|mapid=1448|x=64.7|y=8.1
note|Keep Speak to Salfa for Winterspring.
turnin|Deadwood Ritual Totem|qid=8470|npc=Kernda|map=Felwood|mapid=1448|x=65.4|y=2.8|note=Step into the cave: Kernda stands just inside. She speaks to you only from Neutral with the Timbermaw. Kernda walks around here: look inside the circle on the map
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_50_60_03_WINTERSPRING|title=Winterspring & Felwood|bracket=50-60|faction=Horde|levels=53-54|zone=Winterspring|confidence=external|source=polestar|next=HP_HORDE_50_60_04_AZSHARA
goto|Into Winterspring|map=Winterspring|mapid=1452|x=28|y=34.6|era=1|radius=30
turnin|Speak to Salfa|qid=8465|npc=Salfa|map=Winterspring|mapid=1452|x=27.7|y=34.5|note=Salfa stands right at the Winterspring exit of Timbermaw Hold's tunnel, where you come out.
turnin|It's a Secret to Everybody|qid=3908|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Ride south from the tunnel: Donova Snowden camps among the steaming pools of Frostfire Hot Springs, in the west of the valley. Linken's Training Sword
accept|The Videre Elixir|qid=3909|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Threat of the Winterfall|qid=5082|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
turnin|The New Springs|qid=980|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=The New Springs, from Krakle in Un'Goro
note|The Videre Elixir comes from Gregan Brewspewer in Feralas, later in this guide. Donova Snowden's next errand, Strange Sources, is at the mouth of Darkwhisper Gorge among level 59-60 elites: it waits for the last guide's Winterspring loop.
goto|Everlook|map=Winterspring|mapid=1452|x=60.7|y=38.2|era=1|radius=30|note=Ride east along the road past Lake Kel'Theril to Everlook first: its yeti and chimaera errands bring you about a quarter of a level, which the Frostfire furbolg camps want; Donova Snowden's camps come on the ride back west.
note|Get the flight path at Everlook|npc=Yugrek|map=Winterspring|mapid=1452|x=60.4|y=36.3|note=Everlook is the goblin town on the east side of the valley, past the owlbeast hills.
note|Gregor's quests lead to other zones: keep them.
accept|Are We There, Yeti?|qid=3783|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7
accept|The Everlook Report|qid=6029|npc=Gregor Greystone|map=Winterspring|mapid=1452|x=61.3|y=38.9|note=Gregor Greystone, inside
accept|Duke Nicholas Zverenhoff|qid=6030|npc=Gregor Greystone|map=Winterspring|mapid=1452|x=61.3|y=38.9
turnin|Felnok Steelspring|qid=4808|npc=Felnok Steelspring|map=Winterspring|mapid=1452|x=61.6|y=38.6
accept|Chillwind Horns|qid=4809|npc=Felnok Steelspring|map=Winterspring|mapid=1452|x=61.6|y=38.6
complete|Are We There, Yeti?|qid=3783|map=Winterspring|mapid=1452|x=64|y=39.8|era=1|note=The yeti hills start just south-east of Everlook. Every yeti drops fur. Careful: the Ice Thistle Yetis are 55-56: take the 55s one at a time, and leave the Matriarchs and Patriarchs (56-58), whose horns come on a later visit. Collect 10 Thick Yeti Fur from Ice Thistle Yeti
complete|Chillwind Horns|qid=4809|map=Winterspring|mapid=1452|x=61.2|y=41.7|era=1|note=The chimaeras roam the snowfields south and west of Everlook. Careful: Chillwind Chimaeras are 55-57: take only the 55s, and the Fledgling Chillwinds (53-55) by Lake Kel'Theril, which carry the horns too. Stay clear of Mazthoril's cave: its blue dragonkin are elite. Collect 8 Uncracked Chillwind Horn from Chillwind Chimaera
turnin|Are We There, Yeti?|qid=3783|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7
accept|Are We There, Yeti?|qid=977|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7|note=Umi: keep it, the Pristine Yeti Horns come on the Eastern Plaguelands guide's Everlook stop at about 56
turnin|Chillwind Horns|qid=4809|npc=Felnok Steelspring|map=Winterspring|mapid=1452|x=61.6|y=38.6
note|The Matriarchs and Patriarchs that carry Umi's horns are 56-58: leave them for that later stop.
complete|Wild Guardians|qid=4521|map=Winterspring|mapid=1452|x=59.7|y=36.8|era=1|note=Ride back west: Raging Owlbeasts roam the hills north of Lake Kel'Theril, by the road between Everlook and Frostfire Hot Springs. Careful: the biggest are level 56: pull them one at a time. Kill 15 Raging Owlbeast
complete|Threat of the Winterfall|qid=5082|map=Winterspring|mapid=1452|x=42.5|y=43|era=1|note=Pathfinders, Den Watchers and Totemics share the furbolg camps around the hot springs; Ragged Owlbeasts roam the slopes between them. Kill Totemics first. Save every Runecloth you loot for Meilosh. Careful: the Den Watchers are 55-56: pull the 55s, one at a time, and keep clear of the camps' totems. Kill 8 Winterfall Pathfinder; Kill 8 Winterfall Totemic; Kill 8 Winterfall Den Watcher
complete|Wild Guardians|qid=4521|map=Winterspring|mapid=1452|x=44.5|y=42.8|era=1|note=Kill 15 Ragged Owlbeast
note|Collect Empty Firewater Flask from Winterfall Pathfinder: Empty Firewater Flask: about one Winterfall furbolg in ten carries one; keep killing them until it drops|map=Winterspring|mapid=1452|x=42.5|y=43|era=1
accept|Winterfall Firewater|qid=5083
accept|Winterfall Ritual Totem|qid=8471
turnin|Threat of the Winterfall|qid=5082|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
turnin|Winterfall Firewater|qid=5083|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Falling to Corruption|qid=5084|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
note|Falling to Corruption is turned in at the Deadwood Cauldron in Felwood, on a later trip.
goto|Everlook flight master|map=Winterspring|mapid=1452|x=60.5|y=36.3|era=1|radius=30|note=Felwood's southern hand-ins are next: ride back east to Everlook's flight master, fly to Splintertree Post (by way of Valormok) and ride north into Felwood, so the forest is ridden once, south to north.
fly|Splintertree Post
complete|A Husband's Last Battle|qid=6162|map=Felwood|mapid=1448|x=48.2|y=94.3|era=1|note=Ride north-west along the road into Felwood. Ror stands at the far south end of Deadwood Village, just inside the border. Collect Overlord Ror's Claw from Overlord Ror
turnin|Verifying the Corruption|qid=5156|npc=Taronn Redfeather|map=Felwood|mapid=1448|x=50.9|y=81.6|note=North to the druids' camp.
turnin|Collection of the Corrupt Water|qid=5157|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
turnin|Cleansing Felwood|qid=4102|npc=Maybess Riverbreeze|map=Felwood|mapid=1448|x=46.7|y=83.2|note=Maybess Riverbreeze, on the west side of the Sanctuary
turnin|A Sampling of Putrescence|qid=86577|npc=Kelek Skykeeper|map=Felwood|mapid=1448|x=51.1|y=81.8
accept|Seeking Spiritual Aid|qid=5158|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2|note=North to the druids' camp.
note|Keep Seeking Spiritual Aid: Islen Waterseer is by Ratchet, on the next guide.
complete|Well of Corruption|qid=4505|map=Felwood|mapid=1448|x=32.3|y=66.6|era=1|note=Ride north-west past Jaedenar to the corrupted moonwell of the Jadefire satyrs and fill Winna Hazzard's flasket there. Use Hardened Flasket; Collect Filled Flasket from Moonwell
turnin|A Husband's Last Battle|qid=6162|npc=Dreka'Sur|map=Felwood|mapid=1448|x=34.7|y=52.7|note=North up the road to Bloodvenom Post.
turnin|Well of Corruption|qid=4505|npc=Winna Hazzard|map=Felwood|mapid=1448|x=34.2|y=52.3
turnin|Stag Lord's Bauble|qid=86612|npc=Winna Hazzard|map=Felwood|mapid=1448|x=34.2|y=52.3|note=Winna Hazzard: the Stag Lord's Bauble
accept|Corrupted Sabers|qid=4506|npc=Winna Hazzard|map=Felwood|mapid=1448|x=34.2|y=52.3
turnin|Wild Guardians|qid=4521|npc=Trull Failbane|map=Felwood|mapid=1448|x=34.7|y=52.8
accept|Wild Guardians|qid=4741|npc=Trull Failbane|map=Felwood|mapid=1448|x=34.7|y=52.8
note|Trull Failbane's Moontouched Owlbeasts are 57-58, in Winterspring: keep it for the Eastern Plaguelands guide's Winterspring stop.
complete|Corrupted Sabers|qid=4506|map=Felwood|mapid=1448|x=32.3|y=66.6|era=1|note=Take the kitten back to the Jadefire moonwell and release it there with Winna's Kitten Carrier; once it has turned into a Corrupted Saber, bring it back to Winna Hazzard and click on it to hand it over. Use Winna's Kitten Carrier: Winna's Kitten Carrier, at the Jadefire moonwell; Return the corrupted cat to Winna Hazzard: Bring the Corrupted Saber to Winna Hazzard at Bloodvenom Post and click on it to hand it over.
turnin|Corrupted Sabers|qid=4506|npc=Winna Hazzard|map=Felwood|mapid=1448|x=34.2|y=52.3
goto|Bloodvenom Post flight master|map=Felwood|mapid=1448|x=34.4|y=53.9|era=1|radius=30
fly|Camp Mojache
turnin|The Strength of Corruption|qid=4120|npc=Talo Thornhoof|map=Feralas|mapid=1444|x=76.1|y=43.7
note|Collect Evoroot|map=Feralas|mapid=1444|x=44.5|y=10.2|era=1|note=The Evoroot grows inside a ruined building north of Gregan Brewspewer's camp, east of the harpies' Ruins of Ravenwind: climb in through the broken part of its wall. Or the front door: Miblon Snarltooth guards it, and the Bait Gregan sells draws him off when you use it beside him. Half the players in our recordings went in that way, half through the wall.
turnin|The Videre Elixir|qid=4041|npc=Gregan Brewspewer|map=Feralas|mapid=1444|x=45.1|y=25.5|note=Back south to Gregan Brewspewer. Keep the elixir and don't drink it yet: it kills you, and that is how you meet Gaeriyan by Gadgetzan later.
complete|The Videre Elixir|qid=3909|map=Feralas|mapid=1444|x=45.1|y=25.5|note=Collect Videre Elixir from Gregan Brewspewer: Videre Elixir, Gregan Brewspewer's reward
goto|Shadowprey Village|map=Desolace|mapid=1443|x=21.6|y=74|era=1|radius=30
goto|Shadowprey Village flight master|map=Desolace|mapid=1443|x=21.6|y=74|era=1|radius=30
fly|Thunder Bluff
accept|The New Frontier|qid=1000|npc=Bluff Runner Windstrider|map=Thunder Bluff|mapid=1456|x=46|y=56.4|note=Bluff Runner Windstrider and Rumstag Proudstrider stand on the central rise, not on Hunter Rise. Each of Rumstag's donations takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest.
turnin|A Donation of Wool|qid=7820|npc=Rumstag Proudstrider|map=Thunder Bluff|mapid=1456|x=43.2|y=43.2
turnin|A Donation of Silk|qid=7821|npc=Rumstag Proudstrider|map=Thunder Bluff|mapid=1456|x=43.2|y=43.2
turnin|A Donation of Mageweave|qid=7822|npc=Rumstag Proudstrider|map=Thunder Bluff|mapid=1456|x=43.2|y=43.2
turnin|Un'Goro Soil|qid=3761|npc=Ghede|map=Thunder Bluff|mapid=1456|x=77.1|y=22.4|note=Ghede stands on Elder Rise.
accept|Morrowgrain Research|qid=3782|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.5|y=28.2
turnin|The New Frontier|qid=1000|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.5|y=28.2
accept|Rabine Saturna|qid=1123|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.5|y=28.2
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|note=Turak Runetotem on Elder Rise; Alodan the Hopeful|class=PALADIN,DRUID
note|Rabine Saturna waits in Moonglade: keep it for later.
turnin|Morrowgrain Research|qid=3782|npc=Bashana Runetotem|map=Thunder Bluff|mapid=1456|x=71.1|y=33.8|note=Bashana Runetotem takes the Seed Voucher for packets of Tharlendris Seeds. Morrowgrain Research gives the Evergreen Pouch, which grows a random herb, sometimes Morrowgrain, from a seed packet and two Un'Goro Soil once every ten minutes. She wants ten, so the quest is optional: worth it with spare Un'Goro Soil, growing it over the next guides.
accept|Morrowgrain Research|qid=3786|npc=Bashana Runetotem|map=Thunder Bluff|mapid=1456|x=71.1|y=33.8
complete|Morrowgrain Research|qid=3786|note=Use Evergreen Pouch; Morrowgrain
turnin|Morrowgrain Research|qid=3786|npc=Bashana Runetotem|map=Thunder Bluff|mapid=1456|x=71.1|y=33.8
turnin|Morrowgrain to Thunder Bluff|qid=3804|npc=Bashana Runetotem|map=Thunder Bluff|mapid=1456|x=71.1|y=33.8
turnin|Delivery to Magatha Grimtotem|qid=3518|npc=Magatha Grimtotem|map=Thunder Bluff|mapid=1456|x=70.2|y=31.1|note=Magatha Grimtotem stands on Elder Rise. Delivery to Magatha Grimtotem, from Jediga in Azshara
note|Magatha Grimtotem's payment goes back to Jediga in Azshara, which the route doesn't pass again: leave it.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_50_60_04_AZSHARA|title=The Barrens & Western Plaguelands|bracket=50-60|faction=Horde|levels=54-55|zone=The Barrens|confidence=external|source=polestar|next=HP_HORDE_50_60_05_EASTERN_PLAGUELANDS
fly|Ratchet
turnin|Marvon's Workshop|qid=4147|npc=Liv Rizzlefix|map=The Barrens|mapid=1413|x=62.4|y=38.7|note=Liv's workshop is at the north end of Ratchet's docks; Marvon's Chest stands inside it. Inside
complete|The Stone Circle|qid=3444|map=The Barrens|mapid=1413|x=62.5|y=38.5|era=1|note=Collect Stone Circle from Marvon's Chest: Stone Circle: Marvon's Chest
turnin|Seeking Spiritual Aid|qid=5158|npc=Islen Waterseer|map=The Barrens|mapid=1413|x=65.8|y=43.8|note=Islen Waterseer camps on the shore just south of Ratchet, at the water's edge.
accept|Cleansed Water Returns to Felwood|qid=5159|npc=Islen Waterseer|map=The Barrens|mapid=1413|x=65.8|y=43.8
note|Cleansed Water goes to the Emerald Sanctuary in Felwood: keep it for later.
goto|Ratchet flight master|map=The Barrens|mapid=1413|x=63.1|y=37.1|era=1|radius=30
fly|Orgrimmar
turnin|Bone-Bladed Weapons|qid=4300|npc=Jes'rimon|map=Orgrimmar|mapid=1454|x=55.5|y=34|note=Jes'rimon, upstairs in The Drag
home|Orgrimmar|npc=Innkeeper Gryshka|map=Orgrimmar|mapid=1454|x=54.1|y=68.2
accept|Taking Back Silithus|qid=8276|npc=Cenarion Emissary Blackhoof|map=Orgrimmar|mapid=1454|x=47.8|y=65.9|note=Cenarion Emissary Blackhoof, Valley of Strength: keep it for Silithus
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=43.8|y=54.6|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
turnin|Rise of the Silithid|qid=32|npc=Zilzibin Drumlore|map=Orgrimmar|mapid=1454|x=56.3|y=46.8|note=Zilzibin Drumlore works in the Drag.
accept|March of the Silithid|qid=4494|npc=Zilzibin Drumlore|map=Orgrimmar|mapid=1454|x=56.3|y=46.8|note=Only if March of the Silithid isn't done yet: Zilzibin Drumlore works in the Drag. Pestlezugg takes it in Gadgetzan on the Silithus guide's first stop, after Mount Hyjal.
turnin|A Donation of Wool|qid=7833|npc=Vehena|map=Orgrimmar|mapid=1454|x=37.9|y=87.4|note=In the Valley of Spirits. Each donation takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest.
turnin|A Donation of Silk|qid=7834|npc=Vehena|map=Orgrimmar|mapid=1454|x=37.9|y=87.4
turnin|A Donation of Mageweave|qid=7835|npc=Vehena|map=Orgrimmar|mapid=1454|x=37.9|y=87.4
turnin|A Donation of Wool|qid=7826|npc=Rashona Straglash|map=Orgrimmar|mapid=1454|x=63.3|y=51.1|note=In the Valley of Honor.
turnin|A Donation of Silk|qid=7827|npc=Rashona Straglash|map=Orgrimmar|mapid=1454|x=63.3|y=51.1
turnin|A Donation of Mageweave|qid=7831|npc=Rashona Straglash|map=Orgrimmar|mapid=1454|x=63.3|y=51.1
note|Both Runecloth donations are handed in later in the route: save sixty Runecloth for each if you want them.
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|note=Alodan the Hopeful in Thunder Bluff; Orgrimmar has no paladin trainer|class=PALADIN
train|Train at your class trainer|map=Orgrimmar|mapid=1454|x=48.3|y=47.1|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Fly to Orgrimmar and train.
goto|Into Durotar|map=Durotar|mapid=1411|x=45.5|y=12.3|era=1|radius=30
goto|Zeppelin to Undercity|map=Durotar|mapid=1411|x=50.8|y=13.5|era=1|radius=30
turnin|Seeping Corruption|qid=3568|npc=Chemist Cuely|map=Undercity|mapid=1458|x=48.7|y=71.5|note=Chemist Cuely works in the Apothecarium.
accept|Seeping Corruption|qid=3569|npc=Chemist Cuely|map=Undercity|mapid=1458|x=48.6|y=71.4|note=Chemist Cuely and Thersa Windsong work in the Apothecarium.
turnin|Seeping Corruption|qid=3569|npc=Thersa Windsong|map=Undercity|mapid=1458|x=49|y=70.8|era=1|note=Thersa Windsong, beside him
turnin|Seeping Corruption|qid=3570|npc=Chemist Cuely|map=Undercity|mapid=1458|x=48.9|y=70.9
turnin|Delivery to Andron Gant|qid=3542|npc=Andron Gant|map=Undercity|mapid=1458|x=54.6|y=75.7|note=Andron Gant stands just outside the Apothecarium, on the way to the Royal Quarter.
accept|The Champion of the Banshee Queen|qid=5961|npc=Lady Sylvanas Windrunner|map=Undercity|mapid=1458|x=58|y=91.8|era=1|note=Lady Sylvanas holds the Royal Quarter.
turnin|Better Late Than Never|qid=5023|npc=Royal Overseer Bauhaus|map=Undercity|mapid=1458|x=69.5|y=43.8|note=Royal Overseer Bauhaus keeps the census in the Trade Quarter, beside the guild and tabard registrars near the bank.
accept|The Jeremiah Blues|qid=5049|npc=Royal Overseer Bauhaus|map=Undercity|mapid=1458|x=69.5|y=43.8
turnin|The Jeremiah Blues|qid=5049|npc=Jeremiah Payson|map=Undercity|mapid=1458|x=67.7|y=43.7|note=Jeremiah Payson, nearby
accept|Good Luck Charm|qid=5050|npc=Jeremiah Payson|map=Undercity|mapid=1458|x=67.7|y=43.7
note|Good Luck Charm goes back to Janice Felstone in the Western Plaguelands: keep it.
accept|The Apothecary's Metaphysical Primer|qid=79095|npc=Owen Thadd|map=Undercity|mapid=1458|x=73|y=33.3|note=Only with The Apothecary's Metaphysical Primer from Brill's alchemy shop in your bags (the Library Books guide)
turnin|The Apothecary's Metaphysical Primer|qid=79095|npc=Owen Thadd|map=Undercity|mapid=1458|x=73|y=33.3
goto|The Bulwark|map=Tirisfal Glades|mapid=1420|x=83|y=71.9|era=1|radius=30
turnin|The Everlook Report|qid=6029|npc=Argent Officer Garush|map=Tirisfal Glades|mapid=1420|x=83.1|y=68.6|note=Ride east out of the Undercity along the road; the The Bulwark guards the way into the Western Plaguelands.
accept|A Plague Upon Thee|qid=5901|npc=Mickey Levine|map=Tirisfal Glades|mapid=1420|x=83.2|y=72.3|note=Mickey Levine: the termites are in Terrordale, on the next guide
goto|Felstone Field|map=Western Plaguelands|mapid=1422|x=36.9|y=57.4|era=1|radius=30
complete|Target: Felstone Field|qid=5229|map=Western Plaguelands|mapid=1422|x=36.9|y=57.4|era=1|note=Janice Felstone's farm is the first one east of the The Bulwark. Cauldron Lord Bilemaw guards the cauldron in the field. Careful: one or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron. Collect Felstone Field Cauldron Key from Cauldron Lord Bilemaw
turnin|Target: Felstone Field|qid=5229|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=37.3|y=57.2
accept|Return to the Bulwark|qid=5230|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=37.3|y=57.2|why=Starts at an object: Scourge Cauldron
turnin|Good Luck Charm|qid=5050|npc=Janice Felstone|map=Western Plaguelands|mapid=1422|x=38.3|y=54.1|note=Upstairs
accept|Two Halves Become One|qid=5051|npc=Janice Felstone|map=Western Plaguelands|mapid=1422|x=38.3|y=54.1|note=Upstairs
note|Collect Good Luck Other-Half-Charm from Jabbering Ghoul|map=Western Plaguelands|mapid=1422|x=38.4|y=55.4|era=1|note=Jabbering Ghouls on Felstone Farm carry the Good Luck Other-Half-Charm. Janice Felstone is upstairs.
complete|Two Halves Become One|qid=5051|map=Western Plaguelands|mapid=1422|x=38.4|y=54|era=1|note=Use Good Luck Other-Half-Charm; Good Luck Charm
turnin|Two Halves Become One|qid=5051|npc=Janice Felstone|map=Western Plaguelands|mapid=1422|x=38.3|y=54.1
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_50_60_05_EASTERN_PLAGUELANDS|title=Western & Eastern Plaguelands & Felwood|bracket=50-60|faction=Horde|levels=55-56|zone=Eastern Plaguelands|confidence=external|source=polestar|next=LP_50_60_MOUNT_HYJAL
turnin|Return to the Bulwark|qid=5230|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8|note=Back west along the road from Felstone Field to the The Bulwark: Shadow Priestess Vandis takes the cauldron's report.
accept|Target: Dalson's Tears|qid=5231|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8
accept|A Plague Upon Thee|qid=5901|npc=Mickey Levine|map=Tirisfal Glades|mapid=1420|x=83.2|y=72.3|note=Mickey Levine: his termites are in Terrordale, later in this guide
complete|Target: Dalson's Tears|qid=5231|map=Western Plaguelands|mapid=1422|x=46.1|y=52.6|era=1|note=East along the road past Felstone Field, Cauldron Lord Malvinious carries the key to the cauldron at Dalson's Tears. Collect Dalson's Tears Cauldron Key from Cauldron Lord Malvinious
turnin|Target: Dalson's Tears|qid=5231|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=46|y=52
accept|Return to the Bulwark|qid=5232|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=46|y=52|why=Starts at an object: Scourge Cauldron
accept|A Matter of Time|qid=4971|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=Ride south-west into Andorhal. Chromie waits in the ruined inn on the west side of town. Stand in the doorway of each of the four towers with the Beacon Torch to mark it; keep to the edges of town. Use the Temporal Displacer by each grain silo on the north side of town, one silo after another, to bring out Temporal Parasites (55-57): fight them one at a time and let the biggest go. Careful: a Fallen Hero, a level 58-59 elite, can stand in Andorhal, as at many other spots of the Western Plaguelands: give it room. Careful: Skeletal Warlords, level 56-57 elites, stand by the first and second towers (the south-western and the western one): mark those towers from the far side of the doorway once the Warlord has turned away, and never pull one. Putridius (58, rare) walks among the silos. Chromie, upstairs
complete|All Along the Watchtowers|qid=5098|map=Western Plaguelands|mapid=1422|x=42.3|y=66.2|era=1|note=Use Beacon Torch; Kill Andorhal Tower Two: Mark Andorhal Tower Two with the Beacon Torch; Kill Andorhal Tower Three: Mark Andorhal Tower Three with the Beacon Torch; Kill Andorhal Tower Four: Mark Andorhal Tower Four with the Beacon Torch; Kill Andorhal Tower One: Mark Andorhal Tower One with the Beacon Torch
complete|A Matter of Time|qid=4971|map=Western Plaguelands|mapid=1422|x=45.1|y=62.3|era=1|note=Use Temporal Displacer; Kill 15 Temporal Parasite
turnin|A Matter of Time|qid=4971|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=Upstairs
accept|Counting Out Time|qid=4972|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8
complete|Counting Out Time|qid=4972|map=Western Plaguelands|mapid=1422|x=40.3|y=68.2|era=1|note=The lockboxes sit in Andorhal's ruined houses around Chromie's inn. Careful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth. A Flesh Golem, a level 56-57 elite, stands among the houses just east of the inn: take the boxes on the west side first and keep clear of it. Collect 5 Andorhal Watch from Small Lockbox
turnin|Counting Out Time|qid=4972|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=Upstairs
goto|The Bulwark|map=Tirisfal Glades|mapid=1420|x=83|y=71.9|era=1|radius=30
turnin|Return to the Bulwark|qid=5232|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8|note=West to the The Bulwark.
accept|Target: Writhing Haunt|qid=5233|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8
turnin|All Along the Watchtowers|qid=5098|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9
accept|Scholomance|qid=838|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9|note=Derrington's Scholomance is offered from level 55: still under 55 here, the next The Bulwark stop offers it again.
turnin|Scholomance|qid=838|npc=Apothecary Dithers|map=Tirisfal Glades|mapid=1420|x=83.2|y=69.3
accept|Skeletal Fragments|qid=964|npc=Apothecary Dithers|map=Tirisfal Glades|mapid=1420|x=83.2|y=69.3
complete|Skeletal Fragments|qid=964|map=Western Plaguelands|mapid=1422|x=37.4|y=55.1|era=1|note=The skeletons on the fields east of the The Bulwark drop the fragments: take them on the ride east. Collect 15 Skeletal Fragments from Skeletal Executioner
complete|Target: Writhing Haunt|qid=5233|map=Western Plaguelands|mapid=1422|x=52.9|y=66.1|era=1|note=East past Dalson's Tears to the Writhing Haunt: Cauldron Lord Razarch guards its cauldron. Collect Writhing Haunt Cauldron Key from Cauldron Lord Razarch
turnin|Target: Writhing Haunt|qid=5233|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=52.8|y=65.8
accept|Return to the Bulwark|qid=5234|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=52.8|y=65.8|why=Starts at an object: Scourge Cauldron|note=from the cauldron, for Shadow Priestess Vandis at the The Bulwark: on the way back west, after the Eastern Plaguelands
accept|The Wildlife Suffers Too|qid=4984|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.8|note=You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it. Inside
complete|The Wildlife Suffers Too|qid=4984|map=Western Plaguelands|mapid=1422|x=51.1|y=64.3|era=1|note=Kill 8 Diseased Wolf
turnin|The Wildlife Suffers Too|qid=4984|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.5|note=Inside
accept|The Wildlife Suffers Too|qid=4985|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.5|note=Mulgris Deepriver waits inside the farmhouse at the Writhing Haunt, by the cauldron; his bears roam the hills north and east of it, towards the Eastern Plaguelands. Inside
complete|The Wildlife Suffers Too|qid=4985|map=Western Plaguelands|mapid=1422|x=55.2|y=64.5|era=1|note=Careful: the grizzlies are 55-56: pull them one at a time. Kill 8 Diseased Grizzly
turnin|The Wildlife Suffers Too|qid=4985|npc=Mulgris Deepriver|map=Western Plaguelands|mapid=1422|x=53.6|y=64.8|note=Inside
goto|Into Eastern Plaguelands|map=Eastern Plaguelands|mapid=1423|x=8.8|y=66.2|era=1|radius=30
accept|Demon Dogs|qid=5542|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7|note=Ride east along the road into the Eastern Plaguelands. Tirion Fordring lives in a small house by the Thondroril River, just north of the road at the border; his three hunts are on this guide's ground.
accept|Blood Tinged Skies|qid=5543|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
accept|Carrion Grubbage|qid=5544|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
goto|Light's Hope Chapel|map=Eastern Plaguelands|mapid=1423|x=81.4|y=59.7|era=1|radius=30
note|Get the flight path at Light's Hope Chapel|npc=Georgia|map=Eastern Plaguelands|mapid=1423|x=70.5|y=47.6|note=Follow the road east from the Western Plaguelands, over the river and across the whole Eastern Plaguelands, to the Argent Dawn's chapel in the far east.
home|Light's Hope Chapel|npc=Jessica Chambers|map=Eastern Plaguelands|mapid=1423|x=71.8|y=48.5|class=MAGE
accept|Zaeldarr the Outcast|qid=6021|npc=Caretaker Alen|map=Eastern Plaguelands|mapid=1423|x=69.9|y=53.5
turnin|Duke Nicholas Zverenhoff|qid=6030|npc=Duke Nicholas Zverenhoff|map=Eastern Plaguelands|mapid=1423|x=71.5|y=50
accept|Pamela's Doll|qid=5149|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78|note=Pamela Redpath's ghost stands in the ruins of Darrowshire, in the south-west.
note|Collect Pamela's Doll's Head: Inside|map=Eastern Plaguelands|mapid=1423|x=32.6|y=79.6|note=The doll's head and its two sides are in the houses around Pamela Redpath.
note|Collect Pamela's Doll's Left Side|map=Eastern Plaguelands|mapid=1423|x=32.7|y=79.1
note|Collect Pamela's Doll's Right Side: Inside|map=Eastern Plaguelands|mapid=1423|x=32.6|y=79.6
complete|Pamela's Doll|qid=5149|map=Eastern Plaguelands|mapid=1423|x=38.5|y=91.4|era=1|note=Use Pamela's Doll's Head; Collect Pamela's Doll
turnin|Pamela's Doll|qid=5149|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78
accept|Auntie Marlene|qid=5152|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78
accept|Uncle Carlin|qid=5241|npc=Pamela Redpath|map=Eastern Plaguelands|mapid=1423|x=31.1|y=78|note=a message for Carlin Redpath at Light's Hope Chapel
note|Keep Auntie Marlene: Marlene Redpath lives at Sorrow Hill in the Western Plaguelands.
complete|Zaeldarr the Outcast|qid=6021|map=Eastern Plaguelands|mapid=1423|x=23.1|y=72.6|note=Zaeldarr lurks just west of Darrowshire. Collect Zaeldarr's Head from Zaeldarr the Outcast: Below ground
note|Pestilent Scar|note=Careful: Eye of Naxxramas goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min.
turnin|Zaeldarr the Outcast|qid=6021|npc=Caretaker Alen|map=Eastern Plaguelands|mapid=1423|x=69.7|y=53.8
turnin|Uncle Carlin|qid=5241|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50
accept|Defenders of Darrowshire|qid=5211|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50
note|Defenders of Darrowshire's spirits come with the Corin's Crossing stop later in this guide: keep it.
turnin|Minion's Scourgestones|qid=5510|npc=Duke Nicholas Zverenhoff|map=Eastern Plaguelands|mapid=1423|x=71.5|y=50
accept|The Restless Souls|qid=5281|npc=Caretaker Alen|map=Eastern Plaguelands|mapid=1423|x=69.9|y=53.5|note=Caretaker Alen offers The Restless Souls from level 55; under it, the next Light's Hope stop offers it again. Caretaker Alen: for Egan in Terrordale later in this guide
goto|Light's Hope Chapel flight master|map=Eastern Plaguelands|mapid=1423|x=80.1|y=57|era=1|radius=30
fly|Tarren Mill
goto|Sorrow Hill|map=Western Plaguelands|mapid=1422|x=49.2|y=78.6|era=1|radius=30
turnin|Auntie Marlene|qid=5152|npc=Marlene Redpath|map=Western Plaguelands|mapid=1422|x=49.2|y=78.5|note=Ride north up the road from Tarren Mill. Marlene Redpath's house stands by the road at Sorrow Hill, and Joseph Redpath's monument is in the graveyard behind it. Marlene Redpath, upstairs
accept|A Strange Historian|qid=5153|npc=Marlene Redpath|map=Western Plaguelands|mapid=1422|x=49.2|y=78.5
complete|A Strange Historian|qid=5153|map=Western Plaguelands|mapid=1422|x=49.7|y=76.8|era=1|note=Collect Joseph's Wedding Ring from Joseph Redpath's Monument
turnin|A Strange Historian|qid=5153|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=Ride north-west into Andorhal. Chromie waits in the ruined inn on the west side of town; the skeletons inside are 54-57, so keep to the edges. Upstairs
accept|The Annals of Darrowshire|qid=5154|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8
complete|The Annals of Darrowshire|qid=5154|map=Western Plaguelands|mapid=1422|x=43.4|y=69.5|era=1|note=The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one. Careful: a Fallen Hero, a level 58-59 elite, can stand in Andorhal, as at many other spots of the Western Plaguelands: give it room. Collect Annals of Darrowshire from Musty Tome
turnin|The Annals of Darrowshire|qid=5154|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8|note=Upstairs
accept|Brother Carlin|qid=5210|npc=Chromie|map=Western Plaguelands|mapid=1422|x=39.4|y=66.8
goto|Tarren Mill flight master|map=Hillsbrad Foothills|mapid=1424|x=60.2|y=18.8|era=1|radius=30|note=Ride back south to Tarren Mill and fly to Light's Hope Chapel.
fly|Light's Hope Chapel
turnin|Brother Carlin|qid=5210|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50
accept|Villains of Darrowshire|qid=5181|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50
accept|The Restless Souls|qid=5281|npc=Caretaker Alen|map=Eastern Plaguelands|mapid=1423|x=69.9|y=53.5|note=Caretaker Alen, if you didn't take The Restless Souls on the last stop
note|Carlin Redpath's Heroes of Darrowshire needs a group in Hearthglen and a ride back here at the end: leave it.
complete|Demon Dogs|qid=5542|map=Eastern Plaguelands|mapid=1423|x=68.2|y=56.3|note=Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. The Shattered Sword of Marduk lies at the bottom of the gorge west of Corin's Crossing. Careful: the biggest Plaguehounds are 56, pull them one at a time. Kill 5 Plaguehound; Kill 20 Plaguehound Runt
complete|Villains of Darrowshire|qid=5181|map=Eastern Plaguelands|mapid=1423|x=46.8|y=55.5|note=Collect Shattered Sword of Marduk: At the bottom of the gorge west of Corin's Crossing
complete|Blood Tinged Skies|qid=5543|map=Eastern Plaguelands|mapid=1423|x=47.8|y=64.4|note=Kill 30 Plaguebat
complete|Carrion Grubbage|qid=5544|map=Eastern Plaguelands|mapid=1423|x=47.5|y=66.6|note=Collect 15 Slab of Carrion Worm Meat from Carrion Devourer
accept|To Kill With Purpose|qid=6022|npc=Nathanos Blightcaller|map=Eastern Plaguelands|mapid=1423|x=22.2|y=63.5|note=The Banshee Queen's champion holds the Marris Stead farmhouse, north of the Undercroft. His Ranger hunt (Rangers 59-60, in the north) is above you on this trip: leave it.
accept|Un-Life's Little Annoyances|qid=6042|npc=Nathanos Blightcaller|map=Eastern Plaguelands|mapid=1423|x=22.2|y=63.5
turnin|The Champion of the Banshee Queen|qid=5961|npc=Nathanos Blightcaller|map=Eastern Plaguelands|mapid=1423|x=22.2|y=63.5
complete|Demon Dogs|qid=5542|map=Eastern Plaguelands|mapid=1423|x=20.8|y=60.5|note=Plaguehound Runts and Plaguebats roam the hills north of the Marris Stead, Carrion Grubs crawl among them; work north toward Terrordale. Kill 20 Plaguehound Runt
complete|Carrion Grubbage|qid=5544|map=Eastern Plaguelands|mapid=1423|x=19.1|y=61.9|note=Collect 15 Slab of Carrion Worm Meat from Carrion Devourer
complete|Blood Tinged Skies|qid=5543|map=Eastern Plaguelands|mapid=1423|x=20.1|y=56.2|note=Kill 30 Plaguebat
turnin|The Restless Souls|qid=5281|npc=Egan|map=Eastern Plaguelands|mapid=1423|x=11.4|y=26.5|note=Egan the ghost stands by a hut in Terrordale, in the north-west corner; Augustus the Touched sits inside the hut. Careful: Terrordale Spirits (59-60) drift through the north-west corner just north of Egan's hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time. Careful: a Nerubian Overseer (60, elite) walks Terrordale and the Terrorweb Tunnel south-west of it. Look for him before you ride in, and wait for him to pass. Inside
accept|Augustus' Receipt Book|qid=6164|npc=Augustus the Touched|map=Eastern Plaguelands|mapid=1423|x=11.3|y=26.5|note=Augustus the Touched, inside
complete|Augustus' Receipt Book|qid=6164|map=Eastern Plaguelands|mapid=1423|x=17.4|y=31.1|era=1|note=The undead in Terrordale are level 54-56, and elite level 58 Ziggurat Protectors guard the ziggurats east and north-east of town. Collect Augustus' Receipt Book: Upstairs
complete|A Plague Upon Thee|qid=5901|map=Eastern Plaguelands|mapid=1423|x=15.9|y=26.8|note=Use Empty Termite Jar; Collect 100 Plagueland Termites from Large Termite Mound
turnin|Augustus' Receipt Book|qid=6164|npc=Augustus the Touched|map=Eastern Plaguelands|mapid=1423|x=11.3|y=26.5|note=Inside
note|Keep the termites: Mickey Levine at the The Bulwark takes them on this guide's ride back west.
complete|Demon Dogs|qid=5542|map=Eastern Plaguelands|mapid=1423|x=16.7|y=20.4|note=Frenzied Plaguehounds share the fields around Northdale and Eastwall Tower, south of Zul'Mashar; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around Northdale and Eastwall Tower. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s. Kill 5 Frenzied Plaguehound
complete|Un-Life's Little Annoyances|qid=6042|map=Eastern Plaguelands|mapid=1423|x=43.4|y=45.1|note=Kill 20 Noxious Plaguebat; Kill 10 Monstrous Plaguebat
complete|Villains of Darrowshire|qid=5181|map=Eastern Plaguelands|mapid=1423|x=44.3|y=41.1|note=The skull sits in the Pestilent Scar, among Blighted Horrors and Plague Monstrosities. Collect Skull of Horgus from Horgus' Skull: Underwater
goto|Corin's Crossing|map=Eastern Plaguelands|mapid=1423|x=52.3|y=58.2|radius=150|note=Living Rot spoils within ten minutes. Unseen Servants call for help within 25 yd at 40% health and turn invisible out of combat, so a call inside the town can pull many mobs.
complete|Defenders of Darrowshire|qid=5211|map=Eastern Plaguelands|mapid=1423|x=57.3|y=33.6|note=Talk to Darrowshire Spirit: Free Darrowshire Spirits: talk to them; Kill Cannibal Ghoul: Cannibal Ghoul: a Darrowshire Spirit rises where one dies; Kill Gibbering Ghoul: Gibbering Ghoul: leaves a spirit too; Kill Diseased Flayer: Diseased Flayer: leaves a spirit too
note|Collect 7 Living Rot from Gibbering Ghoul|map=Eastern Plaguelands|mapid=1423|x=52.2|y=53.2
complete|To Kill With Purpose|qid=6022|map=Eastern Plaguelands|mapid=1423|x=52.3|y=58.2|note=Use Mortar and Pestle; Coagulated Rot
turnin|Villains of Darrowshire|qid=5181|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50|note=Ride east along the road to Light's Hope Chapel.
turnin|Defenders of Darrowshire|qid=5211|npc=Carlin Redpath|map=Eastern Plaguelands|mapid=1423|x=71.6|y=50
turnin|To Kill With Purpose|qid=6022|npc=Nathanos Blightcaller|map=Eastern Plaguelands|mapid=1423|x=22.2|y=63.5|note=Ride back west along the road to the Marris Stead.
turnin|Un-Life's Little Annoyances|qid=6042|npc=Nathanos Blightcaller|map=Eastern Plaguelands|mapid=1423|x=22.2|y=63.5
turnin|Blood Tinged Skies|qid=5543|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7|note=Ride north-west to Tirion Fordring's hut by the Thondroril River and hear him out.
turnin|Carrion Grubbage|qid=5544|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
turnin|Demon Dogs|qid=5542|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
accept|Redemption|qid=5742|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
complete|Redemption|qid=5742|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7|note=Talk to Tirion Fordring
turnin|Redemption|qid=5742|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
accept|Of Forgotten Memories|qid=5781|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7
complete|Of Forgotten Memories|qid=5781|map=Eastern Plaguelands|mapid=1423|x=23.9|y=74.2|note=Mercutio Filthgorger lurks in the Undercroft, the crypt just south of the Marris Stead. Careful: about four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot. Collect Taelan's Hammer from Mercutio Filthgorger
turnin|Of Forgotten Memories|qid=5781|npc=Tirion Fordring|map=Eastern Plaguelands|mapid=1423|x=5|y=35.7|note=Back north-west to Tirion Fordring's hut.
note|Tirion Fordring's next errand, Of Lost Honor, leads into the Mossflayer trolls (57-59) of the far north-east: leave it.
accept|Unfinished Business|qid=6004|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1|note=Ride west from Tirion Fordring's hut into the Western Plaguelands: Kirsta Deepshadow hides on the hill north-east of the Northridge Lumber Camp, on the way to the The Bulwark.
note|Her Scarlets wait until Mickey Levine has given you the termite barrel at the The Bulwark: the barrel goes down in the same lumber mill.
goto|The Bulwark|map=Tirisfal Glades|mapid=1420|x=83|y=71.9|era=1|radius=30
turnin|Return to the Bulwark|qid=5234|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8|note=On west to the The Bulwark.
accept|Target: Gahrron's Withering|qid=5235|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8
turnin|A Plague Upon Thee|qid=5901|npc=Mickey Levine|map=Tirisfal Glades|mapid=1420|x=83.2|y=72.3
accept|A Plague Upon Thee|qid=5902|npc=Mickey Levine|map=Tirisfal Glades|mapid=1420|x=83.2|y=72.3
turnin|Skeletal Fragments|qid=964|npc=Apothecary Dithers|map=Tirisfal Glades|mapid=1420|x=83.2|y=69.3
accept|Scholomance|qid=838|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9|note=Under 55 on the first The Bulwark stop? Derrington's Scholomance is offered now: Dithers' Skeletal Fragments come from the skeletons on the ride back west from Gahrron's Withering.
turnin|Scholomance|qid=838|npc=Apothecary Dithers|map=Tirisfal Glades|mapid=1420|x=83.2|y=69.3
accept|Skeletal Fragments|qid=964|npc=Apothecary Dithers|map=Tirisfal Glades|mapid=1420|x=83.2|y=69.3
complete|Unfinished Business|qid=6004|map=Western Plaguelands|mapid=1422|x=50.5|y=37.5|era=1|note=Back north-east at the Northridge Lumber Camp, knights and magi work the camp, and the medics and hunters camp south of it. Mickey Levine's barrel of termites goes on the crate in the middle of the lumber mill, and the Termite Barrel that appears finishes A Plague Upon Thee and gives the next part for Mickey Levine. Careful: a Fallen Hero, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the Western Plaguelands. Kill 2 Scarlet Knight; Kill 2 Scarlet Hunter; Kill 2 Scarlet Mage; Kill 2 Scarlet Medic
note|Use Barrel of Plagueland Termites
turnin|A Plague Upon Thee|qid=5902|npc=Termite Barrel|map=Western Plaguelands|mapid=1422|x=48.3|y=31.9
accept|A Plague Upon Thee|qid=6390|npc=Termite Barrel|map=Western Plaguelands|mapid=1422|x=48.3|y=31.9|why=Starts at an object: Termite Barrel
turnin|Unfinished Business|qid=6004|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1
accept|Unfinished Business|qid=6023|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1
complete|Unfinished Business|qid=6023|map=Western Plaguelands|mapid=1422|x=57.8|y=36.1|era=1|note=Huntsman Radley stands east of the lumber camp; Cavalier Durgen guards the road north-east of Kirsta Deepshadow, toward Hearthglen. Careful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight. Kill Huntsman Radley; Kill Cavalier Durgen
turnin|Unfinished Business|qid=6023|npc=Kirsta Deepshadow|map=Western Plaguelands|mapid=1422|x=51.8|y=28.1
note|Kirsta Deepshadow's last errand looks over Hearthglen, among Scarlets of 58-60: leave it.
complete|Target: Gahrron's Withering|qid=5235|map=Western Plaguelands|mapid=1422|x=62.2|y=59.1|era=1|note=Gahrron's Withering is the farm under the eastern hills to the south-east, and Cauldron Lord Soulwrath (58) carries the key to its cauldron. Careful: Soulwrath is about two levels over you here, and ghouls stand around the cauldron. Collect Gahrron's Withering Cauldron Key from Cauldron Lord Soulwrath
turnin|Target: Gahrron's Withering|qid=5235|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=62.4|y=58.6
accept|Return to the Bulwark|qid=5236|npc=Scourge Cauldron|map=Western Plaguelands|mapid=1422|x=62.4|y=58.6|why=Starts at an object: Scourge Cauldron
complete|Skeletal Fragments|qid=964|map=Western Plaguelands|mapid=1422|x=37.4|y=55.1|era=1|note=On the ride back west, the skeletons on the fields around Dalson's Tears and Felstone Field (50-53) drop the fragments. Collect 15 Skeletal Fragments from Skeletal Executioner
turnin|Return to the Bulwark|qid=5236|npc=Shadow Priestess Vandis|map=Tirisfal Glades|mapid=1420|x=83|y=71.8|note=West to the The Bulwark one last time.
turnin|Mission Accomplished!|qid=5238|npc=High Executor Derrington|map=Tirisfal Glades|mapid=1420|x=83|y=68.9
turnin|A Plague Upon Thee|qid=6390|npc=Mickey Levine|map=Tirisfal Glades|mapid=1420|x=83.2|y=72.3
turnin|Skeletal Fragments|qid=964|npc=Apothecary Dithers|map=Tirisfal Glades|mapid=1420|x=83.2|y=69.3
train|Train at your class trainer|map=Undercity|mapid=1458|x=88.6|y=15.9|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Hearth to Orgrimmar from the The Bulwark: the Hearthstone is still bound there from the previous guide's Orgrimmar stop (Mages teleport). Train before the flight.
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Only if Thunder Bluff's The New Frontier is still open for you (the Winterspring guide's stop offers it from level 54): it opens Rabine Saturna in Moonglade and her Silithus chain, so fly there first.
fly|Thunder Bluff|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK|note=Hearth to Orgrimmar from the The Bulwark: the Hearthstone is still bound there from the previous guide's Orgrimmar stop (Mages teleport). Then the flight master.
fly|Splintertree Post|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30|class=PALADIN,DRUID|note=Hearth to Orgrimmar from the The Bulwark: the Hearthstone is still bound there from the previous guide's Orgrimmar stop. Then the flight master.
fly|Thunder Bluff|class=PALADIN,DRUID
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=76.9|y=27.2|note=Turak Runetotem (Druids) trains on Elder Rise, Alodan the Hopeful (Paladins) in the city too. Turak Runetotem on Elder Rise; Alodan the Hopeful|class=PALADIN,DRUID
accept|The New Frontier|qid=1000|npc=Bluff Runner Windstrider|map=Thunder Bluff|mapid=1456|x=46|y=56.4|note=Bluff Runner Windstrider stands on Hunter Rise.
turnin|The New Frontier|qid=1000|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.1|y=29|note=Hamuul is on Elder Rise.
accept|Rabine Saturna|qid=1123|npc=Arch Druid Hamuul Runetotem|map=Thunder Bluff|mapid=1456|x=78.1|y=29
note|Rabine Saturna is in Moonglade, later in this guide.
goto|Thunder Bluff flight master|map=Thunder Bluff|mapid=1456|x=46.6|y=49.9|era=1|radius=30
fly|Splintertree Post
turnin|Cleansed Water Returns to Felwood|qid=5159|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2|note=Ride north-west along the road out of Ashenvale into Felwood. The Emerald Sanctuary is the druids' camp just past the border. Greta Mosshoof: the Cleansed Water from Islen in the Barrens
accept|Dousing the Flames of Protection|qid=5165|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
complete|Dousing the Flames of Protection|qid=5165|map=Felwood|mapid=1448|x=37.7|y=52.7|era=1|note=Shadow Hold is full of level 53-55 Shadow Council mobs, often in linked groups, and many of them can stun. The braziers take Greta's Purified Moonwell Water. Use Purified Moonwell Water; Click Brazier of Malice: Below ground; Click Brazier of Suffering: Below ground; Click Brazier of Pain: Below ground; Click Brazier of Hatred: Below ground
turnin|Dousing the Flames of Protection|qid=5165|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2|note=Back south to the Sanctuary, a short ride.
accept|A Final Blow|qid=5242|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
complete|A Final Blow|qid=5242|map=Felwood|mapid=1448|x=38.8|y=46.9|era=1|note=Moora, Salia and Shadow Lord Fel'dan (57) wait at the back of Shadow Hold, the cave in Jaedenar's north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists drop Corrupted Soul Shards only while you carry a Cenarion Beacon, which Maybess Riverbreeze hands out on request once Cleansing Felwood is done: without one, the shards are not there to get. Kill Moora: Below ground; Kill Salia: Below ground; Collect Shadow Lord Fel'dan's Head from Shadow Lord Fel'dan: Below ground
accept|A Strange Red Key|qid=5202|note=A Blood Red Key dropped: the Jaedenar Enforcers, Darkweavers, Warlocks and Legionnaires of Shadow Hold carry one now and then. Use it to start the quest, then free Arko'narin from her cage in the cave's south end on your way out.
turnin|A Strange Red Key|qid=5202|npc=Captured Arko'narin|map=Felwood|mapid=1448|x=36.2|y=55.5|note=Captured Arko'narin, below ground
accept|Rescue From Jaedenar|qid=5203|npc=Captured Arko'narin|map=Felwood|mapid=1448|x=36.2|y=55.5|note=Captured Arko'narin: lead her out of Shadow Hold
complete|Rescue From Jaedenar|qid=5203|map=Felwood|mapid=1448|x=35.5|y=59.1|era=1|note=Escort Arko'narin: she first goes to where Lightforge and her gear are held, then out through the cave. Keep her alive: she fights beside you, and the cultists you didn't clear on the way in come at you both. Jessir Moonbow takes her report at the Emerald Sanctuary, next. Protect Arko'narin out of Shadow Hold: out of Shadow Hold, at its mouth
turnin|Salve via Hunting|qid=5887|npc=Maybess Riverbreeze|map=Felwood|mapid=1448|x=46.7|y=83.2|note=Back south to the Sanctuary: Maybess Riverbreeze takes the shards on the west side of the camp.
turnin|A Final Blow|qid=5242|npc=Greta Mosshoof|map=Felwood|mapid=1448|x=51|y=82.2
turnin|Rescue From Jaedenar|qid=5203|npc=Jessir Moonbow|map=Felwood|mapid=1448|x=51.3|y=82.1|note=Jessir Moonbow, at the Sanctuary's east side, takes Arko'narin's report.
accept|Retribution of the Light|qid=5204|npc=Jessir Moonbow|map=Felwood|mapid=1448|x=51.3|y=82.1|note=Jessir Moonbow: Rakaiah, in Jaedenar, on the last guide's ride north through Felwood
turnin|Falling to Corruption|qid=5084|npc=Deadwood Cauldron|map=Felwood|mapid=1448|x=60.1|y=5.8|note=Ride north up the whole Felwood road, past Bloodvenom Post. The cauldron stands in Felpaw Village, just south-west of Timbermaw Hold; the Deadwood furbolgs there are hostile.
accept|Mystery Goo|qid=5085|npc=Deadwood Cauldron|map=Felwood|mapid=1448|x=60.1|y=5.8|why=Starts at an object: Deadwood Cauldron
turnin|Winterfall Ritual Totem|qid=8471|npc=Kernda|map=Felwood|mapid=1448|x=65.4|y=2.8|note=Only if a Winterfall Ritual Totem dropped for you and you are Neutral with the Timbermaw (the Timbermaw Hold reputation guide gets you there): Kernda waits at the Felwood entrance of Timbermaw Hold. Kernda walks around here: look inside the circle on the map
goto|Rabine Saturna|map=Moonglade|mapid=1450|x=51.7|y=45.1|era=1|radius=30
accept|A Reliquary of Purity|qid=5527|npc=Rabine Saturna|map=Moonglade|mapid=1450|x=51.6|y=45|note=Go through Timbermaw Hold and take the Moonglade branch of the tunnel. Rabine Saturna is in Nighthaven. Rabine Saturna offers A Reliquary of Purity only after you have been inside Dire Maul once: if he doesn't offer it, carry on without it.
turnin|Rabine Saturna|qid=1123|npc=Rabine Saturna|map=Moonglade|mapid=1450|x=51.6|y=45
accept|Wasteland|qid=1124|npc=Rabine Saturna|map=Moonglade|mapid=1450|x=51.6|y=45
note|Both quests lead to Silithus: keep them.
goto|Donova Snowden|map=Winterspring|mapid=1452|x=31.3|y=45.2|era=1|radius=30
turnin|The Videre Elixir|qid=3909|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=From the tunnel's Winterspring exit, ride south to Frostfire Hot Springs.
turnin|Mystery Goo|qid=5085|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=From the tunnel's Winterspring exit, ride south to Frostfire Hot Springs.
accept|Toxic Horrors|qid=5086|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Meet at the Grave|qid=3912|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
note|Toxic Horrors are in Felwood, on a later trip: keep it.
complete|Wild Guardians|qid=4741|map=Winterspring|mapid=1452|x=64.9|y=17.8|era=1|note=Ride east to Everlook and north out of it; the Moontouched Owlbeasts roam the hills of Frostsaber Rock's southern slopes. Careful: they are 57-58: pull them one at a time. Careful: Hailspite, level 60 elites, gather in the snowfields south-east of Everlook, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town. Kill 13 Moontouched Owlbeast
complete|Are We There, Yeti?|qid=977|map=Winterspring|mapid=1452|x=70.5|y=37.6|era=1|note=Umi's horns, carried from your last Everlook stop: the yeti hills start just south-east of Everlook. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time. Collect 2 Pristine Yeti Horn from Ice Thistle Patriarch: Below ground
turnin|Are We There, Yeti?|qid=977|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7
accept|Are We There, Yeti?|qid=5163|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7
note|Umi's third prank targets goblins in Gadgetzan, Un'Goro and Everlook: keep it. Mount Hyjal is next: its way in starts here in Everlook; Gadgetzan, Linken's sword and Silithus follow it.
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_50_60_06_SILITHUS|title=Tanaris, Un'Goro Crater & Silithus|bracket=50-60|faction=Horde|levels=58-59|zone=Silithus|confidence=external|source=polestar|next=HP_HORDE_50_60_07_FELWOOD
accept|Unfrozen Deliveries|qid=93406|npc=Innkeeper Vizzie|map=Winterspring|mapid=1452|x=61.3|y=38.9|note=Innkeeper Vizzie, in Everlook's inn, has more mail for you: the Ice Thistle Yetis in the hills south-east of town carry it. Keep it for the last guide, whose ride back north from Frostwhisper Gorge crosses those hills. Innkeeper Vizzie: Unfrozen Deliveries
goto|Yugrek, the Horde flight master|map=Winterspring|mapid=1452|x=60.4|y=36.4|radius=30|note=Back from Mount Hyjal: fly from Everlook to Gadgetzan for Gaeriyan, Sprinkle and Pestlezugg, then on to Marshal's Refuge and Silithus.
fly|Gadgetzan
note|Use Videre Elixir|map=Tanaris|mapid=1446|x=54|y=28.7|era=1|note=Drink the Videre Elixir at the graveyard just east of Gadgetzan: it kills you, and only as a ghost can you see Gaeriyan, in a rocky crevice in the hills due north of it. Talk to him there, then run back to your body and resurrect: the Conspicuous Gravestone he sends you to stands in that graveyard.
turnin|Meet at the Grave|qid=3912|npc=Gaeriyan|map=Tanaris|mapid=1446|x=54|y=23.3
accept|A Grave Situation|qid=3913|npc=Gaeriyan|map=Tanaris|mapid=1446|x=54|y=23.3
note|Use Videre Elixir|note=Gaeriyan has already met you. He is seen only as a ghost, after the Videre Elixir, in the rocky crevice due north of the graveyard just east of Gadgetzan.
accept|A Grave Situation|qid=3913|npc=Gaeriyan|map=Tanaris|mapid=1446|x=54|y=23.3
complete|Are We There, Yeti?|qid=5163|map=Tanaris|mapid=1446|x=51|y=26.9|note=Use Umi's Mechanical Yeti on Sprinkle, the goblin girl in Gadgetzan. Quixxil and Legacki are scared later in the route. Kill Sprinkle: Scare Sprinkle with Umi's Mechanical Yeti; Use Umi's Mechanical Yeti
turnin|March of the Silithid|qid=4494|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Inside: March of the Silithid, if you took it in Orgrimmar on the Azshara guide
accept|Bungle in the Jungle|qid=4496|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27
accept|Bungle in the Jungle|qid=4496|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Inside
accept|Pawn Captures Queen|qid=4507|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Inside
turnin|A Grave Situation|qid=3913|npc=A Conspicuous Gravestone|map=Tanaris|mapid=1446|x=53.8|y=29|note=Alive again, go to A Conspicuous Gravestone in the graveyard just east of Gadgetzan and use it: it takes the quest. Linken's sword goes back to Linken in Un'Goro: keep it.
accept|Linken's Sword|qid=3914|npc=A Conspicuous Gravestone|map=Tanaris|mapid=1446|x=53.8|y=29|why=Starts at an object: A Conspicuous Gravestone
note|Linken's Sword goes back to Linken in Un'Goro: keep it.
turnin|The Stone Circle|qid=3444|npc=Marvon Rivetseeker|map=Tanaris|mapid=1446|x=52.6|y=45.9|note=Marvon Rivetseeker camps by the Lost Rigger Cove road, south of Gadgetzan.
goto|Gadgetzan flight master|map=Tanaris|mapid=1446|x=51.6|y=25.5|era=1|radius=30
fly|Marshal's Refuge
turnin|Linken's Sword|qid=3914|npc=Linken|map=Un'Goro Crater|mapid=1449|x=44.7|y=8.2|note=The flight lands at Marshal's Refuge. Linken stands by the cave a few steps from the flight master, and J.D. Collie is inside it.
accept|A Gnome's Assistance|qid=3941|npc=Linken|map=Un'Goro Crater|mapid=1449|x=44.8|y=8
turnin|A Gnome's Assistance|qid=3941|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6|note=J.D. Collie, below ground
accept|Linken's Memory|qid=3942|npc=J.D. Collie|map=Un'Goro Crater|mapid=1449|x=41.8|y=2.6
note|Keep Linken's Memory: Eridan Bluewind is at the Emerald Sanctuary, on the last guide's way through Felwood.
complete|Are We There, Yeti?|qid=5163|map=Un'Goro Crater|mapid=1449|x=43.7|y=9.4|era=1|note=Use Umi's Mechanical Yeti; Kill Quixxil: Use Umi's Mechanical Yeti on Quixxil
turnin|Wasteland|qid=1124|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9|note=The pass from Un'Goro comes out at Valor's Rest, the graveyard in north-east Silithus. Layo Starstrike stands among the graves.
accept|The Spirits of Southwind|qid=1125|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9
complete|The Spirits of Southwind|qid=1125|map=Silithus|mapid=1451|x=64.9|y=47.2|era=1|note=Ride south-west to the ruins of Southwind Village. The Dusty Reliquary for Rabine Saturna sits inside one of the ruined houses. Kill 8 Tortured Druid; Kill 8 Tortured Sentinel
turnin|The Spirits of Southwind|qid=1125|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9
accept|Hive in the Tower|qid=1126|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9
home|Cenarion Hold|npc=Calandrath|map=Silithus|mapid=1451|x=51.9|y=39.2|era=1|note=Ride west from Valor's Rest to the walled hold in the middle of the desert. Beetix Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|Deadly Desert Venom|qid=8277|npc=Beetix Ficklespragg|map=Silithus|mapid=1451|x=51.7|y=38.6
turnin|Taking Back Silithus|qid=8276|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
accept|Securing the Supply Lines|qid=8280|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
accept|The Twilight Mystery|qid=8284|npc=Geologist Larksbane|map=Silithus|mapid=1451|x=49.6|y=37.3
note|Get the flight path at Cenarion Hold|npc=Runk Windtamer|map=Silithus|mapid=1451|x=48.7|y=36.7
accept|Desert Recipe|qid=8307|npc=Calandrath|map=Silithus|mapid=1451|x=51.9|y=39.2|era=1|note=Cooks with 285 Cooking or more: Calandrath, the innkeeper you just bound with, wants word of the Twilight's Hammer's sandworm recipe; the cookbook lies in the outpost west of the Hold, where this guide goes later. Calandrath: Desert Recipe
complete|Securing the Supply Lines|qid=8280|map=Silithus|mapid=1451|x=51.4|y=32|era=1|note=Dredge Strikers, Stonelash Scorpids and Sand Skitterers share the sands just north of the hold. Kill 15 Dredge Striker
complete|Deadly Desert Venom|qid=8277|map=Silithus|mapid=1451|x=51|y=30.3|era=1|note=Collect 8 Sand Skitterer Fang from Sand Skitterer; Collect 8 Stonelash Scorpid Stinger from Stonelash Scorpid
complete|The Twilight Mystery|qid=8284|map=Silithus|mapid=1451|x=22|y=14.5|era=1|note=The glowing tablet fragments lie on the ground around the Twilight camp in the far north-west: pick them up. The Dust Stormers and Desert Rumblers there may carry them too. Careful: the biggest Rumblers and the Whirling Invaders are 58: pull them one at a time. Collect 8 Twilight Tablet Fragment
turnin|The Twilight Mystery|qid=8284|npc=Geologist Larksbane|map=Silithus|mapid=1451|x=49.6|y=37.3|note=Beetix Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|The Deserter|qid=8285|npc=Geologist Larksbane|map=Silithus|mapid=1451|x=49.6|y=37.3
turnin|Securing the Supply Lines|qid=8280|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
accept|Stepping Up Security|qid=8281|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
turnin|Deadly Desert Venom|qid=8277|npc=Beetix Ficklespragg|map=Silithus|mapid=1451|x=51.7|y=38.6
accept|Noggle's Last Hope|qid=8278|npc=Beetix Ficklespragg|map=Silithus|mapid=1451|x=51.7|y=38.6
complete|Hive in the Tower|qid=1126|map=Silithus|mapid=1451|x=60.2|y=52.4|era=1|note=Back to Southwind and climb the tower. Stirring the hive at the top brings out Hive'Ashi Ambushers; one carries the Encrusted Silithid Object. Collect Encrusted Silithid Object from Hive'Ashi Ambusher
accept|Brann Bronzebeard's Lost Letter|qid=8308|note=for Rutgar Glyphshaper at Bronzebeard's Encampment, later in this guide
complete|A Reliquary of Purity|qid=5527|map=Silithus|mapid=1451|x=63.2|y=55.4|era=1|note=Collect Reliquary of Purity from Dusty Reliquary: Inside
turnin|The Deserter|qid=8285|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1|note=Ride south-east to Ortell's Hideout under the Un'Goro cliffs. Below ground
accept|The Twilight Lexicon|qid=8279|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1
complete|Noggle's Last Hope|qid=8278|map=Silithus|mapid=1451|x=66.5|y=74.3|era=1|note=Collect 3 Rock Stalker Fang from Rock Stalker: Rock Stalker Fang from Rock Stalker, 130 yd south-west
complete|Stepping Up Security|qid=8281|map=Silithus|mapid=1451|x=63.6|y=63.1|era=1|note=Head north along the western dunes; Dredge Crushers and Stonelash Pincers range from here back toward the hold. Kill 20 Dredge Crusher: Dredge Crusher walks around Southwind Village: look inside the circle on the map
complete|Noggle's Last Hope|qid=8278|map=Silithus|mapid=1451|x=64.2|y=66.6|era=1|note=Collect 3 Stonelash Flayer Stinger from Stonelash Flayer; Collect 3 Rock Stalker Fang from Rock Stalker
complete|Noggle's Last Hope|qid=8278|map=Silithus|mapid=1451|x=66.5|y=74.3|era=1|note=Stonelash Flayers and Rock Stalkers roam the dunes north of Hive'Regal, in the south-east of Silithus. Collect 3 Rock Stalker Fang from Rock Stalker; Collect 3 Stonelash Flayer Stinger from Stonelash Flayer
complete|The Twilight Lexicon|qid=8279|map=Silithus|mapid=1451|x=16.1|y=86.4|era=1|note=Twilight Keeper Exeter walks the Vanguard camp in the far south-west. Keep every Encrypted Twilight Text the cultists drop: Bor Wildmane and Ortell want ten each later. Collect Twilight Lexicon - Chapter 2 from Twilight Keeper Exeter
complete|Noggle's Last Hope|qid=8278|map=Silithus|mapid=1451|x=34.1|y=66.8|era=1|note=Collect 3 Stonelash Pincer Stinger from Stonelash Pincer
complete|The Twilight Lexicon|qid=8279|map=Silithus|mapid=1451|x=26.4|y=36.6|era=1|note=Twilight Keeper Mayna holds the camp in the west. Collect Twilight Lexicon - Chapter 1 from Twilight Keeper Mayna
complete|The Twilight Lexicon|qid=8279|map=Silithus|mapid=1451|x=40.9|y=42.2|era=1|note=Twilight Keeper Havunth stands in the outpost west of Cenarion Hold. Keep any Encrypted Twilight Texts that drop here too. Collect Twilight Lexicon - Chapter 3 from Twilight Keeper Havunth
turnin|Desert Recipe|qid=8307|npc=Sandy Cookbook|map=Silithus|mapid=1451|x=37.9|y=45.3|era=1|note=The Sandy Cookbook lies in the outpost, and its torn page goes back to Calandrath.
accept|Sharing the Knowledge|qid=8313|npc=Sandy Cookbook|map=Silithus|mapid=1451|x=37.9|y=45.3|era=1|why=Starts at an object: Sandy Cookbook
accept|Secret Communication|qid=8318|npc=Bor Wildmane|map=Silithus|mapid=1451|x=48.6|y=37.8|era=1|note=Beetix Ficklespragg and Noggle Ficklespragg stand upstairs in their building: go up inside, the arrow cannot tell the floors apart. Bor Wildmane, on the west side of the Hold
accept|Dearest Natalia|qid=8304|npc=Commander Mar'alith|map=Silithus|mapid=1451|x=49.2|y=34.2|era=1
turnin|Stepping Up Security|qid=8281|npc=Windcaller Proudhorn|map=Silithus|mapid=1451|x=51.1|y=38.1
turnin|Noggle's Last Hope|qid=8278|npc=Beetix Ficklespragg|map=Silithus|mapid=1451|x=51.7|y=38.6
accept|Noggle's Lost Satchel|qid=8282|npc=Noggle Ficklespragg|map=Silithus|mapid=1451|x=51.6|y=38.5|era=1
turnin|Sharing the Knowledge|qid=8313|npc=Calandrath|map=Silithus|mapid=1451|x=51.9|y=39.2|era=1|note=Calandrath, the innkeeper, takes the Sandy Cookbook's torn page.
accept|WANTED: Deathclasp, Terror of the Sands|qid=8283|npc=Wanted Poster: Deathclasp|map=Silithus|mapid=1451|x=51.4|y=38.3|era=1|why=Starts at an object: Wanted Poster: Deathclasp|note=Deathclasp, Terror of the Sands, is a level 59 elite scorpid patrolling the mountains by Noggle Ficklespragg's satchel, at your level: a group choice. The wanted poster stands in the middle of the Hold; Vish Kozus pays out.
turnin|The Twilight Lexicon|qid=8279|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1|note=Ride south-east to Ortell's Hideout, in the mountains south of Southwind Village. Below ground
accept|A Terrible Purpose|qid=8287|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1
accept|True Believers|qid=8323|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1
complete|Noggle's Lost Satchel|qid=8282|map=Silithus|mapid=1451|x=44.6|y=91.4|era=1|note=The satchel lies in the mountains of the far south, past Bronzebeard's Encampment. Deathclasp, an elite scorpid, patrols near it: grab it while he is away. Collect Noggle's Satchel
complete|WANTED: Deathclasp, Terror of the Sands|qid=8283|map=Silithus|mapid=1451|x=45.1|y=92.3|era=1|note=With your group: Deathclasp walks the mountains around the satchel. Pull him away from the other scorpids. Collect Deathclasp's Pincer from Deathclasp
complete|Dearest Natalia|qid=8304|map=Silithus|mapid=1451|x=40.8|y=88.9|era=1|note=Frankal Stonebridge and Rutgar Glyphshaper camp at Bronzebeard's Encampment, just north of the satchel's mountains. Question them: go through each one's whole conversation; there is no need to fight them. Talk to Frankal Stonebridge; Talk to Rutgar Glyphshaper
turnin|Brann Bronzebeard's Lost Letter|qid=8308|npc=Rutgar Glyphshaper|map=Silithus|mapid=1451|x=41.3|y=88.5|era=1|note=Rutgar Glyphshaper, if Brann's letter dropped for you
complete|Secret Communication|qid=8318|map=Silithus|mapid=1451|x=21.5|y=84.3|era=1|note=Collect twenty Encrypted Twilight Texts, ten for Bor Wildmane and ten for Ortell. The Twilight Base Camp holds only elementals: the texts drop from the Twilight's Hammer cultists of the Vanguard in the far south-west, the Post in the west and the Outpost west of Cenarion Hold. Take them from the Twilight Avengers and Geolords; leave the Flamereavers and Stonecallers (59-60). Collect 10 Encrypted Twilight Text from Twilight Geolord
note|Collect 20 Encrypted Twilight Text from Twilight Geolord: ten for each quest: Bor Wildmane takes his ten before Ortell|map=Silithus|mapid=1451|x=21.5|y=84.3|era=1
complete|True Believers|qid=8323|map=Silithus|mapid=1451|x=21.5|y=84.3|era=1|note=Collect 10 Encrypted Twilight Text from Twilight Geolord: The spare texts from the cultists
turnin|Secret Communication|qid=8318|npc=Bor Wildmane|map=Silithus|mapid=1451|x=48.6|y=37.8|era=1|note=Noggle Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart. Bor Wildmane, on the west side of the Hold
turnin|A Terrible Purpose|qid=8287|npc=Commander Mar'alith|map=Silithus|mapid=1451|x=49.2|y=34.2|era=1
turnin|Dearest Natalia|qid=8304|npc=Commander Mar'alith|map=Silithus|mapid=1451|x=49.2|y=34.2|era=1
turnin|Noggle's Lost Satchel|qid=8282|npc=Noggle Ficklespragg|map=Silithus|mapid=1451|x=51.6|y=38.5|era=1
note|Mar'alith's next errand, Into the Maw of Madness, leads into Hive'Regal among elites. Skip it.
turnin|WANTED: Deathclasp, Terror of the Sands|qid=8283|npc=Vish Kozus|map=Silithus|mapid=1451|x=50.8|y=33.6|era=1|note=Vish Kozus, Captain of the Guard, pays out for Deathclasp's pincer.
turnin|True Believers|qid=8323|npc=Hermit Ortell|map=Silithus|mapid=1451|x=67.2|y=69.8|era=1|note=Below ground
turnin|Hive in the Tower|qid=1126|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9|note=Ride north-east to Valor's Rest; you leave Silithus through the pass beside it.
accept|Umber, Archivist|qid=6844|npc=Layo Starstrike|map=Silithus|mapid=1451|x=81.8|y=18.9
goto|Marshal's Refuge|map=Un'Goro Crater|mapid=1449|x=44.7|y=8.1|era=1|radius=30
accept|Lost!|qid=4492|npc=Spraggle Frock|map=Un'Goro Crater|mapid=1449|x=43.6|y=8.3|note=You missed this on the Un'Goro guide's loop: through the pass and east along the northern cliffs to Marshal's Refuge. Spraggle Frock stands beside the flight master.
accept|Finding the Source|qid=974|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.9|y=50.2|note=You missed this on the Un'Goro guide's loop: Krakle the goblin sits at Golakka Hot Springs, just east of the pylon.
complete|Finding the Source|qid=974|map=Un'Goro Crater|mapid=1449|x=49.7|y=45.6|era=1|note=The lava vent is near the top of Fire Plume Ridge, east of Krakle. Use Krakle's Thermometer; Find the hottest area of Fire Plume Ridge
turnin|Finding the Source|qid=974|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.9|y=50.2
accept|The New Springs|qid=980|npc=Krakle|map=Un'Goro Crater|mapid=1449|x=30.9|y=50.2
note|Krakle sends you to Donova Snowden in Winterspring: keep it.
complete|Bungle in the Jungle|qid=4496|map=Un'Goro Crater|mapid=1449|x=45.5|y=72.3|era=1|note=Only if you took Bungle in the Jungle in Gadgetzan on the way here: the Gorishi of the Slithering Scar, south of Fire Plume Ridge, drop the Scent Gland, and most of the crater's beasts and plants drop Un'Goro Soil. Collect Gorishi Scent Gland from Gorishi Reaver; Collect 5 Un'Goro Soil from Gorishi Wasp
complete|Pawn Captures Queen|qid=4507|map=Un'Goro Crater|mapid=1449|x=43.5|y=81|era=1|note=Use the Gorishi Queen Lure where the arrow points, inside the Gorishi hive of the Slithering Scar, to call the Gorishi Hive Queen (level 56). Use Gorishi Queen Lure; Collect Gorishi Queen Brain from Gorishi Hive Queen
accept|The Bait for Lar'korwi|qid=4292|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
accept|The Mighty U'cha|qid=4301|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76|note=The Mighty U'cha: his north-east cave is on your way back here from Marshal's Refuge
note|Keep the bait for Lar'korwi's lair, next (he is level 56).
note|Use Torwa's Pouch|map=Un'Goro Crater|mapid=1449|x=79.7|y=49.8|era=1|note=Torwa's Pouch holds the meat and the pheromone mixture. Lar'korwi is level 56 and hits hard.
complete|The Bait for Lar'korwi|qid=4292|map=Un'Goro Crater|mapid=1449|x=79.7|y=49.8|era=1|note=Use Preserved Threshadon Meat; Use Preserved Pheromone Mixture; Collect Lar'korwi's Head from Lar'korwi
turnin|Lost!|qid=4492|npc=Ringo|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9|note=Ringo sits on the ridge, lost and exhausted. Below ground
accept|A Little Help From My Friends|qid=4491|npc=Ringo|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9
goto|Escort Ringo|map=Un'Goro Crater|mapid=1449|x=43.7|y=8.3|era=1|radius=30|note=Ringo faints along the way to Marshal's Refuge, and Spraggle's Canteen wakes him.
complete|A Little Help From My Friends|qid=4491|map=Un'Goro Crater|mapid=1449|x=51.8|y=49.9|era=1|note=Use Spraggle's Canteen; Escort Ringo to Spraggle Frock at Marshal's Refuge
turnin|A Little Help From My Friends|qid=4491|npc=Spraggle Frock|map=Un'Goro Crater|mapid=1449|x=43.6|y=8.7
complete|The Mighty U'cha|qid=4301|map=Un'Goro Crater|mapid=1449|x=68.1|y=12.6|era=1|note=From Marshal's Refuge ride east to the cave in the crater's north-east corner: U'cha (55) sits at its back among his gorillas, well under you now. Then south down the crater's east side to Torwa Pathfinder. Collect U'cha's Pelt from U'cha
turnin|The Bait for Lar'korwi|qid=4292|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
turnin|The Mighty U'cha|qid=4301|npc=Torwa Pathfinder|map=Un'Goro Crater|mapid=1449|x=71.5|y=76
goto|Gadgetzan|map=Tanaris|mapid=1446|x=52.4|y=27|era=1|radius=30|note=Torwa Pathfinder's corner has no flight master: ride north to Marshal's Refuge and fly to Gadgetzan.
turnin|The Super Egg-O-Matic|qid=2741|npc=Egg-O-Matic|map=Tanaris|mapid=1446|x=52.3|y=27|note=Still carrying The Super Egg-O-Matic? The machine stands in the middle of Gadgetzan.
turnin|Bungle in the Jungle|qid=4496|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Inside
turnin|Pawn Captures Queen|qid=4507|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27|note=Inside
accept|Calm Before the Storm|qid=4509|npc=Alchemist Pestlezugg|map=Tanaris|mapid=1446|x=50.9|y=27
goto|Gadgetzan flight master|map=Tanaris|mapid=1446|x=51.6|y=25.5|era=1|radius=30
fly|Orgrimmar
train|Train at your class trainer|map=Mulgore|mapid=1412|x=44.6|y=76.6|class=WARRIOR,HUNTER,ROGUE,PRIEST,SHAMAN,MAGE,WARLOCK
train|Train at your class trainer|map=Thunder Bluff|mapid=1456|x=25.1|y=14.5|note=Alodan the Hopeful in Thunder Bluff; Orgrimmar has no paladin trainer|class=PALADIN
turnin|Calm Before the Storm|qid=4509|npc=Zilzibin Drumlore|map=Orgrimmar|mapid=1454|x=56.3|y=46.6
accept|Calm Before the Storm|qid=4511|npc=Zilzibin Drumlore|map=Orgrimmar|mapid=1454|x=56.3|y=46.8
turnin|Calm Before the Storm|qid=4511|npc=Karus|map=Orgrimmar|mapid=1454|x=49.6|y=68.8
]==], "builtin")

J:RegisterText([==[
#guide|id=HP_HORDE_50_60_07_FELWOOD|title=Felwood, Moonglade & Winterspring|bracket=50-60|faction=Horde|levels=59-60|zone=Felwood|confidence=external|source=polestar
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30
turnin|A Donation of Runecloth|qid=7836|npc=Vehena|map=Orgrimmar|mapid=1454|x=37.9|y=87.4|note=In the Valley of Spirits. sixty Runecloth
turnin|A Donation of Runecloth|qid=7824|npc=Rashona Straglash|map=Orgrimmar|mapid=1454|x=63.3|y=51.1|note=sixty Runecloth
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|era=1|radius=30
fly|Splintertree Post
goto|The Emerald Sanctuary|map=Felwood|mapid=1448|x=51.2|y=82.1|era=1|radius=30
turnin|Linken's Memory|qid=3942|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6|note=Fly to Splintertree Post and ride north-west along the road out of Ashenvale into Felwood. The Emerald Sanctuary is the druids' camp just past the border. Eridan Bluewind, inside
accept|Silver Heart|qid=4084|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6
note|Silver Heart's Silvery Claws and Irontree Heart come from Irontree Woods on this guide's ride north; Eridan Bluewind takes them at the end of the guide, back here.
complete|Retribution of the Light|qid=5204|map=Felwood|mapid=1448|x=38.3|y=50.5|era=1|note=Only if Jessir Moonbow sent you after Rakaiah (the Blood Red Key's chain): on the ride north, turn west into Jaedenar and go into Shadow Hold, the cave at the back of the camp. Rakaiah (56) and the remains of Trey Lightforge are inside: kill her first, then the remains take her quest and give the next, which goes back to Jessir Moonbow at the end of this guide. Kill Rakaiah
turnin|Retribution of the Light|qid=5204|npc=Remains of Trey Lightforge|map=Felwood|mapid=1448|x=38.4|y=50.5
accept|The Remains of Trey Lightforge|qid=5385|npc=Remains of Trey Lightforge|map=Felwood|mapid=1448|x=38.4|y=50.5
accept|The Remains of Trey Lightforge|qid=5385|npc=Remains of Trey Lightforge|map=Felwood|mapid=1448|x=38.4|y=50.5|note=Only if Jessir Moonbow sent you after Rakaiah (the Blood Red Key's chain): on the ride north, turn west into Jaedenar and go into Shadow Hold, the cave at the back of the camp. Rakaiah (56) and the remains of Trey Lightforge are inside: kill her first, then the remains take her quest and give the next, which goes back to Jessir Moonbow at the end of this guide.
turnin|Wild Guardians|qid=4741|npc=Trull Failbane|map=Felwood|mapid=1448|x=34.7|y=52.8|note=Ride north along the road, past Jaedenar, to Bloodvenom Post.
accept|Wild Guardians|qid=4721|npc=Trull Failbane|map=Felwood|mapid=1448|x=34.7|y=52.8|note=Ride north along the road, past Jaedenar, to Bloodvenom Post.
note|Trull Failbane's last Wild Guardians are the Berserk Owlbeasts north of Everlook, on this guide's Winterspring loop; he takes them at the end of the guide, back here.
complete|Toxic Horrors|qid=5086|map=Felwood|mapid=1448|x=50.6|y=22.4|era=1|note=Ride north up the Felwood road to Irontree Woods; the Toxic Horrors ooze between the trees, and most of them drop a droplet. The Irontree Wanderers and Stompers (52-53) there carry Eridan Bluewind's Irontree Heart, the Angerclaw bears and Felpaw wolves his Silvery Claws. Careful: Ancient Irontree Walkers, level 59 elites, walk among the Toxic Horrors, and Vartrus the Ancient (63, elite) roams the woods: work the Horrors at the north tip of Irontree Woods, one at a time. Collect 3 Toxic Horror Droplet from Toxic Horror
complete|Silver Heart|qid=4084|map=Felwood|mapid=1448|x=53.2|y=26.4|era=1|note=Collect 11 Silvery Claws from Angerclaw Grizzly; Collect Irontree Heart from Irontree Wanderer
goto|Umber|map=Moonglade|mapid=1450|x=44.9|y=35.6|era=1|radius=30
turnin|Umber, Archivist|qid=6844|npc=Umber|map=Moonglade|mapid=1450|x=44.9|y=35.6|era=1|note=Through the Timbermaw tunnel to Moonglade. Umber reads in a house in Nighthaven. Umber walks around Nighthaven: look inside the circle on the map
accept|Uncovering Past Secrets|qid=6845|npc=Umber|map=Moonglade|mapid=1450|x=44.9|y=35.6|era=1
turnin|A Reliquary of Purity|qid=5527|npc=Rabine Saturna|map=Moonglade|mapid=1450|x=51.6|y=45
train|Train at your class trainer|map=Moonglade|mapid=1450|x=52.3|y=40.5|class=DRUID
turnin|Uncovering Past Secrets|qid=6845|npc=Rabine Saturna|map=Moonglade|mapid=1450|x=51.6|y=45
note|Rabine Saturna's Shards of the Felvine needs Dire Maul. Skip it.
turnin|Under the Chitin Was...|qid=1185|npc=Umber|map=Moonglade|mapid=1450|x=44.9|y=35.6|era=1
goto|Donova Snowden|map=Winterspring|mapid=1452|x=31.3|y=45.2|era=1|radius=30
turnin|The New Springs|qid=980|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Back into the Timbermaw tunnel and take the Winterspring exit; Donova Snowden camps by the hot springs just outside. From Krakle in Un'Goro, if you didn't bring it to her earlier
accept|Strange Sources|qid=4842|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
turnin|Toxic Horrors|qid=5086|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Winterfall Runners|qid=5087|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
complete|Winterfall Runners|qid=5087|map=Winterspring|mapid=1452|x=27.9|y=34.5|era=1|note=The runners walk the road from Timbermaw Hold toward Winterfall Village in small groups; wait by the road near Donova Snowden and kill them as they pass. Each one carries a crate. Careful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with Feign Death, and they then gather by the lake so you can take the next quest. Collect Winterfall Crate from Winterfall Runner
accept|Winterfall Activity|qid=8464|npc=Salfa|map=Winterspring|mapid=1452|x=27.7|y=34.5
note|Winterfall Activity's village is north-east of Everlook, on this guide's way back from Darkwhisper Gorge.
turnin|Runecloth|qid=6031|npc=Meilosh|map=Felwood|mapid=1448|x=65.7|y=2.8|era=1|note=With 30 Runecloth in your bags: follow the road north to Timbermaw Hold; Meilosh trades just inside the entrance. Below ground
turnin|Deadwood Ritual Totem|qid=8470|npc=Kernda|map=Felwood|mapid=1448|x=65.4|y=2.8|note=The Deadwood totem from Felpaw Village, if you are Neutral with the Timbermaw now (the Timbermaw Hold reputation guide gets you there): Kernda waits at the tunnel mouth of Timbermaw Hold. Kernda walks around here: look inside the circle on the map
accept|A Little Luck|qid=6606|npc=Harlo Wigglesworth|map=Winterspring|mapid=1452|x=61.1|y=38.4|note=Ride east along the road to Everlook: Harlo Wigglesworth sends you to Witch Doctor Mau'ari, who stands in the town, on the way to Frostwhisper Gorge. Harlo Wigglesworth: A Little Luck
turnin|A Little Luck|qid=6606|npc=Witch Doctor Mau'ari|map=Winterspring|mapid=1452|x=61.8|y=38.3
accept|Luck Be With You|qid=969|npc=Witch Doctor Mau'ari|map=Winterspring|mapid=1452|x=61.8|y=38.3
goto|Darkwhisper Gorge|map=Winterspring|mapid=1452|x=59.8|y=74.3|era=1|radius=30
goto|Darkwhisper Gorge|map=Winterspring|mapid=1452|x=59.8|y=74.2|era=1|radius=30|note=Ride east, then south down Frostwhisper Gorge. The Frostmaul giants there are elite level 59-60: keep to the middle and keep moving. The strange source is at the mouth of Darkwhisper Gorge, at the south end.
complete|Strange Sources|qid=4842|note=Discover Darkwhisper Gorge
complete|Luck Be With You|qid=969|map=Winterspring|mapid=1452|x=58.7|y=67.4|era=1|note=The shards lie on the ground along the west side of Frostwhisper Gorge, among the Frostmaul Giants and Preservers. Careful: the giants are elites of 59-60: pick up the shards that lie clear of them, wait for a patrol to pass, and leave Kashoch the Reaver (60, east side) alone. Collect 4 Frostmaul Shards
goto|Rabid Shardtooth|map=Winterspring|mapid=1452|x=60.1|y=71.2|era=1|radius=30|note=Top up here to about level 59.7 before the last hand-ins: Umi, Vizzie, Mau'ari, Winterfall Village, Donova Snowden, Salfa, Trull Failbane and Eridan Bluewind take you the rest of the way to 60. The Rabid Shardtooths (59) of Frostwhisper Gorge, just north of the strange source, give far more experience than the furbolgs by Timbermaw Hold. Or, with a group, run the Scholomance dungeon or the Stratholme dungeon instead.
level|59|note=grind on Rabid Shardtooth
note|Collect 4 Missing Mail from Ice Thistle Yeti|map=Winterspring|mapid=1452|x=66.8|y=46.2|era=1|note=On the ride north to Everlook, the Ice Thistle Yetis (55-56) in the hills south-east of the town carry Vizzie's Missing Mail: four pieces.
complete|Are We There, Yeti?|qid=5163|map=Winterspring|mapid=1452|x=61.5|y=38.6|era=1|note=Legacki is in Everlook, to the north. Use Umi's Mechanical Yeti; Kill Legacki: Scare Legacki with Umi's Mechanical Yeti
turnin|Are We There, Yeti?|qid=5163|npc=Umi Rumplesnicker|map=Winterspring|mapid=1452|x=60.9|y=37.7
turnin|Unfrozen Deliveries|qid=93406|npc=Innkeeper Vizzie|map=Winterspring|mapid=1452|x=61.3|y=38.9|note=Innkeeper Vizzie, in the inn: Unfrozen Deliveries
turnin|Luck Be With You|qid=969|npc=Witch Doctor Mau'ari|map=Winterspring|mapid=1452|x=61.8|y=38.3
complete|Winterfall Activity|qid=8464|map=Winterspring|mapid=1452|x=66|y=35|era=1|note=The furbolg village fills the valley north-east of Everlook. Kill Shamans first; they heal. High Chief Winterfall (59, elite) and Xandivious (62) are in the cave at the back: stay out. Kill 8 Winterfall Den Watcher; Kill 8 Winterfall Ursa; Kill 8 Winterfall Shaman
complete|Wild Guardians|qid=4721|map=Winterspring|mapid=1452|x=63.3|y=20.7|era=1|note=The Berserk Owlbeasts (58-59) roam the slopes of Frostsaber Rock, north of Everlook and west of the furbolg valley. Now and then an owlbeast drops a Blue-feathered Necklace: use it to start Guarding Secrets. Kill 10 Berserk Owlbeast
accept|Guarding Secrets|qid=4882
turnin|Strange Sources|qid=4842|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Ride back west along the road to Frostfire Hot Springs.
turnin|Winterfall Runners|qid=5087|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|High Chief Winterfall|qid=5121|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=A group choice: Donova Snowden sends you after High Chief Winterfall (59, elite, with his guards) in the cave at the back of Winterfall Village, back east past Everlook; Xandivious (62) shares the cave: leave him. The High Chief carries a log for Donova Snowden, and her next errand goes to Kelek Skykeeper at the Emerald Sanctuary, this guide's last stop.
complete|High Chief Winterfall|qid=5121|map=Winterspring|mapid=1452|x=69.6|y=38.3|era=1|note=Kill High Chief Winterfall: High Chief Winterfall, in the cave
note|Collect Crudely-written Log from High Chief Winterfall: the log he carries|map=Winterspring|mapid=1452|x=69.6|y=38.3|era=1
accept|The Final Piece|qid=5123
turnin|High Chief Winterfall|qid=5121|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=Donova Snowden, back west at the hot springs
turnin|The Final Piece|qid=5123|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1
accept|Words of the High Chief|qid=5128|npc=Donova Snowden|map=Winterspring|mapid=1452|x=31.2|y=45.1|note=for Kelek Skykeeper at the Emerald Sanctuary
turnin|Winterfall Activity|qid=8464|npc=Salfa|map=Winterspring|mapid=1452|x=27.7|y=34.5|note=North of Donova, at the tunnel's Winterspring exit.
goto|Frostfire Winterfall camp|map=Winterspring|mapid=1452|x=31.6|y=36.6|era=1|radius=30|note=Salfa takes the beads only once Winterfall Activity is handed in: any Winterfall furbolg can carry them, and the camps just south of Salfa are the closest.
note|Collect 5 Winterfall Spirit Beads from Winterfall Pathfinder|map=Winterspring|mapid=1452|x=31.4|y=36.3|era=1
turnin|Beads for Salfa|qid=8469|npc=Salfa|map=Winterspring|mapid=1452|x=27.7|y=34.5
turnin|Wild Guardians|qid=4721|npc=Trull Failbane|map=Felwood|mapid=1448|x=34.7|y=52.8|note=Back through the Timbermaw tunnel and south down the Felwood road to Bloodvenom Post.
turnin|Guarding Secrets|qid=4882|npc=Trull Failbane|map=Felwood|mapid=1448|x=34.7|y=52.8|note=Guarding Secrets, from the Blue-feathered Necklace
note|Guarding Secrets goes on to Nara Wildmane in Thunder Bluff, off this route: leave it.
turnin|The Remains of Trey Lightforge|qid=5385|npc=Jessir Moonbow|map=Felwood|mapid=1448|x=51.3|y=82.1|note=South along the road to the Emerald Sanctuary: Jessir Moonbow, at its east side, takes Trey Lightforge's remains.
turnin|Words of the High Chief|qid=5128|npc=Kelek Skykeeper|map=Felwood|mapid=1448|x=51.1|y=81.8|note=Kelek Skykeeper, at the Emerald Sanctuary, takes the High Chief's words.
turnin|Silver Heart|qid=4084|npc=Eridan Bluewind|map=Felwood|mapid=1448|x=51.3|y=81.6|note=South along the road to the Emerald Sanctuary.
note|Eridan Bluewind's Aquementas leads on to Tanaris and Un'Goro: leave it.
]==], "builtin")

