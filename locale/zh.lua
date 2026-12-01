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
	DAS_KITTY_FLAME         = "浇灭魔族火焰",   -- 6356
	DAS_KITTY_WIND          = "四风守卫的智慧",         -- 6359
	DAS_KITTY_RUINS         = "搜寻遗迹",       -- 6360
	DAS_KITTY_HUNGRY        = "饥饿之猫的恩惠",      -- 6361
	DAS_KITTY_STAMPEDE      = "蝮蛇的致命重击",      -- 6362
	DAS_KITTY_TEA           = "缠结的茶叶",          -- 6363
	-- World Boss dailies : NPC = Ri'hirr
	DAS_QUEST_NE_BOSS       = "Ri'hirr",                     -- 88139
	DAS_KITTY_SWORD         = "蝮蛇之剑",        -- 6377
	DAS_KITTY_WILY          = "商人的恐惧",         -- 6378
	DAS_KITTY_NIGHTMARE     = "一场清醒的噩梦",          -- 6379
	DAS_KITTY_DEATH         = "新的一天，新的死亡。",  -- 6380
	DAS_KITTY_DUO           = "一对邪恶残忍的搭档",             -- 6381
	DAS_KITTY_SENCHE        = "腐烂森切",         -- 6382
	-- Dragon Hunt dailies : NPC = Battlereeve Tanerline
	DAS_QUEST_TANERLIN      = "Battlereeve Tanerline",       -- 88741
	DAS_KITTY_DRAGON        = "猎龙",                 -- 6357


	-- Murkmire
	-- World Boss dailies : NPC = Bolu
	DAS_SLAVES_QUEST3       = "Bolu",                    -- 85085
	DAS_SLAVES_BOSS_1       = "坟墓周遭",     -- 6233
	DAS_SLAVES_BOSS_5       = "古老的生物",              -- 6234
	DAS_SLAVES_BOSS_3       = "古老的器物",             -- 6235
	DAS_SLAVES_BOSS_2       = "坟墓期望",      -- 6236
	DAS_SLAVES_BOSS_6       = "墓地纪念物",          -- 6237
	DAS_SLAVES_BOSS_4       = "老对手们",             -- 6238
	-- Delve dailies : NPC = Varo Hosidias
	DAS_SLAVES_QUEST1       = "Varo Hosidias",           -- 85212
	DAS_SLAVES_DELVE_6      = "言辞之重",     -- 6247
	DAS_SLAVES_DELVE_3      = "古老卷轴",             -- 6248
	DAS_SLAVES_DELVE_1      = "古旧护甲",           -- 6253
	DAS_SLAVES_DELVE_4      = "神圣蜡烛",          -- 6264
	DAS_SLAVES_DELVE_5      = "屠杀工具",      -- 6267
	DAS_SLAVES_DELVE_2      = "坟墓主题",    -- 6268
	-- Root-Whisper dailies : NPC = Tuwul
	DAS_SLAVES_QUEST2       = "Tuwul",                   -- 86275
	DAS_SLAVES_ROOT_1       = "疗愈芦荟",         -- 6286
	DAS_SLAVES_ROOT_4       = "富含营养的蘑菇",  -- 6287
	DAS_SLAVES_ROOT_2       = "退缩的使者",        -- 6288
	DAS_SLAVES_ROOT_5       = "隐藏的物资",     -- 6289
	DAS_SLAVES_ROOT_3       = "护体皮革",   -- 6290


	-- Summerset
	-- Delve dailies : NPC = Justiciar Tanorian
	DAS_ELF_PILGR           = "朝圣的终点",        -- 6152
	DAS_ELF_LIGHT           = "扑灭亮光",  -- 6156
	DAS_ELF_ROSE            = "玫瑰之美",         -- 6157
	DAS_ELF_RELIC           = "逃跑的圣遗物",         -- 6158
	DAS_ELF_SERPE           = "礁蛇之灾",        -- 6159
	DAS_ELF_MEMO            = "回忆来袭",      -- 6160
	-- World Boss dailies : NPC = Justiciar Farowel
	DAS_ELF_QUEEN           = "令人作呕的大海",       -- 6082
	DAS_ELF_WILD            = "驯服野性",         -- 6083
	DAS_ELF_ALCHE           = "海渊炼金术士",   -- 6084
	DAS_ELF_GRIFFIN         = "一丘之貉",      -- 6085
	DAS_ELF_GRAVE           = "永垂不朽",         -- 6086
	DAS_ELF_SNAKE           = "搁浅",             -- 6087
	-- Geyser dailies : NPC = Battlereeve Tanerline
	DAS_ELF_GEYSER          = "淹没夏暮岛",       -- 6166 & 6202


	-- Clockwork City
	-- Brass Fortress dailies : NPC = Clockwork Facilitator
	DAS_CLOCK_IMP           = "激怒瑕疵体",     -- 6076
	DAS_CLOCK_FOE           = "羽翼丰满的敌人",       -- 6077
	-- Slag Town dailies : NPC = Razgurug
	DAS_CLOCK_CRAFT_WOOD    = "燃烧吧火焰",         -- 6037
	DAS_CLOCK_CRAFT_SMITH   = "每日一磨",              -- 6038
	DAS_CLOCK_CRAFT_CLOTH   = "松散丝线",              -- 6039
	DAS_CLOCK_CRAFT_WATER   = "黏乎乎的方案",          -- 6040
	DAS_CLOCK_CRAFT_RUNE    = "魔法积聚",     -- 6041
	DAS_CLOCK_CRAFT_ALCH    = "苦涩的药丸",              -- 6042
	-- Apostle dailies : NPC = Novice Holli
	DAS_CLOCK_DELVE_MISP    = "不合时宜的阴影",         -- 6073
	DAS_CLOCK_DELVE_AGAI    = "再进暗影",     -- 6079
	DAS_CLOCK_DELVE_MALF    = "暗影故障",       -- 6080
	DAS_CLOCK_DELVE_FANS    = "给风扇上油",            -- 6081
	DAS_CLOCK_DELVE_FILT    = "更换滤水器",       -- 6088
	DAS_CLOCK_DELVE_COMM    = "更换换向器",  -- 6089
	-- Blackfeather Court dailies : NPC = Bursar of Tributes
	DAS_CLOCK_CROW_NIBB     = "零星碎片",           -- 6070
	DAS_CLOCK_CROW_MORS     = "点心与啄食",          -- 6071
	DAS_CLOCK_CROW_RESP     = "没大没小",        -- 6072
	DAS_CLOCK_CROW_TRIB     = "贡品问题",       -- 6106
	DAS_CLOCK_CROW_LEIS     = "闲暇时光",        -- 6107
	DAS_CLOCK_CROW_GLIT     = "闪闪发光",          -- 6110


	-- Vvardenfell / Morrowind
	-- Ashlander relic dailies : NPC = Numani-Rasi
	DAS_LIST_M_RELIC        = "遗物：",
	DAS_M_REL_YASAM         = "雅萨米丹的圣遗物",       -- 5924
	DAS_M_REL_ASSAR         = "阿萨尔纳塔马特的圣遗物",     -- 5925
	DAS_M_REL_MAELK         = "麦尔卡什什的圣遗物",     -- 5926
	DAS_M_REL_ASHUR         = "阿舒那比塔什皮的圣遗物",  -- 5927
	DAS_M_REL_EBERN         = "埃贝纳尼特的圣遗物",        -- 5928
	DAS_M_REL_DUSHA         = "杜沙里兰的圣遗物",       -- 5929
	DAS_M_REL_ASHAL         = "阿沙尔马维亚的圣遗物",       -- 5930
	-- Ashlander hunt dailies : NPC = Huntmaster Sorim-Nakar
	DAS_M_HUNT_ZEXXI        = "大泽克辛狩猎",          -- 5907
	DAS_M_HUNT_TARRA        = "狩猎塔拉-苏吉",             -- 5908
	DAS_M_HUNT_SVEET        = "狩猎翻滚斯维斯",       -- 5909
	DAS_M_HUNT_JAGGE        = "狩猎锯齿螯母",    -- 5910
	DAS_M_HUNT_EATER        = "狩猎噬灰者",             -- 5911
	DAS_M_HUNT_STOMP        = "狩猎古老践踏者",           -- 5912
	DAS_M_HUNT_RAZOR        = "尖牙王狩猎",       -- 5913
	-- World Boss dailies : NPC = Beleru Omoril
	DAS_M_BOSS_SWARM        = "屠杀虫群",          -- 5865
	DAS_M_BOSS_NILTH        = "除掉公牛",                  -- 5866
	DAS_M_BOSS_SALOT        = "塞洛珊的诅咒",           -- 5904
	DAS_M_BOSS_SIREN        = "海妖之歌",               -- 5906
	DAS_M_BOSS_APPRE        = "不安的学徒",     -- 5916
	DAS_M_BOSS_WUYWU        = "骇人饿鬼",          -- 5918
	-- Delve dailies : NPC = Traylan Omoril
	DAS_M_DELVE_TRIBA       = "部落麻烦",            -- 5915
	DAS_M_DELVE_TAXES       = "课税减免",              -- 5934
	DAS_M_DELVE_DAEDR       = "魔族干扰",        -- 5956
	DAS_M_DELVE_SYNDI       = "无可立足的组织",        -- 5958
	DAS_M_DELVE_MISIN       = "偷梁换柱",    -- 5961
	DAS_M_DELVE_KWAMA       = "克瓦玛虫之谜",            -- 5962


	-- Wrothgar / Orsinium
	-- Delve dailies : NPC = Guruzug
	DAS_W_WEREWOLVES        = "皮毛贸易",            -- 5504
	DAS_W_THAT_OTHER        = "要塞之火",          -- 5505
	DAS_W_HARPIES           = "奇异早餐",  -- 5507
	DAS_W_DWEMER            = "整体的组成部分",        -- 5509
	DAS_W_DURZOGS           = "吃得饱饱",        -- 5514
	DAS_W_SPIRITS           = "被解放的灵魂",              -- 5515
	-- World Boss dailies : NPC = Arzorag
	DAS_W_POACHERS          = "为大伙准备的肉",       -- 5518
	DAS_W_OGRE              = "学术救助",         -- 5519
	DAS_W_CORI              = "大自然的恩惠",           -- 5521
	DAS_W_DOLMEN            = "无知的异端",       -- 5522
	DAS_W_NYZ               = "雪与蒸汽",            -- 5523
	DAS_W_EDU               = "臭气熏天的演出",      -- 5524


	-- Gold coast / Dark Brotherhood
	-- Delve dailies : NPC = Bounty Board
	DAS_DB_EVIL             = "被埋葬的邪恶",             -- 5603
	DAS_DB_GOOD             = "公众利益",         -- 5604
	-- World Boss dailies : NPC = Bounty Board
	DAS_DB_MINO             = "若隐若现的阴影",         -- 5605
	DAS_DB_ARENA            = "观众的咆哮声",  -- 5606


	-- Hew's Bane / Thieves Guild
	-- Heists
	DAS_HEWS_HDEAD          = "盗窃任务：死亡洞穴大厅",       -- 5536
	DAS_HEWS_HHIDE          = "盗窃任务：找到躲藏处",           -- 5572
	DAS_HEWS_HUNDE          = "盗窃任务：地下墓室",  -- 5573
	DAS_HEWS_HGLIT          = "盗窃任务：闪耀岩洞",      -- 5575
	DAS_HEWS_HSECL          = "盗窃任务：偏僻下水道",        -- 5577
	-- World Boss dailies
	DAS_HEWS_KOEST          = "丢失的珍珠",               -- 5586
	DAS_HEWS_THRAL          = "奴隶湾",                   -- 5587
	-- Delve dailies
	DAS_HEWS_BAHRA          = "青春的回忆",             -- 5588
	DAS_HEWS_SHARK          = "水手的烟斗",             -- 5589
	DAS_QUEST_TG_HEIST      = "Heist Board",                   -- 87370069-0-20019
	DAS_QUEST_TG_REACQ      = "Reacquisition Board",           -- 87370069-0-20116
	DAS_QUEST_TG_FAREN      = "Fa'ren-dar",                    -- 69599
	DAS_QUEST_TG_SPENC      = "Spencer Rye",                   -- 69854


	-- New Life Festival
	DAS_NL_EASTMARCH        = "雪熊跳水",                -- 5811
	DAS_NL_REAPERSMARCH     = "五爪盗术试炼",  -- 5834
	DAS_NL_STONEFALLS       = "熔岩步重踏舞",                 -- 5837
	DAS_NL_AURIDON          = "泥球狂欢",              -- 5838
	DAS_NL_ALIKR            = "烽火冲刺",              -- 5839
	DAS_NL_STORMHAVEN       = "城堡魅力挑战",          -- 5845
	DAS_NL_GRAHTWOOD        = "战争孤儿之旅",            -- 5852
	DAS_NL_SHADOWFEN        = "鱼之恩赐盛宴",                 -- 5855
	DAS_NL_BETNIKH          = "石牙乱斗",                 -- 5856
	-- Quest NPCs
	DAS_QUEST_NL_BREDA      = "Breda",                           -- 73855
	DAS_QUEST_NL_LIZARD     = "Gentle-Heart",                    -- 74198
	DAS_QUEST_NL_ORC        = "Matron Borbuga",                  -- 74207
	DAS_QUEST_NL_CAT        = "Tumira",                          -- 74066


	-- Guild dailies
	DAS_GUILD_ANCHORS       = "黑暗之锚：",
	DAS_GUILD_MADNESS       = "疯狂：",
	DAS_FG_ALIKR            = "阿里克尔沙漠的暗锚",     -- 5786
	DAS_FG_AURID            = "奥瑞敦的暗锚",           -- 5793
	DAS_FG_BANGK            = "班古莱的暗锚",         -- 5787
	DAS_FG_DESHA            = "迪沙安的暗锚",           -- 5789
	DAS_FG_EASTM            = "东境的暗锚",         -- 5791
	DAS_FG_GLENU            = "格伦姆布拉的暗锚",         -- 5833
	DAS_FG_GRAHT            = "格拉特森林的暗锚",         -- 5794
	DAS_FG_GREEN            = "绿荫的暗锚",        -- 5796
	DAS_FG_MALAB            = "马拉巴尔石山的暗锚",       -- 5795
	DAS_FG_REAPE            = "收割者之境的暗锚",    -- 5797
	DAS_FG_RIFT             = "裂谷的暗锚",          -- 5792
	DAS_FG_RIVEN            = "破碎尖顶的暗锚",        -- 5785
	DAS_FG_SHADO            = "暗影沼泽的暗锚",         -- 5790
	DAS_FG_STONE            = "石落的暗锚",        -- 5788
	DAS_FG_STORM            = "风暴港的暗锚",        -- 5784
	DAS_MG_ALIKR            = "阿里克尔沙漠的疯狂",          -- 5814
	DAS_MG_AURID            = "奥瑞敦的疯狂",                -- 5816
	DAS_MG_BANGK            = "班古莱的疯狂",              -- 5818
	DAS_MG_DESHA            = "迪沙安的疯狂",                -- 5819
	DAS_MG_EASTM            = "东境的疯狂",              -- 5820
	DAS_MG_GLENU            = "格伦姆布拉的疯狂",              -- 5822
	DAS_MG_GRAHT            = "格拉特森林的疯狂",              -- 5823
	DAS_MG_GREEN            = "绿荫的疯狂",             -- 5824
	DAS_MG_MALAB            = "马拉巴尔石山的疯狂",            -- 5825
	DAS_MG_REAPE            = "收割者之境的疯狂",         -- 5826
	DAS_MG_RIFT             = "裂谷的疯狂",               -- 5831
	DAS_MG_RIVEN            = "破碎尖顶的疯狂",             -- 5827
	DAS_MG_SHADO            = "暗影沼泽的疯狂",              -- 5828
	DAS_MG_STONE            = "石落的疯狂",             -- 5829
	DAS_MG_STORM            = "风暴港的疯狂",             -- 5830
	DAS_UD_ALIKR            = "阿里克尔沙漠的熔火珍珠",    -- 5745
	DAS_UD_AURID            = "奥瑞敦隐藏的黑暗",        -- 5798
	DAS_UD_BANGK            = "班古莱的古老军备",    -- 5733
	DAS_UD_DESHA            = "迪沙安的原神结界",         -- 5735
	DAS_UD_EASTM            = "东境的冰冷阴谋",         -- 5779
	DAS_UD_GLENU            = "红鸦洗劫格伦姆布拉。",     -- 5739
	DAS_UD_GRAHT            = "格拉特森林的野精灵首饰",      -- 5738
	DAS_UD_GREEN            = "绿荫的厨房正义",    -- 5853
	DAS_UD_MALAB            = "马拉巴尔石山的摄魂陷阱",    -- 5734
	DAS_UD_REAPE            = "收割者之境的吉祥物盗窃事件",    -- 5744
	DAS_UD_RIFT             = "点燃裂谷的柴堆",        -- 5802
	DAS_UD_RIVEN            = "破碎尖顶的黑暗之花",     -- 5808
	DAS_UD_SHADO            = "暗影沼泽的给予与接受",        -- 5778
	DAS_UD_STONE            = "石落的矮人圣遗物",      -- 5737
	DAS_UD_STORM            = "被诅咒的风暴港饰物",      -- 5800


	-- Craglorn
	-- lower
	DAS_CRAG_HERMY          = "求索者档案馆",      -- 5749
	DAS_CRAG_SHADA          = "莎达的堕落之城",  -- 5750
	DAS_CRAG_TUWHACCA       = "拉尼扎的试炼",    -- 5751
	DAS_CRAG_NEREID         = "水域污染",           -- 5754
	DAS_CRAG_ELINHIR        = "至尊威力",             -- 5755
	DAS_CRAG_SARA           = "临界质量",             -- 5756
	DAS_CRAG_NEDE           = "战斗之由",       -- 5762
	-- upper
	DAS_CRAG_HITMAN         = "更为真实的獠牙",           -- 5764
	DAS_CRAG_KIDNAP         = "被活捉",               -- 5765
	DAS_CRAG_SCALES         = "铁与鳞",           -- 5766
	DAS_CRAG_NIRNCRUX       = "奈恩之血",         -- 5767
	DAS_CRAG_NECRO          = "背叛者的灵魂",     -- 5770
	DAS_CRAG_DUNGEON        = "脱笼而出",                   -- 5772
	DAS_CRAG_WORLDTRIP      = "灰色通道",          -- 5777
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
	DAS_NECROM_REENA		= "重演事故", 	-- 7039
	DAS_NECROM_TRACK		= "追踪梦魇", 	-- 7040
	DAS_NECROM_DEVOU		= "梦境吞噬者", 		-- 7041
	DAS_NECROM_ANCIE		= "远古的全知者", 	-- 7042
	DAS_NECROM_KNOWL		= "奥术残留物",  		-- 7043
	DAS_NECROM_BREAK		= "打破锁链", 	-- 7044
	-- Exploration dailies, NPC = Ordinator Tilena
	DAS_QUEST_TP_EXPL		= "Ordinator Tilena", 		-- 113454
	DAS_NECROM_EGGRA		= "夺蛋者", 			-- 7033
	DAS_NECROM_SNATC		= "半路截货", 		-- 7034
	DAS_NECROM_BOUND		= "秘密约缚", 		-- 7035
	DAS_NECROM_SECRR		= "已找回秘密", 		-- 7036
	DAS_NECROM_SECRP		= "秘密守护", 		-- 7037
	DAS_NECROM_MANIF		= "展现希望", 		-- 7038
	-- Bastion Nymic dailies : NPC = Ordinator Tandasea
	DAS_QUEST_TP_WEVT		= "Ordinator Tandasea", 		-- 114895 & 116442
	DAS_NECROM_NYMIC		= "Bastion Nymic", 		-- 7013 & 7056 & 7057 & 7058


	-- Galen
	-- World Boss dailies, NPC = Druid Gastoc
	DAS_QUEST_FS_BOSS		= "Druid Gastoc", 				-- 111155
	DAS_MNRCA_RECOV			= "夺回圣遗物", 			-- 6890
	DAS_MNRCA_THREE			= "三管齐下", 		-- 6891
	DAS_MNRCA_SHRIN			= "地基不稳的神龛", 	-- 6892
	DAS_MNRCA_SUNFL			= "葵花之隐", 			-- 6878
	DAS_MNRCA_WAILI			= "哭泣的树林", 				-- 6881
	DAS_MNRCA_MOTHS			= "飞蛾研究", 				-- 6889
	-- Exploration dailies, NPC = Juline Courcelles
	DAS_QUEST_FS_EXPL		= "Juline Courcelles", 			-- 111153
	DAS_MNRCA_RADIA			= "闪光纪念品", 			-- 6883
	DAS_MNRCA_VOLCA			= "火山艺术大师", 			-- 6884
	DAS_MNRCA_CRITT			= "捉捕猎物", 			-- 6885
	DAS_MNRCA_FLOWE			= "狂热花迷", 				-- 6886
	DAS_MNRCA_HELPF			= "有用的传单", 			-- 6887
	DAS_MNRCA_MARKI			= "标记道路", 			-- 6888
	-- Volcanic Vent dailies, NPC = Druid Aishabeh
	DAS_QUEST_FS_VENT		= "Druid Aishabeh", 				-- 111621
	DAS_MNRCA_VENTS			= "逼近的火山威胁", 			-- 6899 & 6901


	-- High Isle
	-- World Boss dailies, NPC = Parisse Plouff
	DAS_QUEST_HI_BOSS		= "Parisse Plouff", 				-- 106878
	DAS_IBIZA_AVARI			= "长老团的贪婪", 	-- 6803
	DAS_IBIZA_SABLE			= "黑魔骑士", 			-- 6807
	DAS_IBIZA_WILDH			= "野角之怒", 			-- 6808
	DAS_IBIZA_SERPE			= "蝮蛇召唤者", 			-- 6816
	DAS_IBIZA_ASCEN			= "飞升阴影", 			-- 6821
	DAS_IBIZA_SPECI			= "特殊试剂", 			-- 6822
	-- Exploration dailies, NPC = Wayllod
	DAS_QUEST_HI_EXPL		= "Wayllod", 					-- 106879
	DAS_IBIZA_ARCAN			= "秘术研究", 			-- 6809
	DAS_IBIZA_FINAL			= "最终安宁", 				-- 6805
	DAS_IBIZA_SEEKA			= "搜寻并摧毁", 			-- 6815
	DAS_IBIZA_PRISO			= "囚犯问题", 			-- 6818
	DAS_IBIZA_PIRAT			= "海盗麻烦", 			-- 6825
	DAS_IBIZA_DRUID			= "德鲁伊研究", 			-- 6826
	-- Volcanic Vent dailies : NPC = Druid Peeska
	DAS_QUEST_HI_VENT		= "Druid Peeska", 				-- 108335
	DAS_IBIZA_VENTS			= "消除威胁", 			-- 6812 & 6813


	-- Fargrave
	-- World Boss dailies, NPC = Vaveli Indavel
	DAS_QUEST_DL_BOSS		= "Vaveli Indavel", 					-- 104381
	DAS_MDAG_DANGE			= "危险的生意", 				-- 6716
	DAS_MDAG_MINDS			= "真视之眼", 					-- 6717
	DAS_MDAG_UNMAK			= "毁灭者的宝藏", 				-- 6718
	DAS_MDAG_CAREL			= "大意酿污染", 			-- 6719
	DAS_MDAG_RETRI			= "状况外的寻物之旅", 			-- 6720
	DAS_MDAG_PARAL			= "瘫痪的教训", 			-- 6721
	-- Exploration dailies, NPC = Luna Beriel
	DAS_QUEST_DL_EXPL		= "Luna Beriel", 					-- 104378
	DAS_MDAG_PROPA			= "宣传被终止", 			-- 6710
	DAS_MDAG_BRAND			= "烙印之火教养院圣遗物", 	-- 6711
	DAS_MDAG_FORGO			= "被遗忘的陪葬品", 			-- 6712
	DAS_MDAG_FLOWE			= "愚行里的花", 			-- 6713
	DAS_MDAG_CLAND			= "秘密通信", 		-- 6714
	DAS_MDAG_DISCR			= "秘密收货", 				-- 6715


	-- Blackwood
	-- World Boss dailies : NPC = Brita Silanus
	DAS_QUEST_BW_BOSS       = "Britta Silanus",          -- 100913
	DAS_BLACKWD_EXCAV       = "人牛传奇",  -- 6645
	DAS_BLACKWD_TOAD        = "哥布林研究",         -- 6649
	DAS_BLACKWD_RITUAL      = "苏尔山仪式",    -- 6650
	DAS_BLACKWD_FROG        = "青蛙之治",        -- 6651
	DAS_BLACKWD_LAGOON      = "战利品掠夺者",        -- 6652
	DAS_BLACKWD_XANMEER     = "墟主的呼唤",     -- 6653
	-- Delve dailies : NPC = Deetum-Jas
	DAS_QUEST_BW_DELVE      = "Deetum-Jas",              -- 100912
	DAS_BLACKWD_BLESS       = "一次符合体统的祈福仪式",       -- 6644
	DAS_BLACKWD_BLOODRUN    = "影子战术",          -- 6665
	DAS_BLACKWD_BEAUTY      = "致命之美",      -- 6668
	DAS_BLACKWD_CONFLICT    = "利益冲突",    -- 6673
	DAS_BLACKWD_CHAIN       = "打破锁链",      -- 6674
	DAS_BLACKWD_INSECT      = "昆虫救星",           -- 6675


	-- The Reach, aye
	-- World Boss dailies : NPC = Gwenyfe, aye
	DAS_QUEST_MK_BOSS		= "Gwenyfe", 					-- 97856
	DAS_PIKEYS_NAMIR		= "娜米拉的反常行为", 		-- 6556
	DAS_PIKEYS_NOTES		= "虚无之境的笔记", 			-- 6581
	DAS_PIKEYS_RUPTU		= "瑞驰人的裂痕", 		-- 6582
	DAS_PIKEYS_SCHOL		= "学者的请求", 		-- 6583
	DAS_PIKEYS_GUIDE		= "地穴指引", 			-- 6584
	DAS_PIKEYS_TREAS		= "废弃的宝藏", 		-- 6585
	-- Delve dailies : NPC = Bralthahawn, aye
	DAS_QUEST_MK_DELVE		= "Bralthahawn", 				-- 97855
	DAS_PIKEYS_TALIS		= "野血护身符", 				-- 6557
	DAS_PIKEYS_TAINT		= "玷污的荆棘之心", 		-- 6567
	DAS_PIKEYS_WITCH		= "她的就是我们的", 		-- 6569
	DAS_PIKEYS_MAGIC		= "魔法真菌学", 				-- 6571
	DAS_PIKEYS_CONTA		= "奇异污染", 		-- 6572
	DAS_PIKEYS_MENAC		= "未孵化的威胁", 			-- 6573
	-- Wayward Guardians dailies : NPC = Ardanir, aye
	DAS_QUEST_MK_COURIER	= "Ardanir", 					-- 99601
	DAS_PIKEYS_REMNA		= "深渊居民的残骸",  		-- 6600
	DAS_PIKEYS_BURNA		= "诸邪俱焚", 			-- 6601
	DAS_PIKEYS_LIGHT		= "阿克赞德之光", 		-- 6602
	DAS_PIKEYS_ALONE		= "孤身暗处", 			-- 6603
	DAS_PIKEYS_DEFEN		= "瑞驰保卫者", 		-- 6604
	DAS_PIKEYS_NIGHT		= "暗夜之语", 	-- 6605
	DAS_PIKEYS_SHRIN		= "失落的神龛", 			-- 6606
	-- Harrowstorm dailies : NPC = Nelldena, aye
	DAS_QUEST_MK_HRWSTMS	= "Nelldena", 					-- 97901
	DAS_PIKEYS_STORM		= "中断血疫风暴", 		-- 6558 & 6559


	-- Western Skyrim
	-- World Boss dailies : NPC = Hidaver
	DAS_QUEST_WS_BOSS		= "Hidaver", 					-- 94736
	DAS_GOTHS_LOSTA			= "海岸边遗失", 		-- 6509
	DAS_GOTHS_MOONL			= "月光绑架案", 		-- 6517
	DAS_GOTHS_CIRCL			= "骗子之环", 			-- 6518
	DAS_GOTHS_MOTHE			= "影母", 			-- 6519
	DAS_GOTHS_FEAST			= "暗处的饕餮盛宴", 		-- 6526
	DAS_GOTHS_PROBL			= "问题增长", 				-- 6527
	-- Delve dailies : NPC = Tinzen
	DAS_QUEST_WS_DELVE		= "Tinzen", 						-- 94414
	DAS_GOTHS_STREN			= "巨人的力量", 		-- 6493
	DAS_GOTHS_TRAIL			= "渐冷轨迹", 			-- 6494
	DAS_GOTHS_PRESE			= "生命保存术", 	-- 6495
	DAS_GOTHS_PRECI			= "珍贵树皮", 				-- 6520
	DAS_GOTHS_DWEME			= "矮人拆装", 			-- 6523
	DAS_GOTHS_SPIRI			= "灵之释放", 			-- 6524
	-- Harrowstorm dailies : NPC = Swordthane Jylta
	DAS_QUEST_WS_HRWSTMS	= "Swordthane Jylta", 			-- 95442
	DAS_GOTHS_STORM			= "中断血疫风暴", 		-- 6512 & 6528

	-- West Weald
	-- World Boss dailies, NPC = Lieutenant Agrance
	DAS_QUEST_WW_BOSS		= "Lieutenant Agrance", 		-- 117862
	DAS_WWEALD_SPINN		= "扯断丝线",        	-- 7109
	DAS_WWEALD_FATEE		= "命运吞食者",          	-- 7116
	DAS_WWEALD_TRAIN		= "训练营地", 		-- 7117
	DAS_WWEALD_BALEF		= "恶毒峭壁",      	-- 7118
	DAS_WWEALD_RECOL		= "追忆军团聚会", 	-- 7119
	DAS_WWEALD_HAZAR		= "危险水域",    	-- 7120
	-- Exploration dailies, NPC = Commandant Salerius
	DAS_QUEST_WW_EXPL		= "Commandant Salerius", 	-- 117861
	DAS_WWEALD_VENOM		= "猎毒", 			-- 7108
	DAS_WWEALD_LOANR		= "物归原主", 		-- 7111
	DAS_WWEALD_TRINK		= "瑞驰小饰品", 	-- 7112
	DAS_WWEALD_CALAM		= "弥天大错", 		-- 7113
	DAS_WWEALD_STUDY		= "萨里克尔研究项目", 	-- 7114
	DAS_WWEALD_RUINO		= "废墟考察", 		-- 7115
	-- Bastion Nymic dailies : NPC = Legionary Jaida
	DAS_QUEST_WW_INCUR		= "Legionary Jaida", 		-- 117863
	DAS_WWEALD_INCUR		= "镜泽入侵", 	-- 7110 & 7182

	-- Southern Elsweyr
	-- World Boss dailies : NPC = Bruccius Baenius
	DAS_QUEST_SE_BOSS       = "Bruccius Baenius",          -- 91767
	DAS_SE_PARIAH           = "古特趽帕里亚",           -- 6376
	DAS_SE_HEAL             = "帮助治疗者",       -- 6421
	DAS_SE_RICE             = "野修与他的大米",      -- 6422
	DAS_SE_DUST             = "尘埃之袭",                -- 6423
	DAS_SE_SCHOL            = "学术观察记录",    -- 6424
	DAS_SE_FLETCH           = "取回箭羽",        -- 6425
	-- Delve dailies : NPC = Guybert Flaubert
	DAS_QUEST_SE_DELVE      = "Guybert Flaubert",          -- 91769
	DAS_SE_TOMES            = "瑟羲古籍",      -- 6419
	DAS_SE_SWORD            = "找出魔力来源",  -- 6431
	DAS_SE_CANDLE           = "烛光之慰",     -- 6432
	DAS_SE_LILY             = "以百合缅怀",    -- 6436
	DAS_SE_MUSH             = "月光蘑菇",         -- 6437
	DAS_SE_BLOOD            = "血之回答",        -- 6438
	-- Dragon Hunt dailies : NPC = Chizbari the Chipper
	DAS_QUEST_SE_DRAGONS    = "Chizbari the Chipper",      -- 91289
	DAS_SE_DRAGON2          = "龙卫的猎物",  -- 6434 & 6435
	DAS_SE_DRAGON1          = "Dawn of the Dragonguard",   -- 6444
	-- Dragonguard dailies : NPC = Dirge Truptor
	DAS_QUEST_SE_DELVE2     = "Dirge Truptor",             -- 91226
	DAS_SE_TUSK             = "带它们去象牙",       -- 6405
	DAS_SE_GRAVE            = "一块孤坟",            -- 6406
	DAS_SE_BONES            = "木与骨",          -- 6428
	DAS_SE_GARD             = "挖掘花园",     -- 6429
	DAS_SE_FILE             = "D下的文件",              -- 6430
	DAS_SE_AWAK             = "猛然觉醒",            -- 6433
}

DAS_STRINGS_LOCALE.zh = strings
for stringId, stringValue in pairs(strings) do
	ZO_CreateStringId(stringId, stringValue)
	SafeAddVersion(stringId, 1)
end
