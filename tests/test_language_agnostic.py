"""
Offline tests (Lua 5.1 via lupa) for the language-independent quest handling.
Run:  pip install lupa && python3 tests/test_language_agnostic.py
They load the files in manifest order with ESO API stubs. This does NOT replace testing in the game client.
"""
import os, re, sys
from lupa.lua51 import LuaRuntime

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MANIFEST = open(os.path.join(ROOT, "DailyAutoShare.txt"), encoding="utf8").read().splitlines()

PRELUDE = r'''
local strings, nextId = {}, 1000
local dummy = setmetatable({}, {__call = function() return nil end, __index = function(t,k) return t end})
function ZO_CreateStringId(name, value) nextId = nextId + 1; _G[name] = nextId; strings[nextId] = value end
function SafeAddVersion() end
function SafeAddString(id, value) strings[id] = value end
function GetString(id) return strings[id] or "" end
function zo_strformat(fmt, ...) local a = {...}; return (tostring(fmt or ""):gsub("<<(%d)>>", function(i) return tostring(a[tonumber(i)]) end)) end
function GetCVar() return LANG end
function GetTimeStamp() return 1700000000 end
function GetCurrentCharacterId() return "char1" end
function GetDiffBetweenTimeStamps(a, b) return a - b end
function GetTimeUntilNextDailyLoginRewardClaimS() return 0 end
function ZO_DeepTableCopy(a) return a end
function NonContiguousCount(t) local n = 0 for _ in pairs(t) do n = n + 1 end return n end
function GetUnitZoneIndex() return 1 end
function GetZoneId() return CURRENT_ZONE end
UNITTAG_PLAYER = "player"
SLASH_COMMANDS = {}
QUEST_REPEAT_NOT_REPEATABLE, QUEST_REPEAT_REPEATABLE, QUEST_REPEAT_DAILY = 0, 1, 2
-- the game's own quest names per language: [questId] = name, filled by the test
QUEST_NAMES = {}
function GetQuestName(id) return QUEST_NAMES[id] or "" end
JOURNAL = {}  -- [index] = {id=, name=, repeatType=}
function IsValidQuestIndex(i) return JOURNAL[i] ~= nil end
function GetJournalQuestId(i) return JOURNAL[i] and JOURNAL[i].id or 0 end
function GetJournalQuestName(i) return JOURNAL[i] and JOURNAL[i].name or "" end
function GetJournalQuestRepeatType(i) return JOURNAL[i] and JOURNAL[i].repeatType or 0 end
function GetIsQuestSharable() return true end
for _, n in ipairs({"CHAT_CHANNEL_PARTY","CHAT_CHANNEL_SAY","CHAT_CHANNEL_YELL","CHAT_CHANNEL_ZONE","CHAT_CHANNEL_WHISPER"}) do _G[n] = n end
-- unknown ESO globals (functions/constants) are harmless dummies; unknown DAS_* string ids must stay nil to expose typos
setmetatable(_G, {__index = function(t, k) if not k:match("^DAS") and not k:match("^Das") and k ~= "DailyAutoShare" then return dummy end end})
em = dummy
DAS_STRINGS_LOCALE = nil
'''

def new_runtime(lang):
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute("LANG = '%s'\nCURRENT_ZONE = 888\n" % lang)
    lua.execute(PRELUDE)
    for line in MANIFEST:
        line = line.strip()
        if not line.endswith(".lua") or line.startswith("libs/") or line.startswith("##"):
            continue
        if line.startswith("locale/$(language)"):
            line = "locale/%s.lua" % lang
            if lang == "en":
                continue  # the manifest loads en.lua first; $(language) is the same file
        # skip pure-UI files that need the real XML controls
        if os.path.basename(line) in ("DasGui.lua", "DASContextMenu.lua", "DASMenu.lua", "DasTooltip.lua",
                                      "DASUserSettingsAdapter.lua", "DasChatMessage.lua", "DasQuestAccept.lua",
                                      "DasMapMarker.lua"):
            continue
        src = open(os.path.join(ROOT, line), encoding="utf8").read()
        try:
            lua.execute(src)
        except Exception as e:
            raise RuntimeError("loading %s failed: %s" % (line, e))
    lua.execute('DAS.GetActiveIn = function() return true end; DAS.labels = {}')  # lives in the skipped settings adapter
    return lua

