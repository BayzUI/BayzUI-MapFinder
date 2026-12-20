local _, ns = ...
local _raw = [===[
local ns = ...
BayzUIMapFinderData = BayzUIMapFinderData or {}
local findByEn = type(ns) == "table" and ns.FindByEnglishName
local byKind
local function getByKind()
  if byKind then return byKind end
  byKind = { npc = {}, item = {}, object = {}, quest = {} }
  local getEn = type(ns) == "table" and ns.EntryEnglishName
  for _, e in ipairs(BayzUIMapFinderData) do
    local kind = rawget(e, 2) or rawget(e, "kind")
    local bucket = byKind[kind]
    if bucket then
      local en = getEn and getEn(e)
      if not en then
        local v3 = rawget(e, 3)
        if type(v3) == "string" then
          en = v3
        else
          local names = rawget(e, "names")
          en = type(names) == "table" and names.enUS or nil
        end
      end
      if en and not bucket[en] then bucket[en] = e end
    end
  end
  return byKind
end
local function attach(kind, name, zone, flags, alias)
  local target
  if findByEn then
    target = findByEn(kind, name)
  else
    local map = getByKind()
    local bucket = map[kind]
    if not bucket then
      bucket = {}
      map[kind] = bucket
    end
    target = bucket[name]
  end
  if not target then
    target = {kind=kind, names={enUS=name}, spawns={}}
    BayzUIMapFinderData[#BayzUIMapFinderData+1] = target
    if byKind then
      byKind[kind] = byKind[kind] or {}
      byKind[kind][name] = target
    end
  end
  target.zone = zone
  if flags and flags ~= 0 then
    local current = target.flags or 0
    if math.floor(current / flags) % 2 == 0 then target.flags = current + flags end
  end
  target.aliases = target.aliases or {}
  for word in string.gmatch(alias or "", "%S+") do target.aliases[#target.aliases+1]=word end
end
attach("npc","Auctioneer Quickcoin","The Barrens / Redridge Mountains",4096,"경매 경매인")
attach("npc","Zelena Favorbreeze","Zephras Isle",4096,"경매 경매인")
attach("npc","Auctioneer Jaxon","Stormwind City",4096,"경매 경매인")
attach("npc","Auctioneer Graves","Stranglethorn Vale",4096,"경매 경매인")
attach("npc","Auctioneer Stampi","Thunder Bluff",4096,"경매 경매인")
attach("npc","Mystmane","Zephras Isle",0,"희귀 야수")
attach("npc","Brother Zendraas","Zephras Isle",1,"NPC")
attach("npc","Afadra Dunwall","Ironforge",1,"역사학자 NPC")
attach("npc","Gezzy Gunkgear","Stranglethorn Vale",4,"무법항 병참장교")
attach("npc","Shylamiir","Stormwind City",16,"약초채집 조련사")
attach("item","Cozy Sleeping Bag","Westfall / The Barrens / Stonetalon Mountains / Loch Modan / Hillsbrad Foothills",0,"편안한 침낭 숨겨진 아이템")
attach("item","Savory Whimsyfin Delight","Redridge Mountains",0,"요리 별미")
attach("item","Whimsyfin","Redridge Mountains",0,"물고기 낚시")
attach("item","Musical Gustjumper","Zephras Isle",0,"숨겨진 아이템 개구리")
attach("item","Rockslicer","The Deadmines",0,"도끼 광맥")
attach("item","Armor of the Fang","Wailing Caverns",0,"송곳니 갑옷")
]===]
local function run()
  local src = _raw
  _raw = nil
  local fn = loadstring and src and loadstring(src, "BayzUI-MapFinder:ForeverOverrides")
  if fn then fn(ns) end
end
if type(ns) == "table" and ns.DeferLocationsHook then
  ns.DeferLocationsHook(run)
else
  run()
end
