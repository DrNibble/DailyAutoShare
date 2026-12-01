-- Language-independent quest registry (generated from locale comments and the per-zone questId lists).
-- DAS.DefineQuest(nameStringId, primaryQuestId, [variantQuestId, ...])
--   * the first id is the key used everywhere in DAS (UI, log, bingo)
--   * further ids are variants of the same daily (e.g. 6899 & 6901) and are resolved to the primary id
--   * the string id is only a fallback for display/chat names; ESO's own GetQuestName(questId) is preferred
-- The English name in the comments is for maintainers only.

-- Activity_guilds
DAS.DefineQuest(DAS_FG_ALIKR            , 5786) -- Dark Anchors in Alik'r Desert
DAS.DefineQuest(DAS_MG_ALIKR            , 5814) -- Madness in Alik'r Desert
DAS.DefineQuest(DAS_UD_ALIKR            , 5745) -- Molten Pearls of Alik'r Desert
DAS.DefineQuest(DAS_FG_AURID            , 5793) -- Dark Anchors in Auridon
DAS.DefineQuest(DAS_MG_AURID            , 5816) -- Madness in Auridon
DAS.DefineQuest(DAS_UD_AURID            , 5798) -- Veiled Darkness in Auridon
DAS.DefineQuest(DAS_FG_BANGK            , 5787) -- Dark Anchors in Bangkorai
DAS.DefineQuest(DAS_MG_BANGK            , 5818) -- Madness in Bangkorai
DAS.DefineQuest(DAS_UD_BANGK            , 5733) -- Ancient Armaments in Bangkorai
DAS.DefineQuest(DAS_FG_DESHA            , 5789) -- Dark Anchors in Deshaan
DAS.DefineQuest(DAS_MG_DESHA            , 5819) -- Madness in Deshaan
DAS.DefineQuest(DAS_UD_DESHA            , 5735, 5740) -- Ancestor Wards in Deshaan
DAS.DefineQuest(DAS_FG_EASTM            , 5791) -- Dark Anchors in Eastmarch
DAS.DefineQuest(DAS_MG_EASTM            , 5820) -- Madness in Eastmarch
DAS.DefineQuest(DAS_UD_EASTM            , 5779) -- Icy Intrigue in Eastmarch
DAS.DefineQuest(DAS_FG_GLENU            , 5833) -- Dark Anchors in Glenumbra
DAS.DefineQuest(DAS_MG_GLENU            , 5822) -- Madness in Glenumbra
DAS.DefineQuest(DAS_UD_GLENU            , 5739) -- Red Rook Ransack in Glenumbra
DAS.DefineQuest(DAS_FG_GRAHT            , 5794) -- Dark Anchors in Grahtwood
DAS.DefineQuest(DAS_MG_GRAHT            , 5823) -- Madness in Grahtwood
DAS.DefineQuest(DAS_UD_GRAHT            , 5738) -- Ayleid Trinkets in Grahtwood
DAS.DefineQuest(DAS_FG_GREEN            , 5796) -- Dark Anchors in Greenshade
DAS.DefineQuest(DAS_MG_GREEN            , 5824) -- Madness in Greenshade
DAS.DefineQuest(DAS_UD_GREEN            , 5853) -- Culinary Justice in Greenshade
DAS.DefineQuest(DAS_FG_MALAB            , 5795) -- Dark Anchors in Malabal Tor
DAS.DefineQuest(DAS_MG_MALAB            , 5825) -- Madness in Malabal Tor
DAS.DefineQuest(DAS_UD_MALAB            , 5734) -- The Spirit Trap in Malabal Tor
DAS.DefineQuest(DAS_FG_REAPE            , 5797) -- Dark Anchors in Reaper's March
DAS.DefineQuest(DAS_MG_REAPE            , 5826) -- Madness in Reaper's March
DAS.DefineQuest(DAS_UD_REAPE            , 5744) -- Mascot Theft in Reaper's March
DAS.DefineQuest(DAS_FG_RIFT             , 5792) -- Dark Anchors in the Rift
DAS.DefineQuest(DAS_MG_RIFT             , 5831) -- Madness in the Rift
DAS.DefineQuest(DAS_UD_RIFT             , 5802) -- Inflamed Pyres of the Rift
DAS.DefineQuest(DAS_FG_RIVEN            , 5785) -- Dark Anchors in Rivenspire
DAS.DefineQuest(DAS_MG_RIVEN            , 5827) -- Madness in Rivenspire
DAS.DefineQuest(DAS_UD_RIVEN            , 5808) -- Darkness Blooms in Rivenspire
DAS.DefineQuest(DAS_FG_SHADO            , 5790) -- Dark Anchors in Shadowfen
DAS.DefineQuest(DAS_MG_SHADO            , 5828) -- Madness in Shadowfen
DAS.DefineQuest(DAS_UD_SHADO            , 5778) -- Give and Take in Shadowfen
DAS.DefineQuest(DAS_FG_STONE            , 5788) -- Dark Anchors in Stonefalls
DAS.DefineQuest(DAS_MG_STONE            , 5829) -- Madness in Stonefalls
DAS.DefineQuest(DAS_UD_STONE            , 5737) -- Dwarven Relics of Stonefalls
DAS.DefineQuest(DAS_FG_STORM            , 5784) -- Dark Anchors in Stormhaven
DAS.DefineQuest(DAS_MG_STORM            , 5830) -- Madness in Stormhaven
DAS.DefineQuest(DAS_UD_STORM            , 5800) -- Cursed Baubles of Stormhaven

