<!--
CurseForge Project ID: 1755566
CurseForge title: BayzUI Map Finder - NPC, Mob, Hunter Pet & Road Waypoints
CurseForge slug: bayzui-map-finder
CurseForge categories: Map & Minimap, Quests & Leveling
CurseForge summary (EN): Offline world map database for NPCs, mobs, quests, hunter pets, herb/ore heatmaps, road routing & 3D waypoint arrow.
CurseForge summary (KO): 오프라인 월드맵 몬스터·NPC·퀘스트·사냥꾼 야수 검색, 서식지 히트맵, 도로 경로 안내, 시체 웨이포인트 화살표.
-->
# BayzUI - Map Finder

**English** · [한국어](#한국어)

An offline location search for the World Map of WoW Forever: monsters, rare elites, tameable beasts, NPCs, gathering nodes and objects, quests and items, by name in 8 languages. It also adds World Map conveniences, an alert when a rare monster is nearby, service NPC icons on city maps and gathering helpers for herbalists and miners. Search and map jumps work in combat too.

![World Map search](https://raw.githubusercontent.com/BayzUI/BayzUI-MapFinder/main/docs/images/ui_en.png)

![Settings window](https://raw.githubusercontent.com/BayzUI/BayzUI-MapFinder/main/docs/images/settings_en.png)

*In-game screenshots with the addon set to English. The game client is Korean, so game text such as zone, item and spell names stays Korean. Character and player names and chat text are blurred.*

## Features

### Search
- Open the panel from the first dock button at the bottom-left of the World Map, or type `/bzmf keyword`.
- Category tabs: All / Monster / NPC / Object / Quest / Item.
- Prefix + space narrows the type: `M` monster, `R` rare, `P` tameable beast, `N` NPC, `O` object, `Q` quest, `I` item.
- Tameable beasts show family, level, attack speed and skills; the tooltip adds diet and stat modifiers.
- Gathering nodes show the skill they need.
- Click a result to open its zone with a bouncing arrow and a waypoint. Results are sorted current zone → nearest → the rest; each click moves to the next spawn.
- In combat, the panel, `/bzmf keyword` and the rare alert's "Show on map" set the tracking pin and arrow; an open World Map moves to the zone after combat. A transport icon clicked in combat opens its destination after combat.

### World Map conveniences
- Reveal unexplored areas, with an optional light-blue tint (battlefield map too).
- Player and cursor coordinates below the map.
- Level range (coloured against your level) and the fishing skill needed under the zone name.
- No map fade while moving, map backdrop darkness slider (0–100%, or the game's default).
- Boats, zeppelins, the Deeprun Tram and portals in faction colours; click one to open the destination map.

### Rare alert
- A card and a sound when a rare monster is nearby (nameplate, mouseover or target). "Show on map" marks it, and "Target" (or a raid mark) on the card sets a tracking pin and arrow at its spot. Once per 5 minutes per monster, not in dungeons or raids.

### Quest marks
- Turn-in spots of finished quests (a yellow `?` in a gold rim; grey `?` for quests in progress, optional).
- Objective spots of quests in progress, one dot colour per quest, on the World Map and the minimap.

### Town NPCs
- Small icons for innkeepers, bankers, auctioneers, flight and stable masters, class and profession trainers (class crests and profession icons), repair, general goods, food, reagent and trade supply vendors (bag icon), guild and battle masters, spirit healers and mailboxes on city maps. Hover for name and title, click for a waypoint (click again to remove). Only neutral NPCs and NPCs of your own faction are shown. Pick the kinds in the settings; regular zone maps are optional.

### Gathering helpers (Herbalism / Mining)
- Herb and ore spots on zone maps and the minimap (nearby): shown with that herb's or ore's icon, green rim for herbs, orange rim for ore, dimmed when your skill is too low. Hover for the name and the skill needed. A spot is where a node can grow, not always one that is there now.
- The game's own interact icon over the nearest herb, vein or chest in front of you; your own settings come back when turned off.
- Find Herbs / Find Minerals switched on at login and after you come back to life.
- Each helper can be turned off in the settings.

## Working with BayzUI - Quest
- The quest marks are also part of **BayzUI - Quest**. While it is enabled, the quest marks here turn themselves off and BayzUI - Quest draws them; the settings window shows one note line instead of the quest options.
- BayzUI - Quest uses the location data of this addon for its map marks, so keep both enabled.
- Search, the map conveniences, rare alerts, town NPCs and the gathering helpers always stay in this addon.

## Gamepad
- With the gamepad UI on, BayzUI windows work with a gamepad: D-pad to move, A (✕) to press, X (□) for right-click, LB/RB to scroll, B (○) to close. A key guide in your pad's button style shows under the window.
- With no game window open, press **View (Back) / Create** to move to the BayzUI frames on screen. Press it again or B to go back.
- On the World Map, View / Create moves to the BayzUI icons at the bottom left.
- To use another button: Key Bindings > AddOns > BayzUI > "Gamepad: move to / leave the BayzUI frames" (with BayzUI-MapFinder installed).

## Record sharing
- Shared by all BayzUI addons and **on by default**: quest NPCs, rare monster sightings, item drops and gathering spots you have seen yourself are shared with other BayzUI users.
- `/bzshare on` / `off`, `/bzshare channel on` / `off`, `/bzshare status`
- Map Finder also adds NPC and monster spots others have reported (NPCs missing from the data or moved) and gathering and object spots to the search results and the map.

## Commands
- `/bzmf keyword` — open the search panel and search (`P wolf` and other prefixes work)
- `/bzmf config` — settings
- `/bzmf clear` — clear the search pins and the waypoint
- `/bzmf lang <auto|ko|en|de|fr|es|ru|cn|tw>` — change the display language
- `/bzmf help` — help

Languages: English, 한국어, Deutsch, Français, Español, Русский, 简体中文, 繁體中文.

---

## 한국어

WoW Forever 월드맵에서 몬스터 · 희귀 몹 · 사냥꾼이 길들일 수 있는 야수 · NPC · 채집물/오브젝트 · 퀘스트 · 아이템 위치를 8개 언어 이름으로 바로 찾아 주는 오프라인 검색 애드온입니다. 월드맵 편의 기능, 근처 레어 몬스터 알림, 도시 지도의 주요 NPC 아이콘, 약초채집·채광 캐릭터를 위한 채집 도우미도 들어 있습니다. 검색과 지도 이동은 전투 중에도 됩니다.

![월드맵 검색](https://raw.githubusercontent.com/BayzUI/BayzUI-MapFinder/main/docs/images/ui_ko.png)

![설정창](https://raw.githubusercontent.com/BayzUI/BayzUI-MapFinder/main/docs/images/settings_ko.png)

*실제 게임 화면입니다(WoW Forever, 한국어 클라이언트). 캐릭터 · 다른 플레이어 이름과 채팅 내용은 가렸습니다.*

## 기능

### 검색
- 월드맵 왼쪽 아래 첫 번째 도킹 버튼을 누르거나 `/bzmf 검색어`를 입력합니다.
- 분류 탭: 전체 / 몬스터 / NPC / 오브젝트 / 퀘스트 / 아이템.
- 접두어 + 공백으로 종류를 좁힙니다: `M` 몬스터, `R` 희귀, `P` 사냥꾼 야수, `N` NPC, `O` 오브젝트, `Q` 퀘스트, `I` 아이템. “오그경매”처럼 붙여 쓴 약칭도 알아듣습니다.
- 사냥꾼 야수는 야수 과 · 레벨 · 공격 속도 · 기술을, 툴팁에서 먹이와 배율까지 보여 줍니다.
- 채집물은 필요한 숙련도를 함께 표시합니다.
- 결과를 누르면 그 지역 지도로 이동해 튀는 화살표와 웨이포인트를 찍습니다. 지금 있는 지역 → 가까운 순 → 나머지 순서로 정렬되고, 누를 때마다 다음 출현 위치로 넘어갑니다.
- 전투 중에는 검색창 · `/bzmf 검색어` · 레어 알림의 “지도에서 보기”가 추적 핀과 화살표만 찍고, 지도를 열어 두었으면 전투가 끝난 뒤 그 지역으로 옮깁니다. 이동 수단 아이콘은 전투 중에 누르면 전투가 끝난 뒤 도착지 지도를 엽니다.

### 월드맵 편의 기능
- 미탐험 지역 안개 제거와 푸른빛 구분(전장 지도 포함).
- 지도 아래 플레이어 · 마우스 좌표.
- 지역 이름 아래에 적정 레벨(내 레벨 대비 색)과 필요한 낚시 숙련도.
- 이동 중 지도 흐려짐 끄기, 지도 뒤 배경 어둡기 막대(0~100% 또는 게임 기본).
- 배 · 비행선 · 깊은굴 지하철 · 차원문을 진영 색 아이콘으로 표시하고, 누르면 도착지 지도를 엽니다.

### 레어 알림
- 근처에 레어 몬스터가 보이면(이름표 · 마우스오버 · 대상) 카드와 소리로 알려 주고, “지도에서 보기”로 위치를 찍습니다. 카드의 “대상 지정”(또는 징표)을 누르면 그 자리에 추적 핀과 화살표도 찍습니다. 같은 몬스터는 5분에 한 번, 던전 · 공격대에서는 알리지 않습니다.

### 퀘스트 표시
- 목표를 다 채운 퀘스트의 보고 위치(금색 테두리 안의 노란 `?`, 옵션을 켜면 진행 중인 퀘스트는 회색 `?`).
- 진행 중인 퀘스트의 목표 위치를 퀘스트마다 다른 색 점으로 월드맵과 미니맵에 표시.

### 마을 NPC 표시
- 도시 지도에 여관주인·은행원·경매인·비행 조련사·야수 관리인·직업/전문기술 교관(직업 문장·전문기술 아이콘)·수리·잡화·음식·마법 재료·직업용품 상인(가방 아이콘)·길드·전장 관리인·영혼의 치유사·우체통을 작은 아이콘으로 표시합니다. 가리키면 이름과 칭호, 누르면 웨이포인트(한 번 더 누르면 해제). 상대 진영 NPC는 빼고 중립과 내 진영 NPC만 나옵니다. 설정에서 종류를 고르고, 일반 지역 지도 표시는 선택입니다.

### 채집 도우미 (약초채집 · 채광)
- 약초 · 광맥이 자랄 수 있는 자리를 그 약초 · 광석의 아이콘으로 지역 지도와 미니맵(가까운 곳)에 표시합니다. 약초는 초록, 광맥은 주황 테두리이고 숙련도가 모자라면 흐리게 나옵니다. 가리키면 이름과 필요 숙련도. 자랄 수 있는 자리일 뿐 항상 있지는 않습니다.
- 앞에 있는 가장 가까운 약초 · 광맥 · 상자 위에 게임 기본 상호작용 아이콘을 띄웁니다. 끄면 원래 설정으로 돌아갑니다.
- 접속할 때와 부활한 뒤에 약초 찾기 · 광물 찾기를 자동으로 켭니다.
- 설정에서 하나씩 끌 수 있습니다.

## BayzUI - Quest와 함께 쓰기
- 퀘스트 표시는 **BayzUI - Quest**에도 들어 있습니다. BayzUI - Quest가 켜져 있으면 이 애드온의 퀘스트 표시는 저절로 꺼지고 BayzUI - Quest가 그립니다. 설정창에는 퀘스트 옵션 대신 안내 한 줄이 나옵니다.
- BayzUI - Quest는 지도 표시에 이 애드온의 위치 정보를 쓰므로 두 애드온을 함께 켜 둡니다.
- 검색 · 월드맵 편의 기능 · 레어 알림 · 마을 NPC 표시 · 채집 도우미는 언제나 이 애드온이 맡습니다.

## 게임패드
- 게임패드 UI를 켜면 BayzUI 창을 패드로 다룰 수 있습니다. 방향키로 이동, A(✕)로 누르기, X(□)로 오른쪽 클릭, LB/RB로 스크롤, B(○)로 닫기입니다. 창 아래에 연결된 패드 모양으로 키 안내가 나옵니다.
- 블리자드 창이 열려 있지 않을 때 **보기(Back) / Create 버튼**을 누르면 화면의 BayzUI 프레임으로 이동합니다. 다시 누르거나 B를 누르면 돌아갑니다.
- 세계지도에서는 보기 / Create 버튼으로 왼쪽 아래 BayzUI 아이콘에 갑니다.
- 다른 버튼을 쓰려면: 설정 > 단축키 > 애드온 > BayzUI > "게임패드: BayzUI 창으로 이동/돌아가기" (BayzUI-MapFinder 설치 시)

## 기록 공유
- 모든 BayzUI 애드온이 함께 쓰며 **기본으로 켜져 있습니다**. 직접 확인한 퀘스트 NPC, 희귀 몬스터 목격, 아이템 드롭, 채집 위치를 다른 BayzUI 사용자와 나눕니다.
- `/bzshare on` / `off` (또는 `/공유`), `/bzshare channel on` / `off`, `/bzshare status`
- 이 애드온은 다른 사용자가 알려 준 NPC·몬스터 위치(데이터에 없거나 자리가 바뀐 NPC)와 채집·오브젝트 위치도 검색 결과와 지도에 더합니다.

## 명령어
- `/bzmf 검색어` — 검색창을 열고 바로 검색 (`P 늑대`처럼 접두어 사용 가능)
- `/bzmf config` (`설정`) — 설정창
- `/bzmf clear` — 지도에 찍은 검색 핀과 웨이포인트 지우기
- `/bzmf lang <auto|ko|en|de|fr|es|ru|cn|tw>` — 표시 언어 변경
- `/bzmf help` — 도움말

지원 언어: English, 한국어, Deutsch, Français, Español, Русский, 简体中文, 繁體中文.

---

**Support:** If you find this addon useful, you can support its development. [Buy Me a Coffee ☕](https://buymeacoffee.com/qqhrqqhr2)

**후원:** 애드온이 도움이 되셨다면 개발 후원으로 응원해 주세요. [Buy Me a Coffee ☕](https://buymeacoffee.com/qqhrqqhr2)

---

**Data credits:** Monster, object, vendor and item-drop spots come from **Classic-DB** of the CMaNGOS project ([cmangos/classic-db](https://github.com/cmangos/classic-db), GNU GPL v3). Its license ships with the addon (`LICENSE-DATA.md`).

**데이터 출처:** 몬스터·물체 출현 위치와 아이템 판매·드롭 위치는 CMaNGOS 프로젝트의 **Classic-DB**([cmangos/classic-db](https://github.com/cmangos/classic-db), GNU GPL v3)에서 가져왔습니다. 라이선스 파일(`LICENSE-DATA.md`)을 애드온에 함께 넣었습니다.

---

## Part of the BayzUI Suite (19 Modular Addons)

All **BayzUI** addons share a unified look, combat-safe architecture, gamepad navigation, and optional cross-addon integrations:

| Addon | Focus | Slash |
|---|---|---|
| [BayzUI - Bags](https://www.curseforge.com/wow/addons/bayzui-bags) | Categorized bags & empty bag groups, alt bank viewer, AH price history, gold ledger & quick junk bar for WoW Forever. | `/bzbags, /bzb` |
| [BayzUI - Best Gear](https://www.curseforge.com/wow/addons/bayzui-best-gear) | Find BiS & instant gear upgrades for DPS/Tank/Heal with drop sources, crafting, quests, wishlist & 3-color bag arrows. | `/bzgear, /bzbis, /내템` |
| [BayzUI - Buff & Dispel](https://www.curseforge.com/wow/addons/bayzui-buff-dispel) | Compact party & raid grid for one-click class buffs and instant poison/disease/curse/magic dispels, combat-safe. | `/bzbd, /버프해제` |
| [BayzUI - Data](https://www.curseforge.com/wow/addons/bayzui-data) | Shared offline database for the BayzUI suite: items, Forever drops, raids, dungeons, quests, recipes & NPC spots. | `/bzdata` |
| [BayzUI - Druid Forms](https://www.curseforge.com/wow/addons/bayzui-druid-forms) | Smart one-button druid shapeshift automatically choosing aquatic, travel, cat, bear or indoor form with zero taint. | `/bzdf, /드루이드` |
| [BayzUI - Dungeon Guide](https://www.curseforge.com/wow/addons/bayzui-dungeon-guide) | WoW Forever 2D/3D dungeon & raid routes with live in-dungeon position tracking, shortest-path nav, loot & LFG search. | `/bzdg, /bzdrg, /던전` |
| [BayzUI - Error Catcher](https://www.curseforge.com/wow/addons/bayzui-error-catcher) | Lightweight Lua error, taint & blocked-action catcher with clean stack traces and one-click copy for WoW Forever. | `/bzerr, /오류` |
| [BayzUI - Fishing](https://www.curseforge.com/wow/addons/bayzui-fishing) | One-key fishing with automatic lure & rod swap, catch journal, session stats and guild-shared fish pool map markers. | `/bzfish, /낚시` |
| [BayzUI - Flight Map](https://www.curseforge.com/wow/addons/bayzui-flight-map) | Clean dedicated flight master map displaying taxi points, travel times and flight costs without world map icon clutter. | `/bzfl, /bzflight` |
| [BayzUI - Font Changer](https://www.curseforge.com/wow/addons/bayzui-font-changer) | Customize fonts and scaling independently for game UI, chat frames, floating combat numbers and nameplates (CJK ready). | `/bzfont, /글꼴` |
| [BayzUI - Frame Mover](https://www.curseforge.com/wow/addons/bayzui-frame-mover) | Drag, Ctrl+Wheel resize and permanently save positions for default WoW UI frames with combat-safe layout restoration. | `/bzmv, /bzmove, /창이동` |
| [BayzUI - Group Finder](https://www.curseforge.com/wow/addons/bayzui-group-finder) | Auto-sorted LFG dungeon chat board, easy recruitment poster, watch/ignore player notes & 100% silent addon layer swap. | `/bzgf, /파티찾기` |
| [BayzUI - Map Finder](https://www.curseforge.com/wow/addons/bayzui-map-finder) **(this addon)** | Offline world map database for NPCs, mobs, quests, hunter pets, herb/ore heatmaps, road routing & 3D waypoint arrow. | `/bzmf, /bzmap` |
| [BayzUI - Professions](https://www.curseforge.com/wow/addons/bayzui-professions) | Browse learned & unlearned profession recipes in one tabbed window, track alt crafters and inspect reagent usage tooltips. | `/bzpr, /전문기술, /제조법` |
| [BayzUI - Quest](https://www.curseforge.com/wow/addons/bayzui-quest) | All-in-one Forever quest tracker, map pins, auto accept/turn-in, Tier 0.5/1 & Undermine tracker, PvP Hub & XP summary. | `/bzq, /bzquest` |
| [BayzUI - Tooltip](https://www.curseforge.com/wow/addons/bayzui-tooltip) | Modern unified tooltips with live auction prices, 7-day trends, gear score, unit inspect, guild info & alt bag counts. | `/bzt, /bztip, /툴팁` |
| [BayzUI - Translator](https://www.curseforge.com/wow/addons/bayzui-chat-translator) | Real-time 9-language chat translator (EN/KO/ZH/JA/RU/DE/FR/ES) with WoW terms, gamer slang dictionary & spam filter. | `/bztr, /번역` |
| [BayzUI - Unit Frames](https://www.curseforge.com/wow/addons/bayzui-unit-frames) | Sleek player, target, focus, pet, party & raid unit frames with threat glow, castbars, heal prediction & raid readiness. | `/bzuf, /유닛프레임` |
| [BayzUI - Utility Bar](https://www.curseforge.com/wow/addons/bayzui-utility-bar) | Auto-grouped utility action bar for potions, food, hearthstone, class buffs, professions & cooldowns with clean styling. | `/bzub, /bzbar` |

## BayzUI 통합 애드온 시리즈 (19종)

모든 **BayzUI** 애드온은 통일된 디자인·전투 안전 구조·게임패드 조작 및 상호 연동을 지원합니다:

| 애드온 | 주요 기능 | 명령어 |
|---|---|---|
| [BayzUI - Bags](https://www.curseforge.com/wow/addons/bayzui-bags) | 분류별 통합 가방·가방 종류별 빈 칸 분류, 부캐 가방·은행, 경매장 시세 그래프·장바구니, 골드 원장, 잡템 빠른 삭제. | `/bzbags, /bzb` |
| [BayzUI - Best Gear](https://www.curseforge.com/wow/addons/bayzui-best-gear) | 직업·레벨별 BiS 및 즉시 업그레이드 장비 탐색, 던전·제작·퀘스트 출처 안내, 위시리스트, 가방 3색 업그레이드 화살표. | `/bzgear, /bzbis, /내템` |
| [BayzUI - Buff & Dispel](https://www.curseforge.com/wow/addons/bayzui-buff-dispel) | 파티·공격대 직업 버프와 독·질병·저주·마법 디버프 해제를 클릭 한 번으로 시전하는 전투 안전 보조 그리드. | `/bzbd, /버프해제` |
| [BayzUI - Data](https://www.curseforge.com/wow/addons/bayzui-data) | BayzUI 애드온들이 함께 쓰는 오프라인 게임 자료 (아이템, Forever 드롭, 던전·레이드, 제조법, 퀘스트, NPC 위치). | `/bzdata` |
| [BayzUI - Druid Forms](https://www.curseforge.com/wow/addons/bayzui-druid-forms) | 단축키 하나로 물속·야외·실내·전투 상황에 맞는 드루이드 변신을 자동 선택하는 전투 안전 원버튼 변신 애드온. | `/bzdf, /드루이드` |
| [BayzUI - Dungeon Guide](https://www.curseforge.com/wow/addons/bayzui-dungeon-guide) | WoW Forever 2D/3D 던전·레이드 공략 경로, 던전 내 실시간 위치 추정·최단 경로 내비게이션, 드롭 필터, LFG 바로가기. | `/bzdg, /bzdrg, /던전` |
| [BayzUI - Error Catcher](https://www.curseforge.com/wow/addons/bayzui-error-catcher) | Lua 오류·애드온 차단·경고를 깔끔한 창에 모아 원클릭으로 복사할 수 있는 경량 오류 수집기. | `/bzerr, /오류` |
| [BayzUI - Fishing](https://www.curseforge.com/wow/addons/bayzui-fishing) | 원버튼 낚시, 자동 미끼·낚싯대 착용, 세션 통계, 어종 도감, 세계지도 낚시 포인트·물고기 떼 공유. | `/bzfish, /낚시` |
| [BayzUI - Flight Map](https://www.curseforge.com/wow/addons/bayzui-flight-map) | 비행 조련사 대화 시 다른 애드온 아이콘 없이 목적지·요금·예상 비행 시간만 깔끔하게 보여주는 전용 비행 지도. | `/bzfl, /bzflight` |
| [BayzUI - Font Changer](https://www.curseforge.com/wow/addons/bayzui-font-changer) | 게임 UI·채팅창·전투 숫자·이름표의 글꼴과 크기를 각각 자유롭게 바꾸는 다국어(한글/CJK 완벽 대응) 글꼴 변경기. | `/bzfont, /글꼴` |
| [BayzUI - Frame Mover](https://www.curseforge.com/wow/addons/bayzui-frame-mover) | 기본 게임 UI 창을 드래그로 자유롭게 이동·저장하고 Ctrl+마우스 휠로 크기를 조절하는 전투 안전 창 이동기. | `/bzmv, /bzmove, /창이동` |
| [BayzUI - Group Finder](https://www.curseforge.com/wow/addons/bayzui-group-finder) | 채팅 파티 모집 글 던전별 자동 정리, 모집 글 작성기, 관심·차단 플레이어 메모, 채팅 도배 없는 100% 무음 위상 이동. | `/bzgf, /파티찾기` |
| [BayzUI - Map Finder](https://www.curseforge.com/wow/addons/bayzui-map-finder) **(현재 애드온)** | 오프라인 월드맵 몬스터·NPC·퀘스트·사냥꾼 야수 검색, 서식지 히트맵, 도로 경로 안내, 시체 웨이포인트 화살표. | `/bzmf, /bzmap` |
| [BayzUI - Professions](https://www.curseforge.com/wow/addons/bayzui-professions) | 전문 기술 창 옆에 배우지 않은 전문 기술 탭을 추가해 전체 제조법·획득처·재료 용도·부캐 보유 기술을 한눈에 확인. | `/bzpr, /전문기술, /제조법` |
| [BayzUI - Quest](https://www.curseforge.com/wow/addons/bayzui-quest) | 퀘스트 추적기·지도 핀·자동 수락/완료(호위 보호), Forever Tier 0.5/1·언더마인 일일·PvP 허브·레벨업 성장 요약. | `/bzq, /bzquest` |
| [BayzUI - Tooltip](https://www.curseforge.com/wow/addons/bayzui-tooltip) | 캐릭터·NPC·아이템·주문·퀘스트 통합 스타일 툴팁, 경매장 시세·7일 추세, 장비 점수·살펴보기, 부캐 보유 수량. | `/bzt, /bztip, /툴팁` |
| [BayzUI - Translator](https://www.curseforge.com/wow/addons/bayzui-chat-translator) | 9개 언어(한·영·중·일·러·독·불·스) 실시간 채팅 번역, 와우 용어·게임 은어 사전 내장, 스팸 필터 지원. | `/bztr, /번역` |
| [BayzUI - Unit Frames](https://www.curseforge.com/wow/addons/bayzui-unit-frames) | 내 캐릭터·대상·대상의 대상·주시·소환수·파티·공격대 통합 유닛프레임, 시전바, 위협 강조, 공격대 준비 점검 창. | `/bzuf, /유닛프레임` |
| [BayzUI - Utility Bar](https://www.curseforge.com/wow/addons/bayzui-utility-bar) | 물약·음식·귀환석·전문기술·직업 보조 스킬을 자동 분류해 보여주는 깔끔한 전투 안전 유틸리티 단축바. | `/bzub, /bzbar` |
