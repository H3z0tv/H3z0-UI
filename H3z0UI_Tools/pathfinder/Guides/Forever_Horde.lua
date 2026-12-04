-- Forever-specific Horde content: new zones, new dungeon chains and
-- travel. Sources (researched 1 Nov 2026):
--   Blizzard news 24304071, 24303862, 24315820, 24301455, 24302093
--   warcraft.wiki.gg Riverglades / Shen'dralas / Mount Hyjal (Forever)
--   endgametools.com atlas and classicwowforever.com (flight paths, boats)
--   warcrafttavern.com City of Dalaran quest guide; wowhead quest 93680
-- No public source lists Riverglades or Shen'dralas quest titles yet, so
-- those routes give exact travel and hubs, then hand over to Live mode and
-- the recorder for the quests themselves. They are outlines, not quest-by-
-- quest routes, and say so in the Journey list.

local J = H3z0UI_SB.Journey

-- Ruins of Lordaeron (Horde), quest by quest. Every quest ID, title, giver, hand-in and position below was recorded by the LIVE client
-- (Stormcall's explorer on the owner's characters, 5-9 Nov 2026), and the order is the order they were done in. The pre-quests agree
-- with Warcraft Tavern and RestedXP's 11 Nov changelog. Minimum level 15: Blizzard hotfixes of 2 Nov (all) and 6 Nov (Unending
-- Torment). Rear Guard Patrol (356) is on the Undead route already; done there, it passes here by itself.
J:RegisterText([[
#guide|id=HF_RUINS_15_20|title=Ruins of Lordaeron (dungeon quests)|bracket=10-20|faction=Horde|levels=15-20|zone=Tirisfal Glades|confidence=client
note|Ruins of Lordaeron is the Forever dungeon above the Undercity, levels 15-20. Two of its quests need a pre-quest: do those first, then take all four dungeon quests before you go in|why=Each dungeon quest pays about 4,600-5,450 XP at 20
accept|Rear Guard Patrol|qid=356|npc=Deathguard Linnea|map=Tirisfal Glades|x=65.4|y=60.1
complete|Rear Guard Patrol|qid=356
turnin|Rear Guard Patrol|qid=356|npc=Deathguard Linnea|map=Tirisfal Glades|x=65.4|y=60.2
accept|Rear Guard Patrol|qid=99156|npc=Deathguard Linnea|map=Tirisfal Glades|x=65.5|y=60.3|note=The group follow-up: the elite Riptear|why=Needed before The Wrath of Rath'mael
complete|Rear Guard Patrol|qid=99156
turnin|Rear Guard Patrol|qid=99156|npc=Deathguard Linnea|map=Tirisfal Glades|x=65.5|y=60.3
accept|A Recipe For Death|qid=447|npc=Apothecary Renferrel|map=Silverpine Forest|x=42.8|y=40.9|why=The first of three: the chain is needed before The New Plague
complete|A Recipe For Death|qid=447
turnin|A Recipe For Death|qid=447|npc=Master Apothecary Faranell|map=Undercity|x=48.5|y=69.7
accept|A Recipe For Death|qid=450|npc=Master Apothecary Faranell|map=Undercity|x=48.8|y=69.3
complete|A Recipe For Death|qid=450
turnin|A Recipe For Death|qid=450|npc=Apothecary Renferrel|map=Silverpine Forest|x=42.9|y=40.9
accept|A Recipe For Death|qid=451|npc=Apothecary Renferrel|map=Silverpine Forest|x=42.9|y=40.9
complete|A Recipe For Death|qid=451
turnin|A Recipe For Death|qid=451|npc=Master Apothecary Faranell|map=Undercity|x=48.6|y=69.7
accept|A Frightened Request|qid=92401|npc=Tabitha Heartweaver|map=Silverpine Forest|x=44.6|y=43.0
accept|The Wrath of Rath'mael|qid=92422|npc=Deathguard Kristof|map=Tirisfal Glades|x=65.3|y=60.1
accept|The New Plague|qid=95216|npc=Theodore Griffs|map=Undercity|x=46.5|y=71.8
accept|Light's Justice|qid=92421|npc=Morbin Lightbane|map=Undercity|x=58.0|y=89.0
dungeon|Ruins of Lordaeron (15-20)|note=Entrance in the Ruins of Lordaeron above the Undercity, Tirisfal Glades. Two items drop inside and start quests: the Crest of Lordaeron and the Abomination Head|why=Four quests plus two from drops in one run
complete|A Frightened Request|qid=92401
complete|The Wrath of Rath'mael|qid=92422
complete|The New Plague|qid=95216
complete|Light's Justice|qid=92421
accept|Crest of Lordaeron|qid=95204|why=Starts from an item that drops in the dungeon
accept|Unending Torment|qid=97288|why=Starts from the Abomination Head, which drops in the dungeon
turnin|The Wrath of Rath'mael|qid=92422|npc=Deathguard Kristof|map=Tirisfal Glades|x=65.2|y=60.2
turnin|The New Plague|qid=95216|npc=Theodore Griffs|map=Undercity|x=46.7|y=71.3
turnin|Light's Justice|qid=92421|npc=Morbin Lightbane|map=Undercity|x=57.9|y=90.0
turnin|Crest of Lordaeron|qid=95204|npc=Oran Snakewrithe|map=Undercity|x=73.3|y=32.7
turnin|Unending Torment|qid=97288|npc=Master Apothecary Faranell|map=Undercity|x=48.4|y=69.6|note=Part 1 of 5
accept|Unending Torment|qid=97289|npc=Master Apothecary Faranell|map=Undercity|x=48.8|y=69.3|note=Part 2 of 5
turnin|Unending Torment|qid=97289|npc=Unfinished Abomination|map=Undercity|x=46.0|y=62.1|note=Part 2 of 5
accept|Unending Torment|qid=97290|npc=Unfinished Abomination|map=Undercity|x=46.0|y=62.1|note=Part 3 of 5
turnin|Unending Torment|qid=97290|npc=Master Apothecary Faranell|map=Undercity|x=48.9|y=68.7|note=Part 3 of 5
accept|Unending Torment|qid=97291|npc=Master Apothecary Faranell|map=Undercity|x=48.8|y=69.3|note=Part 4 of 5
complete|Unending Torment|qid=97291
turnin|Unending Torment|qid=97291|npc=Master Apothecary Faranell|map=Undercity|x=48.4|y=69.4|note=Part 4 of 5
accept|Unending Torment|qid=97292|npc=Master Apothecary Faranell|map=Undercity|x=48.8|y=69.3|note=Part 5 of 5
complete|Unending Torment|qid=97292
turnin|Unending Torment|qid=97292|npc=Master Apothecary Faranell|map=Undercity|x=48.9|y=69.0|note=Part 5 of 5
turnin|A Frightened Request|qid=92401|npc=Tabitha Heartweaver|map=Silverpine Forest|x=44.6|y=43.0
]], "builtin")