-- Activity_newLife
DAS.DefineQuest(DAS_NL_STORMHAVEN       , 5845) -- Castle Charm Challenge
DAS.DefineQuest(DAS_NL_STONEFALLS       , 5837) -- Lava Foot Stomp
DAS.DefineQuest(DAS_NL_ALIKR            , 5839) -- Signal Fire Sprint
DAS.DefineQuest(DAS_NL_SHADOWFEN        , 5855) -- Fish Boon Feast
DAS.DefineQuest(DAS_NL_GRAHTWOOD        , 5852) -- War Orphan's Sojourn
DAS.DefineQuest(DAS_NL_REAPERSMARCH     , 5834) -- The Trial of Five-Clawed Guile
DAS.DefineQuest(DAS_NL_BETNIKH          , 5856) -- Stonetooth Bash
DAS.DefineQuest(DAS_NL_AURIDON          , 5838) -- Mud Ball Merriment
DAS.DefineQuest(DAS_NL_EASTMARCH        , 5811) -- Snow Bear Plunge

-- Blackwood
DAS.DefineQuest(DAS_BLACKWD_TOAD        , 6649) -- Goblin Research
DAS.DefineQuest(DAS_BLACKWD_RITUAL      , 6650) -- Rites of the Sul-Xan
DAS.DefineQuest(DAS_BLACKWD_EXCAV       , 6645) -- Legend of the Man-Bull
DAS.DefineQuest(DAS_BLACKWD_XANMEER     , 6653) -- Call of the Ruinach
DAS.DefineQuest(DAS_BLACKWD_LAGOON      , 6652) -- The Trophy-Taker
DAS.DefineQuest(DAS_BLACKWD_FROG        , 6651) -- A Reign of Frogs
DAS.DefineQuest(DAS_BLACKWD_BLOODRUN    , 6665) -- Shadow Tactics
DAS.DefineQuest(DAS_BLACKWD_BEAUTY      , 6668) -- Beauty Amid Danger
DAS.DefineQuest(DAS_BLACKWD_BLESS       , 6644) -- A Proper Blessing
DAS.DefineQuest(DAS_BLACKWD_INSECT      , 6675) -- Insect Savior
DAS.DefineQuest(DAS_BLACKWD_CHAIN       , 6674) -- Breaking the Chain
DAS.DefineQuest(DAS_BLACKWD_CONFLICT    , 6673) -- Conflict of Interest

