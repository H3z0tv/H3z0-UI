-- Generated from Polestar 0.4.4.2 (https://github.com/fitzforge/polestar), GPL-3.0: route order, steps, tips, quest IDs, NPCs and
-- coordinates (its data folders' notices: EG Link CC BY 4.0, CMaNGOS, VMaNGOS/pfQuest, ForeverTDB, QuestieDB and the game's tables).
-- Converted to Pathfinder's guide format. Do not edit by hand: convert the next Polestar release again.

local J = H3z0UI_SB.Journey

J:RegisterText([==[
#guide|id=LP_40_50_SHENDRALAS|title=Shen'dralas|bracket=40-50|faction=Both|levels=45-47|zone=Shen'dralas|confidence=external|source=polestar|next=HP_HORDE_40_50_03_FERALAS
goto|Desolace, where the road from Feralas comes in|map=Desolace|mapid=1443|x=43|y=96|radius=30|factionOnly=Horde|note=New in Forever: this guide follows what players did in Shen'dralas. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step. Shen'dralas lies south of Desolace, through the Valley of Bones, and has no flight path of its own. From Camp Mojache ride north-west on the road past Dire Maul and on north into Desolace: the road comes out on Desolace's southern edge.
goto|Orgrimmar flight master|map=Orgrimmar|mapid=1454|x=45.3|y=63.7|radius=30|factionOnly=Horde|note=New in Forever: this guide follows what players did in Shen'dralas. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step. Shen'dralas lies south of Desolace, through the Valley of Bones, and has no flight path of its own. Its quests are for levels 41-45. Coming from the Eastern Kingdoms, take the zeppelin to Orgrimmar first (from Grom'gol or the Undercity).
fly|Shadowprey Village|factionOnly=Horde
fly|Nijel's Point|factionOnly=Alliance|note=New in Forever: this guide follows what players did in Shen'dralas. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step. Shen'dralas lies south of Desolace, through the Valley of Bones, and has no flight path of its own. Its quests are for levels 41-45. Coming from the Eastern Kingdoms, take the boat from Menethil Harbor to Theramore first.
goto|Shen'dralas|map=Shen'dralas|mapid=2652|x=21.2|y=22.4|radius=30|factionOnly=Horde|note=Ride east along Desolace's southern edge (from Shadowprey Village: past Gelkis Village): the Valley of Bones opens there into Shen'dralas.
goto|Shen'dralas|map=Shen'dralas|mapid=2652|x=33|y=5.8|radius=30|factionOnly=Alliance|note=Ride south from Nijel's Point down the road through eastern Desolace to Magram Village: just past its western edge the path climbs into the Valley of Bones and Shen'dralas.
note|Collect Tattered Journal|map=Shen'dralas|mapid=2652|x=27.3|y=23.9|note=New in Forever: if a step is wrong, tell us on Polestar's Discord or GitHub and name the step. The Outcast Necromancers and the Magram Necromancers of the valley drop a Tattered Journal whose writer lives in Shen'dralas: players got it within a few kills. Take it from the Outcast Necromancers and leave the Magram alone: the Magram centaurs leave you be until you attack, but once you have killed Magram the whole clan turns on you, and their Necrokhans (level 45, elites) stand around the western pylon you repair later. The Gelkis and Magram centaurs have Valley of Bones quest chains of their own, worth about 20,000 to 30,000 more experience, but each chain asks for Honored with its clan. The two clans are rivals, so work for one of them: the Gelkis and Magram Centaur Reputation guide, under Reputation, shows how.
accept|Tattered Journal|qid=93644
accept|Strange Pylons|qid=92914|npc=Shen'dralar Pylon|map=Shen'dralas|mapid=2652|x=43.4|y=34.1|why=Starts at an object: Shen'dralar Pylon|note=East through the valley to the strange crystal on its pedestal: clicking it starts Strange Pylons. The Decrepit Pylon Protectors (levels 42-43) around it are the mana elementals that guard it. Corpsefeeders (level 45, elite) roam the valley east of here. Careful: click the crystal from the road on its west side and move on: the Protectors stand two and three together east and north-east of it, where Corpsefeeders and the Magram Necrokhans (elites, 45) walk too.
goto|the eastern pylon|map=Shen'dralas|mapid=2652|x=73.2|y=23.2|radius=15|note=East along the valley road to the quilboar of Bristleback Retreat: the second pylon stands at the eastern end of their camp. A Corpsefeeder (level 45, elite) walks this road: let it pass. The Bristlebacks (levels 42-43) attack on sight; Kog'thug the Brave (level 43, elite) and his bodyguards hold the south side of the camp.
complete|Strange Pylons|qid=92914|map=Shen'dralas|mapid=2652|x=47.6|y=76.7|note=South to the Shen'dralar temple at the zone's heart, keeping west of Kog'thug's bodyguards: the third pylon stands inside. The temple's guards are neutral: leave them be. Western pylon found; Eastern pylon found; Temple pylon found
turnin|Tattered Journal|qid=93644|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=34.9|y=46.9|note=North-west from the temple to Mordent Evenshade's camp on the overlook, beside the spirit healer: the Tattered Journal is his, and he wants to hear about the pylons.
turnin|Strange Pylons|qid=92914|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=34.9|y=46.9
accept|Fragments of the Pylons|qid=96010|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=34.9|y=46.9
goto|Desolace|map=Desolace|mapid=1443|x=64|y=80.4|radius=30|note=Mordent Evenshade wants a fragment and a shard of the pylons back from Desolace's two centaur villages: Magram Village lies just beyond the valley's northern way out. Careful: if you have killed Magram or Gelkis centaurs, that clan's guards may attack you when you walk into its village.
complete|Fragments of the Pylons|qid=96010|map=Desolace|mapid=1443|x=68.1|y=79.2|note=The Pylon Fragment lies at the western edge of the village; Magram Guardians (levels 39-41) watch over it. They leave you be unless you have fought the Magram: pick the fragment up without a fight. Every Magram you kill turns the clan against you, and back in the valley that means the Necrokhans (level 45, elites) at the western pylon as well. Collect Pylon Fragment
complete|Fragments of the Pylons|qid=96010|map=Desolace|mapid=1443|x=36.1|y=85.6|note=West along Desolace's southern edge to Gelkis Village: the Pylon Shard lies at its southern end, watched by Gelkis Guardians (levels 39-41). Collect Pylon Shard
goto|Shen'dralas|map=Shen'dralas|mapid=2652|x=21.2|y=22.4|radius=30|note=East again along Desolace's southern edge: the Valley of Bones opens into Shen'dralas.
turnin|Fragments of the Pylons|qid=96010|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=35.1|y=46.2
accept|Powering the Pylons|qid=96018|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=35.1|y=46.2
note|Collect Mana Sieve|map=Shen'dralas|mapid=2652|x=45.9|y=78.2|note=Mordent Evenshade sends you for the Mana Sieve, kept inside the temple beside Historian Biraxas. Powering the Pylons asks you to gather mana with the Sieve before you repair the pylons: with it in your bags you can handle the Unstable Mana Rifts, the floating sparks of mana all along the road north.
note|Collect 4 Coalesced Mana Crystal: Coalesced Mana Crystal, from the Unstable Mana Rifts with the Mana Sieve|map=Shen'dralas|mapid=2652|x=46.3|y=42.9|note=The Unstable Mana Rifts are the floating sparks along the road north, and with the Mana Sieve in the bags they give Coalesced Mana Crystals. Each pylon takes four, and the repair uses them up.
goto|the road just south of the western pylon|map=Shen'dralas|mapid=2652|x=43.9|y=37|radius=10|note=The road just south of the pylon, on its west edge, is the quiet side, with no Protectors behind, and from there one Decrepit Pylon Protector at a time comes away, the one nearest the pylon's south side first. The Pile of Pylon Parts' Repair and Recharge Pylon takes the four Coalesced Mana Crystals. Careful: stay off the pylon's east and north-east side. The Protectors stand there two and three together, a Corpsefeeder (level 45, elite) walks among them and the Magram Necrokhans (elites, 45) stand just beyond: nearly every recorded death at this pylon happened east of it. If the Magram attack you (they do once you have killed Magram), wait at the arrow until any Necrokhan by the pylon walks off before you pull. Nascent Pylon Protectors (elites, 43) wander the road south of it: let them pass. If you die here, walk your ghost back to the arrow before you come back to life: players who rose beside the pylon died again within seconds.
complete|Powering the Pylons|qid=96018|map=Shen'dralas|mapid=2652|x=44|y=35.6|note=Pull a single Protector down to the road, then use the Pile of Pylon Parts on the pylon's west side. Use Pile of Pylon Parts: Pile of Pylon Parts: Repair and Recharge Pylon on the pylon's west side
note|Collect 4 Coalesced Mana Crystal: Coalesced Mana Crystal, from the Unstable Mana Rifts with the Mana Sieve|map=Shen'dralas|mapid=2652|x=44.4|y=32.2|note=The western repair used up the crystals, and the Pile of Pylon Parts needs four more Coalesced Mana Crystals for the next repair.
complete|Powering the Pylons|qid=96018|map=Shen'dralas|mapid=2652|x=73.4|y=23.9|note=East along the valley road to the eastern pylon and repair it the same way with the Pile of Pylon Parts, coming in from the west and pulling the nearest Decrepit Pylon Protector away first: Kog'thug the Brave (level 43, elite) and his bodyguards hold the south side of the quilboar camp, and a Corpsefeeder (level 45, elite) walks the road. Use Pile of Pylon Parts: Pile of Pylon Parts: Repair and Recharge Pylon on the eastern pylon
turnin|Powering the Pylons|qid=96018|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=35.2|y=46.6|note=Back west along the valley road and south to Mordent Evenshade. A Brief History Lesson asks you to hear him out: talk to him once more, then hand it in.
accept|A Brief History Lesson|qid=93016|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=35.2|y=46.6
complete|A Brief History Lesson|qid=93016|map=Shen'dralas|mapid=2652|x=35.2|y=46.6|note=Talk to Mordent Evenshade: Mordent Evenshade: hear him out
turnin|A Brief History Lesson|qid=93016|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=35.2|y=46.6
accept|Meeting the Magister|qid=93394|npc=Mordent Evenshade|map=Shen'dralas|mapid=2652|x=35.2|y=46.6
accept|Partially Digested Collar|qid=93568|note=A Prowler gave up a Partially Digested Collar: Liranne, north of the temple, knows whose it was.
turnin|Partially Digested Collar|qid=93568|npc=Liranne|map=Shen'dralas|mapid=2652|x=47.3|y=65.7
turnin|Meeting the Magister|qid=93394|npc=Magister Kirandis|map=Shen'dralas|mapid=2652|x=47.3|y=76.4|note=Magister Kirandis waits inside the temple. Then Mithera, on the temple's eastern side, has work in the Forlorn Gardens.
accept|Forlorn Gardens|qid=93341|npc=Mithera|map=Shen'dralas|mapid=2652|x=53|y=76.1
complete|Forlorn Gardens|qid=93341|map=Shen'dralas|mapid=2652|x=70.3|y=79.7|note=East of the temple the Forlorn Gardens have run wild, and their plants attack on sight. Examine the pedestal at the gardens' southern end. Pedestal examined
turnin|Forlorn Gardens|qid=93341|npc=Mithera|map=Shen'dralas|mapid=2652|x=53.5|y=76.1
accept|What They've Done to My Peonies|qid=93362|npc=Mithera|map=Shen'dralas|mapid=2652|x=53.5|y=76.1
accept|Word of the Woods|qid=93594|npc=Mithera|map=Shen'dralas|mapid=2652|x=53.5|y=76.1
complete|What They've Done to My Peonies|qid=93362|map=Shen'dralas|mapid=2652|x=64.7|y=74.5|note=Rowdy Roses and Terrible Tulips grow all over the gardens; the Malevolent Marigolds keep to the northern part. Woodwyrd, the treant in the middle of the gardens, has a request of his own that needs water from Maraudon, a dungeon: this guide leaves it. The Shen'dralar who wander the gardens are neutral, like the temple's guards: leave them be and pull the flowers away from them. Careful: Nascent Pylon Protectors (elites, 43) wander the zone's middle, the gardens too: keep clear of them. Kill 4 Rowdy Rose; Kill 4 Terrible Tulip; Kill 20 Malevolent Marigold
turnin|Word of the Woods|qid=93594|npc=Woodwyrd|map=Shen'dralas|mapid=2652|x=69.3|y=71.6
turnin|What They've Done to My Peonies|qid=93362|npc=Mithera|map=Shen'dralas|mapid=2652|x=53.5|y=76.1|note=Historian Biraxas, inside the temple, has a task for you now that you have met Magister Kirandis: the heart of a Decrepit Pylon Protector (42-43, not elite), a short ride back up the road north.
accept|A Heart of Crystal|qid=99257|npc=Historian Biraxas|map=Shen'dralas|mapid=2652|x=46.1|y=78
complete|A Heart of Crystal|qid=99257|map=Shen'dralas|mapid=2652|x=44|y=35.6|note=The west face of the western pylon, where it was repaired, is the quiet side. Elite patrols pass on the road, and the Protectors stand in groups around the east side. Collect Depleted Crystal Heart
turnin|A Heart of Crystal|qid=99257|npc=Historian Biraxas|map=Shen'dralas|mapid=2652|x=46.1|y=78
accept|Mana Mania|qid=99258|npc=Historian Biraxas|map=Shen'dralas|mapid=2652|x=46.1|y=78|note=The Depleted Crystal Heart goes into an Unstable Mana Rift on the road north of the temple. The Nascent Pylon Protector that comes out is an elite (level 43) but comes alone: most players in our recordings killed it without a group, from level 41 up.
complete|Mana Mania|qid=99258|map=Shen'dralas|mapid=2652|x=46.3|y=42.9|note=Use Depleted Crystal Heart; Kill Nascent Pylon Protector
turnin|Mana Mania|qid=99258|npc=Historian Biraxas|map=Shen'dralas|mapid=2652|x=46.1|y=78
goto|Shadowprey Village flight master|map=Desolace|mapid=1443|x=21.6|y=74|radius=30|factionOnly=Horde|note=Shen'dralas is done. Ride back north through the Valley of Bones and west along Desolace's southern edge to Shadowprey Village and fly to Orgrimmar: the next guide picks up there, with the Feralas guide's hand-ins. Keep your hearthstone (bound at Camp Mojache): the next guide uses it to get from Orgrimmar back to Camp Mojache.
fly|Orgrimmar|factionOnly=Horde
note|Shen'dralas is done. Your Feralas guide picks up from here: ride back north through the Valley of Bones, west along Desolace's southern edge and south into Feralas, to the dock on the Forgotten Coast where the boat crosses to Feathermoon Stronghold.|factionOnly=Alliance
]==], "builtin")

J:RegisterText([==[
#guide|id=LP_50_60_MOUNT_HYJAL|title=Mount Hyjal|bracket=50-60|faction=Both|levels=56-58|zone=Mount Hyjal|confidence=external|source=polestar|next=HP_HORDE_50_60_06_SILITHUS
fly|Everlook|factionOnly=Alliance|note=New in Forever: this guide follows what players did on Mount Hyjal. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step. Mount Hyjal lies south of Winterspring. Fly to Everlook (from Theramore on the Alliance route; the Horde route already ends there), bind your Hearthstone at the inn (partway through this guide Ketharas sends you to Moonglade, and the way there starts in Everlook), then ride south down the road through Frostwhisper Gorge and on through Darkwhisper Gorge, which leads up into Mount Hyjal. Careful: elites stand along the whole way in. Frostmaul Giants and Preservers (59-60) flank the road through Frostwhisper Gorge, and Hederine Slayers, Initiates and Manastalkers (57-58) line Darkwhisper Gorge from its mouth to the zone line, with Lady Hederine (61) on its east side. Follow the arrows' line at full speed, never stop or fight on the way, and don't turn off it.
fly|Everlook|factionOnly=Horde
home|Everlook|npc=Innkeeper Vizzie|map=Winterspring|mapid=1452|x=61.3|y=38.9
goto|The road through Frostwhisper Gorge|map=Winterspring|mapid=1452|x=62.3|y=67|radius=30
goto|The mouth of Darkwhisper Gorge|map=Winterspring|mapid=1452|x=60.3|y=73|radius=30
goto|Into Mount Hyjal|map=Winterspring|mapid=1452|x=59.2|y=76.5|radius=30
goto|Into Mount Hyjal|map=Winterspring|mapid=1452|x=61.2|y=79.5|radius=30
goto|Into Mount Hyjal|map=Winterspring|mapid=1452|x=61.1|y=81.5|radius=30
goto|Turn west here|map=Winterspring|mapid=1452|x=58.3|y=82.2|radius=30
goto|Into Mount Hyjal|map=Winterspring|mapid=1452|x=56.6|y=80.7|radius=30
goto|Into Mount Hyjal|map=Winterspring|mapid=1452|x=55.6|y=83|radius=30
goto|Into Mount Hyjal|map=Winterspring|mapid=1452|x=53.5|y=84.6|radius=30
goto|Into Mount Hyjal|map=Winterspring|mapid=1452|x=50.5|y=83.2|radius=30
goto|Mount Hyjal|map=Mount Hyjal|mapid=2482|x=85.5|y=73.2|radius=30
accept|Venom Maws|qid=96833|npc=Quintus Wainworth|map=Mount Hyjal|mapid=2482|x=79.8|y=70.6|note=Quintus Wainworth (Alliance) and Thark Gorax (Horde) wait together by the road a little inside the zone. Venom Maws: for Ketharas, the hermit|factionOnly=Alliance
accept|Farsight Guided|qid=96830|npc=Thark Gorax|map=Mount Hyjal|mapid=2482|x=80|y=70.8|note=Farsight Guided: for Ortak Lomgok in Elderwild, later in this guide; keep it|factionOnly=Horde
accept|One Person's Trash|qid=94479|npc=Loose Cog|map=Mount Hyjal|mapid=2482|x=75.2|y=77.3|why=Starts at an object: Loose Cog|note=The cog lies by the path south-west of the camp, on your way to Ketharas. One Person's Trash
turnin|Venom Maws|qid=96833|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|factionOnly=Alliance|note=Ketharas, the hermit, lives at the Hermit's Abode a little further south-west. He takes the cog too.
turnin|One Person's Trash|qid=94479|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7
accept|Seeds for a New Season|qid=95568|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Seeds for a New Season
accept|Hope for Hatchlings|qid=95569|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Hope for Hatchlings
accept|Woods Workshop|qid=96796|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Woods Workshop: for Kaylaena Springwhisper, on the way
complete|Seeds for a New Season|qid=95568|map=Mount Hyjal|mapid=2482|x=74|y=79|note=The seeds and the owl eggs lie on the slopes between the Hermit's Abode and the road you came in on: search north-east up towards Quintus Wainworth and Thark Gorax. Collect 10 Untainted Seed
complete|Hope for Hatchlings|qid=95569|map=Mount Hyjal|mapid=2482|x=74|y=79|note=Collect 12 Hyjal Owl Egg
turnin|Seeds for a New Season|qid=95568|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7
turnin|Hope for Hatchlings|qid=95569|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7
accept|Violence Into Verdure|qid=93747|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Violence Into Verdure
accept|The Bounty of Nature|qid=93759|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=The Bounty of Nature
turnin|Woods Workshop|qid=96796|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60.1|y=62.1|note=North-west over the shrub field to Kaylaena Springwhisper's workshop on the slope above it. Celastrus the Bitter, an elite (level 57), patrols the field, and Sunderbark, an elite ancient (level 56), stands in its middle: give both room. Ghansurok, an elite chimaera (level 61), prowls around the workshop itself: see where he is before you ride up to Kaylaena Springwhisper.
accept|Kindling, Kinda|qid=92594|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60.1|y=62.1|note=Kindling, Kinda
accept|Premiere Parts|qid=92008|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60.1|y=62.1|note=Premiere Parts: for Nami in Everlook; you go there from Moonglade at the end of this guide
note|Get the flight path at Tainted Foothills|npc=Bluebell|map=Mount Hyjal|mapid=2482|x=55|y=82.8|note=South down the west side of the shrub field to the ancients' outpost. Leave the Tainted Shrubbery for now: their Verdant Leaves drop only once Hyacinth's Leaves to Ligatures is in your log, and the guide brings you back to the shrub field for the leaves and Kaylaena Springwhisper's kills together. Bluebell, the flight mistress, waits by the outpost; Hyacinth and Thylaen stand with the ancient Fraxinus.
accept|Rub Some Dirt In It|qid=91754|npc=Hyacinth|map=Mount Hyjal|mapid=2482|x=54.1|y=84.2|note=Hyacinth: Rub Some Dirt In It
accept|Leaves to Ligatures|qid=91755|npc=Hyacinth|map=Mount Hyjal|mapid=2482|x=54.1|y=84.2|note=Leaves to Ligatures
accept|Celastrus the Bitter|qid=91923|npc=Thylaen|map=Mount Hyjal|mapid=2482|x=54.7|y=84.6|note=Celastrus the Bitter is elite (level 57) and patrols the shrub field: grouping up is advised.
complete|Rub Some Dirt In It|qid=91754|map=Mount Hyjal|mapid=2482|x=56.5|y=83.5|note=The untainted soil lies in the fields south and east of the outpost; Hyjal Stags graze there too, and their venison is for Ketharas's stew. Careful: Sunderbark (56), an elite treant, walks the fields to the south-east around 60,78: give him room. Collect 6 Untainted Soil
complete|The Bounty of Nature|qid=93759|map=Mount Hyjal|mapid=2482|x=56.5|y=83.5|note=Collect 2 Hyjal Venison Cut from Hyjal Stag
complete|Violence Into Verdure|qid=93747|map=Mount Hyjal|mapid=2482|x=62.9|y=82.9|note=The three wrecks Ketharas named lie at the east end of the fields: use the Bag of Enchanted Seeds beside each, the catapult and the flying machine first, then the ballista a little north of them. Use Bag of Enchanted Seeds: Bag of Enchanted Seeds: the Ruined Catapult; Use Bag of Enchanted Seeds: Bag of Enchanted Seeds: the Ruined Flying Machine; Use Bag of Enchanted Seeds: Bag of Enchanted Seeds: the Ruined Ballista
complete|Kindling, Kinda|qid=92594|map=Mount Hyjal|mapid=2482|x=65.4|y=74.4|note=North into the shrub field: the Tainted Shrubbery drop the leaves, and the Scarlet Dart Tubers grow in the open ground, most of them in the field's western half. Keep clear of Celastrus the Bitter and Sunderbark, the field's elites. Kill 15 Tainted Shrubbery
complete|Leaves to Ligatures|qid=91755|map=Mount Hyjal|mapid=2482|x=65.4|y=74.4|note=Collect 12 Verdant Leaves from Tainted Shrubbery
complete|The Bounty of Nature|qid=93759|map=Mount Hyjal|mapid=2482|x=59.5|y=73.5|note=Collect 6 Scarlet Dart Tuber
complete|Celastrus the Bitter|qid=91923|map=Mount Hyjal|mapid=2482|x=60.3|y=73.2|note=Celastrus the Bitter is elite: grouping up is advised. He walks the shrub field. Collect Broken Frond of Celastrus from Celastrus the Bitter
turnin|Violence Into Verdure|qid=93747|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=South-east back to the Hermit's Abode.
turnin|The Bounty of Nature|qid=93759|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7
accept|Rites of Respect|qid=95611|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Rites of Respect
note|Use Sacred Stag Bundle|map=Mount Hyjal|mapid=2482|x=66.7|y=84.3|note=The shrine is a pair of standing stones west of the Hermit's Abode.
complete|Rites of Respect|qid=95611|map=Mount Hyjal|mapid=2482|x=66.7|y=84.3
turnin|Rites of Respect|qid=95611|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7
accept|Ancient Allies|qid=90487|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Ancient Allies
turnin|Ancient Allies|qid=90487|npc=Fraxinus|map=Mount Hyjal|mapid=2482|x=53.6|y=84.3
turnin|Rub Some Dirt In It|qid=91754|npc=Hyacinth|map=Mount Hyjal|mapid=2482|x=53.9|y=84.4
turnin|Leaves to Ligatures|qid=91755|npc=Hyacinth|map=Mount Hyjal|mapid=2482|x=53.9|y=84.4
accept|Bark Bite|qid=91770|npc=Hyacinth|map=Mount Hyjal|mapid=2482|x=53.9|y=84.4|note=Bark Bite
complete|Bark Bite|qid=91770|map=Mount Hyjal|mapid=2482|x=53.4|y=84.3|note=Use Herbal Soil Poultice; Fraxinus: put the poultice on Fraxinus
turnin|Bark Bite|qid=91770|npc=Fraxinus|map=Mount Hyjal|mapid=2482|x=53.6|y=84.3
turnin|Celastrus the Bitter|qid=91923|npc=Thylaen|map=Mount Hyjal|mapid=2482|x=54.7|y=84.6
accept|Fine Feathered Friend|qid=95766|npc=Fraxinus|map=Mount Hyjal|mapid=2482|x=53.6|y=84.3|note=With Celastrus the Bitter handed in, Fraxinus offers Fine Feathered Friend: the Curious Crow at Felblood Scar takes it later in this guide. Fine Feathered Friend
accept|The Dying Ancients|qid=92959|npc=Fraxinus|map=Mount Hyjal|mapid=2482|x=53.6|y=84.3|note=Sunderbark is an elite corrupted ancient (level 56) in the middle of the shrub field, back east: grouping up is advised.
note|Kill Sunderbark|map=Mount Hyjal|mapid=2482|x=58.1|y=78.5|note=Sunderbark is elite: grouping up is advised.
complete|The Dying Ancients|qid=92959|map=Mount Hyjal|mapid=2482|x=63.1|y=73.8|note=Seed planted in Sunderbark's remains: plant the seed in his remains
turnin|The Dying Ancients|qid=92959|npc=Fraxinus|map=Mount Hyjal|mapid=2482|x=53.6|y=84.3
turnin|Fine Feathered Friend|qid=95766|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.3|y=86.1|note=West of the outpost to Felblood Scar: the Curious Crow perches at its southern end.
accept|Notation, Notation, Notation|qid=95317|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.3|y=86.1|note=Notation, Notation, Notation
accept|A Curious Question|qid=95320|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.3|y=86.1|note=A Curious Question
turnin|A Curious Question|qid=95320|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1|note=North to Felflick, a demon caged in the middle of the scar. He stood at the spot marked here every time he was met in the recording, south of where the quest data puts him.
accept|Taste of Ash|qid=95318|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1|note=Taste of Ash
complete|Taste of Ash|qid=95318|map=Mount Hyjal|mapid=2482|x=49.3|y=69.5|note=The Ashen Acolytes hold the camp at the north of the scar. Not every Acolyte carries notes: keep killing them after the twelve kills until you have all twelve notes. Careful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: pull the Acolytes away from them. Kill 12 Ashen Acolyte
complete|Notation, Notation, Notation|qid=95317|map=Mount Hyjal|mapid=2482|x=49.3|y=69.5|note=Collect 12 Fel Ash Experimentation Notes from Ashen Acolyte
turnin|Taste of Ash|qid=95318|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1
accept|Crystalline Collection|qid=95319|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1|note=Crystalline Collection
complete|Crystalline Collection|qid=95319|map=Mount Hyjal|mapid=2482|x=46.9|y=74.4|note=The crystals grow in the scar west and south of Felflick. The pristine one turned up at the scar's southern end, close to the Curious Crow, at the spot marked. Collect 8 Fel-Slime Crystal; Collect Pristine Fel-Slime Crystal
turnin|Notation, Notation, Notation|qid=95317|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.2|y=85.6|note=The Crow is just south of the pristine crystal.
accept|A Prolific Source|qid=95380|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.2|y=85.6|note=A Prolific Source
accept|Prickly Pinecones|qid=96262|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.2|y=85.6|note=Prickly Pinecones
complete|A Prolific Source|qid=95380|map=Mount Hyjal|mapid=2482|x=46.1|y=81.2|note=The Noxious Slimes crawl all over the scar's southern half, and not every one leaves ooze: kill the ones you pass from here on. Careful: Awakened Fel Ash Slimes (elites, 58) ooze among the slimes: leave them be. Collect 8 Fel-Slime Ooze from Noxious Slime
turnin|Crystalline Collection|qid=95319|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1
accept|The Hydra's Head|qid=95378|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1|note=The Hydra's Head
accept|A Revenge So Sweet|qid=95379|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1|note=A Revenge So Sweet
complete|The Hydra's Head|qid=95378|map=Mount Hyjal|mapid=2482|x=47.5|y=70.3|note=The three warlocks and Brashann Grimdark are in and around the Ashen camp at the north of the scar. Careful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: keep clear of them. Collect Bones of Tyaeha Darkoath from Tyaeha Darkoath; Collect Bones of Dazka Shadowsleep from Dazka Shadowsleep; Collect Bones of Frezzlie Popwhiz from Frezzlie Popwhiz
complete|A Revenge So Sweet|qid=95379|map=Mount Hyjal|mapid=2482|x=49.5|y=69.6|note=Kill Brashann Grimdark
turnin|The Hydra's Head|qid=95378|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1
turnin|A Revenge So Sweet|qid=95379|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1
accept|A Fitting End|qid=96435|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1|note=A Fitting End
note|Use Bag of Ashen Warlock Bones|map=Mount Hyjal|mapid=2482|x=40.8|y=80.3|note=Handing the quest in at the pile wakes the Awakened Fel Ash Slime, a level 58 elite that hits hard.
complete|A Fitting End|qid=96435|map=Mount Hyjal|mapid=2482|x=40.8|y=80.3
turnin|A Fitting End|qid=96435|npc=Bone Pile|map=Mount Hyjal|mapid=2482|x=40.6|y=80.3
accept|Amalgamated Marrow|qid=96255|npc=Bone Pile|map=Mount Hyjal|mapid=2482|x=40.6|y=80.3|why=Starts at an object: Bone Pile|note=The bone pile wakes the Awakened Fel Ash Slime, an elite (level 58) that hits hard: grouping up is advised.
complete|Amalgamated Marrow|qid=96255|map=Mount Hyjal|mapid=2482|x=40.7|y=80.4|note=Kill Awakened Fel Ash Slime
complete|Prickly Pinecones|qid=96262|map=Mount Hyjal|mapid=2482|x=40|y=83.5|note=The pinecones lie under the healthy trees just south of the bone pile, on the scar's south-western rim, and a few east of the Crow. Collect 10 Prickly Pinecone
turnin|Amalgamated Marrow|qid=96255|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1
accept|A Revenge Now Bitter|qid=96322|npc=Felflick|map=Mount Hyjal|mapid=2482|x=49.3|y=77.1|note=A Revenge Now Bitter
complete|A Revenge Now Bitter|qid=96322|map=Mount Hyjal|mapid=2482|x=49.3|y=77.2|note=Decide What to do with Felflick: Felflick: decide his fate
complete|A Prolific Source|qid=95380|map=Mount Hyjal|mapid=2482|x=44.5|y=83.5|note=The slimes are thickest in the scar's south-western corner. Collect 8 Fel-Slime Ooze from Noxious Slime
turnin|A Prolific Source|qid=95380|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48|y=85.8
turnin|Prickly Pinecones|qid=96262|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48|y=85.8
accept|The Experimental Method|qid=95316|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48|y=85.8|note=The Experimental Method
turnin|A Revenge Now Bitter|qid=96322|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48|y=85.8
goto|Slime Workstation|map=Mount Hyjal|mapid=2482|x=42.5|y=73.1|radius=30
goto|Alchemy Workstation|map=Mount Hyjal|mapid=2482|x=44.3|y=68.3|radius=30
goto|Disease Workstation|map=Mount Hyjal|mapid=2482|x=46.6|y=68|radius=30
goto|Vessel Workstation|map=Mount Hyjal|mapid=2482|x=49.6|y=69.6|radius=30
note|Use Slimy Pinecone|map=Mount Hyjal|mapid=2482|x=42.5|y=73.1
complete|The Experimental Method|qid=95316|note=Alchemy Workstation disrupted; Slime Workstation disrupted
turnin|The Experimental Method|qid=95316|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.2|y=85.6
accept|The Western Post|qid=91881|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.2|y=85.6|note=The Western Post: for Sefira Everbright in Elderwild, later in this guide; keep it|factionOnly=Alliance
accept|The Western Post|qid=94782|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.2|y=85.6|note=The Western Post: for Zet'gan in Elderwild, later in this guide; keep it|factionOnly=Horde
accept|The Dying God|qid=96321|npc=Velician|map=Mount Hyjal|mapid=2482|x=36.6|y=78.3|note=West across the slope from the scar: Velician waits alone. The Dying God
turnin|The Dying God|qid=96321|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48|y=85.8
accept|An Oldstone But An Old Friend|qid=96131|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48|y=85.8|note=An Oldstone But An Old Friend
turnin|An Oldstone But An Old Friend|qid=96131|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=East across the foothills to the Hermit's Abode.
accept|Aid from Moonglade|qid=92612|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Aid from Moonglade
goto|Bluebell, the flight mistress|map=Mount Hyjal|mapid=2482|x=55.1|y=82.6|radius=30|note=Back west to Bluebell at the ancients' outpost and fly to Moonglade. Druids: Teleport: Moonglade is quicker. (No flight path to Moonglade yet? The road in is Timbermaw Hold's tunnel, from Winterspring or Felwood.)
fly|Moonglade|factionOnly=Alliance
fly|Moonglade|factionOnly=Horde
fly|Moonglade|factionOnly=Alliance|note=Fly to Moonglade from Everlook's flight master. No flight path to Moonglade yet? The way in is the tunnel through Timbermaw Hold, at the western end of Winterspring.
fly|Moonglade|factionOnly=Horde
turnin|Aid from Moonglade|qid=92612|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.5|note=North into Nighthaven: Dendrite Starblaze stands in the north-east of the village, upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|The Ancient, Orokai|qid=96209|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|note=The Ancient, Orokai
turnin|The Ancient, Orokai|qid=96209|npc=Orokai|map=Moonglade|mapid=1450|x=41.8|y=43.7|note=South-west to Orokai, the ancient. Talk to him again when you are ready and watch what he shows you.
accept|Stolen Power|qid=95006|npc=Orokai|map=Moonglade|mapid=1450|x=41.8|y=43.7|note=Stolen Power
complete|Stolen Power|qid=95006|note=Events Observed: Orokai: ready to watch
turnin|Stolen Power|qid=95006|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|note=Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
accept|The Pact|qid=93773|npc=Dendrite Starblaze|map=Moonglade|mapid=1450|x=56.1|y=30.7|note=The Pact: for Ketharas
turnin|Rabine Saturna|qid=6762|npc=Rabine Saturna|map=Moonglade|mapid=1450|x=51.6|y=45|factionOnly=Alliance|note=Rabine Saturna's house stands in Nighthaven, a short walk from Dendrite Starblaze: hand her the letter from Darnassus on the way to the flight master.
accept|Wasteland|qid=1124|npc=Rabine Saturna|map=Moonglade|mapid=1450|x=51.6|y=45|note=For Layo Starstrike in Silithus, on the next guide: keep it|factionOnly=Alliance
accept|Wasteland|qid=1124|npc=Rabine Saturna|map=Moonglade|mapid=1450|x=51.6|y=45|note=The letter from Darnassus is already with Rabine Saturna: take Wasteland from her, in her house in Nighthaven. For Layo Starstrike in Silithus, on the next guide: keep it|factionOnly=Alliance
note|Get the flight path at Moonglade|npc=Sindrayl|map=Moonglade|mapid=1450|x=48.2|y=67.2|factionOnly=Alliance|note=South to Moonglade's flight master (the Alliance's at the southern end of the valley, the Horde's at its south-western end) and fly to Everlook for Kaylaena Springwhisper's parts order.
note|Get the flight path at Moonglade|npc=Faustron|map=Moonglade|mapid=1450|x=32.3|y=66.6|factionOnly=Horde
fly|Everlook|factionOnly=Alliance
fly|Everlook|factionOnly=Horde
turnin|Premiere Parts|qid=92008|npc=Nami|map=Winterspring|mapid=1452|x=61.3|y=36.9|note=Nami stands between Everlook's two flight masters. Her crate holds fragile cells that fizzle out in time and when knocked about: fly straight back to the Tainted Foothills and take it to Kaylaena Springwhisper without detours or fights (about four minutes in the recording). If it fizzles out anyway, Nami fills it again.
accept|Crate Expectations|qid=92009|npc=Nami|map=Winterspring|mapid=1452|x=61.3|y=36.9|note=Crate Expectations
fly|Tainted Foothills
complete|Crate Expectations|qid=92009|map=Mount Hyjal|mapid=2482|x=60.1|y=61.7|note=North from Bluebell to the workshop, crate first. Watch for Ghansurok, the elite chimaera (level 61) that prowls around the workshop. Talk to Kaylaena Springwhisper: deliver the crate before it fizzles
turnin|Crate Expectations|qid=92009|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60|y=61.4
turnin|Kindling, Kinda|qid=92594|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60|y=61.4
accept|Rubble Rummage|qid=92011|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60|y=61.4|note=Rubble Rummage: in Dae'gun, later in this guide; keep it
turnin|The Pact|qid=93773|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=South-east to the Hermit's Abode.
accept|The Capricious Corvid|qid=96930|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=The Capricious Corvid: for the Curious Crow, later in this guide
accept|Taking to New Heights|qid=92171|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Taking to New Heights: for Skylord Omnuron, later in this guide
turnin|The Capricious Corvid|qid=96930|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.3|y=86.1|note=West across the foothills, past the ancients' outpost, to the Curious Crow at the southern end of Felblood Scar.
accept|Heading Up the Mountain|qid=96931|npc=Curious Crow|map=Mount Hyjal|mapid=2482|x=48.3|y=86.1|note=Heading Up the Mountain: for the Cradle of Tranquility, later in this guide
accept|Branch Out|qid=92702|npc=Fenwick Togglespring|map=Mount Hyjal|mapid=2482|x=25.3|y=76|note=West along the southern slopes to Malorne's Retreat: Fenwick Togglespring, a gnome test pilot, hangs tangled up in a tree. A sturdy branch lies just south of him. Branch Out|factionOnly=Alliance
complete|Branch Out|qid=92702|map=Mount Hyjal|mapid=2482|x=24.9|y=77.5|note=Collect Sturdy Tree Branch|factionOnly=Alliance
turnin|Branch Out|qid=92702|npc=Fenwick Togglespring|map=Mount Hyjal|mapid=2482|x=25.1|y=76.3|factionOnly=Alliance
accept|Tree Free|qid=92064|npc=Fenwick Togglespring|map=Mount Hyjal|mapid=2482|x=25.1|y=76.3|note=Tree Free|factionOnly=Alliance
complete|Tree Free|qid=92064|map=Mount Hyjal|mapid=2482|x=25.3|y=76.3|note=Kill Tree Branch: Tree Branch, above Fenwick's head|factionOnly=Alliance
turnin|Tree Free|qid=92064|npc=Fenwick Togglespring|map=Mount Hyjal|mapid=2482|x=25.1|y=76.3|factionOnly=Alliance
accept|Supply Drop|qid=96559|npc=Fenwick Togglespring|map=Mount Hyjal|mapid=2482|x=25.1|y=76.3|note=Supply Drop|factionOnly=Alliance
turnin|Supply Drop|qid=96559|npc=Personal Survival Pack|map=Mount Hyjal|mapid=2482|x=25.4|y=74.5|factionOnly=Alliance|note=His pack fell just north of the tree. Its safety lock takes half a minute to discharge between the two hand-ins.
accept|Contents Under Pressure|qid=93383|npc=Personal Survival Pack|map=Mount Hyjal|mapid=2482|x=25.4|y=74.5|note=Contents Under Pressure|factionOnly=Alliance
turnin|Contents Under Pressure|qid=93383|npc=Personal Survival Pack|map=Mount Hyjal|mapid=2482|x=25.4|y=74.5|factionOnly=Alliance
accept|Balance Through Strength|qid=93952|npc=Brerufa|map=Mount Hyjal|mapid=2482|x=20.6|y=71.7|note=North-west to Barkskin Burrow, the furbolgs' den in the hillside: Brerufa waits just north of its mouth. The Barkskin furbolgs show as hostile until your standing with them improves, but none of them attacked in the recording: the Deadwood furbolgs in the camps around are the ones to fight. Brerufa offers more only once this first quest is handed in. Balance Through Strength
complete|Balance Through Strength|qid=93952|map=Mount Hyjal|mapid=2482|x=23|y=69.5|note=The Deadwood furbolgs camp on the slopes north and east of Brerufa: kill their Den Guardians. Kill 9 Deadwood Den Guardian
turnin|Balance Through Strength|qid=93952|npc=Brerufa|map=Mount Hyjal|mapid=2482|x=20.6|y=71.7
accept|Of Friend and Fur|qid=92111|npc=Brerufa|map=Mount Hyjal|mapid=2482|x=20.6|y=71.7|note=Of Friend and Fur
turnin|Of Friend and Fur|qid=92111|npc=Osi Mistpaw|map=Mount Hyjal|mapid=2482|x=21|y=80.1|note=Inside the burrow: Osi Mistpaw at the far end.
accept|Sweetpaw Jam|qid=93831|npc=Osi Mistpaw|map=Mount Hyjal|mapid=2482|x=21|y=80.1|note=Sweetpaw Jam
complete|Sweetpaw Jam|qid=93831|map=Mount Hyjal|mapid=2482|x=19.4|y=66.5|note=The bear berries grow on the slopes around the burrow: a few on the hill north of Brerufa, most of them east of the burrow. Careful: Grimroot, an elite treant (level 60), walks the slopes west of the burrow, around 16-20,58-66: give him room. Collect 30 Bear Berries
turnin|Sweetpaw Jam|qid=93831|npc=Osi Mistpaw|map=Mount Hyjal|mapid=2482|x=21|y=80.1|note=Back to Osi, then the two elders at the back of the burrow. Suma Mossmane stands beside Osi, Thobon Sapclaw a little north-west of them, where the recording met him. Suma Mossmane's moss grows around Elderwild, later in this guide; Thobon Sapclaw's amulets come from the harpies at the Shrine of Aviana, also later in this guide, and you bring both back here then.
accept|Meet the Elders|qid=91697|npc=Osi Mistpaw|map=Mount Hyjal|mapid=2482|x=21|y=80.1|note=Meet the Elders
complete|Meet the Elders|qid=91697|map=Mount Hyjal|mapid=2482|x=21.6|y=79.3|note=Talk to Elder Pinespeaker; Talk to Elder Mistpaw
turnin|Meet the Elders|qid=91697|npc=Elder Mistpaw|map=Mount Hyjal|mapid=2482|x=21.6|y=79
accept|Deal Dread to Deadwood|qid=93826|npc=Elder Mistpaw|map=Mount Hyjal|mapid=2482|x=21.6|y=79|note=Deal Dread to Deadwood: on your way back here later; keep it
accept|Barkbound Blessings|qid=93825|npc=Suma Mossmane|map=Mount Hyjal|mapid=2482|x=20.8|y=79.8|note=Suma Mossmane: Barkbound Blessings
accept|Windswept Wards|qid=93827|npc=Thobon Sapclaw|map=Mount Hyjal|mapid=2482|x=20.6|y=78.8|note=Thobon Sapclaw: Windswept Wards
turnin|The Western Post|qid=91881|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|factionOnly=Alliance|note=North up the valley to Elderwild, where the Alliance outpost (Sefira Everbright, Hnaz Blunderflame) and the Horde's (Zet'gan, Ortak Lomgok) stand next to each other.
turnin|The Western Post|qid=94782|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.9|y=54.9|factionOnly=Horde|note=North up the valley to Elderwild, where the Horde outpost (Zet'gan, Ortak Lomgok, Kal'tinzan) and the Alliance's stand next to each other.
turnin|Farsight Guided|qid=96830|npc=Ortak Lomgok|map=Mount Hyjal|mapid=2482|x=12.9|y=52.7|factionOnly=Horde
accept|Blight No More|qid=92449|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|note=The two outposts of Elderwild. Blight No More|factionOnly=Alliance
accept|Feathers in Flight|qid=95027|npc=Hnaz Blunderflame|map=Mount Hyjal|mapid=2482|x=15.6|y=50.2|note=Hnaz Blunderflame: Feathers in Flight|factionOnly=Alliance
accept|Blight No More|qid=95026|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.8|y=54.6|note=Blight No More|factionOnly=Horde
accept|Feathers in Flight|qid=92609|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.8|y=54.6|note=Feathers in Flight|factionOnly=Horde
accept|Herbs for the Bruised and Weary|qid=96616|npc=Ortak Lomgok|map=Mount Hyjal|mapid=2482|x=12.9|y=52.7|note=Ortak Lomgok: Herbs for the Bruised and Weary, on the way back from Mourning's Rest|factionOnly=Horde
accept|Final Death|qid=92591|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|factionOnly=Alliance|note=Final Death's Scourge Reanimator is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through Mourning's Rest.
accept|Final Death|qid=92592|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.9|y=54.9|factionOnly=Horde|note=Final Death's Scourge Reanimator is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through Mourning's Rest.
accept|Final Death|qid=92591|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|factionOnly=Alliance|note=A group choice at your level: the Scourge Reanimator that answers Final Death's bone pile is level 59-60.
accept|Final Death|qid=92592|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.9|y=54.9|factionOnly=Horde|note=A group choice at your level: the Scourge Reanimator that answers Final Death's bone pile is level 59-60.
complete|Barkbound Blessings|qid=93825|map=Mount Hyjal|mapid=2482|x=16|y=51.9|note=The moss for Suma Mossmane grows around Elderwild: by the outposts and on the slopes north of them. Collect 12 Moonveil Moss
accept|Eyes of the Watchers|qid=90865|npc=Eluneth|map=Mount Hyjal|mapid=2482|x=18.6|y=62|note=South-east to Eluneth on the slope above Mourning's Rest. Eluneth: Eyes of the Watchers
complete|Feathers in Flight|qid=95027|map=Mount Hyjal|mapid=2482|x=28.9|y=81|note=The Hyjal Owls roost on the slopes between Eluneth and Barkskin Burrow: their feathers are for Elderwild. Careful: Death Wailers (61, rare elites) drift over the western slopes: give them a wide berth. Careful: Grimroot, an elite treant (level 60), walks the slopes beside Eluneth. He leaves you alone unless you hit him: don't, and pull the owls away from his path. Collect 9 Hyjal Owl Feather from Hyjal Owl Nest|factionOnly=Alliance
complete|Feathers in Flight|qid=92609|map=Mount Hyjal|mapid=2482|x=28.9|y=81|note=Collect 9 Hyjal Owl Feather from Hyjal Owl Nest|factionOnly=Horde
accept|Disturbed Grave|qid=90702|npc=Unmarked Grave|map=Mount Hyjal|mapid=2482|x=22.4|y=48.7|why=Starts at an object: Unmarked Grave|note=At the northern end of Mourning's Rest: something has dug up the grave. The Fleshflay Raveners around it carry what was taken. Disturbed Grave|factionOnly=Alliance
complete|Blight No More|qid=92449|map=Mount Hyjal|mapid=2482|x=23.6|y=52.9|note=The Scourge hold the ruins of Mourning's Rest, east of Elderwild: Fleshflay Raveners and Forgotten Soldiers everywhere, Eternal Sentries among them. Careful: Death Wailers (61, rare elites) drift over Mourning's Rest: keep out of their way. Careful: Grimroot, the elite treant (level 60), walks the slopes on the way in. He leaves you alone unless you hit him: give him room. Kill 3 Forgotten Soldier; Kill 12 Fleshflay Ravener|factionOnly=Alliance
complete|Blight No More|qid=95026|map=Mount Hyjal|mapid=2482|x=21.2|y=58.3|note=Kill 3 Forgotten Soldier; Kill 12 Fleshflay Ravener|factionOnly=Horde
complete|Eyes of the Watchers|qid=90865|map=Mount Hyjal|mapid=2482|x=22.9|y=46|note=Collect 8 Watcher's Eye from Eternal Sentry
complete|Disturbed Grave|qid=90702|map=Mount Hyjal|mapid=2482|x=23.4|y=49.7|note=Collect Ring of the Fallen Soldier from Fleshflay Ravener|factionOnly=Alliance
complete|Final Death|qid=92591|map=Mount Hyjal|mapid=2482|x=28|y=57.7|note=Burn the bone pile at the south-eastern end of Mourning's Rest with the Survivor's Torch: the Scourge Reanimator that answers carries the amulet. Careful: the Scourge Reanimator is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared. Collect Reanimator's Amulet from Scourge Reanimator|factionOnly=Alliance
complete|Final Death|qid=92591|map=Mount Hyjal|mapid=2482|x=28|y=57.7|note=A group choice below level 58: the Scourge Reanimator that answers the burnt bone pile is level 59-60. Grouping up is advised; alone, this guide comes back past the pile later. Collect Reanimator's Amulet from Scourge Reanimator|factionOnly=Alliance
turnin|Eyes of the Watchers|qid=90865|npc=Eluneth|map=Mount Hyjal|mapid=2482|x=18.6|y=62|note=Back to Eluneth, then the ghostly Veteran of the Third War on your way west. He doesn't keep to one spot: players have met him anywhere in Mourning's Rest from its western edge (20,60) north-east to about 25,51, so if he isn't at the arrow, look along that line.
accept|Anywhere But Here|qid=92100|npc=Veteran of the Third War|map=Mount Hyjal|mapid=2482|x=21.6|y=57.5|note=Veteran of the Third War: Anywhere But Here
complete|Herbs for the Bruised and Weary|qid=96616|map=Mount Hyjal|mapid=2482|x=27.4|y=43.8|note=North-east up the slope from the veteran, north of Mourning's Rest: Ortak Lomgok's silphium grows in the meadows there, where the Horde players in our recordings picked it. Then ride west to Elderwild. Careful: Death Wailers (61, rare elites) drift over these slopes: keep out of their way. Collect 12 Hyjal Silphium|factionOnly=Horde
turnin|Feathers in Flight|qid=95027|npc=Hnaz Blunderflame|map=Mount Hyjal|mapid=2482|x=15.6|y=50.2|factionOnly=Alliance|note=West to the Alliance outpost.
turnin|Blight No More|qid=92449|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|factionOnly=Alliance
turnin|Disturbed Grave|qid=90702|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|factionOnly=Alliance
accept|More Work?|qid=90750|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|note=Sefira Everbright: More Work?|factionOnly=Alliance
turnin|Final Death|qid=92591|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|factionOnly=Alliance
accept|To the Summit of Eternity|qid=91688|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|note=To the Summit of Eternity: for Thisalee Crow, later in this guide; keep it|factionOnly=Alliance
complete|More Work?|qid=90750|map=Mount Hyjal|mapid=2482|x=15.1|y=51.5|note=The worker Sefira Everbright means is a peasant just north of her; Daythor Brellan stands between them. Talk to Peasant|factionOnly=Alliance
turnin|More Work?|qid=90750|npc=Daythor Brellan|map=Mount Hyjal|mapid=2482|x=15.4|y=52|factionOnly=Alliance
accept|More of the Same|qid=95218|npc=Daythor Brellan|map=Mount Hyjal|mapid=2482|x=15.4|y=52|note=More of the Same|factionOnly=Alliance
turnin|More of the Same|qid=95218|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|factionOnly=Alliance
accept|Belle's Ring|qid=94832|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|note=Belle's Ring|factionOnly=Alliance
turnin|Belle's Ring|qid=94832|npc=Daythor Brellan|map=Mount Hyjal|mapid=2482|x=15.4|y=52|factionOnly=Alliance
accept|Belle's Ring|qid=96077|npc=Daythor Brellan|map=Mount Hyjal|mapid=2482|x=15.4|y=52|note=Belle's Ring: Michelle Belle at the Lion's Pride Inn in Goldshire; take it only if you'll pass by|factionOnly=Alliance
turnin|Blight No More|qid=95026|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.8|y=54.6|factionOnly=Horde|note=West to the Horde outpost: Zet'gan, then Ortak Lomgok and Kal'tinzan beside him.
turnin|Feathers in Flight|qid=92609|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.8|y=54.6|factionOnly=Horde
accept|Flags of Our Forebears|qid=91794|npc=Kal'tinzan|map=Mount Hyjal|mapid=2482|x=13.7|y=53.1|note=Kal'tinzan: Flags of Our Forebears: the flag and the heraldry are in Dae'gun, later in this guide; keep it|factionOnly=Horde
turnin|Herbs for the Bruised and Weary|qid=96616|npc=Ortak Lomgok|map=Mount Hyjal|mapid=2482|x=12.9|y=52.7|factionOnly=Horde
accept|A Rest Without Pain|qid=96622|npc=Ortak Lomgok|map=Mount Hyjal|mapid=2482|x=12.9|y=52.7|note=A Rest Without Pain|factionOnly=Horde
complete|A Rest Without Pain|qid=96622|map=Mount Hyjal|mapid=2482|x=11.9|y=48.6|note=Ortak Lomgok's poultice is for two of the outpost's wounded: Maruke lies at the north end of Elderwild, Enho Runehoof just south of Ortak Lomgok. Talk to Maruke; Talk to Enho Runehoof|factionOnly=Horde
turnin|A Rest Without Pain|qid=96622|npc=Ortak Lomgok|map=Mount Hyjal|mapid=2482|x=12.9|y=52.9|factionOnly=Horde
accept|Head Scratcher|qid=92446|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.8|y=54.6|factionOnly=Horde|note=Head Scratcher is elite (level 60 in our data): grouping up is advised. Zet'gan's rabbit carcass lures him out in the woods by the Deadwood camps south-east of here, on part 3's way back to Barkskin Burrow; his claws come back here at the end of this guide.
turnin|Anywhere But Here|qid=92100|npc=Embroidered Scabbard|map=Mount Hyjal|mapid=2482|x=8.8|y=46.5|note=The veteran's spirit appears only once the scabbard is used.
accept|Battle Recall|qid=96550|npc=Embroidered Scabbard|map=Mount Hyjal|mapid=2482|x=8.8|y=46.5|why=Starts at an object: Embroidered Scabbard|note=Battle Recall
note|Use Embroidered Scabbard|map=Mount Hyjal|mapid=2482|x=8.8|y=46.5
note|Talk to Veteran of the Third War|map=Mount Hyjal|mapid=2482|x=8.8|y=46.5
turnin|Battle Recall|qid=96550|npc=Veteran of the Third War|map=Mount Hyjal|mapid=2482|x=8.8|y=46.5
accept|Kits and Cats|qid=93615|npc=Shalla'kal|map=Mount Hyjal|mapid=2482|x=31.3|y=50.2|note=East past Mourning's Rest into the Cradle of Tranquility: Shalla'kal, the great cat, waits by the path, and Galvinquam Leafsyre rests in the ruins just south of her. Shalla'kal: Kits and Cats
accept|Sacred Refreshment|qid=96979|npc=Galvinquam Leafsyre|map=Mount Hyjal|mapid=2482|x=32.9|y=54.3|note=Galvinquam Leafsyre: Sacred Refreshment
accept|Past Wing and Claw|qid=96145|npc=Lisbael Highfeather|map=Mount Hyjal|mapid=2482|x=42|y=52.1|note=East across the Cradle to Lisbael Highfeather. Past Wing and Claw: for Phoebe Highfeather, later in this guide; keep it
turnin|Heading Up the Mountain|qid=96931|npc=Jereman|map=Mount Hyjal|mapid=2482|x=41.6|y=45.9|note=North to the old bridge over the Cradle: touch the crow effigy on it and Jereman, the crow wild god, appears.
accept|The Balance of Life and Death|qid=96939|npc=Jereman|map=Mount Hyjal|mapid=2482|x=41.6|y=45.9|note=The Balance of Life and Death
accept|Violent Venison|qid=96978|npc=Jereman|map=Mount Hyjal|mapid=2482|x=41.6|y=45.9|note=Violent Venison
note|Use Galvinquam's Drinking Gourd|map=Mount Hyjal|mapid=2482|x=41.6|y=44.6
complete|Sacred Refreshment|qid=96979|map=Mount Hyjal|mapid=2482|x=41.6|y=44.6|note=fill the gourd
complete|Kits and Cats|qid=93615|map=Mount Hyjal|mapid=2482|x=38.5|y=47.3|note=Talk to Solstice
accept|Area Denial Skunks|qid=92015|npc=Johun "Punchy" Dillas|map=Mount Hyjal|mapid=2482|x=43.9|y=38.2|note=North to Johun "Punchy" Dillas and his crates. Drive the skunks out from behind the crates without attacking them. Area Denial Skunks|factionOnly=Alliance
complete|Area Denial Skunks|qid=92015|map=Mount Hyjal|mapid=2482|x=43.4|y=36.6|note=Skunks repelled|factionOnly=Alliance
turnin|Area Denial Skunks|qid=92015|npc=Johun "Punchy" Dillas|map=Mount Hyjal|mapid=2482|x=43.6|y=36.3|factionOnly=Alliance
accept|Fox Hole|qid=92014|npc=Johun "Punchy" Dillas|map=Mount Hyjal|mapid=2482|x=43.6|y=36.3|note=Fox Hole|factionOnly=Alliance
complete|Kits and Cats|qid=93615|map=Mount Hyjal|mapid=2482|x=41.4|y=36.4|note=Brie, the second kitten, plays just west of Johun "Punchy" Dillas's camp. Talk to Brie
complete|Fox Hole|qid=92014|map=Mount Hyjal|mapid=2482|x=42.5|y=35|note=The Rustleaf Foxes are thick in the woods around Johun "Punchy" Dillas's camp. Careful: Jezerelle the Swaying (61, rare) walks the woods north of the camp, and a Bannerwing Survivor (60, rare) can turn up there too: leave them be. Collect 9 Rustleaf Fox Tail from Rustleaf Fox|factionOnly=Alliance
turnin|Fox Hole|qid=92014|npc=Johun "Punchy" Dillas|map=Mount Hyjal|mapid=2482|x=43.6|y=36.3|factionOnly=Alliance
accept|Resupply|qid=96992|npc=Johun "Punchy" Dillas|map=Mount Hyjal|mapid=2482|x=43.6|y=36.3|note=Resupply|factionOnly=Alliance
turnin|Violent Venison|qid=96978|npc=Kala'th|map=Mount Hyjal|mapid=2482|x=28.6|y=43.1|note=West across the Cradle to Kala'th, another of the wild gods.
accept|Prey and Predator|qid=93617|npc=Kala'th|map=Mount Hyjal|mapid=2482|x=28.6|y=43.1|note=Prey and Predator
complete|Resupply|qid=96992|map=Mount Hyjal|mapid=2482|x=33.9|y=48.2|note=The burnt buildings stand in the meadows east of Kala'th: the nails and brackets lie among the rubble. Collect 30 Nail; Collect 6 Metal Bracket|factionOnly=Alliance
complete|Prey and Predator|qid=93617|map=Mount Hyjal|mapid=2482|x=35.2|y=41.8|note=The Predatory Hyjal Stags roam the same meadows, east of Kala'th. Careful: Spectral Frostwyrms (61, elites) circle over the western meadows: keep out from under them. Kill 6 Predatory Hyjal Stag
turnin|Prey and Predator|qid=93617|npc=Kala'th|map=Mount Hyjal|mapid=2482|x=28.6|y=43.1
turnin|The Balance of Life and Death|qid=96939|npc=Marrosis|map=Mount Hyjal|mapid=2482|x=27|y=50.2|note=South to Marrosis, another wild god, at Mourning's Rest's eastern edge.
accept|Stolen Life|qid=92317|npc=Marrosis|map=Mount Hyjal|mapid=2482|x=27|y=50.2|note=Stolen Life: for Ketharas, later in this guide; keep it
accept|Bone Sweet Bone|qid=96957|npc=Marrosis|map=Mount Hyjal|mapid=2482|x=27|y=50.2|note=Bone Sweet Bone
complete|Bone Sweet Bone|qid=96957|map=Mount Hyjal|mapid=2482|x=25.4|y=53.5|note=The sun-bleached bones lie all over Mourning's Rest; the Fleshflay Raveners there carry the drop of stolen life. Careful: Death Wailers (61, rare elites) drift over Mourning's Rest: keep out of their way. Spectral Frostwyrms (61, elites) circle over the meadows around it: keep out from under them. Collect 20 Sun-Bleached Bone
complete|Stolen Life|qid=92317|map=Mount Hyjal|mapid=2482|x=25|y=52.1|note=Collect Drop of Stolen Life from Fleshflay Ravener
complete|Final Death|qid=92591|map=Mount Hyjal|mapid=2482|x=28|y=57.7|note=Burn the bone pile at the south-eastern end of Mourning's Rest with the Survivor's Torch: the Scourge Reanimator that answers carries the amulet. The hand-in waits for the ride back to Elderwild at the end of this guide. Careful: the Scourge Reanimator is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared. Collect Reanimator's Amulet from Scourge Reanimator|factionOnly=Alliance
complete|Final Death|qid=92592|map=Mount Hyjal|mapid=2482|x=28|y=57.7|note=Collect Reanimator's Amulet from Scourge Reanimator|factionOnly=Horde
complete|Final Death|qid=92591|map=Mount Hyjal|mapid=2482|x=28|y=57.7|note=A group choice below level 58: the Scourge Reanimator that answers the burnt bone pile is level 59-60. Grouping up is advised. The hand-in waits for the ride back to Elderwild at the end of this guide. Collect Reanimator's Amulet from Scourge Reanimator|factionOnly=Alliance
complete|Final Death|qid=92592|map=Mount Hyjal|mapid=2482|x=28|y=57.7|note=A group choice below level 58: the Scourge Reanimator that answers the burnt bone pile is level 59-60. Grouping up is advised. Zet'gan takes the amulet on the ride back to Elderwild at the end of this guide. Collect Reanimator's Amulet from Scourge Reanimator|factionOnly=Horde
turnin|Bone Sweet Bone|qid=96957|npc=Marrosis|map=Mount Hyjal|mapid=2482|x=27|y=50.2
complete|Kits and Cats|qid=93615|map=Mount Hyjal|mapid=2482|x=27|y=61.9|note=The last kitten, Whisperfur, plays at the southern end of Mourning's Rest. Talk to Whisperfur
turnin|Kits and Cats|qid=93615|npc=Shalla'kal|map=Mount Hyjal|mapid=2482|x=31.4|y=50.5|note=North to Shalla'kal, then Galvinquam Leafsyre in the ruins south of her.
turnin|Sacred Refreshment|qid=96979|npc=Galvinquam Leafsyre|map=Mount Hyjal|mapid=2482|x=32.9|y=54.3
accept|Fetid Corruption|qid=96296|npc=Corrupted Growth|map=Mount Hyjal|mapid=2482|x=48.4|y=56.4|why=Starts at an object: Corrupted Growth|note=East from the Cradle towards the Shrine of Aviana, where the Wormwing harpies nest: a corrupted growth on the shrine's western slope starts a quest for Phoebe Highfeather. Fetid Corruption
complete|Fetid Corruption|qid=96296|map=Mount Hyjal|mapid=2482|x=52.6|y=60.3|note=Corrupted Growth: remove the corrupted knots on the trees just north-west of the shrine, on your way
turnin|Taking to New Heights|qid=92171|npc=Skylord Omnuron|map=Mount Hyjal|mapid=2482|x=54.2|y=63.8|note=Skylord Omnuron and Phoebe Highfeather stand together at the Shrine of Aviana.
accept|A Bit of the Sky|qid=92500|npc=Skylord Omnuron|map=Mount Hyjal|mapid=2482|x=54.2|y=63.8|note=A Bit of the Sky: for Ketharas, later in this guide
turnin|Past Wing and Claw|qid=96145|npc=Phoebe Highfeather|map=Mount Hyjal|mapid=2482|x=54.4|y=63.8
turnin|Fetid Corruption|qid=96296|npc=Phoebe Highfeather|map=Mount Hyjal|mapid=2482|x=54.4|y=63.8
accept|Spear of the Skylord|qid=91883|npc=Skylord Omnuron|map=Mount Hyjal|mapid=2482|x=54.2|y=63.8|note=Skylord Omnuron: Spear of the Skylord
accept|Highfeather Helper|qid=92147|npc=Phoebe Highfeather|map=Mount Hyjal|mapid=2482|x=54.4|y=63.8|note=Phoebe Highfeather: Highfeather Helper
accept|Tarnished Treasures|qid=96252|npc=Phoebe Highfeather|map=Mount Hyjal|mapid=2482|x=54.4|y=63.8|note=Tarnished Treasures
complete|Highfeather Helper|qid=92147|map=Mount Hyjal|mapid=2482|x=54.3|y=63.8|note=The Wormwing harpies nest on the slopes north-west of the shrine. They drop the pinfeathers and Thobon Sapclaw's amulets; the bangles lie in their nests, the Jewel of the Horizon in a nest on the western slope, and Zarrat Wormwing, who has Omnuron's spear, is among them. The corrupted knots grow on the trees just north-west of the shrine. Collect 18 Wormwing Pinfeather from Zarrat Wormwing
complete|Windswept Wards|qid=93827|map=Mount Hyjal|mapid=2482|x=54.3|y=63.8|note=Collect 16 Enchanted Harpy Amulet from Zarrat Wormwing
complete|Tarnished Treasures|qid=96252|map=Mount Hyjal|mapid=2482|x=53|y=60.4|note=Collect 8 Tarnished Highfeather Bangle
complete|A Bit of the Sky|qid=92500|map=Mount Hyjal|mapid=2482|x=47.7|y=59.4|note=Collect The Jewel of the Horizon
complete|Spear of the Skylord|qid=91883|map=Mount Hyjal|mapid=2482|x=47.9|y=59.6|note=Collect Omnuron's Spear from Zarrat Wormwing
turnin|Spear of the Skylord|qid=91883|npc=Skylord Omnuron|map=Mount Hyjal|mapid=2482|x=54.2|y=63.8
turnin|Highfeather Helper|qid=92147|npc=Phoebe Highfeather|map=Mount Hyjal|mapid=2482|x=54.4|y=63.8
turnin|Tarnished Treasures|qid=96252|npc=Phoebe Highfeather|map=Mount Hyjal|mapid=2482|x=54.4|y=63.8
goto|the mouth of the valley up into Malorne's Retreat|map=Mount Hyjal|mapid=2482|x=36.1|y=75.4|radius=30|note=The Deadwood camps fill Malorne's Retreat, a sunken valley whose northern end runs in under the cliffs: there is no way down into it from Mourning's Rest. Go round to the valley's mouth in the south-east and follow it west, then north up into the camps, as players do.
goto|Malorne's Retreat|map=Mount Hyjal|mapid=2482|x=23.9|y=66.5|radius=30
complete|Deal Dread to Deadwood|qid=93826|map=Mount Hyjal|mapid=2482|x=33.1|y=69.8|note=South-west back towards Barkskin Burrow: the Deadwood camps on the slopes east of the burrow hold the Totemics and Fel-Tenders. An elite named Head Scratcher (level 60) may roam the camps' eastern end. Kill 8 Deadwood Totemic; Kill 8 Deadwood Fel-Tender
complete|Head Scratcher|qid=92446|map=Mount Hyjal|mapid=2482|x=35.4|y=71.3|note=Head Scratcher is elite (level 60 in our data): grouping up is advised. Put Zet'gan's rabbit carcass down in the woods at the camps' eastern end, where the Horde players in our recordings fought him, and take his claws. Collect Head Scratcher's Scratchers from Head Scratcher|factionOnly=Horde
turnin|Deal Dread to Deadwood|qid=93826|npc=Elder Pinespeaker|map=Mount Hyjal|mapid=2482|x=21.6|y=79.3|note=Into the burrow for the elders, Suma Mossmane and Thobon Sapclaw.
turnin|Barkbound Blessings|qid=93825|npc=Suma Mossmane|map=Mount Hyjal|mapid=2482|x=20.8|y=79.8
turnin|Windswept Wards|qid=93827|npc=Thobon Sapclaw|map=Mount Hyjal|mapid=2482|x=20.6|y=78.8
accept|Trail Assist|qid=96991|npc=Galvinquam Leafsyre|map=Mount Hyjal|mapid=2482|x=32.9|y=54.3|note=North-east into the Cradle of Tranquility: Galvinquam Leafsyre rests in the ruins south of Shalla'kal, on your way. Trail Assist: for Marn Euhorn at the Summit of Eternity, later in this guide
accept|A Clever Creature|qid=96964|npc=Jereman|map=Mount Hyjal|mapid=2482|x=41.6|y=45.9|note=On to the old bridge over the Cradle: touch the crow effigy on it and Jereman appears again. A Clever Creature: for Renalard in Dae'gun, just ahead
turnin|Resupply|qid=96992|npc=Johun "Punchy" Dillas|map=Mount Hyjal|mapid=2482|x=43.9|y=38.2|factionOnly=Alliance|note=North-east across the Cradle to Johun "Punchy" Dillas's camp at the edge of Dae'gun.
accept|Avalanche of Corruption|qid=92593|npc=Johun "Punchy" Dillas|map=Mount Hyjal|mapid=2482|x=43.9|y=38.2|note=Avalanche of Corruption|factionOnly=Alliance
accept|Siphoned Ephemeral Essence|qid=92960|npc=Elaena Moonwhisper|map=Mount Hyjal|mapid=2482|x=43.6|y=32.3|note=Into Dae'gun, north of the Cradle: the ruins of a Horde base, now held by demons. Elaena Moonwhisper and Witherbeard camp at its western edge; Yashiro, a blademaster, waits a little east of them. Doomguards (elites, levels 58-59) walk among the demons: pull carefully. Elaena Moonwhisper: Siphoned Ephemeral Essence
accept|Stemming the Demon Tide|qid=95793|npc=Witherbeard|map=Mount Hyjal|mapid=2482|x=43.6|y=32.2|note=Witherbeard: Stemming the Demon Tide
accept|Blademaster's Bonfires|qid=96959|npc=Yashiro|map=Mount Hyjal|mapid=2482|x=49.2|y=32.7|note=Yashiro: Blademaster's Bonfires
accept|Maerion's Misery|qid=97009|npc=Maerion Thaelemaches|map=Mount Hyjal|mapid=2482|x=63.2|y=25.8|note=North-east to Maerion Thaelemaches at the northern ruins of Dae'gun: take Maerion's Misery so the Defiling Hounds drop their spikes while you work the other errands here. Careful: Legion Hulks (60, rare elites) stomp through Dae'gun's camps, and Doomguard Xarkul, an elite (level 61), walks this corner: give them room. Maerion Thaelemaches: Maerion's Misery
turnin|A Clever Creature|qid=96964|npc=Renalard|map=Mount Hyjal|mapid=2482|x=59.9|y=49.3|note=South-east across Dae'gun to Renalard, the wild god, indoors at its south-eastern edge.
accept|Ashes of the Legion Ascent|qid=92335|npc=Renalard|map=Mount Hyjal|mapid=2482|x=59.9|y=49.3|note=Ashes of the Legion Ascent: for Ketharas, later in this guide
accept|To Outfox a Demon|qid=96971|npc=Renalard|map=Mount Hyjal|mapid=2482|x=59.9|y=49.3|note=To Outfox a Demon
complete|Stemming the Demon Tide|qid=95793|map=Mount Hyjal|mapid=2482|x=50.9|y=36.4|note=Work west back through Dae'gun: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it. Light the two bonfires on your way, scout the Horde tower in the middle, take Azgalor's ashes west of the tower, and pick up the abandoned supplies, a few just north-west of Renalard and the rest in the western half: Renalard's tuft of fur, used on a demon, distracts it while you take them. Horde: the demons here also drop the Scraps of Horde Heraldry for Kal'tinzan, the old Horde Flag stands in the camp north of the south bonfire, and the Troll Remains at the camp's eastern edge start Tribal Colors. Careful: Legion Hulks (60, rare elites) stomp through Dae'gun's camps: give them room. Jezerelle the Swaying (61, rare) walks the camp north of the south bonfire: keep away from her. Careful: Doomguards (elites, 58-59) stand among the demons, and Doomguard Xarkul (elite, 61) walks the camp: pull the hounds and sentinels to you, away from them. Kill 12 Felguard Sentinel
complete|Siphoned Ephemeral Essence|qid=92960|map=Mount Hyjal|mapid=2482|x=61.8|y=31.8|note=Collect 6 Ephemeral Essence from Defiling Hound
complete|Maerion's Misery|qid=97009|map=Mount Hyjal|mapid=2482|x=64.4|y=35.4|note=Collect 12 Felhound Spike from Defiling Hound
complete|Rubble Rummage|qid=92011|map=Mount Hyjal|mapid=2482|x=51.5|y=37|note=Collect 5 Frayed Wire; Collect 5 Calcified Excrement; Collect 5 Warped Metal Scrap
complete|Blademaster's Bonfires|qid=96959|map=Mount Hyjal|mapid=2482|x=54.8|y=40|note=Click Southeast Bonfire: light it; Click South Bonfire: light it
complete|Avalanche of Corruption|qid=92593|map=Mount Hyjal|mapid=2482|x=53.7|y=33.5|note=Dae'gun Horde Tower scouted: scout the Horde tower|factionOnly=Alliance
complete|To Outfox a Demon|qid=96971|map=Mount Hyjal|mapid=2482|x=50.2|y=37|note=Collect 8 Abandoned Supplies
complete|Ashes of the Legion Ascent|qid=92335|map=Mount Hyjal|mapid=2482|x=49.5|y=34.6|note=Collect Azgalor's Ashes
complete|Flags of Our Forebears|qid=91794|map=Mount Hyjal|mapid=2482|x=50.9|y=36.4|note=Collect 3 Scrap of Horde Heraldry from Felguard Sentinel; Collect Horde Flag|factionOnly=Horde
accept|Tribal Colors|qid=96998|npc=Troll Remains|map=Mount Hyjal|mapid=2482|x=61.6|y=41.5|why=Starts at an object: Troll Remains|note=Troll Remains: Tribal Colors, for Zet'gan in Elderwild; keep it|factionOnly=Horde
turnin|Siphoned Ephemeral Essence|qid=92960|npc=Elaena Moonwhisper|map=Mount Hyjal|mapid=2482|x=43.6|y=32.3
turnin|Stemming the Demon Tide|qid=95793|npc=Witherbeard|map=Mount Hyjal|mapid=2482|x=43.6|y=32.2
turnin|Blademaster's Bonfires|qid=96959|npc=Yashiro|map=Mount Hyjal|mapid=2482|x=49.2|y=32.7
accept|Drawing Down the Malevolent|qid=96003|npc=Elaena Moonwhisper|map=Mount Hyjal|mapid=2482|x=43.6|y=32.3|note=Bethra'zel the Feeble and Mazzogore are level 60 elites until Elaena Moonwhisper's eye drains them: drain each one first, then fight it. Drained, they are no longer elite and you can take them alone; players in our recordings killed both once drained.
turnin|Avalanche of Corruption|qid=92593|npc=Johun "Punchy" Dillas|map=Mount Hyjal|mapid=2482|x=43.6|y=36.3|factionOnly=Alliance
complete|Drawing Down the Malevolent|qid=96003|map=Mount Hyjal|mapid=2482|x=58.6|y=32.3|note=Bethra'zel the Feeble and Mazzogore are level 60 elites until Bethra'zel the Feeble is drained. Doomguard Xarkul, a level 61 elite, patrols this corner of Dae'gun. Legion Hulks (level 60 rare elites) roam Dae'gun's camps. Use Eye of Endless Influence; Kill Bethra'zel the Feeble
complete|Maerion's Misery|qid=97009|map=Mount Hyjal|mapid=2482|x=64.4|y=35.4|note=North-east back to Maerion Thaelemaches, in the corner of Dae'gun where Bethra'zel the Feeble stands: the Defiling Hounds around him drop any spikes you still need. Careful: Legion Hulks (60, rare elites) stomp through Dae'gun's camps, and Doomguard Xarkul, an elite (level 61), walks this corner: give them room. Collect 12 Felhound Spike from Defiling Hound
turnin|Maerion's Misery|qid=97009|npc=Maerion Thaelemaches|map=Mount Hyjal|mapid=2482|x=63.2|y=25.9
complete|Drawing Down the Malevolent|qid=96003|map=Mount Hyjal|mapid=2482|x=51.9|y=37.9|note=South-west to Mazzogore the Weak, in the middle of Dae'gun: drain him with the eye first, as Bethra'zel the Feeble, then kill him. Undrained, he is a level 60 elite. Careful: Doomguards (elites, 58-59) stand around him: pull him out to you. Kill Mazzogore: Mazzogore the Weak
turnin|Drawing Down the Malevolent|qid=96003|npc=Elaena Moonwhisper|map=Mount Hyjal|mapid=2482|x=43.6|y=32.3
accept|As the Crow Flies|qid=96025|npc=Elaena Moonwhisper|map=Mount Hyjal|mapid=2482|x=43.6|y=32.3|note=As the Crow Flies: for Thisalee Crow at the Summit
turnin|To Outfox a Demon|qid=96971|npc=Renalard|map=Mount Hyjal|mapid=2482|x=59.9|y=49.3|note=South-east to Renalard.
note|Get the flight path at Summit of Eternity|npc=Fayran Elthas|map=Mount Hyjal|mapid=2482|x=68.7|y=44.1|note=East up to the Summit of Eternity, the druids' camp. Fayran Elthas, the flight master, stands at its north end; Marn Euhorn, Toron Rockhoof and Thisalee Crow along the path south; Tiala Whitemane indoors next to Thisalee; Sebelia, the innkeeper, at the south-east end.
turnin|Trail Assist|qid=96991|npc=Marn Euhorn|map=Mount Hyjal|mapid=2482|x=68.3|y=46.7
accept|Mending Communications|qid=93197|npc=Sebelia|map=Mount Hyjal|mapid=2482|x=70.8|y=51.4|note=Sebelia: Mending Communications: for Innkeeper Vizzie in Everlook, at the end
home|Summit of Eternity|npc=Sebelia|map=Mount Hyjal|mapid=2482|x=70.8|y=51.4
turnin|To the Summit of Eternity|qid=91688|npc=Thisalee Crow|map=Mount Hyjal|mapid=2482|x=68.9|y=50|factionOnly=Alliance
turnin|As the Crow Flies|qid=96025|npc=Thisalee Crow|map=Mount Hyjal|mapid=2482|x=68.9|y=50|note=Thisalee Crow, at the Summit, for Elaena Moonwhisper's message.
accept|Cleansing Winds|qid=92017|npc=Marn Euhorn|map=Mount Hyjal|mapid=2482|x=68.3|y=46.7|note=A group stop: the Blackthorne camps north-east of the Summit hold elite Outrunners, Priests and a Courier (60) as often as the Cultists and Adepts, with Ve'han Talongrasp (60, elite) in the middle and Ghansurok (61, elite) on the ridge. Grouping up is encouraged, look for people to do it with. Skip these if you are alone. Marn Euhorn: Cleansing Winds
accept|Twisted Tools|qid=92533|npc=Toron Rockhoof|map=Mount Hyjal|mapid=2482|x=68.8|y=47.4|note=Toron Rockhoof: Twisted Tools
accept|Cult Closure|qid=93584|npc=Thisalee Crow|map=Mount Hyjal|mapid=2482|x=68.9|y=50|note=Thisalee Crow: Cult Closure
accept|A Thorn in the Paw|qid=93407|npc=Tiala Whitemane|map=Mount Hyjal|mapid=2482|x=68.8|y=50.6|note=Tiala Whitemane: A Thorn in the Paw
fly|Tainted Foothills|note=Fly down to Bluebell for Kaylaena Springwhisper and Ketharas.
turnin|Rubble Rummage|qid=92011|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60|y=61.4|note=North to the workshop. Turn the two gears and connect the two battery terminals on both sides of her glaive thrower. Ghansurok, the elite chimaera (level 61), prowls around the workshop: watch for him while you work.
accept|Siegecraft|qid=92328|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60|y=61.4|note=Siegecraft
complete|Siegecraft|qid=92328|map=Mount Hyjal|mapid=2482|x=60.6|y=61.2
turnin|Siegecraft|qid=92328|npc=Kaylaena Springwhisper|map=Mount Hyjal|mapid=2482|x=60|y=61.4
turnin|Stolen Life|qid=92317|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=South-east to the Hermit's Abode with what the wild gods and Omnuron gave you. Ketharas: Stolen Life
turnin|Ashes of the Legion Ascent|qid=92335|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=Ashes of the Legion Ascent
turnin|A Bit of the Sky|qid=92500|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7|note=A Bit of the Sky
accept|The Staff of the Mountain|qid=90647|npc=Ketharas|map=Mount Hyjal|mapid=2482|x=73.3|y=81.7
note|Abandon Final Death|factionOnly=Alliance|note=Still under 58 after the second pass through Mourning's Rest? Abandon Final Death: the route doesn't come back for it.
note|Abandon Final Death|factionOnly=Horde|note=Still under 58 after the second pass through Mourning's Rest? Abandon Final Death: the route doesn't come back for it.
turnin|Flags of Our Forebears|qid=91794|npc=Kal'tinzan|map=Mount Hyjal|mapid=2482|x=13.7|y=53.1|factionOnly=Horde|note=Horde: ride west across the foothills and north up the valley to Elderwild, about four minutes, for Kal'tinzan's flags, Zet'gan's amulet and his war paint wrap, then back up to the Summit.
turnin|Tribal Colors|qid=96998|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.8|y=54.6|factionOnly=Horde
accept|Wrap Return|qid=96999|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.8|y=54.6|note=Zet'gan: Wrap Return, for Tai'tasi in Sen'jin Village, Durotar; take it only if you'll pass by|factionOnly=Horde
turnin|Final Death|qid=92591|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|factionOnly=Alliance|note=Alliance: the amulet from the second pass goes to Sefira Everbright: ride west across the foothills and north up the valley to Elderwild, about four minutes, then back up to the Summit.
turnin|Final Death|qid=92592|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.9|y=54.9|factionOnly=Horde
accept|To the Summit of Eternity|qid=91688|npc=Sefira Everbright|map=Mount Hyjal|mapid=2482|x=15.6|y=54.7|note=Sefira Everbright: for Thisalee Crow at the Summit, next|factionOnly=Alliance
accept|To the Summit of Eternity|qid=95248|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.9|y=54.9|note=Zet'gan: for Thisalee Crow at the Summit, next|factionOnly=Horde
turnin|Head Scratcher|qid=92446|npc=Zet'gan|map=Mount Hyjal|mapid=2482|x=13.9|y=54.9|note=Head Scratcher's claws|factionOnly=Horde
fly|Summit of Eternity|note=Back up to the Summit of Eternity: Bluebell, at the ancients' outpost, flies there, and your Hearthstone is bound there.
turnin|The Staff of the Mountain|qid=90647|npc=Tiala Whitemane|map=Mount Hyjal|mapid=2482|x=68.8|y=50.6|note=Indoors at the Summit, next to Thisalee Crow.
turnin|To the Summit of Eternity|qid=91688|npc=Thisalee Crow|map=Mount Hyjal|mapid=2482|x=68.9|y=50|factionOnly=Alliance|note=Thisalee Crow, next to Tiala Whitemane at the Summit.
turnin|To the Summit of Eternity|qid=95248|npc=Thisalee Crow|map=Mount Hyjal|mapid=2482|x=68.9|y=50|factionOnly=Horde
accept|Paying Back the Pact|qid=92169|npc=Tiala Whitemane|map=Mount Hyjal|mapid=2482|x=68.8|y=50.6|note=Paying Back the Pact
complete|Paying Back the Pact|qid=92169|map=Mount Hyjal|mapid=2482|x=75.9|y=35.4|note=The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). Ve'han Talongrasp, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps. Tiala Whitemane's staff strips a Pact member's ward, and Cultists and Adepts count for Thisalee too. The Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us. Use Staff of the Mountain; Slay Blackthorne Pact Members; Test the Staff of the Mountain: Paying Back the Pact
complete|Cult Closure|qid=93584|map=Mount Hyjal|mapid=2482|x=72.3|y=40.4|note=Kill 10 Blackthorne Cultist; Kill 10 Blackthorne Adept
complete|Twisted Tools|qid=92533|map=Mount Hyjal|mapid=2482|x=72.3|y=40.4|note=Collect Wicked Ritualist's Kris from Blackthorne Cultist; Collect Recoiling Gnarlybark Staff from Blackthorne Adept
complete|A Thorn in the Paw|qid=93407|map=Mount Hyjal|mapid=2482|x=74.3|y=40.2|note=Collect 18 Thorn Seed from Thorn Bush
complete|Cleansing Winds|qid=92017|map=Mount Hyjal|mapid=2482|x=70.2|y=47.2|note=Collect 5 Grand Hippogryph Feather from Mountain Squallclimber; Collect 3 Oily Chimaera Hair from Wildbreath Chimaerok
complete|Cult Closure|qid=93584|map=Mount Hyjal|mapid=2482|x=72.3|y=40.4|note=The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). Ve'han Talongrasp, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps. The Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us. Kill 10 Blackthorne Cultist; Kill 10 Blackthorne Adept
complete|Twisted Tools|qid=92533|map=Mount Hyjal|mapid=2482|x=72.3|y=40.4|note=Collect Wicked Ritualist's Kris from Blackthorne Cultist; Collect Recoiling Gnarlybark Staff from Blackthorne Adept
complete|A Thorn in the Paw|qid=93407|map=Mount Hyjal|mapid=2482|x=74.3|y=40.2|note=Collect 18 Thorn Seed from Thorn Bush
complete|Cleansing Winds|qid=92017|map=Mount Hyjal|mapid=2482|x=70.2|y=47.2|note=Collect 5 Grand Hippogryph Feather from Mountain Squallclimber; Collect 3 Oily Chimaera Hair from Wildbreath Chimaerok
turnin|Paying Back the Pact|qid=92169|npc=Tiala Whitemane|map=Mount Hyjal|mapid=2482|x=68.8|y=50.6
turnin|Cult Closure|qid=93584|npc=Thisalee Crow|map=Mount Hyjal|mapid=2482|x=68.9|y=50
turnin|Twisted Tools|qid=92533|npc=Toron Rockhoof|map=Mount Hyjal|mapid=2482|x=68.8|y=47.4
turnin|A Thorn in the Paw|qid=93407|npc=Tiala Whitemane|map=Mount Hyjal|mapid=2482|x=68.8|y=50.6
turnin|Cleansing Winds|qid=92017|npc=Marn Euhorn|map=Mount Hyjal|mapid=2482|x=68.3|y=46.7
fly|Everlook|factionOnly=Alliance|note=Fayran Elthas flies you to Everlook.
fly|Everlook|factionOnly=Horde
turnin|Mending Communications|qid=93197|npc=Innkeeper Vizzie|map=Winterspring|mapid=1452|x=61.3|y=38.9|note=Innkeeper Vizzie is in Everlook's inn. She has more mail for you in Winterspring, outside this guide.
]==], "builtin")

