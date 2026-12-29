local _, ns = ...
local type, pairs, ipairs, tonumber, tostring, select, pcall = type, pairs, ipairs, tonumber, tostring, select, pcall

local LocaleRegistry = ns.LocaleRegistry or {}
ns.LocaleRegistry = LocaleRegistry

local L_EN = {
    title = "BayzUI - Map Finder",
    subtitle = "Monster · NPC · Object · Quest · Item Location Search",
    tipLeft = "Left-click: Expand/collapse search panel",
    tipRight = "Right-click: Reset icon position",
    tipDrag = "Drag: Move icon",
    searchHint = "Search monster, NPC, quest, item, or role...",
    catAll = "All",
    catMonster = "Monster",
    catNpc = "NPC",
    catObj = "Object",
    catQuest = "Quest",
    catItem = "Item",
    clearPins = "Clear Pins",
    settings = "Settings",
    language = "Language",
    langAuto = "Auto",
    autoAlign = "Auto-align map button (Bottom-Left)",
    autoWaypoint = "Set map waypoint pin when selecting a result",
    revealMap = "Reveal unexplored areas on World Map",
    revealTint = "Tint unexplored areas (Light Blue)",
    showCoords = "Show player & cursor coordinates on World Map",
    showZoneLevels = "Show zone level & fishing skill on World Map",
    noMapFade = "Disable map fade while character is moving",
    mapBackdrop = "Map backdrop darkness",
    mapBackdropDefault = "Default",
    showTransit = "Show boats, zeppelins, trams, portals & zone exits on World Map",
    playerCoord = "Player",
    cursorCoord = "Cursor",
    coordsMoveTip = "Drag to move · Right-click: back to the default place",
    fishingSkill = "Fishing",
    herbSkill = "Herbalism",
    mineSkill = "Mining",
    transitClick = "Click: Open destination map",
    zoneExitTo = "To %s",
    transitClickZone = "Click: Open this zone's map",
    petLineFmt = "Tameable Beast: %s (%s) · Speed %ss",
    petDietFmt = "Diet: %s · Stats: DMG %d%% / ARM %d%% / HP %d%%",
    petSkillFmt = "Learns: %s",
    resetPos = "Reset Position",
    donate = "Support",
    donateText = "If BayzUI - Map Finder helps you, consider supporting the author!\nCopy the URL below with Ctrl+C and open it in your browser.",
    searchingRow = "[Searching...] (%d%%)",
    searchingStatus = "[Searching...] %d%% · %d found",
    resultsFmt = "%d matches (showing %d–%d)",
    noResults = "No matching locations found.",
    noCoords = "No coordinates available.",
    coordFmt = "%s (%.1f, %.1f) · Location %d/%d",
    worldCoordFmt = "Continent %d · (%.0f, %.0f) · Location %d/%d",
    locCountFmt = "%s · %d locations",
    rowTipClick = "Click: Show location on World Map",
    combatNote = "Cannot change map zone during combat.",
    rareAlert = "Alert when a rare monster is nearby",
    rareAlertSound = "Play a sound with rare alerts",
    rareTitle = "Rare nearby",
    rareShowMap = "Show on map",
    rareTarget = "Target",
    rareTargetTip = "Targets it and, when its spot is known, sets a tracking pin and arrow.",
    rareUnlisted = "Not yet in the search database",
    help = "/bzmf [keyword] : search (P + space: hunter pets)   /bzmf config : settings",
    padOpenMap = "With the gamepad on, open the World Map first, then search.",
    gatherShared = "Gathered here by an BayzUI user",
    spotShared = "Spot shared by BayzUI users",
    gatherBlackLotusBonus = "Bonus: 1-3% extra Black Lotus chance",
}