-- ClockworkCity
DAS.DefineQuest(DAS_CLOCK_IMP           , 6076) -- Inciting the Imperfect
DAS.DefineQuest(DAS_CLOCK_FOE           , 6077) -- A Fine-Feathered Foe
DAS.DefineQuest(DAS_CLOCK_CRAFT_CLOTH   , 6039) -- Loose Strands
DAS.DefineQuest(DAS_CLOCK_CRAFT_WATER   , 6040) -- A Sticky Solution
DAS.DefineQuest(DAS_CLOCK_CRAFT_RUNE    , 6041) -- Enchanted Accumulation
DAS.DefineQuest(DAS_CLOCK_CRAFT_SMITH   , 6038) -- A Daily Grind
DAS.DefineQuest(DAS_CLOCK_CRAFT_ALCH    , 6042) -- A Bitter Pill
DAS.DefineQuest(DAS_CLOCK_CRAFT_WOOD    , 6037) -- Fuel for our Fires
DAS.DefineQuest(DAS_CLOCK_DELVE_FILT    , 6088) -- Changing the Filters
DAS.DefineQuest(DAS_CLOCK_DELVE_FANS    , 6081) -- Oiling the Fans
DAS.DefineQuest(DAS_CLOCK_DELVE_COMM    , 6089) -- Replacing the Commutators
DAS.DefineQuest(DAS_CLOCK_DELVE_MALF    , 6080) -- A Shadow Malfunction
DAS.DefineQuest(DAS_CLOCK_DELVE_MISP    , 6073) -- A Shadow Misplaced
DAS.DefineQuest(DAS_CLOCK_DELVE_AGAI    , 6079) -- Again Into the Shadows
DAS.DefineQuest(DAS_CLOCK_CROW_GLIT     , 6110) -- Glitter and Gleam
DAS.DefineQuest(DAS_CLOCK_CROW_TRIB     , 6106) -- A Matter of Tributes
DAS.DefineQuest(DAS_CLOCK_CROW_NIBB     , 6070) -- Nibbles and Bits
DAS.DefineQuest(DAS_CLOCK_CROW_MORS     , 6071) -- Morsels and Pecks
DAS.DefineQuest(DAS_CLOCK_CROW_RESP     , 6072) -- A Matter of Respect
DAS.DefineQuest(DAS_CLOCK_CROW_LEIS     , 6107) -- A Matter of Leisure

-- Craglorn
DAS.DefineQuest(DAS_CRAG_SARA           , 5756) -- Critical Mass
DAS.DefineQuest(DAS_CRAG_SHADA          , 5750) -- The Fallen City of Shada
DAS.DefineQuest(DAS_CRAG_NEDE           , 5762) -- The Reason We Fight
DAS.DefineQuest(DAS_CRAG_NEREID         , 5754) -- Waters Run Foul
DAS.DefineQuest(DAS_CRAG_HERMY          , 5749) -- The Seeker's Archive
DAS.DefineQuest(DAS_CRAG_ELINHIR        , 5755) -- Supreme Power
DAS.DefineQuest(DAS_CRAG_TUWHACCA       , 5751) -- The Trials of Rahni'Za
DAS.DefineQuest(DAS_CRAG_NIRNCRUX       , 5767) -- The Blood of Nirn
DAS.DefineQuest(DAS_CRAG_WORLDTRIP      , 5777) -- The Gray Passage
DAS.DefineQuest(DAS_CRAG_SCALES         , 5766) -- Iron and Scales
DAS.DefineQuest(DAS_CRAG_NECRO          , 5770) -- Souls of the Betrayed
DAS.DefineQuest(DAS_CRAG_KIDNAP         , 5765) -- Taken Alive
DAS.DefineQuest(DAS_CRAG_HITMAN         , 5764) -- The Truer Fangs
DAS.DefineQuest(DAS_CRAG_DUNGEON        , 5772) -- Uncaged

-- Fargrave
DAS.DefineQuest(DAS_MDAG_DANGE          , 6716) -- Dangerous Business
DAS.DefineQuest(DAS_MDAG_MINDS          , 6717) -- The Mind's Eye
DAS.DefineQuest(DAS_MDAG_UNMAK          , 6718) -- Unmaker's Hoard
DAS.DefineQuest(DAS_MDAG_CAREL          , 6719) -- Careless Contamination
DAS.DefineQuest(DAS_MDAG_RETRI          , 6720) -- Retrieval Gone Awry
DAS.DefineQuest(DAS_MDAG_PARAL          , 6721) -- A Paralyzing Lesson
DAS.DefineQuest(DAS_MDAG_PROPA          , 6710) -- Propaganda Suppressed
DAS.DefineQuest(DAS_MDAG_BRAND          , 6711) -- Brandfire Reformatory Relics
DAS.DefineQuest(DAS_MDAG_FORGO          , 6712) -- Forgotten Grave Goods
DAS.DefineQuest(DAS_MDAG_FLOWE          , 6713) -- Flowers in the Folly
DAS.DefineQuest(DAS_MDAG_CLAND          , 6714) -- Clandestine Communications
DAS.DefineQuest(DAS_MDAG_DISCR          , 6715) -- A Discreet Pickup

