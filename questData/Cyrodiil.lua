local zoneId = 181 -- Cyrodiil

DAS.shareables[zoneId] = DAS.shareables[zoneId] or {}
DAS.bingo[zoneId]      = DAS.bingo[zoneId] or {}

DAS.questStarter[zoneId] = {
	[GetString(DAS_QUEST_CRY_BATTLE)] = true,
	[GetString(DAS_QUEST_CRY_BOUNTY)] = true,
	[GetString(DAS_QUEST_CRY_SCOUT )] = true,
	[GetString(DAS_QUEST_CRY_WARFR )] = true,
}
DAS.questFinisher[zoneId] = DAS.questStarter[zoneId]

DAS.zoneBingoBase[zoneId] = "cyro" -- generic bingo codes for discovered quests: +cyro1, +cyro2, ... or +cyro for any

DAS.questIds[zoneId] = DAS.questIds[zoneId] or {}