local LOCALES = {
    enUS = L_EN,
    koKR = setmetatable({
        title = "BayzUI - Map Finder",
        subtitle = "몬스터 · 야수 · NPC · 오브젝트 · 퀘스트 · 아이템 위치 검색",
        tipLeft = "왼쪽 클릭: 검색창 펼치기/접기",
        tipRight = "오른쪽 클릭: 아이콘 위치 초기화",
        tipDrag = "드래그: 아이콘 위치 이동",
        searchHint = "몬스터, 야수(P ), NPC, 퀘스트, 역할 검색...",
        catAll = "전체",
        catMonster = "몬스터",
        catNpc = "NPC",
        catObj = "오브젝트",
        catQuest = "퀘스트",
        catItem = "아이템",
        clearPins = "핀 지우기",
        settings = "설정",
        language = "언어",
        langAuto = "자동",
        autoAlign = "지도 버튼 왼쪽 하단 자동 정렬",
        autoWaypoint = "검색 결과 선택 시 지도 추적 핀(웨이포인트) 자동 표시",
        revealMap = "월드맵 미탐험 지역 안개 제거",
        revealTint = "미탐험 지역 구분 색상(푸른빛) 적용",
        showCoords = "월드맵 플레이어 · 마우스 좌표 표시",
        showZoneLevels = "월드맵 지역 적정 레벨 · 낚시 숙련도 표시",
        noMapFade = "캐릭터 이동 중 월드맵 반투명화 해제",
        mapBackdrop = "지도 뒤 배경 어둡기",
        mapBackdropDefault = "기본",
        showTransit = "월드맵 배 · 비행선 · 지하철 · 차원문 · 지역 입구 표시",
        playerCoord = "플레이어",
        cursorCoord = "마우스",
        coordsMoveTip = "끌어서 옮기기 · 오른쪽 클릭: 처음 위치로",
        fishingSkill = "낚시",
        herbSkill = "약초채집",
        mineSkill = "채광",
        transitClick = "클릭: 도착지 지도로 바로 이동",
        zoneExitTo = "%s 가는 길",
        transitClickZone = "클릭: 이 지역 지도 열기",
        petLineFmt = "사냥꾼 야수: %s (%s) · 공속 %s초",
        petDietFmt = "먹이: %s · 배율: 공격 %d%% / 방어 %d%% / 생명력 %d%%",
        petSkillFmt = "습득 기술: %s",
        resetPos = "위치 초기화",
        donate = "후원하기",
        donateText = "BayzUI - Map Finder가 도움이 되셨다면 후원으로 응원해 주세요!\n아래 주소를 Ctrl+C로 복사해 브라우저에 붙여넣으세요.",
        searchingRow = "[검색중...] (%d%%)",
        searchingStatus = "[검색중...] %d%% · %d개 발견",
        resultsFmt = "검색 결과 %d개 (%d–%d 표시)",
        noResults = "일치하는 위치 정보가 없습니다.",
        noCoords = "좌표 정보가 없습니다.",
        coordFmt = "%s (%.1f, %.1f) · 위치 %d/%d",
        worldCoordFmt = "대륙 %d · (%.0f, %.0f) · 위치 %d/%d",
        locCountFmt = "%s · 출현 위치 %d곳",
        rowTipClick = "클릭: 월드맵에 위치 표시 (여러 곳이면 순서대로 이동)",
        combatNote = "전투 중에는 지도를 이동할 수 없습니다.",
        rareAlert = "근처에 레어 몬스터가 나타나면 알림",
        rareAlertSound = "레어 알림 소리 재생",
        rareTitle = "근처에 레어 몬스터",
        rareShowMap = "지도에서 보기",
        rareTarget = "대상 지정",
        rareTargetTip = "대상으로 잡고, 위치를 알면 추적 핀과 화살표를 찍습니다.",
        rareUnlisted = "아직 검색 DB에 없는 레어",
        help = "/bzmf [검색어] : 지도 검색 (P + 공백: 야수 검색)   /bzmf config : 설정",
        padOpenMap = "게임패드 사용 중에는 지도를 먼저 연 뒤 검색하세요.",
        gatherShared = "BayzUI 사용자가 여기서 채집함",
        spotShared = "BayzUI 사용자가 알려 준 위치",
        gatherBlackLotusBonus = "보너스: 검은 연꽃 추가 획득 가능 (1~3%)",
    }, { __index = L_EN }),
    deDE = setmetatable({
        title = "BayzUI - Map Finder",
        subtitle = "Monster · Wildtier · NSC · Objekt · Quest · Gegenstand Suche",
        tipLeft = "Linksklick: Suchfenster ein-/ausklappen",
        tipRight = "Rechtsklick: Symbolposition zurücksetzen",
        tipDrag = "Ziehen: Symbol verschieben",
        searchHint = "Name, Wildtier (P ) oder Rolle suchen...",
        catAll = "Alle",
        catMonster = "Monster",
        catNpc = "NSC",
        catObj = "Objekt",
        catQuest = "Quest",
        catItem = "Item",
        clearPins = "Pins löschen",
        settings = "Einstellungen",
        language = "Sprache",
        langAuto = "Auto",
        autoAlign = "Schaltfläche unten links automatisch anordnen",
        autoWaypoint = "Karten-Wegpunkt bei Auswahl automatisch setzen",
        revealMap = "Unerforschte Gebiete auf der Weltkarte aufdecken",
        revealTint = "Unerforschte Gebiete farblich hervorheben",
        showCoords = "Spieler- & Mauskoordinaten auf der Weltkarte zeigen",
        showZoneLevels = "Gebietsstufen & Angelfertigkeit auf der Weltkarte zeigen",
        noMapFade = "Karten-Verblassen beim Bewegen deaktivieren",
        mapBackdrop = "Map backdrop darkness",
        mapBackdropDefault = "Default",
        showTransit = "Schiffe, Zeppeline, Tiefenbahn, Portale & Zonenübergänge anzeigen",
        playerCoord = "Spieler",
        cursorCoord = "Maus",
        coordsMoveTip = "Ziehen zum Verschieben · Rechtsklick: zurück an die Standardstelle",
        fishingSkill = "Angeln",
        herbSkill = "Kräuterkunde",
        mineSkill = "Bergbau",
        transitClick = "Klick: Zielkarte öffnen",
        zoneExitTo = "Nach %s",
        transitClickZone = "Klick: Karte dieser Zone öffnen",
        petLineFmt = "Zähmbares Wildtier: %s (%s) · Tempo %ss",
        petDietFmt = "Futter: %s · Werte: SCH %d%% / RÜS %d%% / GES %d%%",
        petSkillFmt = "Lehrt: %s",
        resetPos = "Position zurücksetzen",
        donate = "Unterstützen",
        donateText = "Wenn dir BayzUI - Map Finder hilft, unterstütze den Autor gerne!\nKopiere die Adresse unten mit Strg+C in deinen Browser.",
        searchingRow = "[Suche läuft...] (%d%%)",
        searchingStatus = "[Suche läuft...] %d%% · %d gefunden",
        resultsFmt = "%d Treffer (%d–%d angezeigt)",
        noResults = "Keine passenden Orte gefunden.",
        noCoords = "Keine Koordinaten verfügbar.",
        coordFmt = "%s (%.1f, %.1f) · Punkt %d/%d",
        worldCoordFmt = "Kontinent %d · (%.0f, %.0f) · Punkt %d/%d",
        locCountFmt = "%s · %d Orte",
        rowTipClick = "Klick: Position auf der Weltkarte zeigen",
        combatNote = "Kartenzone kann im Kampf nicht gewechselt werden.",
        rareAlert = "Hinweis, wenn ein seltener Gegner in der Nähe ist",
        rareAlertSound = "Ton bei Hinweisen auf seltene Gegner",
        rareTitle = "Seltener Gegner in der Nähe",
        rareShowMap = "Auf Karte zeigen",
        rareTarget = "Anvisieren",
        rareTargetTip = "Visiert es an und setzt, wenn der Ort bekannt ist, einen Wegpunkt mit Pfeil.",
        rareUnlisted = "Noch nicht in der Suchdatenbank",
        help = "/bzmf [Begriff] : Suche (P + Leertaste: Jägertiere)   /bzmf config : Einstellungen",
        padOpenMap = "Mit aktiviertem Gamepad zuerst die Weltkarte öffnen, dann suchen.",
        gatherShared = "Hier von einem BayzUI-Nutzer gesammelt",
        spotShared = "Von BayzUI-Nutzern gemeldeter Ort",
        gatherBlackLotusBonus = "Bonus: 1-3 % Chance auf extra Schwarzen Lotus",
    }, { __index = L_EN }),
    frFR = setmetatable({
        title = "BayzUI - Map Finder",
        subtitle = "Recherche : Monstre · Familier · PNJ · Objet · Quête · Article",
        tipLeft = "Clic gauche : Déplier/replier la recherche",
        tipRight = "Clic droit : Réinitialiser la position de l'icône",
        tipDrag = "Glisser : Déplacer l'icône",
        searchHint = "Chercher un nom, familier (P ) ou rôle...",
        catAll = "Tout",
        catMonster = "Monstre",
        catNpc = "PNJ",
        catObj = "Objet",
        catQuest = "Quête",
        catItem = "Objet+",
        clearPins = "Effacer pins",
        settings = "Paramètres",
        language = "Langue",
        langAuto = "Auto",
        autoAlign = "Aligner automatiquement en bas à gauche",
        autoWaypoint = "Placer un repère de carte lors de la sélection",
        revealMap = "Révéler les zones inexplorées sur la carte du monde",
        revealTint = "Colorer les zones inexplorées",
        showCoords = "Afficher les coordonnées joueur et curseur",
        showZoneLevels = "Afficher le niveau des zones et de pêche",
        noMapFade = "Désactiver la transparence de la carte en déplacement",
        mapBackdrop = "Map backdrop darkness",
        mapBackdropDefault = "Default",
        showTransit = "Afficher bateaux, zeppelins, tram, portails et sorties de zone",
        playerCoord = "Joueur",
        cursorCoord = "Curseur",
        coordsMoveTip = "Glisser pour déplacer · Clic droit : position par défaut",
        fishingSkill = "Pêche",
        herbSkill = "Herboristerie",
        mineSkill = "Minage",
        transitClick = "Clic : Ouvrir la carte de destination",
        zoneExitTo = "Vers %s",
        transitClickZone = "Clic : ouvrir la carte de cette zone",
        petLineFmt = "Bête domptable : %s (%s) · Vitesse %ss",
        petDietFmt = "Régime : %s · Stats : DGT %d%% / ARM %d%% / PV %d%%",
        petSkillFmt = "Apprend : %s",
        resetPos = "Réinitialiser la position",
        donate = "Soutenir",
        donateText = "Si BayzUI - Map Finder vous aide, pensez à soutenir l'auteur !\nCopiez l'adresse ci-dessous avec Ctrl+C dans votre navigateur.",
        searchingRow = "[Recherche...] (%d%%)",
        searchingStatus = "[Recherche...] %d%% · %d trouvé(s)",
        resultsFmt = "%d résultats (%d–%d affichés)",
        noResults = "Aucun emplacement trouvé.",
        noCoords = "Aucune coordonnée disponible.",
        coordFmt = "%s (%.1f, %.1f) · Point %d/%d",
        worldCoordFmt = "Continent %d · (%.0f, %.0f) · Point %d/%d",
        locCountFmt = "%s · %d emplacements",
        rowTipClick = "Clic : Afficher l'emplacement sur la carte",
        combatNote = "Impossible de changer de carte en combat.",
        rareAlert = "Alerte quand un monstre rare est à proximité",
        rareAlertSound = "Jouer un son avec les alertes de monstre rare",
        rareTitle = "Monstre rare à proximité",
        rareShowMap = "Voir sur la carte",
        rareTarget = "Cibler",
        rareTargetTip = "Le cible et, si son emplacement est connu, place un repère avec une flèche.",
        rareUnlisted = "Pas encore dans la base de recherche",
        help = "/bzmf [mot-clé] : recherche (P + espace : familiers)   /bzmf config : paramètres",
        padOpenMap = "Avec la manette activée, ouvrez d'abord la carte du monde, puis cherchez.",
        gatherShared = "Récolté ici par un utilisateur BayzUI",
        spotShared = "Lieu signalé par des utilisateurs BayzUI",
        gatherBlackLotusBonus = "Bonus : 1-3 % de chance de Lotus noir en plus",
    }, { __index = L_EN }),
    esES = setmetatable({
        title = "BayzUI - Map Finder",
        subtitle = "Buscador: Monstruo · Bestia · PNJ · Objeto · Misión · Ítem",
        tipLeft = "Clic izq.: Desplegar/plegar buscador",
        tipRight = "Clic der.: Restablecer posición del icono",
        tipDrag = "Arrastrar: Mover icono",
        searchHint = "Buscar nombre, bestia (P ) o rol...",
        catAll = "Todo",
        catMonster = "Monstruo",
        catNpc = "PNJ",
        catObj = "Objeto",
        catQuest = "Misión",
        catItem = "Ítem",
        clearPins = "Borrar pines",
        settings = "Opciones",
        language = "Idioma",
        langAuto = "Auto",
        autoAlign = "Alinear botón automáticamente abajo a la izquierda",
        autoWaypoint = "Marcar punto de ruta en el mapa al seleccionar",
        revealMap = "Revelar zonas inexploradas en el mapa del mundo",
        revealTint = "Colorear las zonas inexploradas",
        showCoords = "Mostrar coordenadas del jugador y del cursor",
        showZoneLevels = "Mostrar nivel de zona y habilidad de pesca",
        noMapFade = "Desactivar atenuación del mapa al moverse",
        mapBackdrop = "Map backdrop darkness",
        mapBackdropDefault = "Default",
        showTransit = "Mostrar barcos, zepelines, tranvía, portales y salidas de zona",
        playerCoord = "Jugador",
        cursorCoord = "Cursor",
        coordsMoveTip = "Arrastra para mover · Clic derecho: volver al sitio inicial",
        fishingSkill = "Pesca",
        herbSkill = "Herboristería",
        mineSkill = "Minería",
        transitClick = "Clic: Abrir mapa de destino",
        zoneExitTo = "Hacia %s",
        transitClickZone = "Clic: abrir el mapa de esta zona",
        petLineFmt = "Bestia domesticable: %s (%s) · Vel. %ss",
        petDietFmt = "Dieta: %s · Estad.: DAÑ %d%% / ARM %d%% / SALUD %d%%",
        petSkillFmt = "Enseña: %s",
        resetPos = "Restablecer posición",
        donate = "Apoyar",
        donateText = "¡Si BayzUI - Map Finder te ayuda, considera apoyar al autor!\nCopia el enlace con Ctrl+C y pégalo en tu navegador.",
        searchingRow = "[Buscando...] (%d%%)",
        searchingStatus = "[Buscando...] %d%% · %d encontrado(s)",
        resultsFmt = "%d resultados (mostrando %d–%d)",
        noResults = "No se encontraron ubicaciones.",
        noCoords = "Sin coordenadas.",
        coordFmt = "%s (%.1f, %.1f) · Punto %d/%d",
        worldCoordFmt = "Continente %d · (%.0f, %.0f) · Punto %d/%d",
        locCountFmt = "%s · %d ubicaciones",
        rowTipClick = "Clic: Mostrar ubicación en el mapa",
        combatNote = "No se puede cambiar de mapa en combate.",
        rareAlert = "Avisar cuando haya un monstruo raro cerca",
        rareAlertSound = "Reproducir sonido con los avisos de monstruo raro",
        rareTitle = "Monstruo raro cerca",
        rareShowMap = "Ver en el mapa",
        rareTarget = "Seleccionar",
        rareTargetTip = "Lo selecciona y, si se conoce su lugar, marca un punto de ruta con flecha.",
        rareUnlisted = "Aún no está en la base de búsqueda",
        help = "/bzmf [término] : buscar (P + espacio: mascotas de cazador)   /bzmf config : opciones",
        padOpenMap = "Con el mando activado, abre primero el mapa del mundo y luego busca.",
        gatherShared = "Recolectado aquí por un usuario de BayzUI",
        spotShared = "Lugar indicado por usuarios de BayzUI",
        gatherBlackLotusBonus = "Extra: 1-3 % de prob. de Loto negro adicional",
    }, { __index = L_EN }),
    ruRU = setmetatable({
        title = "BayzUI - Map Finder",
        subtitle = "Поиск: Монстр · Питомец · НИП · Объект · Задание · Предмет",
        tipLeft = "ЛКМ: Развернуть/свернуть окно поиска",
        tipRight = "ПКМ: Сбросить позицию значка",
        tipDrag = "Перетаскивание: Переместить значок",
        searchHint = "Поиск по имени, питомцу (P ) или роли...",
        catAll = "Все",
        catMonster = "Монстр",
        catNpc = "НИП",
        catObj = "Объект",
        catQuest = "Задание",
        catItem = "Предмет",
        clearPins = "Убрать метки",
        settings = "Настройки",
        language = "Язык",
        langAuto = "Авто",
        autoAlign = "Автовыравнивание кнопки (снизу слева)",
        autoWaypoint = "Ставить путевую точку на карте при выборе",
        revealMap = "Открыть неисследованные зоны на карте мира",
        revealTint = "Подсвечивать неисследованные зоны цветом",
        showCoords = "Показывать координаты игрока и курсора",
        showZoneLevels = "Показывать уровни зон и навык рыбной ловли",
        noMapFade = "Отключить прозрачность карты при движении",
        mapBackdrop = "Map backdrop darkness",
        mapBackdropDefault = "Default",
        showTransit = "Показывать корабли, дирижабли, поезд, порталы и выходы из зон",
        playerCoord = "Игрок",
        cursorCoord = "Курсор",
        coordsMoveTip = "Перетащите, чтобы переместить · ПКМ: на место по умолчанию",
        fishingSkill = "Рыбная ловля",
        herbSkill = "Травничество",
        mineSkill = "Горное дело",
        transitClick = "Клик: Открыть карту назначения",
        zoneExitTo = "Путь: %s",
        transitClickZone = "Клик: открыть карту этой зоны",
        petLineFmt = "Приручаемый зверь: %s (%s) · Скор. %sс",
        petDietFmt = "Рацион: %s · Хар-ки: УРН %d%% / БРН %d%% / ЗДР %d%%",
        petSkillFmt = "Обучает: %s",
        resetPos = "Сбросить позицию",
        donate = "Поддержать",
        donateText = "Если BayzUI - Map Finder вам помогает, поддержите автора!\nСкопируйте ссылку ниже (Ctrl+C) и откройте в браузере.",
        searchingRow = "[Поиск...] (%d%%)",
        searchingStatus = "[Поиск...] %d%% · найдено: %d",
        resultsFmt = "Найдено: %d (показано %d–%d)",
        noResults = "Подходящих мест не найдено.",
        noCoords = "Координаты отсутствуют.",
        coordFmt = "%s (%.1f, %.1f) · Точка %d/%d",
        worldCoordFmt = "Континент %d · (%.0f, %.0f) · Точка %d/%d",
        locCountFmt = "%s · точек: %d",
        rowTipClick = "Клик: Показать местоположение на карте мира",
        combatNote = "Нельзя переключать карту в бою.",
        rareAlert = "Оповещать о редком монстре поблизости",
        rareAlertSound = "Звук при оповещении о редком монстре",
        rareTitle = "Редкий монстр рядом",
        rareShowMap = "Показать на карте",
        rareTarget = "Выбрать цель",
        rareTargetTip = "Выбирает цель и, если место известно, ставит путевую точку со стрелкой.",
        rareUnlisted = "Пока нет в базе поиска",
        help = "/bzmf [запрос] : поиск (P + пробел: питомцы охотника)   /bzmf config : настройки",
        padOpenMap = "При включённом геймпаде сначала откройте карту мира, затем ищите.",
        gatherShared = "Здесь собирал пользователь BayzUI",
        spotShared = "Место от пользователей BayzUI",
        gatherBlackLotusBonus = "Бонус: шанс 1-3% на доп. Чёрный лотос",
    }, { __index = L_EN }),
    zhCN = setmetatable({
        title = "BayzUI - Map Finder",
        subtitle = "怪物 · 猎人宠物 · NPC · 物体 · 任务 · 物品位置搜索",
        tipLeft = "左键点击：展开/收起搜索面板",
        tipRight = "右键点击：重置图标位置",
        tipDrag = "拖动：移动图标",
        searchHint = "搜索怪物、猎人野兽(P )、NPC或职能...",
        catAll = "全部",
        catMonster = "怪物",
        catNpc = "NPC",
        catObj = "物体",
        catQuest = "任务",
        catItem = "物品",
        clearPins = "清除标记",
        settings = "设置",
        language = "语言",
        langAuto = "自动",
        autoAlign = "地图按钮左下角自动对齐",
        autoWaypoint = "选择搜索结果时自动设置地图追踪点",
        revealMap = "世界地图去除未探索区域迷雾",
        revealTint = "未探索区域显示区分色调",
        showCoords = "在世界地图显示玩家与鼠标坐标",
        showZoneLevels = "在世界地图显示区域等级与钓鱼技能",
        noMapFade = "移动时取消世界地图半透明渐隐",
        mapBackdrop = "Map backdrop darkness",
        mapBackdropDefault = "Default",
        showTransit = "显示船只、飞艇、地铁、传送门与区域出入口位置",
        playerCoord = "玩家",
        cursorCoord = "鼠标",
        coordsMoveTip = "拖动以移动 · 右键：回到默认位置",
        fishingSkill = "钓鱼",
        herbSkill = "草药学",
        mineSkill = "采矿",
        transitClick = "点击：打开目的地地图",
        zoneExitTo = "通往%s",
        transitClickZone = "点击：打开此地区地图",
        petLineFmt = "可驯服野兽：%s (%s) · 攻速 %s秒",
        petDietFmt = "食物：%s · 属性：伤害 %d%% / 护甲 %d%% / 生命 %d%%",
        petSkillFmt = "可学技能：%s",
        resetPos = "重置位置",
        donate = "赞助支持",
        donateText = "如果 BayzUI - Map Finder 对您有帮助，欢迎赞助支持作者！\n按 Ctrl+C 复制下方链接并在浏览器中打开。",
        searchingRow = "[搜索中...] (%d%%)",
        searchingStatus = "[搜索中...] %d%% · 已找到 %d 个",
        resultsFmt = "共 %d 条结果（显示 %d–%d）",
        noResults = "未找到匹配的位置信息。",
        noCoords = "无坐标数据。",
        coordFmt = "%s (%.1f, %.1f) · 位置 %d/%d",
        worldCoordFmt = "大陆 %d · (%.0f, %.0f) · 位置 %d/%d",
        locCountFmt = "%s · %d 处位置",
        rowTipClick = "点击：在世界地图上显示位置",
        combatNote = "战斗中无法切换地图区域。",
        rareAlert = "附近出现稀有怪物时提醒",
        rareAlertSound = "稀有怪物提醒时播放音效",
        rareTitle = "附近有稀有怪物",
        rareShowMap = "在地图上显示",
        rareTarget = "选为目标",
        rareTargetTip = "选为目标，若知道位置则设置追踪点和箭头。",
        rareUnlisted = "尚未收录于搜索数据库",
        help = "/bzmf [关键词]：搜索（P + 空格：猎人宠物）   /bzmf config：设置",
        padOpenMap = "启用手柄时，请先打开世界地图再搜索。",
        gatherShared = "BayzUI 用户曾在此采集",
        spotShared = "BayzUI 用户分享的位置",
        gatherBlackLotusBonus = "额外奖励：1-3% 几率额外获得黑莲花",
    }, { __index = L_EN }),
    zhTW = setmetatable({
        title = "BayzUI - Map Finder",
        subtitle = "怪物 · 獵人寵物 · NPC · 物體 · 任務 · 物品位置搜尋",
        tipLeft = "左鍵點擊：展開/收合搜尋面板",
        tipRight = "右鍵點擊：重置圖示位置",
        tipDrag = "拖曳：移動圖示",
        searchHint = "搜尋怪物、獵人野獸(P )、NPC或職能...",
        catAll = "全部",
        catMonster = "怪物",
        catNpc = "NPC",
        catObj = "物體",
        catQuest = "任務",
        catItem = "物品",
        clearPins = "清除標記",
        settings = "設定",
        language = "語言",
        langAuto = "自動",
        autoAlign = "地圖按鈕左下角自動對齊",
        autoWaypoint = "選擇搜尋結果時自動設定地圖追蹤點",
        revealMap = "世界地圖去除未探索區域迷霧",
        revealTint = "未探索區域顯示區分色調",
        showCoords = "在世界地圖顯示玩家與滑鼠座標",
        showZoneLevels = "在世界地圖顯示區域等級與釣魚技能",
        noMapFade = "移動時取消世界地圖半透明漸隱",
        mapBackdrop = "Map backdrop darkness",
        mapBackdropDefault = "Default",
        showTransit = "顯示船隻、飛艇、地鐵、傳送門與區域出入口位置",
        playerCoord = "玩家",
        cursorCoord = "滑鼠",
        coordsMoveTip = "拖曳以移動 · 右鍵：回到預設位置",
        fishingSkill = "釣魚",
        herbSkill = "草藥學",
        mineSkill = "採礦",
        transitClick = "點擊：開啟目的地地圖",
        zoneExitTo = "通往%s",
        transitClickZone = "點擊：開啟此地區地圖",
        petLineFmt = "可馴服野獸：%s (%s) · 攻速 %s秒",
        petDietFmt = "食物：%s · 屬性：傷害 %d%% / 護甲 %d%% / 生命 %d%%",
        petSkillFmt = "可學技能：%s",
        resetPos = "重置位置",
        donate = "贊助支持",
        donateText = "如果 BayzUI - Map Finder 對您有幫助，歡迎贊助支持作者！\n按 Ctrl+C 複製下方連結並在瀏覽器中開啟。",
        searchingRow = "[搜尋中...] (%d%%)",
        searchingStatus = "[搜尋中...] %d%% · 已找到 %d 個",
        resultsFmt = "共 %d 筆結果（顯示 %d–%d）",
        noResults = "找不到符合的位置資訊。",
        noCoords = "無座標資料。",
        coordFmt = "%s (%.1f, %.1f) · 位置 %d/%d",
        worldCoordFmt = "大陸 %d · (%.0f, %.0f) · 位置 %d/%d",
        locCountFmt = "%s · %d 處位置",
        rowTipClick = "點擊：在世界地圖上顯示位置",
        combatNote = "戰鬥中無法切換地圖區域。",
        rareAlert = "附近出現稀有怪物時提醒",
        rareAlertSound = "稀有怪物提醒時播放音效",
        rareTitle = "附近有稀有怪物",
        rareShowMap = "在地圖上顯示",
        rareTarget = "選為目標",
        rareTargetTip = "選為目標，若知道位置則設定追蹤點和箭頭。",
        rareUnlisted = "尚未收錄於搜尋資料庫",
        help = "/bzmf [關鍵字]：搜尋（P + 空白：獵人寵物）   /bzmf config：設定",
        padOpenMap = "啟用手把時，請先開啟世界地圖再搜尋。",
        gatherShared = "BayzUI 使用者曾在此採集",
        spotShared = "BayzUI 使用者分享的位置",
        gatherBlackLotusBonus = "額外獎勵：1-3% 機率額外獲得黑蓮花",
    }, { __index = L_EN }),
}
LOCALES.esMX = LOCALES.esES
LOCALES.enGB = LOCALES.enUS