-- Galen
DAS.DefineQuest(DAS_MNRCA_RECOV         , 6890) -- Recovered Relics
DAS.DefineQuest(DAS_MNRCA_THREE         , 6891) -- Three-Pronged Approach
DAS.DefineQuest(DAS_MNRCA_SHRIN         , 6892) -- Shrines on Shaky Ground
DAS.DefineQuest(DAS_MNRCA_SUNFL         , 6878) -- Sunflower Stamina
DAS.DefineQuest(DAS_MNRCA_WAILI         , 6881) -- A Wailing Wood
DAS.DefineQuest(DAS_MNRCA_MOTHS         , 6889) -- The Moth Study
DAS.DefineQuest(DAS_MNRCA_RADIA         , 6883) -- Radiant Souvenirs
DAS.DefineQuest(DAS_MNRCA_VOLCA         , 6884) -- Volcanic Virtuoso
DAS.DefineQuest(DAS_MNRCA_CRITT         , 6885) -- Critter Capture
DAS.DefineQuest(DAS_MNRCA_FLOWE         , 6886) -- Flower Fancier
DAS.DefineQuest(DAS_MNRCA_HELPF         , 6887) -- Helpful Handbills
DAS.DefineQuest(DAS_MNRCA_MARKI         , 6888) -- Marking the Path
DAS.DefineQuest(DAS_MNRCA_VENTS         , 6899, 6901) -- Imminent Hazard

-- GoldCoast
DAS.DefineQuest(DAS_DB_MINO             , 5605) -- Looming Shadows
DAS.DefineQuest(DAS_DB_ARENA            , 5606) -- The Roar of the Crowds
DAS.DefineQuest(DAS_DB_GOOD             , 5604) -- The Common Good
DAS.DefineQuest(DAS_DB_EVIL             , 5603) -- Buried Evil

-- HewsBane
DAS.DefineQuest(DAS_HEWS_KOEST          , 5586) -- The Lost Pearls
DAS.DefineQuest(DAS_HEWS_THRAL          , 5587) -- Thrall Cove
DAS.DefineQuest(DAS_HEWS_BAHRA          , 5588) -- Memories of Youth
DAS.DefineQuest(DAS_HEWS_SHARK          , 5589) -- The Sailor's Pipe
DAS.DefineQuest(DAS_HEWS_HDEAD          , 5536) -- Heist: Deadhollow Halls
DAS.DefineQuest(DAS_HEWS_HGLIT          , 5575) -- Heist: Glittering Grotto
DAS.DefineQuest(DAS_HEWS_HHIDE          , 5572) -- Heist: The Hideaway
DAS.DefineQuest(DAS_HEWS_HSECL          , 5577) -- Heist: Secluded Sewers
DAS.DefineQuest(DAS_HEWS_HUNDE          , 5573) -- Heist: Underground Sepulcher

-- HighIsle
DAS.DefineQuest(DAS_IBIZA_AVARI         , 6803) -- Avarice of the Eldertide
DAS.DefineQuest(DAS_IBIZA_SABLE         , 6807) -- The Sable Knight
DAS.DefineQuest(DAS_IBIZA_WILDH         , 6808) -- Wildhorn's Wrath
DAS.DefineQuest(DAS_IBIZA_SERPE         , 6816) -- The Serpent Caller
DAS.DefineQuest(DAS_IBIZA_ASCEN         , 6821) -- Ascendant Shadows
DAS.DefineQuest(DAS_IBIZA_SPECI         , 6822) -- A Special Reagent
DAS.DefineQuest(DAS_IBIZA_ARCAN         , 6809) -- Arcane Research
DAS.DefineQuest(DAS_IBIZA_FINAL         , 6805) -- A Final Peace
DAS.DefineQuest(DAS_IBIZA_SEEKA         , 6815) -- Seek and Destroy
DAS.DefineQuest(DAS_IBIZA_PRISO         , 6818) -- Prison Problems
DAS.DefineQuest(DAS_IBIZA_PIRAT         , 6825) -- Pirate Problems
DAS.DefineQuest(DAS_IBIZA_DRUID         , 6826) -- Druidic Research
DAS.DefineQuest(DAS_IBIZA_VENTS         , 6812, 6813) -- Venting the Threat

