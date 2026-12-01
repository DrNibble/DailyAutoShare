local dayCached
local characterId = GetCurrentCharacterId()
local typeString = "string"
local typeNumber = "number"
local clockBase = 1577858400
local clockWasAdjusted = false


---Returns days since 2020-01-01 06:00 UTC rounded down to the nearest whole number
---@return number
local function getToday()
	-- Shift starting time to the current daily reset
	if not clockWasAdjusted then
		local clockOffset = GetDiffBetweenTimeStamps(GetTimeStamp() + GetTimeUntilNextDailyLoginRewardClaimS(), clockBase) % 86400
		if clockOffset >= 43200 then clockOffset = clockOffset - 86400 end -- normalize to make EU clock the same day as NA
		clockBase = clockBase + clockOffset -- should add -10800 on EU server, +14400 on NA/PTS [as of 2023]
		clockWasAdjusted = true
	end

	return math.floor(GetDiffBetweenTimeStamps(GetTimeStamp(), clockBase) / 86400)
end

---Returns today's quest log for the current player character
---@return table
function DAS.GetShareableLog()
	local day = getToday()
	if nil == dayCached or dayCached ~= day then
		local settings = DAS.globalSettings.completionLog or {}
		-- initialize if empty
		settings[characterId] = settings[characterId] or {}
		-- pre4.5.0 compatibility, remove this in 4.6.1+
		settings[characterId]._day = settings[characterId]._day or settings._day
		-- purge the old entries
		if settings[characterId]._day ~= day then
			settings[characterId] = {}
			-- store the day number per character
			settings[characterId]._day = day
		end
		-- make sure it's set
		DAS.globalSettings.completionLog = settings
		-- pre 4.6.0: entries were keyed by the translated quest name, convert them to quest ids
		DAS.MigrateLegacyLog(settings[characterId])
		dayCached = day
	end
	return DAS.globalSettings.completionLog[characterId]
end

---Replaces log keys that are quest names (saved by older versions) with quest ids.
---Unknown names are kept untouched. Safe to run repeatedly.
---@param log table
function DAS.MigrateLegacyLog(log)
	if not log then return end
	local converted = {}
	for key, value in pairs(log) do
		if typeString == type(key) and key ~= "_day" then
			local questKey = DAS.LegacyNameToKey(key)
			if questKey then converted[key] = questKey end
		end
	end
	for oldKey, questKey in pairs(converted) do
		if log[questKey] == nil then log[questKey] = log[oldKey] end
		log[oldKey] = nil
	end
end

local function isValidKey(questKey)
	return nil ~= questKey and "" ~= questKey and (typeNumber == type(questKey) or typeString == type(questKey))
end

---Get completion status (true or false) for the given quest
---@param questKey number|string quest id (legacy: quest name)
---@return boolean
function DAS.IsQuestDone(questKey)
	if not isValidKey(questKey) then return false end
	if typeString == type(questKey) then questKey = DAS.LegacyNameToKey(questKey) or zo_strformat(questKey) end
	return DAS.GetShareableLog()[DAS.ResolveQuestId(questKey)] or false
end

---Set completion status (true or false) for the given quest
---@param questKey number|string quest id (legacy: quest name)
---@param isDone boolean
function DAS.LogQuest(questKey, isDone)
	if not isValidKey(questKey) then return end
	if typeString == type(questKey) then questKey = DAS.LegacyNameToKey(questKey) or questKey end
	DAS.GetShareableLog()[DAS.ResolveQuestId(questKey)] = isDone
end

---Get DAS status ID for the given quest
---@param questName string
---@return number|nil
function DAS.GetQuestStatus(questName)
	if nil == questName then return end
	questName = DAS.ResolveQuestId(questName)
	if nil ~= DAS.QuestNameTable[questName] then return DAS_STATUS_ACTIVE end
	if DAS.IsQuestDone(questName) then
		return DAS_STATUS_COMPLETE
	end
	return DAS_STATUS_OPEN
end

---Get log index for the given quest
---@param questName string
---@return number
function DAS.GetLogIndex(questName)
	return DAS.QuestNameTable[DAS.ResolveQuestId(questName)] or 0
end

function DAS.handleLog()
	return DAS.GetShareableLog()
end