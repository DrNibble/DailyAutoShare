--[[
	Language-independent quest registry.

	Every daily quest is identified by its ESO questId (a number), never by its
	translated name. Names are only used for display and chat output.

	  DAS.DefineQuest(nameStringId, primaryId, [variantId, ...])
	  DAS.Q(nameStringId)            -> primary questId (used by questData/*.lua)
	  DAS.ResolveQuestId(questId)    -> primary questId (variants are mapped to their primary)
	  DAS.GetQuestName(key)          -> display name in the client language
	  DAS.GetQuestEnglishName(key)   -> English name (for chat spam that other players read)
	  DAS.IsKnownQuestId(questId)    -> true if the id belongs to a known or confirmed daily

	Unknown quests are collected at runtime, see DAS.RecordQuestOffer / DAS.RecordQuestAdded.
]]
local DAS = DailyAutoShare

local typeNumber, typeString = "number", "string"

DAS.questSlots          = DAS.questSlots        or {} -- [primaryId] = { nameStringId = n, ids = { primary, variants... } }
DAS.questAlias          = DAS.questAlias        or {} -- [anyKnownId] = primaryId
DAS.questByStringId     = DAS.questByStringId   or {} -- [nameStringId] = primaryId
DAS.discoveredQuestIds  = DAS.discoveredQuestIds or {} -- [questId] = true, confirmed repeatable quests found in-game

local nameCache = {}
local englishByStringId

function DAS.DefineQuest(nameStringId, primaryId, ...)
	if type(primaryId) ~= typeNumber then return end
	local ids = { primaryId, ... }
	DAS.questSlots[primaryId] = { nameStringId = nameStringId, ids = ids }
	for _, id in ipairs(ids) do
		DAS.questAlias[id] = primaryId
		DAS_QUEST_IDS[id]  = true
	end
	if nameStringId then DAS.questByStringId[nameStringId] = primaryId end
end

--- Returns the quest key for a name string constant. Falls back to the translated
--- text (the legacy key) if the constant has not been registered.
function DAS.Q(nameStringId)
	return DAS.questByStringId[nameStringId] or GetString(nameStringId)
end

function DAS.ResolveQuestId(questId)
	if type(questId) ~= typeNumber then return questId end
	return DAS.questAlias[questId] or questId
end

function DAS.IsKnownQuestId(questId)
	return DAS_QUEST_IDS[questId] or DAS.discoveredQuestIds[questId] or false
end

local function discoveredName(questId)
	local discovered = (DAS.globalSettings or {}).discoveredQuests
	local entry = discovered and discovered[questId]
	return entry and entry.name
end

--- Name of a quest from the LibQuestData library (a dependency of this add-on), nil if unknown.
--- lang defaults to the library's effective language.
function DAS.GetLibQuestName(questId, lang)
	local lib = LibQuestData
	if not lib or type(questId) ~= typeNumber then return nil end
	local names = lib.quest_names
	if not names then return nil end
	local byLang = names[lang or lib.effective_lang or "en"]
	local name = byLang and byLang[questId]
	if name and name ~= "" then return name end
	return nil
end

--- Display name for a quest key (number) or a legacy name (string, returned as is).
function DAS.GetQuestName(key)
	if type(key) ~= typeNumber then return key end
	if nameCache[key] then return nameCache[key] end
	local name
	if GetQuestName then
		name = GetQuestName(key)
		if name and name ~= "" then name = zo_strformat("<<1>>", name) else name = nil end
	end
	if not name then name = DAS.GetLibQuestName(key) end
	if not name then
		local slot = DAS.questSlots[key]
		if slot and slot.nameStringId then
			name = GetString(slot.nameStringId)
			if name == "" then name = nil end
		end
	end
	if name then nameCache[key] = name; return name end
	return discoveredName(key) or tostring(key)
end

--- English name for a quest key, used for chat messages.
function DAS.GetQuestEnglishName(key)
	if type(key) ~= typeNumber then
		return DAS.GetEnglishQuestName and DAS.GetEnglishQuestName(key) or key
	end
	local slot = DAS.questSlots[key]
	local en = DAS_STRINGS_LOCALE and DAS_STRINGS_LOCALE.en
	if slot and slot.nameStringId and en then
		-- locale/en.lua is keyed by constant name ("DAS_CRAG_SARA"), the registry holds the numeric string id
		if not englishByStringId then
			englishByStringId = {}
			for constName, text in pairs(en) do
				local id = _G[constName]
				if id then englishByStringId[id] = text end
			end
		end
		if englishByStringId[slot.nameStringId] then return englishByStringId[slot.nameStringId] end
	end
	return DAS.GetLibQuestName(key, "en") or DAS.GetQuestName(key)
end

local legacyIndex
local function buildLegacyIndex()
	legacyIndex = {}
	-- every loaded language (English is always loaded, plus the client language)
	for _, strings in pairs(DAS_STRINGS_LOCALE or {}) do
		for constName, text in pairs(strings) do
			local key = DAS.questByStringId[_G[constName]]
			if key and type(text) == typeString then legacyIndex[text] = key end
		end
	end
	for stringId, key in pairs(DAS.questByStringId) do
		legacyIndex[GetString(stringId)] = key
	end
end

--- Converts a name saved by an older version (a translated string) into a quest key.
--- Returns nil if the name is unknown.
function DAS.LegacyNameToKey(name)
	if type(name) ~= typeString then return nil end
	if not legacyIndex then buildLegacyIndex() end
	return legacyIndex[zo_strformat("<<1>>", name)] or legacyIndex[name]
end

--==============================
--= Discovery of new quests  ===
--==============================
-- Quests that are shared or picked up in a zone DAS is active in, but that are not
-- registered, are written to the account-wide saved variables (DAS_Globals.discoveredQuests):
--   [questId] = { name, zoneId, firstSeen, source = "share" | "journal", confirmed, repeatType }
-- "confirmed" means the id was read from the journal after the quest was accepted
-- (GetJournalQuestId), which is authoritative. Ids seen only in a share offer are candidates.
-- Confirmed repeatable quests are then treated as known dailies (logging, share accepting).

local pendingOffers = {} -- [lowercase name] = shared id, until the quest shows up in the journal

local function store()
	local g = DAS.globalSettings
	if not g then return nil end
	g.discoveredQuests = g.discoveredQuests or {}
	return g.discoveredQuests
end

local function setEntry(questId, fields)
	local discovered = store()
	if not discovered then return end
	local entry = discovered[questId] or { firstSeen = GetTimeStamp() }
	for k, v in pairs(fields) do entry[k] = v end
	discovered[questId] = entry
	if entry.confirmed and entry.repeatType and entry.repeatType ~= QUEST_REPEAT_NOT_REPEATABLE then
		DAS.discoveredQuestIds[questId] = true
	end
	return entry
end

--- Called from EVENT_QUEST_SHARED for every offered share.
--- Returns true if the id is already known.
function DAS.RecordQuestOffer(questId, questName)
	if DAS.IsKnownQuestId(questId) then return true end
	local clean = zo_strformat("<<1>>", questName or "")
	pendingOffers[clean:lower()] = questId
	setEntry(questId, { name = clean, zoneId = DAS.GetZoneId(), source = "share" })
	return false
end

--- Called from EVENT_QUEST_ADDED. Reads the authoritative id from the journal.
--- Returns the resolved quest key (or nil if the journal has no id).
function DAS.RecordQuestAdded(journalIndex)
	if not GetJournalQuestId then return nil end
	local questId = GetJournalQuestId(journalIndex)
	if not questId or questId == 0 then return nil end
	if DAS.IsKnownQuestId(questId) then return DAS.ResolveQuestId(questId) end
	local name = zo_strformat("<<1>>", (GetJournalQuestName and GetJournalQuestName(journalIndex)) or "")
	local repeatType = GetJournalQuestRepeatType and GetJournalQuestRepeatType(journalIndex)
	-- only keep quests that are repeatable and sharable, everything else is story content
	if repeatType == QUEST_REPEAT_NOT_REPEATABLE or not GetIsQuestSharable(journalIndex) then
		if (store() or {})[questId] == nil then return nil end
	end
	local offered = pendingOffers[name:lower()]
	if offered and offered ~= questId then
		-- the id of the share offer differs from the journal id: drop the candidate
		local discovered = store()
		if discovered and discovered[offered] and not discovered[offered].confirmed then discovered[offered] = nil end
	end
	pendingOffers[name:lower()] = nil
	setEntry(questId, { name = name, zoneId = DAS.GetZoneId(), source = (offered and "share") or "journal",
		confirmed = true, repeatType = repeatType })
	return questId
end

--- Prints the discovered quests in a form that can be pasted into questData/00_QuestIds.lua.
function DAS.PrintDiscoveredQuests()
	local discovered = (DAS.globalSettings or {}).discoveredQuests or {}
	local ids = {}
	for questId in pairs(discovered) do
		if not DAS_QUEST_IDS[questId] then table.insert(ids, questId) end
	end
	table.sort(ids)
	if #ids == 0 then d("DailyAutoShare: no unregistered quests discovered yet.") return end
	d(zo_strformat("DailyAutoShare: <<1>> unregistered quest(s) discovered:", #ids))
	for _, questId in ipairs(ids) do
		local e = discovered[questId]
		d(string.format("[%d] = true, -- %s (zone %s, %s%s)", questId, tostring(e.name), tostring(e.zoneId),
			e.source or "?", e.confirmed and ", confirmed" or ", candidate id"))
	end
end

function DAS.ClearDiscoveredQuests()
	local g = DAS.globalSettings
	if g then g.discoveredQuests = {} end
	DAS.discoveredQuestIds = {}
end

--- Loads confirmed discoveries from the saved variables (called once at startup).
function DAS.LoadDiscoveredQuests()
	local discovered = store() or {}
	for questId, entry in pairs(discovered) do
		if entry.confirmed and entry.repeatType and entry.repeatType ~= QUEST_REPEAT_NOT_REPEATABLE then
			DAS.discoveredQuestIds[questId] = true
		end
	end
end

--==============================
--= Generic bingo codes  =======
--==============================
-- Discovered quests have no hand-made bingo code. Every zone gets a generic base code
-- (DAS.zoneBingoBase[zoneId], default "z<zoneId>", e.g. "cyro" for Cyrodiil) and each
-- discovered quest of that zone is numbered in ascending quest id order:
--   +cyro1, +cyro2, ...   one specific quest
--   +cyro                 any discovered quest of the zone
DAS.zoneBingoBase = DAS.zoneBingoBase or {}

function DAS.GetZoneBingoBase(zoneId)
	return DAS.zoneBingoBase[zoneId] or ("z" .. tostring(zoneId))
end

--- Confirmed repeatable quests found in this zone that are not part of the registry,
--- sorted by quest id so the numbering is stable.
function DAS.GetDiscoveredZoneQuests(zoneId)
	zoneId = DAS.subzones[zoneId] or zoneId
	local ret = {}
	local discovered = (DAS.globalSettings or {}).discoveredQuests or {}
	for questId, entry in pairs(discovered) do
		if entry.confirmed and DAS.discoveredQuestIds[questId] and not DAS.questAlias[questId]
			and (DAS.subzones[entry.zoneId] or entry.zoneId) == zoneId then
			table.insert(ret, questId)
		end
	end
	table.sort(ret)
	return ret
end

--- Generic bingo code of a discovered quest ("cyro1"), or nil if the quest is not a discovered one.
function DAS.GetDiscoveredBingoCode(zoneId, questId)
	for n, id in ipairs(DAS.GetDiscoveredZoneQuests(zoneId)) do
		if id == questId then return DAS.GetZoneBingoBase(zoneId) .. n end
	end
end

--- Maps a chat code to the position of a discovered quest in DAS.GetZoneQuests().
--- The bare base code ("cyro") returns the first active discovered quest, or the first one.
function DAS.GetDiscoveredBingoIndex(zoneId, code)
	if type(code) ~= typeString then return nil end
	code = code:lower()
	local base = DAS.GetZoneBingoBase(zoneId):lower()
	if code:sub(1, #base) ~= base then return nil end
	local quests = DAS.GetDiscoveredZoneQuests(zoneId)
	if #quests == 0 then return nil end
	local offset = #DAS.GetZoneQuests(zoneId) - #quests
	local suffix = code:sub(#base + 1)
	if suffix == "" then
		for n, id in ipairs(quests) do
			if DAS.activeBingoIndices[offset + n] then return offset + n end
		end
		return offset + 1
	end
	local n = tonumber(suffix)
	if n and quests[n] and tostring(n) == suffix then return offset + n end
end

SLASH_COMMANDS["/dasquests"]      = DAS.PrintDiscoveredQuests
SLASH_COMMANDS["/dasquests_clear"] = DAS.ClearDiscoveredQuests