-- Murkmire
DAS.DefineQuest(DAS_SLAVES_BOSS_1       , 6233) -- Grave Circumstances
DAS.DefineQuest(DAS_SLAVES_BOSS_2       , 6236) -- Grave Expectations
DAS.DefineQuest(DAS_SLAVES_BOSS_6       , 6237) -- Grave Mementos
DAS.DefineQuest(DAS_SLAVES_BOSS_3       , 6235) -- Old Baubles
DAS.DefineQuest(DAS_SLAVES_BOSS_4       , 6238) -- Old Enemies
DAS.DefineQuest(DAS_SLAVES_BOSS_5       , 6234) -- Old Growth
DAS.DefineQuest(DAS_SLAVES_DELVE_1      , 6253) -- Antique Armor
DAS.DefineQuest(DAS_SLAVES_DELVE_3      , 6248) -- Old Scrolls
DAS.DefineQuest(DAS_SLAVES_DELVE_4      , 6264) -- Sacred Candles
DAS.DefineQuest(DAS_SLAVES_DELVE_2      , 6268) -- Grave Subject Matter
DAS.DefineQuest(DAS_SLAVES_DELVE_5      , 6267) -- Tools of Slaughter
DAS.DefineQuest(DAS_SLAVES_DELVE_6      , 6247) -- The Weight of Words
DAS.DefineQuest(DAS_SLAVES_ROOT_1       , 6286) -- Aloe That Heals
DAS.DefineQuest(DAS_SLAVES_ROOT_2       , 6288) -- Envoys Who Cower
DAS.DefineQuest(DAS_SLAVES_ROOT_3       , 6290) -- Leather That Protects
DAS.DefineQuest(DAS_SLAVES_ROOT_4       , 6287) -- Mushrooms That Nourish
DAS.DefineQuest(DAS_SLAVES_ROOT_5       , 6289) -- Offerings That Hide

-- NorthElsweyr
DAS.DefineQuest(DAS_KITTY_WILY          , 6378) -- The Traders' Terror
DAS.DefineQuest(DAS_KITTY_DEATH         , 6380) -- Another Day, Another Death
DAS.DefineQuest(DAS_KITTY_DUO           , 6381) -- A Dastardly Duo
DAS.DefineQuest(DAS_KITTY_NIGHTMARE     , 6379) -- A Waking Nightmare
DAS.DefineQuest(DAS_KITTY_SWORD         , 6377) -- Sword of the Serpent
DAS.DefineQuest(DAS_KITTY_SENCHE        , 6382) -- The Senche of Decay
DAS.DefineQuest(DAS_KITTY_FLAME         , 6356) -- Dousing the Daedric Flame
DAS.DefineQuest(DAS_KITTY_WIND          , 6359) -- Wisdom in the Winds
DAS.DefineQuest(DAS_KITTY_RUINS         , 6360) -- Rifling Through Ruins
DAS.DefineQuest(DAS_KITTY_HUNGRY        , 6361) -- The Hungry Cat's Favor
DAS.DefineQuest(DAS_KITTY_STAMPEDE      , 6362) -- The Serpent's Stampede
DAS.DefineQuest(DAS_KITTY_TEA           , 6363) -- Tangled Tea Leaves
DAS.DefineQuest(DAS_KITTY_DRAGON        , 6357) -- Dragon Hunt