failures = []
def check(cond, msg):
    if not cond:
        failures.append(msg); print("FAIL:", msg)

def keys_of(lua, zone):
    return lua.eval("function() local r = {} for i, v in ipairs(DAS.GetZoneQuests(%d)) do r[#r+1] = (type(v)=='table') and 'T' or tostring(v) end return table.concat(r, ',') end" % zone)()

def main():
    langs = ["en", "fr", "de", "es", "ru", "jp", "zh"]
    rt = {l: new_runtime(l) for l in langs}
    zones = [888, 1261, 980, 726, 849, 1282, 1414, 101, 57, 19, 383]

    # 1. the quest lists are identical in every language and contain only ids
    for z in zones:
        ref = keys_of(rt["en"], z)
        check(ref != "", "zone %d has no quests" % z)
        for l in langs[1:]:
            check(keys_of(rt[l], z) == ref, "zone %d differs in %s" % (z, l))
    # all leaf entries are numbers
    leaf = rt["fr"].eval("""function()
        local bad = {}
        local function walk(v, where)
            if type(v) == 'table' then for k, x in pairs(v) do if k ~= '_key' then walk(x, where) end end
            elseif type(v) ~= 'number' then bad[#bad+1] = where .. ':' .. tostring(v) end
        end
        for zone, list in pairs(DAS.shareables) do
            for k, v in pairs(list) do
                if type(k) == 'number' or type(v) == 'table' then walk(v, zone) end
            end
        end
        return table.concat(bad, ' | ')
    end""")()
    check(leaf == "", "non-id entries in shareables: " + leaf[:300])

    # 2. a journal quest is recognised by id regardless of its translated name
    for l, name in (("en", "Critical Mass"), ("fr", "Masse critique"), ("jp", "臨界質量")):
        lua = rt[l]
        lua.execute("QUEST_NAMES[5756] = %r; JOURNAL = { [1] = {id = 5756, name = %r, repeatType = 2} }; DAS.questCacheNeedsRefresh = true" % (name, name))
        lua.execute("DAS.RefreshQuestLogs(true)")
        check(lua.eval("DAS.GetQuestStatus(5756)") == 2, "%s: active quest not detected by id" % l)
        check(lua.eval("DAS.GetLogIndex(5756)") == 1, "%s: journal index wrong" % l)
        check(lua.eval("DAS.GetQuestName(5756)") == name, "%s: display name should be the client's name" % l)
        check(lua.eval("DAS.GetQuestEnglishName(5756)") == "Critical Mass", "%s: english name" % l)
    # variant id resolves to the primary
    lua = rt["fr"]
    lua.execute("DAS.RefreshQuestLogs(true); JOURNAL = { [3] = {id = 6901, name = 'x', repeatType = 2} }; DAS.QuestNameTable = {}")
    lua.execute("DAS.RefreshQuestLogs(true)")
    check(lua.eval("DAS.GetLogIndex(6899)") == 3, "variant 6901 should resolve to primary 6899")

    # 3. completion log is keyed by id and survives a language switch (same saved variables, other client language)
    lua = rt["en"]
    lua.execute("DAS.globalSettings = {}; DAS.LogQuest(5756, true)")
    log = lua.eval("DAS.GetShareableLog()")
    saved = lua.eval("DAS.globalSettings.completionLog")
    lua2 = rt["de"]
    lua2.execute("DAS.globalSettings = { completionLog = {} }")
    lua2.execute("DAS.GetShareableLog()")  # initialise
    lua2.execute("DAS.GetShareableLog()[5756] = true")
    check(lua2.eval("DAS.IsQuestDone(5756)") is True, "log lookup by id")
    check(lua2.eval("DAS.GetQuestStatus(5756)") in (0, 2), "status by id")

    # 4. migration of legacy name-keyed logs (any loaded language), idempotent
    lua = rt["fr"]
    lua.execute("""
        local st = DAS.globalSettings.completionLog or {}
        DAS.globalSettings = { completionLog = {} }
        DAS.globalSettings.completionLog['char1'] = { _day = 0 }
    """)
    lua.execute("""
        local name = GetString(DAS_CRAG_SARA)
        LEGACY = name
    """)
    legacy = lua.eval("LEGACY")
    lua.execute("""
        local log = { _day = 1, ['%s'] = true, ['Unknown quest'] = false }
        DAS.MigrateLegacyLog(log)
        MIG1 = (log[5756] == true) and (log['Unknown quest'] == false) and (log['%s'] == nil)
        DAS.MigrateLegacyLog(log)
        MIG2 = (log[5756] == true) and (log['Unknown quest'] == false)
    """ % (legacy, legacy))
    check(lua.eval("MIG1") is True, "legacy migration")
    # an English legacy name is also recognised on a French client
    lua.execute("local log = { ['Critical Mass'] = true }; DAS.MigrateLegacyLog(log); MIG3 = log[5756] == true")
    check(lua.eval("MIG3") is True, "legacy english name migrated on french client")
    check(lua.eval("MIG2") is True, "legacy migration is idempotent")

    # 5. discovery: a share offer is recorded, the journal id confirms it
    lua = rt["en"]
    lua.execute("DAS.globalSettings = { discoveredQuests = {} }; DAS.discoveredQuestIds = {}")
    lua.execute("DAS.RecordQuestOffer(99999, 'Brand New Daily')")
    check(lua.eval("DAS.globalSettings.discoveredQuests[99999].confirmed") in (None, False), "offer must not be confirmed")
    check(lua.eval("DAS.IsKnownQuestId(99999)") is False, "offer alone does not make an id known")
    lua.execute("JOURNAL = { [2] = {id = 99999, name = 'Brand New Daily', repeatType = 2} }; DAS.RecordQuestAdded(2)")
    check(lua.eval("DAS.globalSettings.discoveredQuests[99999].confirmed") is True, "journal confirms the id")
    check(lua.eval("DAS.IsKnownQuestId(99999)") is True, "confirmed repeatable quest becomes known")
    # a different journal id for the same offered name drops the unconfirmed candidate
    lua.execute("DAS.RecordQuestOffer(11111, 'Other Daily'); JOURNAL = { [4] = {id = 22222, name = 'Other Daily', repeatType = 1} }; DAS.RecordQuestAdded(4)")
    check(lua.eval("DAS.globalSettings.discoveredQuests[11111]") is None, "stale candidate id removed")
    check(lua.eval("DAS.globalSettings.discoveredQuests[22222].confirmed") is True, "real id stored")
    # story quests are ignored
    lua.execute("JOURNAL = { [5] = {id = 33333, name = 'Story', repeatType = 0} }; DAS.RecordQuestAdded(5)")
    check(lua.eval("DAS.globalSettings.discoveredQuests[33333]") is None, "non repeatable quest ignored")
    # known quests are not recorded
    lua.execute("JOURNAL = { [6] = {id = 5756, name = 'x', repeatType = 2} }; DAS.RecordQuestAdded(6)")
    check(lua.eval("DAS.globalSettings.discoveredQuests[5756]") is None, "known quest not recorded")

    # 5b. generic bingo codes per zone for discovered quests (Cyrodiil has no registered quests)
    for l in ("en", "fr"):
        lua = rt[l]
        lua.execute("CURRENT_ZONE = 181; DAS.globalSettings = { discoveredQuests = {} }; DAS.discoveredQuestIds = {}; DAS.activeBingoIndices = {}")
        lua.execute("JOURNAL = { [1] = {id = 70002, name = 'B Daily', repeatType = 2}, [2] = {id = 70001, name = 'A Daily', repeatType = 2} }")
        lua.execute("DAS.RecordQuestAdded(1); DAS.RecordQuestAdded(2)")
        check(lua.eval("#DAS.GetZoneQuests(181)") == 2, l + ": discovered quests appended to the zone list")
        check(lua.eval("(DAS.GetBingoStringFromQuestName(70001))") == "+cyro1", l + ": generic code of first quest")
        check(lua.eval("(DAS.GetBingoStringFromQuestName(70002))") == "+cyro2", l + ": generic code of second quest")
        check(lua.eval("DAS.GetBingoIndexFromMessage('cyro2')") == 2, l + ": chat code -> index")
        check(lua.eval("DAS.GetDiscoveredBingoIndex(181, 'cyro')") == 1, l + ": base code -> first quest")
        lua.execute("DAS.activeBingoIndices[2] = true")
        check(lua.eval("DAS.GetDiscoveredBingoIndex(181, 'cyro')") == 2, l + ": base code prefers the active quest")
        check(lua.eval("DAS.GetDiscoveredBingoIndex(181, 'cyro9')") is None, l + ": unknown number")
        # other zones get z<id> and are not polluted
        check(lua.eval("#DAS.GetZoneQuests(888)") == 14, l + ": other zones unchanged")
        lua.execute("CURRENT_ZONE = 888")

    # 6. registry integrity
    n = rt["en"].eval("(function() local n = 0 for _ in pairs(DAS.questSlots) do n = n + 1 end return n end)()")
    check(n >= 300, "registry has %d slots" % n)
    # no id registered for two different slots
    dup = rt["en"].eval("""(function()
        local seen, dup = {}, {}
        for primary, slot in pairs(DAS.questSlots) do
            for _, id in ipairs(slot.ids) do
                if seen[id] and seen[id] ~= primary then dup[#dup+1] = id end
                seen[id] = primary
            end
        end
        return table.concat(dup, ',') end)()""")
    check(dup == "", "ids registered twice: " + dup)

    # --- LibQuestData is a dependency: used for names the game does not provide ---
    check("LibQuestData" in " ".join(MANIFEST).split("## DependsOn:")[1].split("\n")[0], "manifest must depend on LibQuestData")
    lua = rt["fr"]
    lua.execute('LibQuestData = {effective_lang="fr", quest_names={fr={[5756]="Masse critique LQD"}, en={[5756]="Critical Mass LQD"}}}')
    lua.execute('DAS.__saved = GetQuestName; GetQuestName = nil')
    check(lua.eval('DAS.GetQuestName(5756)') in ("Masse critique LQD", "Masse critique"), "name from lib or locale")
    check(lua.eval('DAS.GetLibQuestName(5756)') == "Masse critique LQD", "lib name in client language")
    check(lua.eval('DAS.GetLibQuestName(5756, "en")') == "Critical Mass LQD", "lib name in english")
    lua.execute('GetQuestName = DAS.__saved; LibQuestData = false')
    check(lua.eval('DAS.GetLibQuestName(5756)') is None, "no crash without the library")

    # --- locale file consistency ---
    import re as _re, os as _os
    rx = _re.compile(r'^\s*(\w+)\s*=\s*"((?:[^"\\]|\\.)*)"')
    def load_loc(code):
        d = {}
        with open(_os.path.join(_os.path.dirname(__file__), "..", "locale", code + ".lua"), encoding="utf8") as f:
            for line in f:
                m = rx.match(line)
                if m: d[m.group(1)] = m.group(2)
        return d
    loc = {l: load_loc(l) for l in langs}
    params = lambda v: sorted(_re.findall(r"<<\d+>>", v))
    for l in langs[1:]:
        # quest names (DAS_<ZONE>_<X>) come from the game / LibQuestData and need not be in every locale
        missing = [k for k in loc["en"] if k not in loc[l] and k.split("_")[1] in ("MENU", "GUI", "SI", "QUEST", "LIST", "GUILD")]
        # jp has no source for 13 West Weald names: English fallback is expected
        allowed = set()
        check(not (set(missing) - allowed), "%s locale lacks keys: %s" % (l, sorted(set(missing) - allowed)[:5]))
        extra = [k for k in loc[l] if k not in loc["en"]]
        check(not extra, "%s locale has unknown keys: %s" % (l, extra[:5]))
        bad = [k for k in loc[l] if k in loc["en"] and params(loc[l][k]) != params(loc["en"][k])]
        check(not bad, "%s locale has mismatching <<n>> params: %s" % (l, bad[:5]))

    print("%d failure(s)" % len(failures))
    return 1 if failures else 0

if __name__ == "__main__":
    sys.exit(main())
