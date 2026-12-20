local ADDON_NAME, ns = ...
local LIB_VERSION = 38

local _bzExisting = rawget(_G, "BayzUI_Share")
if type(_bzExisting) == "table" then
    if type(ns) == "table" then ns.Share = _bzExisting end
    _bzExisting.hosts = _bzExisting.hosts or {}
    if ADDON_NAME ~= nil then _bzExisting.hosts[ADDON_NAME] = true end
    _bzExisting.storeHosts = _bzExisting.storeHosts or {}
    if ADDON_NAME ~= nil then _bzExisting.storeHosts[ADDON_NAME] = true end
    if (tonumber(_bzExisting.version) or 0) >= LIB_VERSION then return end
end
local _bzFn, _bzErr = loadstring([====[
local LIB_VERSION, ADDON_NAME, ns = ...
local type, pairs, ipairs, tonumber, tostring, pcall, next = type, pairs, ipairs, tonumber, tostring, pcall, next
local floor, format, concat, max, min = math.floor, string.format, table.concat, math.max, math.min

local lib = rawget(_G, "BayzUI_Share")
if type(lib) ~= "table" then
    lib = {}
    _G.BayzUI_Share = lib
end
if type(ns) == "table" then ns.Share = lib end
lib.hosts = lib.hosts or {}
if ADDON_NAME ~= nil then lib.hosts[ADDON_NAME] = true end

lib.storeHosts = lib.storeHosts or {}
if ADDON_NAME ~= nil then lib.storeHosts[ADDON_NAME] = true end

if not lib.loader then
    lib.loader = CreateFrame("Frame")
    lib.loader:RegisterEvent("ADDON_LOADED")
    lib.loader:SetScript("OnEvent", function(_, _, name)
        if lib.OnAddonLoaded then pcall(lib.OnAddonLoaded, name) end
    end)
end

if (tonumber(lib.version) or 0) >= LIB_VERSION then return end
lib.version = LIB_VERSION
lib.owner = ADDON_NAME

lib.stats = lib.stats or { received = 0, players = 0, senders = {}, sent = 0 }
lib.stats.via = lib.stats.via or {}
lib.stats.results = lib.stats.results or {}

local HUGE = math.huge
local function isSecret(v) return issecretvalue and issecretvalue(v) end
local function safeNum(v)
    if v == nil or isSecret(v) then return nil end
    local n = tonumber(v)
    if not n or n ~= n or n == HUGE or n == -HUGE then return nil end
    return n
end
local function safeRealm(fn)
    if type(fn) ~= "function" then return "" end
    local ok, r = pcall(fn)
    if ok and type(r) == "string" and not isSecret(r) then return r end
    return ""
end
local function inInstance()
    if type(IsInInstance) ~= "function" then return false end
    local ok, inside, instType = pcall(IsInInstance)
    if not ok or isSecret(inside) or not inside then return false end
    if isSecret(instType) then return true end
    return instType ~= "none"
end

local function localItemName(id)
    local data = _G.BayzUI_Data
    if data and type(data.GetName) == "function" then
        local ok, name = pcall(data.GetName, "item", id, nil, true)
        if ok and not isSecret(name) and type(name) == "string" and name ~= "" then return name end
    end
    local catalog = _G.BayzUICatalogV1
    if catalog and type(catalog.name) == "function" then
        local ok, name = pcall(catalog.name, id)
        if ok and not isSecret(name) and type(name) == "string" and name ~= "" then return name end
    end
    if C_Item and C_Item.IsItemDataCachedByID and C_Item.GetItemNameByID then
        local ok, cached = pcall(C_Item.IsItemDataCachedByID, id)
        if ok and not isSecret(cached) and cached then
            local success, name = pcall(C_Item.GetItemNameByID, id)
            if success and not isSecret(name) and type(name) == "string" and name ~= "" then return name end
        end
    end
end
local function now() return (type(time) == "function" and time()) or 0 end
local function clock() return (type(GetTime) == "function" and GetTime()) or 0 end

local activity = { seq = 0, pend = 0 }
lib.sessionStart = lib.sessionStart or now()

local TEXTS = {
    enUS = {
        on = "Data sharing is on.",
        off = "Data sharing is off. Nothing is sent or received.",
        channelOn = "The shared data channel is used.",
        channelOff = "Guild sharing only. The data channel is off.",
        tipLinesOn = "Tooltips show the BayzUI lines.",
        tipLinesOff = "Tooltips do not show any BayzUI lines.",
        mapOn = "Maps show the BayzUI marks.",
        mapOff = "Maps do not show any BayzUI marks.",
        sharedMarksOn = "Maps show the marks made from shared records.",
        sharedMarksOff = "Maps do not show the marks made from shared records.",
        arrowOn = "The arrow window on screen is shown.",
        arrowOff = "The arrow window on screen is hidden (the map pin stays).",
        mapArrowOn = "The arrows on the world map are shown.",
        mapArrowOff = "The arrows on the world map are hidden.",
        help = "/bzshare (window) | settings | on | off | channel on | channel off | tooltip on | tooltip off | map on | map off | map shared on | map shared off | arrow on | arrow off | map arrow on | map arrow off | status | roster | ping [name]",
        helpUser = "/bzshare (settings) | on | off | channel on | channel off | tooltip on | tooltip off | map on | map off | map shared on | map shared off | arrow on | arrow off | map arrow on | map arrow off",
        setShare = "Share records with other BayzUI players",
        setShareTip = "Swaps what you saw in the game (vendors, drops, quest NPCs, rare monsters, gathering spots) with other BayzUI players. Off: nothing is sent or received.",
        setChannel = "Use bayzdata26 in slot 8+",
        setChannelTip = "Use bayzdata26 in slot 8 or higher alongside the guild. Groups exchange presence only. Sync pauses during combat.",
        setTips = "Show BayzUI info on tooltips",
        setTipsTip = "Off: hides every line the BayzUI addons add to the game's tooltips (items, monsters, spells...) and their BayzUI - ... labels. The settings of each addon stay as they are.",
        settingsWhere = "Settings: Game Menu > Options > AddOns > BayzUI - Data Sharing",
        setIntro = "Settings for every BayzUI addon at once: sharing what you find with other players, the BayzUI info on tooltips, the BayzUI marks on maps and the tracking arrows.",
        setOpen = "Settings (/bzshare)",
        setHint = "Type /bzshare in chat to open the settings too.",
        setSub = "Settings for every BayzUI addon",
        setMap = "Show BayzUI marks on maps",
        setMapTip = "Off: hides every mark the BayzUI addons put on the world map and the minimap (quest ! and ?, objectives, NPC and gathering spots, boats and zone exits, dungeon entrances, flight masters, fishing spots). Search results you ask for and the buttons on the map stay.",
        setShared = "Marks made from shared records",
        setSharedTip = "Off: hides only the marks sharing adds on its own (zone exits, shared herb and ore spots, other players' fishing spots). Quest and NPC spots keep using the shared records.",
        setArrow = "Arrow window on screen",
        setArrowTip = "The small window with an arrow and the distance that shows while a pin is set on the map. Off: the window is hidden; the pin on the map stays.",
        setMapArrow = "Arrows on the world map",
        setMapArrowTip = "The bouncing arrows on the world map at a search result or a quest guide spot. Off: no arrows on the map; the pin and the arrow window stay as they are.",
        status = "Records: quests %d, rare sightings %d, drop sources %d, gathering spots %d.",
        applied = "Of these, received from other players and in use: quests %d, rare sightings %d, drop sources %d, gathering spots %d.",
        traffic = "This session: %d records received from %d players, %d messages sent.",
        lastSend = "Last send: %s (targets %d).",
        via = "Players by way: %s",
        unlisted = "whispers from players not on the list %d",
        results = "Send results: %s",
        roster = "Channel list: %d players to whisper (list %s, channel %s, entry %s, updated %s ago), whispered %d players.",
        rosterNames = "On the list: %s",
        noRoster = "The channel list could not be read (%s).",
        seconds = "%ds",
        unknownFaction = "(faction unknown %d)",
        rosterLeft = "Not whispered: other server %d, other faction %d, left out for now %d, no name yet %d.",
        notFound = "Whispers that found no such player: %d (taken off the list).",
        pingSent = "Delivery check sent to %s. No answer within 10 seconds means it did not arrive.",
        pingFail = "Delivery check to %s could not be sent (%s).",
        pingSelf = "Delivery check: the whisper to yourself came back. Addon whispers are delivered.",
        pong = "Delivery check: %s answered (both have the new version).",
        seen = "Seen %s ago",
        seenShared = "Seen %s ago (shared)",
        droppedBy = "Drops from",
        soldBy = "Sold by",
        fromOthers = "(%d shared)",
        andMore = "+%d more",
        manyDrops = "many creatures (%d)",
        manyVendors = "many vendors (%d)",
        object = "object",
        minutes = "%d min",
        hours = "%d h",
        days = "%d d",

        winTitle = "BayzUI - Data sharing",
        tabRecv = "Received", tabPeople = "Players", tabSent = "Sent", tabKinds = "By kind",
        colTime = "Time", colFrom = "From", colWay = "Way", colKind = "Kind", colRecords = "Records",
        colNew = "New", colNote = "Note", colName = "Player", colWays = "Received via", colMsgs = "Messages",
        colWhispered = "Whispered", colLast = "Last", colState = "State", colTo = "To", colResult = "Result",
        colReceived = "Received", colSentRecs = "Sent", colOwn = "Mine", colInUse = "In use", colWhere = "Shown in",
        whereE = "Quest map ?, NPC tooltips", whereS = "Quest map !, NPC tooltips", whereQ = "Quest givers (!)",
        whereV = "Quest objective spots", whereI = "Quest item spots", whereD = "Quest item spots",
        whereO = "Quest item spots", whereL = "Item tooltip drops, recipes, gear", whereM = "Item tooltip sold by, recipes, gear",
        whereP = "Hides other-faction shops", whereZ = "Dungeon of gear sources", whereN = "Map Finder spots",
        whereX = "Zone map exits", whereR = "Rare tooltip, alerts", whereG = "Herb and ore map icons",
        whereF = "Fishing map (gold pins)", whereT = "Flight times", whereB = "Dungeon boss areas",
        whereW = "Item tooltip quest source, gear", whereU = "Recipe trainers", whereJ = "Drop source names",
        whereK = "Minigame leaderboards",
        colWait = "Waiting", colKnown = "Had", colContent = "What came in", colFresh = "Found now",
        tipFresh = "%d found this session went first",
        wayChannel = "Channel", wayWhisper = "Whisper", wayGuild = "Guild", wayParty = "Party", wayRaid = "Raid",
        wayInstance = "Instance",
        kindE = "Quest turn-in", kindS = "Quest giver", kindQ = "Quest offer", kindV = "Quest spot",
        kindI = "Quest item source", kindD = "Quest item drop", kindO = "Quest item object", kindL = "Drop source",
        kindM = "Shop items", kindZ = "Dungeon creature", kindN = "NPC spot", kindR = "Rare sighting",
        kindG = "Gathering spot", kindF = "Fishing spot", kindT = "Flight time", kindB = "Boss spot",
        kindW = "Quest rewards", kindU = "Trainer spells", kindJ = "Object name", kindP = "Shop side", kindX = "Zone exit",
        kindK = "Minigame rankings",
        sideA = "Alliance", sideH = "Horde", sideN = "Neutral",
        descRewards = "%s · rewards %d, choices %d", descTeaches = "%s · %d spells",
        noteLang = "other language %d", noteLimit = "over the limit",
        stateListed = "on the channel list", stateUnknown = "faction unknown", stateAway = "left out for now",
        stateNotFound = "not found %d", stateHeld = "not on the list %d",
        stateServer = "other server", stateFaction = "other faction", stateNoName = "no name yet",
        resultOk = "sent", resultFail = "failed (%s)",
        sumOn = "Sharing on", sumOff = "Sharing off. Nothing is sent or received.",
        sumChannel = "channel %d (%s players), %d to whisper", sumNoChannel = "channel not used",
        sumChannelWait = "joining the channel", sumChannelFailed = "channel join failed",
        channelJoined = "Shared channel: %d. %s",
        channelSlotBusy = "Slots 8+ are in use. Waiting for one to be free.",
        channelCombat = "Channel join will resume after combat.",
        channelRetry = "Channel join pending. Retry with /bzshare channel retry.",
        channelJoinStatus = "Shared channel %s, attempt %d: %s", channelJoinNoReply = "join not confirmed",
        sumSession = "This session: %d records from %d players (new %d, waiting %d), %d messages sent (%s)",
        sumLast = "Last send: %s",
        btnShareOn = "Sharing: on", btnShareOff = "Sharing: off",
        btnChannelOn = "Channel: used", btnChannelOff = "Channel: not used", btnClear = "Clear log",
        btnTipOn = "Tooltip lines: on", btnTipOff = "Tooltip lines: off",
        btnViewAll = "Show: every message", btnViewNew = "Show: new only",
        logSince = "Log since %s", emptyList = "Nothing yet.",
        tipNoDetail = "Details are kept for the newest %d messages only.",
        tipCounts = "New %d · waiting for more players %d · had already %d",
        tipWay = "%s: %d messages", tipKind = "%s: %d records", tipFirst = "First seen %s",
        moreRecords = "+%d more",
        npcN = "NPC %d", objectN = "Object %d", itemN = "Item %d", questN = "Quest %d", mapN = "Map %d",
        descStart = "%s · starts at %s", descEnd = "%s · ends at %s", descSpot = "%s · objective %d spot",
        descFrom = "%s (from %s)", descRare = "%s · %s, %s ago", descShop = "%s: %d items", descIn = "%s · %s",
        descMob = "%s (monster)", descFish = "%s: %s x%d", descFlight = "%s · %d:%02d",

        syncLine = "Records in step: mine %d (numbered up to %d), players %d (all taken %d), taking from %d, waiting %d, giving to %d.",
        syncShort = "taking from %d, waiting %d, giving to %d",
        versions = "Versions heard this session: %s", verOld = "v12 or older", verNew = "v13+", colVersion = "Version",
        tipVersion = "Sharing version %s", tipAddons = "Addons: %s", tipTaken = "Records taken: up to %d of %d",
        kindY = "Records (in order)",
    },
    koKR = {
        on = "데이터 공유를 켰습니다.",
        off = "데이터 공유를 껐습니다. 보내지도 받지도 않습니다.",
        channelOn = "공유 데이터 채널을 씁니다.",
        channelOff = "길드로만 공유합니다. 전용 채널은 사용하지 않습니다.",
        tipLinesOn = "툴팁에 BayzUI 정보 줄을 보여 줍니다.",
        tipLinesOff = "툴팁에 BayzUI 정보 줄을 보여 주지 않습니다.",
        mapOn = "지도에 BayzUI 표시를 보여 줍니다.",
        mapOff = "지도에 BayzUI 표시를 보여 주지 않습니다.",
        sharedMarksOn = "지도에 공유 기록으로 생긴 표시를 보여 줍니다.",
        sharedMarksOff = "지도에 공유 기록으로 생긴 표시를 보여 주지 않습니다.",
        arrowOn = "화면의 추적 화살표 창을 보여 줍니다.",
        arrowOff = "화면의 추적 화살표 창을 숨깁니다 (지도의 핀은 그대로).",
        mapArrowOn = "세계 지도의 위치 화살표를 보여 줍니다.",
        mapArrowOff = "세계 지도의 위치 화살표를 숨깁니다.",
        help = "/bzshare (창 열기) | settings | on | off | channel on | channel off | tooltip on | tooltip off | map on | map off | map shared on | map shared off | arrow on | arrow off | map arrow on | map arrow off | status | roster | ping [이름]  (/공유, /공유 툴팁 켜기·끄기, /공유 지도 켜기·끄기, /공유 지도 공유 켜기·끄기, /공유 화살표 켜기·끄기, /공유 지도 화살표 켜기·끄기)",
        helpUser = "/bzshare (설정 열기) | on | off | channel on | channel off | tooltip on | tooltip off | map on | map off | map shared on | map shared off | arrow on | arrow off | map arrow on | map arrow off  (/공유, /공유 툴팁 켜기·끄기, /공유 지도 켜기·끄기, /공유 지도 공유 켜기·끄기, /공유 화살표 켜기·끄기, /공유 지도 화살표 켜기·끄기)",
        setShare = "다른 BayzUI 사용자와 기록 공유",
        setShareTip = "게임하며 본 상인·드롭·퀘스트 NPC·희귀 몬스터·채집 위치를 다른 BayzUI 사용자와 주고받습니다. 끄면 보내지도 받지도 않습니다.",
        setChannel = "8번 이상 bayzdata26 채널 사용",
        setChannelTip = "길드 외에 8번 이상 bayzdata26을 사용합니다. 파티·공격대에서는 사용자만 확인하고 전투 중에는 확인도 멈춥니다.",
        setTips = "툴팁에 BayzUI 정보 표시",
        setTipsTip = "끄면 BayzUI 애드온들이 게임 툴팁(아이템·몬스터·주문 등)에 붙이는 줄과 BayzUI - … 이름표를 모두 숨깁니다. 각 애드온의 설정은 그대로입니다.",
        settingsWhere = "설정: 게임 메뉴 > 설정 > 애드온 > BayzUI - Data Sharing",
        setIntro = "모든 BayzUI 애드온에 함께 적용되는 설정입니다: 다른 사용자와 기록 공유, 툴팁의 BayzUI 정보, 지도의 BayzUI 표시, 추적 화살표.",
        setOpen = "설정 (/bzshare)",
        setHint = "채팅창에 /bzshare 를 입력해도 열립니다.",
        setSub = "모든 BayzUI 애드온에 함께 적용되는 설정",
        setMap = "지도에 BayzUI 표시",
        setMapTip = "끄면 BayzUI 애드온들이 세계 지도·미니맵에 찍는 표시(퀘스트 !·?, 목표 위치, NPC·채집 위치, 교통편·지역 입구, 던전 입구, 비행 조련사, 낚시터)를 모두 숨깁니다. 직접 검색한 결과와 지도 위 버튼은 그대로입니다.",
        setShared = "공유 기록으로 생긴 표시",
        setSharedTip = "끄면 공유 기능으로 따로 생기는 표시(지역 입구, 공유된 약초·광석 위치, 다른 사용자 낚시터)만 숨깁니다. 퀘스트·NPC 위치는 그대로 공유 기록을 섞어 보여 줍니다.",
        setArrow = "화면의 추적 화살표 창",
        setArrowTip = "지도에 추적 핀이 있을 때 뜨는 화살표·거리 창입니다. 끄면 이 창만 숨기고 지도의 핀은 그대로 둡니다.",
        setMapArrow = "세계 지도의 위치 화살표",
        setMapArrowTip = "검색 결과나 퀘스트 길 안내 때 세계 지도에 뜨는 튀는 화살표입니다. 끄면 지도에 화살표를 그리지 않고, 추적 핀과 화면의 화살표 창은 그대로 둡니다.",
        status = "기록: 퀘스트 %d, 희귀 몬스터 목격 %d, 드롭 출처 %d, 채집 위치 %d.",
        applied = "그중 다른 사람에게 받아 쓰고 있는 것: 퀘스트 %d, 희귀 몬스터 목격 %d, 드롭 출처 %d, 채집 위치 %d.",
        traffic = "이번 접속: 받은 기록 %d개 (보낸 사람 %d명), 보낸 메시지 %d개.",
        lastSend = "마지막 보내기: %s (보낼 곳 %d곳).",
        via = "보낸 사람 경로: %s",
        unlisted = "명단 밖 귓속말 %d명",
        results = "보내기 결과: %s",
        roster = "채널 명단: 귓속말 대상 %d명 (명단 %s명, 채널 %s명, 목록 번호 %s, %s 전 갱신), 귓속말 보낸 사람 %d명.",
        rosterNames = "명단: %s",
        noRoster = "채널 명단을 읽지 못했습니다 (%s).",
        seconds = "%d초",
        unknownFaction = "(진영 모름 %d명)",
        rosterLeft = "귓속말 안 보냄: 다른 서버 %d명, 다른 진영 %d명, 잠시 뺌 %d명, 이름 모름 %d명.",
        notFound = "받는 사람을 찾지 못한 귓속말: %d번 (명단에서 뺌).",
        pingSent = "%s님에게 전달 확인을 보냈습니다. 10초 안에 응답이 없으면 전달되지 않은 것입니다.",
        pingFail = "%s님에게 전달 확인을 보내지 못했습니다 (%s).",
        pingSelf = "전달 확인: 나에게 보낸 귓속말이 돌아왔습니다. 애드온 귓속말이 전달됩니다.",
        pong = "전달 확인: %s님이 응답했습니다 (양쪽 모두 새 버전).",
        seen = "%s 전 목격",
        seenShared = "%s 전 목격 (공유)",
        droppedBy = "드롭",
        soldBy = "판매",
        fromOthers = "(공유 %d)",
        andMore = "외 %d곳",
        manyDrops = "여러 몬스터 (%d곳)",
        manyVendors = "여러 상인 (%d곳)",
        object = "오브젝트",
        minutes = "%d분",
        hours = "%d시간",
        days = "%d일",

        winTitle = "BayzUI - 데이터 공유",
        tabRecv = "받은 기록", tabPeople = "사람", tabSent = "보낸 기록", tabKinds = "종류별",
        colTime = "시간", colFrom = "보낸 사람", colWay = "경로", colKind = "종류", colRecords = "기록",
        colNew = "새 기록", colNote = "비고", colName = "이름", colWays = "받은 경로", colMsgs = "메시지",
        colWhispered = "귓속말 보냄", colLast = "마지막", colState = "상태", colTo = "받는 곳", colResult = "결과",
        colReceived = "받은 기록", colSentRecs = "보낸 기록", colOwn = "내 기록", colInUse = "쓰는 중", colWhere = "보이는 곳",
        whereE = "퀘스트 지도 ?·NPC 툴팁", whereS = "퀘스트 지도 !·NPC 툴팁", whereQ = "퀘스트 주는 NPC (!)",
        whereV = "퀘스트 목표 위치", whereI = "퀘스트 아이템 위치", whereD = "퀘스트 아이템 위치",
        whereO = "퀘스트 아이템 위치", whereL = "아이템 툴팁 드롭·도안·장비", whereM = "아이템 툴팁 판매·도안·장비",
        whereP = "다른 진영 상점 거르기", whereZ = "장비 출처의 던전 이름", whereN = "지도 찾기 위치",
        whereX = "지역 지도 입구", whereR = "희귀 몬스터 툴팁·알림", whereG = "약초·광석 지도 아이콘",
        whereF = "낚시 지도 (금색 핀)", whereT = "비행 소요 시간", whereB = "던전 보스 위치",
        whereW = "아이템 툴팁 퀘스트 출처·장비", whereU = "도안 트레이너", whereJ = "드롭 출처 이름",
        whereK = "미니게임 순위표",
        colWait = "확인 대기", colKnown = "이미 있음", colContent = "받은 내용", colFresh = "새로 찾음",
        tipFresh = "이번 접속에 새로 찾은 기록 %d개를 먼저 보냄",
        wayChannel = "채널", wayWhisper = "귓속말", wayGuild = "길드", wayParty = "파티", wayRaid = "공격대",
        wayInstance = "인스턴스",
        kindE = "퀘스트 완료 NPC", kindS = "퀘스트 시작 NPC", kindQ = "퀘스트를 준 NPC", kindV = "퀘스트 장소",
        kindI = "퀘스트 아이템 출처", kindD = "퀘스트 아이템 드롭", kindO = "퀘스트 아이템 오브젝트",
        kindL = "드롭 출처", kindM = "상점 물건", kindZ = "던전 몬스터", kindN = "NPC 위치",
        kindR = "희귀 몬스터 목격", kindG = "채집 위치", kindF = "낚시 자리", kindT = "비행 시간", kindB = "보스 위치",
        kindW = "퀘스트 보상", kindU = "트레이너 주문", kindJ = "오브젝트 이름", kindP = "상점 진영", kindX = "지역 입구",
        kindK = "미니게임 순위",
        sideA = "얼라이언스", sideH = "호드", sideN = "중립",
        descRewards = "%s · 보상 %d, 선택 %d", descTeaches = "%s · 주문 %d개",
        noteLang = "언어 다름 %d", noteLimit = "받기 한도 넘음",
        stateListed = "채널 명단", stateUnknown = "진영 모름", stateAway = "잠시 뺌",
        stateNotFound = "찾지 못함 %d", stateHeld = "명단 밖 %d",
        stateServer = "다른 서버", stateFaction = "다른 진영", stateNoName = "이름 모름",
        resultOk = "보냄", resultFail = "실패 (%s)",
        sumOn = "공유 켜짐", sumOff = "공유 꺼짐. 보내지도 받지도 않습니다.",
        sumChannel = "채널 %d번 (%s명), 귓속말 대상 %d명", sumNoChannel = "채널 안 씀",
        sumChannelWait = "채널 들어가는 중", sumChannelFailed = "채널 참여 실패",
        channelJoined = "공유 채널: %d. %s",
        channelSlotBusy = "8번 이상 자리를 다른 채널이 사용 중입니다. 자리가 비면 참여합니다.",
        channelCombat = "전투가 끝나면 공유 채널에 참여합니다.",
        channelRetry = "공유 채널 참여 대기 중입니다. /bzshare channel retry 로 재시도할 수 있습니다.",
        channelJoinStatus = "공유 채널 %s 참여 시도 %d회: %s", channelJoinNoReply = "참여 확인 응답 없음",
        sumSession = "이번 접속: 받은 기록 %d개 (%d명, 새 기록 %d개, 확인 대기 %d개), 보낸 메시지 %d개 (%s)",
        sumLast = "마지막 보내기: %s",
        btnShareOn = "공유: 켜짐", btnShareOff = "공유: 꺼짐",
        btnChannelOn = "채널: 씀", btnChannelOff = "채널: 안 씀", btnClear = "기록 지우기",
        btnTipOn = "툴팁 줄: 보임", btnTipOff = "툴팁 줄: 숨김",
        btnViewAll = "보기: 모든 메시지", btnViewNew = "보기: 새 기록만",
        logSince = "%s부터 기록", emptyList = "아직 없습니다.",
        tipNoDetail = "자세한 내용은 최근 메시지 %d개만 남습니다.",
        tipCounts = "새 기록 %d · 다른 사람 확인 대기 %d · 이미 있음 %d",
        tipWay = "%s: 메시지 %d개", tipKind = "%s: 기록 %d개", tipFirst = "처음 본 때: %s",
        moreRecords = "외 %d개",
        npcN = "NPC %d", objectN = "오브젝트 %d", itemN = "아이템 %d", questN = "퀘스트 %d", mapN = "지도 %d",
        descStart = "%s · 시작: %s", descEnd = "%s · 완료: %s", descSpot = "%s · 목표 %d 장소",
        descFrom = "%s (출처: %s)", descRare = "%s · %s, %s 전", descShop = "%s: 물건 %d개", descIn = "%s · %s",
        descMob = "%s (몬스터)", descFish = "%s: %s x%d", descFlight = "%s · %d:%02d",

        syncLine = "기록 맞추기: 내 기록 %d개 (번호 %d까지), 상대 %d명 (다 받음 %d명), 받는 중 %d명, 받을 차례 %d명, 보내는 중 %d명.",
        syncShort = "받는 중 %d명, 받을 차례 %d명, 보내는 중 %d명",
        versions = "이번 접속에 본 버전: %s", verOld = "v12 이하", verNew = "v13 이상", colVersion = "버전",
        tipVersion = "공유 버전 %s", tipAddons = "애드온: %s", tipTaken = "받은 기록: 번호 %d까지 (상대 %d까지)",
        kindY = "기록 (번호 순서)",
    },
}

lib.languageOf = lib.languageOf or {}
function lib.SetLanguageSource(owner, fn)
    if type(owner) ~= "string" then return end
    lib.languageOf[owner] = (type(fn) == "function") and fn or nil
end
local function activeLocale()
    local fns = lib.languageOf or {}
    local fn = lib.itemLinesBy and fns[lib.itemLinesBy]
    if not fn then
        for _, f in pairs(fns) do fn = f; break end
    end
    if fn then
        local ok, code = pcall(fn)
        if ok and type(code) == "string" and code ~= "" and code ~= "auto" and code ~= "Auto" then
            if code == "esMX" then code = "esES" elseif code == "enGB" then code = "enUS" end
            return code
        end
    end
    return (GetLocale and GetLocale()) or "enUS"
end
local function T(key)
    local set = TEXTS[activeLocale()] or TEXTS.enUS
    return set[key] or TEXTS.enUS[key] or key
end
lib.Text = T

local function verText(v)
    if v == "12" then return T("verOld") end
    if v == "13+" then return T("verNew") end
    return "v" .. tostring(v)
end

local function say(text)
    if DEFAULT_CHAT_FRAME and not (InCombatLockdown and InCombatLockdown()) then
        DEFAULT_CHAT_FRAME:AddMessage("|cff4bc8e8BayzUI|r: " .. tostring(text))
    end
end

local function ago(t, secs)
    local age = max(0, now() - (t or 0))
    if secs and age < 60 then return format(T("seconds"), floor(age)) end
    if age < 3600 then return format(T("minutes"), max(1, floor(age / 60))) end
    if age < 86400 then return format(T("hours"), floor(age / 3600)) end
    return format(T("days"), floor(age / 86400))
end
lib.Ago = ago

local QUEST_KEYS = { "questEnders", "questGivers", "questEventSpots", "questEventShared",
    "questDropItems", "questDropSources", "questShareInbox", "questGiversAlt", "questEndersAlt" }

local function fresh()
    local d = { v = 1, settings = {}, quest = {}, rare = {}, drops = {}, gather = {}, names = {}, inbox = {}, ext = {}, sync = {} }
    for _, key in ipairs(QUEST_KEYS) do d.quest[key] = {} end
    return d
end

local function shape(d)
    if type(d) ~= "table" then return fresh() end
    for _, key in ipairs({ "settings", "quest", "rare", "drops", "gather", "names", "inbox", "ext", "sync" }) do
        if type(d[key]) ~= "table" then d[key] = {} end
    end
    for _, key in ipairs(QUEST_KEYS) do
        if type(d.quest[key]) ~= "table" then d.quest[key] = {} end
    end
    d.v = 1
    return d
end

local function isRecord(t)
    return t.key ~= nil or t.t ~= nil or type(t[1]) == "number"
end

local function isBetterRankEntry(cand, cur)
    if type(cand) ~= "table" then return false end
    if type(cur) ~= "table" then return true end
    if type(cand.score) == "number" and type(cur.score) == "number" then
        if cand.score ~= cur.score then return cand.score > cur.score end
        local ca, ea = tonumber(cand.accuracy) or 0, tonumber(cur.accuracy) or 0
        if ca ~= ea then return ca > ea end
        local cs, es = tonumber(cand.stage) or 0, tonumber(cur.stage) or 0
        if cs ~= es then return cs > es end
        return (tonumber(cand.updatedAt or cand.t) or 0) > (tonumber(cur.updatedAt or cur.t) or 0)
    elseif type(cand.value) == "number" and type(cur.value) == "number" then
        if cand.value ~= cur.value then return cand.value < cur.value end
        return (tonumber(cand.updatedAt or cand.t) or 0) > (tonumber(cur.updatedAt or cur.t) or 0)
    end
    return (tonumber(cand.updatedAt or cand.t) or 0) > (tonumber(cur.updatedAt or cur.t) or 0)
end

local function mergeRankings(dstK, srcK)
    if type(srcK) ~= "table" then return end
    if type(srcK.own) == "table" then
        dstK.own = type(dstK.own) == "table" and dstK.own or {}
        for boardKey, entry in pairs(srcK.own) do
            if type(entry) == "table" and isBetterRankEntry(entry, dstK.own[boardKey]) then
                dstK.own[boardKey] = entry
            end
        end
    end
    if type(srcK.boards) == "table" then
        dstK.boards = type(dstK.boards) == "table" and dstK.boards or {}
        for boardKey, board in pairs(srcK.boards) do
            if type(board) == "table" then
                dstK.boards[boardKey] = type(dstK.boards[boardKey]) == "table" and dstK.boards[boardKey] or {}
                local dstBoard = dstK.boards[boardKey]
                for player, entry in pairs(board) do
                    if type(entry) == "table" and isBetterRankEntry(entry, dstBoard[player]) then
                        dstBoard[player] = entry
                    end
                end
            end
        end
    end
end

local function mergePeers(dstPeers, srcPeers)
    if type(srcPeers) ~= "table" then return end
    for id, sv in pairs(srcPeers) do
        if type(sv) == "table" then
            local dv = dstPeers[id]
            if type(dv) ~= "table" then
                dstPeers[id] = sv
            else
                local st, dt = tonumber(sv.t) or 0, tonumber(dv.t) or 0
                if st > dt then
                    dstPeers[id] = sv
                elseif st == dt and (tonumber(sv.h) or 0) > (tonumber(dv.h) or 0) then
                    dstPeers[id] = sv
                end
            end
        end
    end
end

local function mergeLiveCache(dst, src)
    if type(src) ~= "table" then return end
    if type(src.A) == "table" then
        dst.A = type(dst.A) == "table" and dst.A or {}
        for scope, items in pairs(src.A) do
            if type(items) == "table" then
                dst.A[scope] = type(dst.A[scope]) == "table" and dst.A[scope] or {}
                local dScope = dst.A[scope]
                for itemID, sRec in pairs(items) do
                    if type(sRec) == "table" then
                        local dRec = dScope[itemID]
                        if type(dRec) ~= "table" or (tonumber(sRec.t) or 0) > (tonumber(dRec.t) or 0) then
                            dScope[itemID] = sRec
                        end
                    end
                end
            end
        end
    end
    if type(src.C) == "table" then
        dst.C = type(dst.C) == "table" and dst.C or {}
        for spellID, sRec in pairs(src.C) do
            if type(sRec) == "table" then
                local dRec = dst.C[spellID]
                if type(dRec) ~= "table" or (tonumber(sRec.t) or 0) > (tonumber(dRec.t) or 0) then
                    dst.C[spellID] = sRec
                end
            end
        end
    end
end

local function merge(dst, src, depth)
    if depth > 8 then return end
    for k, v in pairs(src) do
        local d = dst[k]
        if d == nil then
            dst[k] = v
        elseif type(d) == "number" and type(v) == "number" then
            if v > d then dst[k] = v end
        elseif d == "s" and type(v) == "number" then
            dst[k] = v
        elseif type(d) == "table" and type(v) == "table" then
            if isRecord(d) or isRecord(v) then
                if d.shared and not v.shared then
                    dst[k] = v
                elseif type(d.t) == "number" and type(v.t) == "number" and v.t > d.t and (v.shared or not d.shared) then
                    dst[k] = v
                end
            else
                merge(d, v, depth + 1)
            end
        end
    end
end

function lib.Data()
    if not lib.data then lib.data = fresh() end
    return lib.data
end

function activity.adopt(saved)
    local log = saved.log
    saved.log = nil
    if type(log) ~= "table" then return end
    local cur = lib.savedLog
    if type(cur) ~= "table" or (tonumber(log.at) or 0) > (tonumber(cur.at) or 0) then lib.savedLog = log end
end

do

    local KEEP_FIRST = { "BayzUI-MapFinder", "BayzUI-Quest", "BayzUI-Tooltip", "BayzUI-BestGear",
        "BayzUI-DungeonGuide", "BayzUI-Professions" }
    local rank = {}
    for i, name in ipairs(KEEP_FIRST) do rank[name] = i end

    lib.storeLoaded = lib.storeLoaded or {}

    function lib.StoreName(name)
        return "BayzUI_ShareStore_" .. (tostring(name):gsub("^BayzUI%-", ""))
    end

    local function asText(v, depth)
        if type(v) ~= "table" then return type(v):sub(1, 1) .. tostring(v) end
        if depth > 6 then return "?" end
        local keys = {}
        for k in pairs(v) do keys[#keys + 1] = k end
        table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
        for i, k in ipairs(keys) do keys[i] = asText(k, 0) .. "=" .. asText(v[k], depth + 1) end
        return "{" .. concat(keys, ",") .. "}"
    end

    local old = lib.data
    if type(old) == "table" and lib.settingsAt == nil and type(old.settings) == "table" and next(old.settings) ~= nil then
        lib.settingsAt = tonumber(old.settingsAt) or tonumber(old.savedAt) or 0
        lib.settingsSnap = asText(old.settings, 0)
    end
    if type(old) == "table" and lib.windowScalesAt == nil and type(old.windowScales) == "table" then
        lib.windowScalesAt = tonumber(old.savedAt) or 0
    end

    function lib.TakeIn(saved)
        local data = lib.Data()
        if type(saved) ~= "table" or saved == data then return false end
        activity.adopt(saved)
        local savedAt = tonumber(saved.savedAt) or 0
        local s, at = saved.settings, tonumber(saved.settingsAt) or savedAt
        saved.settings, saved.settingsAt, saved.savedAt = nil, nil, nil
        local scales = saved.windowScales
        saved.windowScales = nil
        local srcLive = saved.liveCache
        saved.liveCache = nil
        local srcK = type(saved.ext) == "table" and saved.ext.K or nil
        if type(srcK) == "table" then saved.ext.K = nil end
        local srcPeers = type(saved.sync) == "table" and saved.sync.peers or nil
        if type(srcPeers) == "table" then saved.sync.peers = nil end
        shape(data)
        local cur = data.settings
        if type(s) == "table" and s ~= cur and at > (lib.settingsAt or -1) then
            for k in pairs(cur) do cur[k] = nil end
            for k, v in pairs(s) do cur[k] = v end
            lib.settingsAt, lib.settingsSnap = at, asText(cur, 0)
        end
        if type(scales) == "table" then
            if type(data.windowScales) ~= "table" then
                data.windowScales = {}
                for k, v in pairs(scales) do data.windowScales[k] = v end
                lib.windowScalesAt = savedAt
            elseif savedAt > (lib.windowScalesAt or -1) then
                for k, v in pairs(scales) do data.windowScales[k] = v end
                lib.windowScalesAt = savedAt
            else
                for k, v in pairs(scales) do
                    if data.windowScales[k] == nil then data.windowScales[k] = v end
                end
            end
        end
        if type(srcK) == "table" then
            data.ext.K = type(data.ext.K) == "table" and data.ext.K or {}
            mergeRankings(data.ext.K, srcK)
        end
        if type(srcPeers) == "table" then
            data.sync.peers = type(data.sync.peers) == "table" and data.sync.peers or {}
            mergePeers(data.sync.peers, srcPeers)
        end
        if type(srcLive) == "table" then
            data.liveCache = type(data.liveCache) == "table" and data.liveCache or {}
            mergeLiveCache(data.liveCache, srcLive)
        end
        if type(saved.sync) == "table" and type(data.sync.id) == "string" and type(saved.sync.id) == "string"
            and data.sync.id ~= saved.sync.id then
            if savedAt > (lib.savedAt or -1) then
                data.sync.id, data.sync.last, data.sync.seq = saved.sync.id, saved.sync.last, saved.sync.seq
            end
            saved.sync.id, saved.sync.last, saved.sync.seq = nil, nil, nil
        end
        if savedAt > (lib.savedAt or -1) then lib.savedAt = savedAt end
        merge(data, shape(saved), 0)
        lib.savedGeneration = (lib.savedGeneration or 0) + 1
        if lib.MarkSyncDirty then lib.MarkSyncDirty() end

        if lib.LookupsChanged then lib.LookupsChanged() end
        return true
    end

    function lib.TakeSaved()
        local data = lib.Data()
        lib.TakeIn(_G.BayzUI_SharedData)
        _G.BayzUI_SharedData = data
        for name in pairs(lib.hosts) do
            local key = lib.StoreName(name)
            local store = _G[key]
            if type(store) == "table" and store ~= data then
                lib.TakeIn(store)
                lib.storeLoaded[name] = true
                _G[key] = nil
            end
        end
        shape(data)
    end

    function lib.OnAddonLoaded(name)
        if not lib.hosts[name] then return end
        lib.TakeSaved()
    end

    function lib.Keepers()
        local list = {}
        for name in pairs(lib.storeHosts) do
            if lib.hosts[name] then list[#list + 1] = name end
        end
        table.sort(list, function(a, b)
            local ra, rb = rank[a] or 99, rank[b] or 99
            if ra ~= rb then return ra < rb end
            return a < b
        end)
        return { list[1], list[2] }, list
    end

    function lib.OnLogout()
        local data = lib.Data()
        shape(data)

        if lib.DevMode and lib.DevMode() then
            if type(data.log) ~= "table" and type(lib.savedLog) == "table" then
                data.log, lib.savedLog = lib.savedLog, nil
            end
        else
            data.log = nil
            lib.savedLog = nil
        end
        if lib.CompactSaved then pcall(lib.CompactSaved) end
        local t = now()
        data.savedAt = t

        data.settingsAt = asText(data.settings, 0) ~= (lib.settingsSnap or "{}") and t or (lib.settingsAt or 0)
        local _, list = lib.Keepers()
        local proven = false
        for i, name in ipairs(list) do
            _G[lib.StoreName(name)] = i <= 2 and data or nil
            if i <= 2 and lib.storeLoaded[name] then proven = true end
        end
        local all = true
        for name in pairs(lib.hosts) do
            if not lib.storeHosts[name] then all = false end
        end
        _G.BayzUI_SharedData = not (proven and all) and data or nil
    end
end

local function settings() return lib.Data().settings end

function lib.IsEnabled() return settings().off ~= true end

function lib.ChannelSelected()
    return settings().noChannel ~= true
end
function lib.UsesChannel() return lib.IsEnabled() and lib.ChannelSelected() end

local ITEM_TIP_HOSTS = { "BayzUI-Tooltip", "BayzUI-MapFinder", "BayzUI-BestGear",
    "BayzUI-Professions", "BayzUI-Bags", "BayzUI-Quest" }
local UNIT_TIP_HOSTS = { "BayzUI-Tooltip", "BayzUI-MapFinder" }
local function tipHostLoaded(list)
    for _, name in ipairs(list) do
        if lib.hosts[name] then return true end
    end
    return false
end

function lib.TooltipLinesOn() return settings().noTooltip ~= true end
function lib.SetTooltipLines(on)
    settings().noTooltip = not on or nil
    for _, fn in pairs(lib.callbacks or {}) do pcall(fn, { tooltip = true }) end
end

function lib.MapMarksOn() return settings().noMapMarks ~= true end
function lib.SharedMarksOn() return lib.MapMarksOn() and settings().noSharedMarks ~= true end
function lib.SetMapMarks(on)
    settings().noMapMarks = not on or nil
    for _, fn in pairs(lib.callbacks or {}) do pcall(fn, { mapMarks = true }) end
end
function lib.SetSharedMarks(on)
    settings().noSharedMarks = not on or nil
    for _, fn in pairs(lib.callbacks or {}) do pcall(fn, { mapMarks = true }) end
end

function lib.ArrowOn() return settings().noArrow ~= true end
function lib.SetArrow(on)
    settings().noArrow = not on or nil
    local arrow = _G.BayzUI_WaypointArrow
    if type(arrow) == "table" and type(arrow.Refresh) == "function" then pcall(arrow.Refresh) end

    if lib.RefreshSettings then pcall(lib.RefreshSettings) end
    for _, fn in pairs(lib.callbacks or {}) do pcall(fn, { arrow = true }) end
end

function lib.MapArrowOn() return settings().noMapArrow ~= true end
function lib.SetMapArrow(on)
    settings().noMapArrow = not on or nil
    if lib.RefreshSettings then pcall(lib.RefreshSettings) end
    for _, fn in pairs(lib.callbacks or {}) do pcall(fn, { mapArrow = true }) end
end

-- kind "unit"
function lib.ShowsTooltips(kind)
    if not lib.TooltipLinesOn() then return false end
    return tipHostLoaded(kind == "unit" and UNIT_TIP_HOSTS or ITEM_TIP_HOSTS)
end

function lib.AttachQuestDB(db)
    if type(db) ~= "table" then return end

    lib.TakeSaved()
    local q = lib.Data().quest
    for _, key in ipairs(QUEST_KEYS) do
        local own = rawget(db, key)
        if type(own) == "table" and own ~= q[key] then merge(q[key], own, 0) end
        rawset(db, key, nil)
    end
    local redirect = {}
    for _, key in ipairs(QUEST_KEYS) do redirect[key] = true end
    setmetatable(db, {
        __index = function(_, key) if redirect[key] then return q[key] end end,
        __newindex = function(t, key, value)
            if redirect[key] then
                if type(value) == "table" and value ~= q[key] then merge(q[key], value, 0) end
            else
                rawset(t, key, value)
            end
        end,
    })
end

lib.callbacks = lib.callbacks or {}

function lib.RegisterCallback(owner, fn)
    if type(fn) == "function" then lib.callbacks[owner] = fn end
end

do

    function lib.WorkBudget(worker, combat)
        if worker == "kit" then return combat and 0.65 or 1.25 end
        if worker == "gear" then return combat and 0 or 0.90 end
        return combat and 0.35 or 0.85
    end
    lib.jobQueue = lib.jobQueue or {}
    lib.jobByKey = lib.jobByKey or {}
    local queue, byKey = lib.jobQueue, lib.jobByKey
    local running, deadline, steps = nil, 0, 0

    local function clockMs()
        if type(debugprofilestop) == "function" then return debugprofilestop() end
        return clock() * 1000
    end

    function lib.Pause(weight)
        if not running or coroutine.running() ~= running then return end
        steps = steps + (tonumber(weight) or 1)
        if steps >= 16 then
            steps = 0
            if clockMs() >= deadline then coroutine.yield() end
        end
    end

    local function runJob(job, untilMs)
        running, deadline, steps = job.co, untilMs, 0
        local ok, err = coroutine.resume(job.co)
        running = nil
        if ok and coroutine.status(job.co) ~= "dead" then return false end
        for i, j in ipairs(queue) do
            if j == job then
                table.remove(queue, i)
                break
            end
        end
        byKey[job.key] = nil
        if job.done then pcall(job.done, ok, err) end
        if not ok and geterrorhandler then pcall(geterrorhandler(), err) end
        return true
    end

    local frame = lib.jobFrame or CreateFrame("Frame")
    if not queue[1] then frame:Hide() end
    frame:SetScript("OnUpdate", function(self)
        local combat = InCombatLockdown and InCombatLockdown()
        local untilMs = clockMs() + lib.WorkBudget("share", combat)
        local turns = 0
        while queue[1] and turns < 20 and clockMs() < untilMs do
            turns = turns + 1
            if (combat or lib.ShareGroup()) and queue[1].key == "shareSend" then
                local other
                for i = 2, #queue do
                    if queue[i].key ~= "shareSend" then other = queue[i]; break end
                end
                if not other then
                    self:Hide()
                    return
                end
                runJob(other, untilMs)
            else
                runJob(queue[1], untilMs)
            end
        end
        if not queue[1] then self:Hide() end
    end)
    lib.jobFrame = frame

    function lib.ResumeJobs()
        if not queue[1] or not frame or frame:IsShown() then return end
        local combat = InCombatLockdown and InCombatLockdown()
        if (combat or lib.ShareGroup()) and queue[1].key == "shareSend" then
            for i = 2, #queue do
                if queue[i].key ~= "shareSend" then frame:Show(); return end
            end
            return
        end
        frame:Show()
    end

    function lib.Background(key, fn, done, nowMs)
        if byKey[key] or type(fn) ~= "function" then return nil end
        local job = { key = key, co = coroutine.create(fn), done = done }
        byKey[key] = job
        queue[#queue + 1] = job
        if tonumber(nowMs) and not running and runJob(job, clockMs() + nowMs) then return true end
        frame:Show()
        return false
    end

    function lib.BackgroundBusy(key)
        return byKey[key] ~= nil
    end

    local WAIT, RETRY = 2, 60
    lib.lookups = lib.lookups or {}
    lib.listeners = lib.listeners or {}
    local lookups, listeners = lib.lookups, lib.listeners

    function lib.OnLookupReady(key, fn)
        if type(key) == "string" then listeners[key] = type(fn) == "function" and fn or nil end
    end

    function lib.LookupVersion(name)
        local l = lookups[name]
        return l and l.revision or 0
    end

    function lib.DefineLookup(name, spec)
        local prev = lookups[name]
        if type(prev) == "table" and type(spec) == "table" and prev.revision and not spec.revision then
            spec.revision = prev.revision
        end
        lookups[name] = spec
    end

    local function start(name, l)
        local queued = lib.Background("lookup:" .. name, function()
            l.dirty = false
            local input = l.input and l.input()
            local value = l.build()
            l.value, l.builtFrom, l.builtAt = value, input, clock()
        end, function(ok)
            l.pending = false
            if not ok then
                l.retryAt = clock() + RETRY
                l.dirty = true
                return
            end
            l.revision = (l.revision or 0) + 1
            for _, fn in pairs(listeners) do pcall(fn, name, l.revision) end

            if l.dirty and C_Timer and C_Timer.After then lib.Lookup(name) end
        end)
        if queued == nil then l.pending = false end
    end

    function lib.Lookup(name)
        local l = lookups[name]
        if not l then return nil end
        if l.value and not l.dirty then
            local age = type(l.maxAge) == "function" and l.maxAge(l.value) or l.maxAge
            if (l.input and l.input() ~= l.builtFrom) or (age and clock() - (l.builtAt or 0) > age) then
                l.dirty = true
            end
        end
        if (not l.value or l.dirty) and not l.pending and clock() >= (l.retryAt or 0) then
            l.pending = true
            if l.value and C_Timer and C_Timer.After then
                C_Timer.After(WAIT, function() start(name, l) end)
            else
                start(name, l)
            end
        end
        return l.value
    end

    function lib.IndexDrop(src, id)
        local l = lookups.drops
        if not l or not l.value or l.dirty or l.pending or l.input() ~= l.builtFrom then return false end
        local previous, mine, nextList = l.value[id], lib.Data().drops, {}
        local inserted = false
        for _, other in ipairs(previous or {}) do
            if not inserted and not (mine[other] and mine[other][id]) then
                nextList[#nextList + 1], inserted = src, true
            end
            if other ~= src then nextList[#nextList + 1] = other end
        end
        if not inserted then nextList[#nextList + 1] = src end
        l.value[id] = nextList
        l.revision = (l.revision or 0) + 1
        if not previous and lookups.scrolls then lookups.scrolls.dirty = true end
        return true
    end

    function lib.LookupsChanged(kind)
        for _, l in pairs(lookups) do
            if kind == nil or (l.on and l.on[kind]) then l.dirty = true end
        end
    end
end

local pendingKinds = {}
local function changed(kind, indexed)
    activity.seq = activity.seq + 1
    pendingKinds[kind] = true
    if lib.MarkSyncDirty then lib.MarkSyncDirty() end
    if not indexed then lib.LookupsChanged(kind) end
end

local function flushChanged()
    if not next(pendingKinds) then return end
    local kinds = pendingKinds
    pendingKinds = {}
    for _, fn in pairs(lib.callbacks) do pcall(fn, kinds) end
end

local function playerSpot()
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition and C_Map.GetWorldPosFromMapPos) then return nil end
    local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    if not okMap or type(mapID) ~= "number" or isSecret(mapID) then return nil end
    local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
    if not okPos or not pos then return nil end
    local okWorld, continent, world = pcall(C_Map.GetWorldPosFromMapPos, mapID, pos)
    if not okWorld or type(continent) ~= "number" or isSecret(continent) or type(world) ~= "table" then return nil end
    local x, y = world.x, world.y
    if type(x) ~= "number" or type(y) ~= "number" or isSecret(x) or isSecret(y) then return nil end
    return { continent, floor(x * 10 + 0.5) / 10, floor(y * 10 + 0.5) / 10 }
end
lib.PlayerSpot = playerSpot

local function playerMapPos()
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return nil end
    local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    if not okMap or type(mapID) ~= "number" or isSecret(mapID) then return nil end
    local okPos, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
    if not okPos or not pos then return nil end
    local okXY, x, y = pcall(pos.GetXY, pos)
    if not okXY or type(x) ~= "number" or type(y) ~= "number" or isSecret(x) or isSecret(y) then return nil end
    return mapID, floor(x * 1000 + 0.5) / 1000, floor(y * 1000 + 0.5) / 1000
end

local function guidSource(guid)
    if type(guid) ~= "string" or isSecret(guid) then return nil end
    local unitType, _, _, _, _, id = strsplit("-", guid)
    id = safeNum(id)
    if not id or id <= 0 then return nil end
    if unitType == "Creature" or unitType == "Vehicle" then return "n" .. id, id end
    if unitType == "GameObject" then return "o" .. id, id end
    return nil
end

local function questPartnerKey()
    for _, unit in ipairs({ "questnpc", "npc" }) do
        local ok, guid = pcall(UnitGUID, unit)
        if not ok or isSecret(guid) then return nil end
        if guid ~= nil then
            local src, id = guidSource(guid)
            if not src then return nil end
            return (src:sub(1, 1) == "n" and "npc:" or "object:") .. id
        end
    end
    return nil
end

local pendingTurnIn

local function onQuestDetail()
    if type(GetQuestID) ~= "function" then return end
    local okQ, rawQ = pcall(GetQuestID)
    local questID = okQ and safeNum(rawQ) or nil
    if not questID or questID <= 0 then return end
    local key = questPartnerKey()
    if not key then return end
    local givers = lib.Data().quest.questGivers
    local current = givers[questID]
    if type(current) == "table" and not current.shared and current.key == key then return end
    givers[questID] = { key = key, spot = playerSpot() }
    if lib.MarkSyncDirty then lib.MarkSyncDirty() end
end

local function onQuestComplete()
    if type(GetQuestID) ~= "function" then pendingTurnIn = nil return end
    local okQ, rawQ = pcall(GetQuestID)
    local questID = okQ and safeNum(rawQ) or nil
    if not questID or questID <= 0 then pendingTurnIn = nil return end
    local key = questPartnerKey()
    if not key then pendingTurnIn = nil return end
    pendingTurnIn = { questID = questID, key = key, spot = playerSpot() }
end

local function onQuestTurnedIn(questID)
    questID = safeNum(questID)
    local pending = pendingTurnIn
    pendingTurnIn = nil
    if not questID or not pending or pending.questID ~= questID then return end
    lib.Data().quest.questEnders[questID] = { key = pending.key, spot = pending.spot }
    if lib.MarkSyncDirty then lib.MarkSyncDirty() end
end

local RARE_CLASSES = { rare = true, rareelite = true }
local RARE_AGAIN = 60

local function noteName(id, unit)
    local ok, name = pcall(UnitName, unit)
    if ok and type(name) == "string" and not isSecret(name) and name ~= "" then
        lib.Data().names["n" .. id] = name
    end
end

local function checkUnit(unit)
    if not unit or not lib.IsEnabled() then return end
    local okE, exists = pcall(UnitExists, unit)
    if not okE or not exists or isSecret(exists) then return end
    local okP, isPlayer = pcall(UnitIsPlayer, unit)
    if not okP or isSecret(isPlayer) or isPlayer then return end
    local okG, guid = pcall(UnitGUID, unit)
    local src, id
    if okG then src, id = guidSource(guid) end
    if not src or src:sub(1, 1) ~= "n" then return end
    local okC, class = pcall(UnitClassification, unit)
    if not okC or isSecret(class) or not RARE_CLASSES[class] then return end
    if inInstance() then return end
    noteName(id, unit)
    local rare = lib.Data().rare
    local current = rare[id]
    local t = now()
    if type(current) == "table" and not current.shared and t - (current.t or 0) < RARE_AGAIN then return end
    local mapID, x, y = playerMapPos()
    if not mapID then return end
    rare[id] = { m = mapID, x = x, y = y, t = t }
    changed("rare")
    if type(lib.ReportLiveRare) == "function" then
        local hpPct = 100
        if type(UnitIsDead) == "function" then
            local okD, dead = pcall(UnitIsDead, unit)
            if okD and not isSecret(dead) and dead then hpPct = 0 end
        end
        if hpPct > 0 and type(UnitHealth) == "function" and type(UnitHealthMax) == "function" then
            local okH, hp = pcall(UnitHealth, unit)
            local okM, hpMax = pcall(UnitHealthMax, unit)
            hp, hpMax = okH and safeNum(hp) or nil, okM and safeNum(hpMax) or nil
            if hp and hpMax and hpMax > 0 then
                hpPct = max(0, min(100, floor(hp * 100 / hpMax + 0.5)))
            end
        end
        pcall(lib.ReportLiveRare, id, mapID, x, y, hpPct)
    end
end

local function newRecentCache(lifetime, limit, rejectOverflow)
    local values, keys, expires = {}, {}, {}
    local head, count, timer = 1, 0, nil

    local function removeOldest()
        values[keys[head]] = nil
        keys[head], expires[head] = nil, nil
        head = head % limit + 1
        count = count - 1
    end

    local function prune(t)
        if count == 0 then return end
        while count > 0 and expires[head] <= t do removeOldest() end
        if count == 0 then
            values, keys, expires = {}, {}, {}
            head = 1
        end
    end

    local function sweep()
        timer = nil
        prune(GetTime())
        if count > 0 then timer = C_Timer.NewTimer(lifetime, sweep) end
    end

    return function(key, makeValue)
        local t = GetTime()
        prune(t)
        if values[key] ~= nil then return values[key], false end
        if count == limit then
            if rejectOverflow then return nil, false end
            removeOldest()
        end
        local slot = (head - 1 + count) % limit + 1
        local value = makeValue and makeValue() or true
        values[key], keys[slot], expires[slot] = value, key, t + lifetime
        count = count + 1
        if not timer and C_Timer and C_Timer.NewTimer then
            timer = C_Timer.NewTimer(lifetime, sweep)
        end
        return value, true
    end
end
lib.NewRecentCache = newRecentCache

local seenLoot = newRecentCache(2 * 60 * 60, 8192)
local GATHER_SAME = 3
local GATHER_MAX = 30

local function nearSpot(list, spot)
    for _, s in ipairs(list) do
        if s[1] == spot[1] then
            local dx, dy = s[2] - spot[2], s[3] - spot[3]
            if dx * dx + dy * dy <= GATHER_SAME * GATHER_SAME then return s end
        end
    end
    return nil
end

local function addGatherSpot(objectID, spot, shared)
    local gather = lib.Data().gather
    local list = gather[objectID]
    if not list then
        list = {}
        gather[objectID] = list
    end
    local near = nearSpot(list, spot)
    if near then
        if not shared and near.shared then near.shared = nil end
        return false
    end
    if #list >= GATHER_MAX then

        if shared then return false end
        for i = #list, 1, -1 do
            if type(list[i]) == "table" and list[i].shared then
                list[i] = spot
                return true
            end
        end
        return false
    end
    if shared then spot.shared = true end
    list[#list + 1] = spot
    return true
end

local function itemIDOf(link)
    if type(link) ~= "string" or isSecret(link) then return nil end
    return tonumber(link:match("item:(%d+)"))
end

local function onLootOpened()
    if not lib.IsEnabled() then return end
    if type(IsFishingLoot) == "function" then
        local okF, fishing = pcall(IsFishingLoot)
        if okF and not isSecret(fishing) and fishing then return end
    end

    local instanceMap
    if inInstance() and type(GetInstanceInfo) == "function" then
        local okInfo, _, _, _, _, _, _, _, mapID = pcall(GetInstanceInfo)
        mapID = okInfo and safeNum(mapID) or nil
        if mapID and mapID > 0 then instanceMap = mapID end
    end
    local count = 0
    if type(GetNumLootItems) == "function" then
        local okC, rawC = pcall(GetNumLootItems)
        count = okC and safeNum(rawC) or 0
    end
    if count <= 0 then return end
    local drops = lib.Data().drops
    local any, indexed = false, true
    local spot
    for slot = 1, count do
        local okLink, link = pcall(GetLootSlotLink, slot)
        local itemID = okLink and itemIDOf(link)
        if itemID and GetLootSourceInfo then
            local sources = { pcall(GetLootSourceInfo, slot) }
            if sources[1] then
                for i = 2, #sources, 2 do
                    local guid = sources[i]
                    local src, sourceID = guidSource(guid)
                    if src and src:sub(1, 1) == "o" then

                        spot = spot or playerSpot()
                        if spot and addGatherSpot(sourceID, { spot[1], spot[2], spot[3] }) then
                            changed("gather")
                        end
                    end
                    if src and instanceMap and src:sub(1, 1) == "n" and lib.NoteInstance then
                        lib.NoteInstance(sourceID, instanceMap)
                    end
                    if src then
                        local key = guid .. ":" .. itemID
                        local _, first = seenLoot(key)
                        if first then
                            drops[src] = drops[src] or {}
                            local n = drops[src][itemID]
                            drops[src][itemID] = (type(n) == "number" and n or 0) + 1
                            if not n and indexed then indexed = lib.IndexDrop and lib.IndexDrop(src, itemID) end
                            any = true
                        end
                    end
                end
            end
        end
    end
    if any then changed("drops", indexed) end
end

function lib.Seed(kind)
    local seed = _G.BayzUI_ShareSeed
    local t = type(seed) == "table" and seed[kind]
    return type(t) == "table" and t or nil
end

do
    local sets = {}
    function lib.SeedHas(kind, key, value)
        local seed = lib.Seed(kind)
        if not seed or key == nil then return false end
        local byKey = sets[kind]
        if not byKey or byKey.seed ~= seed then
            byKey = { seed = seed, of = {}, keys = {}, cursor = 0 }
            sets[kind] = byKey
        end
        local set = byKey.of[key]
        if not set then
            local list = seed[key]
            if type(list) ~= "table" then return false end
            if #list <= 16 then
                for _, v in ipairs(list) do if v == value then return true end end
                return false
            end
            byKey.cursor = byKey.cursor % 128 + 1
            local old = byKey.keys[byKey.cursor]
            if old then byKey.of[old] = nil end
            set = {}
            for _, v in ipairs(list) do set[v] = true end
            byKey.keys[byKey.cursor], byKey.of[key] = key, set
        end
        return set and set[value] == true or false
    end
end

function lib.GetRare(npcID)
    local r = lib.Data().rare[safeNum(npcID) or 0]
    return type(r) == "table" and r or nil
end

lib.DefineLookup("drops", {
    on = { drops = true },
    input = function() return lib.Seed("drops") end,
    build = function()
        local rev = {}
        local function add(id, src)
            local list = rev[id]
            if not list then
                list = {}
                rev[id] = list
            end
            list[#list + 1] = src
        end
        local mine = lib.Data().drops

        local srcs = {}
        for src in pairs(mine) do srcs[#srcs + 1] = src end
        for _, src in ipairs(srcs) do
            local items = mine[src]
            if type(src) == "string" and type(items) == "table" then
                for id in pairs(items) do
                    if type(id) == "number" then add(id, src) end
                end
            end
            lib.Pause()
        end
        for src, items in pairs(lib.Seed("drops") or {}) do
            if type(src) == "string" and type(items) == "table" then
                local have = type(mine[src]) == "table" and mine[src] or nil
                for _, id in ipairs(items) do
                    if type(id) == "number" and not (have and have[id]) then add(id, src) end
                end
            end
            lib.Pause()
        end
        return rev
    end,
})

function lib.GetDropSources(itemID)
    itemID = safeNum(itemID)
    if not itemID then return nil end
    local rev = lib.Lookup("drops")
    local srcs = rev and rev[itemID]
    if not srcs then return nil end
    local mine = lib.Data().drops
    local out = {}
    for i, src in ipairs(srcs) do
        local v = type(mine[src]) == "table" and mine[src][itemID] or nil
        out[i] = { src = src, own = type(v) == "number" and v or nil, shared = v == "s" or nil }
    end
    return out
end

lib.nameResolvers = lib.nameResolvers or {}

do

local LOCALE_CODES = {
    ko = "koKR", en = "enUS", de = "deDE", fr = "frFR", es = "esES", ru = "ruRU",
    cn = "zhCN", tw = "zhTW", enGB = "enUS", esMX = "esES",
}
local function localeCode(code)
    if type(code) ~= "string" or code == "" or code == "auto" or code == "Auto" then return nil end
    return LOCALE_CODES[code] or code
end

function lib.SourceName(src, locale)
    if type(src) ~= "string" then return nil end
    locale = localeCode(locale) or localeCode(activeLocale()) or "enUS"
    local seen = lib.Data().names[src]
    if seen and locale == (localeCode(GetLocale and GetLocale()) or "enUS") then return seen end
    local id = tonumber(src:sub(2))
    if not id then return seen end
    local kind = src:sub(1, 1) == "n" and "npc" or "object"
    local function ask(fn, ...)
        local ok, n = pcall(fn, kind, id, ...)
        if ok and type(n) == "string" and not isSecret(n) and n ~= "" then return n end
        return nil
    end

    local api = _G.BayzUIMapFinderAPI
    local mapName = type(api) == "table" and type(api.NameByID) == "function" and api.NameByID or nil
    local mapTakesLocale = mapName and api.NameByIDTakesLocale == true
    if mapTakesLocale then
        local n = ask(mapName, locale)
        if n then return n end
    end
    for _, resolve in ipairs(lib.nameResolvers) do
        if type(resolve) == "function" then
            local n = ask(resolve, locale)
            if n then return n end
        end
    end
    if mapName and not mapTakesLocale then
        local n = ask(mapName)
        if n then return n end
    end

    if kind == "object" and type(lib.ObjectName) == "function"
        and locale == (localeCode(GetLocale and GetLocale()) or "enUS") then
        local ok, n = pcall(lib.ObjectName, id)
        if ok and type(n) == "string" and n ~= "" and not isSecret(n) then return n end
    end
    return seen
end
end

local PREFIX = "BayzUIQData"
local sharedChannel = { name = "bayzdata26", slot = 8, padPrefix = "bayzdata", retired = {} }
local MAX_MSG = 240
local SEND_EVERY = 8
local CONFIRM_GROUP, CONFIRM_PUBLIC = 1, 2

local ONE_PLAYER = { M = true, P = true, Z = true, W = true, U = true, J = true, E = true, S = true }

local INBOX_DAYS = 21
local INBOX_MAX, INBOX_KIND = 8000, 5000

local function kindCap(k)
    return k == "L" and INBOX_MAX or INBOX_KIND
end
local RECEIVE_PER_MINUTE = 600
local RARE_SEND_AGE = 2 * 3600
local RARE_KEEP_AGE = 6 * 3600

local function num(v)
    local text = format("%.1f", v):gsub("%.0$", "")
    return text
end

local function spotText(spot)
    if type(spot) ~= "table" or type(spot[1]) ~= "number" or type(spot[2]) ~= "number" or type(spot[3]) ~= "number" then
        return nil
    end
    return spot[1] .. "," .. num(spot[2]) .. "," .. num(spot[3])
end

local function intIn(v, lo, hi)
    v = safeNum(v)
    if not v or v ~= floor(v) or v < lo or v > hi then return nil end
    return v
end

local function numIn(v, lo, hi)
    v = safeNum(v)
    if not v or v < lo or v > hi then return nil end
    return v
end

local function parseSpot(text)
    if type(text) ~= "string" then return nil end
    local c, x, y = text:match("^(%d+),(%-?[%d%.]+),(%-?[%d%.]+)$")
    c, x, y = intIn(c, 0, 100000), numIn(x, -100000, 100000), numIn(y, -100000, 100000)
    if not (c and x and y) then return nil end
    return { c, x, y }
end

local function cleanName(text)
    if type(text) ~= "string" or text == "" or #text > 90 or isSecret(text) then return nil end

    if text:find("[\1-\31\127|;]") or text:find("\0", 1, true) then return nil end
    if text ~= text:lower() then return nil end
    return text
end

local function locale()
    local loc = (GetLocale and GetLocale()) or "enUS"
    if loc == "esMX" then loc = "esES" elseif loc == "enGB" then loc = "enUS" end
    return loc
end

function lib.ScanPairs(rows, pause)
    if not pause then return pairs(rows) end
    local keys = {}
    for key in pairs(rows) do keys[#keys + 1] = key end
    local i = 0
    return function()
        while i < #keys do
            i = i + 1
            local key = keys[i]
            local value = rows[key]
            if value ~= nil then return key, value end
        end
    end
end

local function ownRecords(pause)
    local list = {}
    local d = lib.Data()
    local q = d.quest
    local scan = lib.ScanPairs
    for code, storeName in pairs({ E = "questEnders", S = "questGivers" }) do
        for questID, rec in scan(q[storeName], pause) do
            if type(questID) == "number" and type(rec) == "table" and not rec.shared and type(rec.key) == "string" then
                local kind, id = rec.key:match("^(%a)%a*:(%d+)$")
                if kind == "n" or kind == "o" then
                    local text = spotText(rec.spot)
                    list[#list + 1] = { code, questID .. "," .. kind .. "," .. id .. (text and ("," .. text) or ""), 1 }
                end
            end
            if pause then pause() end
        end
    end
    for questID, spots in scan(q.questEventSpots, pause) do
        if type(questID) == "number" and type(spots) == "table" then
            for index, spot in scan(spots, pause) do
                local text = type(index) == "number" and type(spot) == "table" and not spot.shared and spotText(spot)
                if text then list[#list + 1] = { "V", questID .. "," .. index .. "," .. text, 1 } end
                if pause then pause() end
            end
        end
        if pause then pause() end
    end
    for itemID, ids in scan(q.questDropItems, pause) do
        if type(itemID) == "number" and type(ids) == "table" then
            for id, value in scan(ids, pause) do
                if type(id) == "number" and value == true then
                    list[#list + 1] = { "I", itemID .. ",n," .. id, 1 }
                elseif type(id) == "string" and type(value) == "table" and not value.shared then
                    local objectID = tonumber(id:match("^o:(%d+)$"))
                    local text = objectID and spotText(value)
                    if text then list[#list + 1] = { "I", itemID .. ",o," .. objectID .. "," .. text, 1 } end
                end
                if pause then pause() end
            end
        end
        if pause then pause() end
    end
    for key, ids in scan(q.questDropSources, pause) do
        local name = cleanName(key)
        if name and type(ids) == "table" then
            for id, value in scan(ids, pause) do
                if type(id) == "number" and value == true then
                    list[#list + 1] = { "D", id .. "," .. name, 1 }
                elseif type(id) == "string" and type(value) == "table" and not value.shared then
                    local objectID = tonumber(id:match("^o:(%d+)$"))
                    local text = objectID and spotText(value)
                    if text then list[#list + 1] = { "O", objectID .. "," .. text .. "," .. name, 1 } end
                end
                if pause then pause() end
            end
        end
        if pause then pause() end
    end

    local t = now()
    for npcID, r in scan(d.rare, pause) do
        if type(npcID) == "number" and type(r) == "table" and not r.shared and type(r.t) == "number"
            and t - r.t < RARE_SEND_AGE and type(r.m) == "number" then
            list[#list + 1] = { "R", format("%d,%d,%s,%s,%d", npcID, r.m, tostring(r.x), tostring(r.y), max(0, t - r.t)), 2, r.t }
        end
        if pause then pause() end
    end

    for src, items in scan(d.drops, pause) do
        if type(src) == "string" and type(items) == "table" then
            for itemID, v in scan(items, pause) do
                if type(itemID) == "number" and type(v) == "number" then
                    list[#list + 1] = { "L", src .. "," .. itemID, 2 }
                end
                if pause then pause() end
            end
        end
        if pause then pause() end
    end

    for objectID, spots in scan(d.gather, pause) do
        if type(objectID) == "number" and type(spots) == "table" then
            for _, s in ipairs(spots) do
                if pause then pause() end
                local text = not s.shared and spotText(s)
                if text then list[#list + 1] = { "G", objectID .. "," .. text, 2 } end
            end
        end
        if pause then pause() end
    end

    local function ownBodies(spec)
        if not pause or not spec.budgetOwn then return pcall(spec.own) end

        local job = coroutine.create(spec.own)
        local steps = 0
        local function step()
            steps = steps + 1
            if steps >= 16 then
                steps = 0
                coroutine.yield()
            end
        end
        local ok, bodies = coroutine.resume(job, step)
        while ok and coroutine.status(job) ~= "dead" do
            pause(16)
            ok, bodies = coroutine.resume(job)
        end
        return ok, bodies
    end
    for code, spec in scan(lib.kinds, pause) do
        if pause then pause(16) end
        if type(spec.own) == "function" then
            local ok, bodies = ownBodies(spec)
            if pause then pause(16) end
            if ok and type(bodies) == "table" then
                for _, body in ipairs(bodies) do
                    if pause then pause() end
                    if type(body) == "string" and body ~= "" and not body:find("[;|]") and #body < 200 then
                        list[#list + 1] = { code, body, 2 }
                    end
                end
            end
        end
        if pause then pause(16) end
    end
    return list
end

local SAME_SPOT = 3
local MAX_EVENT_SPOTS = 20
local MAX_SENDERS = 20
local MAX_OBJECT_SPOTS = 20

local function sameSpot(a, b)
    if type(a) ~= "table" or type(b) ~= "table" or a[1] ~= b[1] then return false end
    local dx, dy = a[2] - b[2], a[3] - b[3]
    return dx * dx + dy * dy <= SAME_SPOT * SAME_SPOT
end

local function baseName(name)
    if type(name) ~= "string" or isSecret(name) then return nil end
    local base = name:match("^%s*([^%-]+)")
    if not base then return nil end
    base = base:gsub("%s+$", "")
    return base ~= "" and base or nil
end

local function rawHash(text)
    local h = 5381
    for i = 1, #text do h = (h * 33 + text:byte(i)) % 2147483647 end
    return h
end

local function senderHash(sender)
    local norm = baseName(sender) or (type(sender) == "string" and not isSecret(sender) and sender) or ""
    return rawHash(norm)
end

local senderWindow = newRecentCache(60, 4096, true)
local function newCounter() return { n = 0 } end
local function allow(hash, n)
    local row = senderWindow(hash, newCounter)
    if not row then return false end
    row.n = row.n + n
    return row.n <= RECEIVE_PER_MINUTE
end

local inboxCount = { kinds = {} }

local function inboxOf(which)
    local d = lib.Data()
    local box = which == "quest" and d.quest.questShareInbox or d.inbox
    local tag = which == "quest" and "v2:" or "v1:"
    if not inboxCount[which] then
        local n, kinds = 0, {}
        local oldest = now() - INBOX_DAYS * 86400
        local known = lib.InboxKnown
        for key, row in pairs(box) do
            if type(key) ~= "string" or key:sub(1, #tag) ~= tag or type(row) ~= "table" or (row.t or 0) < oldest then
                box[key] = nil
            elseif known and known(which, key:sub(#tag + 1), row) then
                box[key] = nil
            else
                n = n + 1
                local k = key:sub(#tag + 1):match("^([^:]+):") or "?"
                kinds[k] = (kinds[k] or 0) + 1
            end
        end
        inboxCount[which], inboxCount.kinds[which] = n, kinds
    end
    return box, tag
end

local function makeRoom(which, kind)
    local box, tag = inboxOf(which)
    local rows = {}
    local prefix = kind and (tag .. kind .. ":")
    for key, row in pairs(box) do
        if not prefix or key:sub(1, #prefix) == prefix then
            rows[#rows + 1] = { key, type(row) == "table" and tonumber(row.t) or 0 }
        end
    end
    table.sort(rows, function(a, b) return a[2] < b[2] end)
    for i = 1, min(#rows, max(1, floor(#rows / 10))) do box[rows[i][1]] = nil end

    inboxCount[which], inboxCount.kinds[which] = nil, nil
end

local function voteValue(which, key, value, hash, spot, again)
    local box, tag = inboxOf(which)
    key = tag .. key
    local row = box[key]
    local entry = row and row.v and row.v[value]
    if entry and entry.s[hash] then return again and entry or nil end
    if not row then
        local k = key:sub(#tag + 1):match("^([^:]+):") or "?"
        local cap = kindCap(k)
        if inboxCount[which] >= INBOX_MAX or (inboxCount.kinds[which][k] or 0) >= cap then
            makeRoom(which, (inboxCount.kinds[which][k] or 0) >= cap and k or nil)
            box = inboxOf(which)
            if inboxCount[which] >= INBOX_MAX or (inboxCount.kinds[which][k] or 0) >= cap then return nil end
        end
        local kinds = inboxCount.kinds[which]
        row = {}
        box[key] = row
        inboxCount[which] = inboxCount[which] + 1
        kinds[k] = (kinds[k] or 0) + 1
    end
    row.t = now()
    row.v = row.v or {}
    entry = row.v[value]
    if not entry then
        entry = { s = {}, n = 0 }
        row.v[value] = entry
    end
    if entry.n >= MAX_SENDERS then return nil end
    entry.s[hash] = true
    entry.n = entry.n + 1
    if spot and not entry.p then entry.p = spot end
    return entry
end

local function voteDone(which, key)
    local box, tag = inboxOf(which)
    key = tag .. key
    if box[key] == nil then return end
    box[key] = nil
    inboxCount[which] = max(0, inboxCount[which] - 1)
    local kinds, k = inboxCount.kinds[which], key:sub(#tag + 1):match("^([^:]+):") or "?"
    kinds[k] = max(0, (kinds[k] or 0) - 1)
end

local MAX_QUEST_ALTS = 4
local function keepQuestAlt(storeName, q, value, spot, n)
    local alt = lib.Data().quest[storeName .. "Alt"]
    if type(alt) ~= "table" then return end
    local row = type(alt[q]) == "table" and alt[q] or {}
    local cur = row[value]
    if type(cur) == "table" then
        if (tonumber(n) or 0) > (tonumber(cur.n) or 0) then cur.n = n end
        if cur.spot == nil then cur.spot = spot end
        alt[q] = row
        return
    end

    local count, low, lowN = 0, nil, nil
    for v, e in pairs(row) do
        count = count + 1
        local en = type(e) == "table" and tonumber(e.n) or 0
        if not lowN or en < lowN then low, lowN = v, en end
    end
    if count >= MAX_QUEST_ALTS then
        if not low or (tonumber(n) or 0) <= lowN then return end
        row[low] = nil
    end
    row[value] = { spot = spot, n = n }
    alt[q] = row
    changed("quest")
end

local function receiveQuestNpc(code, storeName, body, hash, needed)
    local q, k, id, rest = body:match("^(%d+),([no]),(%d+),?(.*)$")
    q, id = intIn(q, 1, 1000000), intIn(id, 1, 10000000)
    if not (q and id) then return end
    local value = (k == "n" and "npc:" or "object:") .. id
    local voteKey = code .. ":" .. q
    local entry = voteValue("quest", voteKey, value, hash, parseSpot(rest), needed == CONFIRM_GROUP)
    if not entry then return end
    local store = lib.Data().quest[storeName]
    local current = store[q]
    if type(current) == "table" and current.key == value then

        if current.shared then current.n = max(tonumber(current.n) or 0, entry.n) end
        local box, tag = inboxOf("quest")
        local row = box[tag .. voteKey]
        local only = type(row) == "table" and type(row.v) == "table"
        for v in pairs(only and row.v or {}) do
            if v ~= value then only = false break end
        end
        if only then voteDone("quest", voteKey) end
        return
    end

    if type(current) == "table" and not current.shared then
        keepQuestAlt(storeName, q, value, entry.p, entry.n)
        return
    end

    if type(current) == "table" and entry.n <= (current.n or 0) then
        keepQuestAlt(storeName, q, value, entry.p, entry.n)
        return
    end

    local alt = lib.Data().quest[storeName .. "Alt"]
    if type(alt) == "table" and type(alt[q]) == "table" then
        alt[q][value] = nil
        if next(alt[q]) == nil then alt[q] = nil end
    end
    if type(current) == "table" and type(current.key) == "string" then
        keepQuestAlt(storeName, q, current.key, current.spot, current.n)
    end
    store[q] = { key = value, spot = entry.p, shared = true, n = entry.n }
    changed("quest")
end

function lib.AdoptWaitingQuestAlts()
    local box, tag = inboxOf("quest")
    local q = lib.Data().quest
    for key, row in pairs(box) do
        local code, qid = tostring(key):sub(#tag + 1):match("^([ES]):(%d+)$")
        qid = tonumber(qid)
        if code and qid and type(row) == "table" and type(row.v) == "table" then
            local storeName = code == "E" and "questEnders" or "questGivers"
            local current = q[storeName][qid]
            local mainKey = type(current) == "table" and current.key or nil
            if type(mainKey) == "string" then
                for value, entry in pairs(row.v) do
                    if type(value) == "string" and value ~= mainKey and value:match("^%a+:%d+$")
                        and type(entry) == "table" and (tonumber(entry.n) or 0) >= CONFIRM_PUBLIC then
                        keepQuestAlt(storeName, qid, value, entry.p, entry.n)
                    end
                end
            end
        end
    end
end

local function receiveEventSpot(body)
    local q, index, rest = body:match("^(%d+),(%d+),(.+)$")
    q, index = intIn(q, 1, 1000000), intIn(index, 1, 20)
    local spot = parseSpot(rest)
    if not (q and index and spot) then return end
    local shared = lib.Data().quest.questEventShared
    shared[q] = shared[q] or {}
    local list = shared[q][index] or {}
    shared[q][index] = list
    for _, s in ipairs(list) do
        if sameSpot(s, spot) then return end
    end
    if #list >= MAX_EVENT_SPOTS then return end
    list[#list + 1] = spot
    changed("quest")
end

local function receiveDropFact(storeName, key, npcID, hash, needed, voteKey)
    local tbl = lib.Data().quest[storeName]
    if type(tbl[key]) == "table" and tbl[key][npcID] then return end
    local entry = voteValue("quest", voteKey, "1", hash, nil, needed == CONFIRM_GROUP)
    if not entry then return end
    if entry.n < needed then
        activity.pend = activity.pend + 1
        return
    end
    tbl[key] = tbl[key] or {}
    tbl[key][npcID] = "s"
    voteDone("quest", voteKey)
    changed("quest")
end

local function receiveDropSpot(storeName, key, objectID, spot)
    local tbl = lib.Data().quest[storeName]
    tbl[key] = tbl[key] or {}
    local slot = "o:" .. objectID
    local current = tbl[key][slot]
    if type(current) ~= "table" then
        spot.shared = true
        tbl[key][slot] = spot
        changed("quest")
        return
    end
    if sameSpot(current, spot) then return end
    current.more = current.more or {}
    for _, s in ipairs(current.more) do
        if sameSpot(s, spot) then return end
    end
    if #current.more >= MAX_OBJECT_SPOTS then return end
    current.more[#current.more + 1] = spot
    changed("quest")
end

local function receiveRare(body)
    local npc, map, x, y, age = body:match("^(%d+),(%d+),([%d%.]+),([%d%.]+),(%d+)$")
    npc, map = intIn(npc, 1, 10000000), intIn(map, 1, 100000)
    x, y, age = numIn(x, 0, 1), numIn(y, 0, 1), intIn(age, 0, RARE_KEEP_AGE)
    if not (npc and map and x and y and age) then return end
    local t = now() - age
    local rare = lib.Data().rare
    local current = rare[npc]
    if type(current) == "table" and (current.t or 0) >= t - 5 then return end
    rare[npc] = { m = map, x = x, y = y, t = t, shared = true }
    lib.newRares = lib.newRares or {}
    if #lib.newRares >= 100 then
        local kept = {}
        for i = #lib.newRares - 49, #lib.newRares do kept[#kept + 1] = lib.newRares[i] end
        lib.newRares = kept
    end
    lib.newRares[#lib.newRares + 1] = npc
    changed("rare")
end

function lib.TakeNewRares()
    local list = lib.newRares or {}
    lib.newRares = nil
    return list
end

local function receiveDrop(body, hash, needed)
    local src, itemID = body:match("^([no]%d+),(%d+)$")
    itemID = intIn(itemID, 1, 10000000)
    if not (src and itemID and intIn(src:sub(2), 1, 10000000)) then return end
    local drops = lib.Data().drops
    if type(drops[src]) == "table" and drops[src][itemID] then return end
    if lib.SeedHas("drops", src, itemID) then return end
    local voteKey = "L:" .. src .. ":" .. itemID
    local entry = voteValue("other", voteKey, "1", hash, nil, needed == CONFIRM_GROUP)
    if not entry then return end
    if entry.n < needed then
        activity.pend = activity.pend + 1
        return
    end
    drops[src] = drops[src] or {}
    drops[src][itemID] = "s"
    voteDone("other", voteKey)
    changed("drops", lib.IndexDrop(src, itemID))
end

local function receiveGather(body)
    local id, rest = body:match("^(%d+),(.+)$")
    id = intIn(id, 1, 10000000)
    local spot = parseSpot(rest)
    if id and spot and addGatherSpot(id, spot, true) then changed("gather") end
end

local function receive(kind, body, hash, needed, sender)
    if kind == "G" then
        receiveGather(body)
        return
    end
    local spec = lib.kinds[kind]
    if spec then
        if type(spec.receive) == "function" then

            local ok, any = pcall(spec.receive, body, hash, needed, sender)
            if ok and any == "wait" then
                activity.pend = activity.pend + 1
            elseif ok and any then
                changed(kind)
            end
        end
        return
    end
    if kind == "E" then
        receiveQuestNpc("E", "questEnders", body, hash, needed)
    elseif kind == "S" then
        receiveQuestNpc("S", "questGivers", body, hash, needed)
    elseif kind == "V" then
        receiveEventSpot(body)
    elseif kind == "I" then
        local itemID, k, id, rest = body:match("^(%d+),([no]),(%d+),?(.*)$")
        itemID, id = intIn(itemID, 1, 10000000), intIn(id, 1, 10000000)
        if not (itemID and id) then return end
        if k == "n" then
            receiveDropFact("questDropItems", itemID, id, hash, needed, "I:" .. itemID .. ":n:" .. id)
        else
            local spot = parseSpot(rest)
            if spot then receiveDropSpot("questDropItems", itemID, id, spot) end
        end
    elseif kind == "D" then
        local id, name = body:match("^(%d+),(.+)$")
        id, name = intIn(id, 1, 10000000), cleanName(name)
        if id and name then receiveDropFact("questDropSources", name, id, hash, needed, "D:" .. name .. ":" .. id) end
    elseif kind == "O" then
        local id, c, x, y, name = body:match("^(%d+),(%d+),(%-?[%d%.]+),(%-?[%d%.]+),(.+)$")
        id, name = intIn(id, 1, 10000000), cleanName(name)
        local spot = parseSpot(c and (c .. "," .. x .. "," .. y))
        if id and name and spot then receiveDropSpot("questDropSources", name, id, spot) end
    elseif kind == "R" then
        receiveRare(body)
    elseif kind == "L" then
        receiveDrop(body, hash, needed)
    end
end

local function safeAmbiguate(name)
    if type(name) ~= "string" or isSecret(name) or name == "" then return nil end
    if type(Ambiguate) == "function" then
        local ok, short = pcall(Ambiguate, name, "none")
        if ok and type(short) == "string" and not isSecret(short) and short ~= "" then return short end
    end
    return name
end

local playerName, playerFull, playerWithSurname
local function isMe(sender)
    if not playerName then
        local name, second = nil, nil
        if type(UnitName) == "function" then
            local okN, n, s = pcall(UnitName, "player")
            if okN then name, second = n, s end
        end
        playerName = baseName(name)
        if not playerName then return false end
        local realm = safeRealm(GetNormalizedRealmName)
        playerFull = playerName .. "-" .. realm
        local full = playerName
        if type(GetUnitName) == "function" then
            local okF, fn = pcall(GetUnitName, "player", true)
            local b = okF and baseName(fn) or nil
            if b then full = b end
        end
        if full:find(" ", 1, true) then
            playerWithSurname = full
        elseif type(second) == "string" and not isSecret(second) and second ~= "" then
            local r2 = safeRealm(GetRealmName)
            if second ~= realm and second ~= r2 then
                playerWithSurname = playerName .. " " .. second
            end
        end
    end
    if type(sender) ~= "string" or isSecret(sender) or sender == "" then return false end
    if playerWithSurname then return baseName(sender) == playerWithSurname end
    if sender == playerFull then return true end
    local short = safeAmbiguate(sender)
    return short == playerName
end

function lib.IsOwnHash(hash)
    hash = safeNum(hash)
    if not hash then return false end
    isMe("")
    for _, n in pairs({ playerFull, playerWithSurname, playerName }) do
        if type(n) == "string" and n ~= "" and (senderHash(n) == hash or rawHash(n) == hash) then return true end
    end
    return false
end

local GROUP_CHANNELS = { PARTY = true, RAID = true, GUILD = true, INSTANCE_CHAT = true }
local V1_KINDS = { E = true, S = true, V = true, I = true, D = true, O = true }
local V2_KINDS = { R = true, L = true, G = true }

lib.kinds = lib.kinds or {}

function lib.RegisterKind(code, spec)
    if type(code) ~= "string" or not code:match("^%u$") or V1_KINDS[code] or V2_KINDS[code] then return false end
    if type(spec) ~= "table" then return false end
    lib.kinds[code] = spec
    if lib.MarkSyncDirty then lib.MarkSyncDirty() end
    return true
end

function lib.Vote(key, value, hash, needed)
    local entry = voteValue("other", tostring(key), tostring(value), hash, nil, tonumber(needed) == CONFIRM_GROUP)
    return entry and entry.n or nil
end

function lib.VoteDone(key)
    voteDone("other", tostring(key))
end

function lib.Store(code)
    local ext = lib.Data().ext
    if type(ext[code]) ~= "table" then ext[code] = {} end
    return ext[code]
end

local VENDOR_KIND = "M"
local VENDOR_ITEMS_MAX = 150

local function vendorStore()
    return lib.Store(VENDOR_KIND)
end

local function b36(n)
    local digits, out = "0123456789abcdefghijklmnopqrstuvwxyz", ""
    n = math.floor(n)
    repeat
        local d = n % 36
        out = digits:sub(d + 1, d + 1) .. out
        n = math.floor(n / 36)
    until n == 0
    return out
end

function lib.OnMerchantShow()
    if not (lib.IsEnabled() and type(GetMerchantNumItems) == "function" and type(GetMerchantItemID) == "function") then return end
    local okGuid, guid = pcall(UnitGUID, "npc")
    local src, npcID = guidSource(okGuid and guid or nil)
    if not src or src:sub(1, 1) ~= "n" then return end
    if lib.NotePlace then pcall(lib.NotePlace, npcID) end
    local okN, rawN = pcall(GetMerchantNumItems)
    local n = okN and safeNum(rawN) or 0
    if n <= 0 then return end
    local items, seen = {}, {}
    for i = 1, math.min(n, VENDOR_ITEMS_MAX) do
        local okID, itemID = pcall(GetMerchantItemID, i)
        itemID = okID and safeNum(itemID) or nil
        if itemID and itemID > 0 then
            if not seen[itemID] then
                seen[itemID] = true
                items[#items + 1] = itemID
            end
            if type(GetMerchantItemInfo) == "function" and type(lib.ReportLiveVendorStock) == "function" then
                local okM, _, _, _, _, numAvail = pcall(GetMerchantItemInfo, i)
                numAvail = okM and safeNum(numAvail) or nil
                if numAvail and numAvail >= 1 and numAvail <= 9 and numAvail == floor(numAvail) then
                    pcall(lib.ReportLiveVendorStock, npcID, itemID, numAvail)
                end
            end
        end
    end
    if #items == 0 then return end
    table.sort(items)
    local t = vendorStore()
    local row = type(t[npcID]) == "table" and t[npcID] or {}
    t[npcID] = row
    local old = type(row.own) == "table" and table.concat(row.own, ",") or ""
    row.own = items
    row.t = now()
    if old ~= table.concat(items, ",") then changed("vendors") end
end

lib.DefineLookup("vendors", {
    on = { vendors = true },
    input = function() return lib.Seed("vendors") end,
    build = function()
        local rev, seen = {}, {}
        local function add(id, npcID)
            if type(id) ~= "number" or type(npcID) ~= "number" then return end
            local key = id * 16777216 + npcID
            if seen[key] then return end
            seen[key] = true
            local list = rev[id]
            if not list then
                list = {}
                rev[id] = list
            end
            list[#list + 1] = npcID
        end
        local store = vendorStore()

        local npcs = {}
        for npcID in pairs(store) do npcs[#npcs + 1] = npcID end
        local ownSeen, fromOthers = {}, {}
        for _, npcID in ipairs(npcs) do
            local row = store[npcID]
            if type(npcID) == "number" and type(row) == "table" then
                if type(row.own) == "table" then
                    ownSeen[npcID] = true
                    for _, id in ipairs(row.own) do add(id, npcID) end
                end
                for id, ok in pairs(type(row.got) == "table" and row.got or {}) do

                    if ok == true and not ownSeen[npcID] then
                        add(id, npcID)
                        fromOthers[id] = fromOthers[id] or {}
                        fromOthers[id][npcID] = true
                    end
                end
            end
            lib.Pause()
        end
        for npcID, items in pairs(lib.Seed("vendors") or {}) do
            if type(npcID) == "number" and type(items) == "table" and not ownSeen[npcID] then
                for _, id in ipairs(items) do add(id, npcID) end
            end
            lib.Pause()
        end
        return { rev = rev, others = fromOthers }
    end,
})

function lib.GetVendors(itemID)
    itemID = tonumber(itemID)
    if not itemID then return nil end
    local built = lib.Lookup("vendors")
    if not built then return nil end
    lib.vendorsFromOthers = built.others
    local list = built.rev[itemID]
    if not list or type(lib.IsOtherSide) ~= "function" then return list end
    local out
    for i, npcID in ipairs(list) do
        local okSide, other = pcall(lib.IsOtherSide, npcID)
        if okSide and other then
            if not out then
                out = {}
                for j = 1, i - 1 do out[j] = list[j] end
            end
        elseif out then
            out[#out + 1] = npcID
        end
    end
    if not out then return list end
    return #out > 0 and out or nil
end

lib.RegisterKind(VENDOR_KIND, {
    budgetOwn = true,
    own = function(pause)
        local out = {}
        for npcID, row in lib.ScanPairs(vendorStore(), pause) do
            if type(npcID) == "number" and type(row) == "table" and type(row.own) == "table" then
                local head = npcID .. ","
                local parts = {}
                local size = #head
                for _, id in ipairs(row.own) do
                    if pause then pause() end
                    local code = b36(id)
                    if size + #code + 1 > 180 then
                        out[#out + 1] = head .. table.concat(parts, ".")
                        parts, size = {}, #head
                    end
                    parts[#parts + 1] = code
                    size = size + #code + 1
                end
                if #parts > 0 then out[#out + 1] = head .. table.concat(parts, ".") end
            end
            if pause then pause() end
        end
        return out
    end,
    receive = function(body, hash, needed)
        local npcID, list = body:match("^(%d+),([%w%.]+)$")
        npcID = tonumber(npcID)
        if not npcID or npcID < 1 or npcID > 10000000 or not list then return false end
        local t = vendorStore()
        local row = type(t[npcID]) == "table" and t[npcID] or nil
        local own = {}
        for _, id in ipairs(row and type(row.own) == "table" and row.own or {}) do own[id] = true end
        local any = false
        local seenCount = 0
        for code in list:gmatch("[^%.]+") do
            seenCount = seenCount + 1
            if seenCount > VENDOR_ITEMS_MAX then break end
            local itemID = tonumber(code, 36)

            if itemID and itemID > 0 and itemID < 10000000 and not own[itemID]
                and not (row and type(row.got) == "table" and row.got[itemID])
                and not lib.SeedHas("vendors", npcID, itemID) then
                local key = "M:" .. npcID .. ":" .. itemID

                if lib.Vote(key, "1", hash, needed) then
                    if not row then
                        row = {}
                        t[npcID] = row
                    end
                    row.got = type(row.got) == "table" and row.got or {}
                    row.got[itemID] = true
                    lib.VoteDone(key)
                    any = true
                end
            end
        end
        if any then changed("vendors") end
        return any
    end,
})

do
    local PLACE_KIND = "P"
    local GROUP_SIDE = { Alliance = "A", Horde = "H" }
    local VALID_SIDE = { A = true, H = true, N = true }

    local function placeStore()
        return lib.Store(PLACE_KIND)
    end

    local function unitSide(unit)
        if type(UnitFactionGroup) ~= "function" then return nil end
        local ok, group = pcall(UnitFactionGroup, unit)
        if not ok or isSecret(group) then return nil end
        return GROUP_SIDE[group] or "N"
    end

    local mySide
    function lib.MySide()
        if not mySide then
            local side = unitSide("player")
            if side == "A" or side == "H" then mySide = side end
        end
        return mySide
    end

    function lib.NotePlace(npcID)
        if type(npcID) ~= "number" then return end
        local side = unitSide("npc")
        if not side then return end
        local spot
        if not inInstance() then spot = playerSpot() end
        local t = placeStore()
        local row = type(t[npcID]) == "table" and t[npcID] or {}

        local old = type(row.spot) == "table" and row.spot or nil
        local moved = spot and not (old and old[1] == spot[1] and type(old[2]) == "number" and type(old[3]) == "number"
            and (old[2] - spot[2]) ^ 2 + (old[3] - spot[3]) ^ 2 < 15 * 15)
        if row.side == side and not moved then return end
        row.side = side
        if moved then row.spot = spot end
        t[npcID] = row
        changed(PLACE_KIND)
    end

    function lib.NpcSide(npcID)
        npcID = tonumber(npcID)
        if not npcID then return nil end
        local row = placeStore()[npcID]
        local own = type(row) == "table" and row.side or nil
        local got = type(row) == "table" and row.got or nil
        if own == "A" or own == "H" then return own end
        if got == "A" or got == "H" then return got end
        local seed = lib.Seed("sides")
        local shipped = seed and seed[npcID]
        if shipped == "A" or shipped == "H" then return shipped end
        if own == "N" or got == "N" then return "N" end
        return nil
    end

    function lib.IsOtherSide(npcID)
        local mine = lib.MySide()
        npcID = tonumber(npcID)
        if not (mine and npcID) then return false end
        local row = placeStore()[npcID]
        if type(row) == "table" and row.side then return false end
        local side = lib.NpcSide(npcID)
        return (side == "A" or side == "H") and side ~= mine
    end

    lib.RegisterKind(PLACE_KIND, {
        budgetOwn = true,
        own = function(pause)
            local out = {}
            for npcID, row in lib.ScanPairs(placeStore(), pause) do
                if type(npcID) == "number" and type(row) == "table" and VALID_SIDE[row.side] then
                    local text = spotText(row.spot)
                    out[#out + 1] = npcID .. "," .. row.side .. (text and ("," .. text) or "")
                end
                if pause then pause() end
            end
            return out
        end,
        receive = function(body, hash, needed)
            local npcID, side, rest = body:match("^(%d+),([AHN]),?(.*)$")
            npcID = intIn(npcID, 1, 10000000)
            if not npcID then return false end
            local result = false
            local t = placeStore()
            local row = type(t[npcID]) == "table" and t[npcID] or nil

            local shipped = lib.Seed("sides")
            local ownSide = row and row.side or nil
            if not ownSide then
                local existing = (row and row.got) or (shipped and shipped[npcID]) or nil
                if side ~= existing then
                    local key = "P:" .. npcID
                    local n = lib.Vote(key, side, hash, needed)
                    if n then
                        local need = (existing == nil) and CONFIRM_GROUP or max(CONFIRM_PUBLIC, tonumber(needed) or CONFIRM_PUBLIC)
                        if n >= need then
                            row = row or {}
                            row.got = side
                            t[npcID] = row
                            lib.VoteDone(key)
                            result = true
                        else
                            result = "wait"
                        end
                    end
                end
            end

            local spot = rest ~= "" and parseSpot(rest) or nil
            local spots = lib.kinds.N
            if spot and type(spots) == "table" and type(spots.receive) == "function" then
                local ok, r = pcall(spots.receive, format("%d,%d,%.1f,%.1f,5", npcID, spot[1], spot[2], spot[3]), hash, needed)
                if ok and r == true then
                    result = true
                elseif ok and r == "wait" and not result then
                    result = "wait"
                end
            end
            return result
        end,
        describe = function(body)
            local npcID, side = body:match("^(%d+),([AHN])")
            if not npcID then return nil end
            return format(T("descIn"), lib.SourceName("n" .. npcID) or ("#" .. npcID), T("side" .. side))
        end,
    })
end

local INSTANCE_KIND = "Z"

function lib.NoteInstance(npcID, instanceMap)
    if type(npcID) ~= "number" or type(instanceMap) ~= "number" then return end
    local t = lib.Store(INSTANCE_KIND)
    local row = type(t[npcID]) == "table" and t[npcID] or {}
    if row.own == instanceMap then return end
    row.own = instanceMap
    t[npcID] = row
    changed("instances")
end

function lib.InstanceOf(npcID)
    local row = lib.Store(INSTANCE_KIND)[tonumber(npcID) or 0]
    if type(row) ~= "table" then return nil end
    return tonumber(row.own) or tonumber(row.got)
end

lib.RegisterKind(INSTANCE_KIND, {
    budgetOwn = true,
    own = function(pause)
        local out = {}
        for npcID, row in lib.ScanPairs(lib.Store(INSTANCE_KIND), pause) do
            if type(npcID) == "number" and type(row) == "table" and type(row.own) == "number" then
                out[#out + 1] = npcID .. "," .. row.own
            end
            if pause then pause() end
        end
        return out
    end,
    receive = function(body, hash, needed)
        local npcID, mapID = body:match("^(%d+),(%d+)$")
        npcID, mapID = tonumber(npcID), tonumber(mapID)
        if not (npcID and mapID) or npcID < 1 or npcID > 10000000 or mapID < 1 or mapID > 100000 then return false end
        local t = lib.Store(INSTANCE_KIND)
        local row = type(t[npcID]) == "table" and t[npcID] or {}
        if row.got == mapID or row.own == mapID then return false end
        local shipped = lib.Seed("instances")
        if shipped and shipped[npcID] == mapID then return false end
        local n = lib.Vote("Z:" .. npcID, tostring(mapID), hash, needed)
        if not n then return false end

        local need = (row.own == nil and row.got == nil) and CONFIRM_GROUP or (tonumber(needed) or CONFIRM_PUBLIC)
        if n < need then return "wait" end
        row.got = mapID
        t[npcID] = row
        lib.VoteDone("Z:" .. npcID)
        changed("instances")
        return true
    end,
})

do
local function setupMoreKinds()
    local REWARD_KIND, TRAINER_KIND, OBJECT_KIND = "W", "U", "J"
    local MAX_IDS = 60

    local function ids36(list)
        local parts = {}
        for _, id in ipairs(list) do parts[#parts + 1] = b36(id) end
        return concat(parts, ".")
    end

    local function parseIds(text)
        local out = {}
        for code in (text or ""):gmatch("[^%.]+") do
            local id = tonumber(code, 36)
            if id and id > 0 and id < 10000000 and #out < MAX_IDS then out[#out + 1] = id end
        end
        return out
    end

    local function sortedKeys(set)
        local list = {}
        for id in pairs(set) do list[#list + 1] = id end
        table.sort(list)
        return list
    end

    local function chunks(out, head, list)
        local parts, size = {}, #head
        for _, id in ipairs(list) do
            local code = b36(id)
            if size + #code + 1 > 180 then
                out[#out + 1] = head .. concat(parts, ".")
                parts, size = {}, #head
            end
            parts[#parts + 1] = code
            size = size + #code + 1
        end
        if #parts > 0 then out[#out + 1] = head .. concat(parts, ".") end
    end

    local function setOf(v)
        local set = {}
        if type(v) ~= "table" then return set end
        for k, x in pairs(v) do
            if x == true and type(k) == "number" then
                set[k] = true
            elseif type(x) == "number" then
                set[x] = true
            end
        end
        return set
    end

    local function voteIds(key, ids, value, hash, needed, have, store)
        local any = false
        for _, id in ipairs(ids) do
            if not have(id) then
                local voteKey = key .. ":" .. id
                if lib.Vote(voteKey, value, hash, needed) then
                    store(id)
                    lib.VoteDone(voteKey)
                    any = true
                end
            end
        end
        return any, false
    end

    local function questItems(kind, countFn)
        local list, seen = {}, {}
        if type(countFn) ~= "function" or type(GetQuestItemLink) ~= "function" then return list end
        local okN, rawN = pcall(countFn)
        local n = okN and safeNum(rawN) or 0
        if n <= 0 then return list end
        for i = 1, min(n, 10) do
            local okL, link = pcall(GetQuestItemLink, kind, i)
            local id = okL and itemIDOf(link)
            if id and not seen[id] then
                seen[id] = true
                list[#list + 1] = id
            end
        end
        return list
    end

    function lib.OnQuestRewards()
        if not lib.IsEnabled() or type(GetQuestID) ~= "function" then return end
        local okQ, rawQ = pcall(GetQuestID)
        local q = okQ and safeNum(rawQ) or nil
        if not q or q < 1 or q > 1000000 then return end
        local r, c = questItems("reward", GetNumQuestRewards), questItems("choice", GetNumQuestChoices)
        if #r == 0 and #c == 0 then return end
        local t = lib.Store(REWARD_KIND)
        local row = type(t[q]) == "table" and t[q] or {}
        local own = type(row.own) == "table" and row.own or {}

        local added = false
        for part, list in pairs({ r = r, c = c }) do
            local set = setOf(own[part])
            for _, id in ipairs(list) do
                if not set[id] then
                    set[id] = true
                    added = true
                end
            end
            own[part] = set
        end
        row.own = own
        t[q] = row
        if added then changed("rewards") end
    end

    function lib.GetQuestRewards(questID)
        local row = lib.Store(REWARD_KIND)[tonumber(questID) or 0]
        if type(row) ~= "table" then return nil end
        local out = { r = {}, c = {} }
        for part in pairs(out) do
            local set = setOf(type(row.own) == "table" and row.own[part])
            for id, p in pairs(type(row.got) == "table" and row.got or {}) do
                if p == part then set[id] = true end
            end
            out[part] = sortedKeys(set)
        end
        return out
    end

    lib.RegisterKind(REWARD_KIND, {
        budgetOwn = true,
        own = function(pause)
            local out = {}
            for q, row in lib.ScanPairs(lib.Store(REWARD_KIND), pause) do
                if type(q) == "number" and type(row) == "table" and type(row.own) == "table" then
                    local body = q .. "," .. ids36(sortedKeys(setOf(row.own.r))) .. "," .. ids36(sortedKeys(setOf(row.own.c)))
                    if #body < 200 then out[#out + 1] = body end
                end
                if pause then pause() end
            end
            return out
        end,
        receive = function(body, hash, needed)
            local q, r, c = body:match("^(%d+),([%w%.]*),([%w%.]*)$")
            q = tonumber(q)
            if not q or q < 1 or q > 1000000 then return false end
            local t = lib.Store(REWARD_KIND)
            local row0 = type(t[q]) == "table" and t[q] or {}
            local mine = { r = setOf(type(row0.own) == "table" and row0.own.r), c = setOf(type(row0.own) == "table" and row0.own.c) }

            local shipped = lib.Seed("rewards")
            shipped = shipped and type(shipped[q]) == "table" and shipped[q] or nil
            local function have(part)
                local seedSet = {}
                for _, id in ipairs(shipped and type(shipped[part]) == "table" and shipped[part] or {}) do seedSet[id] = true end
                return function(id)
                    local row = t[q]
                    return mine[part][id] or seedSet[id]
                        or (type(row) == "table" and type(row.got) == "table" and row.got[id] == part)
                end
            end
            local function store(part)
                return function(id)
                    local row = type(t[q]) == "table" and t[q] or {}
                    t[q] = row
                    row.got = type(row.got) == "table" and row.got or {}
                    row.got[id] = part
                end
            end
            local any1, wait1 = voteIds("W:" .. q, parseIds(r), "r", hash, needed, have("r"), store("r"))
            local any2, wait2 = voteIds("W:" .. q, parseIds(c), "c", hash, needed, have("c"), store("c"))
            if any1 or any2 then changed("rewards") end
            return (any1 or any2) or ((wait1 or wait2) and "wait") or false
        end,
    })

    local function trainerFn(name)
        local t = _G.C_Trainer
        if type(t) == "table" and type(t[name]) == "function" then return t[name] end
        local fn = _G[name]
        return type(fn) == "function" and fn or nil
    end

    local function plainNumber(v)
        v = safeNum(v)
        if not v or v < 1 or v >= 10000000 then return nil end
        return v
    end

    local function serviceSpell(i)
        local fn = trainerFn("GetTrainerServiceSpellID")
        if fn then
            local ok, id = pcall(fn, i)
            id = ok and plainNumber(id)
            if id then return id end
        end
        if C_TooltipInfo and C_TooltipInfo.GetTrainerService then
            local ok, data = pcall(C_TooltipInfo.GetTrainerService, i)
            local id = ok and type(data) == "table" and plainNumber(data.id)
            if id then return id end
        end
        local linkFn = trainerFn("GetTrainerServiceItemLink")
        if linkFn then
            local ok, link = pcall(linkFn, i)
            if ok and type(link) == "string" and not isSecret(link) then
                return plainNumber(link:match("spell:(%d+)") or link:match("enchant:(%d+)"))
            end
        end
        return nil
    end

    function lib.OnTrainerShow()
        if not lib.IsEnabled() then return end

        local pim = C_PlayerInteractionManager
        local trainerType = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.Trainer
        if pim and type(pim.IsInteractingWithNpcOfType) == "function" and trainerType then
            local okI, interacting = pcall(pim.IsInteractingWithNpcOfType, trainerType)
            if okI and not isSecret(interacting) and interacting == false then return end
        end
        local okGuid, guid = pcall(UnitGUID, "npc")
        local src, npcID = guidSource(okGuid and guid or nil)
        if not src or src:sub(1, 1) ~= "n" then return end
        local numFn, infoFn = trainerFn("GetNumTrainerServices"), trainerFn("GetTrainerServiceInfo")
        if not (numFn and infoFn) then return end
        local okN, rawN = pcall(numFn)
        local n = okN and safeNum(rawN) or 0
        if n <= 0 then return end
        local t = lib.Store(TRAINER_KIND)
        local row = type(t[npcID]) == "table" and t[npcID] or {}
        local set = setOf(row.own)
        local added = false
        for i = 1, min(n, 300) do
            local ok, _, b, c = pcall(infoFn, i)
            if ok and not isSecret(b) and not isSecret(c) and b ~= "header" and c ~= "header" then
                local id = serviceSpell(i)
                if id and not set[id] then
                    set[id] = true
                    added = true
                end
            end
        end
        if not added then return end
        row.own = set
        t[npcID] = row
        changed("trainers")
    end

    function lib.GetTrainerSpells(npcID)
        npcID = tonumber(npcID) or 0
        local row = lib.Store(TRAINER_KIND)[npcID]
        local seed = lib.Seed("trainers")
        local shipped = seed and seed[npcID]
        if type(row) ~= "table" and type(shipped) ~= "table" then return nil end
        local set = setOf(type(row) == "table" and row.own)
        for id, ok in pairs(type(row) == "table" and type(row.got) == "table" and row.got or {}) do
            if ok == true then set[id] = true end
        end
        for _, id in ipairs(type(shipped) == "table" and shipped or {}) do
            if type(id) == "number" then set[id] = true end
        end
        return sortedKeys(set)
    end

    function lib.TrainerIDs()
        local out, seen = {}, {}
        for _, t in ipairs({ lib.Store(TRAINER_KIND), lib.Seed("trainers") or {} }) do
            for npcID in pairs(t) do
                if type(npcID) == "number" and not seen[npcID] then
                    seen[npcID] = true
                    out[#out + 1] = npcID
                end
            end
        end
        return out
    end

    lib.RegisterKind(TRAINER_KIND, {
        budgetOwn = true,
        own = function(pause)
            local out = {}
            for npcID, row in lib.ScanPairs(lib.Store(TRAINER_KIND), pause) do
                if type(npcID) == "number" and type(row) == "table" and type(row.own) == "table" then
                    chunks(out, npcID .. ",", sortedKeys(setOf(row.own)))
                end
                if pause then pause() end
            end
            return out
        end,
        receive = function(body, hash, needed)
            local npcID, list = body:match("^(%d+),([%w%.]+)$")
            npcID = tonumber(npcID)
            if not npcID or npcID < 1 or npcID > 10000000 then return false end
            local t = lib.Store(TRAINER_KIND)
            local mine = setOf(type(t[npcID]) == "table" and t[npcID].own)
            local any, waiting = voteIds("U:" .. npcID, parseIds(list), "1", hash, needed,
                function(id)
                    local row = t[npcID]
                    return mine[id] or (type(row) == "table" and type(row.got) == "table" and row.got[id] == true)
                        or lib.SeedHas("trainers", npcID, id)
                end,
                function(id)
                    local row = type(t[npcID]) == "table" and t[npcID] or {}
                    t[npcID] = row
                    row.got = type(row.got) == "table" and row.got or {}
                    row.got[id] = true
                end)
            if any then changed("trainers") end
            return any or (waiting and "wait") or false
        end,
    })

    local function objectName(name)
        if type(name) ~= "string" or isSecret(name) or name == "" or #name > 90 then return nil end
        if name:find("[\1-\31\127|;]") then return nil end
        if UNKNOWNOBJECT and name == UNKNOWNOBJECT then return nil end
        return name
    end

    function lib.OnObjectUnit(unit)
        if not lib.IsEnabled() then return end
        local okGuid, guid = pcall(UnitGUID, unit)
        local src, objectID = guidSource(okGuid and guid or nil)
        if not src or src:sub(1, 1) ~= "o" then return end
        local okName, name = pcall(UnitName, unit)
        name = okName and objectName(name)
        if not name then return end
        local t = lib.Store(OBJECT_KIND)
        local row = type(t[objectID]) == "table" and t[objectID] or {}
        if row.own == name then return end
        row.own = name
        t[objectID] = row
        changed("objects")
    end

    function lib.ObjectName(objectID)
        local row = lib.Store(OBJECT_KIND)[tonumber(objectID) or 0]
        if type(row) ~= "table" then return nil end
        return row.own or row.got
    end

    lib.RegisterKind(OBJECT_KIND, {
        localized = true,
        budgetOwn = true,
        own = function(pause)
            local out = {}
            for id, row in lib.ScanPairs(lib.Store(OBJECT_KIND), pause) do
                if type(id) == "number" and type(row) == "table" and objectName(row.own) then
                    out[#out + 1] = id .. "," .. row.own
                end
                if pause then pause() end
            end
            return out
        end,
        receive = function(body, hash, needed)
            local id, name = body:match("^(%d+),(.+)$")
            id, name = tonumber(id), objectName(name)
            if not id or id < 1 or id > 10000000 or not name then return false end
            local t = lib.Store(OBJECT_KIND)
            local row = type(t[id]) == "table" and t[id] or {}
            if row.got == name or row.own == name then return false end
            local n = lib.Vote("J:" .. id, name, hash, needed)
            if not n then return false end

            local need = (row.own == nil and row.got == nil) and CONFIRM_GROUP or (tonumber(needed) or CONFIRM_PUBLIC)
            if n < need then return "wait" end
            row.got = name
            t[id] = row
            lib.VoteDone("J:" .. id)
            changed("objects")
            return true
        end,
    })
end
setupMoreKinds()
end

do
    local function inList(list, id)
        if type(list) ~= "table" or not id then return false end
        if list[id] == true then return true end
        for _, v in ipairs(list) do
            if v == id then return true end
        end
        return false
    end

    local function row(code, id)
        local r = lib.Store(code)[tonumber(id) or 0]
        return type(r) == "table" and r or nil
    end

    local checks = {}
    function checks.L(src, item)
        item = tonumber(item)
        local items = lib.Data().drops[src]
        return (type(items) == "table" and items[item] ~= nil) or lib.SeedHas("drops", src, item)
    end
    function checks.M(npc, item)
        local r = row("M", npc)
        item = tonumber(item)
        if r and (inList(r.own, item) or (type(r.got) == "table" and r.got[item] ~= nil)) then return true end
        return lib.SeedHas("vendors", tonumber(npc), item)
    end
    function checks.P(npc)
        local r = row("P", npc)
        return r ~= nil and (r.side ~= nil or r.got ~= nil)
    end
    function checks.Z(npc)
        local r = row("Z", npc)
        return r ~= nil and (r.own ~= nil or r.got ~= nil)
    end
    function checks.W(q, item)
        local r = row("W", q)
        item = tonumber(item)
        if not r then return false end
        local own = type(r.own) == "table" and r.own or {}
        return inList(own.r, item) or inList(own.c, item) or (type(r.got) == "table" and r.got[item] ~= nil)
    end
    function checks.U(npc, spell)
        local r = row("U", npc)
        spell = tonumber(spell)
        if r ~= nil and (inList(r.own, spell) or (type(r.got) == "table" and r.got[spell] == true)) then return true end
        return lib.SeedHas("trainers", tonumber(npc), spell)
    end
    function checks.J(id)
        local r = row("J", id)
        return r ~= nil and (r.own ~= nil or r.got ~= nil)
    end

    local QUEST_STORES = { E = "questEnders", S = "questGivers" }
    local function questKnown(key, inboxRow)
        local code, rest = key:match("^(%u):(.+)$")
        local q = lib.Data().quest
        if QUEST_STORES[code] then

            local cur = q[QUEST_STORES[code]][tonumber(rest) or 0]
            if type(cur) ~= "table" or type(inboxRow.v) ~= "table" then return false end
            for v in pairs(inboxRow.v) do
                if v ~= cur.key then return false end
            end
            return true
        elseif code == "I" then
            local item, k, id = rest:match("^(%d+):([no]):(%d+)$")
            local t = item and q.questDropItems[tonumber(item)]
            return k == "n" and type(t) == "table" and t[tonumber(id)] ~= nil
        elseif code == "D" then
            local name, id = rest:match("^(.+):(%d+)$")
            local t = name and q.questDropSources[name]
            return type(t) == "table" and t[tonumber(id)] ~= nil
        end
        return false
    end

    function lib.InboxKnown(which, key, inboxRow)
        if type(key) ~= "string" or type(inboxRow) ~= "table" then return false end
        local ok, known
        if which == "quest" then
            ok, known = pcall(questKnown, key, inboxRow)
        else
            local code, a, b = key:match("^(%u):([^:]+):?(.*)$")
            local fn = code and checks[code]
            if not fn then return false end
            ok, known = pcall(fn, a, b)
        end
        return ok and known == true
    end
end

do

    local function waitingBody(code, rest, value, spot)
        if code == "M" or code == "U" then
            local a, b = rest:match("^%u:(%d+):(%d+)$")
            return a and (a .. "," .. b36(tonumber(b))) or nil
        elseif code == "W" then
            local q, item = rest:match("^W:(%d+):(%d+)$")
            if not q or (value ~= "r" and value ~= "c") then return nil end
            local id = b36(tonumber(item))
            return value == "r" and (q .. "," .. id .. ",") or (q .. ",," .. id)
        elseif code == "Z" or code == "P" or code == "J" then
            local id = rest:match("^%u:(%d+)$")
            return id and (id .. "," .. tostring(value)) or nil
        elseif code == "E" or code == "S" then
            local q = rest:match("^%u:(%d+)$")
            local k, id = tostring(value):match("^(%a)%a*:(%d+)$")
            if not (q and (k == "n" or k == "o")) then return nil end
            local text = spotText(spot)
            return q .. "," .. k .. "," .. id .. (text and ("," .. text) or "")
        end
        return nil
    end

    function lib.AdoptWaitingFacts(pause)
        local todo = {}
        for _, which in ipairs({ "other", "quest" }) do
            local box, tag = inboxOf(which)
            for key, row in pairs(box) do
                local rest = type(key) == "string" and key:sub(#tag + 1) or ""
                local code = rest:match("^(%u):")
                if code and ONE_PLAYER[code] and type(row) == "table" and type(row.v) == "table" then

                    local best, bestN, tie = nil, 0, false
                    for value, entry in pairs(row.v) do
                        local n = type(entry) == "table" and tonumber(entry.n) or 0
                        if n > bestN then
                            best, bestN, tie = value, n, false
                        elseif n == bestN then
                            tie = true
                        end
                    end
                    local entry = best and row.v[best]
                    local hash = not tie and type(entry) == "table" and type(entry.s) == "table" and next(entry.s)
                    if hash then todo[#todo + 1] = { code, rest, best, hash, entry.p } end
                end
            end
        end
        local taken = 0
        for _, t in ipairs(todo) do
            local body = waitingBody(t[1], t[2], t[3], t[5])
            if body then
                receive(t[1], body, t[4], CONFIRM_GROUP)
                taken = taken + 1
            end
            if pause then pause() end
        end
        return taken
    end
end

function lib.GetGatherSpots(objectID)
    local list = lib.Data().gather[safeNum(objectID) or 0]
    return type(list) == "table" and list or nil
end

do
local function setupCompact()
    local LOGOUT_INBOX_DAYS = 14
    local LOGOUT_INBOX_CAP = 6000
    local LIVE_A_TTL = 24 * 3600
    local LIVE_C_TTL = 30 * 86400

    local function trimArray(list, limit)
        if type(list) ~= "table" or #list <= limit then return end
        local n = #list
        local shift = n - limit
        for i = 1, limit do list[i] = list[i + shift] end
        for i = limit + 1, n do list[i] = nil end
    end

    function lib.CompactSaved()
        local d = lib.Data()
        local t = now()
        -- 1. Compact shared drops against ShareSeed
        if type(d.drops) == "table" and lib.Seed("drops") then
            for src, items in pairs(d.drops) do
                if type(items) == "table" then
                    for itemID, v in pairs(items) do
                        if v == "s" and lib.SeedHas("drops", src, itemID) then
                            items[itemID] = nil
                        end
                    end
                    if next(items) == nil then d.drops[src] = nil end
                end
            end
        end
        -- 2. Compact shared gather spots against ShareSeed
        local gatherSeed = lib.Seed("gather")
        if type(d.gather) == "table" and gatherSeed then
            for objectID, spots in pairs(d.gather) do
                local seedList = gatherSeed[objectID]
                if type(spots) == "table" and type(seedList) == "table" then
                    local kept = {}
                    for i = 1, #spots do
                        local sp = spots[i]
                        if type(sp) == "table" and not (sp.shared and nearSpot(seedList, sp)) then
                            kept[#kept + 1] = sp
                        end
                    end
                    d.gather[objectID] = #kept > 0 and kept or nil
                end
            end
        end
        -- 3. Compact ext.{M,P,Z,W,U} shared entries against ShareSeed
        local ext = type(d.ext) == "table" and d.ext or nil
        if ext then
            if type(ext.M) == "table" and lib.Seed("vendors") then
                for npcID, row in pairs(ext.M) do
                    if type(row) == "table" and type(row.got) == "table" then
                        for itemID in pairs(row.got) do
                            if lib.SeedHas("vendors", npcID, itemID) then row.got[itemID] = nil end
                        end
                        if next(row.got) == nil then row.got = nil end
                        if not row.own and not row.got then ext.M[npcID] = nil end
                    end
                end
            end
            local sideSeed = lib.Seed("sides")
            if type(ext.P) == "table" and sideSeed then
                for npcID, row in pairs(ext.P) do
                    if type(row) == "table" and not row.side and row.got and sideSeed[npcID] == row.got then
                        row.got = nil
                        if not row.spot then ext.P[npcID] = nil end
                    end
                end
            end
            local instSeed = lib.Seed("instances")
            if type(ext.Z) == "table" and instSeed then
                for npcID, row in pairs(ext.Z) do
                    if type(row) == "table" and not row.own and row.got and instSeed[npcID] == row.got then
                        row.got = nil
                        ext.Z[npcID] = nil
                    end
                end
            end
            local rewSeed = lib.Seed("rewards")
            if type(ext.W) == "table" and rewSeed then
                for q, row in pairs(ext.W) do
                    local sr = rewSeed[q]
                    if type(row) == "table" and type(row.got) == "table" and type(sr) == "table" then
                        local rSet, cSet = {}, {}
                        for _, id in ipairs(type(sr.r) == "table" and sr.r or {}) do rSet[id] = true end
                        for _, id in ipairs(type(sr.c) == "table" and sr.c or {}) do cSet[id] = true end
                        for id, part in pairs(row.got) do
                            if (part == "r" and rSet[id]) or (part == "c" and cSet[id]) then
                                row.got[id] = nil
                            end
                        end
                        if next(row.got) == nil then row.got = nil end
                        if not row.own and not row.got then ext.W[q] = nil end
                    end
                end
            end
            if type(ext.U) == "table" and lib.Seed("trainers") then
                for npcID, row in pairs(ext.U) do
                    if type(row) == "table" and type(row.got) == "table" then
                        for spellID in pairs(row.got) do
                            if lib.SeedHas("trainers", npcID, spellID) then row.got[spellID] = nil end
                        end
                        if next(row.got) == nil then row.got = nil end
                        if not row.own and not row.got then ext.U[npcID] = nil end
                    end
                end
            end
        end
        -- 4. Prune expired rares (> RARE_KEEP_AGE)
        if type(d.rare) == "table" then
            for npcID, r in pairs(d.rare) do
                if type(r) ~= "table" or t - (tonumber(r.t) or 0) > RARE_KEEP_AGE then
                    d.rare[npcID] = nil
                end
            end
        end
        -- 5. Prune inbox + questShareInbox older than 14 days and cap at 6,000 combined
        local oldest = t - LOGOUT_INBOX_DAYS * 86400
        local allInbox = {}
        local function sweepBox(box)
            if type(box) ~= "table" then return end
            for k, row in pairs(box) do
                local rt = type(row) == "table" and tonumber(row.t) or 0
                if type(row) ~= "table" or rt < oldest then
                    box[k] = nil
                else
                    allInbox[#allInbox + 1] = { box, k, rt }
                end
            end
        end
        sweepBox(d.inbox)
        if type(d.quest) == "table" then sweepBox(d.quest.questShareInbox) end
        if #allInbox > LOGOUT_INBOX_CAP then
            table.sort(allInbox, function(a, b) return a[3] < b[3] end)
            for i = 1, #allInbox - LOGOUT_INBOX_CAP do
                allInbox[i][1][allInbox[i][2]] = nil
            end
        end
        inboxCount.other, inboxCount.quest = nil, nil
        inboxCount.kinds.other, inboxCount.kinds.quest = nil, nil
        -- 6. Prune liveCache (A 24h, C 30d)
        if type(d.liveCache) == "table" then
            if type(d.liveCache.A) == "table" then
                for scope, items in pairs(d.liveCache.A) do
                    if type(items) == "table" then
                        for itemID, rec in pairs(items) do
                            if type(rec) ~= "table" or t - (tonumber(rec.t) or 0) > LIVE_A_TTL then
                                items[itemID] = nil
                            elseif type(rec.s) == "table" then
                                for h, q in pairs(rec.s) do
                                    if type(q) ~= "table" or t - (tonumber(q.t) or 0) > LIVE_A_TTL then
                                        rec.s[h] = nil
                                    end
                                end
                                if next(rec.s) == nil then items[itemID] = nil end
                            end
                        end
                        if next(items) == nil then d.liveCache.A[scope] = nil end
                    else
                        d.liveCache.A[scope] = nil
                    end
                end
                if next(d.liveCache.A) == nil then d.liveCache.A = nil end
            end
            if type(d.liveCache.C) == "table" then
                for spellID, rec in pairs(d.liveCache.C) do
                    if type(rec) ~= "table" or t - (tonumber(rec.t) or 0) > LIVE_C_TTL then
                        d.liveCache.C[spellID] = nil
                    end
                end
                if next(d.liveCache.C) == nil then d.liveCache.C = nil end
            end
            if next(d.liveCache) == nil then d.liveCache = nil end
        end
        -- 7. Trim dev log arrays if persisted in DevMode
        if type(d.log) == "table" then
            trimArray(d.log.recv, 300)
            trimArray(d.log.news, 300)
            trimArray(d.log.sent, 200)
        end
    end
end
setupCompact()
end

local ROSTER_EVERY = 60
local MAX_ROSTER = 500

local roster = { list = {}, byKey = {}, inChannel = {}, left = {}, asked = 0 }
local RACE_FACTION = {
    Human = "Alliance", Dwarf = "Alliance", NightElf = "Alliance", Gnome = "Alliance", Draenei = "Alliance",
    Worgen = "Alliance", VoidElf = "Alliance", LightforgedDraenei = "Alliance", DarkIronDwarf = "Alliance",
    KulTiran = "Alliance", Mechagnome = "Alliance",
    Orc = "Horde", Scourge = "Horde", Tauren = "Horde", Troll = "Horde", BloodElf = "Horde", Goblin = "Horde",
    Nightborne = "Horde", HighmountainTauren = "Horde", MagharOrc = "Horde", ZandalariTroll = "Horde",
    Vulpera = "Horde",
}

local function serverOf(guid)
    if type(guid) ~= "string" or isSecret(guid) then return nil end
    return guid:match("^Player%-(%d+)%-")
end

local UNREACHABLE_FOR = { 600, 3600, math.huge }
local unreachable = {}
local unreachableCount = {}

local myKey, myServer, myFaction, myGUID
local function learnMe()
    if myKey then return end
    isMe("")
    myKey = playerWithSurname or playerName
    local okG, guid = pcall(UnitGUID, "player")
    if okG and type(guid) == "string" and not isSecret(guid) then
        myGUID, myServer = guid, serverOf(guid)
    end
    if UnitFactionGroup then
        local okF, faction = pcall(UnitFactionGroup, "player")
        if okF and type(faction) == "string" and not isSecret(faction) then myFaction = faction end
    end
end

local function member(name, guid)
    if type(name) ~= "string" or isSecret(name) or name == "" then return nil end
    learnMe()
    local key = baseName(name)
    if not key then return nil end
    if key == myKey or (myGUID and type(guid) == "string" and not isSecret(guid) and guid == myGUID) then
        return nil, "me", key
    end

    if (unreachable[key] or 0) > clock() then return nil, "away", key end
    local faction
    if type(guid) == "string" and not isSecret(guid) then
        local server = serverOf(guid)
        if server and myServer and server ~= myServer then return nil, "server", key end
        if GetPlayerInfoByGUID then
            local ok, _, _, _, race = pcall(GetPlayerInfoByGUID, guid)
            faction = ok and type(race) == "string" and not isSecret(race) and RACE_FACTION[race] or nil
            if faction and myFaction and faction ~= myFaction then return nil, "faction", key end
        end
    end

    return { name = name, key = key, unknown = faction == nil or nil }
end

local function removeMember(key)
    if not key or not roster.byKey[key] then return end
    roster.byKey[key] = nil
    local list = {}
    for _, m in ipairs(roster.list) do
        if m.key ~= key then list[#list + 1] = m end
    end
    roster.list = list
end

local function joinedNumber(name)
    local channelName = name or sharedChannel.name

    if type(GetChannelList) == "function" then
        local channels = { pcall(GetChannelList) }
        if channels[1] then
            local wanted = channelName:lower()
            for i = 2, #channels, 3 do
                local id, name, disabled = channels[i], channels[i + 1], channels[i + 2]
                if type(name) == "string" and not isSecret(name) and name:lower() == wanted
                    and type(id) == "number" and not isSecret(id) and id > 0
                    and not isSecret(disabled) and not disabled then
                    return id
                end
            end
            return nil
        end
    end
    if not GetChannelName then return nil end
    local ok, id = pcall(GetChannelName, channelName)
    return ok and type(id) == "number" and not isSecret(id) and id > 0 and id or nil
end

local function channelNumber(name)
    local id = joinedNumber(name)
    if name or (id and id >= sharedChannel.slot) then return id end
end

local function displayRow()
    if not (GetNumDisplayChannels and GetChannelDisplayInfo) then return nil, nil, "no api" end
    local number = channelNumber()
    if not number then return nil, nil, "not joined" end
    local okN, n = pcall(GetNumDisplayChannels)
    if not okN or type(n) ~= "number" or isSecret(n) then return nil, nil, "no list" end
    local wanted = sharedChannel.name:lower()
    for i = 1, min(n, 100) do
        local ok, name, header, _, num, count = pcall(GetChannelDisplayInfo, i)
        if ok and not isSecret(header) and not header then
            local hit = type(num) == "number" and not isSecret(num) and num == number
            if not hit and type(name) == "string" and not isSecret(name) then
                hit = name:lower():find(wanted, 1, true) ~= nil
            end
            if hit then
                return i, (type(count) == "number" and not isSecret(count)) and count or nil
            end
        end
    end
    return nil, nil, "not listed"
end

local function rosterInfoFn()
    if C_ChatInfo and type(C_ChatInfo.GetChannelRosterInfo) == "function" then return C_ChatInfo.GetChannelRosterInfo end
    if type(_G.GetChannelRosterInfo) == "function" then return _G.GetChannelRosterInfo end
    return nil
end

local function readRoster()
    local display, count, why = displayRow()
    roster.display, roster.channelCount = display, count
    if not display then roster.why = why return false end
    local info = rosterInfoFn()
    if not info then roster.why = "no api" return false end
    local n = count
    if type(GetNumChannelMembers) == "function" then
        local ok, c = pcall(GetNumChannelMembers, display)
        if ok and type(c) == "number" and not isSecret(c) then n = c end
    end

    local list, byKey, raw, inChannel, left = {}, {}, 0, {}, {}
    learnMe()
    for i = 1, min(n or MAX_ROSTER, MAX_ROSTER) do
        local ok, name, _, _, guid = pcall(info, display, i)
        local secret = isSecret(name)
        if ok and not secret and type(name) == "string" and name ~= "" then
            raw = raw + 1

            local back = baseName(name)
            if back and roster.at and not roster.inChannel[back] then
                unreachable[back], unreachableCount[back] = nil, nil
            end
            local m, why, key = member(name, guid)
            if m then
                inChannel[m.key] = true
                if not byKey[m.key] then
                    byKey[m.key] = m
                    list[#list + 1] = m
                end
            elseif key and why ~= "me" then
                inChannel[key] = true
                left[key] = why
            end
        elseif ok and not secret and n and (name == nil or name == "") then

            local key
            if type(guid) == "string" and not isSecret(guid) and GetPlayerInfoByGUID then
                local okInfo, _, _, _, _, _, guidName = pcall(GetPlayerInfoByGUID, guid)
                if okInfo then key = baseName(guidName) end
            end
            if key and key ~= myKey then
                raw = raw + 1
                inChannel[key] = true
                if not byKey[key] then left[key] = left[key] or "noname" end
            end
        elseif not n then
            break
        end
    end
    if raw == 0 then roster.why = "empty" return false end

    if count and raw > count + 5 then roster.why = "other list" return false end
    for key in pairs(byKey) do left[key] = nil end
    roster.list, roster.byKey, roster.raw, roster.at, roster.why = list, byKey, raw, clock(), nil
    roster.inChannel, roster.left = inChannel, left
    return true
end

local restoreTo
local function restoreSelection()
    if InCombatLockdown and InCombatLockdown() then return end
    local target = restoreTo
    restoreTo = nil
    if not target or type(SetSelectedDisplayChannel) ~= "function" then return end
    local frame = _G.ChannelFrame
    if frame and frame.IsShown and frame:IsShown() then return end
    local display = displayRow()
    if display and target ~= display then pcall(SetSelectedDisplayChannel, target) end
end
lib.RestoreChannelSelection = restoreSelection

local function requestRoster()
    if lib.ShareBusy and lib.ShareBusy() then return end
    local frame = _G.ChannelFrame
    if frame and frame.IsShown and frame:IsShown() then return end
    roster.asked = clock()
    local display = displayRow()
    local asked = false
    if display and type(SetSelectedDisplayChannel) == "function" then
        local before
        if type(GetSelectedDisplayChannel) == "function" then
            local okS, sel = pcall(GetSelectedDisplayChannel)
            if okS and type(sel) == "number" and not isSecret(sel) and sel > 0 and sel ~= display then before = sel end
        end
        local okN, total = pcall(GetNumDisplayChannels)
        if okN and type(total) == "number" and not isSecret(total) then
            for i = 1, min(total, 100) do
                local ok, _, header = pcall(GetChannelDisplayInfo, i)
                if i ~= display and ok and not isSecret(header) and not header then
                    asked = pcall(SetSelectedDisplayChannel, i)

                    restoreTo = before or i
                    break
                end
            end
        end
        pcall(SetSelectedDisplayChannel, display)
    end
    if not asked then
        readRoster()
    elseif C_Timer and C_Timer.After then

        local askedAt = roster.asked
        C_Timer.After(5, function()
            if not roster.at or roster.at < askedAt then
                pcall(readRoster)
            end
            pcall(restoreSelection)
        end)
    end
end
lib.RequestRoster = requestRoster

function lib.RosterSnapshot()
    return { list = roster.list, byKey = roster.byKey, left = roster.left, inChannel = roster.inChannel,
        unreachable = unreachable, raw = roster.raw, channelCount = roster.channelCount,
        display = roster.display, at = roster.at, why = roster.why }
end

function lib.RosterKeys()
    local out = {}
    for _, m in ipairs(roster.list or {}) do out[#out + 1] = m.key end
    return out
end

local function onChannelMember(joined, name, channelName, guid)
    if type(channelName) ~= "string" or isSecret(channelName) or channelName:lower() ~= sharedChannel.name:lower() then return end

    if joined then
        local key = baseName(name)
        if key then unreachableCount[key] = nil; unreachable[key] = nil end
    end
    local m, why, key = member(name, guid)
    key = m and m.key or key
    if not key or why == "me" then return end
    if not joined then
        roster.inChannel[key], roster.left[key] = nil, nil
        if m then removeMember(key) end
        return
    end
    roster.inChannel[key] = true
    if m and not roster.byKey[key] then
        roster.byKey[key] = m
        roster.list[#roster.list + 1] = m
        roster.left[key] = nil
    elseif not m and not roster.byKey[key] then
        roster.left[key] = why
    end
end

do
local function setupActivity()
    local RECV_MAX, SENT_MAX, NEWS_MAX, PEOPLE_MAX = 300, 200, 300, 300
    local BODY_KEEP = 60
    activity.BODY_KEEP = BODY_KEEP

    local function data()
        local d = lib.Data()
        local log = d.log
        if type(log) ~= "table" then
            log = type(lib.savedLog) == "table" and lib.savedLog or {}
            lib.savedLog = nil
            d.log = log
        end
        for _, key in ipairs({ "recv", "news", "sent", "people", "kinds" }) do
            if type(log[key]) ~= "table" then log[key] = {} end
        end
        log.since = tonumber(log.since) or now()
        return log
    end
    activity.data = data

    function activity.clear()
        lib.Data().log = nil
        lib.savedLog = nil
    end

    local function shown(name)
        if type(name) ~= "string" or isSecret(name) or name == "" then return "?" end
        if Ambiguate then
            local ok, short = pcall(Ambiguate, name, "none")
            if ok and type(short) == "string" and not isSecret(short) and short ~= "" then return short end
        end
        return name
    end

    local function plainRecords(payload)
        if type(payload) ~= "string" then return nil end
        return (payload:gsub("[\1-\31\127|]", ""))
    end

    local function kindRow(log, kind)
        local k = log.kinds[kind]
        if type(k) ~= "table" then
            k = { r = 0, u = 0, s = 0 }
            log.kinds[kind] = k
        end
        return k
    end

    local function person(log, name)
        local key = baseName(name)
        if not key then return nil end
        local p = log.people[key]
        if type(p) ~= "table" then
            local formerKey = key:match("^(%S+)%s")
            local former = formerKey and log.people[formerKey]
            if type(former) == "table" and baseName(former.name) == key then
                log.people[formerKey], log.people[key] = nil, former
                p = former
            end
        end
        if type(p) ~= "table" then
            p = { name = shown(name), first = now() }
            log.people[key] = p

            local n, oldKey, oldAt = 0, nil, math.huge
            for k, v in pairs(log.people) do
                n = n + 1
                local at = type(v) == "table" and max(tonumber(v.last) or 0, tonumber(v.whisperedAt) or 0) or 0
                if k ~= key and at < oldAt then oldKey, oldAt = k, at end
            end
            if n > PEOPLE_MAX and oldKey then log.people[oldKey] = nil end
        end

        local s = shown(name)
        if s:find(" ", 1, true) and not tostring(p.name or ""):find(" ", 1, true) then p.name = s end
        return p
    end

    local function push(list, entry, limit, keep)
        local n = #list + 1
        list[n] = entry
        local dropBody = n - (keep or BODY_KEEP)
        if dropBody >= 1 and list[dropBody] then list[dropBody].p = nil end
        local slack = max(32, floor(limit / 4))
        if n >= limit + slack then
            local shift = n - limit
            for i = 1, limit do list[i] = list[i + shift] end
            for i = limit + 1, n do list[i] = nil end
        end
    end

    lib.ActivityData = data
    lib.ClearActivity = activity.clear

    function activity.received(sender, way, kind, c, payload, newBodies)
        local log = data()
        local t = now()
        local n, taken = tonumber(c.n) or 0, tonumber(c.taken) or 0
        local new, wait, lang = tonumber(c.new) or 0, tonumber(c.wait) or 0, tonumber(c.lang) or 0
        local who = shown(sender)
        local known = max(0, taken - new - wait - lang)
        push(log.recv, { t = t, who = who, way = way, k = kind, n = n, new = new,
            wait = wait > 0 and wait or nil, known = known,
            lang = lang > 0 and lang or nil, cut = taken < n or nil, p = plainRecords(payload) }, RECV_MAX)
        if new > 0 and type(newBodies) == "table" then
            push(log.news, { t = t, who = who, way = way, k = kind, n = new,
                p = plainRecords(concat(newBodies, ";")) }, NEWS_MAX, NEWS_MAX)
        end
        local p = person(log, sender)
        if p then
            p.msgs = (p.msgs or 0) + 1
            p.recs = (p.recs or 0) + n
            p.new = (p.new or 0) + new
            p.wait = (p.wait or 0) + wait
            p.known = (p.known or 0) + known
            p.last = t
            p.ways = type(p.ways) == "table" and p.ways or {}
            p.ways[way] = (p.ways[way] or 0) + 1
            p.kinds = type(p.kinds) == "table" and p.kinds or {}
            p.kinds[kind] = (p.kinds[kind] or 0) + n
        end
        local k = kindRow(log, kind)
        k.r = (tonumber(k.r) or 0) + n
        k.u = (tonumber(k.u) or 0) + new
        k.w = (tonumber(k.w) or 0) + wait
        log.at = t
        lib.stats.used = (lib.stats.used or 0) + new
        lib.stats.waiting = (lib.stats.waiting or 0) + wait
    end

    function activity.sent(way, target, msg, ok, why, fresh)
        local log = data()
        local t = now()
        local kind, payload = tostring(msg):match("^%d(%u)|(.+)$")
        local n = 0
        for _ in (payload or ""):gmatch("[^;]+") do n = n + 1 end
        fresh = tonumber(fresh) or 0
        push(log.sent, { t = t, way = way, to = target and shown(target) or nil, k = kind, n = n,
            fresh = fresh > 0 and fresh or nil,
            fail = (not ok) and tostring(why or "?") or nil, p = plainRecords(payload) }, SENT_MAX)
        if ok then
            if kind then
                local k = kindRow(log, kind)
                k.s = (tonumber(k.s) or 0) + n
            end
            local ways = lib.stats.sentWays or {}
            lib.stats.sentWays = ways
            ways[way] = (ways[way] or 0) + 1
            if target then
                local p = person(log, target)
                if p then
                    p.whispered = (p.whispered or 0) + 1
                    p.whisperedAt = t
                end
            end
        end
        log.at = t
    end

    function activity.notFound(name)
        local p = person(data(), name)
        if p then p.notFound = (p.notFound or 0) + 1 end
    end

    function activity.version(sender, ver, addons, weak)
        local p = person(data(), sender)
        if not p then return end
        ver = tostring(ver or "")
        if ver == "" then return end
        if weak and p.ver and p.ver ~= ver and not (ver == "13+" and p.ver == "12") then return end
        p.ver = ver
        if type(addons) == "string" and addons ~= "" then p.addons = addons end
        p.verAt = now()
    end
end
setupActivity()
end

function lib.ShareCombat()
    return InCombatLockdown and InCombatLockdown() or false
end

function lib.ShareGroup()
    if IsInGroup and LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then return "INSTANCE_CHAT" end
    if IsInRaid and IsInRaid() then return "RAID" end
    if IsInGroup and IsInGroup(LE_PARTY_CATEGORY_HOME) then return "PARTY" end
end

function lib.ShareBusy()
    return lib.ShareCombat() or lib.ShareGroup() ~= nil
end

do
    local first, last, pending, scheduled = 1, 0, {}, false
    local function drain()
        scheduled = false
        if lib.ShareBusy() then return end
        for i = 1, 4 do
            if first > last or lib.ShareBusy() then break end
            local m = pending[first]
            pending[first], first = nil, first + 1
            if lib.IsEnabled() and (m.way ~= "CHANNEL" or lib.UsesChannel()) then pcall(m.fn, m.p, m.body, m.way, m.sender) end
        end
        if first > last then first, last = 1, 0
        else lib.ResumeShareInbox() end
    end

    function lib.ResumeShareInbox()
        if scheduled or first > last or lib.ShareBusy() then return end
        if C_Timer and C_Timer.After then
            scheduled = true
            C_Timer.After(0.10, drain)
        end
    end

    function lib.AfterShareCombat(fn, prefix, text, way, sender)
        if not lib.ShareBusy() and first > last then return false end
        if last - first + 1 >= 256 or #text > 255 or #sender > 128 then
            lib.stats.deferredSkipped = (lib.stats.deferredSkipped or 0) + 1
            return true
        end
        last = last + 1
        pending[last] = { fn = fn, p = prefix, body = text, way = way, sender = sender }
        if not lib.ShareBusy() then lib.ResumeShareInbox() end
        return true
    end

    function lib.ClearShareInbox()
        first, last, pending = 1, 0, {}
    end
end

do
    local BUCKET_BURST = 8
    local BUCKET_RATE = 0.9
    local THROTTLE_CODE = (Enum and Enum.SendAddonMessageResult and Enum.SendAddonMessageResult.AddonMessageThrottle) or 3
    local bucket = { tokens = BUCKET_BURST, at = nil, backoffUntil = 0, streak = 0 }

    function lib.OutboundTokens()
        local t = clock()
        if not bucket.at or t < bucket.at then
            bucket.tokens = BUCKET_BURST
            bucket.at = t
        else
            bucket.tokens = min(BUCKET_BURST, bucket.tokens + (t - bucket.at) * BUCKET_RATE)
            bucket.at = t
        end
        return bucket.tokens, max(0, bucket.backoffUntil - t)
    end

    function lib.TokenBucketStatus()
        local tokens, backoff = lib.OutboundTokens()
        return {
            tokens = tokens,
            capacity = BUCKET_BURST,
            rate = BUCKET_RATE,
            backoff = backoff,
            dropped = (lib.stats and lib.stats.bucketDeferred) or 0,
            throttled = (lib.stats and lib.stats.throttleBackoffs) or 0,
        }
    end

    function lib.SendAddonThrottled(prefix, text, channel, target)
        if not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return false, "no api" end
        if isSecret(prefix) or isSecret(text) or isSecret(channel) or isSecret(target) then return false, "secret" end
        local t = clock()
        if t < bucket.backoffUntil then
            lib.stats.bucketDeferred = (lib.stats.bucketDeferred or 0) + 1
            return false, "throttled"
        end
        local tokens = lib.OutboundTokens()
        if tokens < 1 then
            lib.stats.bucketDeferred = (lib.stats.bucketDeferred or 0) + 1
            return false, "throttled"
        end
        bucket.tokens = bucket.tokens - 1
        local ok, result = pcall(C_ChatInfo.SendAddonMessage, prefix, text, channel, target)
        if ok and (result == nil or result == true or result == 0) then
            bucket.streak = 0
            return true, result
        end
        if ok and result == THROTTLE_CODE then
            bucket.tokens = 0
            bucket.streak = min(6, (bucket.streak or 0) + 1)
            bucket.backoffUntil = t + min(30, 2 ^ bucket.streak)
            lib.stats.throttleBackoffs = (lib.stats.throttleBackoffs or 0) + 1
        end
        return false, ok and tostring(result) or ("error " .. tostring(result))
    end
end

local PING, PONG = "PING", "PONG"
local pongAt = {}

local function whisperRaw(text, target)
    if lib.ShareBusy() then return false, "busy" end
    return lib.SendAddonThrottled(PREFIX, text, "WHISPER", target)
end

function lib.OnPing(text, sender)
    learnMe()

    if text == PONG then
        if lib.DevMode() then say(format(T("pong"), sender)) end
    elseif isMe(sender) or baseName(sender) == myKey then
        if lib.DevMode() then say(T("pingSelf")) end
    elseif clock() - (pongAt[sender] or -100) >= 10 then
        pongAt[sender] = clock()
        whisperRaw(PONG, sender)
    end
end

function lib.Ping(target)
    if type(target) ~= "string" or target == "" then

        local ok, name, second = pcall(UnitName, "player")
        target = ok and type(name) == "string" and not isSecret(name) and name or nil
        if target and type(second) == "string" and not isSecret(second) and second ~= "" then
            local realm = safeRealm(GetRealmName)
            local normalized = safeRealm(GetNormalizedRealmName)
            if second ~= realm and second ~= normalized then target = target .. " " .. second end
        end
    end
    if not target then return end
    local ok, why = whisperRaw(PING, target)
    if ok then
        say(format(T("pingSent"), target))
    else
        say(format(T("pingFail"), target, tostring(why)))
    end
end

function lib.OnAddonMessage(prefix, text, channel, sender, target, zoneID, localID, channelName)
    if isSecret(prefix) or isSecret(text) or isSecret(channel) or isSecret(sender) then return end
    if prefix ~= PREFIX or type(text) ~= "string" or type(sender) ~= "string" or not lib.IsEnabled() then return end
    if channel == "WHISPER" and (text == PING or text == PONG) then
        if not lib.ShareBusy() then lib.OnPing(text, sender) end
        return
    end

    local isEphem = text:sub(1, 3) == "4E|"
    if channel == "PARTY" or channel == "RAID" or channel == "INSTANCE_CHAT" then
        if lib.ShareCombat() or not lib.ShareGroup() then return end
        if not (text:find("^[34]H|") or isEphem) then return end
    elseif channel == "CHANNEL" then
        if not lib.UsesChannel() or isSecret(localID) or isSecret(channelName) then return end
        if localID and localID ~= 0 and localID < sharedChannel.slot then return end
        if type(channelName) == "string" and channelName ~= "" and channelName:lower() ~= sharedChannel.name then return end
    elseif channel ~= "GUILD" and channel ~= "WHISPER" then
        return
    end
    if isEphem then
        if lib.ShareCombat() then
            if lib.AfterShareCombat(lib.DeliverShare, prefix, text, channel, sender) then return end
        end
        lib.DeliverShare(prefix, text, channel, sender)
        return
    end
    if not text:find("^[34][HRY]|") or not lib.SyncMessage then return end
    if channel ~= "PARTY" and channel ~= "RAID" and channel ~= "INSTANCE_CHAT" then
        if lib.AfterShareCombat(lib.DeliverShare, prefix, text, channel, sender) then return end
    end
    lib.DeliverShare(prefix, text, channel, sender)
end

function lib.DeliverShare(_, text, channel, sender)
    if channel == "CHANNEL" and (not lib.UsesChannel() or not channelNumber()) then return end
    if isMe(sender) then return end
    if text:sub(1, 3) == "4E|" then
        if lib.OnEphemeralMessage then lib.OnEphemeralMessage(text, channel, sender) end
        return
    end
    lib.SyncMessage(text, channel, sender)
end

local channelReady = false
local function targets()
    local list = {}
    if IsInGuild and IsInGuild() then list[#list + 1] = { "GUILD" } end
    return list
end

local function collect(pause)
    local loc = locale()
    local out = {}
    for _, rec in ipairs(ownRecords(pause)) do
        if pause then pause() end
        local kind, body, version = rec[1], rec[2], rec[3]
        if kind == "D" or kind == "O" or (lib.kinds[kind] and lib.kinds[kind].localized) then body = loc .. "," .. body end
        local key = kind .. ";" .. (kind == "R" and (body:match("^(%d+),") .. ":" .. tostring(rec[4])) or body)
        out[#out + 1] = { kind = kind, version = version, key = key, body = body }
    end
    return out
end

local whisperedCount = 0
local recentWhisper = {}

local function sendOne(msg, way, target, fresh, quiet)
    if lib.ShareBusy() then return false, "busy" end
    if way == "WHISPER" and not lib.SharePeerAllowed(target) then return false, "unknown peer" end
    if way == "CHANNEL" and (not lib.UsesChannel() or not target or target < sharedChannel.slot or channelNumber() ~= target) then
        return false, "wrong channel"
    end
    local sent, result = lib.SendAddonThrottled(PREFIX, msg, way, target)
    lib.stats.results = lib.stats.results or {}
    lib.stats.results[way] = sent and tostring(result == nil and 0 or result) or tostring(result or "error")

    local why = not sent and tostring(result or "error") or nil
    if not quiet and activity.sent then pcall(activity.sent, way, way == "WHISPER" and target or nil, msg, sent, why, fresh) end
    if sent then return true end
    return false, why
end

local sync = {}
local sendTick
do
local function setupSync()
    local V, PREVIOUS = "4", "3"
    local MIN_NUMBERED, WIRE_FOUR_VERSION = 13, 28
    local HELLO_FIRST, HELLO_EVERY = 30, 15 * 60

    local SERVE_GAP, SERVE_CHANNEL_GAP, SERVE_MAX, SHARED_FROM, SESSION_MAX = 4, 4, 30, 3, 4000
    local ASK_MAX, ASK_STALL, ASK_TRIES, ASK_PAUSE = 2, 90, 3, 5 * 60
    local NUMBER_MAX = 10000000

    local PEERS_MAX, QUEUE_MAX = 1000, 50
    local REFRESH_MIN, REFRESH_SPAN = 45 * 86400, 15 * 86400
    local PEER_KEEP, CHECK_EVERY = 90 * 86400, 30
    local PEER_BIND_AGE = 7 * 86400
    local SYNC_RESCAN_IDLE = 60
    local HELLO_PER_MINUTE, ASK_PER_MINUTE = 4, 6
    local helloWindow = newRecentCache(60, 2048, true)
    local askWindow = newRecentCache(60, 2048, true)

    local function allowRate(cache, key, limit)
        local row = cache(key, newCounter)
        if not row then return false end
        if row.n >= limit then return false end
        row.n = row.n + 1
        return true
    end

    local CODES = {
        Bags = "BA", BestGear = "BG", Translator = "CT", DruidForms = "DF", DungeonGuide = "DR",
        ErrorCatcher = "EC", FlightMap = "FL", FontChanger = "FC", FrameMover = "FM", GroupFinder = "GF",
        MapFinder = "MF", Professions = "PR", Quest = "QU", Fishing = "SF", BuffDispel = "BD",
        Tooltip = "TT", UnitFrames = "UF", UtilityBar = "UB",
    }
    sync.CODES = CODES
    lib.ADDON_CODES = CODES

    local S = { online = {}, asking = {}, queue = {}, askAgain = {}, serve = {}, compat = {}, compatHello = {},
        checkAt = 0, served = 0 }

    local L = { seqOf = {}, recs = {}, order = {}, count = 0 }
    local syncDirty, lastScanAt = true, -1000
    function lib.MarkSyncDirty() syncDirty = true end
    sync.S, sync.L = S, L

    local function rand(a, b)
        if math.random then return math.random(a, b) end
        return a
    end

    local function D()
        local d = lib.Data()
        local s = d.sync
        if type(s) ~= "table" then
            s = {}
            d.sync = s
        end
        if type(s.seq) ~= "table" then s.seq = {} end
        if type(s.peers) ~= "table" then s.peers = {} end
        if type(s.id) ~= "string" or not s.id:match("^%w+$") or #s.id < 6 or #s.id > 12 then
            local a, b = b36(rand(0, 1679615)), b36(rand(0, 1679615))
            s.id = string.rep("0", 4 - #a) .. a .. string.rep("0", 4 - #b) .. b
            s.last, s.seq = 0, {}
        end
        s.last = tonumber(s.last) or 0
        return s
    end
    sync.D = D

    local function hashOf(key)
        local a, b = 5381, 52711
        for i = 1, #key do
            local c = key:byte(i)
            a = (a * 33 + c) % 2147483647
            b = (b * 131 + c) % 2147483629
        end
        return b36(a) .. "." .. b36(b)
    end

    function sync.number(pause)
        local t = clock()
        if L.numbered and not syncDirty and t - lastScanAt < SYNC_RESCAN_IDLE then
            return true
        end
        syncDirty = false
        lastScanAt = t
        local s = D()
        local originalLast, originalId, generation = s.last, s.id, lib.savedGeneration
        local last = originalLast
        local first = not L.numbered
        local recs, keys, hashes, count, orderChanged = {}, {}, {}, 0, first
        for _, rec in ipairs(collect(pause)) do
            pause()
            local n = keys[rec.key] or L.seqOf[rec.key]
            if not n then
                local h = hashOf(rec.key)
                n = hashes[h] or tonumber(s.seq[h])
                if not n then
                    last = last + 1
                    n = last
                    hashes[h] = n
                end
                keys[rec.key] = n
                if first then hashes[h] = n end
            end
            if not recs[n] then
                recs[n] = rec
                count = count + 1
                if not L.recs[n] then orderChanged = true end
            end
        end
        local order = L.order
        if orderChanged or count ~= L.count then
            order = {}
            for n in pairs(recs) do
                order[#order + 1] = n
                pause()
            end
            table.sort(order)
        end
        if generation ~= lib.savedGeneration or s ~= lib.Data().sync or s.id ~= originalId or s.last ~= originalLast then
            syncDirty = true
            return false
        end

        if first then
            s.seq, L.seqOf = hashes, keys
            L.numbered, L.fresh = true, last + 1
        else
            for h, n in pairs(hashes) do s.seq[h] = n end
            for key, n in pairs(keys) do L.seqOf[key] = n end
        end
        s.last, L.recs, L.count, L.order = last, recs, count, order
        return true
    end

    local function firstIndex(from)
        local order = L.order
        local lo, hi = 1, #order + 1
        while lo < hi do
            local mid = floor((lo + hi) / 2)
            if order[mid] < from then lo = mid + 1 else hi = mid end
        end
        return lo
    end

    local function pack(from, wire)
        local s = D()
        if from > s.last then return nil end
        local head = (wire or V) .. "Y|" .. s.id .. "," .. b36(from) .. ","
        local room = MAX_MSG - #head - 8
        local parts, size, to = {}, 0, from - 1
        local order, i = L.order, firstIndex(from)
        while i <= #order do
            local rec = L.recs[order[i]]
            local piece = rec.version .. rec.kind .. rec.body
            local add = #piece + (#parts > 0 and 1 or 0)
            if size + add > room then
                if #parts > 0 then break end

            else
                parts[#parts + 1] = piece
                size = size + add
            end
            to = order[i]
            i = i + 1
        end

        if i > #order then to = s.last end
        local text = concat(parts, ";")
        return head .. b36(to) .. "|" .. text, to, #parts, text
    end
    sync.pack = pack

    local function addonList()
        local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or _G.GetAddOnMetadata
        local parts = {}
        if type(get) ~= "function" then return "" end
        for name in pairs(lib.hosts) do
            local code = CODES[(tostring(name):gsub("^BayzUI%-", ""))]
            if code then
                local ok, v = pcall(get, name, "Version")
                if ok and type(v) == "string" and not isSecret(v) and v:match("^[%w%.%-]+$") and #v <= 12 then
                    parts[#parts + 1] = code .. v
                end
            end
        end
        table.sort(parts)
        return concat(parts, ",")
    end

    local function helloText(includeAddons)
        local s = D()
        if includeAddons then
            local text = V .. "H|" .. s.id .. "," .. b36(s.last) .. "," .. LIB_VERSION .. "|" .. addonList()
            while #text > 250 and text:find(",[^,|]*$") do text = text:gsub(",[^,|]*$", "") end
            return text
        end
        return V .. "H|" .. s.id .. "," .. b36(s.last) .. "," .. LIB_VERSION
    end

    local function peerOwnedByOther(id, senderKey)
        local existing = D().peers[id]
        if type(existing) ~= "table" then return false end
        local ownerKey = baseName(existing.n)
        if not ownerKey or ownerKey == senderKey then return false end
        local lastSeen = tonumber(existing.t) or 0
        return (now() - lastSeen) < PEER_BIND_AGE
    end

    local function pieceCost(kind, body)
        if kind == "M" or kind == "U" then
            local list = body:match("^%d+,([%w%.]+)$")
            if not list then return 1 end
            local n, cap = 0, kind == "M" and VENDOR_ITEMS_MAX or 60
            for _ in list:gmatch("[^%.]+") do
                n = n + 1
                if n >= cap then break end
            end
            return max(1, n)
        elseif kind == "W" then
            local r, c = body:match("^%d+,([%w%.]*),([%w%.]*)$")
            if not r then return 1 end
            local n = 0
            for _ in r:gmatch("[^%.]+") do n = n + 1; if n >= 60 then break end end
            for _ in c:gmatch("[^%.]+") do n = n + 1; if n >= 120 then break end end
            return max(1, n)
        end
        return 1
    end

    local function seen(sender, way)
        local key = baseName(sender)
        if not key then return nil end
        local o = S.online[key]
        if not o then
            o = {}
            S.online[key] = o
        end
        o.name, o.at = sender, clock()
        if way == "GUILD" then o.group, o.guildName = true, sender end
        if way == "CHANNEL" then o.channelName = sender end
        return key
    end

    function lib.SharePeerAllowed(sender)
        local key = baseName(sender)
        local o = key and S.online[key]
        if o and o.guildName == sender and IsInGuild and IsInGuild() then return true end
        if not key or not lib.UsesChannel() or not channelReady then return false end
        return (o and o.channelName == sender) or roster.inChannel[key] or false
    end

    function lib.ForgetShareGuild()
        for _, o in pairs(S.online) do o.group, o.guildName = nil, nil end
        S.helloAt = clock() + 5
    end

    local function refreshAt() return now() + REFRESH_MIN + rand(0, REFRESH_SPAN) end

    function sync.forgetLog(s, id)
        s.peers[id] = nil
        S.asking[id], S.queue[id], S.askAgain[id] = nil, nil, nil
        if type(s.skipped) == "table" then
            for _, logs in pairs(s.skipped) do
                if type(logs) == "table" then logs[id] = nil end
            end
        end
    end

    local function peer(id, sender)
        local s = D()
        local p = s.peers[id]
        if type(p) ~= "table" then
            local n, oldId, oldAt = 0, nil, nil
            for k, v in pairs(s.peers) do
                n = n + 1
                local at = type(v) == "table" and tonumber(v.t) or 0
                if not oldAt or at < oldAt then oldId, oldAt = k, at end
            end
            if n >= PEERS_MAX and oldId then sync.forgetLog(s, oldId) end
            p = { h = 0, l = 0, r = refreshAt() }
            s.peers[id] = p
        end
        p.h, p.l = tonumber(p.h) or 0, tonumber(p.l) or 0
        if type(sender) == "string" then p.n = sender end
        p.t = now()
        return p
    end

    local function want(id)
        local p = D().peers[id]
        if type(p) ~= "table" or (tonumber(p.h) or 0) >= (tonumber(p.l) or 0) then return end
        local t = clock()
        if S.asking[id] or S.queue[id] or (S.askAgain[id] or 0) > t then return end
        local n = 0
        for _ in pairs(S.queue) do n = n + 1 end
        if n >= QUEUE_MAX then return end
        S.askAgain[id] = nil
        S.queue[id] = { at = t + rand(2, 15), tries = 0 }
    end

    function sync.hello(text, way, sender)
        local wire, id, last, ver, addons = text:match("^([34])H|(%w+),(%w+),(%d+)|?([%w%.%-,]*)$")
        last = id and tonumber(last, 36)
        local version = tonumber(ver)
        if not version or version < MIN_NUMBERED or not last or last > NUMBER_MAX or #id < 6 or #id > 12
            or id == D().id then return end
        local senderKey = baseName(sender)
        if not senderKey then return end
        if not allowRate(helloWindow, senderHash(senderKey), HELLO_PER_MINUTE) then
            lib.stats.helloLimited = (lib.stats.helloLimited or 0) + 1
            return
        end
        if peerOwnedByOther(id, senderKey) then
            lib.stats.spoofBlocked = (lib.stats.spoofBlocked or 0) + 1
            return
        end
        if not seen(sender, way) then return end
        if activity.version then pcall(activity.version, sender, ver, addons) end
        local p = peer(id, sender)

        p.wire = (wire == V or version >= WIRE_FOUR_VERSION) and V or PREVIOUS
        if p.wire == PREVIOUS then
            local t = clock()
            if (S.compat[way] or 0) <= t then S.compatHello[way] = true end
            S.compat[way] = t + 2 * HELLO_EVERY
        end

        if last < p.h then p.h = last end
        p.l = last
        lib.stats.hellos = (lib.stats.hellos or 0) + 1
        want(id)
    end

    function sync.ask(text, way, sender)
        local wire, id, have = text:match("^([34])R|(%w+),(%w+)$")
        have = id and tonumber(have, 36)
        local s = D()
        if not have or id ~= s.id or have < 0 or have >= s.last then return end
        local key = baseName(sender)
        if not key then return end
        if not allowRate(askWindow, senderHash(key), ASK_PER_MINUTE) then
            lib.stats.askLimited = (lib.stats.askLimited or 0) + 1
            return
        end

        local far = roster.left[key] == "faction" or roster.left[key] == "server"
        if way == "CHANNEL" and not far then return end
        if activity.version then pcall(activity.version, sender, "13+", nil, true) end
        local q = S.serve[sender]
        if not q then
            local n = 0
            for _ in pairs(S.serve) do n = n + 1 end
            if n >= SERVE_MAX then return end
            q = { next = 0, sent = 0 }
            S.serve[sender] = q
        end
        q.name, q.key, q.from, q.wire, q.channel, q.fails = sender, key, have + 1, wire, way == "CHANNEL", 0
        lib.stats.askedBy = (lib.stats.askedBy or 0) + 1
    end

    function sync.data(text, way, sender)
        local wire, id, from, to, payload = text:match("^([34])Y|(%w+),(%w+),(%w+)|(.*)$")
        from, to = id and tonumber(from, 36), id and tonumber(to, 36)
        if not (from and to) or from < 1 or to < from - 1 or to > NUMBER_MAX or #id < 6 or #id > 12
            or id == D().id then return end

        if way == "WHISPER" and not (S.asking[id] or S.queue[id]) then return end
        local senderKey = baseName(sender)
        if not senderKey then return end
        if peerOwnedByOther(id, senderKey) then
            lib.stats.spoofBlocked = (lib.stats.spoofBlocked or 0) + 1
            return
        end
        local key = seen(sender, way)
        if not key then return end
        if activity.version then pcall(activity.version, sender, "13+", nil, true) end
        local p = peer(id, sender)
        if wire == V or not p.wire then p.wire = wire end
        if to > p.l then p.l = to end
        if to <= p.h then
            if p.h >= p.l then S.asking[id], S.queue[id] = nil, nil end
            return
        end
        local hash = senderHash(sender)
        local stats = lib.stats
        if not stats.senders[hash] then
            stats.senders[hash] = true
            stats.players = stats.players + 1
        end
        local w = (stats.via or {})[way] or { players = 0, seen = {} }
        stats.via = stats.via or {}
        stats.via[way] = w
        if not w.seen[hash] then w.seen[hash] = true; w.players = w.players + 1 end

        local o = key and S.online[key]
        local needed = (GROUP_CHANNELS[way] or (o and o.group)) and CONFIRM_GROUP or CONFIRM_PUBLIC
        local loc = locale()
        local groups, kinds = {}, {}
        local limited, passedBy = false, nil
        for piece in payload:gmatch("[^;]+") do
            local v, kind, body = piece:match("^(%d)(%u)(.+)$")
            if kind and ((v == "1" and V1_KINDS[kind]) or (v == "2" and (V2_KINDS[kind] or lib.kinds[kind]))) then
                local g = groups[kind]
                if not g then
                    g = { n = 0, taken = 0, new = 0, wait = 0, lang = 0, bodies = {} }
                    groups[kind] = g
                    kinds[#kinds + 1] = kind
                end
                g.n = g.n + 1
                g.bodies[#g.bodies + 1] = body
                local cost = pieceCost(kind, body)
                if not limited and not allow(hash, cost) then limited = true end
                if not limited then
                    g.taken = g.taken + 1
                    stats.received = stats.received + 1
                    local before, pendBefore = activity.seq, activity.pend
                    local otherLang = false
                    if kind == "D" or kind == "O" or (lib.kinds[kind] and lib.kinds[kind].localized) then
                        local l, rest = body:match("^(%a%a%u%u),(.+)$")
                        if l == loc then receive(kind, rest, hash, needed, sender) else g.lang = g.lang + 1; otherLang = true end
                    else
                        receive(kind, body, hash, needed, sender)
                    end
                    if activity.seq > before then
                        g.new = g.new + 1
                        g.newBodies = g.newBodies or {}
                        g.newBodies[#g.newBodies + 1] = body
                    elseif activity.pend > pendBefore then
                        g.wait = g.wait + 1
                    end
                    if lib.devJournal then
                        pcall(lib.devJournal, sender, way, kind, body, (activity.seq > before and "new")
                            or (activity.pend > pendBefore and "wait") or (otherLang and "lang") or "known")
                    end
                elseif lib.devJournal then
                    pcall(lib.devJournal, sender, way, kind, body, "cut")
                end
            elseif kind and v == "2" and ("NXTBFQK"):find(kind, 1, true) then

                passedBy = passedBy or {}
                passedBy[kind] = true
            end
        end
        if activity.received then
            for _, kind in ipairs(kinds) do
                local g = groups[kind]
                pcall(activity.received, sender, way, kind, g, concat(g.bodies, ";"), g.newBodies)
            end
        end

        if not limited and from <= p.h + 1 then

            if passedBy then
                local s = D()
                s.skipped = type(s.skipped) == "table" and s.skipped or {}
                for kind in pairs(passedBy) do
                    local logs = type(s.skipped[kind]) == "table" and s.skipped[kind] or {}
                    s.skipped[kind] = logs
                    local at = tonumber(logs[id])
                    if at then
                        if from < at then logs[id] = from end
                    else

                        local n = 0
                        for _ in pairs(logs) do n = n + 1 end
                        if n < PEERS_MAX then logs[id] = from end
                    end
                end
            end
            p.h = to
            local a = S.asking[id]
            if a then a.progress = clock() end
        end
        if p.h >= p.l then S.asking[id], S.queue[id] = nil, nil end
        flushChanged()
    end

    function lib.SyncMessage(text, way, sender)
        if not lib.IsEnabled() or type(text) ~= "string"
            or not (GROUP_CHANNELS[way] or way == "CHANNEL" or way == "WHISPER") then return end
        local wire, t = text:sub(1, 1), text:sub(2, 2)
        if wire ~= V and wire ~= PREVIOUS then return end
        if lib.ShareCombat() then return end
        if way == "PARTY" or way == "RAID" or way == "INSTANCE_CHAT" then
            if t == "H" and lib.ShareGroup() then sync.hello(text, way, sender) end
            return
        end
        if lib.ShareGroup() then return end
        if way == "WHISPER" and not lib.SharePeerAllowed(sender) then return end
        if way == "GUILD" and not (IsInGuild and IsInGuild()) then return end
        if way == "CHANNEL" and not lib.UsesChannel() then return end
        if t == "H" then
            if way ~= "WHISPER" then sync.hello(text, way, sender) end
        elseif t == "R" then
            sync.ask(text, way, sender)
        elseif t == "Y" then
            sync.data(text, way, sender)
        end
    end

    function lib.SyncNotFound(name)
        local key = baseName(name)
        if not key then return end
        for sender, q in pairs(S.serve) do
            if q.key == key then S.serve[sender] = nil end
        end
        S.online[key] = nil
        local peers = D().peers
        for id in pairs(S.asking) do
            local p = peers[id]
            if type(p) == "table" and baseName(p.n) == key then S.asking[id] = nil end
        end
    end

    function lib.SyncChannelReady() S.helloAt = clock() + 5 end
    function lib.SyncGroupJoined()
        S.groupHelloAt = clock() + 5
    end

    function lib.GroupPresence()
        if not lib.IsEnabled() or lib.ShareCombat() or not C_ChatInfo or not C_ChatInfo.SendAddonMessage then return end
        local way, t = lib.ShareGroup(), clock()
        if not way or (S.groupWay == way and t < (S.groupHelloAt or 0)) then return end
        local log = D()
        local msg = V .. "H|" .. log.id .. "," .. b36(log.last) .. "," .. LIB_VERSION
        local sent = lib.SendAddonThrottled(PREFIX, msg, way)
        S.groupWay, S.groupHelloAt = way, t + (sent and HELLO_EVERY or HELLO_FIRST)
        if sent then lib.stats.sentHellos = (lib.stats.sentHellos or 0) + 1 end
    end

    local function reach(p)
        local key = baseName(p.n)
        if not key or (unreachable[key] or 0) > clock() or not lib.SharePeerAllowed(p.n) then return nil end
        local why = roster.left[key]
        if why == "faction" or why == "server" then return lib.UsesChannel() and channelNumber() and "CHANNEL" or nil end
        if roster.byKey[key] or S.online[key] or roster.inChannel[key] then return "WHISPER" end
        return nil
    end

    local function pruneSessionTables(t)
        for name, at in pairs(recentWhisper) do
            if t - (tonumber(at) or 0) > 120 then recentWhisper[name] = nil end
        end
        for key, o in pairs(S.online) do
            if type(o) ~= "table" or t - (tonumber(o.at) or 0) > 3600 then S.online[key] = nil end
        end
        for key, untilAt in pairs(unreachable) do
            if type(untilAt) ~= "number" or untilAt <= t then
                unreachable[key] = nil
                unreachableCount[key] = nil
            end
        end
        for who, at in pairs(pongAt) do
            if t - (tonumber(at) or 0) > 120 then pongAt[who] = nil end
        end
    end

    function sync.check()
        local t = clock()
        if t < S.checkAt then return end
        S.checkAt = t + CHECK_EVERY
        pruneSessionTables(t)
        local s, n = D(), now()
        for id, p in pairs(s.peers) do
            if type(p) ~= "table" or n - (tonumber(p.t) or 0) > PEER_KEEP then
                sync.forgetLog(s, id)
            else
                if tonumber(p.r) and n > p.r then
                    p.h, p.r = 0, refreshAt()
                end
                local key = baseName(p.n)
                if key and (S.online[key] or roster.inChannel[key]) then want(id) end
            end
        end
    end

    function lib.RequestRefresh()
        syncDirty = true
        S.wantAddonHello = true
        S.helloAt = clock() + 1
        if not lib.ShareBusy() and lib.UsesChannel() and channelReady then
            requestRoster()
        end
    end

    local function askTick(t)
        local peers = D().peers
        local active = 0

        local function done(p)
            return type(p) ~= "table" or (tonumber(p.h) or 0) >= (tonumber(p.l) or 0)
        end
        for id, a in pairs(S.asking) do
            local p = peers[id]
            if done(p) then
                S.asking[id] = nil
            elseif t - a.progress > ASK_STALL then

                S.asking[id] = nil
                if a.tries + 1 >= ASK_TRIES then
                    S.askAgain[id] = t + ASK_PAUSE
                else
                    S.queue[id] = { at = t + 5, tries = a.tries + 1 }
                end
            else
                active = active + 1
            end
        end
        if active >= ASK_MAX then return end
        local best, bestAt
        for id, q in pairs(S.queue) do
            if q.at <= t and (not bestAt or q.at < bestAt) then best, bestAt = id, q.at end
        end
        if not best then return end
        local q = S.queue[best]
        S.queue[best] = nil
        local p = peers[best]
        if done(p) or type(p.n) ~= "string" then return end
        local how = reach(p)
        local target
        if how == "CHANNEL" then target = channelNumber() elseif how then target = p.n end
        if not target then return end
        if how == "WHISPER" then recentWhisper[p.n] = t end
        local wire = p.wire == V and V or PREVIOUS
        if sendOne(wire .. "R|" .. best .. "," .. b36(tonumber(p.h) or 0), how, target, nil, true) then
            S.asking[best] = { progress = t, tries = q.tries, way = how }
            lib.stats.asks = (lib.stats.asks or 0) + 1
        elseif q.tries + 1 >= ASK_TRIES then
            S.askAgain[best] = t + ASK_PAUSE
        else
            S.queue[best] = { at = t + 30, tries = q.tries + 1 }
        end
    end

    local function serveTick(t)
        local s = D()
        if S.served >= SESSION_MAX then return end
        local chan = channelReady and lib.UsesChannel() and channelNumber()
        local onChannel, far, low, sharedWire = 0, false, nil, V
        for sender, q in pairs(S.serve) do
            if q.from > s.last or (q.channel and not chan) then
                S.serve[sender] = nil
            else
                q.onChan = chan and (q.channel or roster.inChannel[q.key]) and true or false
                if q.onChan then
                    onChannel = onChannel + 1
                    if q.channel then far = true end
                    if q.wire == PREVIOUS then sharedWire = PREVIOUS end
                    if not low or q.from < low then low = q.from end
                end
            end
        end
        local shared = chan and (far or onChannel >= SHARED_FROM)
        if shared and t >= (S.chanNext or 0) then
            local msg, to, _, text = pack(low, sharedWire)
            if msg then
                local ok, why = sendOne(msg, "CHANNEL", chan, nil, true)
                if activity.sent and text ~= "" then pcall(activity.sent, "CHANNEL", nil, sharedWire .. "Y|" .. text, ok, why, 0) end
                if ok then
                    S.served = S.served + 1
                    lib.stats.sent = lib.stats.sent + 1
                    for _, q in pairs(S.serve) do
                        if q.onChan and q.from >= low and q.from <= to + 1 then q.from = to + 1 end
                    end
                    S.chanNext = t + SERVE_CHANNEL_GAP
                else
                    S.chanNext = t + 10
                end
                return
            end
        end
        local pick, pickKey
        for sender, q in pairs(S.serve) do
            if not q.channel and not (shared and q.onChan) and q.next <= t and (not pick or q.next < pick.next) then
                pick, pickKey = q, sender
            end
        end
        if not pick then return end

        if pick.sent >= 3 * (floor(L.count / 10) + 1) + 50 then
            S.serve[pickKey] = nil
            return
        end
        local msg, to, _, text = pack(pick.from, pick.wire)
        if not msg then
            S.serve[pickKey] = nil
            return
        end
        recentWhisper[pick.name] = t
        local ok, why = sendOne(msg, "WHISPER", pick.name, nil, true)
        if activity.sent and text ~= "" then
            pcall(activity.sent, "WHISPER", pick.name, pick.wire .. "Y|" .. text, ok, why, 0)
        end
        if ok then
            S.served = S.served + 1
            lib.stats.sent = lib.stats.sent + 1
            pick.sent = pick.sent + 1
            pick.from = to + 1
            pick.next = t + SERVE_GAP
            if not pick.counted then
                pick.counted = true
                whisperedCount = whisperedCount + 1
            end
            if pick.from > s.last then S.serve[pickKey] = nil end
        else
            pick.fails = (pick.fails or 0) + 1
            pick.next = t + 10
            if pick.fails >= 3 then S.serve[pickKey] = nil end
        end
    end

    function lib.ServeTick()
        if not lib.IsEnabled() or not L.numbered then return end
        if lib.ShareBusy() then return end
        if not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return end
        local t = clock()
        askTick(t)
        serveTick(t)
    end

    local function waysNow(useChannel)
        local list = {}
        local chan = useChannel and channelNumber()
        if chan then list[#list + 1] = { "CHANNEL", chan } end
        for _, w in ipairs(targets()) do list[#list + 1] = { w[1] } end
        return list
    end

    local function compatible(way, t)
        return (S.compat[way] or 0) > t
    end

    local function announce(list, t)
        local all = t >= S.helloAt
        if not all and not next(S.compatHello) then return false end
        local includeAddons = (not S.firstHelloSent) or S.wantAddonHello == true
        local msg = helloText(includeAddons)
        local oldMsg = PREVIOUS .. msg:sub(2)
        local attempted, sent = false, false
        for _, w in ipairs(list) do
            local way = w[1]
            local regular = all
            if regular then
                attempted = true
                sent = sendOne(msg, way, w[2], nil, true) or sent
            end
            if (regular or S.compatHello[way]) and compatible(way, t) then
                attempted = true
                sent = sendOne(oldMsg, way, w[2], nil, true) or sent
            end
        end
        S.compatHello = {}
        if all then S.helloAt = t + (sent and HELLO_EVERY or HELLO_FIRST) end
        if sent then
            S.firstHelloSent = true
            S.wantAddonHello = nil
            lib.stats.sentHellos = (lib.stats.sentHellos or 0) + 1
        end
        return attempted
    end

    local function sendFresh(list, t)
        local log = D()
        local batch = S.freshBatch
        if batch and (batch.id ~= log.id or batch.to > log.last) then
            S.freshBatch, batch = nil, nil
        end
        if not batch then
            local msg, to, n, body = pack(L.fresh)
            if not msg then return end
            if n == 0 then L.fresh = to + 1; return end
            batch = { id = log.id, msg = msg, to = to, n = n, body = body, sent = {}, tries = 0 }
            S.freshBatch = batch
        end

        local okAny, failed = false, false
        for _, w in ipairs(list) do
            local way = w[1]
            if not batch.sent[way] then
                local wire = compatible(way, t) and PREVIOUS or V
                local msg = wire == V and batch.msg or wire .. batch.msg:sub(2)
                local ok, why = sendOne(msg, way, w[2], nil, true)
                if activity.sent then pcall(activity.sent, way, nil, wire .. "Y|" .. batch.body, ok, why, batch.n) end
                if ok then
                    okAny, batch.sent[way] = true, true
                else
                    failed = true
                end
            end
        end
        if okAny and not batch.counted then
            lib.stats.sent = lib.stats.sent + 1
            batch.counted = true
        end
        if failed then
            batch.tries = batch.tries + 1
            if batch.tries < ASK_TRIES then return okAny and "new sent" or "new failed" end

            S.helloAt = min(S.helloAt, t + 60)
        elseif batch.to >= log.last then

            S.helloAt = min(S.helloAt, t + 180)
        end
        L.fresh, S.freshBatch = batch.to + 1, nil
        return batch.counted and "new sent" or "new failed"
    end

    sendTick = function(pause)
        if not lib.IsEnabled() then return "off" end
        if lib.ShareBusy() then return "busy" end
        if not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return "no api" end
        local useChannel = channelReady and lib.UsesChannel()
        if useChannel and clock() - (roster.asked or 0) >= ROSTER_EVERY then requestRoster() end
        if not sync.number(pause) then return "records changed" end
        if not lib.IsEnabled() then return "off" end
        if lib.ShareBusy() then return "busy" end
        sync.check()
        local t = clock()
        S.helloAt = S.helloAt or (t + HELLO_FIRST)
        local list = waysNow(channelReady and lib.UsesChannel())
        if #list == 0 then return "no target" end
        if announce(list, t) then return "hello" end
        return sendFresh(list, t) or "nothing new"
    end

    function lib.SyncStatus(short)
        local s = D()
        local peers, done = 0, 0
        for _, p in pairs(s.peers) do
            if type(p) == "table" then
                peers = peers + 1
                if (tonumber(p.h) or 0) >= (tonumber(p.l) or 0) then done = done + 1 end
            end
        end
        local asking, waiting, serving = 0, 0, 0
        for _ in pairs(S.asking) do asking = asking + 1 end
        for _ in pairs(S.queue) do waiting = waiting + 1 end
        for _ in pairs(S.serve) do serving = serving + 1 end
        if short then return format(T("syncShort"), asking, waiting, serving) end
        return format(T("syncLine"), L.count or 0, s.last, peers, done, asking, waiting, serving)
    end

    function lib.SyncProgress(key)
        for _, p in pairs(D().peers) do
            if type(p) == "table" and baseName(p.n) == key then return tonumber(p.h) or 0, tonumber(p.l) or 0 end
        end
        return nil
    end
end
setupSync()
end

local notFoundPattern
function lib.HideWhisperError(msg)
    if type(msg) ~= "string" or isSecret(msg) then return false end
    local lower = msg:lower()
    if lower:find("bayzdata[1-9]") or lower:find("bayzdata26", 1, true)
        or lower:find("bayzuip%d") or lower:find("bayzuiqpad%d") then
        return true
    end
    if sharedChannel.placing or (clock() - (sharedChannel.padActivityAt or -100) <= 8) then
        local thr = _G.ERR_CHAT_THROTTLED
        if type(thr) == "string" and not isSecret(thr) and thr ~= "" and msg == thr then
            return true
        end
    end
    if not notFoundPattern then
        local fmt = _G.ERR_CHAT_PLAYER_NOT_FOUND_S
        if type(fmt) ~= "string" or isSecret(fmt) then return false end

        fmt = fmt:gsub("|1[^;]*;[^;]*;", "\1")
        local escaped = fmt:gsub("([%%%(%)%.%+%-%*%?%[%]%^%$])", "%%%1")
        escaped = escaped:gsub("%%%%s", "\2")
        notFoundPattern = "^" .. (escaped:gsub("[\1\2]", ".-")) .. "$"
    end
    if not msg:find(notFoundPattern) then return false end

    local t = clock()
    for name, at in pairs(recentWhisper) do
        if t - at <= 15 and msg:find(name, 1, true) then
            lib.stats.notFound = (lib.stats.notFound or 0) + 1

            local names = lib.stats.notFoundNames or {}
            lib.stats.notFoundNames = names
            local key = baseName(name)

            local m = key and roster.byKey[key]
            names[#names + 1] = (m and m.unknown) and (name .. "(?)") or name
            if #names > 5 then table.remove(names, 1) end
            if activity.notFound then pcall(activity.notFound, name) end
            if lib.SyncNotFound then pcall(lib.SyncNotFound, name) end
            if key then
                local n = (unreachableCount[key] or 0) + 1
                unreachableCount[key] = n
                unreachable[key] = clock() + UNREACHABLE_FOR[math.min(n, #UNREACHABLE_FOR)]

                if roster.inChannel[key] then roster.left[key] = "away" end
            end
            removeMember(key)
            return true
        end
    end
    return false
end

function lib.SendTick()
    if lib.ShareCombat() then return end
    lib.ResumeShareChannel()
    if lib.ShareGroup() then lib.GroupPresence(); return end
    lib.ResumeShareInbox()
    local note
    lib.Background("shareSend", function()
        note = sendTick(lib.Pause)
    end, function(ok, err)
        lib.stats.note = ok and note or ("error " .. tostring(err))
    end)
end

function sharedChannel.isPad(base)
    return base:match("^bayzdata[1-9]$") ~= nil
        or base:match("^bayzuip%d+$") ~= nil or base:match("^bayzuiqpad%d+$") ~= nil
end

local function isOurChannel(name)
    if type(name) ~= "string" or isSecret(name) then return false end
    local base = name:lower():gsub("^%d+%.%s*", "")
    if base == sharedChannel.name:lower() or sharedChannel.isPad(base) then return true end
    for _, oldName in ipairs(sharedChannel.retired) do
        if base == oldName:lower() then return true end
    end
    return false
end

lib.IsDataChannelName = isOurChannel

local TARGET_SLOT = sharedChannel.slot
local MAX_SLOT = tonumber(MAX_WOW_CHAT_CHANNELS) or 20
local MAX_PADS = TARGET_SLOT - 1
local channelTiming = { join = 1, leave = 4, retry = 20 }
local MAX_ATTEMPTS = 3
local placing, placeFailures = false, 0
local knownReserved = {}

local function removeFromChatWindows()
    local remove = (ChatFrameUtil and ChatFrameUtil.RemoveChannel) or _G.ChatFrame_RemoveChannel
    if type(remove) ~= "function" then return end
    local names = { sharedChannel.name }
    for k = 1, MAX_PADS do names[#names + 1] = sharedChannel.padPrefix .. k end
    for _, oldName in ipairs(sharedChannel.retired) do names[#names + 1] = oldName end
    for i = 1, (NUM_CHAT_WINDOWS or 10) do
        local frame = _G["ChatFrame" .. i]
        if frame then
            for _, chName in ipairs(names) do pcall(remove, frame, chName) end
        end
    end
end

local function joinByName(name)
    sharedChannel.padActivityAt = clock()
    local join = (type(JoinTemporaryChannel) == "function" and JoinTemporaryChannel)
        or (C_ChatInfo and type(C_ChatInfo.JoinChannelByName) == "function" and C_ChatInfo.JoinChannelByName)
        or (type(JoinChannelByName) == "function" and JoinChannelByName)
    if join then
        local ok = pcall(join, name)
        if ok then return end
    end
    if type(JoinChannelByName) == "function" and JoinChannelByName ~= join then
        pcall(JoinChannelByName, name)
    end
end

local function leaveByName(name)
    if channelNumber(name) and type(LeaveChannelByName) == "function" then
        sharedChannel.padActivityAt = clock()
        pcall(LeaveChannelByName, name)
    end
end

function lib.GeneralChannelIn()
    local names = { "공개", "general", "allgemein", "général", "geral", "generale", "общий", "Общий", "综合", "綜合" }
    for index = 1, MAX_SLOT do
        local ok, id, name = pcall(GetChannelName, index)
        if ok and type(id) == "number" and not isSecret(id) and id == index
            and type(name) == "string" and not isSecret(name) then
            local base = (name:match("^(.-)%s+%-%s") or name):lower():gsub("%s+", "")
            for _, word in ipairs(names) do
                if base == word then return true end
            end
        end
    end
    return false
end

function lib.SyncRetakeSkipped()
    local sync = lib.Data().sync
    local skipped = type(sync) == "table" and sync.skipped
    if type(skipped) ~= "table" then return end
    local peers = type(sync.peers) == "table" and sync.peers or {}
    for kind, logs in pairs(skipped) do
        if type(logs) == "table" then
            for id in pairs(logs) do
                if type(peers[id]) ~= "table" then logs[id] = nil end
            end
        end
        if type(logs) ~= "table" or not next(logs) then
            skipped[kind] = nil
        elseif lib.kinds[kind] then
            for id, from in pairs(logs) do
                local p = peers[id]
                from = tonumber(from)
                if type(p) == "table" and from then
                    p.h = math.min(tonumber(p.h) or 0, math.max(0, from - 1))
                end
            end
            skipped[kind] = nil
        end
    end
end

local function later(seconds, fn)
    if C_Timer and C_Timer.After then C_Timer.After(seconds, function()

        if lib.ShareCombat() and fn ~= lib.StartShareLookups then
            sharedChannel.waiting = sharedChannel.waiting or {}
            sharedChannel.waiting[#sharedChannel.waiting + 1] = fn
        elseif fn == requestRoster and lib.ShareGroup() then
            sharedChannel.needRoster = true
        else
            pcall(fn)
        end
    end) end
end

local function joinedSetupChannels()
    local list = {}
    for index = 1, MAX_SLOT do
        local ok, id, name = pcall(GetChannelName, index)
        if ok and type(id) == "number" and not isSecret(id) and id == index and type(name) == "string" and not isSecret(name)
            and sharedChannel.isPad(name:lower()) then
            list[#list + 1] = name
        end
    end
    for _, oldName in ipairs(sharedChannel.retired) do
        if channelNumber(oldName) then list[#list + 1] = oldName end
    end
    return list
end

local function clearSetupChannels(done)
    local tries = {}
    local function clearNext()
        for _, name in ipairs(joinedSetupChannels()) do
            local count = tries[name] or 0
            if count < MAX_ATTEMPTS then
                tries[name] = count + 1
                leaveByName(name)
                later(channelTiming.leave, clearNext)
                return
            end
        end
        done()
    end
    clearNext()
end

function lib.ResumeShareChannel()
    if lib.ShareCombat() then return end
    local jobs = sharedChannel.waiting
    sharedChannel.waiting = nil
    if jobs then
        for _, fn in ipairs(jobs) do later(0.25, fn) end
    end
    if sharedChannel.pendingLeave and not lib.UsesChannel() then
        sharedChannel.pendingLeave = nil
        leaveByName(sharedChannel.name)
        clearSetupChannels(function() end)
    end
    if sharedChannel.needRoster and not lib.ShareGroup() then
        sharedChannel.needRoster = nil
        if channelReady and lib.UsesChannel() then later(0.25, requestRoster) end
    end
    if placing or not lib.UsesChannel() then return end
    if sharedChannel.deferred or sharedChannel.occupied then
        if not inInstance() then lib.JoinChannel() end
        return
    end
    if sharedChannel.retryAt and clock() >= sharedChannel.retryAt then
        sharedChannel.retryAt = nil
        placeFailures = 0
        lib.JoinChannel()
    elseif channelReady and clock() >= (sharedChannel.checkAt or 0) then
        sharedChannel.checkAt = clock() + 32
        if not channelNumber() then
            channelReady = false
            sharedChannel.retryAt = clock() + 16
        end
    end
end

local function whenJoined(name, fn, tries)
    tries = tries or 0
    local index = channelNumber(name)
    if index or tries >= 12 then fn(index) return end
    later(0.5, function() whenJoined(name, fn, tries + 1) end)
end

local function useJoinedChannel()
    local id = channelNumber()
    if not id or id < TARGET_SLOT then
        channelReady = false
        return false
    end
    placeFailures = 0
    sharedChannel.retryAt, sharedChannel.retries = nil, nil
    if not channelReady then
        channelReady = true
        sharedChannel.checkAt = clock() + 32
        later(1, removeFromChatWindows)
        later(3, requestRoster)
        if lib.SyncChannelReady then lib.SyncChannelReady() end
    end
    return true
end

local function finishPlacing(rebuild)
    local function pause()
        placing = false
        sharedChannel.placing = false
        placeFailures = MAX_ATTEMPTS
        local note = lib.stats.channelJoinNotice
        if sharedChannel.occupied or not lib.UsesChannel() or note == "BANNED"
            or note == "WRONG_PASSWORD" or note == "INVALID_NAME" then return end

        local n = sharedChannel.retries or 0
        if n < 2 then
            sharedChannel.retries, sharedChannel.retryAt = n + 1, clock() + (n + 1) * 120
        end
    end
    local function clean()
        clearSetupChannels(function()
            if not lib.UsesChannel() then
                placing = false
                sharedChannel.placing = false
                lib.LeaveChannel()
            elseif useJoinedChannel() then
                placing = false
                sharedChannel.placing = false
            elseif rebuild == false then
                pause()
            else
                placeFailures = placeFailures + 1
                if placeFailures >= MAX_ATTEMPTS then
                    pause()
                else
                    later(channelTiming.retry, function()
                        placing = false
                        sharedChannel.placing = false
                        lib.JoinChannel()
                    end)
                end
            end
        end)
    end
    local mine = joinedNumber()
    if mine and (mine < TARGET_SLOT or not lib.UsesChannel()) then
        leaveByName(sharedChannel.name)
        later(channelTiming.leave, clean)
    else
        clean()
    end
end

local function slotFree(index)
    if index > MAX_SLOT or type(GetChannelName) ~= "function" then return false end
    if knownReserved[index] then return false end
    local ok, id = pcall(GetChannelName, index)
    return ok and not isSecret(id) and (not id or id == 0)
end

local function slotFreeOrOurPad(index)
    if index > MAX_SLOT or type(GetChannelName) ~= "function" then return false end
    local ok, id, name = pcall(GetChannelName, index)
    if not ok or isSecret(id) then return false end
    if not id or id == 0 then return true end
    if type(name) == "string" and not isSecret(name) and sharedChannel.isPad(name:lower()) then
        return true
    end
    return false
end

local function anyTargetSlotFree()
    for i = TARGET_SLOT, MAX_SLOT do
        if slotFreeOrOurPad(i) then return true end
    end
    return false
end

local function relocate()
    local firstDelay = joinedNumber() and channelTiming.leave or channelTiming.join
    leaveByName(sharedChannel.name)
    local count = 0
    lib.stats.channelJoinAttempt, lib.stats.channelJoinNotice = 0, nil

    local function joinOurs()
        if not lib.UsesChannel() then finishPlacing() return end
        if joinedNumber() then finishPlacing() return end
        if not anyTargetSlotFree() then sharedChannel.occupied = true; finishPlacing(false) return end
        for i = 1, TARGET_SLOT - 1 do
            if slotFree(i) then finishPlacing() return end
        end
        lib.stats.channelJoinAttempt = lib.stats.channelJoinAttempt + 1
        local name = sharedChannel.name
        joinByName(name)
        whenJoined(name, function()
            later(channelTiming.leave, function()
                local mine = joinedNumber()
                if not lib.UsesChannel() or mine then
                    finishPlacing()
                elseif lib.stats.channelJoinAttempt < MAX_ATTEMPTS then

                    later(channelTiming.retry, joinOurs)
                else
                    finishPlacing(false)
                end
            end)
        end)
    end

    local function addPad(attempt)
        if not lib.UsesChannel() then finishPlacing() return end
        if joinedNumber() then finishPlacing() return end
        if not anyTargetSlotFree() then
            sharedChannel.occupied = true
            finishPlacing(false)
            return
        end
        local lowestFree
        for slot = 1, TARGET_SLOT - 1 do
            if slotFree(slot) then lowestFree = slot; break end
        end
        if not lowestFree then joinOurs() return end
        attempt = attempt or 1
        if attempt == 1 then
            if count >= MAX_PADS then finishPlacing(false) return end
            count = count + 1
        end
        local name = sharedChannel.padPrefix .. count
        local requestedAt = clock()
        if not channelNumber(name) then joinByName(name) end
        whenJoined(name, function(index)
            if index then
                if index > lowestFree then
                    for k = lowestFree, min(index - 1, TARGET_SLOT - 1) do
                        if slotFree(k) then knownReserved[k] = true end
                    end
                end
                if index >= TARGET_SLOT then
                    leaveByName(name)
                    joinOurs()
                    return
                end
                local wait = max(0, channelTiming.join - (clock() - requestedAt))
                later(wait, addPad)
            elseif attempt < MAX_ATTEMPTS then

                later(channelTiming.retry, function() addPad(attempt + 1) end)
            else
                finishPlacing(false)
            end
        end)
    end

    later(firstDelay, addPad)
end

function lib.JoinChannel()
    if placing then return end
    if not lib.UsesChannel() then
        if not lib.ShareCombat() and not sharedChannel.cleaned then
            sharedChannel.cleaned = true
            leaveByName(sharedChannel.name)
            clearSetupChannels(function() end)
        end
        return
    end
    if lib.ShareCombat() or inInstance() then sharedChannel.deferred = true; return end
    if placeFailures >= MAX_ATTEMPTS then
        if not sharedChannel.occupied or not anyTargetSlotFree() then return end
        placeFailures = 0
    end
    sharedChannel.occupied, sharedChannel.deferred = nil, nil
    local mine = joinedNumber()

    if (not mine or mine < TARGET_SLOT) and not lib.GeneralChannelIn() and (lib.generalWaits or 0) < 12 then
        lib.generalWaits = (lib.generalWaits or 0) + 1
        later(5, lib.JoinChannel)
        return
    end
    placing = true
    sharedChannel.placing = true
    clearSetupChannels(function()
        if not lib.UsesChannel() then
            placing = false
            sharedChannel.placing = false
            lib.LeaveChannel()
        elseif useJoinedChannel() then
            placing = false
            sharedChannel.placing = false
        else
            relocate()
        end
    end)
end

function lib.LeaveChannel()
    channelReady = false
    sharedChannel.retryAt, sharedChannel.retries, sharedChannel.needRoster = nil, nil, nil
    sharedChannel.occupied, sharedChannel.deferred = nil, nil
    if placing then return end
    if InCombatLockdown and InCombatLockdown() then
        sharedChannel.pendingLeave = true
        return
    end
    sharedChannel.pendingLeave = nil
    leaveByName(sharedChannel.name)
end

function lib.ChannelStatus()
    return {
        enabled = lib.IsEnabled(),
        usesChannel = lib.UsesChannel(),
        name = sharedChannel.name,
        targetSlot = TARGET_SLOT,
        slot = channelNumber(),
        ready = channelReady,
        placing = placing,
        occupied = sharedChannel.occupied == true,
        deferred = sharedChannel.deferred == true,
        failed = placeFailures >= MAX_ATTEMPTS,
        failures = placeFailures,
        notice = lib.stats.channelJoinNotice,
        rosterCount = #roster.list,
        rosterRaw = roster.raw,
        channelCount = roster.channelCount,
        display = roster.display,
        rosterAt = roster.at,
        rosterWhy = roster.why,
        whisperedCount = whisperedCount,
    }
end

if lib.chatFilterVer ~= LIB_VERSION then
    local addFilter = (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter) or _G.ChatFrame_AddMessageEventFilter
    local removeFilter = (ChatFrameUtil and ChatFrameUtil.RemoveMessageEventFilter) or _G.ChatFrame_RemoveMessageEventFilter
    if type(addFilter) == "function" then
        if lib._chatFilterFn and type(removeFilter) == "function" then
            for _, event in ipairs({ "CHAT_MSG_CHANNEL", "CHAT_MSG_CHANNEL_NOTICE", "CHAT_MSG_CHANNEL_NOTICE_USER",
                "CHAT_MSG_CHANNEL_JOIN", "CHAT_MSG_CHANNEL_LEAVE" }) do
                pcall(removeFilter, event, lib._chatFilterFn)
            end
        end
        local function chatFilter(_, _, _, _, _, channelString, _, _, _, _, channelBaseName)
            local check = lib.IsDataChannelName
            if check and (check(channelBaseName) or check(channelString)) then return true end
            return false
        end
        lib._chatFilterFn = chatFilter
        lib.bayzdataFiltered, lib.chatFiltered, lib.chatFilterVer = true, true, LIB_VERSION
        for _, event in ipairs({ "CHAT_MSG_CHANNEL", "CHAT_MSG_CHANNEL_NOTICE", "CHAT_MSG_CHANNEL_NOTICE_USER",
            "CHAT_MSG_CHANNEL_JOIN", "CHAT_MSG_CHANNEL_LEAVE" }) do
            pcall(addFilter, event, chatFilter)
        end
    end
end

if not lib.whisperFiltered then
    local addFilter = (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter) or _G.ChatFrame_AddMessageEventFilter
    if type(addFilter) == "function" then
        lib.whisperFiltered = true
        pcall(addFilter, "CHAT_MSG_SYSTEM", function(_, _, msg)
            if lib.HideWhisperError then
                local ok, hide = pcall(lib.HideWhisperError, msg)
                if ok and hide then return true end
            end
            return false
        end)
    end
end

function lib.SetEnabled(on, useChannel)
    local s = settings()
    if not on or useChannel == false then lib.ClearShareInbox() end
    s.off = not on or nil
    if useChannel ~= nil then
        s.bayzdata26 = useChannel and true or nil
        s.noChannel = not useChannel or nil
    end
    if lib.UsesChannel() then
        placeFailures = 0
        sharedChannel.pendingLeave = nil
        sharedChannel.retryAt, sharedChannel.retries = nil, nil
        if lib.started then lib.JoinChannel() end
    else
        lib.LeaveChannel()
    end
end

local function counts(shared)
    local d = lib.Data()
    local nq, nr, nd, ng = 0, 0, 0, 0
    for _, key in ipairs({ "questEnders", "questGivers" }) do
        for _, v in pairs(d.quest[key]) do
            if not shared or (type(v) == "table" and v.shared) then nq = nq + 1 end
        end
    end
    for _, v in pairs(d.rare) do
        if not shared or (type(v) == "table" and v.shared) then nr = nr + 1 end
    end
    for _, items in pairs(d.drops) do
        local fromOthers = false
        if shared and type(items) == "table" then
            for _, v in pairs(items) do
                if v == "s" then fromOthers = true break end
            end
        end
        if not shared or fromOthers then nd = nd + 1 end
    end
    for _, spots in pairs(d.gather) do
        if type(spots) == "table" then
            if not shared then
                ng = ng + #spots
            else
                for _, spot in ipairs(spots) do
                    if type(spot) == "table" and spot.shared then ng = ng + 1 end
                end
            end
        end
    end
    return nq, nr, nd, ng
end
lib.Counts = counts

local function rosterLine()
    local age = roster.at and format(T("seconds"), floor(clock() - roster.at)) or "-"
    local unknown = 0
    for _, m in ipairs(roster.list) do
        if m.unknown then unknown = unknown + 1 end
    end

    local left, t = { server = 0, faction = 0, away = 0, noname = 0 }, clock()
    for key, why in pairs(roster.left) do
        if left[why] and (why ~= "away" or (unreachable[key] or 0) > t) then left[why] = left[why] + 1 end
    end
    return format(T("roster"), #roster.list, tostring(roster.raw or "-"), tostring(roster.channelCount or "-"),
        tostring(roster.display or "-"), age, whisperedCount) .. " " .. format(T("unknownFaction"), unknown)
        .. " " .. format(T("rosterLeft"), left.server, left.faction, left.away, left.noname)
end

lib.SHARE_TITLE = "BayzUI - Data Sharing"

function lib.DevMode()
    local loaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded
    if type(loaded) ~= "function" then return false end
    local ok, on = pcall(loaded, "BayzUI-DataDumper")
    if ok and on == true then return true end
    local ok2, on2 = pcall(loaded, "BayzUI-DevCheck")
    return ok2 and on2 == true
end

function lib.SetupSettings()
    local SHARE_TITLE = lib.SHARE_TITLE

    local C = {
        bg = { 0.071, 0.094, 0.122 }, bg2 = { 0.114, 0.157, 0.192 }, border = { 0.204, 0.298, 0.357 },
        text = { 0.929, 0.957, 0.969 }, muted = { 0.655, 0.725, 0.773 }, off = { 0.388, 0.447, 0.482 },
        accent = { 0.294, 0.784, 0.910 },
    }
    local WHITE = "Interface\\Buttons\\WHITE8X8"
    local LINE = { bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 }

    local ICON = "Interface\\AddOns\\" .. tostring(lib.owner) .. "\\Libs\\BayzUIShare\\Icon"
    local WIDTH, X = 440, 20
    local settingsUI = {}

    local function flatButton(parent, w, h, accent, onClick)
        local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
        b:SetSize(w, h)
        if b.SetBackdrop then b:SetBackdrop(LINE) end
        local label = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        label:SetPoint("CENTER", 0, 0)
        b.label = label
        local function look()
            if not b.SetBackdropColor then return end
            if accent then
                b:SetBackdropColor(0.14, 0.24, 0.30, 0.96)
                b:SetBackdropBorderColor(C.accent[1], C.accent[2], C.accent[3], 1)
                label:SetTextColor(1, 1, 1)
            else
                b:SetBackdropColor(C.bg2[1], C.bg2[2], C.bg2[3], 0.96)
                b:SetBackdropBorderColor(C.border[1], C.border[2], C.border[3], 1)
                label:SetTextColor(C.text[1], C.text[2], C.text[3])
            end
        end
        look()
        if ns.Skin then ns.Skin.Button(b, accent and "launch") end
        b:SetScript("OnEnter", function(self)
            if not self.SetBackdropColor then return end
            self:SetBackdropColor(0.18, 0.28, 0.35, 1)
            self:SetBackdropBorderColor(C.accent[1], C.accent[2], C.accent[3], 1)
        end)
        b:SetScript("OnLeave", look)
        b:SetScript("OnMouseDown", function() label:SetPoint("CENTER", 1, -1) end)
        b:SetScript("OnMouseUp", function() label:SetPoint("CENTER", 0, 0) end)
        function b:SetText(text) label:SetText(text or "") end
        function b:GetText() return label:GetText() end
        if onClick then b:SetScript("OnClick", onClick) end
        return b
    end

    local TIP_HOSTS = { "BayzUI-Tooltip", "BayzUI-MapFinder", "BayzUI-BestGear", "BayzUI-Professions",
        "BayzUI-Bags", "BayzUI-Quest", "BayzUI-Fishing", "BayzUI-Translator", "BayzUI-BuffDispel" }
    local MAP_HOSTS = { "BayzUI-MapFinder", "BayzUI-Quest", "BayzUI-DungeonGuide", "BayzUI-FlightMap", "BayzUI-Fishing" }
    local function anyLoaded(list)
        return function()
            for _, name in ipairs(list) do
                if lib.hosts and lib.hosts[name] then return true end
            end
            return false
        end
    end

    local function settingsChecks()
        return {
            { "setShare", "setShareTip", function() return lib.IsEnabled() end,
                function(on) lib.SetEnabled(on) end },
            { "setChannel", "setChannelTip", function() return lib.ChannelSelected() end,
                function(on) lib.SetEnabled(lib.IsEnabled(), on) end, function() return lib.IsEnabled() end },
            { "setTips", "setTipsTip", function() return lib.TooltipLinesOn() end,
                function(on) lib.SetTooltipLines(on) end, nil, anyLoaded(TIP_HOSTS) },
            { "setMap", "setMapTip", function() return lib.MapMarksOn() end,
                function(on) lib.SetMapMarks(on) end, nil, anyLoaded(MAP_HOSTS) },
            { "setShared", "setSharedTip", function() return settings().noSharedMarks ~= true end,
                function(on) lib.SetSharedMarks(on) end, function() return lib.MapMarksOn() end, anyLoaded(MAP_HOSTS) },
            { "setArrow", "setArrowTip", function() return lib.ArrowOn() end,
                function(on) lib.SetArrow(on) end, nil, function()
                    local arrow = _G.BayzUI_WaypointArrow
                    return type(arrow) == "table" and (tonumber(arrow.version) or 0) >= 5
                end },
            { "setMapArrow", "setMapArrowTip", function() return lib.MapArrowOn() end,
                function(on) lib.SetMapArrow(on) end, nil, function()
                    return lib.callbacks ~= nil and lib.callbacks["BayzUI-MapFinder-Arrow"] ~= nil
                end },
        }
    end

    function lib.RefreshSettings()
        local f = settingsUI.frame
        if not (f and f:IsShown()) then return end
        for _, row in ipairs(settingsUI.rows or {}) do
            local ok, on = pcall(row.spec[3])
            row.check:SetChecked(ok and on == true)

            local usable = true
            if row.spec[5] then
                local okUp, up = pcall(row.spec[5])
                usable = okUp and up == true
            end
            row.check:SetEnabled(usable)
            local c = usable and C.text or C.off
            row.label:SetTextColor(c[1], c[2], c[3])
            c = usable and C.muted or C.off
            row.help:SetTextColor(c[1], c[2], c[3])
        end
    end

    local function layout()
        local f = settingsUI.frame
        local y = -70
        for _, row in ipairs(settingsUI.rows) do
            local okShown, shown = true, true
            if row.spec[6] then okShown, shown = pcall(row.spec[6]) end
            if okShown and shown == false then
                row.check:Hide()
            else
                row.check:Show()
                local indent = row.spec[5] and 24 or 0
                local w = WIDTH - 2 * X - 28 - indent
                row.label:SetWidth(w)
                row.help:SetWidth(w)
                row.label:SetText(T(row.spec[1]))
                row.help:SetText(T(row.spec[2]))
                row.check:ClearAllPoints()
                row.check:SetPoint("TOPLEFT", f, "TOPLEFT", X - 4 + indent, y)
                local h = 5 + (row.label:GetStringHeight() or 14) + 3 + (row.help:GetStringHeight() or 12)
                y = y - max(26, h) - 12
            end
        end
        f:SetHeight(-y + 26)
    end

    local function buildSettings()
        if settingsUI.frame then return settingsUI.frame end
        local f = CreateFrame("Frame", "BayzUIShareSettings", UIParent, "BackdropTemplate")
        f:Hide()
        f:SetSize(WIDTH, 300)
        f:SetPoint("CENTER")

        f:SetFrameStrata("FULLSCREEN_DIALOG")
        f:SetToplevel(true)
        f:SetClampedToScreen(true)
        f:EnableMouse(true)
        f:SetMovable(true)
        if f.SetBackdrop then
            f:SetBackdrop(LINE)
            f:SetBackdropColor(C.bg[1], C.bg[2], C.bg[3], 0.97)
            f:SetBackdropBorderColor(C.border[1], C.border[2], C.border[3], 1)
            if ns.Skin then ns.Skin.Window(f) end
        end
        if type(UISpecialFrames) == "table" then table.insert(UISpecialFrames, "BayzUIShareSettings") end

        local top = CreateFrame("Frame", nil, f, "BackdropTemplate")
        top:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -1)
        top:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -1)
        top:SetHeight(56)
        if top.SetBackdrop then
            top:SetBackdrop({ bgFile = WHITE })
            top:SetBackdropColor(C.bg2[1], C.bg2[2], C.bg2[3], 0.96)
        end
        top:EnableMouse(true)
        top:RegisterForDrag("LeftButton")
        top:SetScript("OnDragStart", function() f:StartMoving() end)
        top:SetScript("OnDragStop", function() f:StopMovingOrSizing() end)
        local accentLine = top:CreateTexture(nil, "ARTWORK")
        accentLine:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.95)
        accentLine:SetPoint("BOTTOMLEFT", top, "BOTTOMLEFT", 0, 0)
        accentLine:SetPoint("BOTTOMRIGHT", top, "BOTTOMRIGHT", 0, 0)
        accentLine:SetHeight(2)
        if ns.Skin then ns.Skin.Header(top, accentLine) end
        local icon = top:CreateTexture(nil, "ARTWORK")
        icon:SetSize(28, 28)
        icon:SetPoint("TOPLEFT", 14, -14)
        icon:SetTexture(ICON)
        local heading = top:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        heading:SetPoint("TOPLEFT", 48, -11)
        heading:SetTextColor(C.accent[1], C.accent[2], C.accent[3])
        heading:SetText(SHARE_TITLE)
        local sub = top:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        sub:SetPoint("TOPLEFT", heading, "BOTTOMLEFT", 0, -3)
        sub:SetWidth(330)
        sub:SetJustifyH("LEFT")
        sub:SetTextColor(C.muted[1], C.muted[2], C.muted[3])
        settingsUI.sub = sub
        local close = flatButton(top, 24, 24, false, function() f:Hide() end)
        close:SetPoint("TOPRIGHT", top, "TOPRIGHT", -10, -10)
        close:SetFrameLevel((top:GetFrameLevel() or 1) + 3)
        close:SetText("X")

        settingsUI.rows = {}
        for i, spec in ipairs(settingsChecks()) do
            local check = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
            check:SetSize(24, 24)
            local label = check:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            label:SetPoint("TOPLEFT", check, "TOPRIGHT", 2, -5)
            label:SetJustifyH("LEFT")
            local help = check:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            help:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -3)
            help:SetJustifyH("LEFT")
            check:SetScript("OnClick", function(self)
                pcall(spec[4], self:GetChecked() and true or false)
                lib.RefreshSettings()
            end)
            settingsUI.rows[i] = { check = check, label = label, help = help, spec = spec }
        end

        local foot = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        foot:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -20, 10)
        foot:SetTextColor(C.muted[1], C.muted[2], C.muted[3])
        foot:SetText(SHARE_TITLE .. " · /bzshare")

        f:SetScript("OnShow", function()

            settingsUI.sub:SetText(T("setSub"))
            layout()
            lib.RefreshSettings()
        end)
        settingsUI.frame = f

        local pad = _G.BayzUI_GamePad
        if type(pad) == "table" and type(pad.RegisterWindow) == "function" then
            pcall(pad.RegisterWindow, f, { modal = true })
        end

        if type(pad) == "table" and type(pad.KeepOnScreen) == "function" then pcall(pad.KeepOnScreen, f) end
        return f
    end

    function lib.OpenSettings(toggle)
        local f = buildSettings()
        if toggle and f:IsShown() then
            f:Hide()
            return
        end
        f:Show()
    end

    function lib.RegisterSettings()
        local S = _G.Settings
        if lib.settingsCategory or type(S) ~= "table" or type(S.RegisterCanvasLayoutCategory) ~= "function"
            or type(S.RegisterAddOnCategory) ~= "function" then
            return
        end
        local panel = CreateFrame("Frame", "BayzUIShareOptionsPanel", UIParent)
        panel.name = SHARE_TITLE
        local icon = panel:CreateTexture(nil, "ARTWORK")
        icon:SetSize(32, 32)
        icon:SetPoint("TOPLEFT", 18, -18)
        icon:SetTexture(ICON)
        local heading = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
        heading:SetPoint("LEFT", icon, "RIGHT", 10, 0)
        heading:SetTextColor(C.accent[1], C.accent[2], C.accent[3])
        heading:SetText(SHARE_TITLE)
        local desc = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
        desc:SetPoint("TOPLEFT", icon, "BOTTOMLEFT", 0, -14)
        desc:SetWidth(520)
        desc:SetJustifyH("LEFT")
        local open = flatButton(panel, 220, 28, true, function() lib.OpenSettings() end)
        open:SetPoint("TOPLEFT", desc, "BOTTOMLEFT", 0, -18)
        local hint = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
        hint:SetPoint("TOPLEFT", open, "BOTTOMLEFT", 0, -14)
        hint:SetTextColor(C.muted[1], C.muted[2], C.muted[3])
        local function texts()
            desc:SetText(T("setIntro"))
            open:SetText(T("setOpen"))
            hint:SetText(T("setHint"))
            local look = rawget(_G, "BayzUILook")
            if type(look) == "table" and type(look.Entry) == "function" then
                pcall(function() look.Entry(panel, icon, heading, desc, open, hint, "/bzshare", T("setIntro")) end)
            end
        end
        open.bzLaunchTone = "launch"
        panel:SetScript("OnShow", texts)
        texts()
        local ok, category = pcall(S.RegisterCanvasLayoutCategory, panel, SHARE_TITLE)
        if ok and category then
            pcall(S.RegisterAddOnCategory, category)
            lib.settingsCategory = category
        end
    end
end
lib.SetupSettings()

function lib.Slash(msg)
    local raw = type(msg) == "string" and msg:gsub("^%s+", ""):gsub("%s+$", "") or ""
    msg = raw:lower()
    if msg == "channel retry" or msg == "채널 재시도" then
        if lib.UsesChannel() then lib.SetEnabled(true, true) end
        msg = "channel status"
    end
    if msg == "channel status" or msg == "채널 상태" or (msg == "status" or msg == "상태") and not lib.DevMode() then
        if not lib.IsEnabled() then say(T("off"))
        elseif not lib.UsesChannel() then say(T("channelOff") .. "  /bzshare channel on")
        elseif channelReady and channelNumber() then say(format(T("channelJoined"), channelNumber() or TARGET_SLOT, sharedChannel.name))
        elseif sharedChannel.occupied then say(T("channelSlotBusy"))
        elseif lib.ShareCombat() then say(T("channelCombat"))
        elseif placeFailures >= MAX_ATTEMPTS then
            say(T("sumChannelFailed") .. "  " .. (lib.stats.channelJoinNotice or T("channelJoinNoReply")) .. "  /bzshare channel retry")
        else say(T("channelRetry")) end
        return
    end
    if (msg == "" or msg == "window" or msg == "창") and (type(lib.devWindowToggleFn) == "function" or type(lib.devWindowFn) == "function") then
        lib.ToggleWindow()
        return
    end
    if not lib.DevMode() then

        if msg == "on" or msg == "off" then
            lib.SetEnabled(msg == "on")
        elseif msg == "channel on" or msg == "channel off" then
            lib.SetEnabled(lib.IsEnabled(), msg == "channel on")
        elseif msg == "tooltip on" or msg == "툴팁 켜기" then
            lib.SetTooltipLines(true)
        elseif msg == "tooltip off" or msg == "툴팁 끄기" then
            lib.SetTooltipLines(false)
        elseif msg == "tooltip" or msg == "툴팁" then
            lib.SetTooltipLines(not lib.TooltipLinesOn())
        elseif msg == "map on" or msg == "지도 켜기" then
            lib.SetMapMarks(true)
        elseif msg == "map off" or msg == "지도 끄기" then
            lib.SetMapMarks(false)
        elseif msg == "map" or msg == "지도" then
            lib.SetMapMarks(not lib.MapMarksOn())
        elseif msg == "map shared on" or msg == "지도 공유 켜기" then
            lib.SetSharedMarks(true)
        elseif msg == "map shared off" or msg == "지도 공유 끄기" then
            lib.SetSharedMarks(false)
        elseif msg == "arrow on" or msg == "화살표 켜기" then
            lib.SetArrow(true)
        elseif msg == "arrow off" or msg == "화살표 끄기" then
            lib.SetArrow(false)
        elseif msg == "arrow" or msg == "화살표" then
            lib.SetArrow(not lib.ArrowOn())
        elseif msg == "map arrow on" or msg == "지도 화살표 켜기" then
            lib.SetMapArrow(true)
        elseif msg == "map arrow off" or msg == "지도 화살표 끄기" then
            lib.SetMapArrow(false)
        elseif msg == "map arrow" or msg == "지도 화살표" then
            lib.SetMapArrow(not lib.MapArrowOn())
        else
            lib.OpenSettings(true)
            return
        end
        lib.RefreshSettings()
        return
    end

    if msg == "settings" or msg == "설정" then
        lib.OpenSettings(true)
    elseif (msg == "" or msg == "window" or msg == "창") and lib.ToggleWindow then
        lib.ToggleWindow()
    elseif msg == "ping" or msg:find("^ping%s") then
        lib.Ping((raw:match("^%S+%s+(.+)$")))
    elseif msg == "on" then
        lib.SetEnabled(true)
        say(T("on"))
    elseif msg == "off" then
        lib.SetEnabled(false)
        say(T("off"))
    elseif msg == "channel on" then
        lib.SetEnabled(true, true)
        say(T("channelOn"))
    elseif msg == "channel off" then
        lib.SetEnabled(lib.IsEnabled(), false)
        say(T("channelOff"))
    elseif msg == "tooltip" or msg == "tooltip on" or msg == "tooltip off"
        or msg == "툴팁" or msg == "툴팁 켜기" or msg == "툴팁 끄기" then
        local on = not lib.TooltipLinesOn()
        if msg == "tooltip on" or msg == "툴팁 켜기" then on = true
        elseif msg == "tooltip off" or msg == "툴팁 끄기" then on = false end
        lib.SetTooltipLines(on)
        say(on and T("tipLinesOn") or T("tipLinesOff"))
    elseif msg == "map" or msg == "map on" or msg == "map off"
        or msg == "지도" or msg == "지도 켜기" or msg == "지도 끄기" then
        local on = not lib.MapMarksOn()
        if msg == "map on" or msg == "지도 켜기" then on = true
        elseif msg == "map off" or msg == "지도 끄기" then on = false end
        lib.SetMapMarks(on)
        say(on and T("mapOn") or T("mapOff"))
    elseif msg == "map shared on" or msg == "map shared off" or msg == "지도 공유 켜기" or msg == "지도 공유 끄기" then
        local on = msg == "map shared on" or msg == "지도 공유 켜기"
        lib.SetSharedMarks(on)
        say(on and T("sharedMarksOn") or T("sharedMarksOff"))
    elseif msg == "arrow" or msg == "arrow on" or msg == "arrow off"
        or msg == "화살표" or msg == "화살표 켜기" or msg == "화살표 끄기" then
        local on = not lib.ArrowOn()
        if msg == "arrow on" or msg == "화살표 켜기" then on = true
        elseif msg == "arrow off" or msg == "화살표 끄기" then on = false end
        lib.SetArrow(on)
        say(on and T("arrowOn") or T("arrowOff"))
    elseif msg == "map arrow" or msg == "map arrow on" or msg == "map arrow off"
        or msg == "지도 화살표" or msg == "지도 화살표 켜기" or msg == "지도 화살표 끄기" then
        local on = not lib.MapArrowOn()
        if msg == "map arrow on" or msg == "지도 화살표 켜기" then on = true
        elseif msg == "map arrow off" or msg == "지도 화살표 끄기" then on = false end
        lib.SetMapArrow(on)
        say(on and T("mapArrowOn") or T("mapArrowOff"))
    elseif msg == "status" then
        local stats = lib.stats
        say(lib.IsEnabled() and T("on") or T("off"))
        if lib.IsEnabled() then say(lib.UsesChannel() and T("channelOn") or T("channelOff")) end
        if lib.UsesChannel() then
            local number = channelReady and channelNumber()
            if number then
                say(format(T("channelJoined"), number, sharedChannel.name))
            elseif (stats.channelJoinAttempt or 0) > 0 then
                say(format(T("channelJoinStatus"), sharedChannel.name, stats.channelJoinAttempt,
                    stats.channelJoinNotice or T("channelJoinNoReply")))
            end
        end
        say(lib.TooltipLinesOn() and T("tipLinesOn") or T("tipLinesOff"))
        say(lib.MapMarksOn() and T("mapOn") or T("mapOff"))
        if lib.MapMarksOn() then say(lib.SharedMarksOn() and T("sharedMarksOn") or T("sharedMarksOff")) end
        say(lib.ArrowOn() and T("arrowOn") or T("arrowOff"))
        say(lib.MapArrowOn() and T("mapArrowOn") or T("mapArrowOff"))
        say(format(T("status"), counts()))
        say(format(T("applied"), counts(true)))
        say(format(T("traffic"), stats.received, stats.players, stats.sent))
        say(format(T("lastSend"), tostring(stats.note or "-"), #targets()))
        local parts = {}
        for way, w in pairs(stats.via or {}) do parts[#parts + 1] = way .. " " .. w.players end
        if not (stats.via or {}).WHISPER then parts[#parts + 1] = "WHISPER 0" end
        if type(stats.unlisted) == "table" and stats.unlisted.players > 0 then
            parts[#parts + 1] = format(T("unlisted"), stats.unlisted.players)
        end
        say(format(T("via"), concat(parts, ", ")))
        parts = {}
        for way, r in pairs(stats.results or {}) do parts[#parts + 1] = way .. " " .. r end
        say(format(T("results"), #parts > 0 and concat(parts, ", ") or "-"))
        say(rosterLine())
        if (stats.notFound or 0) > 0 then
            say(format(T("notFound"), stats.notFound) .. " " .. concat(stats.notFoundNames or {}, ", "))
        end
        if lib.SyncStatus then say(lib.SyncStatus()) end

        local byVer = {}
        for _, p in pairs(activity.data().people) do
            if type(p) == "table" and p.ver and (tonumber(p.verAt) or 0) >= lib.sessionStart then
                byVer[p.ver] = (byVer[p.ver] or 0) + 1
            end
        end
        parts = {}
        for ver, n in pairs(byVer) do parts[#parts + 1] = verText(ver) .. " " .. n end
        table.sort(parts)
        say(format(T("versions"), #parts > 0 and concat(parts, ", ") or "-"))
    elseif msg == "roster" then
        requestRoster()
        say(rosterLine())
        if roster.why then say(format(T("noRoster"), tostring(roster.why))) end
        local names = {}
        for i, m in ipairs(roster.list) do
            if i > 20 then
                names[#names + 1] = "..."
                break
            end
            names[#names + 1] = m.name
        end
        if #names > 0 then say(format(T("rosterNames"), concat(names, ", "))) end
    else
        say(T("help"))
    end
end

do
local function setupDevHelpers()
    lib.KIND_ORDER = { "S", "E", "Q", "V", "I", "D", "O", "L", "M", "P", "Z", "N", "X", "R", "G", "F", "T", "B", "W", "U", "J", "K", "Y" }

    local function plain(v)
        if type(v) ~= "string" or isSecret(v) or v == "" then return nil end
        return v
    end

    local function itemName(id)
        id = tonumber(id) or 0
        local name = localItemName(id)
        if name then return name end
        return format(T("itemN"), id)
    end

    local function questName(id)
        id = tonumber(id) or 0
        if C_QuestLog and C_QuestLog.GetTitleForQuestID then
            local ok, n = pcall(C_QuestLog.GetTitleForQuestID, id)
            if ok and plain(n) then return n end
        end
        return format(T("questN"), id)
    end

    local function sourceName(src)
        local ok, n = pcall(lib.SourceName, src)
        if ok and plain(n) then return n end
        local id = tonumber(tostring(src):sub(2)) or 0
        return format(tostring(src):sub(1, 1) == "o" and T("objectN") or T("npcN"), id)
    end

    local function mapName(id)
        id = tonumber(id) or 0
        if C_Map and C_Map.GetMapInfo then
            local ok, info = pcall(C_Map.GetMapInfo, id)
            if ok and type(info) == "table" and plain(info.name) then return info.name end
        end
        return format(T("mapN"), id)
    end

    local function zoneName(id)
        id = tonumber(id) or 0
        if type(GetRealZoneText) == "function" then
            local ok, n = pcall(GetRealZoneText, id)
            if ok and plain(n) then return n end
        end
        return format(T("mapN"), id)
    end

    local CONTINENT_MAPS = { [0] = 1415, [1] = 1414, [530] = 1945, [571] = 113 }
    local ZONE_TYPE = Enum and Enum.UIMapType and Enum.UIMapType.Zone or 3
    local spotZones, spotZoneCount = {}, 0

    local function zoneAt(cont, x, y)
        local contMap = CONTINENT_MAPS[cont]
        if not (contMap and C_Map and C_Map.GetMapPosFromWorldPos and C_Map.GetMapInfoAtPosition
            and C_Map.GetMapInfo and CreateVector2D) then return nil end
        local ok, onMap, pos = pcall(C_Map.GetMapPosFromWorldPos, cont, CreateVector2D(x, y), contMap)
        if not ok or (onMap ~= nil and onMap ~= contMap) or type(pos) ~= "table" then return nil end
        local px, py = pos.x, pos.y
        if type(px) ~= "number" and type(pos.GetXY) == "function" then
            local okXY, a, b = pcall(pos.GetXY, pos)
            if okXY then px, py = a, b end
        end
        if type(px) ~= "number" or type(py) ~= "number" or isSecret(px) or isSecret(py)
            or px < 0 or px > 1 or py < 0 or py > 1 then return nil end
        local okAt, info = pcall(C_Map.GetMapInfoAtPosition, contMap, px, py)

        for _ = 1, 4 do
            if not okAt or type(info) ~= "table" or info.mapID == contMap then return nil end
            local kind = tonumber(info.mapType) or ZONE_TYPE
            if kind == ZONE_TYPE or info.parentMapID == contMap then return plain(info.name) end
            if kind < ZONE_TYPE or type(info.parentMapID) ~= "number" then return nil end
            okAt, info = pcall(C_Map.GetMapInfo, info.parentMapID)
        end
        return nil
    end

    local function spotZone(c, x, y)
        local key = tostring(c) .. "," .. tostring(x) .. "," .. tostring(y)
        local hit = spotZones[key]
        if hit ~= nil then return hit or nil end
        c, x, y = tonumber(c), tonumber(x), tonumber(y)
        local name
        if c and x and y then
            local ok, zone = pcall(zoneAt, c, x, y)
            name = ok and zone or nil
            if not name and not CONTINENT_MAPS[c] and type(GetRealZoneText) == "function" then
                local okZone, n = pcall(GetRealZoneText, c)
                if okZone then name = plain(n) end
            end
        end
        if spotZoneCount >= 2000 then spotZones, spotZoneCount = {}, 0 end
        spotZones[key] = name or false
        spotZoneCount = spotZoneCount + 1
        return name
    end

    local function withZone(text, c, x, y)
        local zone = spotZone(c, x, y)
        return zone and format(T("descIn"), text, zone) or text
    end

    local function describe(kind, body)

        if kind == "Y" then
            local k, rest = body:match("^%d(%u)(.+)$")
            if k then return describe(k, rest) end
            return body
        end

        local spec = lib.kinds[kind]
        if spec and type(spec.describe) == "function" then
            local ok, text = pcall(spec.describe, body)
            if ok and type(text) == "string" and text ~= "" then return text end
        end
        local _, rest = body:match("^(%a%a%u%u),(.+)$")
        if rest then body = rest end
        if kind == "E" or kind == "S" then
            local q, k, id = body:match("^(%d+),([no]),(%d+)")
            if q then return format(T(kind == "E" and "descEnd" or "descStart"), questName(q), sourceName(k .. id)) end
        elseif kind == "Q" then
            local npc, q = body:match("^(%d+),(%d+),")
            if npc then return format(T("descStart"), questName(q), sourceName("n" .. npc)) end
        elseif kind == "V" then
            local q, index = body:match("^(%d+),(%d+),")
            if q then return format(T("descSpot"), questName(q), tonumber(index) or 0) end
        elseif kind == "I" then
            local item, k, id = body:match("^(%d+),([no]),(%d+)")
            if item then return format(T("descFrom"), itemName(item), sourceName(k .. id)) end
        elseif kind == "D" then
            local id, name = body:match("^(%d+),(.+)$")
            if id then return format(T("descFrom"), name, sourceName("n" .. id)) end
        elseif kind == "O" then
            local id, name = body:match("^(%d+),[^,]*,[^,]*,[^,]*,(.+)$")
            if id then return format(T("descFrom"), name, sourceName("o" .. id)) end
        elseif kind == "L" then
            local src, item = body:match("^([no]%d+),(%d+)$")
            if src then return format(T("descFrom"), itemName(item), sourceName(src)) end
        elseif kind == "G" then
            local id, c, x, y = body:match("^(%d+),(%d+),(%-?[%d%.]+),(%-?[%d%.]+)$")
            if id then return withZone(sourceName("o" .. id), c, x, y) end
            id = body:match("^(%d+),")
            if id then return sourceName("o" .. id) end
        elseif kind == "R" then
            local npc, map, age = body:match("^(%d+),(%d+),[^,]*,[^,]*,(%d+)$")
            if npc then return format(T("descRare"), sourceName("n" .. npc), mapName(map), ago(now() - tonumber(age))) end
        elseif kind == "M" then
            local npc, items = body:match("^(%d+),(.+)$")
            if npc then
                local n = 0
                for _ in items:gmatch("[^%.]+") do n = n + 1 end
                return format(T("descShop"), sourceName("n" .. npc), n)
            end
        elseif kind == "Z" then
            local npc, map = body:match("^(%d+),(%d+)$")
            if npc then return format(T("descIn"), sourceName("n" .. npc), zoneName(map)) end
        elseif kind == "N" then
            local npc, c, x, y, flags = body:match("^(%d+),([^,]*),([^,]*),([^,]*),?(%d*)$")
            if npc then
                local name = sourceName("n" .. npc)
                if flags == "0" then name = format(T("descMob"), name) end
                return withZone(name, c, x, y)
            end
        elseif kind == "F" then
            local map, item, count = body:match("^(%d+),%d+,%d+,(%d+),(%d+)$")
            if map then return format(T("descFish"), mapName(map), itemName(item), tonumber(count) or 0) end
        elseif kind == "T" then
            local secs, route = body:match("^(%d+),(.+)$")
            if secs then
                secs = tonumber(secs) or 0
                return format(T("descFlight"), (route:gsub("~", " > ")), floor(secs / 60), secs % 60)
            end
        elseif kind == "B" then
            local npc, area = body:match("^(%d+),%d+,%d+,(.+)$")
            if npc then return format(T("descIn"), sourceName("n" .. npc), area) end
        elseif kind == "W" then
            local q, r, c = body:match("^(%d+),([%w%.]*),([%w%.]*)$")
            if q then
                local function count(list)
                    local n = 0
                    for _ in list:gmatch("[^%.]+") do n = n + 1 end
                    return n
                end
                return format(T("descRewards"), questName(q), count(r), count(c))
            end
        elseif kind == "U" then
            local npc, list = body:match("^(%d+),([%w%.]+)$")
            if npc then
                local n = 0
                for _ in list:gmatch("[^%.]+") do n = n + 1 end
                return format(T("descTeaches"), sourceName("n" .. npc), n)
            end
        elseif kind == "J" then
            local id, name = body:match("^(%d+),(.+)$")
            if id then return format(T("descIn"), format(T("objectN"), tonumber(id) or 0), name) end
        end
        return body
    end

    lib.DescribeRecord = describe

    local ownCache, ownAt = nil, -100
    function lib.OwnCounts()
        if ownCache and clock() - ownAt < 15 then return ownCache end
        local counts = {}
        local ok, recs = pcall(collect)
        if ok and type(recs) == "table" then
            for _, r in ipairs(recs) do
                if type(r) == "table" and r.kind then counts[r.kind] = (counts[r.kind] or 0) + 1 end
            end
        end
        ownCache, ownAt = counts, clock()
        return counts
    end

    local usedCache, usedAt = nil, -100
    function lib.UsedCounts()
        if usedCache and clock() - usedAt < 15 then return usedCache end
        local c = {}
        local function add(code, n) if n and n > 0 then c[code] = (c[code] or 0) + n end end
        local d = lib.Data()
        local q = type(d.quest) == "table" and d.quest or {}
        local function tbl(v) return type(v) == "table" and v or {} end
        for code, key in pairs({ E = "questEnders", S = "questGivers" }) do
            local n = 0
            for _, v in pairs(tbl(q[key])) do
                if type(v) == "table" and v.shared then n = n + 1 end
            end
            for _, alts in pairs(tbl(q[key .. "Alt"])) do
                for _ in pairs(tbl(alts)) do n = n + 1 end
            end
            add(code, n)
        end
        local n = 0
        for _, objectives in pairs(tbl(q.questEventShared)) do
            for _, list in pairs(tbl(objectives)) do n = n + #tbl(list) end
        end
        add("V", n)

        local function dropFacts(t)
            local byNpc, byObject = 0, 0
            for _, row in pairs(tbl(t)) do
                for _, v in pairs(tbl(row)) do
                    if v == "s" then
                        byNpc = byNpc + 1
                    elseif type(v) == "table" and v.shared then
                        byObject = byObject + 1 + #tbl(v.more)
                    end
                end
            end
            return byNpc, byObject
        end
        local itemNpc, itemObject = dropFacts(q.questDropItems)
        local nameNpc, nameObject = dropFacts(q.questDropSources)
        add("I", itemNpc + itemObject)
        add("D", nameNpc)
        add("O", nameObject)
        n = 0
        for _, items in pairs(tbl(d.drops)) do
            for _, v in pairs(tbl(items)) do if v == "s" then n = n + 1 end end
        end
        add("L", n)
        n = 0
        for _, spots in pairs(tbl(d.gather)) do
            for _, sp in ipairs(tbl(spots)) do if type(sp) == "table" and sp.shared then n = n + 1 end end
        end
        add("G", n)
        n = 0
        for _, v in pairs(tbl(d.rare)) do if type(v) == "table" and v.shared then n = n + 1 end end
        add("R", n)

        for _, code in ipairs({ "M", "P", "Z", "W", "U", "J" }) do
            local m = 0
            for _, row in pairs(tbl(tbl(d.ext)[code])) do
                local got = type(row) == "table" and row.got
                if type(got) == "table" then
                    for _, ok in pairs(got) do if ok then m = m + 1 end end
                elseif got ~= nil and got ~= false then
                    m = m + 1
                end
            end
            add(code, m)
        end
        for code, spec in pairs(lib.kinds) do
            if c[code] == nil and type(spec) == "table" and type(spec.used) == "function" then
                local ok, v = pcall(spec.used)
                if ok and type(v) == "number" and v == v and v > 0 then c[code] = floor(v) end
            end
        end
        usedCache, usedAt = c, clock()
        return c
    end

    function lib.RegisterDevWindow(fn, toggleFn)
        if type(fn) == "function" then
            lib.devWindowFn = fn
            lib.devWindowToggleFn = type(toggleFn) == "function" and toggleFn or fn
            lib.devWindowHandle = nil
            return true
        elseif type(fn) == "table" then
            local mt = getmetatable(fn)
            local openFn = (type(fn.Open) == "function" and fn.Open)
                or (type(fn.open) == "function" and fn.open)
                or (mt and type(mt.__call) == "function" and function(tab) return fn(tab) end)
            local togFn = (type(fn.Toggle) == "function" and fn.Toggle)
                or (type(fn.toggle) == "function" and fn.toggle)
                or openFn
            if openFn then
                lib.devWindowHandle = fn
                lib.devWindowFn = openFn
                lib.devWindowToggleFn = togFn
                return true
            end
        end
        lib.devWindowFn, lib.devWindowToggleFn, lib.devWindowHandle = nil, nil, nil
        return false
    end

    local function printCompactStatus()
        local st = lib.ChannelStatus()
        local nq, nr, nd, ng = counts()
        local chText
        if not lib.IsEnabled() then
            chText = T("off")
        elseif not lib.UsesChannel() then
            chText = T("sumNoChannel")
        elseif st.ready and st.slot then
            chText = format(T("channelJoined"), st.slot, st.name)
        elseif st.occupied then
            chText = T("channelSlotBusy")
        elseif st.deferred then
            chText = T("channelCombat")
        else
            chText = T(st.failed and "sumChannelFailed" or "sumChannelWait")
        end
        say(format("%s | %s | %s",
            lib.IsEnabled() and T("sumOn") or T("sumOff"),
            chText,
            format(T("status"), nq, nr, nd, ng)))
    end

    function lib.ToggleWindow(tab)
        local fn = lib.devWindowToggleFn or lib.devWindowFn
        if type(fn) == "function" then
            local ok, err = pcall(fn, tab)
            if ok then return true end
            if geterrorhandler then pcall(geterrorhandler(), err) end
        end
        if not lib.DevMode() then
            lib.OpenSettings(true)
            return false
        end
        printCompactStatus()
        return false
    end

    function lib.OpenWindow(tab)
        if type(lib.devWindowFn) == "function" then
            local ok, err = pcall(lib.devWindowFn, tab)
            if ok then return true end
            if geterrorhandler then pcall(geterrorhandler(), err) end
        end
        if not lib.DevMode() then
            lib.OpenSettings(false)
            return false
        end
        printCompactStatus()
        return false
    end
end
setupDevHelpers()
end

do
local function setupTooltips()
local TIP_SOURCES = 3
local TIP_SOURCES_SHIFT = 10
local NAMES_PER_LINE = 3
local COMMON_DROP = 20

local function tipLimit(shift)
    if shift == nil then shift = IsShiftKeyDown and IsShiftKeyDown() end
    return shift and TIP_SOURCES_SHIFT or TIP_SOURCES
end

local function ownTooltip(tip)
    return tip == _G.GameTooltip or tip == _G.ItemRefTooltip
end

local function tagText()
    if lib.hosts and lib.hosts["BayzUI-Tooltip"] then return "BayzUI - Tooltip" end
    return lib.SHARE_TITLE
end

local function addTag(tip)

    local attribute = _G.BayzUITooltipAttribute
    if lib.hosts and lib.hosts["BayzUI-Tooltip"] and type(attribute) == "function" then
        if pcall(attribute, tip) then
            if tip.Show then pcall(tip.Show, tip) end
            return
        end
    end
    tip:AddDoubleLine(" ", tagText(), 0, 0, 0, 0.5, 0.5, 0.5)
    local sizer = _G.BayzUITooltipTagSizer
    if sizer and sizer.Refit then pcall(sizer.Refit, tip) end
    if tip.Show then pcall(tip.Show, tip) end
end

local function namesText(names, total)
    local lines = {}
    for i = 1, #names, NAMES_PER_LINE do
        local part = {}
        for j = i, math.min(i + NAMES_PER_LINE - 1, #names) do part[#part + 1] = names[j] end
        lines[#lines + 1] = concat(part, ", ")
    end
    if #lines == 0 then return nil, nil end
    if total > #names then
        lines[#lines] = lines[#lines] .. " (" .. format(T("andMore"), total - #names) .. ")"
    end
    local first = table.remove(lines, 1)
    return first, (#lines > 0) and lines or nil
end

function lib.DropText(itemID, shift, checkpoint)
    itemID = safeNum(itemID)
    local index = itemID and lib.Lookup("drops")
    local list = index and index[itemID]
    if not list or #list == 0 then return nil end

    local mine, limit = lib.Data().drops, tipLimit(shift)
    local earlyExit = (limit == TIP_SOURCES)
    local names, seen, total, shared = {}, {}, 0, 0
    for i, src in ipairs(list) do
        local name = lib.SourceName(src)
        if name and not seen[name] then
            seen[name] = true
            total = total + 1
            local record = mine[src]
            if type(record) == "table" and record[itemID] == "s" then shared = shared + 1 end
            if #names < limit then names[#names + 1] = name end
            if earlyExit and total >= COMMON_DROP then break end
        end
        if checkpoint and i % 16 == 0 then checkpoint() end
    end
    if #names == 0 then return nil end

    local mark = shared > 0 and (" |cff8398A6" .. format(T("fromOthers"), shared) .. "|r") or ""

    if total >= COMMON_DROP and limit == TIP_SOURCES then
        return format(T("manyDrops"), total) .. " · Shift" .. mark, nil
    end
    local first, more = namesText(names, total)
    if first then first = first .. mark end
    return first, more
end

local RECIPE_CLASS = (Enum and Enum.ItemClass and Enum.ItemClass.Recipe) or 9

local function normName(text)
    if type(text) ~= "string" or text == "" or isSecret(text) then return nil end
    return (text:lower():gsub("^%s+", ""):gsub("%s+$", ""))
end

lib.DefineLookup("scrolls", {
    on = { drops = true, vendors = true },

    build = function()
        local ids = {}
        local function addID(id) if type(id) == "number" and id > 0 then ids[id] = true end end

        local function rowsOf(t)
            local rows = {}
            for _, row in pairs(t) do rows[#rows + 1] = row end
            return rows
        end
        for _, row in ipairs(rowsOf(lib.Store("M"))) do
            if type(row) == "table" then
                for _, id in ipairs(type(row.own) == "table" and row.own or {}) do addID(id) end
                for id, ok in pairs(type(row.got) == "table" and row.got or {}) do if ok == true then addID(id) end end
            end
            lib.Pause()
        end
        for _, items in ipairs(rowsOf(lib.Data().drops)) do
            for id in pairs(type(items) == "table" and items or {}) do addID(id) end
            lib.Pause()
        end
        for _, kind in ipairs({ "vendors", "drops" }) do
            for _, items in pairs(lib.Seed(kind) or {}) do
                for _, id in ipairs(type(items) == "table" and items or {}) do addID(id) end
                lib.Pause()
            end
        end
        local list = {}
        for id in pairs(ids) do list[#list + 1] = id end
        lib.Pause(32)
        local index, missing = {}, false
        local getInstant = (C_Item and C_Item.GetItemInfoInstant) or _G.GetItemInfoInstant
        local getName = localItemName
        if type(getInstant) ~= "function" then return { index = index } end
        for _, id in ipairs(list) do
            local okInfo, _, _, _, _, _, classID = pcall(getInstant, id)
            if okInfo and not isSecret(classID) and classID == RECIPE_CLASS then
                local okName, name = false, nil
                if getName then okName, name = pcall(getName, id) end
                if okName and type(name) == "string" and not isSecret(name) then
                    local key = normName(name:match("^[^:]+:%s*(.+)$") or name:match("：%s*(.+)$"))
                    if key then
                        index[key] = index[key] or {}
                        table.insert(index[key], id)
                    end
                else
                    missing = true
                end
            end
            lib.Pause()
        end
        return { index = index, missing = missing }
    end,
})

function lib.RecipeSourceLines(...)
    return lib.RecipeLinesFor(nil, nil, ...)
end

function lib.RecipeLinesFor(shift, checkpoint, ...)
    local out = {}
    if not lib.ShowsTooltips() then return out end
    local built = lib.Lookup("scrolls")
    local scrollIndex = built and built.index or {}
    local scrolls, seen = {}, {}
    for i = 1, select("#", ...) do
        for _, id in ipairs(scrollIndex[normName((select(i, ...)))] or {}) do
            if not seen[id] then
                seen[id] = true
                scrolls[#scrolls + 1] = id
            end
        end
    end
    local soldText, soldMore, dropText, dropMore
    for _, id in ipairs(scrolls) do
        if not soldText then soldText, soldMore = lib.VendorText(id, shift, checkpoint) end
        if not dropText then dropText, dropMore = lib.DropText(id, shift, checkpoint) end
        if soldText and dropText then break end
    end
    if soldText then out[#out + 1] = { T("soldBy"), soldText, soldMore } end
    if dropText then out[#out + 1] = { T("droppedBy"), dropText, dropMore } end
    return out
end

function lib.ItemSourceLines(itemID, shift, checkpoint)
    local out = {}
    itemID = tonumber(itemID)
    if not itemID or not lib.ShowsTooltips() then return out end
    local sold, soldMore = lib.VendorText(itemID, shift, checkpoint)
    if sold then out[#out + 1] = { T("soldBy"), sold, soldMore } end
    local dropped, droppedMore = lib.DropText(itemID, shift, checkpoint)
    if dropped then out[#out + 1] = { T("droppedBy"), dropped, droppedMore } end
    return out
end

function lib.OnItemTooltip(tip, data)
    if not (ownTooltip(tip) and lib.ShowsTooltips()) or type(data) ~= "table" then return end

    if lib.itemLinesBy and lib.hosts and lib.hosts[lib.itemLinesBy] then return end
    local itemID = data.id
    if isSecret(itemID) or type(itemID) ~= "number" then return end
    local added = lib.AddVendorLine(tip, itemID)
    local dropped, droppedMore = lib.DropText(itemID)
    if dropped then
        tip:AddLine(T("droppedBy") .. ": " .. dropped, 0.6, 0.8, 1, true)
        for _, line in ipairs(droppedMore or {}) do tip:AddLine("    " .. line, 0.6, 0.8, 1, true) end
        added = true
    end
    if added then addTag(tip) end
end

lib.DefineLookup("npcSpots", {
    input = function()
        local data = _G.BayzUIMapFinderData
        return type(data) == "table" and data or nil
    end,
    build = function()
        local map = _G.BayzUIMapFinderAPI
        local entities = map and map.EntityIndex and map.EntityIndex()
        if entities and entities.npc then return entities.npc end
        local index = {}
        local data = _G.BayzUIMapFinderData
        if type(data) ~= "table" then return index end
        for i = 1, #data do
            local e = data[i]
            if type(e) == "table" and e.kind == "npc" and type(e.id) == "number" and not index[e.id] then
                index[e.id] = e
            end
            lib.Pause(0.25)
        end
        return index
    end,
})

local function npcSpots(npcID)
    local index = lib.Lookup("npcSpots")
    local e = index and index[npcID]
    return e and type(e.spawns) == "table" and e.spawns or nil
end

local function distanceTo(here, npcID)
    if not here then return nil end
    local best
    for _, sp in ipairs(npcSpots(npcID) or {}) do
        if type(sp) == "table" and sp[1] == here[1] and type(sp[2]) == "number" and type(sp[3]) == "number" then
            local dx, dy = sp[2] - here[2], sp[3] - here[3]
            local d = dx * dx + dy * dy
            if not best or d < best then best = d end
        end
    end
    return best
end

function lib.VendorText(itemID, shift, checkpoint)
    itemID = safeNum(itemID)
    local list = itemID and lib.GetVendors(itemID)
    if not list or #list == 0 then return nil end
    local limit = tipLimit(shift)
    local earlyExit = (limit == TIP_SOURCES)
    local names, distances, seen, shared, total = {}, {}, {}, 0, 0
    local here = #list > limit and playerSpot() or nil
    local others = lib.vendorsFromOthers and lib.vendorsFromOthers[itemID]
    for i, npcID in ipairs(list) do
        local name = lib.SourceName("n" .. npcID)
        if name and not seen[name] then
            seen[name] = true
            total = total + 1
            if others and others[npcID] then shared = shared + 1 end
            if earlyExit and total >= COMMON_DROP then break end
            if limit > TIP_SOURCES or total < COMMON_DROP then
                local d = distanceTo(here, npcID) or math.huge
                local pos = #names + 1
                while pos > 1 and d < distances[pos - 1] do
                    if pos <= limit then
                        names[pos], distances[pos] = names[pos - 1], distances[pos - 1]
                    end
                    pos = pos - 1
                end
                if pos <= limit then names[pos], distances[pos] = name, d end
            end
        end
        if checkpoint and i % 16 == 0 then checkpoint() end
    end
    if total == 0 then return nil end
    local mark = shared > 0 and (" |cff8398A6" .. format(T("fromOthers"), shared) .. "|r") or ""
    if total >= COMMON_DROP and limit == TIP_SOURCES then
        return format(T("manyVendors"), total) .. " · Shift" .. mark, nil
    end
    local first, more = namesText(names, total)
    if first then first = first .. mark end
    return first, more
end

function lib.AddVendorLine(tip, itemID)
    local text, more = lib.VendorText(itemID)
    if not text then return false end
    tip:AddLine(T("soldBy") .. ": " .. text, 0.68, 0.89, 0.42, true)
    for _, line in ipairs(more or {}) do tip:AddLine("    " .. line, 0.68, 0.89, 0.42, true) end
    return true
end

function lib.OnUnitTooltip(tip, data)
    if not (ownTooltip(tip) and lib.ShowsTooltips("unit")) or type(data) ~= "table" then return end
    local guid = data.guid
    if isSecret(guid) then return end
    local src, id = guidSource(guid)
    if not src or src:sub(1, 1) ~= "n" then return end
    local r = lib.GetRare(id)
    if not r or now() - (r.t or 0) < 30 then return end
    tip:AddLine(format(r.shared and T("seenShared") or T("seen"), ago(r.t)), 0.6, 0.8, 1)
    addTag(tip)
end
end
setupTooltips()
end

do
local function setupLiveLane()
    local EPHEM_MAX_BODY = 235
    local EPHEM_SENDER_LIMIT = 40
    local EPHEM_KIND_DEFAULT_LIMIT = 12
    local MARKET_TTL = 24 * 3600
    local MARKET_MAX_ITEMS = 1000
    local MARKET_MAX_REPORTERS = 20
    local MARKET_MIN_REPORTERS = 3
    local LIVE_RARE_TTL = 3 * 3600
    local LIVE_RARE_MAX = 200
    local LIVE_RECIPE_TTL = 30 * 86400
    local LIVE_RECIPE_MAX = 500
    local LIVE_NODE_TTL = 15 * 60
    local LIVE_NODE_MAX_MAP = 60
    local LIVE_VENDOR_TTL = 30 * 60
    local LIVE_VENDOR_MAX = 300
    local LIVE_WB_TTL = 2 * 3600
    local WB_COOLDOWNS = { ONY = 6 * 3600, NEF = 8 * 3600, REND = 3 * 3600, ZG = 0 }

    lib.ephemeral = lib.ephemeral or {}
    lib.live = lib.live or { R = {}, H = {}, V = {}, W = {} }
    lib.live.R = lib.live.R or {}
    lib.live.H = lib.live.H or {}
    lib.live.V = lib.live.V or {}
    lib.live.W = lib.live.W or {}
    lib.liveStats = lib.liveStats or { sent = 0, received = 0, accepted = 0, dropped = 0, byKind = {} }
    lib.liveStats.byKind = lib.liveStats.byKind or {}

    local currentLayer = 0
    local ephemSenderWindow = newRecentCache(60, 2048, true)
    local ephemKindWindow = newRecentCache(60, 4096, true)
    local lastSentByKind = {}
    local dedupSent = {}

    local function allowEphem(cache, key, limit)
        local row = cache(key, newCounter)
        if not row then return false end
        if row.n >= limit then return false end
        row.n = row.n + 1
        return true
    end

    local function kindStats(code)
        local row = lib.liveStats.byKind[code]
        if not row then
            row = { sent = 0, received = 0, accepted = 0, dropped = 0 }
            lib.liveStats.byKind[code] = row
        end
        return row
    end

    local function ownHash()
        isMe("")
        return senderHash(playerWithSurname or playerName or "me")
    end

    function lib.CurrentLayer()
        return currentLayer
    end

    function lib.SetCurrentLayer(layerID)
        local n = intIn(layerID, 0, 9999999)
        if n then currentLayer = n end
        return currentLayer
    end

    function lib.RegisterEphemeral(code, spec)
        if type(code) ~= "string" or not code:match("^%u$") or type(spec) ~= "table" then return false end
        lib.ephemeral[code] = spec
        return true
    end

    function lib.SendEphemeral(code, body, opts)
        if not lib.IsEnabled() or lib.ShareCombat() then return false, "busy" end
        if type(code) ~= "string" or not code:match("^%u$") then return false, "bad code" end
        if type(body) ~= "string" or body == "" or #body > EPHEM_MAX_BODY or isSecret(body) then return false, "bad body" end
        if body:find("[\1-\31\127|]") or body:find("\0", 1, true) then return false, "bad chars" end
        opts = type(opts) == "table" and opts or nil
        local spec = lib.ephemeral[code]
        local t = clock()
        local minGap = (spec and tonumber(spec.sendInterval)) or 1
        if not (opts and opts.force) and t - (lastSentByKind[code] or -100) < minGap then
            return false, "cooldown"
        end
        local ways = {}
        if opts and type(opts.way) == "string" then
            if opts.way == "CHANNEL" then
                local ch = opts.target or channelNumber()
                if ch and ch >= sharedChannel.slot and lib.UsesChannel() then
                    ways[1] = { "CHANNEL", ch }
                end
            else
                ways[1] = { opts.way, opts.target }
            end
        else
            local ch = channelReady and lib.UsesChannel() and channelNumber()
            if ch then
                ways[#ways + 1] = { "CHANNEL", ch }
                if opts and opts.alsoGuild and IsInGuild and IsInGuild() then
                    ways[#ways + 1] = { "GUILD" }
                end
            elseif IsInGuild and IsInGuild() and not (opts and opts.channelOnly) then
                ways[#ways + 1] = { "GUILD" }
            end
        end
        if #ways == 0 then return false, "no target" end
        local msg = "4E|" .. code .. "|" .. body
        local anySent, lastWhy = false, "failed"
        for _, w in ipairs(ways) do
            local ok, why = lib.SendAddonThrottled(PREFIX, msg, w[1], w[2])
            if ok then
                anySent = true
            else
                lastWhy = why or lastWhy
            end
        end
        if anySent then
            lastSentByKind[code] = t
            lib.liveStats.sent = (lib.liveStats.sent or 0) + 1
            local ks = kindStats(code)
            ks.sent = ks.sent + 1
            return true
        end
        return false, lastWhy
    end

    function lib.OnEphemeralMessage(text, way, sender)
        if not lib.IsEnabled() or type(text) ~= "string" or type(sender) ~= "string" then return end
        local code, body = text:match("^4E|(%u)|(.+)$")
        if not code or not body or #body > EPHEM_MAX_BODY or body:find("[\1-\31\127|]") or body:find("\0", 1, true) then
            lib.liveStats.dropped = (lib.liveStats.dropped or 0) + 1
            return
        end
        local ks = kindStats(code)
        lib.liveStats.received = (lib.liveStats.received or 0) + 1
        ks.received = ks.received + 1
        local spec = lib.ephemeral[code]
        if type(spec) ~= "table" or type(spec.receive) ~= "function" then
            lib.liveStats.dropped = (lib.liveStats.dropped or 0) + 1
            ks.dropped = ks.dropped + 1
            return
        end
        local hash = senderHash(sender)
        if not allowEphem(ephemSenderWindow, hash, EPHEM_SENDER_LIMIT)
            or not allowEphem(ephemKindWindow, hash .. ":" .. code, tonumber(spec.rateLimit) or EPHEM_KIND_DEFAULT_LIMIT) then
            lib.liveStats.dropped = (lib.liveStats.dropped or 0) + 1
            ks.dropped = ks.dropped + 1
            return
        end
        local ok, accepted = pcall(spec.receive, body, hash, way, sender)
        if ok and accepted then
            lib.liveStats.accepted = (lib.liveStats.accepted or 0) + 1
            ks.accepted = ks.accepted + 1
        else
            lib.liveStats.dropped = (lib.liveStats.dropped or 0) + 1
            ks.dropped = ks.dropped + 1
        end
        flushChanged()
    end

    -- Helper for compact persistent liveCache (only A and C)
    local function liveCache()
        local d = lib.Data()
        if type(d.liveCache) ~= "table" then d.liveCache = {} end
        return d.liveCache
    end

    -- ---- Engine A: AH Market Price Snapshots (realm+faction scoped, TTL 24h) ----
    local function marketScope()
        local realm = safeRealm(GetNormalizedRealmName)
        if realm == "" then realm = safeRealm(GetRealmName) end
        if realm == "" then realm = "Unknown" end
        return realm .. ":" .. (lib.MySide() or "N")
    end

    local function marketStore(create)
        local c = lib.Data().liveCache
        local a = type(c) == "table" and c.A or nil
        local scope = marketScope()
        if type(a) ~= "table" or type(a[scope]) ~= "table" then
            if not create then return nil end
            c = liveCache()
            if type(c.A) ~= "table" then c.A = {} end
            if type(c.A[scope]) ~= "table" then c.A[scope] = {} end
            return c.A[scope]
        end
        return a[scope]
    end

    local function medianOf(sorted)
        local n = #sorted
        if n == 0 then return nil end
        if n % 2 == 1 then return sorted[floor(n / 2) + 1] end
        return floor((sorted[n / 2] + sorted[n / 2 + 1]) / 2)
    end

    local function computeMarketSummary(rec, t)
        if type(rec) ~= "table" or type(rec.s) ~= "table" then return nil end
        local quotes = {}
        for h, q in pairs(rec.s) do
            if type(q) ~= "table" or t - (tonumber(q.t) or 0) > MARKET_TTL
                or type(q.p) ~= "number" or q.p <= 0 then
                rec.s[h] = nil
            else
                quotes[#quotes + 1] = q
            end
        end
        if #quotes < MARKET_MIN_REPORTERS then return nil end
        local prices = {}
        for i = 1, #quotes do prices[i] = quotes[i].p end
        table.sort(prices)
        local rawMed = medianOf(prices)
        if not rawMed or rawMed <= 0 then return nil end
        local lo, hi = rawMed * 0.3, rawMed * 3.0
        local inPrices, inQtys, latestAt = {}, {}, 0
        for i = 1, #quotes do
            local q = quotes[i]
            if q.p >= lo and q.p <= hi then
                inPrices[#inPrices + 1] = q.p
                inQtys[#inQtys + 1] = tonumber(q.q) or 1
                if q.t > latestAt then latestAt = q.t end
            end
        end
        if #inPrices < MARKET_MIN_REPORTERS then return nil end
        table.sort(inPrices)
        table.sort(inQtys)
        return {
            unit = medianOf(inPrices),
            reporters = #inPrices,
            updatedAt = latestAt,
            qty = medianOf(inQtys) or 1,
        }
    end

    local function recordMarketQuote(itemID, copper, qty, hash, t)
        local store = marketStore(true)
        local rec = store[itemID]
        if type(rec) ~= "table" then
            local n, oldID, oldT = 0, nil, HUGE
            for k, v in pairs(store) do
                n = n + 1
                local vt = type(v) == "table" and tonumber(v.t) or 0
                if vt < oldT then oldID, oldT = k, vt end
            end
            if n >= MARKET_MAX_ITEMS and oldID then store[oldID] = nil end
            rec = { s = {}, t = t }
            store[itemID] = rec
        end
        if type(rec.s) ~= "table" then rec.s = {} end
        if not rec.s[hash] then
            local cnt, oldH, oldT = 0, nil, HUGE
            for h, q in pairs(rec.s) do
                cnt = cnt + 1
                local qt = type(q) == "table" and tonumber(q.t) or 0
                if qt < oldT then oldH, oldT = h, qt end
            end
            if cnt >= MARKET_MAX_REPORTERS and oldH then rec.s[oldH] = nil end
        end
        rec.s[hash] = { p = copper, q = qty, t = t }
        rec.t = t
        return true
    end

    function lib.ReportMarketSnapshot(entries)
        if type(entries) ~= "table" or not lib.IsEnabled() then return false end
        local side = lib.MySide() or "N"
        local t = now()
        local meH = ownHash()
        local parts, batches, head = {}, {}, side .. ","
        local size = #head
        local accepted = 0
        for i = 1, #entries do
            local e = entries[i]
            if type(e) == "table" then
                local itemID = intIn(e.itemID or e.id or e[1], 1, 10000000)
                local copper = intIn(e.unit or e.copper or e.price or e[2], 1, 999999999)
                local qty = intIn(e.qty or e.count or e[3] or 1, 1, 999999)
                if itemID and copper and qty then
                    recordMarketQuote(itemID, copper, qty, meH, t)
                    accepted = accepted + 1
                    local token = b36(itemID) .. ":" .. b36(copper) .. ":" .. b36(qty)
                    if size + #token + 1 > EPHEM_MAX_BODY then
                        if #parts > 0 then batches[#batches + 1] = head .. concat(parts, ";") end
                        parts, size = {}, #head
                    end
                    parts[#parts + 1] = token
                    size = size + #token + 1
                end
            end
        end
        if #parts > 0 then batches[#batches + 1] = head .. concat(parts, ";") end
        if accepted > 0 then changed("market") end
        local sent = 0
        local maxBatches = min(#batches, 6)
        for i = 1, maxBatches do
            local payload = batches[i]
            if i == 1 then
                if lib.SendEphemeral("A", payload, { force = true }) then sent = sent + 1 end
            else
                later((i - 1) * 1.5, function()
                    lib.SendEphemeral("A", payload, { force = true })
                end)
                sent = sent + 1
            end
        end
        return accepted > 0, sent
    end

    function lib.GetCommunityPrice(itemID)
        itemID = intIn(itemID, 1, 10000000)
        if not itemID then return nil end
        local store = marketStore(false)
        if not store then return nil end
        local rec = store[itemID]
        if type(rec) ~= "table" then return nil end
        local summary = computeMarketSummary(rec, now())
        if not summary and (type(rec.s) ~= "table" or next(rec.s) == nil) then
            store[itemID] = nil
        end
        return summary
    end

    lib.RegisterEphemeral("A", {
        rateLimit = 20,
        sendInterval = 1,
        receive = function(body, hash)
            local side, list = body:match("^([AHN]),(.+)$")
            if not side or not list then return false end
            local myS = lib.MySide()
            if myS and side ~= myS then return false end
            local t = now()
            local count, any = 0, false
            for token in list:gmatch("[^;]+") do
                count = count + 1
                if count > 24 then break end
                local idS, cpS, qtS = token:match("^(%w+):(%w+):(%w+)$")
                local itemID = idS and intIn(tonumber(idS, 36), 1, 10000000)
                local copper = cpS and intIn(tonumber(cpS, 36), 1, 999999999)
                local qty = qtS and intIn(tonumber(qtS, 36), 1, 999999)
                if itemID and copper and qty then
                    recordMarketQuote(itemID, copper, qty, hash, t)
                    any = true
                end
            end
            if any then changed("market") end
            return any
        end,
    })

    -- ---- Engine R: Live Layer-Aware Rare Sightings & Kill Timers (RAM, TTL 3h) ----
    local function pruneLiveRares(t)
        local store = lib.live.R
        for npcID, layers in pairs(store) do
            if type(layers) ~= "table" then
                store[npcID] = nil
            else
                for lyr, e in pairs(layers) do
                    if type(e) ~= "table" or t - (tonumber(e.seenAt) or 0) > LIVE_RARE_TTL then
                        layers[lyr] = nil
                    end
                end
                if next(layers) == nil then store[npcID] = nil end
            end
        end
    end

    local function storeLiveRare(npcID, mapID, x, y, hpPct, layer, seenAt, shared)
        local store = lib.live.R
        local layers = store[npcID]
        if type(layers) ~= "table" then
            local n, oldID, oldT = 0, nil, HUGE
            for id, ls in pairs(store) do
                n = n + 1
                local best = 0
                for _, e in pairs(ls) do
                    if type(e) == "table" and (tonumber(e.seenAt) or 0) > best then best = e.seenAt end
                end
                if best < oldT then oldID, oldT = id, best end
            end
            if n >= LIVE_RARE_MAX and oldID then store[oldID] = nil end
            layers = {}
            store[npcID] = layers
        end
        local cur = layers[layer]
        local alive = hpPct > 0
        if type(cur) == "table" then
            if cur.seenAt > seenAt + 5 and not (cur.alive and not alive and seenAt >= cur.seenAt - 30) then
                return false
            end
            if not cur.alive and alive and seenAt < cur.seenAt then
                return false
            end
        end
        local entry = {
            npcID = npcID,
            mapID = mapID,
            x = x,
            y = y,
            hpPct = hpPct,
            alive = alive,
            layer = layer,
            seenAt = seenAt,
            killedAt = (not alive) and seenAt or nil,
            shared = shared and true or false,
        }
        layers[layer] = entry
        return true
    end

    function lib.ReportLiveRare(npcID, mapID, x, y, hpPct, layer)
        npcID = intIn(npcID, 1, 10000000)
        mapID = intIn(mapID, 1, 100000)
        x = numIn(x, 0, 1)
        y = numIn(y, 0, 1)
        hpPct = intIn(hpPct == nil and 100 or hpPct, 0, 100)
        layer = intIn(layer == nil and currentLayer or layer, 0, 9999999)
        if not (npcID and mapID and x and y and hpPct and layer) then return false end
        local t = now()
        storeLiveRare(npcID, mapID, x, y, hpPct, layer, t, false)
        changed("liveRare")
        changed("rare")
        flushChanged()
        local dKey = "R:" .. npcID .. ":" .. layer .. ":" .. (hpPct == 0 and "0" or "1")
        local c = clock()
        if c - (dedupSent[dKey] or -100) >= 30 then
            dedupSent[dKey] = c
            local body = format("%d,%d,%d,%d,%d,%d,0",
                npcID, mapID, floor(x * 1000 + 0.5), floor(y * 1000 + 0.5), hpPct, layer)
            lib.SendEphemeral("R", body, { force = hpPct == 0 })
        end
        return true
    end

    function lib.GetLiveRare(npcID, layer)
        npcID = intIn(npcID, 1, 10000000)
        if not npcID then return nil end
        local layers = lib.live.R[npcID]
        if type(layers) ~= "table" then return nil end
        local t = now()
        local wantLayer = intIn(layer, 0, 9999999) or (currentLayer > 0 and currentLayer or nil)
        if wantLayer and type(layers[wantLayer]) == "table" then
            local e = layers[wantLayer]
            if t - (tonumber(e.seenAt) or 0) <= LIVE_RARE_TTL then return e end
            layers[wantLayer] = nil
        end
        local best
        for lyr, e in pairs(layers) do
            if type(e) ~= "table" or t - (tonumber(e.seenAt) or 0) > LIVE_RARE_TTL then
                layers[lyr] = nil
            elseif not best or e.seenAt > best.seenAt then
                best = e
            end
        end
        if next(layers) == nil then lib.live.R[npcID] = nil end
        return best
    end

    function lib.GetAllLiveRares(layer)
        local t = now()
        pruneLiveRares(t)
        local wantLayer = intIn(layer, 0, 9999999)
        local out = {}
        for npcID, layers in pairs(lib.live.R) do
            local chosen
            if wantLayer and wantLayer > 0 then
                chosen = layers[wantLayer]
            else
                if currentLayer > 0 and layers[currentLayer] then
                    chosen = layers[currentLayer]
                else
                    for _, e in pairs(layers) do
                        if not chosen or e.seenAt > chosen.seenAt then chosen = e end
                    end
                end
            end
            if chosen then out[npcID] = chosen end
        end
        return out
    end

    lib.RegisterEphemeral("R", {
        rateLimit = 15,
        sendInterval = 1,
        receive = function(body)
            local npcS, mapS, xS, yS, hpS, lyrS, ageS = body:match("^(%d+),(%d+),(%d+),(%d+),(%d+),(%d+),(%d+)$")
            local npcID = intIn(npcS, 1, 10000000)
            local mapID = intIn(mapS, 1, 100000)
            local x1000 = intIn(xS, 0, 1000)
            local y1000 = intIn(yS, 0, 1000)
            local hpPct = intIn(hpS, 0, 100)
            local layer = intIn(lyrS, 0, 9999999)
            local age = intIn(ageS, 0, LIVE_RARE_TTL)
            if not (npcID and mapID and x1000 and y1000 and hpPct and layer and age) then return false end
            local seenAt = now() - age
            if storeLiveRare(npcID, mapID, x1000 / 1000, y1000 / 1000, hpPct, layer, seenAt, true) then
                changed("liveRare")
                changed("rare")
                return true
            end
            return false
        end,
    })

    -- ---- Engine C: Live WoW Forever Recipe Reagent Hotfixes (2-player quorum, TTL 30d) ----
    local function recipeStore(create)
        local c = lib.Data().liveCache
        if type(c) ~= "table" or type(c.C) ~= "table" then
            if not create then return nil end
            c = liveCache()
            if type(c.C) ~= "table" then c.C = {} end
            return c.C
        end
        return c.C
    end

    local function normalizeReagents(reagents)
        if type(reagents) ~= "table" then return nil end
        local list, byID = {}, {}
        for k, v in pairs(reagents) do
            local id, cnt
            if type(v) == "table" then
                id = intIn(v.itemID or v.id or v[1], 1, 10000000)
                cnt = intIn(v.count or v.qty or v[2], 1, 999)
            elseif type(k) == "number" and type(v) == "number" then
                id = intIn(k, 1, 10000000)
                cnt = intIn(v, 1, 999)
            end
            if id and cnt and not byID[id] then
                byID[id] = cnt
                list[#list + 1] = { id, cnt }
            end
        end
        if #list == 0 or #list > 12 then return nil end
        table.sort(list, function(a, b) return a[1] < b[1] end)
        local parts = {}
        for i = 1, #list do parts[i] = b36(list[i][1]) .. ":" .. list[i][2] end
        return concat(parts, "."), list
    end

    local function decodeReagents(str)
        local out = {}
        if type(str) ~= "string" then return out end
        for part in str:gmatch("[^%.]+") do
            local idS, cntS = part:match("^(%w+):(%d+)$")
            local id = idS and intIn(tonumber(idS, 36), 1, 10000000)
            local cnt = cntS and intIn(cntS, 1, 999)
            if id and cnt and #out < 12 then
                out[#out + 1] = { id, cnt, id = id, itemID = id, count = cnt }
            end
        end
        return out
    end

    local function voteLiveRecipe(spellID, qtyMin, reagStr, hash, t)
        local store = recipeStore(true)
        local rec = store[spellID]
        if type(rec) ~= "table" then
            local n, oldID, oldT = 0, nil, HUGE
            for id, r in pairs(store) do
                n = n + 1
                local rt = type(r) == "table" and tonumber(r.t) or 0
                if rt < oldT then oldID, oldT = id, rt end
            end
            if n >= LIVE_RECIPE_MAX and oldID then store[oldID] = nil end
            rec = { v = {}, t = t }
            store[spellID] = rec
        end
        if type(rec.v) ~= "table" then rec.v = {} end
        local sig = qtyMin .. "," .. reagStr
        local voters = rec.v[sig]
        if type(voters) ~= "table" then
            voters = {}
            rec.v[sig] = voters
        end
        if voters[hash] then return false end
        local vCount = 0
        for _ in pairs(voters) do vCount = vCount + 1 end
        if vCount >= 20 then return false end
        voters[hash] = true
        rec.t = t
        -- Recompute winning signature
        local bestSig, bestN = nil, 0
        for s, vs in pairs(rec.v) do
            if type(vs) == "table" then
                local c = 0
                for _ in pairs(vs) do c = c + 1 end
                if c > bestN then bestSig, bestN = s, c end
            end
        end
        if bestSig then
            local qS, rS = bestSig:match("^(%d+),(.+)$")
            rec.q = tonumber(qS) or qtyMin
            rec.r = rS or reagStr
            rec.n = bestN
        end
        return true
    end

    function lib.ReportLiveRecipe(spellID, qtyMin, reagents)
        spellID = intIn(spellID, 1, 10000000)
        qtyMin = intIn(qtyMin == nil and 1 or qtyMin, 1, 999)
        local reagStr = normalizeReagents(reagents)
        if not (spellID and qtyMin and reagStr) then return false end
        local body = b36(spellID) .. "," .. qtyMin .. "," .. reagStr
        if #body > EPHEM_MAX_BODY then return false end
        local updated = voteLiveRecipe(spellID, qtyMin, reagStr, ownHash(), now())
        if updated then changed("liveRecipe") end
        lib.SendEphemeral("C", body)
        return true
    end

    function lib.GetLiveRecipe(spellID)
        spellID = intIn(spellID, 1, 10000000)
        if not spellID then return nil end
        local store = recipeStore(false)
        if not store then return nil end
        local rec = store[spellID]
        if type(rec) ~= "table" then return nil end
        if now() - (tonumber(rec.t) or 0) > LIVE_RECIPE_TTL then
            store[spellID] = nil
            return nil
        end
        local votes = tonumber(rec.n) or 0
        if votes <= 0 or type(rec.r) ~= "string" then return nil end
        return {
            qtyMin = tonumber(rec.q) or 1,
            reagents = decodeReagents(rec.r),
            votes = votes,
            confirmed = votes >= 2,
            updatedAt = tonumber(rec.t) or 0,
        }
    end

    lib.RegisterEphemeral("C", {
        rateLimit = 10,
        sendInterval = 2,
        receive = function(body, hash)
            local spS, qS, rS = body:match("^(%w+),(%d+),([%w:%.]+)$")
            local spellID = spS and intIn(tonumber(spS, 36), 1, 10000000)
            local qtyMin = intIn(qS, 1, 999)
            if not (spellID and qtyMin and rS) then return false end
            local decoded = decodeReagents(rS)
            local canonical = normalizeReagents(decoded)
            if not canonical then return false end
            if voteLiveRecipe(spellID, qtyMin, canonical, hash, now()) then
                changed("liveRecipe")
                return true
            end
            return false
        end,
    })

    -- ---- Engine H: Live Fishing Pools & Rare Gather Nodes (RAM, layer-aware TTL 15m) ----
    local function addLiveNode(kindChar, id, mapID, x, y, layer, seenAt, shared)
        local store = lib.live.H
        local list = store[mapID]
        if type(list) ~= "table" then
            list = {}
            store[mapID] = list
        end
        local t = now()
        local kept, matched = {}, false
        for i = 1, #list do
            local e = list[i]
            if type(e) == "table" and t - (tonumber(e.seenAt) or 0) <= LIVE_NODE_TTL then
                if e.kind == kindChar and e.id == id and e.layer == layer then
                    local dx, dy = e.x - x, e.y - y
                    if dx * dx + dy * dy <= 0.015 * 0.015 then
                        if seenAt > e.seenAt then
                            e.x, e.y, e.seenAt = x, y, seenAt
                            if not shared then e.shared = false end
                        end
                        matched = true
                    end
                end
                kept[#kept + 1] = e
            end
        end
        if not matched then
            if #kept >= LIVE_NODE_MAX_MAP then
                local oldIdx, oldT = 1, HUGE
                for i = 1, #kept do
                    if kept[i].seenAt < oldT then oldIdx, oldT = i, kept[i].seenAt end
                end
                table.remove(kept, oldIdx)
            end
            kept[#kept + 1] = {
                kind = kindChar, id = id, mapID = mapID, x = x, y = y,
                layer = layer, seenAt = seenAt, shared = shared and true or false,
            }
        end
        store[mapID] = kept
        return not matched
    end

    function lib.ReportLiveNode(kindChar, id, mapID, x, y, layer)
        if type(kindChar) ~= "string" or not kindChar:match("^%a$") then return false end
        kindChar = kindChar:upper()
        id = intIn(id or 0, 0, 10000000)
        mapID = intIn(mapID, 1, 100000)
        x = numIn(x, 0, 1)
        y = numIn(y, 0, 1)
        layer = intIn(layer == nil and currentLayer or layer, 0, 9999999)
        if not (id and mapID and x and y and layer) then return false end
        addLiveNode(kindChar, id, mapID, x, y, layer, now(), false)
        changed("liveNode")
        local body = format("%s,%d,%d,%d,%d,%d,0",
            kindChar, id, mapID, floor(x * 1000 + 0.5), floor(y * 1000 + 0.5), layer)
        lib.SendEphemeral("H", body)
        return true
    end

    function lib.GetLiveNodes(mapID, layer)
        mapID = intIn(mapID, 1, 100000)
        if not mapID then return {} end
        local list = lib.live.H[mapID]
        if type(list) ~= "table" then return {} end
        local wantLayer = intIn(layer, 0, 9999999)
        local t = now()
        local kept, out = {}, {}
        for i = 1, #list do
            local e = list[i]
            if type(e) == "table" and t - (tonumber(e.seenAt) or 0) <= LIVE_NODE_TTL then
                kept[#kept + 1] = e
                if not wantLayer or wantLayer == 0 or e.layer == wantLayer or e.layer == 0 then
                    out[#out + 1] = e
                end
            end
        end
        lib.live.H[mapID] = #kept > 0 and kept or nil
        return out
    end

    lib.RegisterEphemeral("H", {
        rateLimit = 20,
        sendInterval = 1,
        receive = function(body)
            local kC, idS, mapS, xS, yS, lyrS, ageS = body:match("^(%a),(%d+),(%d+),(%d+),(%d+),(%d+),(%d+)$")
            kC = kC and kC:upper()
            local id = intIn(idS, 0, 10000000)
            local mapID = intIn(mapS, 1, 100000)
            local x1000 = intIn(xS, 0, 1000)
            local y1000 = intIn(yS, 0, 1000)
            local layer = intIn(lyrS, 0, 9999999)
            local age = intIn(ageS, 0, LIVE_NODE_TTL)
            if not (kC and id and mapID and x1000 and y1000 and layer and age) then return false end
            if addLiveNode(kC, id, mapID, x1000 / 1000, y1000 / 1000, layer, now() - age, true) then
                changed("liveNode")
                return true
            end
            return false
        end,
    })

    -- ---- Engine V: Limited-Stock Vendor Restock (RAM, layer-aware TTL 30m) ----
    local function storeVendorStock(npcID, itemID, numAvail, layer, seenAt, shared)
        local store = lib.live.V
        local bySlot = store[itemID]
        if type(bySlot) ~= "table" then
            local n, oldID, oldT = 0, nil, HUGE
            for id, rows in pairs(store) do
                n = n + 1
                local latest = 0
                for _, e in pairs(rows) do
                    if type(e) == "table" and (tonumber(e.seenAt) or 0) > latest then latest = e.seenAt end
                end
                if latest < oldT then oldID, oldT = id, latest end
            end
            if n >= LIVE_VENDOR_MAX and oldID then store[oldID] = nil end
            bySlot = {}
            store[itemID] = bySlot
        end
        local key = npcID .. ":" .. layer
        local cur = bySlot[key]
        if type(cur) == "table" and cur.seenAt > seenAt + 2 then return false end
        bySlot[key] = {
            npcID = npcID,
            itemID = itemID,
            stock = numAvail,
            numAvailable = numAvail,
            layer = layer,
            seenAt = seenAt,
            shared = shared and true or false,
        }
        return true
    end

    function lib.ReportLiveVendorStock(npcID, itemID, numAvailable, layer)
        npcID = intIn(npcID, 1, 10000000)
        itemID = intIn(itemID, 1, 10000000)
        numAvailable = intIn(numAvailable, 0, 9)
        layer = intIn(layer == nil and currentLayer or layer, 0, 9999999)
        if not (npcID and itemID and numAvailable and layer) then return false end
        storeVendorStock(npcID, itemID, numAvailable, layer, now(), false)
        changed("liveVendor")
        local dKey = "V:" .. npcID .. ":" .. itemID .. ":" .. layer .. ":" .. numAvailable
        local c = clock()
        if c - (dedupSent[dKey] or -100) >= 60 then
            dedupSent[dKey] = c
            local body = format("%d,%d,%d,%d,0", npcID, itemID, numAvailable, layer)
            lib.SendEphemeral("V", body, { force = true })
        end
        return true
    end

    function lib.GetLiveVendorStock(itemID, layer)
        itemID = intIn(itemID, 1, 10000000)
        if not itemID then return nil end
        local bySlot = lib.live.V[itemID]
        if type(bySlot) ~= "table" then return nil end
        local wantLayer = intIn(layer, 0, 9999999)
        local t = now()
        local out = {}
        for k, e in pairs(bySlot) do
            if type(e) ~= "table" or t - (tonumber(e.seenAt) or 0) > LIVE_VENDOR_TTL then
                bySlot[k] = nil
            elseif not wantLayer or wantLayer == 0 or e.layer == wantLayer or e.layer == 0 then
                out[#out + 1] = e
            end
        end
        if next(bySlot) == nil then lib.live.V[itemID] = nil end
        if #out == 0 then return nil end
        table.sort(out, function(a, b) return a.seenAt > b.seenAt end)
        return out
    end

    lib.RegisterEphemeral("V", {
        rateLimit = 20,
        sendInterval = 1,
        receive = function(body)
            local npcS, itemS, availS, lyrS, ageS = body:match("^(%d+),(%d+),(%d+),(%d+),(%d+)$")
            local npcID = intIn(npcS, 1, 10000000)
            local itemID = intIn(itemS, 1, 10000000)
            local numAvail = intIn(availS, 0, 9)
            local layer = intIn(lyrS, 0, 9999999)
            local age = intIn(ageS, 0, LIVE_VENDOR_TTL)
            if not (npcID and itemID and numAvail and layer and age) then return false end
            if storeVendorStock(npcID, itemID, numAvail, layer, now() - age, true) then
                changed("liveVendor")
                return true
            end
            return false
        end,
    })

    -- ---- Engine W: World Buff Drop / Cooldown Timers (RAM, layer-aware TTL 2h) ----
    local function storeWorldBuff(code, droppedAt, layer, shared)
        local cd = WB_COOLDOWNS[code]
        if not cd then return false end
        local key = code .. ":" .. layer
        local cur = lib.live.W[key]
        if type(cur) == "table" and math.abs((cur.droppedAt or 0) - droppedAt) <= 120 then
            return false
        end
        if type(cur) == "table" and (cur.droppedAt or 0) > droppedAt then
            return false
        end
        local nextAt = cd > 0 and (droppedAt + cd) or 0
        lib.live.W[key] = {
            code = code,
            buff = code,
            droppedAt = droppedAt,
            cooldown = cd,
            nextAt = nextAt,
            readyAt = nextAt,
            layer = layer,
            shared = shared and true or false,
        }
        return true
    end

    function lib.ReportWorldBuff(code, droppedAt, layer)
        if type(code) ~= "string" or not WB_COOLDOWNS[code] then return false end
        local t = now()
        droppedAt = intIn(droppedAt == nil and t or droppedAt, max(0, t - LIVE_WB_TTL), t + 60)
        layer = intIn(layer == nil and currentLayer or layer, 0, 9999999)
        if not (droppedAt and layer) then return false end
        local isNew = storeWorldBuff(code, droppedAt, layer, false)
        if not isNew then return false end
        changed("worldBuff")
        local age = max(0, t - droppedAt)
        lib.SendEphemeral("W", format("%s,%d,%d", code, age, layer), { force = true })
        return true
    end

    function lib.GetWorldBuffTimers(layer)
        local t = now()
        local wantLayer = intIn(layer, 0, 9999999)
        local out = {}
        for k, e in pairs(lib.live.W) do
            if type(e) ~= "table" or t - (tonumber(e.droppedAt) or 0) > LIVE_WB_TTL then
                lib.live.W[k] = nil
            elseif not wantLayer or wantLayer == 0 or e.layer == wantLayer or e.layer == 0 then
                local prev = out[e.code]
                if not prev then
                    out[e.code] = e
                elseif currentLayer > 0 and e.layer == currentLayer and prev.layer ~= currentLayer then
                    out[e.code] = e
                elseif e.droppedAt > prev.droppedAt and not (currentLayer > 0 and prev.layer == currentLayer and e.layer ~= currentLayer) then
                    out[e.code] = e
                end
            end
        end
        return out
    end

    local function matchWorldBuffYell(msg)
        if type(msg) ~= "string" or isSecret(msg) or msg == "" then return nil end
        local low = msg:lower()
        if (low:find("onyxia", 1, true) and (low:find("slain", 1, true) or low:find("no more", 1, true)
            or low:find("hangs", 1, true) or low:find("fallen", 1, true) or low:find("citizens", 1, true) or low:find("horde", 1, true)))
            or (msg:find("오닉시아", 1, true) and (msg:find("처치", 1, true) or msg:find("쓰러", 1, true)
            or msg:find("머리", 1, true) or msg:find("승리", 1, true) or msg:find("호드", 1, true) or msg:find("시민", 1, true) or msg:find("끝", 1, true))) then
            return "ONY"
        end
        if (low:find("nefarian", 1, true) and (low:find("slain", 1, true) or low:find("fallen", 1, true)
            or low:find("blackrock", 1, true) or low:find("citizens", 1, true) or low:find("horde", 1, true)))
            or (msg:find("네파리안", 1, true) and (msg:find("처치", 1, true) or msg:find("쓰러", 1, true)
            or msg:find("승리", 1, true) or msg:find("호드", 1, true) or msg:find("시민", 1, true) or msg:find("검은바위", 1, true))) then
            return "NEF"
        end
        if low:find("rend blackhand", 1, true) or low:find("warchief's blessing", 1, true)
            or (low:find("warchief", 1, true) and low:find("rend", 1, true))
            or (msg:find("렌드", 1, true) and (msg:find("쓰러", 1, true) or msg:find("처치", 1, true)
            or msg:find("블랙핸드", 1, true) or msg:find("대족장", 1, true) or msg:find("승리", 1, true) or msg:find("축복", 1, true))) then
            return "REND"
        end
        if low:find("heart of hakkar", 1, true) or low:find("blood god", 1, true)
            or (low:find("hakkar", 1, true) and (low:find("fallen", 1, true) or low:find("slain", 1, true) or low:find("defeated", 1, true)))
            or (msg:find("학카르", 1, true) and (msg:find("심장", 1, true) or msg:find("혈신", 1, true)
            or msg:find("영혼", 1, true) or msg:find("잔달라", 1, true) or msg:find("쓰러", 1, true) or msg:find("처치", 1, true) or msg:find("승리", 1, true))) then
            return "ZG"
        end
        return nil
    end

    function lib.OnMonsterYell(msg)
        if not lib.IsEnabled() then return end
        local code = matchWorldBuffYell(msg)
        if code then lib.ReportWorldBuff(code, now(), currentLayer) end
    end

    lib.RegisterEphemeral("W", {
        rateLimit = 8,
        sendInterval = 2,
        receive = function(body)
            local code, ageS, lyrS = body:match("^(%u+),(%d+),(%d+)$")
            if not (code and WB_COOLDOWNS[code]) then return false end
            local age = intIn(ageS, 0, LIVE_WB_TTL)
            local layer = intIn(lyrS, 0, 9999999)
            if not (age and layer) then return false end
            if storeWorldBuff(code, now() - age, layer, true) then
                changed("worldBuff")
                return true
            end
            return false
        end,
    })

    function lib.LiveStats()
        local function tblCount(tbl)
            local n = 0
            if type(tbl) == "table" then for _ in pairs(tbl) do n = n + 1 end end
            return n
        end
        local cA = tblCount(marketStore(false))
        local cC = tblCount(recipeStore(false))
        local cR = tblCount(lib.live.R)
        local cH = 0
        for _, list in pairs(lib.live.H) do if type(list) == "table" then cH = cH + #list end end
        local cV = tblCount(lib.live.V)
        local cW = tblCount(lib.live.W)
        return {
            sent = lib.liveStats.sent or 0,
            received = lib.liveStats.received or 0,
            accepted = lib.liveStats.accepted or 0,
            dropped = lib.liveStats.dropped or 0,
            layer = currentLayer,
            byKind = lib.liveStats.byKind,
            counts = { A = cA, R = cR, C = cC, H = cH, V = cV, W = cW },
        }
    end
end
setupLiveLane()
end

if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
    pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX)
end

function lib.OnEvent(event, ...)
    if event == "CHAT_MSG_ADDON" then
        lib.OnAddonMessage(...)
    elseif event == "PLAYER_REGEN_ENABLED" then
        if lib.ResumeJobs then lib.ResumeJobs() end
        lib.ResumeShareInbox()
        if lib.ResumeShareChannel then lib.ResumeShareChannel() end
    elseif event == "PLAYER_GUILD_UPDATE" then
        local unit = ...
        if isSecret(unit) then return end
        if not unit or unit == "player" then lib.ForgetShareGuild() end
    elseif event == "GROUP_LEFT" then
        if lib.ResumeJobs then lib.ResumeJobs() end
        lib.ResumeShareInbox()
        if lib.ResumeShareChannel then lib.ResumeShareChannel() end
        if lib.SyncChannelReady then lib.SyncChannelReady() end
    elseif event == "GROUP_ROSTER_UPDATE" then
        if not lib.ShareGroup() then
            if lib.ResumeJobs then lib.ResumeJobs() end
            lib.ResumeShareInbox()
        end
    elseif event == "CHAT_MSG_MONSTER_YELL" then
        if lib.OnMonsterYell then pcall(lib.OnMonsterYell, ...) end
    elseif event == "QUEST_DETAIL" then
        if lib.IsEnabled() then onQuestDetail() end
        if lib.OnQuestRewards then pcall(lib.OnQuestRewards) end
        if lib.OnObjectUnit then pcall(lib.OnObjectUnit, "questnpc") end
    elseif event == "QUEST_COMPLETE" then
        if lib.IsEnabled() then onQuestComplete() end
        if lib.OnQuestRewards then pcall(lib.OnQuestRewards) end
        if lib.OnObjectUnit then pcall(lib.OnObjectUnit, "questnpc") end
    elseif event == "TRAINER_SHOW" then
        if lib.OnTrainerShow then pcall(lib.OnTrainerShow) end
    elseif event == "GOSSIP_SHOW" then
        if lib.OnObjectUnit then pcall(lib.OnObjectUnit, "npc") end
    elseif event == "PLAYER_SOFT_INTERACT_CHANGED" then
        if lib.OnObjectUnit then pcall(lib.OnObjectUnit, "softinteract") end
    elseif event == "QUEST_TURNED_IN" then
        if lib.IsEnabled() then onQuestTurnedIn(...) end
    elseif event == "LOOT_OPENED" then
        onLootOpened()
    elseif event == "MERCHANT_SHOW" then
        lib.OnMerchantShow()
    elseif event == "NAME_PLATE_UNIT_ADDED" then
        checkUnit(...)
    elseif event == "PLAYER_TARGET_CHANGED" then
        checkUnit("target")
    elseif event == "UPDATE_MOUSEOVER_UNIT" then
        checkUnit("mouseover")
    elseif event == "CHANNEL_ROSTER_UPDATE" then
        if lib.ShareBusy() or not lib.UsesChannel() then return end

        local index = ...
        local ours = displayRow()
        if type(index) == "number" and not isSecret(index) and ours and index ~= ours then return end
        if readRoster() then
            local frame = _G.ChannelFrame
            local shown = frame and frame.IsShown and frame:IsShown()
            if restoreTo and not shown and C_Timer and C_Timer.After then
                C_Timer.After(1, function() pcall(restoreSelection) end)
            end
        end
    elseif event == "CHAT_MSG_CHANNEL_NOTICE" then
        local notice, _, _, _, _, _, _, _, channelBaseName = ...
        if type(channelBaseName) == "string" and not isSecret(channelBaseName)
            and channelBaseName:lower() == sharedChannel.name:lower()
            and type(notice) == "string" and not isSecret(notice) then
            lib.stats.channelJoinNotice = notice
        end
    elseif event == "CHAT_MSG_CHANNEL_JOIN" or event == "CHAT_MSG_CHANNEL_LEAVE" then
        if lib.ShareBusy() or not lib.UsesChannel() then return end
        local _, name, _, _, _, _, _, _, channelBaseName, _, _, guid = ...
        onChannelMember(event == "CHAT_MSG_CHANNEL_JOIN", name, channelBaseName, guid)
    elseif event == "PLAYER_LOGIN" then
        if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
            pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX)
        end
        if lib.RegisterSettings then pcall(lib.RegisterSettings) end
    elseif event == "GROUP_JOINED" then
        if lib.SyncGroupJoined then lib.SyncGroupJoined() end
    elseif event == "PLAYER_ENTERING_WORLD" then
        if not lib.started then
            lib.started = true
            pcall(lib.SyncRetakeSkipped)
            pcall(lib.AdoptWaitingQuestAlts)

            if lib.Background then
                lib.Background("adoptWaiting", function() lib.AdoptWaitingFacts(lib.Pause) end)
            else
                pcall(lib.AdoptWaitingFacts)
            end

            later(22, lib.JoinChannel)

            lib.StartShareLookups = function()
                local tips = lib.ShowsTooltips()
                if not (tips or (lib.hosts and lib.hosts["BayzUI-Professions"])) then return end
                lib.Lookup("drops")
                lib.Lookup("vendors")
                if tips then lib.Lookup("npcSpots") end
            end
            later(3, lib.StartShareLookups)
            if C_Timer and C_Timer.NewTicker then
                C_Timer.NewTicker(SEND_EVERY, function()
                    if lib.SendTick then pcall(lib.SendTick) end
                end)

                C_Timer.NewTicker(2, function()
                    if lib.ServeTick then pcall(lib.ServeTick) end
                end)
            end
        elseif sharedChannel.deferred and lib.UsesChannel() and not lib.ShareCombat() and not inInstance() then
            later(5, lib.JoinChannel)
        end
    end
    flushChanged()
end

if not lib.events then
    lib.events = CreateFrame("Frame")
    for _, event in ipairs({ "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "CHAT_MSG_ADDON", "QUEST_DETAIL",
        "QUEST_COMPLETE", "QUEST_TURNED_IN", "LOOT_OPENED", "NAME_PLATE_UNIT_ADDED",
        "PLAYER_TARGET_CHANGED", "UPDATE_MOUSEOVER_UNIT" }) do
        pcall(lib.events.RegisterEvent, lib.events, event)
    end
    lib.events:SetScript("OnEvent", function(_, event, ...)
        if not lib.OnEvent then return end
        local ok, err = pcall(lib.OnEvent, event, ...)
        if not ok and geterrorhandler then geterrorhandler()(err) end
    end)

    SLASH_BAYZUISHARE1 = "/bzshare"
    SLASH_BAYZUISHARE2 = "/공유"
    SlashCmdList.BAYZUISHARE = function(msg) if lib.Slash then lib.Slash(msg) end end

    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
        if Enum.TooltipDataType.Item then
            pcall(TooltipDataProcessor.AddTooltipPostCall, Enum.TooltipDataType.Item, function(tip, data)
                if lib.OnItemTooltip then pcall(lib.OnItemTooltip, tip, data) end
            end)
        end
        if Enum.TooltipDataType.Unit then
            pcall(TooltipDataProcessor.AddTooltipPostCall, Enum.TooltipDataType.Unit, function(tip, data)
                if lib.OnUnitTooltip then pcall(lib.OnUnitTooltip, tip, data) end
            end)
        end
    end
end

for _, event in ipairs({ "CHANNEL_ROSTER_UPDATE", "CHAT_MSG_CHANNEL_NOTICE", "CHAT_MSG_CHANNEL_JOIN", "CHAT_MSG_CHANNEL_LEAVE", "MERCHANT_SHOW",
    "TRAINER_SHOW", "GOSSIP_SHOW", "PLAYER_SOFT_INTERACT_CHANGED", "GROUP_JOINED", "GROUP_ROSTER_UPDATE", "PLAYER_REGEN_ENABLED", "GROUP_LEFT", "PLAYER_GUILD_UPDATE", "CHAT_MSG_MONSTER_YELL" }) do
    pcall(lib.events.RegisterEvent, lib.events, event)
end

if not lib.saver then lib.saver = CreateFrame("Frame") end
pcall(lib.saver.RegisterEvent, lib.saver, "PLAYER_LOGOUT")
lib.saver:SetScript("OnEvent", function(_, event)
    if event ~= "PLAYER_LOGOUT" or not lib.OnLogout then return end
    local ok, err = pcall(lib.OnLogout)
    if not ok and geterrorhandler then geterrorhandler()(err) end
end)
]====], "@BayzUIShare/Share.lua")
if not _bzFn then error(_bzErr) end
return _bzFn(LIB_VERSION, ...)