-- Reach
DAS.DefineQuest(DAS_PIKEYS_TREAS        , 6585) -- Discarded Treasures
DAS.DefineQuest(DAS_PIKEYS_GUIDE        , 6584) -- Guides to the Deep
DAS.DefineQuest(DAS_PIKEYS_NAMIR        , 6556) -- Namira's Perversions
DAS.DefineQuest(DAS_PIKEYS_NOTES        , 6581) -- Notes of the Void
DAS.DefineQuest(DAS_PIKEYS_RUPTU        , 6582) -- Ruptures in the Reach
DAS.DefineQuest(DAS_PIKEYS_SCHOL        , 6583) -- The Scholar's Request
DAS.DefineQuest(DAS_PIKEYS_MAGIC        , 6571) -- Magic Mycology
DAS.DefineQuest(DAS_PIKEYS_CONTA        , 6572) -- Strange Contamination
DAS.DefineQuest(DAS_PIKEYS_TAINT        , 6567) -- The Tainted Briarheart
DAS.DefineQuest(DAS_PIKEYS_MENAC        , 6573) -- Unhatched Menace
DAS.DefineQuest(DAS_PIKEYS_WITCH        , 6569) -- What's Hers is Ours
DAS.DefineQuest(DAS_PIKEYS_TALIS        , 6557) -- Wild Talismans
DAS.DefineQuest(DAS_PIKEYS_ALONE        , 6603) -- Alone in the Dark
DAS.DefineQuest(DAS_PIKEYS_DEFEN        , 6604) -- Defenders of the Reach
DAS.DefineQuest(DAS_PIKEYS_NIGHT        , 6605) -- The Language of the Night
DAS.DefineQuest(DAS_PIKEYS_LIGHT        , 6602) -- The Light of Arkthzand
DAS.DefineQuest(DAS_PIKEYS_SHRIN        , 6606) -- The Lost Shrine
DAS.DefineQuest(DAS_PIKEYS_REMNA        , 6600) -- Remnants of the Deep Folk
DAS.DefineQuest(DAS_PIKEYS_BURNA        , 6601) -- To Burn Away Evil
DAS.DefineQuest(DAS_PIKEYS_STORM        , 6558, 6559, 6659) -- Halt the Harrowstorms

-- SouthElsweyr
DAS.DefineQuest(DAS_SE_RICE             , 6422) -- A Rogue and His Rice
DAS.DefineQuest(DAS_SE_PARIAH           , 6376) -- Goutfang Pariah
DAS.DefineQuest(DAS_SE_HEAL             , 6421) -- Helping the Healers
DAS.DefineQuest(DAS_SE_DUST             , 6423) -- Dust Smote
DAS.DefineQuest(DAS_SE_FLETCH           , 6425) -- Fletching Fetching
DAS.DefineQuest(DAS_SE_SCHOL            , 6424) -- Scholarly Observations
DAS.DefineQuest(DAS_SE_CANDLE           , 6432) -- Solace By Candlelight
DAS.DefineQuest(DAS_SE_SWORD            , 6431) -- Sourcing the Ensorcelled
DAS.DefineQuest(DAS_SE_LILY             , 6436) -- Lilies for Remembrance
DAS.DefineQuest(DAS_SE_BLOOD            , 6438) -- An Answer in Blood
DAS.DefineQuest(DAS_SE_TOMES            , 6419) -- Tomes of the Tsaesci
DAS.DefineQuest(DAS_SE_MUSH             , 6437) -- Moonlit Mushrooms
DAS.DefineQuest(DAS_SE_DRAGON2          , 6434, 6435) -- The Dragonguard's Quarry
DAS.DefineQuest(DAS_SE_FILE             , 6430) -- File Under D
DAS.DefineQuest(DAS_SE_BONES            , 6428) -- Sticks and Bones
DAS.DefineQuest(DAS_SE_AWAK             , 6433) -- Rude Awakening
DAS.DefineQuest(DAS_SE_TUSK             , 6405) -- Taking Them to Tusk
DAS.DefineQuest(DAS_SE_GARD             , 6429) -- Digging Up the Garden
DAS.DefineQuest(DAS_SE_GRAVE            , 6406) -- A Lonely Grave

-- Summerset
DAS.DefineQuest(DAS_ELF_ALCHE           , 6084) -- The Abyssal Alchemist
DAS.DefineQuest(DAS_ELF_GRAVE           , 6086) -- Never Forgotten
DAS.DefineQuest(DAS_ELF_QUEEN           , 6082) -- The Sickening Sea
DAS.DefineQuest(DAS_ELF_GRIFFIN         , 6085) -- Birds of a Feather
DAS.DefineQuest(DAS_ELF_SNAKE           , 6087) -- Run Aground
DAS.DefineQuest(DAS_ELF_WILD            , 6083) -- Taming the Wild
DAS.DefineQuest(DAS_ELF_RELIC           , 6158) -- Relic Runaround
DAS.DefineQuest(DAS_ELF_PILGR           , 6152) -- Pilgrimage's End
DAS.DefineQuest(DAS_ELF_LIGHT           , 6156) -- Snuffing Out the Light
DAS.DefineQuest(DAS_ELF_SERPE           , 6159) -- Culling Serpents
DAS.DefineQuest(DAS_ELF_MEMO            , 6160) -- Struck from Memory
DAS.DefineQuest(DAS_ELF_ROSE            , 6157) -- A Rose's Beauty
DAS.DefineQuest(DAS_ELF_GEYSER          , 6166, 6202) -- Sinking Summerset