local LANG_OPTIONS = {
    { code = "auto", label = "Auto" },
    { code = "koKR", label = "한국어" },
    { code = "enUS", label = "English" },
    { code = "deDE", label = "Deutsch" },
    { code = "frFR", label = "Français" },
    { code = "esES", label = "Español" },
    { code = "ruRU", label = "Русский" },
    { code = "zhCN", label = "简体中文" },
    { code = "zhTW", label = "繁體中文" },
}

local LANG_ALIASES = {
    auto = "auto",
    ko = "koKR", kokr = "koKR",
    en = "enUS", enus = "enUS", engb = "enUS",
    de = "deDE", dede = "deDE",
    fr = "frFR", frfr = "frFR",
    es = "esES", eses = "esES", esmx = "esES",
    ru = "ruRU", ruru = "ruRU",
    cn = "zhCN", zhcn = "zhCN",
    tw = "zhTW", zhtw = "zhTW",
}

local OPTION_TIPS_KO = {
    autoAlign      = "월드맵 왼쪽 하단에 BayzUI 시리즈 지도 버튼들을 순서대로 자동 정렬합니다. 끄면 드래그해 원하는 위치에 자유 배치할 수 있습니다.",
    autoWaypoint   = "검색 결과를 클릭했을 때 화살표 마커와 함께 블리자드 기본 지도 추적 핀(웨이포인트)을 자동으로 찍어 줍니다.",
    revealMap      = "아직 방문하지 않아 가려져 있는 월드맵 및 전장 지도의 미탐험 지역 지형을 모두 보여줍니다.",
    revealTint     = "안개가 제거된 미탐험 지역에 은은한 푸른빛 색조를 입혀, 이미 탐험한 지역과 아직 가보지 않은 지역을 구분합니다.",
    showCoords     = "월드맵 하단 중앙에 현재 내 캐릭터의 좌표와 마우스 커서가 가리키는 좌표를 실시간으로 표시합니다.",
    showZoneLevels = "월드맵에서 지역 이름을 가리키면 그 아래에 해당 지역의 적정 캐릭터 레벨 범위와 낚시 필요 숙련도를 표시합니다.",
    noMapFade      = "캐릭터가 이동하는 동안 월드맵 창이 반투명하게 흐려지는 현상을 해제하여 선명하게 유지합니다.",
    mapBackdrop    = "전체 화면 월드맵을 열었을 때 지도 뒤 화면이 어두워지는 정도를 정합니다(0%는 투명, 100%는 완전히 검게). '기본'이면 게임 기본 모습을 그대로 둡니다. 막대 오른쪽의 '기본' 버튼으로 되돌릴 수 있습니다.",
    showTransit    = "월드맵에 대륙 간 배 항구, 비행선 탑승장, 깊은굴 지하철, 주요 차원문 위치를 표시하며 클릭 시 도착지 지도로 이동합니다. 지역 지도에는 이웃 지역으로 가는 입구(BayzUI 사용자가 지나간 곳)도 문 아이콘으로 표시합니다.",
    rareAlert      = "주변 몬스터 이름표·마우스오버·대상에서 레어 몬스터를 찾으면 화면 위쪽에 카드로 알려 줍니다. 같은 몬스터는 5분에 한 번만 알리고, 던전·공격대 안이나 이미 죽은 몬스터는 알리지 않습니다.",
    rareAlertSound = "레어 알림 카드가 뜰 때 짧은 지도 신호음을 함께 재생합니다.",
}

local OPTION_TIPS_EN = {
    autoAlign      = "Automatically aligns BayzUI series map buttons vertically at the bottom-left of the World Map. Uncheck to drag freely.",
    autoWaypoint   = "Automatically places a map waypoint pin in addition to the arrow marker when clicking a search result.",
    revealMap      = "Reveals unexplored fog-of-war areas on the World Map and Battlefield Map.",
    revealTint     = "Applies a light blue tint to revealed unexplored areas so you can distinguish them from explored areas.",
    showCoords     = "Displays your player coordinates and mouse cursor coordinates at the bottom of the World Map.",
    showZoneLevels = "Shows the recommended character level range and required fishing skill under the zone name on the World Map.",
    noMapFade      = "Prevents the World Map from turning semi-transparent while your character is moving.",
    mapBackdrop    = "Sets how dark the screen behind the full-screen World Map gets (0% clear, 100% fully black). 'Default' leaves the game's own look unchanged; use the 'Default' button next to the slider to go back.",
    showTransit    = "Displays boat harbors, zeppelin towers, Deeprun Tram stations, and portals on the World Map. Click a pin to open its destination map. Zone maps also show the ways into neighbouring zones (where BayzUI users walked through) as door marks.",
    rareAlert      = "Shows a card at the top of the screen when a rare monster appears on a nameplate, mouseover, or target. Each monster alerts at most once every 5 minutes; dungeons, raids, and dead monsters are ignored.",
    rareAlertSound = "Plays a short map ping sound when a rare alert card appears.",
}

ns.L_EN = L_EN
ns.LOCALES = LOCALES
ns.LANG_OPTIONS = LANG_OPTIONS
ns.LANG_ALIASES = LANG_ALIASES
ns.OPTION_TIPS_KO = OPTION_TIPS_KO
ns.OPTION_TIPS_EN = OPTION_TIPS_EN

