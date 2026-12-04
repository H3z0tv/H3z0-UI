-- Forever-specific Alliance content (2026-11-13). The Alliance routes (Polestar) carry the main questing; this file adds what they
-- leave out: the Ruins of Lordaeron dungeon quests, the Dalaran Sewer Key, and the Riverglades hub.
-- Sources, best first: Polestar forever-db 2026.11.1 (quest IDs, titles, levels, givers and positions; its positions matched the live
-- client 427 of 427 where both exist), Blizzard hotfix notes (minimum level 15 for Ruins of Lordaeron quests, 2 Nov), Warcraft Tavern
-- and RestedXP's public changelog (chain shape, Ruins of Lordaeron recommended for Alliance too). The owner's characters are Horde,
-- so none of this file has been seen in the client yet: every guide here is labelled RESEARCHED. Positions the data does not have
-- are not guessed.

local J = H3z0UI_SB.Journey

-- Ruins of Lordaeron (Alliance). The entrance is in Tirisfal Glades above the Undercity: Horde ground, so travel with care.
J:RegisterText([[
#guide|id=AF_RUINS_15_20|title=Ruins of Lordaeron (dungeon quests)|bracket=10-20|faction=Alliance|levels=15-20|zone=Tirisfal Glades|confidence=external
note|Ruins of Lordaeron is the Forever dungeon above the Undercity, levels 15-20. Its Alliance quests start from drops inside the dungeon and from Captain Truman, so the run itself is the pick-up|why=Each pays about 3,900-6,200 XP at 20; RestedXP's Alliance route takes it too
accept|Abominable Creatures|qid=95250|npc=Captain Truman|note=Captain Truman's position is not in the data yet: look for him at or inside the dungeon
dungeon|Ruins of Lordaeron (15-20)|note=Entrance in the Ruins of Lordaeron above the Undercity, Tirisfal Glades (Horde territory). Drops inside start three quests|why=One run, four quests
complete|Abominable Creatures|qid=95250
accept|Remember That I Love You|qid=92415|why=Starts from an item that drops in the dungeon
accept|Crest of Lordaeron|qid=95189|why=Starts from an item that drops in the dungeon
accept|Bloodied Insignia|qid=95195|why=Starts from an item that drops in the dungeon
turnin|Abominable Creatures|qid=95250|npc=Captain Truman
turnin|Bloodied Insignia|qid=95195|npc=General Marcus Jonathan|map=Stormwind City|x=69.2|y=82.7
turnin|Remember That I Love You|qid=92415|npc=Orphan Matron Nightingale|map=Stormwind City|x=56.3|y=54.0
accept|Remember That I Love You|qid=95161|npc=Orphan Matron Nightingale|map=Stormwind City|x=56.3|y=54.0|tier=extra|note=Part 2: Avette Fellwood in Deadwind Pass. Take it if Duskwood or Deadwind is on your way
turnin|Crest of Lordaeron|qid=95189|npc=Lady Dena Kennedy|note=Lady Dena Kennedy's position is not in the data yet
turnin|Remember That I Love You|qid=95161|npc=Avette Fellwood|map=Deadwind Pass|x=12.2|y=39.0|tier=extra
]], "builtin")

-- City of Dalaran: the Alliance key is short. An Alarming Request is already on the Alliance route (Southshore at 33, handed in at
-- the Kirin Tor camp); this guide adds the key quest that follows it and the dungeon.
J:RegisterText([[
#guide|id=AF_DALARAN_30|title=City of Dalaran attunement (Alliance)|bracket=30-40|faction=Alliance|levels=30-34|zone=Hillsbrad Foothills|confidence=external
accept|An Alarming Request|qid=92432|npc=Emissary Jacques|map=Hillsbrad Foothills|x=48.3|y=60.0|note=Southshore. Needs level 30
zone|Alterac Mountains|note=The Kirin Tor camp is on the lake shore west of Dalaran, at the Silverpine border
turnin|An Alarming Request|qid=92432|npc=Image of Archmage Modera|map=Alterac Mountains|x=7.7|y=58.8
accept|Heart of Disruption|qid=92458|npc=Image of Archmage Modera|map=Alterac Mountains|x=7.7|y=58.8|v=dont|why=Its reward, the Dalaran Sewer Key, is the dungeon's attunement
complete|Heart of Disruption|qid=92458|note=Rewards the Dalaran Sewer Key
turnin|Heart of Disruption|qid=92458|npc=Image of Archmage Modera|map=Alterac Mountains|x=7.7|y=58.8
dungeon|City of Dalaran (28-33)|note=Alterac Mountains, enter through the sewers with the key|why=Several quests and a group-friendly level band
]], "builtin")

-- The Riverglades for the Alliance: hubs and travel (CONFIRMED by several sources); flight links are LIKELY; quest IDs not mapped yet.