-- Telvanni
DAS.DefineQuest(DAS_NECROM_REENA        , 7039) -- Reenactment Gone Awry
DAS.DefineQuest(DAS_NECROM_TRACK        , 7040) -- Tracking Nightmares
DAS.DefineQuest(DAS_NECROM_DEVOU        , 7041) -- Devourer of Dreams
DAS.DefineQuest(DAS_NECROM_ANCIE        , 7042) -- An Ancient Omniscience
DAS.DefineQuest(DAS_NECROM_KNOWL        , 7043) -- Arcane Residue
DAS.DefineQuest(DAS_NECROM_BREAK        , 7044) -- Breaking the Chains
DAS.DefineQuest(DAS_NECROM_EGGRA        , 7033) -- Egg Raider
DAS.DefineQuest(DAS_NECROM_SNATC        , 7034) -- Snatch and Run
DAS.DefineQuest(DAS_NECROM_BOUND        , 7035) -- Bound in Secrecy
DAS.DefineQuest(DAS_NECROM_SECRR        , 7036) -- Secrets Reclaimed
DAS.DefineQuest(DAS_NECROM_SECRP        , 7037) -- Secret Protection
DAS.DefineQuest(DAS_NECROM_MANIF        , 7038) -- Manifesting Hope
DAS.DefineQuest(DAS_NECROM_NYMIC        , 7013, 7056, 7057, 7058) -- Bastion Nymic

-- Vvardenfell
DAS.DefineQuest(DAS_M_REL_ASHAL         , 5930) -- Relics of Ashalmawia
DAS.DefineQuest(DAS_M_REL_ASSAR         , 5925) -- Relics of Assarnatamat
DAS.DefineQuest(DAS_M_REL_ASHUR         , 5927) -- Relics of Ashurnabitashpi
DAS.DefineQuest(DAS_M_REL_DUSHA         , 5929) -- Relics of Dushariran
DAS.DefineQuest(DAS_M_REL_EBERN         , 5928) -- Relics of Ebernanit
DAS.DefineQuest(DAS_M_REL_MAELK         , 5926) -- Relics of Maelkashishi
DAS.DefineQuest(DAS_M_REL_YASAM         , 5924) -- Relics of Yasammidan
DAS.DefineQuest(DAS_M_HUNT_EATER        , 5911) -- Ash-Eater Hunt
DAS.DefineQuest(DAS_M_HUNT_ZEXXI        , 5907) -- Great Zexxin Hunt
DAS.DefineQuest(DAS_M_HUNT_RAZOR        , 5913) -- King Razor-Tusk Hunt
DAS.DefineQuest(DAS_M_HUNT_JAGGE        , 5910) -- Mother Jagged-Claw Hunt
DAS.DefineQuest(DAS_M_HUNT_STOMP        , 5912) -- Old Stomper Hunt
DAS.DefineQuest(DAS_M_HUNT_TARRA        , 5908) -- Tarra-Suj Hunt
DAS.DefineQuest(DAS_M_HUNT_SVEET        , 5909) -- Writhing Sveeth Hunt
DAS.DefineQuest(DAS_M_DELVE_DAEDR       , 5956) -- Daedric Disruptions
DAS.DefineQuest(DAS_M_DELVE_KWAMA       , 5962) -- Kwama Conundrum
DAS.DefineQuest(DAS_M_DELVE_MISIN       , 5961) -- Planting Misinformation
DAS.DefineQuest(DAS_M_DELVE_TAXES       , 5934) -- Tax Deduction
DAS.DefineQuest(DAS_M_DELVE_TRIBA       , 5915) -- Tribal Troubles
DAS.DefineQuest(DAS_M_DELVE_SYNDI       , 5958) -- Unsettled Syndicate
DAS.DefineQuest(DAS_M_BOSS_WUYWU        , 5918) -- A Creeping Hunger
DAS.DefineQuest(DAS_M_BOSS_SWARM        , 5865) -- Culling the Swarm
DAS.DefineQuest(DAS_M_BOSS_NILTH        , 5866) -- Oxen Free
DAS.DefineQuest(DAS_M_BOSS_SALOT        , 5904) -- Salothan's Curse
DAS.DefineQuest(DAS_M_BOSS_SIREN        , 5906) -- Siren's Song
DAS.DefineQuest(DAS_M_BOSS_APPRE        , 5916) -- The Anxious Apprentice