local OPTION_TIPS_OTHER = {
    deDE = {
        autoAlign = "Richtet die Kartenknöpfe der BayzUI-Reihe automatisch untereinander unten links auf der Weltkarte aus. Deaktivieren, um sie frei zu ziehen.",
        autoWaypoint = "Setzt beim Klick auf ein Suchergebnis zusätzlich zum Pfeil einen Kartenwegpunkt.",
        revealMap = "Deckt unerforschte Gebiete auf der Welt- und der Schlachtfeldkarte auf.",
        revealTint = "Färbt aufgedeckte, unerforschte Gebiete leicht blau, damit man sie von erkundeten unterscheiden kann.",
        showCoords = "Zeigt unten auf der Weltkarte deine Koordinaten und die des Mauszeigers.",
        showZoneLevels = "Zeigt unter dem Gebietsnamen auf der Weltkarte die empfohlene Stufe und die nötige Angelfertigkeit.",
        noMapFade = "Verhindert, dass die Weltkarte beim Laufen halbtransparent wird.",
        mapBackdrop = "Sets how dark the screen behind the full-screen World Map gets (0% clear, 100% fully black). 'Default' leaves the game's own look unchanged; use the 'Default' button next to the slider to go back.",
        showTransit = "Zeigt Häfen, Zeppelintürme, Stationen der Tiefenbahn und Portale auf der Weltkarte. Ein Klick auf eine Markierung öffnet die Zielkarte. Zonenkarten zeigen auch die Übergänge in Nachbarzonen (wo BayzUI-Nutzer durchgegangen sind) als Türsymbole.",
        rareAlert = "Zeigt oben eine Karte, wenn ein seltenes Monster per Namensplakette, Mauszeiger oder Ziel erscheint. Höchstens alle 5 Minuten pro Monster; Dungeons, Schlachtzüge und tote Monster werden ignoriert.",
        rareAlertSound = "Spielt einen kurzen Kartenton, wenn eine Warnung für ein seltenes Monster erscheint.",
    },
    frFR = {
        autoAlign = "Aligne automatiquement les boutons de carte BayzUI en colonne en bas à gauche de la carte du monde. Décochez pour les déplacer librement.",
        autoWaypoint = "Ajoute un point de passage sur la carte en plus de la flèche quand vous cliquez sur un résultat.",
        revealMap = "Révèle les zones inexplorées sur la carte du monde et la carte de champ de bataille.",
        revealTint = "Teinte en bleu clair les zones révélées pour les distinguer des zones explorées.",
        showCoords = "Affiche vos coordonnées et celles du curseur en bas de la carte du monde.",
        showZoneLevels = "Affiche sous le nom de zone le niveau conseillé et la compétence de pêche requise.",
        noMapFade = "Empêche la carte du monde de devenir semi-transparente quand vous vous déplacez.",
        mapBackdrop = "Sets how dark the screen behind the full-screen World Map gets (0% clear, 100% fully black). 'Default' leaves the game's own look unchanged; use the 'Default' button next to the slider to go back.",
        showTransit = "Affiche ports, tours de zeppelin, stations du tram des profondeurs et portails sur la carte du monde. Cliquez sur un repère pour ouvrir la carte de destination. Les cartes de zone montrent aussi les passages vers les zones voisines (empruntés par des joueurs BayzUI) avec une icône de porte.",
        rareAlert = "Affiche une carte en haut de l'écran quand un monstre rare apparaît (barre de nom, survol ou cible). Une alerte au plus toutes les 5 minutes par monstre ; donjons, raids et monstres morts ignorés.",
        rareAlertSound = "Joue un court son de carte quand une alerte de monstre rare apparaît.",
    },
    esES = {
        autoAlign = "Alinea automáticamente en columna los botones de mapa de BayzUI abajo a la izquierda del mapa del mundo. Desmárcalo para moverlos libremente.",
        autoWaypoint = "Al pulsar un resultado, coloca un punto de ruta en el mapa además de la flecha.",
        revealMap = "Revela las zonas sin explorar en el mapa del mundo y en el de campo de batalla.",
        revealTint = "Tiñe de azul claro las zonas reveladas para distinguirlas de las exploradas.",
        showCoords = "Muestra tus coordenadas y las del cursor en la parte inferior del mapa del mundo.",
        showZoneLevels = "Muestra bajo el nombre de la zona el nivel recomendado y la habilidad de pesca necesaria.",
        noMapFade = "Evita que el mapa del mundo se vuelva semitransparente mientras te mueves.",
        mapBackdrop = "Sets how dark the screen behind the full-screen World Map gets (0% clear, 100% fully black). 'Default' leaves the game's own look unchanged; use the 'Default' button next to the slider to go back.",
        showTransit = "Muestra puertos, torres de zepelín, estaciones del Tranvía Subterráneo y portales en el mapa del mundo. Pulsa un marcador para abrir el mapa de destino. Los mapas de zona también muestran los pasos a las zonas vecinas (por donde pasaron usuarios de BayzUI) con un icono de puerta.",
        rareAlert = "Muestra una tarjeta arriba cuando aparece un monstruo raro (placa de nombre, ratón u objetivo). Como máximo un aviso cada 5 minutos por monstruo; se ignoran mazmorras, bandas y monstruos muertos.",
        rareAlertSound = "Reproduce un breve sonido de mapa cuando aparece un aviso de monstruo raro.",
    },
    ruRU = {
        autoAlign = "Автоматически выстраивает кнопки BayzUI столбиком в левом нижнем углу карты мира. Снимите флажок, чтобы перемещать их свободно.",
        autoWaypoint = "При щелчке по результату ставит путевую точку на карте в дополнение к стрелке.",
        revealMap = "Открывает неисследованные области на карте мира и карте поля боя.",
        revealTint = "Подкрашивает открытые неисследованные области голубым, чтобы отличать их от исследованных.",
        showCoords = "Показывает внизу карты мира ваши координаты и координаты курсора.",
        showZoneLevels = "Показывает под названием зоны рекомендуемые уровни и нужный навык рыбной ловли.",
        noMapFade = "Не даёт карте мира становиться полупрозрачной во время движения.",
        mapBackdrop = "Sets how dark the screen behind the full-screen World Map gets (0% clear, 100% fully black). 'Default' leaves the game's own look unchanged; use the 'Default' button next to the slider to go back.",
        showTransit = "Показывает пристани, башни дирижаблей, станции Подземки и порталы на карте мира. Щелчок по метке открывает карту пункта назначения. На картах зон также показаны проходы в соседние зоны (где проходили пользователи BayzUI) значком двери.",
        rareAlert = "Показывает карточку вверху экрана, когда редкий монстр появляется на индикаторе, под курсором или в цели. Не чаще раза в 5 минут на монстра; подземелья, рейды и мёртвые монстры не учитываются.",
        rareAlertSound = "Проигрывает короткий звук карты при появлении оповещения о редком монстре.",
    },
    zhCN = {
        autoAlign = "自动将 BayzUI 系列地图按钮竖向排列在世界地图左下角。取消勾选可自由拖动。",
        autoWaypoint = "点击搜索结果时，除箭头外还自动放置地图路径点。",
        revealMap = "在世界地图和战场地图上显示未探索区域。",
        revealTint = "将显示出的未探索区域染成浅蓝色，以便与已探索区域区分。",
        showCoords = "在世界地图底部显示你的坐标和鼠标坐标。",
        showZoneLevels = "在世界地图区域名称下方显示建议等级范围和所需钓鱼技能。",
        noMapFade = "防止角色移动时世界地图变为半透明。",
        mapBackdrop = "Sets how dark the screen behind the full-screen World Map gets (0% clear, 100% fully black). 'Default' leaves the game's own look unchanged; use the 'Default' button next to the slider to go back.",
        showTransit = "在世界地图上显示港口、飞艇塔、矿道地铁站和传送门。点击标记可打开目的地地图。 区域地图上还会用门图标标出通往相邻区域的出入口（BayzUI 用户走过的地方）。",
        rareAlert = "稀有怪物出现在姓名板、鼠标指向或目标中时，在屏幕上方显示提示卡。每个怪物最多每 5 分钟提醒一次，忽略地下城、团队副本和已死亡的怪物。",
        rareAlertSound = "稀有提示卡出现时播放简短的地图提示音。",
    },
    zhTW = {
        autoAlign = "自動將 BayzUI 系列地圖按鈕直向排列在世界地圖左下角。取消勾選可自由拖曳。",
        autoWaypoint = "點擊搜尋結果時，除箭頭外還自動放置地圖路徑點。",
        revealMap = "在世界地圖和戰場地圖上顯示未探索區域。",
        revealTint = "將顯示出的未探索區域染成淺藍色，以便與已探索區域區分。",
        showCoords = "在世界地圖底部顯示你的座標和滑鼠座標。",
        showZoneLevels = "在世界地圖區域名稱下方顯示建議等級範圍和所需釣魚技能。",
        noMapFade = "防止角色移動時世界地圖變為半透明。",
        mapBackdrop = "Sets how dark the screen behind the full-screen World Map gets (0% clear, 100% fully black). 'Default' leaves the game's own look unchanged; use the 'Default' button next to the slider to go back.",
        showTransit = "在世界地圖上顯示港口、飛艇塔、礦道地鐵站和傳送門。點擊標記可開啟目的地地圖。 區域地圖上也會用門圖示標出通往相鄰區域的出入口（BayzUI 使用者走過的地方）。",
        rareAlert = "稀有怪物出現在名條、滑鼠指向或目標中時，在畫面上方顯示提示卡。每隻怪物最多每 5 分鐘提醒一次，忽略地城、團隊副本和已死亡的怪物。",
        rareAlertSound = "稀有提示卡出現時播放簡短的地圖提示音。",
    },
}
OPTION_TIPS_OTHER.esMX = OPTION_TIPS_OTHER.esES
ns.OPTION_TIPS_OTHER = OPTION_TIPS_OTHER

function ns.SynchronizeActiveLocale()
    local clientLoc = (GetLocale and GetLocale()) or "enUS"
    if clientLoc == "esMX" then clientLoc = "esES" elseif clientLoc == "enGB" then clientLoc = "enUS" end
    local userPref = (ns.DB and ns.DB.lang) or "auto"
    if userPref ~= "auto" and LOCALES[userPref] then
        ns.activeLocale = userPref
    else
        ns.activeLocale = LOCALES[clientLoc] and clientLoc or "enUS"
    end
    ns.L_ACTIVE = LOCALES[ns.activeLocale] or L_EN

    if ns.SharedData and ns.SharedData.UseLocale then pcall(ns.SharedData.UseLocale, ns.activeLocale) end
end

ns.SynchronizeActiveLocale()

ns.L = setmetatable({}, {
    __index = function(_, k)
        local active = ns.L_ACTIVE or L_EN
        return active[k] or L_EN[k]
    end,
})

LocaleRegistry.SynchronizeActiveLocale = ns.SynchronizeActiveLocale

L_EN.transitQueued = "The map will open after combat ends."
L_EN.transitFailed = "Could not open map %d."
LOCALES.koKR.transitQueued = "전투가 끝나면 선택한 지도를 엽니다."
LOCALES.koKR.transitFailed = "지도를 열지 못했습니다. 지도 번호: %d"
LOCALES.deDE.transitQueued = "Die Karte wird nach dem Kampf geöffnet."
LOCALES.deDE.transitFailed = "Karte %d konnte nicht geöffnet werden."
LOCALES.frFR.transitQueued = "La carte s'ouvrira après le combat."
LOCALES.frFR.transitFailed = "Impossible d'ouvrir la carte %d."
LOCALES.esES.transitQueued = "El mapa se abrirá al terminar el combate."
LOCALES.esES.transitFailed = "No se pudo abrir el mapa %d."
LOCALES.ruRU.transitQueued = "Карта откроется после завершения боя."
LOCALES.ruRU.transitFailed = "Не удалось открыть карту %d."
LOCALES.zhCN.transitQueued = "战斗结束后将打开所选地图。"
LOCALES.zhCN.transitFailed = "无法打开地图%d。"
LOCALES.zhTW.transitQueued = "戰鬥結束後將開啟所選地圖。"
LOCALES.zhTW.transitFailed = "無法開啟地圖%d。"

L_EN.questLogPins = "Show turn-in spots of finished quests on the map"
L_EN.questLogPinsAll = "Also show spots of quests still in progress"
L_EN.questPinReady = "Ready to turn in"
L_EN.questPinActive = "In progress"
L_EN.questPinHint = "Quest giver or turn-in spot · Click: waypoint (again: remove)"
LOCALES.koKR.questLogPins = "완료한 퀘스트의 보고 위치를 지도에 표시"
LOCALES.koKR.questLogPinsAll = "진행 중인 퀘스트 위치도 표시"
LOCALES.koKR.questPinReady = "보고 가능"
LOCALES.koKR.questPinActive = "진행 중"
LOCALES.koKR.questPinHint = "퀘스트를 주거나 받는 곳 · 클릭: 웨이포인트 설정 (한 번 더: 해제)"
LOCALES.deDE.questLogPins = "Abgabeorte fertiger Quests auf der Karte zeigen"
LOCALES.deDE.questLogPinsAll = "Auch Orte laufender Quests zeigen"
LOCALES.deDE.questPinReady = "Bereit zur Abgabe"
LOCALES.deDE.questPinActive = "In Arbeit"
LOCALES.deDE.questPinHint = "Questgeber oder Abgabeort · Klick: Wegpunkt (erneut: entfernen)"
LOCALES.frFR.questLogPins = "Afficher sur la carte où rendre les quêtes terminées"
LOCALES.frFR.questLogPinsAll = "Afficher aussi les quêtes en cours"
LOCALES.frFR.questPinReady = "Prête à rendre"
LOCALES.frFR.questPinActive = "En cours"
LOCALES.frFR.questPinHint = "Donneur ou lieu de remise · Clic : point de passage (à nouveau : retirer)"
LOCALES.esES.questLogPins = "Mostrar en el mapa dónde entregar misiones terminadas"
LOCALES.esES.questLogPinsAll = "Mostrar también misiones en curso"
LOCALES.esES.questPinReady = "Lista para entregar"
LOCALES.esES.questPinActive = "En curso"
LOCALES.esES.questPinHint = "Lugar de inicio o entrega · Clic: punto de ruta (otra vez: quitar)"
LOCALES.ruRU.questLogPins = "Показывать на карте, где сдать выполненные задания"
LOCALES.ruRU.questLogPinsAll = "Показывать и незавершённые задания"
LOCALES.ruRU.questPinReady = "Можно сдать"
LOCALES.ruRU.questPinActive = "Выполняется"
LOCALES.ruRU.questPinHint = "Где взять или сдать задание · Клик: путевая точка (ещё раз: убрать)"
LOCALES.zhCN.questLogPins = "在地图上显示已完成任务的交付地点"
LOCALES.zhCN.questLogPinsAll = "同时显示进行中的任务地点"
LOCALES.zhCN.questPinReady = "可交付"
LOCALES.zhCN.questPinActive = "进行中"
LOCALES.zhCN.questPinHint = "任务接取或交付地点 · 点击：设置路径点（再次点击：取消）"
LOCALES.zhTW.questLogPins = "在地圖上顯示已完成任務的交付地點"
LOCALES.zhTW.questLogPinsAll = "同時顯示進行中的任務地點"
LOCALES.zhTW.questPinReady = "可交付"
LOCALES.zhTW.questPinActive = "進行中"
LOCALES.zhTW.questPinHint = "任務接取或交付地點 · 點擊：設定路徑點（再次點擊：取消）"
OPTION_TIPS_KO.questLogPins = "퀘스트 목록에서 목표를 모두 채운 퀘스트의 보고 위치(퀘스트를 주거나 받는 NPC 위치)를 월드맵에 물음표로 표시합니다. 클릭하면 웨이포인트를 찍습니다."
OPTION_TIPS_KO.questLogPinsAll = "아직 진행 중인 퀘스트도 퀘스트를 주거나 받는 위치를 회색 물음표로 함께 표시합니다."
OPTION_TIPS_EN.questLogPins = "Marks with a question mark on the World Map where to turn in quests in your log whose objectives are done (the quest giver / turn-in NPC). Click a mark to set a waypoint."
OPTION_TIPS_EN.questLogPinsAll = "Also shows the quest giver / turn-in spots of quests still in progress, with a grey question mark."
OPTION_TIPS_OTHER.deDE.questLogPins = "Markiert auf der Weltkarte mit einem Fragezeichen, wo fertige Quests aus deinem Log abgegeben werden. Klick setzt einen Wegpunkt."
OPTION_TIPS_OTHER.deDE.questLogPinsAll = "Zeigt auch Questgeber und Abgabeorte laufender Quests mit grauem Fragezeichen."
OPTION_TIPS_OTHER.frFR.questLogPins = "Indique d'un point d'interrogation sur la carte du monde où rendre les quêtes terminées de votre journal. Un clic place un point de passage."
OPTION_TIPS_OTHER.frFR.questLogPinsAll = "Affiche aussi, en gris, les donneurs et lieux de remise des quêtes en cours."
OPTION_TIPS_OTHER.esES.questLogPins = "Marca con un signo de interrogación en el mapa del mundo dónde entregar las misiones terminadas de tu registro. Clic: punto de ruta."
OPTION_TIPS_OTHER.esES.questLogPinsAll = "Muestra también, en gris, dónde se inician o entregan las misiones en curso."
OPTION_TIPS_OTHER.ruRU.questLogPins = "Отмечает на карте мира знаком вопроса, где сдать выполненные задания из журнала. Клик ставит путевую точку."
OPTION_TIPS_OTHER.ruRU.questLogPinsAll = "Также показывает серым, где берутся и сдаются незавершённые задания."
OPTION_TIPS_OTHER.zhCN.questLogPins = "在世界地图上用问号标出任务日志中已完成任务的交付地点。点击可设置路径点。"
OPTION_TIPS_OTHER.zhCN.questLogPinsAll = "同时用灰色问号显示进行中任务的接取或交付地点。"
OPTION_TIPS_OTHER.zhTW.questLogPins = "在世界地圖上用問號標出任務日誌中已完成任務的交付地點。點擊可設定路徑點。"
OPTION_TIPS_OTHER.zhTW.questLogPinsAll = "同時用灰色問號顯示進行中任務的接取或交付地點。"

