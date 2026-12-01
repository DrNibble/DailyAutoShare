DailyAutoShare = DailyAutoShare or {}
DAS_STRINGS_LOCALE = DAS_STRINGS_LOCALE or {}
local strings  = {
	-- Key bindings
	DAS_SI_TOGGLE			= "切换显示/隐藏",
	DAS_SI_MINIMISE			= "切换最小化",

	-- GUI
	-- Drag bar button tooltips
	DAS_GUI_BTN_LOCK		= "锁定窗口",
	DAS_GUI_BTN_UNLOCK		= "解锁窗口",
	DAS_GUI_BTN_HIDE		= "隐藏 DailyAutoShare",
	DAS_GUI_BTN_REFRESH		= "刷新",
	DAS_GUI_BTN_MINIMISE	= "最小化窗口",
	DAS_GUI_BTN_MAXIMISE	= "最大化窗口",

	-- QuestList button tooltips
	DAS_GUI_INVITE_TRUE		= "自动邀请已|c89FFE3开启|r",
	DAS_GUI_INVITE_FALSE	= "自动邀请已|cDF6C00关闭|r",
	DAS_GUI_ACCEPT_TRUE		= "|c89FFE3自动接受|r共享的日常任务",
	DAS_GUI_ACCEPT_FALSE	= "|cDF6C00不会自动接受|r日常任务",
	DAS_GUI_SHARE_TRUE		= "有成员加入队伍或在队伍聊天中输入“share”时，会|c89FFE3自动共享|r你进行中的日常任务。\n\n右键点击可立即共享进行中的任务",
	DAS_GUI_SHARE_FALSE		= "|cDF6C00不会自动共享|r你进行中的日常任务。\n\n右键点击可强制共享",
	DAS_GUI_BTN_SPAM		= "点击在区域聊天中发布",
	DAS_GUI_BTN_SPAM_ASK	= "点击询问未完成或进行中的日常任务",
	DAS_GUI_BTN_DONATE		= "请访问 GitHub 页面提出你的意见、愿望和感谢！\n|c89FFE3— <3 manavortex 和团队|r",

	-- Quest tooltips
	DAS_GUI_SUBLIST_OPEN	= "点击打开任务列表",
	DAS_GUI_Q_IS_DONE		= "今天已完成",  -- quest state 0
	DAS_GUI_Q_IS_OPEN		= "尚未完成",  -- quest state 1
	DAS_GUI_Q_IS_ACTIVE		= "进行中",  -- quest state 2
	DAS_GUI_Q_BINGO			= "\n宾果代码为 <<1>>",  -- 1 is the bingo code
	DAS_GUI_Q_TIP			= "<<1>> |c<<2>><<3>>|r<<4>>",  -- 1 is Quest Name, 2 is colour, 3 is the quest state, 4 is either DAS_GUI_Q_BINGO or nothing
	DAS_GUI_Q_PREREQ		= "|c<<2>>需要先完成前置任务：|r\n• <<1>>",  -- 1 is Quest Name, 2 is colour
	DAS_GUI_Q_RMB_TIP		= "右键点击查看选项",

	-- Quest context menu
	DAS_GUI_CTX_SUBLIST		= "切换任务列表",
	DAS_GUI_CTX_SPAM		= "发布",
	DAS_GUI_CTX_SHARE		= "共享",
	DAS_GUI_CTX_TRACK		= "→ 追踪",
	DAS_GUI_CTX_ABANDON		= "|cFF0000放弃|r",
	DAS_GUI_CTX_OPEN_TRUE	= "标记为已完成",
	DAS_GUI_CTX_OPEN_FALSE	= "标记为未完成",

	-- Settings panel
	DAS_MENU_URI_LOC		= "https://github.com/manavortex/DailyAutoShare/issues",
	DAS_MENU_H_GENERAL		= "常规设置",
	DAS_MENU_CB_GLOBAL		= "账号通用设置",
	DAS_MENU_CB_GLOBAL_TIP	= "所有角色使用相同的设置？",
	DAS_MENU_CB_HIDE		= "隐藏窗口",
	DAS_MENU_CB_HIDE_NA		= "在未激活的区域中隐藏",
	DAS_MENU_CB_HIDE_NA_TIP	= "通常已完成的日常任务会显示在列表中。勾选后将其隐藏。",
	-- activate menu
	DAS_MENU_CB_SUB_ENABLE	= "启用",
	DAS_MENU_CB_SUB_HIDE	= "隐藏",
	DAS_MENU_CB_SUB_HIDE_T	= "在界面列表中隐藏这些任务，但继续共享",
	DAS_MENU_SM_ACT			= "在以下位置启用 DailyAutoShare...",
	DAS_MENU_SM_ACT_TIP		= "为所列区域和活动启用或停用此插件。",
	DAS_MENU_H_ZONES		= "区域：",
	DAS_MENU_CB_BWOOD		= "Blackwood / 黑木",
	DAS_MENU_CB_CCITY		= "Clockwork City / 发条城",
	DAS_MENU_SM_CCITY		= "发条城选项",
	DAS_MENU_CB_CC_DELV		= "黄铜要塞：地穴",
	DAS_MENU_CB_CC_DELV_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（黄铜要塞）\n需要完成以下前置任务之一：\n• <<2>>\n• <<3>>",  -- 1 is DAS_QUEST_CC_NOVICE
	DAS_MENU_CB_CC_BOSS		= "黄铜要塞：世界首领",
	DAS_MENU_CB_CC_BOSS_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（黄铜要塞）",  -- 1 is DAS_QUEST_CC_ROBOT
	DAS_MENU_CB_CC_SLAG		= "熔渣镇：采集日常",
	DAS_MENU_CB_CC_SLAG_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（黄铜要塞）",  -- 1 is DAS_QUEST_CC_ORC
	DAS_MENU_CB_CC_CROW		= "熔渣镇：黑羽宫廷",
	DAS_MENU_CB_CC_CROW_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（黄铜要塞）\n需要将区域剧情推进到以下任务之后：\n• <<2>>",  -- 1 is DAS_QUEST_CC_CROW
	DAS_MENU_CB_CRAG		= "Craglorn / 克拉格洛恩",
	DAS_MENU_CB_CYRO		= "Cyrodiil / 赛瑞迪尔 — 联盟基地",
	DAS_MENU_CB_CYRO_TIP	= "仅支持自动接受和自动交付",
	DAS_MENU_CB_DEADL		= "Fargrave & The Deadlands / 法格雷夫与死亡之地",
	DAS_MENU_CB_FRSNG		= "Galen & Y'ffelon / 盖伦与伊费隆",
	DAS_MENU_CB_DARKB		= "Gold Coast / 黄金海岸",
	DAS_MENU_CB_THGLD		= "Hew's Bane / 修之祸",
	DAS_MENU_CB_HIILE		= "High Isle & Amenos / 高岛与阿美诺斯",
	DAS_MENU_CB_GOLDR		= "West Weald / 西威尔德",
	DAS_MENU_CB_MURK		= "Murkmire / 默克沼泽",
	DAS_MENU_SM_MURK		= "默克沼泽选项",
	DAS_MENU_CB_MM_DELV		= "利尔莫斯：地穴",
	DAS_MENU_CB_MM_DELV_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（利尔莫斯）\n需要完成以下前置任务：\n• <<2>>",  -- 1 is DAS_SLAVES_QUEST1
	DAS_MENU_CB_MM_BOSS		= "利尔莫斯：世界首领",
	DAS_MENU_CB_MM_BOSS_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（利尔莫斯）\n需要完成以下前置任务：\n• <<2>>",  -- 1 is DAS_SLAVES_QUEST3
	DAS_MENU_CB_MM_ROOT		= "根语村",
	DAS_MENU_CB_MM_ROOT_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（根语村）\n需要完成区域剧情",  -- 1 is DAS_SLAVES_QUEST2
	DAS_MENU_CB_NELWR		= "Northern Elsweyr / 北埃尔斯韦尔",
	DAS_MENU_CB_PIKEYS		= "The Reach / 裂谷地",
	DAS_MENU_CB_SELWR		= "Southern Elsweyr / 南埃尔斯韦尔",
	DAS_MENU_SM_SELWR		= "南埃尔斯韦尔选项",
	DAS_MENU_CB_SE_DELV		= "森查尔：地穴",
	DAS_MENU_CB_SE_DELV_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（森查尔）",  -- 1 is DAS_QUEST_SE_DELVE
	DAS_MENU_CB_SE_BOSS		= "森查尔：世界首领",
	DAS_MENU_CB_SE_BOSS_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（森查尔）",  -- 1 is DAS_QUEST_SE_BOSS
	DAS_MENU_CB_SE_MOON		= "潮汐堡：新月",
	DAS_MENU_CB_SE_MOON_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（龙卫圣所）\n需要将区域剧情推进到以下任务之后：\n• <<2>>",  -- 1 is DAS_QUEST_SE_DELVE2
	DAS_MENU_CB_ELVES		= "Summerset / 夏暮岛",
	DAS_MENU_CB_NECROM		= "泰尔瓦尼半岛与伪典界",
	DAS_MENU_CB_MWIND		= "Vvardenfell / 瓦登菲尔",
	DAS_MENU_SM_MWIND		= "瓦登菲尔选项",
	DAS_MENU_CB_M_RELC		= "灰地人：遗物",
	DAS_MENU_CB_M_RELC_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（奥德鲁恩）\n需要完成以下前置任务：\n• <<2>>\n• <<3>>",  -- 1 is DAS_QUEST_M_NUMANI
	DAS_MENU_CB_M_HUNT		= "灰地人：狩猎",
	DAS_MENU_CB_M_HUNT_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（奥德鲁恩）\n需要完成以下前置任务：\n• <<2>>\n• <<3>>",  -- 1 is DAS_QUEST_M_ASHLANDER
	DAS_MENU_CB_M_DELV		= "维维克：地穴",
	DAS_MENU_CB_M_DELV_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（维维克的正义大厅）",  -- 1 is DAS_QUEST_M_TRAYLAN
	DAS_MENU_CB_M_BOSS		= "维维克：世界首领",
	DAS_MENU_CB_M_BOSS_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（维维克的正义大厅）",  -- 1 is DAS_QUEST_M_BELERU
	DAS_MENU_CB_GOTHS		= "Western Skyrim / 西天际",
	DAS_MENU_CB_ORCS		= "Wrothgar / 洛斯加",
	DAS_MENU_H_GUILDS		= "公会活动：",
	DAS_MENU_CB_GUILD		= "战士公会 / 法师公会 / 无畏者",
	DAS_MENU_SM_GUILD		= "公会日常任务选项",
	DAS_MENU_CB_G_FG		= "战士公会",
	DAS_MENU_CB_G_FG_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（各联盟首都的战士公会大厅内）",
	DAS_MENU_CB_G_FG_HIDE	= "在首都中隐藏",
	DAS_MENU_CB_G_MG		= "法师公会",
	DAS_MENU_CB_G_MG_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（各联盟首都的法师公会大厅内）",
	DAS_MENU_CB_G_MG_HIDE	= "在首都中隐藏",
	DAS_MENU_CB_G_UD		= "无畏者",
	DAS_MENU_CB_G_UD_TIP	= "任务发布者是 |cFFFFFF<<1>>|r（各联盟首都的无畏者据点）",
	DAS_MENU_CB_G_UD_HIDE	= "在首都中隐藏",
	DAS_MENU_H_EVENTS		= "节日：",
	DAS_MENU_CB_E_NL		= "新生节",
	DAS_MENU_CB_E_NL_TIP	= "启用新生节",
	-- invite menu
	DAS_MENU_SM_INVITE		= "邀请文本与行为",
	DAS_MENU_TB_QST			= "任务共享文本",
	DAS_MENU_TB_QST_TIP		= "发布任务共享时生成的文本。\n<<1>> 将被替换为任务名称，<<2>> 将被替换为宾果代码。\n省略其中之一即可移除对应参数；两者都省略则会显得很滑稽。",
	DAS_MENU_TB_QSTEO		= "“任选其一”文本",
	DAS_MENU_TB_QSTEO_TIP	= "当要发布多个任务时，DAS 会把此文本加在宾果代码列表之前。如果不在意语法，可以删除或改成别的内容。",
	DAS_MENU_BTN_QSTRST		= "重置",
	DAS_MENU_BTN_QSTRST_TIP	= "将任务共享文本重置为默认值",
	DAS_MENU_CB_WOMOD		= "使用仅密语模式",
	DAS_MENU_CB_WOMOD_TIP	= "这将忽略区域聊天中的宾果刷屏！",
	DAS_MENU_TB_WOT			= "仅密语文本",
	DAS_MENU_TB_WOT_TIP		= "将替换上方任务共享文本中 <<1>> 之后的所有内容",
	DAS_MENU_H_GLDAUTOINV	= "来自公会聊天的自动邀请",
	DAS_MENU_DD_GAI			= "自动邀请来自以下公会聊天...",
	DAS_MENU_DD_GAI_TIP		= "插件应监听哪个公会？",
	DAS_MENU_DD_GAI_NONE	= "（无）",
	DAS_MENU_TB_GAICODE		= "自动邀请代码",
	DAS_MENU_TB_GAICODE_TIP	= "留空则禁用。\n设置为 |cFFFFFFblah|r 后，收到 |cFFFFFF+blah|r 时自动邀请，依此类推",
	DAS_MENU_CB_GCHAT		= "监听所有公会聊天中的宾果代码",
	-- gui menu
	DAS_MENU_H_GUI			= "DAS 窗口外观与操作",
	DAS_MENU_CB_GUILOCK		= "锁定窗口位置",
	DAS_MENU_CB_TTRIGHT		= "在右侧显示提示和子列表",
	DAS_MENU_CB_TTRIGHT_TIP	= "关闭后，提示和子列表将显示在左侧",
	DAS_MENU_CB_GUIUP		= "向上展开而非向下展开",
	DAS_MENU_CB_GUIUP_TIP	= "勾选后，任务列表将显示在拖动栏上方而不是下方",
	DAS_MENU_CB_GUISM		= "启动时最小化",
	DAS_MENU_CB_GUISM_TIP	= "首次启动时始终最小化 DAS 窗口",
	DAS_MENU_CB_HIDE_CQ		= "所有日常任务完成后自动隐藏",
	DAS_MENU_CB_HIDE_CQ_TIP	= "勾选后，完成时将隐藏 DAS 窗口",
	DAS_MENU_CB_MINI_CQ		= "所有日常任务完成后自动最小化",
	DAS_MENU_CB_MINI_CQ_TIP	= "勾选后，完成时将最小化 DAS 窗口。当然会被“隐藏”选项覆盖。",
	DAS_MENU_CB_DEL_CQ		= "隐藏已完成的任务",
	DAS_MENU_CB_DEL_CQ_TIP	= "通常已完成的日常任务会显示在列表中。勾选后将其隐藏。",
	DAS_MENU_CB_FSIZE		= "字体大小",
	DAS_MENU_CB_FSIZE_TIP	= "调整文字大小。对于瓦登菲尔等区域，80 是个不错的起点。",
	-- automation options
	DAS_MENU_H_AUTOM		= "自动...",
	DAS_MENU_CB_ACCEPT		= "接受共享的日常任务",
	DAS_MENU_CB_ACCEPT_TIP	= "共享时接受可重复任务？",
	DAS_MENU_CB_DSKIP		= "从任务发布者处接受日常任务",
	DAS_MENU_CB_DSKIP_TIP	= "跳过日常任务 NPC 的所有对话？",
	DAS_MENU_CB_INVITE		= "根据区域聊天进行邀请",
	DAS_MENU_CB_INVITE_TIP	= "你是积极主动的类型吗？勾选此项即可自动邀请\n与 DAS 窗口中的切换按钮作用相同",
	DAS_MENU_CB_GLAIOFF		= "队伍解散时停止邀请",
	DAS_MENU_CB_GLAIOFF_TIP	= "离开队伍时停用自动邀请？",
	DAS_MENU_CB_GLASHON		= "队伍解散时重新启用自动共享",
	DAS_MENU_CB_GLASHON_TIP	= "离开队伍时重新启用任务自动共享？",
	DAS_MENU_CB_AGLSPAM		= "重新搜索时离开队伍",
	DAS_MENU_CB_AGLSPAM_TIP = "在仍处于队伍中时请求日常任务，是否自动离开队伍？",
	DAS_MENU_SL_AJBINGO		= "在区域中发出 +宾果 后，自动接受邀请 ... 秒",
	DAS_MENU_SL_AJBINGO_TIP	= "在寻找任务共享后，希望自动接受组队邀请多长时间？\n设为 0 则禁用",
	-- throttling options
	DAS_MENU_H_POLITE		= "限速",
	DAS_MENU_SL_INVTIME		= "组队邀请延迟（毫秒）",
	DAS_MENU_SL_INVTIME_TIP	= "如果创建队伍时出现掉线，请调整此项。\n1000 毫秒等于 1 秒。",
	DAS_MENU_CB_SHRTIME		= "任务共享延迟（毫秒）",
	DAS_MENU_CB_SHRTIME_TIP	= "如果新成员加入队伍时出现掉线，请调整此项。\n1000 毫秒等于 1 秒。",
	-- misc options
	DAS_MENU_CB_H_STUFF		= "杂项",
	DAS_MENU_CB_DEBUG		= "调试模式",


	-- QUEST DATA

	-- Quest names are located in the table 52420949-0 of XX.lang
	-- NPC names are located in the table 8290981-0 of XX.lang
	-- Specify NPC names with all dynamic grammar pre-applied,
	-- e.g. "La justiciar Farowël", not "justiciar Farowël^fd"


	-- Northern Elsweyr
	-- Delve dailies : NPC = Nisuzi
	DAS_QUEST_NE_DELVE      = "Nisuzi",                      -- 88072
	-- World Boss dailies : NPC = Ri'hirr
	DAS_QUEST_NE_BOSS       = "Ri'hirr",                     -- 88139
	-- Dragon Hunt dailies : NPC = Battlereeve Tanerline
	DAS_QUEST_TANERLIN      = "Battlereeve Tanerline",       -- 88741


	-- Murkmire
	-- World Boss dailies : NPC = Bolu
	DAS_SLAVES_QUEST3       = "Bolu",                    -- 85085
	-- Delve dailies : NPC = Varo Hosidias
	DAS_SLAVES_QUEST1       = "Varo Hosidias",           -- 85212
	-- Root-Whisper dailies : NPC = Tuwul
	DAS_SLAVES_QUEST2       = "Tuwul",                   -- 86275


	-- Summerset
	-- Delve dailies : NPC = Justiciar Tanorian
	-- World Boss dailies : NPC = Justiciar Farowel
	-- Geyser dailies : NPC = Battlereeve Tanerline


	-- Clockwork City
	-- Brass Fortress dailies : NPC = Clockwork Facilitator
	-- Slag Town dailies : NPC = Razgurug
	-- Apostle dailies : NPC = Novice Holli
	-- Blackfeather Court dailies : NPC = Bursar of Tributes


	-- Vvardenfell / Morrowind
	-- Ashlander relic dailies : NPC = Numani-Rasi
	DAS_LIST_M_RELIC        = "遗物：",
	-- Ashlander hunt dailies : NPC = Huntmaster Sorim-Nakar
	-- World Boss dailies : NPC = Beleru Omoril
	-- Delve dailies : NPC = Traylan Omoril


	-- Wrothgar / Orsinium
	-- Delve dailies : NPC = Guruzug
	-- World Boss dailies : NPC = Arzorag


	-- Gold coast / Dark Brotherhood
	-- Delve dailies : NPC = Bounty Board
	-- World Boss dailies : NPC = Bounty Board


	-- Hew's Bane / Thieves Guild
	-- Heists
	-- World Boss dailies
	-- Delve dailies
	DAS_QUEST_TG_HEIST      = "Heist Board",                   -- 87370069-0-20019
	DAS_QUEST_TG_REACQ      = "Reacquisition Board",           -- 87370069-0-20116
	DAS_QUEST_TG_FAREN      = "Fa'ren-dar",                    -- 69599
	DAS_QUEST_TG_SPENC      = "Spencer Rye",                   -- 69854


	-- New Life Festival
	-- Quest NPCs
	DAS_QUEST_NL_BREDA      = "Breda",                           -- 73855
	DAS_QUEST_NL_LIZARD     = "Gentle-Heart",                    -- 74198
	DAS_QUEST_NL_ORC        = "Matron Borbuga",                  -- 74207
	DAS_QUEST_NL_CAT        = "Tumira",                          -- 74066


	-- Guild dailies
	DAS_GUILD_ANCHORS       = "黑暗之锚：",
	DAS_GUILD_MADNESS       = "疯狂：",


	-- Craglorn
	-- lower
	-- upper
	-- quest npcs
	DAS_QUEST_CRA_SARA      = "Sara Benele",               -- 72619
	DAS_QUEST_CRA_GREBA     = "Greban",                    -- 72367
	DAS_QUEST_CRA_NHALA     = "Nhalan",                    -- 72629
	DAS_QUEST_CRA_RALAI     = "Ralai",                     -- 72554
	DAS_QUEST_CRA_IBRUL     = "Ibrula",                    -- 72469
	DAS_QUEST_CRA_FIGHT     = "Fights-With-Tail",          -- 72582
	DAS_QUEST_CRA_FADA      = "Fada at-Glina",             -- 72436
	DAS_QUEST_CRA_NENDI     = "Nendirume",                 -- 73118
	DAS_QUEST_CRA_GRAYP     = "The Gray Passage",          -- 87370069-0-21018
	DAS_QUEST_CRA_LASHB     = "Lashburr Tooth-Breaker",    -- 72963
	DAS_QUEST_CRA_CRUSA     = "Crusader Dalamar",          -- 73366
	DAS_QUEST_CRA_SCATT     = "Scattered-Leaves",          -- 72962
	DAS_QUEST_CRA_SAFA      = "Safa al-Satakalaam",        -- 72961
	DAS_QUEST_CRA_MERED     = "Mederic Vyger",             -- 73444
	DAS_QUEST_CRA_SALIM     = "Sali'ma",                   -- 72541
	DAS_QUEST_CRA_TISHI     = "Tishi",                     -- 72539
	DAS_QUEST_CRA_MINER     = "Minerva Lauzon",            -- 72581
	DAS_QUEST_CRA_MASTE     = "Master Timen",              -- 72267
	DAS_QUEST_CRA_GRAYM     = "The Gray Menhir",           -- 87370069-0-21024


	-- Quest NPC names
	DAS_QUEST_M_ASHLANDER   = "Huntmaster Sorim-Nakar",  -- 76010
	DAS_QUEST_M_RIVYN       = "Battlemaster Rivyn",      -- 76622
	DAS_QUEST_CC_ROBOT      = "Clockwork Facilitator",   -- 79225
	DAS_QUEST_CC_CROW       = "Bursar of Tributes",      -- 79171
	DAS_QUEST_CC_NOVICE     = "Novice Holli",            -- 79220
	DAS_QUEST_CC_THISTLE    = "Leaps-Over-Thistle",      -- 78637
	DAS_QUEST_CC_DARO       = "Adjunct Daro",            -- 78653
	DAS_QUEST_CC_TILELLE    = "Initiate Tilelle",        -- 79379
	DAS_QUEST_W_OUFA        = "Sergeant Oufa",           -- 59290
	DAS_QUEST_W_USHANG      = "Ushang the Untamed",      -- 67144
	DAS_QUEST_W_BIRKHU      = "Birkhu the Bold",         -- 67184
	DAS_QUEST_DB_ARVINA     = "Cleric Arvina",           -- 70157
	DAS_QUEST_DB_BOUNTY     = "Bounty Board",            -- 87370069-0-20444
	DAS_QUEST_CAP_CARDEA    = "Cardea Gallus",           -- 74040
	DAS_QUEST_CAP_ALVUR     = "Alvur Baren",             -- 73953
	DAS_QUEST_CAP_BOLGRUL   = "Bolgrul",                 -- 71827
	DAS_QUEST_SS_TANO       = "Justiciar Tanorian",      -- 82013
	DAS_QUEST_SS_FARO       = "Justiciar Farowel",       -- 82121
	DAS_QUEST_SS_TANE       = "Battlereeve Tanerline",   -- 82289
	DAS_QUEST_CRY_BATTLE    = "Battle Mission Board",    -- 87370069-0-11718
	DAS_QUEST_CRY_BOUNTY    = "Bounty Mission Board",    -- 87370069-0-11727
	DAS_QUEST_CRY_SCOUT     = "Scouting Mission Board",  -- 87370069-0-10045
	DAS_QUEST_CRY_WARFR     = "Warfront Mission Board",  -- 87370069-0-11719
	DAS_QUEST_DB_LARONEN    = "Laronen",                 -- 70175
	DAS_QUEST_DB_FINIA      = "Finia Sele",              -- 70185
	DAS_QUEST_DB_CODUS      = "Codus ap Dugal",          -- 70197
	DAS_QUEST_W_NEDNOR      = "Nednor",                  -- 59374
	DAS_QUEST_W_THAZEK      = "Thazeg",                  -- 67076
	DAS_QUEST_W_ARUSHNA     = "Arushna",                 -- 59532
	DAS_QUEST_W_LILYAMEH    = "Lilyameh",                -- 67178
	DAS_QUEST_W_BAGRUBESH   = "Bagrugbesh",              -- 67119
	DAS_QUEST_W_CIRANTILLE  = "Cirantille",              -- 67123
	DAS_QUEST_W_MENNINIA    = "Menninia",                -- 67021
	DAS_QUEST_W_SONOLIA     = "Sonolia Muspidius",       -- 67193
	DAS_QUEST_W_RAYNOR      = "Raynor Vanos",            -- 65557
	DAS_QUEST_M_TRAYLAN     = "Traylan Omoril",          -- 74468
	DAS_QUEST_M_BELERU      = "Beleru Omoril",           -- 74469
	DAS_QUEST_M_NUMANI      = "Numani-Rasi",             -- 76157
	DAS_QUEST_M_NARA        = "Nara Varam",              -- 76059
	DAS_QUEST_M_TIRVINA     = "Tirvina Avani",           -- 76077
	DAS_QUEST_M_DINOR       = "Dinor Salvi",             -- 74475
	DAS_QUEST_M_BRAVOSI     = "Bravosi Felder",          -- 74513
	DAS_QUEST_M_IVULEN      = "Ivulen Andromo",          -- 75960
	DAS_QUEST_M_SAVILE      = "Savile Alam",             -- 76726
	DAS_QUEST_M_KYLIA       = "Kylia Thando",            -- 76765
	DAS_QUEST_M_EVOS        = "Evos Hledas",             -- 76747
	DAS_QUEST_M_ALVES       = "Alves Droth",             -- 76382
	DAS_QUEST_M_DREDASE     = "Dredase-Hlarar",          -- 76024
	DAS_QUEST_M_VORAR       = "Vorar Vendu",             -- 76730
	DAS_QUEST_M_VALGA       = "Valga Celatus",           -- 75969
	DAS_QUEST_CC_ORC        = "Razgurug",                -- 78634
	DAS_QUEST_CC_COOK       = "Aveberl Tremouille",      -- 78643
	DAS_QUEST_CC_MINDORA    = "Mindora",                 -- 78642
	DAS_QUEST_CC_NJORD      = "Njordemar",               -- 78641
	DAS_QUEST_CC_IGMUND     = "Igmund",                  -- 78905
	DAS_QUEST_W_GURUZUG     = "Guruzug",                 -- 67019
	DAS_QUEST_W_ARZORAG     = "Arzorag",                 -- 67018


	-- Telvanni Peninsula
	-- World Boss dailies, NPC = Ordinator Nelyn
	DAS_QUEST_TP_BOSS		= "Ordinator Nelyn", 		-- 113595
	-- Exploration dailies, NPC = Ordinator Tilena
	DAS_QUEST_TP_EXPL		= "Ordinator Tilena", 		-- 113454
	-- Bastion Nymic dailies : NPC = Ordinator Tandasea
	DAS_QUEST_TP_WEVT		= "Ordinator Tandasea", 		-- 114895 & 116442


	-- Galen
	-- World Boss dailies, NPC = Druid Gastoc
	DAS_QUEST_FS_BOSS		= "Druid Gastoc", 				-- 111155
	-- Exploration dailies, NPC = Juline Courcelles
	DAS_QUEST_FS_EXPL		= "Juline Courcelles", 			-- 111153
	-- Volcanic Vent dailies, NPC = Druid Aishabeh
	DAS_QUEST_FS_VENT		= "Druid Aishabeh", 				-- 111621


	-- High Isle
	-- World Boss dailies, NPC = Parisse Plouff
	DAS_QUEST_HI_BOSS		= "Parisse Plouff", 				-- 106878
	-- Exploration dailies, NPC = Wayllod
	DAS_QUEST_HI_EXPL		= "Wayllod", 					-- 106879
	-- Volcanic Vent dailies : NPC = Druid Peeska
	DAS_QUEST_HI_VENT		= "Druid Peeska", 				-- 108335


	-- Fargrave
	-- World Boss dailies, NPC = Vaveli Indavel
	DAS_QUEST_DL_BOSS		= "Vaveli Indavel", 					-- 104381
	-- Exploration dailies, NPC = Luna Beriel
	DAS_QUEST_DL_EXPL		= "Luna Beriel", 					-- 104378


	-- Blackwood
	-- World Boss dailies : NPC = Brita Silanus
	DAS_QUEST_BW_BOSS       = "Britta Silanus",          -- 100913
	-- Delve dailies : NPC = Deetum-Jas
	DAS_QUEST_BW_DELVE      = "Deetum-Jas",              -- 100912


	-- The Reach, aye
	-- World Boss dailies : NPC = Gwenyfe, aye
	DAS_QUEST_MK_BOSS		= "Gwenyfe", 					-- 97856
	-- Delve dailies : NPC = Bralthahawn, aye
	DAS_QUEST_MK_DELVE		= "Bralthahawn", 				-- 97855
	-- Wayward Guardians dailies : NPC = Ardanir, aye
	DAS_QUEST_MK_COURIER	= "Ardanir", 					-- 99601
	-- Harrowstorm dailies : NPC = Nelldena, aye
	DAS_QUEST_MK_HRWSTMS	= "Nelldena", 					-- 97901


	-- Western Skyrim
	-- World Boss dailies : NPC = Hidaver
	DAS_QUEST_WS_BOSS		= "Hidaver", 					-- 94736
	-- Delve dailies : NPC = Tinzen
	DAS_QUEST_WS_DELVE		= "Tinzen", 						-- 94414
	-- Harrowstorm dailies : NPC = Swordthane Jylta
	DAS_QUEST_WS_HRWSTMS	= "Swordthane Jylta", 			-- 95442

	-- West Weald
	-- World Boss dailies, NPC = Lieutenant Agrance
	DAS_QUEST_WW_BOSS		= "Lieutenant Agrance", 		-- 117862
	-- Exploration dailies, NPC = Commandant Salerius
	DAS_QUEST_WW_EXPL		= "Commandant Salerius", 	-- 117861
	-- Bastion Nymic dailies : NPC = Legionary Jaida
	DAS_QUEST_WW_INCUR		= "Legionary Jaida", 		-- 117863

	-- Southern Elsweyr
	-- World Boss dailies : NPC = Bruccius Baenius
	DAS_QUEST_SE_BOSS       = "Bruccius Baenius",          -- 91767
	-- Delve dailies : NPC = Guybert Flaubert
	DAS_QUEST_SE_DELVE      = "Guybert Flaubert",          -- 91769
	-- Dragon Hunt dailies : NPC = Chizbari the Chipper
	DAS_QUEST_SE_DRAGONS    = "Chizbari the Chipper",      -- 91289
	DAS_SE_DRAGON1          = "Dawn of the Dragonguard",   -- 6444
	-- Dragonguard dailies : NPC = Dirge Truptor
	DAS_QUEST_SE_DELVE2     = "Dirge Truptor",             -- 91226
}

DAS_STRINGS_LOCALE.zh = strings
for stringId, stringValue in pairs(strings) do
	ZO_CreateStringId(stringId, stringValue)
	SafeAddVersion(stringId, 1)
end