-- WestSkyrim
DAS.DefineQuest(DAS_GOTHS_LOSTA         , 6509) -- Lost Along the Shore
DAS.DefineQuest(DAS_GOTHS_MOONL         , 6517) -- Moonlight Kidnapping
DAS.DefineQuest(DAS_GOTHS_CIRCL         , 6518) -- Circle of Cheaters
DAS.DefineQuest(DAS_GOTHS_MOTHE         , 6519) -- Mother of Shadows
DAS.DefineQuest(DAS_GOTHS_FEAST         , 6526) -- Feasting in the Dark
DAS.DefineQuest(DAS_GOTHS_PROBL         , 6527) -- Problem Growth
DAS.DefineQuest(DAS_GOTHS_STREN         , 6493) -- The Strength of Giants
DAS.DefineQuest(DAS_GOTHS_TRAIL         , 6494) -- A Trail Gone Cold
DAS.DefineQuest(DAS_GOTHS_PRESE         , 6495) -- The Preservation of Life
DAS.DefineQuest(DAS_GOTHS_PRECI         , 6520) -- Precious Bark
DAS.DefineQuest(DAS_GOTHS_DWEME         , 6523) -- Dwemer Disassembly
DAS.DefineQuest(DAS_GOTHS_SPIRI         , 6524) -- Spiritual Release
DAS.DefineQuest(DAS_GOTHS_STORM         , 6512, 6528) -- Halt the Harrowstorms

-- WestWeald
DAS.DefineQuest(DAS_WWEALD_SPINN        , 7109) -- Spinning Out
DAS.DefineQuest(DAS_WWEALD_FATEE        , 7116) -- Fate-Eater
DAS.DefineQuest(DAS_WWEALD_TRAIN        , 7117) -- Training Camp
DAS.DefineQuest(DAS_WWEALD_BALEF        , 7118) -- Baleful Bluffs
DAS.DefineQuest(DAS_WWEALD_RECOL        , 7119) -- Recollection Rendezvous
DAS.DefineQuest(DAS_WWEALD_HAZAR        , 7120) -- Hazardous Waters
DAS.DefineQuest(DAS_WWEALD_VENOM        , 7108) -- Venom Hunt
DAS.DefineQuest(DAS_WWEALD_LOANR        , 7111) -- Loan Recall
DAS.DefineQuest(DAS_WWEALD_TRINK        , 7112) -- Trinkets from the Reach
DAS.DefineQuest(DAS_WWEALD_CALAM        , 7113) -- A Calamitous Error
DAS.DefineQuest(DAS_WWEALD_STUDY        , 7114) -- A Study in Tharriker
DAS.DefineQuest(DAS_WWEALD_RUINO        , 7115) -- Ruinous Evaluation
DAS.DefineQuest(DAS_WWEALD_INCUR        , 7110, 7182) -- Mirrormoor Incursion

-- Wrothgar
DAS.DefineQuest(DAS_W_POACHERS          , 5518) -- Meat for the Masses
DAS.DefineQuest(DAS_W_EDU               , 5524) -- Reeking of Foul Play
DAS.DefineQuest(DAS_W_NYZ               , 5523) -- Snow and Steam
DAS.DefineQuest(DAS_W_CORI              , 5521) -- Nature's Bounty
DAS.DefineQuest(DAS_W_DOLMEN            , 5522) -- Heresy of Ignorance
DAS.DefineQuest(DAS_W_OGRE              , 5519) -- Scholarly Salvage
DAS.DefineQuest(DAS_W_HARPIES           , 5507) -- Breakfast of the Bizarre
DAS.DefineQuest(DAS_W_SPIRITS           , 5515) -- Free Spirits
DAS.DefineQuest(DAS_W_DURZOGS           , 5514) -- Getting a Bellyful
DAS.DefineQuest(DAS_W_DWEMER            , 5509) -- Parts of the Whole
DAS.DefineQuest(DAS_W_WEREWOLVES        , 5504) -- The Skin Trade
DAS.DefineQuest(DAS_W_THAT_OTHER        , 5505) -- Fire in the Hold