L_EN.questObjectivePins = "Show objective spots of quests in progress (map and minimap)"
L_EN.questObjHint = "Click: waypoint (again: remove)"
L_EN.questObjArea = "Quest area"
L_EN.questObjGuess = "(likely: creatures named like the item)"
L_EN.questObjMention = "(named in the quest text)"
L_EN.questObjSearch = "(a place to search for this quest)"
L_EN.questGuideTo = "%s > %s - %s (%.1f, %.1f)"
L_EN.questGuideNone = "%s: no known place to guide to"
LOCALES.koKR.questObjectivePins = "진행 중인 퀘스트 목표 위치 표시 (지도·미니맵)"
LOCALES.koKR.questObjHint = "클릭: 웨이포인트 설정 (한 번 더: 해제)"
LOCALES.koKR.questObjArea = "퀘스트 지역"
LOCALES.koKR.questObjGuess = "(추정 위치: 아이템 이름이 들어간 몬스터)"
LOCALES.koKR.questObjMention = "(퀘스트 설명에 나온 곳)"
LOCALES.koKR.questObjSearch = "(이 퀘스트에서 찾아볼 곳)"
LOCALES.koKR.questGuideTo = "%s > %s - %s (%.1f, %.1f)"
LOCALES.koKR.questGuideNone = "%s: 안내할 위치를 찾지 못했습니다"
LOCALES.deDE.questObjectivePins = "Zielorte laufender Quests zeigen (Karte und Minikarte)"
LOCALES.deDE.questObjHint = "Klick: Wegpunkt (erneut: entfernen)"
LOCALES.deDE.questObjArea = "Questgebiet"
LOCALES.deDE.questObjGuess = "(vermutet: Kreaturen mit ähnlichem Namen)"
LOCALES.deDE.questObjMention = "(im Questtext genannt)"
LOCALES.deDE.questObjSearch = "(hier für diese Quest suchen)"
LOCALES.deDE.questGuideTo = "%s > %s - %s (%.1f, %.1f)"
LOCALES.deDE.questGuideNone = "%s: kein bekannter Ort"
LOCALES.frFR.questObjectivePins = "Afficher les objectifs des quêtes en cours (carte et minicarte)"
LOCALES.frFR.questObjHint = "Clic : point de passage (à nouveau : retirer)"
LOCALES.frFR.questObjArea = "Zone de quête"
LOCALES.frFR.questObjGuess = "(probable : créatures au nom proche)"
LOCALES.frFR.questObjMention = "(cité dans le texte de la quête)"
LOCALES.frFR.questObjSearch = "(lieu à fouiller pour cette quête)"
LOCALES.frFR.questGuideTo = "%s > %s - %s (%.1f, %.1f)"
LOCALES.frFR.questGuideNone = "%s : aucun lieu connu"
LOCALES.esES.questObjectivePins = "Mostrar objetivos de misiones en curso (mapa y minimapa)"
LOCALES.esES.questObjHint = "Clic: punto de ruta (otra vez: quitar)"
LOCALES.esES.questObjArea = "Zona de misión"
LOCALES.esES.questObjGuess = "(probable: criaturas de nombre parecido)"
LOCALES.esES.questObjMention = "(mencionado en el texto de la misión)"
LOCALES.esES.questObjSearch = "(lugar donde buscar para esta misión)"
LOCALES.esES.questGuideTo = "%s > %s - %s (%.1f, %.1f)"
LOCALES.esES.questGuideNone = "%s: ningún lugar conocido"
LOCALES.ruRU.questObjectivePins = "Показывать цели текущих заданий (карта и миникарта)"
LOCALES.ruRU.questObjHint = "Клик: путевая точка (ещё раз: убрать)"
LOCALES.ruRU.questObjArea = "Район задания"
LOCALES.ruRU.questObjGuess = "(предположительно: существа с похожим именем)"
LOCALES.ruRU.questObjMention = "(упомянуто в тексте задания)"
LOCALES.ruRU.questObjSearch = "(место для поиска по заданию)"
LOCALES.ruRU.questGuideTo = "%s > %s - %s (%.1f, %.1f)"
LOCALES.ruRU.questGuideNone = "%s: место неизвестно"
LOCALES.zhCN.questObjectivePins = "显示进行中任务的目标位置（地图和小地图）"
LOCALES.zhCN.questObjHint = "点击：设置路径点（再次点击：取消）"
LOCALES.zhCN.questObjArea = "任务区域"
LOCALES.zhCN.questObjGuess = "（推测：名称相近的怪物）"
LOCALES.zhCN.questObjMention = "（任务说明中提到的地点）"
LOCALES.zhCN.questObjSearch = "（此任务可寻找的地点）"
LOCALES.zhCN.questGuideTo = "%s > %s - %s (%.1f, %.1f)"
LOCALES.zhCN.questGuideNone = "%s：没有可指引的地点"
LOCALES.zhTW.questObjectivePins = "顯示進行中任務的目標位置（地圖和小地圖）"
LOCALES.zhTW.questObjHint = "點擊：設定路徑點（再次點擊：取消）"
LOCALES.zhTW.questObjArea = "任務區域"
LOCALES.zhTW.questObjGuess = "（推測：名稱相近的怪物）"
LOCALES.zhTW.questObjMention = "（任務說明中提到的地點）"
LOCALES.zhTW.questObjSearch = "（此任務可尋找的地點）"
L_EN.gatherSpotHint = "A place where it can grow (not always there)"
LOCALES.koKR.gatherSpotHint = "자랄 수 있는 자리입니다 (항상 있지는 않음)"
LOCALES.deDE.gatherSpotHint = "Ein Ort, an dem es wachsen kann (nicht immer da)"
LOCALES.frFR.gatherSpotHint = "Un endroit où il peut apparaître (pas toujours là)"
LOCALES.esES.gatherSpotHint = "Un lugar donde puede aparecer (no siempre está)"
LOCALES.ruRU.gatherSpotHint = "Место, где он может появиться (не всегда есть)"
LOCALES.zhCN.gatherSpotHint = "可能生长的位置（不一定总有）"
LOCALES.zhTW.gatherSpotHint = "可能生長的位置（不一定總有）"
LOCALES.zhTW.questGuideTo = "%s > %s - %s (%.1f, %.1f)"
LOCALES.zhTW.questGuideNone = "%s：沒有可指引的地點"
OPTION_TIPS_KO.questObjectivePins = "목표를 아직 다 채우지 않은 퀘스트의 처치 대상 몬스터와 오브젝트 위치를 퀘스트마다 다른 색 점으로 월드맵과 미니맵에 표시합니다. 게임이 알려 주는 퀘스트 지역은 큰 고리로 표시합니다. 점을 클릭하면 웨이포인트를 찍습니다."
OPTION_TIPS_EN.questObjectivePins = "Shows where the monsters and objects named in your unfinished quest objectives are, as coloured dots (one colour per quest) on the World Map and the minimap. The game's own quest area gets a larger ring. Click a dot to set a waypoint."
OPTION_TIPS_OTHER.deDE.questObjectivePins = "Zeigt Monster und Objekte aus den Zielen laufender Quests als farbige Punkte (eine Farbe pro Quest) auf Weltkarte und Minikarte. Das Questgebiet des Spiels erhält einen größeren Ring. Klick setzt einen Wegpunkt."
OPTION_TIPS_OTHER.frFR.questObjectivePins = "Affiche les monstres et objets des objectifs des quêtes en cours en points colorés (une couleur par quête) sur la carte et la minicarte. La zone de quête du jeu reçoit un anneau plus grand. Un clic place un point de passage."
OPTION_TIPS_OTHER.esES.questObjectivePins = "Muestra los monstruos y objetos de los objetivos de misiones en curso como puntos de color (uno por misión) en el mapa y el minimapa. La zona de misión del juego lleva un anillo mayor. Clic: punto de ruta."
OPTION_TIPS_OTHER.ruRU.questObjectivePins = "Показывает монстров и объекты из целей текущих заданий цветными точками (свой цвет для каждого задания) на карте и миникарте. Район задания отмечается большим кольцом. Клик ставит путевую точку."
OPTION_TIPS_OTHER.zhCN.questObjectivePins = "在世界地图和小地图上用彩色圆点（每个任务一种颜色）显示进行中任务目标里的怪物和物体位置。游戏提供的任务区域用较大的圆环表示。点击可设置路径点。"
OPTION_TIPS_OTHER.zhTW.questObjectivePins = "在世界地圖和小地圖上用彩色圓點（每個任務一種顏色）顯示進行中任務目標裡的怪物和物件位置。遊戲提供的任務區域用較大的圓環表示。點擊可設定路徑點。"

L_EN.questManagedByQuest = "Quest map marks are set in BayzUI - Quest."
LOCALES.koKR.questManagedByQuest = "퀘스트 지도 표시는 BayzUI - Quest에서 설정합니다."
LOCALES.deDE.questManagedByQuest = "Questmarken werden in BayzUI - Quest eingestellt."
LOCALES.frFR.questManagedByQuest = "Les marques de quête se règlent dans BayzUI - Quest."
LOCALES.esES.questManagedByQuest = "Las marcas de misión se ajustan en BayzUI - Quest."
LOCALES.ruRU.questManagedByQuest = "Метки заданий настраиваются в BayzUI - Quest."
LOCALES.zhCN.questManagedByQuest = "任务地图标记在 BayzUI - Quest 中设置。"
LOCALES.zhTW.questManagedByQuest = "任務地圖標記在 BayzUI - Quest 中設定。"