-- City of Dalaran attunement (Horde). Quest IDs and the chain (Dalaran Patrols needs Prison Break In) from Polestar forever-db
-- 2026.11.1; givers and positions from the same database (its positions matched the live client 427 of 427 where both exist).
-- Corrected 2026-11-13: Blood in the Streets is given by Magus Wordeen Voidglare, and the Image of Archmage Modera stands at the
-- Kirin Tor camp west of Dalaran (Alterac Mountains 7.7, 58.8), not where the 1 Nov fan guide put her. Not yet seen in the client.
J:RegisterText([[
#guide|id=HF_DALARAN_30|title=City of Dalaran attunement (Horde)|bracket=30-40|faction=Horde|levels=30-34|zone=Hillsbrad Foothills|confidence=external
goto|Tarren Mill|map=Hillsbrad Foothills|x=61.6|y=20.9
accept|Prison Break In|qid=544|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|x=61.6|y=20.9|note=Needs level 30
accept|Key to the City|qid=93680|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|x=61.6|y=20.9|v=dont|why=Starts the City of Dalaran attunement
accept|The Grave Knight|qid=96986|npc=Melisara|map=Hillsbrad Foothills|x=62.6|y=20.6|tier=extra
complete|Prison Break In|qid=544
turnin|Prison Break In|qid=544|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|x=61.6|y=20.9
complete|Key to the City|qid=93680
turnin|Key to the City|qid=93680|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|x=61.6|y=20.9
accept|Dalaran Patrols|qid=545|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|x=61.6|y=20.9
accept|Blood in the Streets|qid=92434|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|x=61.6|y=20.9
complete|Dalaran Patrols|qid=545
turnin|Dalaran Patrols|qid=545|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|x=61.6|y=20.9
zone|Alterac Mountains|note=The Kirin Tor camp is on the lake shore west of Dalaran, at the Silverpine border
turnin|Blood in the Streets|qid=92434|npc=Image of Archmage Modera|map=Alterac Mountains|x=7.7|y=58.8
accept|Heart of Disruption|qid=96984|npc=Image of Archmage Modera|map=Alterac Mountains|x=7.7|y=58.8
complete|Heart of Disruption|qid=96984|note=Rewards the Dalaran Sewer Key
turnin|Heart of Disruption|qid=96984|npc=Magus Wordeen Voidglare|map=Hillsbrad Foothills|x=61.6|y=20.9|v=dont|why=The Dalaran Sewer Key is the dungeon's attunement
accept|Source of Power|qid=96988|npc=Doctor Martin Felben|map=Undercity|x=46.6|y=74.1|tier=extra|note=Pick it up next time you're in Undercity
dungeon|City of Dalaran (28-33)|note=Alterac Mountains, enter through the sewers. First boss Atrexis the Grave Knight, final boss Shade of the Archmage|why=Several quests and a group-friendly level band
accept|Opportunistic Education|qid=96987|npc=Rexxie Copperclutch|note=Inside the dungeon|tier=extra
turnin|The Grave Knight|qid=96986|npc=Melisara|map=Hillsbrad Foothills|x=62.6|y=20.6|tier=extra
]], "builtin")

-- Riverglades travel and hubs. Quest titles not yet published.

-- Shen'dralas: both factions (2026-11-13 research: entered from Desolace, quests 38-45 from 35). Outline: its quest IDs are not confirmed.

-- Zephras Isle: Skyborne only, needs the paid Skyborne Heroic or Epic Pack.