L_EN.serviceNpcPins = "Show service NPCs on town maps (inn, bank, flight master…)"
LOCALES.koKR.serviceNpcPins = "마을 지도에 주요 NPC 표시 (여관·은행·비행 조련사 등)"
LOCALES.deDE.serviceNpcPins = "Dienst-NSC auf Stadtkarten zeigen (Gasthaus, Bank, Flugmeister…)"
LOCALES.frFR.serviceNpcPins = "PNJ de service sur les cartes de ville (auberge, banque, vol…)"
LOCALES.esES.serviceNpcPins = "PNJ de servicio en mapas de ciudad (posada, banco, vuelo…)"
LOCALES.ruRU.serviceNpcPins = "НИП-услуги на картах городов (таверна, банк, полёты…)"
LOCALES.zhCN.serviceNpcPins = "在城镇地图上显示服务NPC（旅店、银行、飞行管理员等）"
LOCALES.zhTW.serviceNpcPins = "在城鎮地圖上顯示服務NPC（旅店、銀行、飛行管理員等）"
L_EN.serviceNpcPinsZones = "Also show them on regular zone maps"
LOCALES.koKR.serviceNpcPinsZones = "일반 지역 지도에도 표시"
LOCALES.deDE.serviceNpcPinsZones = "Auch auf normalen Gebietskarten zeigen"
LOCALES.frFR.serviceNpcPinsZones = "Aussi sur les cartes de zone"
LOCALES.esES.serviceNpcPinsZones = "También en mapas de zona"
LOCALES.ruRU.serviceNpcPinsZones = "Также на обычных картах зон"
LOCALES.zhCN.serviceNpcPinsZones = "也在普通区域地图上显示"
LOCALES.zhTW.serviceNpcPinsZones = "也在一般區域地圖上顯示"
L_EN.gatherHerbs = "Show herb spots"
LOCALES.koKR.gatherHerbs = "약초 자리 표시"
LOCALES.deDE.gatherHerbs = "Kräuterfundorte zeigen"
LOCALES.frFR.gatherHerbs = "Afficher les herbes"
LOCALES.esES.gatherHerbs = "Mostrar hierbas"
LOCALES.ruRU.gatherHerbs = "Показывать травы"
LOCALES.zhCN.gatherHerbs = "显示草药点"
LOCALES.zhTW.gatherHerbs = "顯示草藥點"
L_EN.gatherOre = "Show ore spots"
LOCALES.koKR.gatherOre = "광맥 자리 표시"
LOCALES.deDE.gatherOre = "Erzfundorte zeigen"
LOCALES.frFR.gatherOre = "Afficher les filons"
LOCALES.esES.gatherOre = "Mostrar vetas"
LOCALES.ruRU.gatherOre = "Показывать руду"
LOCALES.zhCN.gatherOre = "显示矿点"
LOCALES.zhTW.gatherOre = "顯示礦點"
L_EN.gatherInteractIcons = "Icon over the nearest herb or vein in front of you"
LOCALES.koKR.gatherInteractIcons = "앞에 있는 가장 가까운 약초·광맥 위에 아이콘 표시"
LOCALES.deDE.gatherInteractIcons = "Symbol über dem nächsten Kraut oder Erz vor dir"
LOCALES.frFR.gatherInteractIcons = "Icône au-dessus de l'herbe ou du filon le plus proche"
LOCALES.esES.gatherInteractIcons = "Icono sobre la hierba o veta más cercana"
LOCALES.ruRU.gatherInteractIcons = "Значок над ближайшей травой или жилой"
LOCALES.zhCN.gatherInteractIcons = "在前方最近的草药或矿脉上显示图标"
LOCALES.zhTW.gatherInteractIcons = "在前方最近的草藥或礦脈上顯示圖示"
L_EN.gatherAutoTrack = "Turn on Find Herbs / Find Minerals automatically"
LOCALES.koKR.gatherAutoTrack = "약초 찾기·광물 찾기 자동으로 켜기"
LOCALES.deDE.gatherAutoTrack = "Kräuter-/Mineraliensuche automatisch einschalten"
LOCALES.frFR.gatherAutoTrack = "Activer automatiquement la découverte d'herbes / de gisements"
LOCALES.esES.gatherAutoTrack = "Activar Buscar hierbas / minerales automáticamente"
LOCALES.ruRU.gatherAutoTrack = "Автоматически включать поиск трав / минералов"
LOCALES.zhCN.gatherAutoTrack = "自动开启寻找草药 / 寻找矿物"
LOCALES.zhTW.gatherAutoTrack = "自動開啟尋找草藥 / 尋找礦物"
L_EN.serviceNpcTypes = "Types"
LOCALES.koKR.serviceNpcTypes = "종류"
LOCALES.deDE.serviceNpcTypes = "Arten"
LOCALES.frFR.serviceNpcTypes = "Types"
LOCALES.esES.serviceNpcTypes = "Tipos"
LOCALES.ruRU.serviceNpcTypes = "Типы"
LOCALES.zhCN.serviceNpcTypes = "类型"
LOCALES.zhTW.serviceNpcTypes = "類型"
L_EN.serviceNpcAll = "All"
LOCALES.koKR.serviceNpcAll = "전체"
LOCALES.deDE.serviceNpcAll = "Alle"
LOCALES.frFR.serviceNpcAll = "Tous"
LOCALES.esES.serviceNpcAll = "Todos"
LOCALES.ruRU.serviceNpcAll = "Все"
LOCALES.zhCN.serviceNpcAll = "全部"
LOCALES.zhTW.serviceNpcAll = "全部"
L_EN.serviceNpcNone = "None"
LOCALES.koKR.serviceNpcNone = "없음"
LOCALES.deDE.serviceNpcNone = "Keine"
LOCALES.frFR.serviceNpcNone = "Aucun"
LOCALES.esES.serviceNpcNone = "Ninguno"
LOCALES.ruRU.serviceNpcNone = "Нет"
LOCALES.zhCN.serviceNpcNone = "无"
LOCALES.zhTW.serviceNpcNone = "無"
L_EN.serviceNpcHint = "Click: set waypoint (again: remove)"
LOCALES.koKR.serviceNpcHint = "클릭: 웨이포인트 설정 (한 번 더: 해제)"
LOCALES.deDE.serviceNpcHint = "Klick: Wegpunkt setzen (erneut: entfernen)"
LOCALES.frFR.serviceNpcHint = "Clic : placer un point de passage (à nouveau : retirer)"
LOCALES.esES.serviceNpcHint = "Clic: fijar punto de ruta (otra vez: quitar)"
LOCALES.ruRU.serviceNpcHint = "Клик: поставить путевую точку (ещё раз: убрать)"
LOCALES.zhCN.serviceNpcHint = "点击：设置路径点（再次点击：取消）"
LOCALES.zhTW.serviceNpcHint = "點擊：設定路徑點（再次點擊：取消）"
L_EN.serviceNpcMore = "+%d more"
LOCALES.koKR.serviceNpcMore = "외 %d명"
LOCALES.deDE.serviceNpcMore = "+%d weitere"
LOCALES.frFR.serviceNpcMore = "+%d autres"
LOCALES.esES.serviceNpcMore = "+%d más"
LOCALES.ruRU.serviceNpcMore = "ещё %d"
LOCALES.zhCN.serviceNpcMore = "另有%d个"
LOCALES.zhTW.serviceNpcMore = "另有%d個"
L_EN.serviceType_innkeeper = "Innkeeper"
LOCALES.koKR.serviceType_innkeeper = "여관주인"
LOCALES.deDE.serviceType_innkeeper = "Gastwirt"
LOCALES.frFR.serviceType_innkeeper = "Aubergiste"
LOCALES.esES.serviceType_innkeeper = "Tabernero"
LOCALES.ruRU.serviceType_innkeeper = "Хозяин таверны"
LOCALES.zhCN.serviceType_innkeeper = "旅店老板"
LOCALES.zhTW.serviceType_innkeeper = "旅店老闆"
L_EN.serviceType_banker = "Banker"
LOCALES.koKR.serviceType_banker = "은행원"
LOCALES.deDE.serviceType_banker = "Bankier"
LOCALES.frFR.serviceType_banker = "Banquier"
LOCALES.esES.serviceType_banker = "Banquero"
LOCALES.ruRU.serviceType_banker = "Банкир"
LOCALES.zhCN.serviceType_banker = "银行职员"
LOCALES.zhTW.serviceType_banker = "銀行職員"
L_EN.serviceType_auctioneer = "Auctioneer"
LOCALES.koKR.serviceType_auctioneer = "경매인"
LOCALES.deDE.serviceType_auctioneer = "Auktionator"
LOCALES.frFR.serviceType_auctioneer = "Commissaire-priseur"
LOCALES.esES.serviceType_auctioneer = "Subastador"
LOCALES.ruRU.serviceType_auctioneer = "Аукционист"
LOCALES.zhCN.serviceType_auctioneer = "拍卖师"
LOCALES.zhTW.serviceType_auctioneer = "拍賣師"
L_EN.serviceType_flight = "Flight Master"
LOCALES.koKR.serviceType_flight = "비행 조련사"
LOCALES.deDE.serviceType_flight = "Flugmeister"
LOCALES.frFR.serviceType_flight = "Maître de vol"
LOCALES.esES.serviceType_flight = "Maestro de vuelo"
LOCALES.ruRU.serviceType_flight = "Распорядитель полетов"
LOCALES.zhCN.serviceType_flight = "飞行管理员"
LOCALES.zhTW.serviceType_flight = "飛行管理員"
L_EN.serviceType_stable = "Stable Master"
LOCALES.koKR.serviceType_stable = "야수 관리인"
LOCALES.deDE.serviceType_stable = "Stallmeister"
LOCALES.frFR.serviceType_stable = "Maître des écuries"
LOCALES.esES.serviceType_stable = "Maestro de establos"
LOCALES.ruRU.serviceType_stable = "Смотритель стойл"
LOCALES.zhCN.serviceType_stable = "兽栏管理员"
LOCALES.zhTW.serviceType_stable = "獸欄管理員"
L_EN.serviceType_classTrainer = "Class Trainer"
LOCALES.koKR.serviceType_classTrainer = "직업 교관"
LOCALES.deDE.serviceType_classTrainer = "Klassenlehrer"
LOCALES.frFR.serviceType_classTrainer = "Maître de classe"
LOCALES.esES.serviceType_classTrainer = "Instructor de clase"
LOCALES.ruRU.serviceType_classTrainer = "Учитель класса"
LOCALES.zhCN.serviceType_classTrainer = "职业训练师"
LOCALES.zhTW.serviceType_classTrainer = "職業訓練師"
L_EN.serviceType_profTrainer = "Profession Trainer"
LOCALES.koKR.serviceType_profTrainer = "전문기술 교관"
LOCALES.deDE.serviceType_profTrainer = "Berufslehrer"
LOCALES.frFR.serviceType_profTrainer = "Maître de métier"
LOCALES.esES.serviceType_profTrainer = "Instructor de profesión"
LOCALES.ruRU.serviceType_profTrainer = "Учитель профессии"
LOCALES.zhCN.serviceType_profTrainer = "专业技能训练师"
LOCALES.zhTW.serviceType_profTrainer = "專業技能訓練師"
L_EN.serviceType_repair = "Repair (Armor & Weapons)"
LOCALES.koKR.serviceType_repair = "수리 (방어구·무기 상인)"
LOCALES.deDE.serviceType_repair = "Reparatur (Rüstung & Waffen)"
LOCALES.frFR.serviceType_repair = "Réparation (armures et armes)"
LOCALES.esES.serviceType_repair = "Reparación (armaduras y armas)"
LOCALES.ruRU.serviceType_repair = "Ремонт (доспехи и оружие)"
LOCALES.zhCN.serviceType_repair = "修理（护甲和武器）"
LOCALES.zhTW.serviceType_repair = "修理（護甲和武器）"
L_EN.serviceType_general = "General Goods"
LOCALES.koKR.serviceType_general = "잡화 상인"
LOCALES.deDE.serviceType_general = "Gemischtwaren"
LOCALES.frFR.serviceType_general = "Marchandises générales"
LOCALES.esES.serviceType_general = "Mercancías generales"
LOCALES.ruRU.serviceType_general = "Товары повседневного спроса"
LOCALES.zhCN.serviceType_general = "杂货商"
LOCALES.zhTW.serviceType_general = "雜貨商"
L_EN.serviceType_food = "Food & Drink"
LOCALES.koKR.serviceType_food = "음식 상인"
LOCALES.deDE.serviceType_food = "Speis & Trank"
LOCALES.frFR.serviceType_food = "Nourriture et boissons"
LOCALES.esES.serviceType_food = "Comida y bebida"
LOCALES.ruRU.serviceType_food = "Еда и напитки"
LOCALES.zhCN.serviceType_food = "食物和饮料"
LOCALES.zhTW.serviceType_food = "食物和飲料"
L_EN.serviceType_reagent = "Reagents"
LOCALES.koKR.serviceType_reagent = "마법 재료"
LOCALES.deDE.serviceType_reagent = "Reagenzien"
LOCALES.frFR.serviceType_reagent = "Composants"
LOCALES.esES.serviceType_reagent = "Componentes"
LOCALES.ruRU.serviceType_reagent = "Реагенты"
LOCALES.zhCN.serviceType_reagent = "施法材料"
LOCALES.zhTW.serviceType_reagent = "施法材料"
L_EN.serviceType_trade = "Trade Supplies"
LOCALES.koKR.serviceType_trade = "직업용품"
LOCALES.deDE.serviceType_trade = "Handwerkswaren"
LOCALES.frFR.serviceType_trade = "Fournitures d'artisanat"
LOCALES.esES.serviceType_trade = "Suministros de comercio"
LOCALES.ruRU.serviceType_trade = "Ремесленные товары"
LOCALES.zhCN.serviceType_trade = "商业供应品"
LOCALES.zhTW.serviceType_trade = "商業供應品"
L_EN.serviceType_guild = "Guild Master"
LOCALES.koKR.serviceType_guild = "길드 관리인"
LOCALES.deDE.serviceType_guild = "Gildenmeister"
LOCALES.frFR.serviceType_guild = "Maître de guilde"
LOCALES.esES.serviceType_guild = "Maestro de hermandad"
LOCALES.ruRU.serviceType_guild = "Распорядитель гильдий"
LOCALES.zhCN.serviceType_guild = "公会管理员"
LOCALES.zhTW.serviceType_guild = "公會管理員"
L_EN.serviceType_battlemaster = "Battlemaster"
LOCALES.koKR.serviceType_battlemaster = "전장 관리인"
LOCALES.deDE.serviceType_battlemaster = "Kampfmeister"
LOCALES.frFR.serviceType_battlemaster = "Maître de guerre"
LOCALES.esES.serviceType_battlemaster = "Maestro de batalla"
LOCALES.ruRU.serviceType_battlemaster = "Военачальник"
LOCALES.zhCN.serviceType_battlemaster = "战场军官"
LOCALES.zhTW.serviceType_battlemaster = "戰場軍官"
L_EN.serviceType_spirit = "Spirit Healer"
LOCALES.koKR.serviceType_spirit = "영혼의 치유사"
LOCALES.deDE.serviceType_spirit = "Geistheiler"
LOCALES.frFR.serviceType_spirit = "Ange guérisseur"
LOCALES.esES.serviceType_spirit = "Ángel de resurrección"
LOCALES.ruRU.serviceType_spirit = "Целитель душ"
LOCALES.zhCN.serviceType_spirit = "灵魂医者"
LOCALES.zhTW.serviceType_spirit = "靈魂醫者"
L_EN.serviceType_mailbox = "Mailbox"
LOCALES.koKR.serviceType_mailbox = "우체통"
LOCALES.deDE.serviceType_mailbox = "Briefkasten"
LOCALES.frFR.serviceType_mailbox = "Boîte aux lettres"
LOCALES.esES.serviceType_mailbox = "Buzón"
LOCALES.ruRU.serviceType_mailbox = "Почтовый ящик"
LOCALES.zhCN.serviceType_mailbox = "邮箱"
LOCALES.zhTW.serviceType_mailbox = "郵箱"
OPTION_TIPS_EN.serviceNpcPins = "Shows small icons for innkeepers, bankers, auctioneers, flight and stable masters, class and profession trainers, repair, general goods, food, reagent and trade supply vendors, guild and battle masters, spirit healers and mailboxes on city maps, like the minimap tracking icons. Hover for names; click to set a waypoint. Use the Types button to pick which kinds are shown."
OPTION_TIPS_KO.serviceNpcPins = "도시 지도에 여관주인·은행원·경매인·비행 조련사·야수 관리인·직업 교관·전문기술 교관·수리 상인·잡화·음식·마법 재료·직업용품 상인·길드 관리인·전장 관리인·영혼의 치유사·우체통을 미니맵 추적 아이콘처럼 작은 아이콘으로 표시합니다. 아이콘을 가리키면 이름이 보이고, 클릭하면 웨이포인트를 찍습니다. 오른쪽 '종류' 버튼으로 표시할 종류를 고릅니다."
OPTION_TIPS_OTHER.deDE.serviceNpcPins = "Zeigt auf Stadtkarten kleine Symbole für Gastwirte, Bankiers, Auktionatoren, Flug- und Stallmeister, Klassen- und Berufslehrer, Reparatur-, Gemischtwaren-, Speise-, Reagenzien- und Handwerkshändler, Gilden- und Kampfmeister, Geistheiler und Briefkästen. Mauszeiger für Namen, Klick setzt einen Wegpunkt. Mit „Arten“ wählt man, was angezeigt wird."
OPTION_TIPS_OTHER.frFR.serviceNpcPins = "Affiche sur les cartes de ville de petites icônes pour aubergistes, banquiers, commissaires-priseurs, maîtres de vol et des écuries, maîtres de classe et de métier, réparation, marchandises, nourriture, composants, artisanat, guilde, maîtres de guerre, anges guérisseurs et boîtes aux lettres. Survol : noms ; clic : point de passage. Le bouton « Types » choisit ce qui est affiché."
OPTION_TIPS_OTHER.esES.serviceNpcPins = "Muestra en los mapas de ciudad pequeños iconos de taberneros, banqueros, subastadores, maestros de vuelo y de establos, instructores de clase y de profesión, reparación, mercancías, comida, componentes, suministros, hermandad, maestros de batalla, ángeles de resurrección y buzones. Pasa el ratón para ver nombres; clic: punto de ruta. El botón «Tipos» elige qué se muestra."
OPTION_TIPS_OTHER.ruRU.serviceNpcPins = "Показывает на картах городов значки хозяев таверн, банкиров, аукционистов, распорядителей полетов и смотрителей стойл, учителей классов и профессий, ремонта, торговцев товарами, едой, реагентами и ремесленными товарами, распорядителей гильдий, военачальников, целителей душ и почтовых ящиков. Наведите для имён, клик ставит путевую точку. Кнопка «Типы» выбирает, что показывать."
OPTION_TIPS_OTHER.zhCN.serviceNpcPins = "在城市地图上像小地图追踪图标一样显示旅店老板、银行职员、拍卖师、飞行管理员、兽栏管理员、职业和专业技能训练师、修理、杂货、食物、施法材料、商业供应品商人、公会管理员、战场军官、灵魂医者和邮箱。悬停查看名字，点击设置路径点。用“类型”按钮选择显示哪些。"
OPTION_TIPS_OTHER.zhTW.serviceNpcPins = "在城市地圖上像小地圖追蹤圖示一樣顯示旅店老闆、銀行職員、拍賣師、飛行管理員、獸欄管理員、職業和專業技能訓練師、修理、雜貨、食物、施法材料、商業供應品商人、公會管理員、戰場軍官、靈魂醫者和郵箱。懸停查看名字，點擊設定路徑點。用「類型」按鈕選擇顯示哪些。"
OPTION_TIPS_EN.serviceNpcPinsZones = "Also shows the service icons on regular zone maps (towns like the Crossroads or Goldshire). Off by default to keep zone maps clean."
OPTION_TIPS_KO.serviceNpcPinsZones = "크로스로드·골드샤이어 같은 마을이 있는 일반 지역 지도에도 주요 NPC 아이콘을 표시합니다. 지역 지도를 깔끔하게 두려고 기본값은 꺼져 있습니다."
OPTION_TIPS_EN.gatherHerbs = "For characters with Herbalism: shows the places where herbs can grow, with the herb's icon, on the minimap (nearby) and on zone maps. A spot is not always occupied."
OPTION_TIPS_KO.gatherHerbs = "약초채집이 있는 캐릭터용입니다. 약초가 자랄 수 있는 자리를 그 약초 아이콘으로 미니맵(가까운 곳)과 지역 지도에 표시합니다. 그 자리에 항상 있지는 않습니다."
OPTION_TIPS_EN.gatherOre = "For characters with Mining: shows the places where ore veins can grow, with the ore's icon, on the minimap (nearby) and on zone maps. A spot is not always occupied."
OPTION_TIPS_KO.gatherOre = "채광이 있는 캐릭터용입니다. 광맥이 생길 수 있는 자리를 그 광석 아이콘으로 미니맵(가까운 곳)과 지역 지도에 표시합니다. 그 자리에 항상 있지는 않습니다."
OPTION_TIPS_EN.gatherInteractIcons = "Shows the game's own interact icon over the nearest herb, vein or chest in front of you so it is easier to spot. Your own settings come back when this is turned off."
OPTION_TIPS_KO.gatherInteractIcons = "앞에 있는 가장 가까운 약초·광맥·상자 위에 게임 기본 상호작용 아이콘을 띄워 찾기 쉽게 합니다. 끄면 원래 설정으로 돌아갑니다."
OPTION_TIPS_EN.gatherAutoTrack = "Switches Find Herbs (or Find Minerals) minimap tracking on at login and after you come back to life. Turning it off by hand is left alone until the next login or death."
OPTION_TIPS_KO.gatherAutoTrack = "접속할 때와 부활한 뒤에 미니맵의 약초 찾기(또는 광물 찾기)를 자동으로 켭니다. 직접 끈 경우에는 다음 접속이나 사망 전까지 그대로 둡니다."
OPTION_TIPS_OTHER.deDE.serviceNpcPinsZones = "Zeigt die Symbole auch auf normalen Gebietskarten (Orte wie das Wegekreuz oder Goldhain). Standardmäßig aus."
OPTION_TIPS_OTHER.frFR.serviceNpcPinsZones = "Affiche aussi les icônes sur les cartes de zone (villages comme la Croisée ou Comté-de-l'Or). Désactivé par défaut."
OPTION_TIPS_OTHER.esES.serviceNpcPinsZones = "Muestra los iconos también en mapas de zona (pueblos como El Cruce o Villadorada). Desactivado por defecto."
OPTION_TIPS_OTHER.ruRU.serviceNpcPinsZones = "Показывает значки и на обычных картах зон (посёлки вроде Перекрёстка или Златоземья). По умолчанию выключено."
OPTION_TIPS_OTHER.zhCN.serviceNpcPinsZones = "也在普通区域地图（如十字路口、闪金镇等村镇）上显示图标。默认关闭。"
OPTION_TIPS_OTHER.zhTW.serviceNpcPinsZones = "也在一般區域地圖（如十字路口、閃金鎮等村鎮）上顯示圖示。預設關閉。"

L_EN.arrowWindow = "Arrow window on screen"
LOCALES.koKR.arrowWindow = "화면의 추적 화살표 창"
LOCALES.deDE.arrowWindow = "Pfeilfenster am Bildschirm"
LOCALES.frFR.arrowWindow = "Fenêtre de la flèche"
LOCALES.esES.arrowWindow = "Ventana de la flecha"
LOCALES.ruRU.arrowWindow = "Окно стрелки на экране"
LOCALES.zhCN.arrowWindow = "屏幕箭头窗口"
LOCALES.zhTW.arrowWindow = "螢幕箭頭視窗"
L_EN.mapArrows = "Arrows on the world map"
LOCALES.koKR.mapArrows = "세계 지도의 위치 화살표"
LOCALES.deDE.mapArrows = "Pfeile auf der Weltkarte"
LOCALES.frFR.mapArrows = "Flèches sur la carte"
LOCALES.esES.mapArrows = "Flechas en el mapa"
LOCALES.ruRU.mapArrows = "Стрелки на карте мира"
LOCALES.zhCN.mapArrows = "世界地图上的箭头"
LOCALES.zhTW.mapArrows = "世界地圖上的箭頭"
OPTION_TIPS_EN.arrowWindow = "The small window with an arrow and the distance that shows while a pin is set on the map. Off: the window is hidden; the pin stays. Counts for every BayzUI addon (also in Options > AddOns > BayzUI - Data Sharing)."
OPTION_TIPS_KO.arrowWindow = "지도에 추적 핀이 있을 때 뜨는 화살표·거리 창입니다. 끄면 이 창만 숨기고 핀은 그대로 둡니다. 모든 BayzUI 애드온에 같이 적용됩니다(게임 설정 > 애드온 > BayzUI - Data Sharing에도 있음)."
OPTION_TIPS_EN.mapArrows = "The bouncing arrows on the world map at a search result or a quest guide spot. Off: no arrows on the map; the pin and the arrow window stay (also in Options > AddOns > BayzUI - Data Sharing)."
OPTION_TIPS_KO.mapArrows = "검색 결과나 퀘스트 길 안내 때 세계 지도에 뜨는 튀는 화살표입니다. 끄면 지도에 화살표를 그리지 않고, 핀과 화살표 창은 그대로 둡니다(게임 설정 > 애드온 > BayzUI - Data Sharing에도 있음)."

L_EN.quickRepair = "Repair"
L_EN.quickMailbox = "Mail"
L_EN.quickFlight = "Flight"
L_EN.quickBanker = "Bank"
L_EN.quickAuctioneer = "AH"
L_EN.quickTrainer = "Trainer"
L_EN.quickTipFmt = "Click: Guide to nearest %s"
L_EN.quickFoundFmt = "Nearest %s: %s · %s (%d yd)"
L_EN.quickFoundNoDistFmt = "Nearest %s: %s · %s"
L_EN.quickNotFoundFmt = "No nearby %s found."

L_EN.loopGenerate = "Build Loop"
L_EN.loopHerb = "Herb"
L_EN.loopOre = "Ore"
L_EN.loopRare = "Rare"
L_EN.loopPool = "Pool"
L_EN.loopOff = "Stop"
L_EN.loopStartedFmt = "Loop route (%s): %d stops · %d yd"
L_EN.loopEmptyFmt = "No %s spots in this zone."
L_EN.loopCleared = "Loop route cleared."
L_EN.loopNextFmt = "[%s %d/%d] %s"
L_EN.loopTip = "Builds an optimal loop route in the current zone (auto-advances within 40 yd)."

L_EN.wishlistBtn = "★ Wishlist"
L_EN.wishlistTitle = "★ Wishlist Source"
L_EN.wishlistTip = "Click: Toggle BestGear wishlist source pins (★) on the World Map"
L_EN.wishlistClickHint = "Click: Set waypoint & smart flight"

L_EN.smartFlightNoticeFmt = "✈ Recommended Flight: %s"
L_EN.smartFlightEtaFmt = "✈ Recommended Flight: %s (~%s)"
L_EN.itemSourceNotFound = "No location data found for item: %s"

LOCALES.koKR.quickRepair = "수리"
LOCALES.koKR.quickMailbox = "우체통"
LOCALES.koKR.quickFlight = "비행"
LOCALES.koKR.quickBanker = "은행"
LOCALES.koKR.quickAuctioneer = "경매장"
LOCALES.koKR.quickTrainer = "상급자"
LOCALES.koKR.quickTipFmt = "클릭: 가장 가까운 %s 위치로 바로 안내"
LOCALES.koKR.quickFoundFmt = "가장 가까운 %s: %s · %s (%d야드)"
LOCALES.koKR.quickFoundNoDistFmt = "가장 가까운 %s: %s · %s"
LOCALES.koKR.quickNotFoundFmt = "주변에서 %s 위치를 찾지 못했습니다."

LOCALES.koKR.loopGenerate = "순환 루트 생성"
LOCALES.koKR.loopHerb = "약초"
LOCALES.koKR.loopOre = "광맥"
LOCALES.koKR.loopRare = "희귀"
LOCALES.koKR.loopPool = "어군"
LOCALES.koKR.loopOff = "해제"
LOCALES.koKR.loopStartedFmt = "순환 루트 생성 (%s): %d곳 · 총 %d야드"
LOCALES.koKR.loopEmptyFmt = "이 지역에 %s 순환 지점이 없습니다."
LOCALES.koKR.loopCleared = "순환 루트를 해제했습니다."
LOCALES.koKR.loopNextFmt = "[%s %d/%d] %s"
LOCALES.koKR.loopTip = "현재 지역의 채집·희귀·어군 지점으로 최적 순환 경로를 만듭니다 (40야드 내 자동 다음 지점 이동)."

LOCALES.koKR.wishlistBtn = "★ 위시리스트"
LOCALES.koKR.wishlistTitle = "★ 위시리스트 출처"
LOCALES.koKR.wishlistTip = "클릭: 세계지도에 위시리스트 획득처(★) 표시 켜기/끄기"
LOCALES.koKR.wishlistClickHint = "클릭: 웨이포인트 및 스마트 비행 안내"

LOCALES.koKR.smartFlightNoticeFmt = "✈ 추천 비행: %s"
LOCALES.koKR.smartFlightEtaFmt = "✈ 추천 비행: %s (약 %s)"
LOCALES.koKR.itemSourceNotFound = "해당 아이템의 위치 정보를 찾지 못했습니다: %s"

L_EN.pasteBtn = "Paste"
L_EN.pasteBtnTip = "Bulk-paste coordinates and queue auto-advancing waypoints (/bzmf paste)"
L_EN.pasteTitle = "Coordinate Paste & Route Queue"
L_EN.pasteHint = "One per line:  45.2, 61.8  ·  Elwynn Forest 45.2 61.8  ·  /way 45.2 61.8 Note"
L_EN.pastePlaceholder = "45.2, 61.8\nElwynn Forest 42.1 65.4 Goldshire\n/way 48.5 42.9 Rare Spot"
L_EN.pasteStart = "Start Route"
L_EN.pasteNext = "Next"
L_EN.pasteClear = "Clear"
L_EN.pasteIdle = "Paste coordinates above and click Start Route."
L_EN.pasteNoneFound = "No valid coordinates found (expected 0–100 X, Y pairs)."
L_EN.pasteStartedFmt = "Route queued (%d stops). Active: [%d/%d] %s (%.1f, %.1f)"
L_EN.pasteActiveFmt = "Active [%d/%d]: %s (%.1f, %.1f) · auto-advances on arrival"
L_EN.pasteDone = "All queued waypoints completed!"
L_EN.pasteCleared = "Coordinate route queue cleared."
L_EN.pasteDefaultStopFmt = "Waypoint #%d"

LOCALES.koKR.pasteBtn = "좌표 붙여넣기"
LOCALES.koKR.pasteBtnTip = "여러 줄 좌표를 한 번에 붙여넣어 자동 진행 경로로 등록합니다 (/bzmf paste)"
LOCALES.koKR.pasteTitle = "좌표 일괄 붙여넣기 · 경로 큐"
LOCALES.koKR.pasteHint = "한 줄에 하나씩:  45.2, 61.8  ·  엘윈 숲 45.2 61.8  ·  /way 45.2 61.8 메모"
LOCALES.koKR.pastePlaceholder = "45.2, 61.8\n엘윈 숲 42.1 65.4 골드샤이어\n/way 48.5 42.9 희귀 지점"
LOCALES.koKR.pasteStart = "경로 시작"
LOCALES.koKR.pasteNext = "다음 지점"
LOCALES.koKR.pasteClear = "초기화"
LOCALES.koKR.pasteIdle = "위 입력창에 좌표를 붙여넣고 [경로 시작]을 누르세요."
LOCALES.koKR.pasteNoneFound = "유효한 좌표를 찾지 못했습니다 (0~100 범위의 X, Y 좌표 필요)."
LOCALES.koKR.pasteStartedFmt = "좌표 경로 등록 (%d곳). 현재 목표: [%d/%d] %s (%.1f, %.1f)"
LOCALES.koKR.pasteActiveFmt = "진행 중 [%d/%d]: %s (%.1f, %.1f) · 도착 시 자동 다음 이동"
LOCALES.koKR.pasteDone = "등록된 모든 좌표 경로에 도착했습니다!"
LOCALES.koKR.pasteCleared = "좌표 경로 큐를 초기화했습니다."
LOCALES.koKR.pasteDefaultStopFmt = "지점 #%d"

local campfireStrings = {
    enUS = {
        campfireRadar = "Live shared campfire radar",
        campfirePinTitle = "Campfire",
        campfireTimeLeftFmt = "Time left: %s",
        campfireClickHint = "Click: 3D beam & waypoint",
    },
    koKR = {
        campfireRadar = "야영(모닥불) 실시간 공유 레이더",
        campfirePinTitle = "야영 모닥불",
        campfireTimeLeftFmt = "남은 시간: %s",
        campfireClickHint = "클릭: 3D 빛기둥으로 길안내",
    },
    deDE = {
        campfireRadar = "Geteiltes Lagerfeuer-Radar",
        campfirePinTitle = "Lagerfeuer",
        campfireTimeLeftFmt = "Verbleibend: %s",
        campfireClickHint = "Klick: 3D-Strahl & Wegpunkt",
    },
    frFR = {
        campfireRadar = "Radar de feux de camp partagés",
        campfirePinTitle = "Feu de camp",
        campfireTimeLeftFmt = "Temps restant : %s",
        campfireClickHint = "Clic : rayon 3D et point de passage",
    },
    esES = {
        campfireRadar = "Radar de fogatas compartidas",
        campfirePinTitle = "Fogata",
        campfireTimeLeftFmt = "Tiempo restante: %s",
        campfireClickHint = "Clic: haz 3D y punto de ruta",
    },
    ruRU = {
        campfireRadar = "Радар общих костров",
        campfirePinTitle = "Костёр",
        campfireTimeLeftFmt = "Осталось: %s",
        campfireClickHint = "Клик: 3D-луч и метка",
    },
    zhCN = {
        campfireRadar = "实时共享营火雷达",
        campfirePinTitle = "营火",
        campfireTimeLeftFmt = "剩余时间：%s",
        campfireClickHint = "点击：3D 光柱导航",
    },
    zhTW = {
        campfireRadar = "即時共享營火雷達",
        campfirePinTitle = "營火",
        campfireTimeLeftFmt = "剩餘時間：%s",
        campfireClickHint = "點擊：3D 光柱導航",
    },
}
for loc, tbl in pairs(campfireStrings) do
    local dst = LOCALES[loc]
    if dst then
        for k, v in pairs(tbl) do dst[k] = v end
    end
end

local libraryBookText = {
    libraryBooks = {
        "Alert and map mark for library books not found yet",
        "못 찾은 도서관 책 알림과 지도 표시",
        "Hinweis und Kartensymbol für noch fehlende Bibliotheksbücher",
        "Alerte et repère pour les livres de bibliothèque manquants",
        "Aviso y marca en el mapa de libros de biblioteca que faltan",
        "Оповещение и метка для ненайденных библиотечных книг",
        "未找到的图书馆书籍提醒与地图标记",
        "未找到的圖書館書籍提醒與地圖標記",
    },
    libraryBookNear = {
        "A library book you have not found is close by: %s",
        "아직 못 찾은 도서관 책이 가까이 있습니다: %s",
        "Ein noch fehlendes Bibliotheksbuch ist in der Nähe: %s",
        "Un livre de bibliothèque manquant est tout près : %s",
        "Hay cerca un libro de biblioteca que te falta: %s",
        "Рядом есть ещё не найденная библиотечная книга: %s",
        "附近有你还没找到的图书馆书籍：%s",
        "附近有你還沒找到的圖書館書籍：%s",
    },
    libraryBookPin = {
        "Library book · found %d of %d",
        "도서관 책 · 찾은 책 %d/%d권",
        "Bibliotheksbuch · %d von %d gefunden",
        "Livre de bibliothèque · %d trouvés sur %d",
        "Libro de biblioteca · %d de %d encontrados",
        "Библиотечная книга · найдено %d из %d",
        "图书馆书籍 · 已找到 %d/%d",
        "圖書館書籍 · 已找到 %d/%d",
    },
    libraryBookHint_cave = {
        "It lies inside the cave.",
        "동굴 안에 있습니다.",
        "Es liegt in der Höhle.",
        "Il se trouve dans la grotte.",
        "Está dentro de la cueva.",
        "Она внутри пещеры.",
        "在洞穴里面。",
        "在洞穴裡面。",
    },
    libraryBookHint_crypt = {
        "It lies underground, in the crypt.",
        "지하 납골당 안에 있습니다.",
        "Es liegt unterirdisch in der Gruft.",
        "Il se trouve sous terre, dans la crypte.",
        "Está bajo tierra, en la cripta.",
        "Она под землёй, в склепе.",
        "在地下墓穴里。",
        "在地下墓穴裡。",
    },
    libraryBookHint_cage = {
        "It is in a locked cage. The key drops from the murlocs around it.",
        "잠긴 우리 안에 있습니다. 열쇠는 주변 멀록이 떨어뜨립니다.",
        "Es liegt in einem verschlossenen Käfig. Den Schlüssel haben die Murlocs ringsum.",
        "Il est dans une cage verrouillée. La clé vient des murlocs alentour.",
        "Está en una jaula cerrada. La llave la sueltan los múrlocs de alrededor.",
        "Она в запертой клетке. Ключ выпадает из мурлоков рядом.",
        "在上锁的笼子里，钥匙由周围的鱼人掉落。",
        "在上鎖的籠子裡，鑰匙由周圍的魚人掉落。",
    },
}
local libraryBookTip = {
    "Writes one chat line when a library book this character has not found is within 100 yards, and marks those books on zone maps. A mark disappears once you have the book or handed it in.",
    "이 캐릭터가 아직 못 찾은 도서관 책이 100미터 안에 있으면 채팅에 한 번 알리고 지역 지도에 책 표시를 합니다. 책을 갖거나 반납하면 표시가 사라집니다.",
    "Meldet einmal im Chat, wenn ein noch fehlendes Bibliotheksbuch näher als 100 Meter ist, und markiert diese Bücher auf Gebietskarten. Das Symbol verschwindet, sobald du das Buch hast oder abgegeben hast.",
    "Écrit une ligne dans la discussion quand un livre manquant est à moins de 100 mètres et marque ces livres sur les cartes de zone. Le repère disparaît une fois le livre obtenu ou rendu.",
    "Escribe una línea en el chat cuando un libro que te falta está a menos de 100 metros y marca esos libros en los mapas de zona. La marca desaparece al tener o entregar el libro.",
    "Один раз пишет в чат, когда ненайденная книга ближе 100 метров, и отмечает такие книги на картах зон. Метка исчезает, когда книга у вас или сдана.",
    "当角色尚未找到的图书馆书籍在100码内时，在聊天中提示一次，并在区域地图上标记。拿到或交出后标记消失。",
    "當角色尚未找到的圖書館書籍在100碼內時，在聊天中提示一次，並在區域地圖上標記。拿到或交出後標記消失。",
}
for index, loc in ipairs({ "enUS", "koKR", "deDE", "frFR", "esES", "ruRU", "zhCN", "zhTW" }) do
    for key, texts in pairs(libraryBookText) do LOCALES[loc][key] = texts[index] end
    local tips = loc == "koKR" and OPTION_TIPS_KO or loc == "enUS" and OPTION_TIPS_EN or OPTION_TIPS_OTHER[loc]
    if tips then tips.libraryBooks = libraryBookTip[index] end
end
local sparkleStrings = {
    enUS = {
        lootGatherSparkles = "Quest item / gather / skinning sparkles & soft-interact",
    },
    koKR = {
        lootGatherSparkles = "퀘스트 물체·약초·광맥·무두질 반짝임 및 근접 상호작용 강조",
    },
    deDE = {
        lootGatherSparkles = "Questobjekt-/Sammel-/Kürschnerei-Funkeln & Soft-Interact",
    },
    frFR = {
        lootGatherSparkles = "Scintillement quêtes/récolte/dépeçage & interaction douce",
    },
    esES = {
        lootGatherSparkles = "Destellos de misión/recolección/desuello e interacción suave",
    },
    ruRU = {
        lootGatherSparkles = "Блеск заданий/сбора/снятия шкур и мягкое взаимодействие",
    },
    zhCN = {
        lootGatherSparkles = "任务物品·草药·矿点·剥皮闪光与近距交互高亮",
    },
    zhTW = {
        lootGatherSparkles = "任務物品·草藥·礦點·剝皮閃光與近距互動高亮",
    },
}
for loc, tbl in pairs(sparkleStrings) do
    local dst = LOCALES[loc]
    if dst then
        for k, v in pairs(tbl) do dst[k] = v end
    end
end
OPTION_TIPS_KO.lootGatherSparkles = "퀘스트 오브젝트·약초·광맥·무두질 가능 시체에 반짝임 및 근접 상호작용 강조를 켭니다. 전투 중에는 변경을 보류하고, 블리자드 게임패드 모드 사용 시 게임패드 설정을 덮어쓰지 않습니다. 끄면 원래 설정으로 복원됩니다."
OPTION_TIPS_EN.lootGatherSparkles = "Enables loot/quest object sparkle outline and soft-target interact highlights for quests, herbs, ore, and skinnable corpses. Deferred during combat, yields automatically to Blizzard GamePad mode, and restores original CVars when disabled."
for loc, tips in pairs(OPTION_TIPS_OTHER) do
    local src = sparkleStrings[loc]
    if src then
        tips.lootGatherSparkles = tips.lootGatherSparkles or OPTION_TIPS_EN.lootGatherSparkles
    end
end
