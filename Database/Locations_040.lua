BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5128,kind="quest",names={enUS="Words of the High Chief"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,3999.43,-1298.66,254.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5141,kind="quest",names={enUS="Dragonscale Leatherworking"},flags=0,spawns={[[{1,3129.73,-5183.02,138.34},{1,3129.73,-5183.02,138.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5142,kind="quest",names={enUS="Little Pamela"},flags=0,spawns={[[{0,1114.2,-1697.44,67.59},{0,1456.32,-3596.44,86.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5143,kind="quest",names={enUS="Tribal Leatherworking"},flags=0,spawns={[[{1,-4523.55,-772.93,-40.94},{1,-4523.55,-772.93,-40.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5144,kind="quest",names={enUS="Elemental Leatherworking"},flags=0,spawns={[[{0,-7230.06,-1741.08,244.53},{0,-7230.06,-1741.08,244.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5145,kind="quest",names={enUS="Dragonscale Leatherworking"},flags=0,spawns={[[{0,-6841.53,-3638.87,253.05},{0,-6841.53,-3638.87,253.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5146,kind="quest",names={enUS="Elemental Leatherworking"},flags=0,spawns={[[{0,-1215.47,-1884.28,87.62},{0,-1215.47,-1884.28,87.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5147,kind="quest",names={enUS="Wanted - Arnak Grimtotem"},flags=0,spawns={[[{1,-5454.95,-2442.79,90.02},{1,-5458.62,-2457.55,89.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5148,kind="quest",names={enUS="Tribal Leatherworking"},flags=0,spawns={[[{0,-12619.0,-111.23,18.5},{0,-12619.0,-111.23,18.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5149,kind="quest",names={enUS="Pamela's Doll"},flags=0,spawns={[[{0,1456.32,-3596.44,86.96},{0,1456.32,-3596.44,86.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5150,kind="quest",names={enUS="Dadanga is Hungry!"},flags=0,spawns={[[{1,-6143.46,-1081.0,-198.12},{1,-6143.46,-1081.0,-198.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5151,kind="quest",names={enUS="Hypercapacitor Gizmo"},flags=0,spawns={[[{1,-4921.56,-1376.35,-52.53},{1,-4921.56,-1376.35,-52.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5152,kind="quest",names={enUS="Auntie Marlene"},flags=0,spawns={[[{0,1456.32,-3596.44,86.96},{0,1114.2,-1697.44,67.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5153,kind="quest",names={enUS="A Strange Historian"},flags=0,spawns={[[{0,1114.2,-1697.44,67.59},{0,1452.81,-1279.91,68.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5154,kind="quest",names={enUS="The Annals of Darrowshire"},flags=0,spawns={[[{0,1452.81,-1279.91,68.61},{0,1452.81,-1279.91,68.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5155,kind="quest",names={enUS="Forces of Jaedenar"},flags=0,spawns={[[{1,3985.84,-1303.03,251.15},{1,3985.84,-1303.03,251.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5156,kind="quest",names={enUS="Verifying the Corruption"},flags=0,spawns={[[{1,4004.65,-1284.46,254.35},{1,4004.65,-1284.46,254.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5157,kind="quest",names={enUS="Collection of the Corrupt Water"},flags=0,spawns={[[{1,3985.84,-1303.03,251.15},{1,3985.84,-1303.03,251.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5158,kind="quest",names={enUS="Seeking Spiritual Aid"},flags=0,spawns={[[{1,3985.84,-1303.03,251.15},{1,-1345.12,-4047.61,5.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5159,kind="quest",names={enUS="Cleansed Water Returns to Felwood"},flags=0,spawns={[[{1,-1345.12,-4047.61,5.88},{1,3985.84,-1303.03,251.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5160,kind="quest",names={enUS="The Matron Protectorate"},flags=0,spawns={[[{229,70.54,-420.44,110.85},{1,6109.63,-4189.44,850.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5161,kind="quest",names={enUS="Wrath of the Blue Flight"},flags=0,spawns={[[{1,6109.63,-4189.44,850.45},{1,6109.63,-4189.44,850.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5162,kind="quest",names={enUS="Wrath of the Blue Flight"},flags=0,spawns={[[{1,6109.63,-4189.44,850.45},{0,1452.32,-1276.43,68.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5163,kind="quest",names={enUS="Are We There, Yeti?"},flags=0,spawns={[[{1,6752.67,-4639.33,721.84},{1,6752.67,-4639.33,721.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5164,kind="quest",names={enUS="Catalogue of the Wayward"},flags=0,spawns={[[{0,1452.32,-1276.43,68.61},{0,1457.6,-1275.34,69.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5165,kind="quest",names={enUS="Dousing the Flames of Protection"},flags=0,spawns={[[{1,3985.84,-1303.03,251.15},{1,3985.84,-1303.03,251.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5166,kind="quest",names={enUS="Breastplate of the Chromatic Flight"},flags=0,spawns={[[{0,1452.32,-1276.43,68.61},{0,1457.6,-1275.34,69.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5167,kind="quest",names={enUS="Legplates of the Chromatic Defier"},flags=0,spawns={[[{0,1452.32,-1276.43,68.61},{0,1457.6,-1275.34,69.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5168,kind="quest",names={enUS="Heroes of Darrowshire"},flags=0,spawns={[[{0,2257.31,-5340.87,86.8},{0,2257.31,-5340.87,86.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5181,kind="quest",names={enUS="Villains of Darrowshire"},flags=0,spawns={[[{0,2257.31,-5340.87,86.8},{0,2257.31,-5340.87,86.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5201,kind="quest",names={enUS="Winterfall Intrusion"},flags=2,spawns={[[{1,8067.48,-3862.44,763.09},{1,8067.48,-3862.44,763.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5202,kind="quest",names={enUS="A Strange Red Key"},flags=1,spawns={[[{1,5007.17,-440.19,319.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5203,kind="quest",names={enUS="Rescue From Jaedenar"},flags=0,spawns={[[{1,5007.17,-440.19,319.14},{1,3989.55,-1310.75,253.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5204,kind="quest",names={enUS="Retribution of the Light"},flags=0,spawns={[[{1,3989.55,-1310.75,253.62},{1,5200.79,-572.02,289.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5206,kind="quest",names={enUS="Marauders of Darrowshire"},flags=0,spawns={[[{0,2257.31,-5340.87,86.8},{0,2257.31,-5340.87,86.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5210,kind="quest",names={enUS="Brother Carlin"},flags=0,spawns={[[{0,1452.81,-1279.91,68.61},{0,2257.31,-5340.87,86.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5211,kind="quest",names={enUS="Defenders of Darrowshire"},flags=0,spawns={[[{0,2257.31,-5340.87,86.8},{0,2257.31,-5340.87,86.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5212,kind="quest",names={enUS="The Flesh Does Not Lie"},flags=0,spawns={[[{0,2260.14,-5338.98,86.84},{0,2260.14,-5338.98,86.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5213,kind="quest",names={enUS="The Active Agent"},flags=0,spawns={[[{0,2260.14,-5338.98,86.84},{0,2260.14,-5338.98,86.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5214,kind="quest",names={enUS="The Great Fras Siabi"},flags=0,spawns={[[{0,2303.41,-5305.53,82.08},{0,2303.41,-5305.53,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5215,kind="quest",names={enUS="The Scourge Cauldrons"},flags=0,spawns={[[{0,957.71,-1419.47,66.35},{0,944.3,-1431.14,64.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5216,kind="quest",names={enUS="Target: Felstone Field"},flags=0,spawns={[[{0,944.3,-1431.14,64.01},{0,1738.88,-1184.93,59.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5217,kind="quest",names={enUS="Return to Chillwind Camp"},flags=0,spawns={[[{0,944.3,-1431.14,64.01},{0,1738.88,-1184.93,59.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5218,kind="quest",names={enUS="Felstone Field Cauldron"},flags=0,spawns={[[{0,1738.88,-1184.93,59.27},{0,1738.88,-1184.93,59.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5219,kind="quest",names={enUS="Target: Dalson's Tears"},flags=0,spawns={[[{0,944.3,-1431.14,64.01},{0,1878.8,-1568.91,58.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5220,kind="quest",names={enUS="Return to Chillwind Camp"},flags=0,spawns={[[{0,944.3,-1431.14,64.01},{0,1878.8,-1568.91,58.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5221,kind="quest",names={enUS="Dalson's Tears Cauldron"},flags=0,spawns={[[{0,1878.8,-1568.91,58.93},{0,1878.8,-1568.91,58.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5222,kind="quest",names={enUS="Target: Writhing Haunt"},flags=0,spawns={[[{0,944.3,-1431.14,64.01},{0,1485.84,-1863.15,58.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5223,kind="quest",names={enUS="Return to Chillwind Camp"},flags=0,spawns={[[{0,944.3,-1431.14,64.01},{0,1485.84,-1863.15,58.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5224,kind="quest",names={enUS="Writhing Haunt Cauldron"},flags=0,spawns={[[{0,1485.84,-1863.15,58.44},{0,1485.84,-1863.15,58.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5225,kind="quest",names={enUS="Target: Gahrron's Withering"},flags=0,spawns={[[{0,944.3,-1431.14,64.01},{0,1690.47,-2272.56,58.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5226,kind="quest",names={enUS="Return to Chillwind Point"},flags=0,spawns={[[{0,944.3,-1431.14,64.01},{0,1690.47,-2272.56,58.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5227,kind="quest",names={enUS="Gahrron's Withering Cauldron"},flags=0,spawns={[[{0,1690.47,-2272.56,58.94},{0,1690.47,-2272.56,58.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5228,kind="quest",names={enUS="The Scourge Cauldrons"},flags=0,spawns={[[{0,1760.79,-723.18,59.98},{0,1671.19,-718.81,58.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5229,kind="quest",names={enUS="Target: Felstone Field"},flags=0,spawns={[[{0,1671.19,-718.81,58.3},{0,1738.88,-1184.93,59.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5230,kind="quest",names={enUS="Return to the Bulwark"},flags=0,spawns={[[{0,1671.19,-718.81,58.3},{0,1738.88,-1184.93,59.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5231,kind="quest",names={enUS="Target: Dalson's Tears"},flags=0,spawns={[[{0,1671.19,-718.81,58.3},{0,1878.8,-1568.91,58.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5232,kind="quest",names={enUS="Return to the Bulwark"},flags=0,spawns={[[{0,1671.19,-718.81,58.3},{0,1878.8,-1568.91,58.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5233,kind="quest",names={enUS="Target: Writhing Haunt"},flags=0,spawns={[[{0,1671.19,-718.81,58.3},{0,1485.84,-1863.15,58.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5234,kind="quest",names={enUS="Return to the Bulwark"},flags=0,spawns={[[{0,1671.19,-718.81,58.3},{0,1485.84,-1863.15,58.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5235,kind="quest",names={enUS="Target: Gahrron's Withering"},flags=0,spawns={[[{0,1671.19,-718.81,58.3},{0,1690.47,-2272.56,58.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5236,kind="quest",names={enUS="Return to the Bulwark"},flags=0,spawns={[[{0,1671.19,-718.81,58.3},{0,1690.47,-2272.56,58.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5237,kind="quest",names={enUS="Mission Accomplished!"},flags=0,spawns={[[{0,957.71,-1419.47,66.35},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5238,kind="quest",names={enUS="Mission Accomplished!"},flags=0,spawns={[[{0,1760.79,-723.18,59.98},{0,1760.79,-723.18,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5241,kind="quest",names={enUS="Uncle Carlin"},flags=0,spawns={[[{0,1456.32,-3596.44,86.96},{0,2257.31,-5340.87,86.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5242,kind="quest",names={enUS="A Final Blow"},flags=0,spawns={[[{1,3985.84,-1303.03,251.15},{1,3985.84,-1303.03,251.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5243,kind="quest",names={enUS="Houses of the Holy"},flags=0,spawns={[[{0,2307.24,-5348.9,91.66},{0,2307.24,-5348.9,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5244,kind="quest",names={enUS="The Ruins of Kel'Theril"},flags=0,spawns={[[{1,7094.94,-4006.68,744.9},{1,7093.02,-4018.56,744.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5245,kind="quest",names={enUS="Troubled Spirits of Kel'Theril"},flags=0,spawns={[[{1,7093.02,-4018.56,744.89},{0,3232.15,-4256.49,98.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5246,kind="quest",names={enUS="Fragments of the Past"},flags=0,spawns={[[{0,3232.15,-4256.49,98.21},{0,3232.15,-4256.49,98.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5247,kind="quest",names={enUS="Fragments of the Past"},flags=2,spawns={[[{0,3232.15,-4256.49,98.21},{0,3232.15,-4256.49,98.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5248,kind="quest",names={enUS="Tormented By the Past"},flags=0,spawns={[[{0,3232.15,-4256.49,98.21},{1,6433.67,-4302.5,666.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5249,kind="quest",names={enUS="To Winterspring!"},flags=0,spawns={[[{1,4006.03,-1288.36,254.37},{1,7094.94,-4006.68,744.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5250,kind="quest",names={enUS="Starfall"},flags=0,spawns={[[{1,8701.16,993.12,23.59},{1,7094.94,-4006.68,744.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5251,kind="quest",names={enUS="The Archivist"},flags=0,spawns={[[{0,2255.89,-5337.72,86.26},{0,2255.89,-5337.72,86.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5252,kind="quest",names={enUS="Remorseful Highborne"},flags=0,spawns={[[{1,6433.67,-4302.5,666.74},{1,7094.94,-4006.68,744.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5253,kind="quest",names={enUS="The Crystal of Zin-Malor"},flags=0,spawns={[[{1,7094.94,-4006.68,744.9},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5261,kind="quest",names={enUS="Eagan Peltskinner"},flags=0,spawns={[[{0,-8933.54,-136.52,83.45},{0,-8869.22,-163.24,80.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5262,kind="quest",names={enUS="The Truth Comes Crashing Down"},flags=1,spawns={[[{0,2255.89,-5337.72,86.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5263,kind="quest",names={enUS="Above and Beyond"},flags=0,spawns={[[{0,2255.89,-5337.72,86.26},{0,2255.89,-5337.72,86.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5264,kind="quest",names={enUS="Lord Maxwell Tyrosus"},flags=0,spawns={[[{0,2255.89,-5337.72,86.26},{0,2303.82,-5349.5,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5265,kind="quest",names={enUS="The Argent Hold"},flags=0,spawns={[[{0,2303.82,-5349.5,91.66},{0,2303.87,-5352.26,91.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5281,kind="quest",names={enUS="The Restless Souls"},flags=0,spawns={[[{0,2151.72,-5264.51,95.87},{0,2929.07,-2744.69,109.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5282,kind="quest",names={enUS="The Restless Souls"},flags=0,spawns={[[{0,2929.07,-2744.69,109.7},{0,2929.07,-2744.69,109.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5283,kind="quest",names={enUS="The Art of the Armorsmith"},flags=0,spawns={[[{0,-4795.11,-1108.57,498.89},{0,-4795.11,-1108.57,498.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5284,kind="quest",names={enUS="The Way of the Weaponsmith"},flags=0,spawns={[[{0,-4799.05,-1111.48,498.89},{0,-4799.05,-1111.48,498.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5301,kind="quest",names={enUS="The Art of the Armorsmith"},flags=0,spawns={[[{1,2048.8,-4799.86,22.9},{1,2048.8,-4799.86,22.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5302,kind="quest",names={enUS="The Way of the Weaponsmith"},flags=0,spawns={[[{1,2051.84,-4794.39,23.27},{1,2051.84,-4794.39,23.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5305,kind="quest",names={enUS="Sweet Serenity"},flags=0,spawns={[[{1,6776.04,-4671.03,723.89},{1,6776.04,-4671.03,723.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5306,kind="quest",names={enUS="Snakestone of the Shadow Huntress"},flags=0,spawns={[[{1,6778.65,-4668.73,723.93},{1,6778.65,-4668.73,723.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5307,kind="quest",names={enUS="Corruption"},flags=0,spawns={[[{1,6773.18,-4671.16,723.86},{1,6773.18,-4671.16,723.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5321,kind="quest",names={enUS="The Sleeper Has Awakened"},flags=0,spawns={[[{1,4995.83,33.56,51.59},{1,3305.22,127.89,16.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5341,kind="quest",names={enUS="Barov Family Fortune"},flags=0,spawns={[[{0,1680.5,-719.77,58.07},{0,1680.5,-719.77,58.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5342,kind="quest",names={enUS="The Last Barov"},flags=0,spawns={[[{0,1680.5,-719.77,58.07},{0,1680.5,-719.77,58.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5343,kind="quest",names={enUS="Barov Family Fortune"},flags=0,spawns={[[{0,966.43,-1451.72,63.8},{0,966.43,-1451.72,63.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5344,kind="quest",names={enUS="The Last Barov"},flags=0,spawns={[[{0,966.43,-1451.72,63.8},{0,966.43,-1451.72,63.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5361,kind="quest",names={enUS="Family Tree"},flags=0,spawns={[[{1,-5454.95,-2442.79,90.02},{1,-1221.01,1742.1,90.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5381,kind="quest",names={enUS="Hand of Iruxos"},flags=0,spawns={[[{1,-1592.93,3072.68,49.07},{1,-1592.93,3072.68,49.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5382,kind="quest",names={enUS="Doctor Theolen Krastinov, the Butcher"},flags=0,spawns={[[{0,1253.55,-2602.62,91.59},{0,1253.55,-2602.62,91.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5384,kind="quest",names={enUS="Kirtonos the Herald"},flags=0,spawns={[[{0,1253.55,-2602.62,91.59},{0,1253.55,-2602.62,91.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5385,kind="quest",names={enUS="The Remains of Trey Lightforge"},flags=0,spawns={[[{1,5200.79,-572.02,289.18},{1,3989.55,-1310.75,253.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5386,kind="quest",names={enUS="Catch of the Day"},flags=0,spawns={[[{1,-1221.01,1742.1,90.71},{1,-1221.01,1742.1,90.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5401,kind="quest",names={enUS="Argent Dawn Commission"},flags=0,spawns={[[{0,971.65,-1430.91,65.16},{0,971.65,-1430.91,65.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5402,kind="quest",names={enUS="Minion's Scourgestones"},flags=2,spawns={[[{0,971.65,-1430.91,65.16},{0,971.65,-1430.91,65.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5403,kind="quest",names={enUS="Invader's Scourgestones"},flags=2,spawns={[[{0,971.65,-1430.91,65.16},{0,971.65,-1430.91,65.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5404,kind="quest",names={enUS="Corruptor's Scourgestones"},flags=2,spawns={[[{0,971.65,-1430.91,65.16},{0,971.65,-1430.91,65.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5405,kind="quest",names={enUS="Argent Dawn Commission"},flags=0,spawns={[[{0,1775.48,-725.93,59.42},{0,1775.48,-725.93,59.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5406,kind="quest",names={enUS="Corruptor's Scourgestones"},flags=2,spawns={[[{0,1775.48,-725.93,59.42},{0,1775.48,-725.93,59.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5407,kind="quest",names={enUS="Invader's Scourgestones"},flags=2,spawns={[[{0,1775.48,-725.93,59.42},{0,1775.48,-725.93,59.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5408,kind="quest",names={enUS="Minion's Scourgestones"},flags=2,spawns={[[{0,1775.48,-725.93,59.42},{0,1775.48,-725.93,59.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5421,kind="quest",names={enUS="Fish in a Bucket"},flags=0,spawns={[[{1,-1739.91,3223.85,5.06},{1,-1739.91,3223.85,5.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5441,kind="quest",names={enUS="Lazy Peons"},flags=0,spawns={[[{1,-611.59,-4322.08,40.09},{1,-611.59,-4322.08,40.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5461,kind="quest",names={enUS="The Human, Ras Frostwhisper"},flags=0,spawns={[[{0,1245.52,-2616.74,90.44},{0,1245.52,-2616.74,90.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5462,kind="quest",names={enUS="The Dying, Ras Frostwhisper"},flags=0,spawns={[[{0,1245.52,-2616.74,90.44},{0,2307.24,-5348.9,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5463,kind="quest",names={enUS="Menethil's Gift"},flags=0,spawns={[[{0,2307.24,-5348.9,91.66},{329,4032.77,-3350.6,115.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5464,kind="quest",names={enUS="Menethil's Gift"},flags=0,spawns={[[{0,2307.24,-5348.9,91.66},{329,4032.77,-3350.6,115.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5465,kind="quest",names={enUS="Soulbound Keepsake"},flags=0,spawns={[[{0,2307.24,-5348.9,91.66},{0,1245.52,-2616.74,90.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5466,kind="quest",names={enUS="The Lich, Ras Frostwhisper"},flags=0,spawns={[[{0,1245.52,-2616.74,90.44},{0,1245.52,-2616.74,90.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5481,kind="quest",names={enUS="Gordo's Task"},flags=0,spawns={[[{0,2190.06,1087.36,29.8},{0,2365.97,437.62,33.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5482,kind="quest",names={enUS="Doom Weed"},flags=0,spawns={[[{0,2365.97,437.62,33.41},{0,2365.97,437.62,33.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5501,kind="quest",names={enUS="Bone Collector"},flags=0,spawns={[[{1,-716.67,1431.25,90.39},{1,-716.67,1431.25,90.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5502,kind="quest",names={enUS="A Warden of the Horde"},flags=0,spawns={[[{1,2038.21,-4672.55,25.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5503,kind="quest",names={enUS="Argent Dawn Commission"},flags=0,spawns={[[{0,2255.89,-5337.72,86.26},{0,2255.89,-5337.72,86.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5504,kind="quest",names={enUS="Mantles of the Dawn"},flags=2,spawns={[[{0,1784.72,-729.11,59.47},{0,1784.72,-729.11,59.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5505,kind="quest",names={enUS="The Key to Scholomance"},flags=0,spawns={[[{0,965.13,-1417.87,66.55},{0,965.13,-1417.87,66.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5507,kind="quest",names={enUS="Mantles of the Dawn"},flags=2,spawns={[[{0,966.83,-1425.31,65.33},{0,966.83,-1425.31,65.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5508,kind="quest",names={enUS="Corruptor's Scourgestones"},flags=2,spawns={[[{0,2255.89,-5337.72,86.26},{0,2255.89,-5337.72,86.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5509,kind="quest",names={enUS="Invader's Scourgestones"},flags=2,spawns={[[{0,2255.89,-5337.72,86.26},{0,2255.89,-5337.72,86.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5510,kind="quest",names={enUS="Minion's Scourgestones"},flags=2,spawns={[[{0,2255.89,-5337.72,86.26},{0,2255.89,-5337.72,86.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5511,kind="quest",names={enUS="The Key to Scholomance"},flags=0,spawns={[[{0,1760.79,-723.18,59.98},{0,1760.79,-723.18,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5513,kind="quest",names={enUS="Mantles of the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5514,kind="quest",names={enUS="Mold Rhymes With..."},flags=0,spawns={[[{0,1751.82,-729.99,60.15},{1,-7200.43,-3769.82,8.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5515,kind="quest",names={enUS="Krastinov's Bag of Horrors"},flags=0,spawns={[[{0,1253.55,-2602.62,91.59},{0,1253.55,-2602.62,91.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5517,kind="quest",names={enUS="Chromatic Mantle of the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5518,kind="quest",names={enUS="The Gordok Ogre Suit"},flags=0,spawns={[[{429,581.08,523.29,-25.32},{429,581.08,523.29,-25.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5519,kind="quest",names={enUS="The Gordok Ogre Suit"},flags=0,spawns={[[{429,581.08,523.29,-25.32},{429,581.08,523.29,-25.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5521,kind="quest",names={enUS="Chromatic Mantle of the Dawn"},flags=2,spawns={[[{0,966.83,-1425.31,65.33},{0,966.83,-1425.31,65.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5522,kind="quest",names={enUS="Leonid Barthalomew"},flags=0,spawns={[[{0,-7499.82,-2177.6,165.76},{0,2307.24,-5348.9,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5524,kind="quest",names={enUS="Chromatic Mantle of the Dawn"},flags=2,spawns={[[{0,1784.72,-729.11,59.47},{0,1784.72,-729.11,59.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5525,kind="quest",names={enUS="Free Knot!"},flags=2,spawns={[[{429,581.08,523.29,-25.32},{429,581.08,523.29,-25.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5526,kind="quest",names={enUS="Shards of the Felvine"},flags=0,spawns={[[{1,7797.39,-2574.32,488.56},{1,7797.39,-2574.32,488.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5527,kind="quest",names={enUS="A Reliquary of Purity"},flags=0,spawns={[[{1,7797.39,-2574.32,488.56},{1,7797.39,-2574.32,488.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5528,kind="quest",names={enUS="The Gordok Taste Test"},flags=0,spawns={[[{429,491.23,97.39,-2.5},{429,491.23,97.39,-2.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5529,kind="quest",names={enUS="Plagued Hatchlings"},flags=0,spawns={[[{0,2260.14,-5338.98,86.84},{0,2260.14,-5338.98,86.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5531,kind="quest",names={enUS="Betina Bigglezink"},flags=0,spawns={[[{0,2307.24,-5348.9,91.66},{0,2260.14,-5338.98,86.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5533,kind="quest",names={enUS="Scholomance"},flags=0,spawns={[[{0,957.71,-1419.47,66.35},{0,965.13,-1417.87,66.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5534,kind="quest",names={enUS="Kim'jael's \"Missing\" Equipment"},flags=0,spawns={[[{1,4603.83,-5987.55,169.72},{1,4603.83,-5987.55,169.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5535,kind="quest",names={enUS="Spiritual Unrest"},flags=0,spawns={[[{1,2698.67,-3853.54,102.56},{1,2698.67,-3853.54,102.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5536,kind="quest",names={enUS="A Land Filled with Hatred"},flags=0,spawns={[[{1,2698.67,-3853.54,102.56},{1,2698.67,-3853.54,102.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5537,kind="quest",names={enUS="Skeletal Fragments"},flags=0,spawns={[[{0,965.13,-1417.87,66.55},{0,965.13,-1417.87,66.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5538,kind="quest",names={enUS="Mold Rhymes With..."},flags=0,spawns={[[{0,965.13,-1417.87,66.55},{1,-7200.43,-3769.82,8.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5541,kind="quest",names={enUS="Ammo for Rumbleshot"},flags=0,spawns={[[{0,-5499.7,-664.58,395.39},{0,-6015.51,-201.51,407.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5542,kind="quest",names={enUS="Demon Dogs"},flags=0,spawns={[[{0,2672.04,-2478.26,72.7},{0,2672.04,-2478.26,72.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5543,kind="quest",names={enUS="Blood Tinged Skies"},flags=0,spawns={[[{0,2672.04,-2478.26,72.7},{0,2672.04,-2478.26,72.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5544,kind="quest",names={enUS="Carrion Grubbage"},flags=0,spawns={[[{0,2672.04,-2478.26,72.7},{0,2672.04,-2478.26,72.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5545,kind="quest",names={enUS="A Bundle of Trouble"},flags=0,spawns={[[{0,-9469.79,-1289.22,41.19},{0,-9469.79,-1289.22,41.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5561,kind="quest",names={enUS="Kodo Roundup"},flags=0,spawns={[[{1,-1402.43,1497.07,61.37},{1,-1402.43,1497.07,61.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5581,kind="quest",names={enUS="Portals of the Legion"},flags=0,spawns={[[{1,-1592.93,3072.68,49.07},{1,-1592.93,3072.68,49.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5582,kind="quest",names={enUS="Healthy Dragon Scale"},flags=1,spawns={[[{0,2260.14,-5338.98,86.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5601,kind="quest",names={enUS="Sister Pamela"},flags=0,spawns={[[{1,6688.23,-4667.66,721.73},{0,1456.32,-3596.44,86.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5621,kind="quest",names={enUS="Garments of the Moon"},flags=0,spawns={[[{1,9905.44,985.43,1313.92},{1,9905.44,985.43,1313.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5622,kind="quest",names={enUS="In Favor of Elune"},flags=0,spawns={[[{1,10458.8,801.62,1346.84},{1,9905.44,985.43,1313.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5623,kind="quest",names={enUS="In Favor of the Light"},flags=0,spawns={[[{0,-8853.59,-193.34,82.12},{0,-9460.75,33.13,63.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5624,kind="quest",names={enUS="Garments of the Light"},flags=0,spawns={[[{0,-9460.75,33.13,63.9},{0,-9460.75,33.13,63.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5625,kind="quest",names={enUS="Garments of the Light"},flags=0,spawns={[[{0,-5590.56,-529.66,399.74},{0,-5590.56,-529.66,399.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5626,kind="quest",names={enUS="In Favor of the Light"},flags=0,spawns={[[{0,-6056.74,393.55,392.84},{0,-5590.56,-529.66,399.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5627,kind="quest",names={enUS="Stars of Elune"},flags=0,spawns={[[{1,9665.28,2520.08,1360.08},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5628,kind="quest",names={enUS="Returning Home"},flags=0,spawns={[[{0,-9460.75,33.13,63.9},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5629,kind="quest",names={enUS="Returning Home"},flags=0,spawns={[[{1,9905.44,985.43,1313.92},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5630,kind="quest",names={enUS="Returning Home"},flags=0,spawns={[[{0,-5590.56,-529.66,399.74},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5631,kind="quest",names={enUS="Returning Home"},flags=0,spawns={[[{0,-8519.56,862.83,109.91},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5632,kind="quest",names={enUS="Returning Home"},flags=0,spawns={[[{0,-8727.69,1102.96,92.6},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5633,kind="quest",names={enUS="Returning Home"},flags=0,spawns={[[{0,-4617.63,-906.67,501.16},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5634,kind="quest",names={enUS="Desperate Prayer"},flags=0,spawns={[[{1,9612.45,2511.37,1331.6},{0,-8512.4,862.36,109.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5635,kind="quest",names={enUS="Desperate Prayer"},flags=0,spawns={[[{0,-5590.56,-529.66,399.74},{0,-8512.4,862.36,109.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5636,kind="quest",names={enUS="Desperate Prayer"},flags=0,spawns={[[{1,9905.44,985.43,1313.92},{0,-8512.4,862.36,109.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5637,kind="quest",names={enUS="Desperate Prayer"},flags=0,spawns={[[{0,-9460.75,33.13,63.9},{0,-8512.4,862.36,109.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5638,kind="quest",names={enUS="Desperate Prayer"},flags=0,spawns={[[{0,-8727.69,1102.96,92.6},{0,-8512.4,862.36,109.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5639,kind="quest",names={enUS="Desperate Prayer"},flags=0,spawns={[[{0,-4612.27,-909.1,501.15},{0,-8512.4,862.36,109.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5641,kind="quest",names={enUS="A Lack of Fear"},flags=0,spawns={[[{0,-8512.4,862.36,109.93},{0,-4612.27,-909.1,501.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5642,kind="quest",names={enUS="Shadowguard"},flags=0,spawns={[[{1,-956.24,252.42,97.88},{1,1452.43,-4179.82,44.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5643,kind="quest",names={enUS="Shadowguard"},flags=0,spawns={[[{0,1784.45,401.8,-57.13},{1,1452.43,-4179.82,44.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5644,kind="quest",names={enUS="Devouring Plague"},flags=0,spawns={[[{1,1461.02,-4181.68,61.42},{0,1768.37,400.57,-57.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5645,kind="quest",names={enUS="A Lack of Fear"},flags=0,spawns={[[{0,-4625.99,-912.88,501.15},{0,-4612.27,-909.1,501.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5646,kind="quest",names={enUS="Devouring Plague"},flags=0,spawns={[[{1,-994.01,249.06,102.29},{0,1768.37,400.57,-57.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5647,kind="quest",names={enUS="A Lack of Fear"},flags=0,spawns={[[{1,9612.45,2511.37,1331.6},{0,-4612.27,-909.1,501.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5648,kind="quest",names={enUS="Garments of Spirituality"},flags=0,spawns={[[{1,294.88,-4831.49,10.61},{1,294.88,-4831.49,10.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5649,kind="quest",names={enUS="In Favor of Spirituality"},flags=0,spawns={[[{1,-617.39,-4202.4,38.3},{1,294.88,-4831.49,10.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5650,kind="quest",names={enUS="Garments of Darkness"},flags=0,spawns={[[{0,2265.2,251.05,41.2},{0,2265.2,251.05,41.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5651,kind="quest",names={enUS="In Favor of Darkness"},flags=0,spawns={[[{0,1848.32,1627.63,97.02},{0,2265.2,251.05,41.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5652,kind="quest",names={enUS="Hex of Weakness"},flags=0,spawns={[[{1,1452.43,-4179.82,44.13},{1,1452.43,-4179.82,44.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5654,kind="quest",names={enUS="Hex of Weakness"},flags=0,spawns={[[{1,-2287.56,-364.39,-9.34},{1,1452.43,-4179.82,44.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5655,kind="quest",names={enUS="Hex of Weakness"},flags=0,spawns={[[{1,294.88,-4831.49,10.61},{1,1452.43,-4179.82,44.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5656,kind="quest",names={enUS="Hex of Weakness"},flags=0,spawns={[[{0,1784.45,401.8,-57.13},{1,1452.43,-4179.82,44.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5657,kind="quest",names={enUS="Hex of Weakness"},flags=0,spawns={[[{1,-617.39,-4202.4,38.3},{1,1452.43,-4179.82,44.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5658,kind="quest",names={enUS="Touch of Weakness"},flags=0,spawns={[[{0,1784.45,401.8,-57.13},{0,1768.37,400.57,-57.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5660,kind="quest",names={enUS="Touch of Weakness"},flags=0,spawns={[[{1,294.88,-4831.49,10.61},{0,1768.37,400.57,-57.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5661,kind="quest",names={enUS="Touch of Weakness"},flags=0,spawns={[[{1,-956.24,252.42,97.88},{0,1768.37,400.57,-57.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5662,kind="quest",names={enUS="Touch of Weakness"},flags=0,spawns={[[{1,1452.43,-4179.82,44.13},{0,1768.37,400.57,-57.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5663,kind="quest",names={enUS="Touch of Weakness"},flags=0,spawns={[[{0,2265.2,251.05,41.2},{0,1768.37,400.57,-57.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5672,kind="quest",names={enUS="Elune's Grace"},flags=0,spawns={[[{1,9905.44,985.43,1313.92},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5673,kind="quest",names={enUS="Elune's Grace"},flags=0,spawns={[[{0,-8512.4,862.36,109.93},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5674,kind="quest",names={enUS="Elune's Grace"},flags=0,spawns={[[{1,9667.02,2532.66,1360.08},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5675,kind="quest",names={enUS="Elune's Grace"},flags=0,spawns={[[{0,-4612.27,-909.1,501.15},{1,9665.28,2520.08,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5676,kind="quest",names={enUS="Arcane Feedback"},flags=0,spawns={[[{0,-8519.56,862.83,109.91},{0,-8512.4,862.36,109.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5677,kind="quest",names={enUS="Arcane Feedback"},flags=0,spawns={[[{0,-4612.27,-909.1,501.15},{0,-8512.4,862.36,109.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5679,kind="quest",names={enUS="Devouring Plague"},flags=0,spawns={[[{0,1784.45,401.8,-57.13},{0,1768.37,400.57,-57.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5680,kind="quest",names={enUS="Shadowguard"},flags=0,spawns={[[{1,1461.02,-4181.68,61.42},{1,1452.43,-4179.82,44.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5713,kind="quest",names={enUS="One Shot. One Kill."},flags=0,spawns={[[{1,4390.68,-67.31,86.72},{1,3261.17,165.82,9.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5721,kind="quest",names={enUS="The Battle of Darrowshire"},flags=0,spawns={[[{0,1452.81,-1279.91,68.61},{0,1456.32,-3596.44,86.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5722,kind="quest",names={enUS="Searching for the Lost Satchel"},flags=0,spawns={[[{1,-1055.44,-215.42,159.06},{389,-148.07,23.57,-38.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5723,kind="quest",names={enUS="Testing an Enemy's Strength"},flags=0,spawns={[[{1,-1055.44,-215.42,159.06},{1,-1055.44,-215.42,159.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5724,kind="quest",names={enUS="Returning the Lost Satchel"},flags=0,spawns={[[{389,-148.07,23.57,-38.63},{1,-1055.44,-215.42,159.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5725,kind="quest",names={enUS="The Power to Destroy..."},flags=0,spawns={[[{0,1287.77,333.51,-60.0},{0,1287.77,333.51,-60.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5726,kind="quest",names={enUS="Hidden Enemies"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5727,kind="quest",names={enUS="Hidden Enemies"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5728,kind="quest",names={enUS="Hidden Enemies"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5729,kind="quest",names={enUS="Hidden Enemies"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,1800.66,-4374.51,-17.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5730,kind="quest",names={enUS="Hidden Enemies"},flags=0,spawns={[[{1,1800.66,-4374.51,-17.35},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5741,kind="quest",names={enUS="Sceptre of Light"},flags=0,spawns={[[{1,-362.25,2485.14,75.5},{1,-362.25,2485.14,75.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5742,kind="quest",names={enUS="Redemption"},flags=0,spawns={[[{0,2672.04,-2478.26,72.7},{0,2672.04,-2478.26,72.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5761,kind="quest",names={enUS="Slaying the Beast"},flags=0,spawns={[[{1,1800.66,-4374.51,-17.35},{1,1800.66,-4374.51,-17.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5762,kind="quest",names={enUS="Hemet Nesingwary"},flags=0,spawns={[[{1,-6233.24,-3855.97,-58.67},{0,-11628.6,-54.56,11.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5763,kind="quest",names={enUS="Hunting in Stranglethorn"},flags=0,spawns={[[{1,-1714.58,3107.18,33.58},{0,-11628.6,-54.56,11.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5781,kind="quest",names={enUS="Of Forgotten Memories"},flags=0,spawns={[[{0,2672.04,-2478.26,72.7},{0,2672.04,-2478.26,72.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5801,kind="quest",names={enUS="Fire Plume Forged"},flags=0,spawns={[[{1,-7200.43,-3769.82,8.76},{0,965.13,-1417.87,66.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5802,kind="quest",names={enUS="Fire Plume Forged"},flags=0,spawns={[[{1,-7200.43,-3769.82,8.76},{0,1751.82,-729.99,60.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5803,kind="quest",names={enUS="Araj's Scarab"},flags=2,spawns={[[{0,965.13,-1417.87,66.55},{0,965.13,-1417.87,66.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5804,kind="quest",names={enUS="Araj's Scarab"},flags=2,spawns={[[{0,1751.82,-729.99,60.15},{0,1751.82,-729.99,60.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5805,kind="quest",names={enUS="Welcome!"},flags=1,spawns={[[{0,-8908.31,-108.52,81.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5821,kind="quest",names={enUS="Bodyguard for Hire "},flags=2,spawns={[[{1,-691.46,1520.09,90.36},{1,-1402.43,1497.07,61.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5841,kind="quest",names={enUS="Welcome!"},flags=1,spawns={[[{0,-6230.39,320.45,383.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5842,kind="quest",names={enUS="Welcome!"},flags=1,spawns={[[{1,10324.1,820.37,1326.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5843,kind="quest",names={enUS="Welcome!"},flags=1,spawns={[[{1,-638.16,-4237.94,38.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5844,kind="quest",names={enUS="Welcome!"},flags=1,spawns={[[{1,-2909.55,-231.81,53.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5845,kind="quest",names={enUS="Of Lost Honor"},flags=0,spawns={[[{0,2672.04,-2478.26,72.7},{0,2672.04,-2478.26,72.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5846,kind="quest",names={enUS="Of Love and Family"},flags=0,spawns={[[{0,2672.04,-2478.26,72.7},{0,1206.14,-2411.52,61.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5847,kind="quest",names={enUS="Welcome!"},flags=1,spawns={[[{0,1834.02,1581.34,95.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5848,kind="quest",names={enUS="Of Love and Family"},flags=0,spawns={[[{0,1206.14,-2411.52,61.22},{0,2672.04,-2478.26,72.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5861,kind="quest",names={enUS="Find Myranda"},flags=0,spawns={[[{0,2672.04,-2478.26,72.7},{0,1134.97,-1767.47,64.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5862,kind="quest",names={enUS="Scarlet Subterfuge"},flags=0,spawns={[[{0,1134.97,-1767.47,64.75},{0,2942.58,-1390.09,167.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5863,kind="quest",names={enUS="The Dunemaul Compound"},flags=0,spawns={[[{1,-7135.48,-3863.11,9.51},{1,-7135.48,-3863.11,9.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5881,kind="quest",names={enUS="Calling in the Reserves"},flags=0,spawns={[[{1,925.3,940.92,105.58},{1,-4602.11,-1835.37,86.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5882,kind="quest",names={enUS="Salve via Hunting"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5883,kind="quest",names={enUS="Salve via Mining"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5884,kind="quest",names={enUS="Salve via Gathering"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5885,kind="quest",names={enUS="Salve via Skinning"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5886,kind="quest",names={enUS="Salve via Disenchanting"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5887,kind="quest",names={enUS="Salve via Hunting"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5888,kind="quest",names={enUS="Salve via Mining"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5889,kind="quest",names={enUS="Salve via Gathering"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5890,kind="quest",names={enUS="Salve via Skinning"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5891,kind="quest",names={enUS="Salve via Disenchanting"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5892,kind="quest",names={enUS="Irondeep Supplies"},flags=0,spawns={[[{30,587.63,-45.98,37.54},{30,587.63,-45.98,37.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5893,kind="quest",names={enUS="Coldtooth Supplies"},flags=0,spawns={[[{30,-1293.79,-194.41,72.44},{30,-1293.79,-194.41,72.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5901,kind="quest",names={enUS="A Plague Upon Thee"},flags=0,spawns={[[{0,1658.37,-730.49,59.25},{0,1658.37,-730.49,59.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5902,kind="quest",names={enUS="A Plague Upon Thee"},flags=0,spawns={[[{0,1658.37,-730.49,59.25},{0,2449.53,-1662.01,104.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5903,kind="quest",names={enUS="A Plague Upon Thee"},flags=0,spawns={[[{0,934.77,-1450.32,62.73},{0,934.77,-1450.32,62.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5904,kind="quest",names={enUS="A Plague Upon Thee"},flags=0,spawns={[[{0,934.77,-1450.32,62.73},{0,2449.53,-1662.01,104.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5921,kind="quest",names={enUS="Moonglade"},flags=0,spawns={[[{1,10179.0,2563.98,1340.13},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5922,kind="quest",names={enUS="Moonglade"},flags=0,spawns={[[{1,-1039.41,-281.56,159.11},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5923,kind="quest",names={enUS="Heeding the Call"},flags=0,spawns={[[{1,10186.3,2570.38,1326.05},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5924,kind="quest",names={enUS="Heeding the Call"},flags=0,spawns={[[{0,-8741.68,1095.5,93.8},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5925,kind="quest",names={enUS="Heeding the Call"},flags=0,spawns={[[{1,9741.91,966.0,1293.78},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5926,kind="quest",names={enUS="Heeding the Call"},flags=0,spawns={[[{1,-1300.28,38.49,129.29},{1,-1039.41,-281.56,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5927,kind="quest",names={enUS="Heeding the Call"},flags=0,spawns={[[{1,1633.99,-4439.37,15.52},{1,-1039.41,-281.56,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5928,kind="quest",names={enUS="Heeding the Call"},flags=0,spawns={[[{1,-2315.75,-442.63,-5.36},{1,-1039.41,-281.56,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5929,kind="quest",names={enUS="Great Bear Spirit"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5930,kind="quest",names={enUS="Great Bear Spirit"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5931,kind="quest",names={enUS="Back to Darnassus"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5932,kind="quest",names={enUS="Back to Thunder Bluff"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,-1039.41,-281.56,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5941,kind="quest",names={enUS="Return to Chromie"},flags=0,spawns={[[{0,2257.31,-5340.87,86.8},{0,1452.81,-1279.91,68.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5942,kind="quest",names={enUS="Hidden Treasures"},flags=0,spawns={[[{0,1456.32,-3596.44,86.96},{0,1461.95,-3586.53,87.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5943,kind="quest",names={enUS="Gizelton Caravan"},flags=2,spawns={[[{1,-694.27,1524.21,90.36},{1,-1402.43,1497.07,61.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5944,kind="quest",names={enUS="In Dreams"},flags=0,spawns={[[{0,2942.58,-1390.09,167.42},{0,2672.04,-2478.26,72.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5961,kind="quest",names={enUS="The Champion of the Banshee Queen"},flags=0,spawns={[[{0,1290.41,316.25,-57.24},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5981,kind="quest",names={enUS="Rampaging Giants"},flags=2,spawns={[[{1,8067.48,-3862.44,763.09},{1,8067.48,-3862.44,763.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6001,kind="quest",names={enUS="Body and Heart"},flags=0,spawns={[[{1,10179.0,2563.98,1340.13},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6002,kind="quest",names={enUS="Body and Heart"},flags=0,spawns={[[{1,-1039.41,-281.56,159.11},{1,-1039.41,-281.56,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6004,kind="quest",names={enUS="Unfinished Business"},flags=0,spawns={[[{0,2562.35,-1815.91,33.52},{0,2562.35,-1815.91,33.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6021,kind="quest",names={enUS="Zaeldarr the Outcast"},flags=0,spawns={[[{0,2151.72,-5264.51,95.87},{0,2151.72,-5264.51,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6022,kind="quest",names={enUS="To Kill With Purpose"},flags=0,spawns={[[{0,1870.97,-3212.71,125.24},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6023,kind="quest",names={enUS="Unfinished Business"},flags=0,spawns={[[{0,2562.35,-1815.91,33.52},{0,2562.35,-1815.91,33.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6024,kind="quest",names={enUS="Hameya's Plea"},flags=0,spawns={[[{0,1600.31,-3241.3,66.83},{0,1576.2,-3270.77,87.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6025,kind="quest",names={enUS="Unfinished Business"},flags=0,spawns={[[{0,2562.35,-1815.91,33.52},{0,2562.35,-1815.91,33.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6026,kind="quest",names={enUS="That's Asking A Lot"},flags=0,spawns={[[{0,2303.41,-5305.53,82.08},{0,2303.41,-5305.53,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6027,kind="quest",names={enUS="Book of the Ancients"},flags=0,spawns={[[{1,-362.25,2485.14,75.5},{1,-362.25,2485.14,75.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6028,kind="quest",names={enUS="The Everlook Report"},flags=0,spawns={[[{1,6688.56,-4672.37,721.74},{0,971.65,-1430.91,65.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6029,kind="quest",names={enUS="The Everlook Report"},flags=0,spawns={[[{1,6688.56,-4672.37,721.74},{0,1775.48,-725.93,59.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6030,kind="quest",names={enUS="Duke Nicholas Zverenhoff"},flags=0,spawns={[[{1,6688.56,-4672.37,721.74},{0,2255.89,-5337.72,86.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6031,kind="quest",names={enUS="Runecloth"},flags=2,spawns={[[{1,7025.63,-2135.69,586.41},{1,7025.63,-2135.69,586.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6032,kind="quest",names={enUS="Sacred Cloth"},flags=2,spawns={[[{1,7025.63,-2135.69,586.41},{1,7025.63,-2135.69,586.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6041,kind="quest",names={enUS="When Smokey Sings, I Get Violent"},flags=0,spawns={[[{0,2303.41,-5305.53,82.08},{0,2303.41,-5305.53,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6042,kind="quest",names={enUS="Un-Life's Little Annoyances"},flags=0,spawns={[[{0,1870.97,-3212.71,125.24},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6061,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,-2180.22,-408.82,-4.52},{1,-2180.22,-408.82,-4.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6062,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,275.34,-4704.0,11.71},{1,275.34,-4704.0,11.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6063,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,9812.33,928.81,1308.19},{1,9812.33,928.81,1308.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6064,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{0,-5618.54,-454.07,407.84},{0,-5618.54,-454.07,407.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6065,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,-1464.61,-93.78,159.1},{1,-2180.22,-408.82,-4.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6066,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,-2865.4,-225.73,54.96},{1,-2180.22,-408.82,-4.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6067,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,275.34,-4704.0,11.71},{1,-2180.22,-408.82,-4.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6068,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,-635.46,-4227.52,38.37},{1,275.34,-4704.0,11.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6069,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,2107.35,-4633.78,58.74},{1,275.34,-4704.0,11.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6070,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,2107.35,-4633.78,58.74},{1,275.34,-4704.0,11.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6071,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,10178.0,2511.01,1343.24},{1,9812.33,928.81,1308.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6072,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,10458.5,827.87,1381.02},{1,9812.33,928.81,1308.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6073,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{1,10187.0,2491.67,1358.62},{1,9812.33,928.81,1308.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6074,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{0,-6091.79,365.14,395.62},{0,-5618.54,-454.07,407.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6075,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{0,-5006.6,-1266.04,507.84},{0,-5618.54,-454.07,407.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6076,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{0,-8415.76,552.7,95.53},{0,-5618.54,-454.07,407.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6081,kind="quest",names={enUS="Training the Beast"},flags=0,spawns={[[{1,275.34,-4704.0,11.71},{1,2100.58,-4606.96,58.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6082,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,275.34,-4704.0,11.71},{1,275.34,-4704.0,11.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6083,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,275.34,-4704.0,11.71},{1,275.34,-4704.0,11.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6084,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{0,-5618.54,-454.07,407.84},{0,-5618.54,-454.07,407.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6085,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{0,-5618.54,-454.07,407.84},{0,-5618.54,-454.07,407.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6086,kind="quest",names={enUS="Training the Beast"},flags=0,spawns={[[{0,-5618.54,-454.07,407.84},{0,-5022.09,-1273.85,507.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6087,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,-2180.22,-408.82,-4.52},{1,-2180.22,-408.82,-4.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6088,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,-2180.22,-408.82,-4.52},{1,-2180.22,-408.82,-4.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6089,kind="quest",names={enUS="Training the Beast"},flags=0,spawns={[[{1,-2180.22,-408.82,-4.52},{1,-1474.76,-81.37,161.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6101,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,9812.33,928.81,1308.19},{1,9812.33,928.81,1308.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6102,kind="quest",names={enUS="Taming the Beast"},flags=0,spawns={[[{1,9812.33,928.81,1308.19},{1,9812.33,928.81,1308.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6103,kind="quest",names={enUS="Training the Beast"},flags=0,spawns={[[{1,9812.33,928.81,1308.19},{1,10178.0,2511.01,1343.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6121,kind="quest",names={enUS="Lessons Anew"},flags=0,spawns={[[{1,10179.0,2563.98,1340.13},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6122,kind="quest",names={enUS="The Principal Source"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,6557.88,472.97,9.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6123,kind="quest",names={enUS="Gathering the Cure"},flags=0,spawns={[[{1,6557.88,472.97,9.1},{1,6557.88,472.97,9.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6124,kind="quest",names={enUS="Curing the Sick"},flags=0,spawns={[[{1,6557.88,472.97,9.1},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6125,kind="quest",names={enUS="Power over Poison"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6126,kind="quest",names={enUS="Lessons Anew"},flags=0,spawns={[[{1,-1039.41,-281.56,159.11},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6127,kind="quest",names={enUS="The Principal Source"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,-544.99,-2672.77,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6128,kind="quest",names={enUS="Gathering the Cure"},flags=0,spawns={[[{1,-544.99,-2672.77,95.87},{1,-544.99,-2672.77,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6129,kind="quest",names={enUS="Curing the Sick"},flags=0,spawns={[[{1,-544.99,-2672.77,95.87},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6130,kind="quest",names={enUS="Power over Poison"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,-1039.41,-281.56,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6132,kind="quest",names={enUS="Get Me Out of Here!"},flags=0,spawns={[[{1,-1151.77,2707.09,111.2},{1,-1401.4,2082.97,61.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6133,kind="quest",names={enUS="The Ranger Lord's Behest"},flags=0,spawns={[[{0,1870.97,-3212.71,125.24},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6134,kind="quest",names={enUS="Ghost-o-plasm Round Up"},flags=0,spawns={[[{1,-1401.4,2082.97,61.94},{1,-1401.4,2082.97,61.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6135,kind="quest",names={enUS="Duskwing, Oh How I Hate Thee..."},flags=2,spawns={[[{0,1870.97,-3212.71,125.24},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6136,kind="quest",names={enUS="The Corpulent One"},flags=2,spawns={[[{0,1870.97,-3212.71,125.24},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6141,kind="quest",names={enUS="Brother Anton"},flags=0,spawns={[[{0,-8496.03,808.55,96.87},{1,215.07,1242.78,197.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6142,kind="quest",names={enUS="Clam Bait"},flags=0,spawns={[[{1,-1705.49,3215.33,8.02},{1,-1705.49,3215.33,8.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6143,kind="quest",names={enUS="Other Fish to Fry "},flags=0,spawns={[[{1,-1732.59,3184.92,4.11},{1,-1732.59,3184.92,4.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6144,kind="quest",names={enUS="The Call to Command"},flags=2,spawns={[[{0,1870.97,-3212.71,125.24},{0,1287.77,333.51,-60.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6145,kind="quest",names={enUS="The Crimson Courier"},flags=0,spawns={[[{0,1287.77,333.51,-60.0},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6146,kind="quest",names={enUS="Nathanos' Ruse"},flags=0,spawns={[[{0,1870.97,-3212.71,125.24},{0,1651.43,-5492.02,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6147,kind="quest",names={enUS="Return to Nathanos"},flags=0,spawns={[[{0,1651.43,-5492.02,101.95},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6148,kind="quest",names={enUS="The Scarlet Oracle, Demetria"},flags=0,spawns={[[{0,1870.97,-3212.71,125.24},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6161,kind="quest",names={enUS="Claim Rackmore's Treasure!"},flags=0,spawns={[[{1,-459.51,2611.73,2.09},{1,191.08,2884.41,2.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6162,kind="quest",names={enUS="A Husband's Last Battle"},flags=0,spawns={[[{1,5112.19,-359.29,357.62},{1,5112.19,-359.29,357.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6163,kind="quest",names={enUS="Ramstein"},flags=2,spawns={[[{0,1870.97,-3212.71,125.24},{0,1870.97,-3212.71,125.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6164,kind="quest",names={enUS="Augustus' Receipt Book"},flags=0,spawns={[[{0,2935.74,-2744.64,109.69},{0,2935.74,-2744.64,109.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6181,kind="quest",names={enUS="A Swift Message"},flags=0,spawns={[[{0,-10500.6,1021.59,60.61},{0,-10628.3,1037.27,34.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6182,kind="quest",names={enUS="The First and the Last"},flags=0,spawns={[[{0,-8439.98,329.39,122.58},{0,-8815.27,362.3,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6183,kind="quest",names={enUS="Honor the Dead"},flags=0,spawns={[[{0,-8815.27,362.3,109.6},{0,-8815.27,362.3,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6184,kind="quest",names={enUS="Flint Shadowmore"},flags=0,spawns={[[{0,-8815.27,362.3,109.6},{0,944.16,-1458.45,62.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6185,kind="quest",names={enUS="The Eastern Plagues"},flags=0,spawns={[[{0,944.16,-1458.45,62.65},{0,944.16,-1458.45,62.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6186,kind="quest",names={enUS="The Blightcaller Cometh"},flags=0,spawns={[[{0,944.16,-1458.45,62.65},{0,-8439.98,329.39,122.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6187,kind="quest",names={enUS="Order Must Be Restored"},flags=0,spawns={[[{0,-8439.98,329.39,122.58},{0,-8439.98,329.39,122.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6261,kind="quest",names={enUS="Dungar Longdrink"},flags=0,spawns={[[{0,-8702.28,382.05,103.91},{0,-8835.76,490.08,109.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6281,kind="quest",names={enUS="Continue to Stormwind"},flags=0,spawns={[[{0,-10628.3,1037.27,34.19},{0,-8702.28,382.05,103.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6282,kind="quest",names={enUS="Harpies Threaten"},flags=0,spawns={[[{1,925.3,940.92,105.58},{1,925.3,940.92,105.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6283,kind="quest",names={enUS="Bloodfury Bloodline"},flags=0,spawns={[[{1,925.3,940.92,105.58},{1,925.3,940.92,105.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6284,kind="quest",names={enUS="Arachnophobia"},flags=0,spawns={[[{1,925.3,940.92,105.58},{1,451.5,361.61,51.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6285,kind="quest",names={enUS="Return to Lewis"},flags=0,spawns={[[{0,-8835.76,490.08,109.7},{0,-10500.6,1021.59,60.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6301,kind="quest",names={enUS="Cycle of Rebirth"},flags=2,spawns={[[{1,1015.68,928.04,103.52},{1,1015.68,928.04,103.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6321,kind="quest",names={enUS="Supplying the Sepulcher"},flags=0,spawns={[[{0,499.65,1626.22,125.75},{0,473.94,1533.95,131.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6322,kind="quest",names={enUS="Michael Garrett"},flags=0,spawns={[[{0,1610.45,283.26,-43.02},{0,1567.12,266.35,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6323,kind="quest",names={enUS="Ride to the Undercity"},flags=0,spawns={[[{0,473.94,1533.95,131.96},{0,1610.45,283.26,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6324,kind="quest",names={enUS="Return to Podrig"},flags=0,spawns={[[{0,1567.12,266.35,-43.02},{0,499.65,1626.22,125.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6341,kind="quest",names={enUS="The Bounty of Teldrassil"},flags=0,spawns={[[{1,8694.04,950.26,12.91},{1,8640.58,841.12,23.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6342,kind="quest",names={enUS="Flight to Auberdine"},flags=0,spawns={[[{1,8640.58,841.12,23.35},{1,6399.57,533.39,8.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6343,kind="quest",names={enUS="Return to Nessa"},flags=0,spawns={[[{1,6399.57,533.39,8.74},{1,8694.04,950.26,12.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6344,kind="quest",names={enUS="Nessa Shadowsong"},flags=0,spawns={[[{1,9918.06,2190.34,1328.27},{1,8694.04,950.26,12.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6361,kind="quest",names={enUS="A Bundle of Hides"},flags=0,spawns={[[{1,-350.08,-2566.59,97.44},{1,-437.14,-2596.0,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6362,kind="quest",names={enUS="Ride to Thunder Bluff"},flags=0,spawns={[[{1,-437.14,-2596.0,95.87},{1,-1238.58,38.97,127.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6363,kind="quest",names={enUS="Tal the Wind Rider Master"},flags=0,spawns={[[{1,-1238.58,38.97,127.15},{1,-1196.75,26.08,177.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6364,kind="quest",names={enUS="Return to Jahan"},flags=0,spawns={[[{1,-1196.75,26.08,177.03},{1,-350.08,-2566.59,97.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6365,kind="quest",names={enUS="Meats to Orgrimmar"},flags=0,spawns={[[{1,-403.68,-2709.34,97.73},{1,-437.14,-2596.0,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6381,kind="quest",names={enUS="New Life"},flags=0,spawns={[[{1,1015.68,928.04,103.52},{1,1015.68,928.04,103.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6382,kind="quest",names={enUS="The Ashenvale Hunt"},flags=0,spawns={[[{1,-2382.81,-1922.69,95.87},{1,2310.52,-2554.7,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6383,kind="quest",names={enUS="The Ashenvale Hunt"},flags=0,spawns={[[{1,2310.52,-2554.7,101.95},{1,2310.52,-2554.7,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6384,kind="quest",names={enUS="Ride to Orgrimmar"},flags=0,spawns={[[{1,-437.14,-2596.0,95.87},{1,1633.99,-4439.37,15.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6385,kind="quest",names={enUS="Doras the Wind Rider Master"},flags=0,spawns={[[{1,1633.99,-4439.37,15.52},{1,1676.25,-4313.45,61.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6386,kind="quest",names={enUS="Return to the Crossroads."},flags=0,spawns={[[{1,1676.25,-4313.45,61.72},{1,-403.68,-2709.34,97.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6387,kind="quest",names={enUS="Honor Students"},flags=0,spawns={[[{0,-5366.93,-3014.87,319.56},{0,-5424.85,-2929.87,347.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6388,kind="quest",names={enUS="Gryth Thurden"},flags=0,spawns={[[{0,-4708.06,-1120.93,504.53},{0,-4821.13,-1152.4,502.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6389,kind="quest",names={enUS="A Plague Upon Thee"},flags=0,spawns={[[{0,934.77,-1450.32,62.73},{0,2449.53,-1662.01,104.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6390,kind="quest",names={enUS="A Plague Upon Thee"},flags=0,spawns={[[{0,1658.37,-730.49,59.25},{0,2449.53,-1662.01,104.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6391,kind="quest",names={enUS="Ride to Ironforge"},flags=0,spawns={[[{0,-5424.85,-2929.87,347.64},{0,-4708.06,-1120.93,504.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6392,kind="quest",names={enUS="Return to Brock"},flags=0,spawns={[[{0,-4821.13,-1152.4,502.3},{0,-5366.93,-3014.87,319.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6393,kind="quest",names={enUS="Elemental War"},flags=0,spawns={[[{1,824.63,933.27,155.39},{1,824.63,933.27,155.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6394,kind="quest",names={enUS="Thazz'ril's Pick"},flags=0,spawns={[[{1,-611.59,-4322.08,40.09},{1,-611.59,-4322.08,40.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6395,kind="quest",names={enUS="Marla's Last Wish"},flags=0,spawns={[[{0,1847.73,1638.65,97.02},{0,1847.73,1638.65,97.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6401,kind="quest",names={enUS="Kaya's Alive"},flags=0,spawns={[[{1,-263.0,-943.0,12.44},{1,1015.68,928.04,103.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6402,kind="quest",names={enUS="Stormwind Rendezvous"},flags=0,spawns={[[{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6403,kind="quest",names={enUS="The Great Masquerade"},flags=0,spawns={[[{0,-8439.98,329.39,122.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6421,kind="quest",names={enUS="Boulderslide Ravine"},flags=0,spawns={[[{1,831.23,939.91,155.07},{1,831.23,939.91,155.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6441,kind="quest",names={enUS="Satyr Horns"},flags=0,spawns={[[{1,2309.79,-2513.19,105.39},{1,2309.79,-2513.19,105.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6442,kind="quest",names={enUS="Naga at the Zoram Strand"},flags=0,spawns={[[{1,3331.24,1025.91,6.36},{1,3331.24,1025.91,6.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6461,kind="quest",names={enUS="Blood Feeders"},flags=0,spawns={[[{1,-177.57,-233.32,8.88},{1,-177.57,-233.32,8.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6462,kind="quest",names={enUS="Troll Charm"},flags=0,spawns={[[{1,3333.34,1028.3,6.36},{1,3333.34,1028.3,6.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6481,kind="quest",names={enUS="Earthen Arise"},flags=0,spawns={[[{1,831.23,939.91,155.07},{1,831.23,939.91,155.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6482,kind="quest",names={enUS="Freedom to Ruul"},flags=0,spawns={[[{1,3347.35,-694.7,159.93},{1,2331.42,-2573.9,102.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6501,kind="quest",names={enUS="The Dragon's Eye"},flags=0,spawns={[[{0,-8439.98,329.39,122.58},{1,6109.63,-4189.44,850.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6502,kind="quest",names={enUS="Drakefire Amulet"},flags=0,spawns={[[{1,6109.63,-4189.44,850.45},{1,6109.63,-4189.44,850.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6503,kind="quest",names={enUS="Ashenvale Outrunners"},flags=0,spawns={[[{1,2054.63,-2400.39,87.83},{1,2054.63,-2400.39,87.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6504,kind="quest",names={enUS="The Lost Pages"},flags=0,spawns={[[{1,1937.83,-2337.02,92.79},{1,1937.83,-2337.02,92.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6521,kind="quest",names={enUS="An Unholy Alliance"},flags=0,spawns={[[{0,1287.77,333.51,-60.0},{0,1287.77,333.51,-60.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6522,kind="quest",names={enUS="An Unholy Alliance"},flags=1,spawns={[[{0,1287.77,333.51,-60.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6523,kind="quest",names={enUS="Protect Kaya"},flags=0,spawns={[[{1,129.71,-342.52,3.68},{1,-263.0,-943.0,12.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6541,kind="quest",names={enUS="Report to Kadrak"},flags=0,spawns={[[{1,-473.2,-2595.7,103.81},{1,1246.34,-2253.31,108.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6542,kind="quest",names={enUS="Report to Kadrak"},flags=0,spawns={[[{1,-173.26,-331.17,9.8},{1,1246.34,-2253.31,108.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6543,kind="quest",names={enUS="The Warsong Reports"},flags=0,spawns={[[{1,1246.34,-2253.31,108.37},{1,1246.34,-2253.31,108.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6544,kind="quest",names={enUS="Torek's Assault"},flags=0,spawns={[[{1,1778.68,-2241.09,107.94},{1,2271.91,-2511.46,102.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6545,kind="quest",names={enUS="Warsong Runner Update"},flags=0,spawns={[[{1,3357.72,995.13,4.77},{1,3357.72,995.13,4.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6546,kind="quest",names={enUS="Warsong Outrider Update"},flags=0,spawns={[[{1,2526.86,-2817.97,158.48},{1,2526.86,-2817.97,158.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6547,kind="quest",names={enUS="Warsong Scout Update"},flags=0,spawns={[[{1,2045.41,-2396.98,87.87},{1,2045.41,-2396.98,87.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6548,kind="quest",names={enUS="Avenge My Village"},flags=0,spawns={[[{1,-263.0,-943.0,12.44},{1,-263.0,-943.0,12.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6561,kind="quest",names={enUS="Blackfathom Villainy"},flags=0,spawns={[[{48,-531.6,318.99,-49.96},{1,-1087.89,-225.03,159.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6562,kind="quest",names={enUS="Trouble in the Deeps"},flags=0,spawns={[[{1,824.63,933.27,155.39},{1,3355.07,1033.14,6.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6563,kind="quest",names={enUS="The Essence of Aku'Mai"},flags=0,spawns={[[{1,3355.07,1033.14,6.03},{1,3355.07,1033.14,6.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6564,kind="quest",names={enUS="Allegiance to the Old Gods"},flags=1,spawns={[[{1,3355.07,1033.14,6.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6565,kind="quest",names={enUS="Allegiance to the Old Gods"},flags=0,spawns={[[{1,3355.07,1033.14,6.03},{1,3355.07,1033.14,6.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6566,kind="quest",names={enUS="What the Wind Carries"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6567,kind="quest",names={enUS="The Champion of the Horde"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,-3211.73,2217.37,33.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6568,kind="quest",names={enUS="The Testament of Rexxar"},flags=0,spawns={[[{1,-3211.73,2217.37,33.83},{0,1134.97,-1767.47,64.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6569,kind="quest",names={enUS="Oculus Illusions"},flags=0,spawns={[[{0,1134.97,-1767.47,64.75},{0,1134.97,-1767.47,64.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6570,kind="quest",names={enUS="Emberstrife"},flags=0,spawns={[[{0,1134.97,-1767.47,64.75},{1,-5103.36,-3949.53,41.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6571,kind="quest",names={enUS="Warsong Supplies"},flags=0,spawns={[[{1,2073.24,-2417.15,87.15},{1,2073.24,-2417.15,87.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6581,kind="quest",names={enUS="Warsong Saw Blades"},flags=0,spawns={[[{1,2309.79,-2513.19,105.39},{1,2309.79,-2513.19,105.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6582,kind="quest",names={enUS="The Test of Skulls, Scryer"},flags=0,spawns={[[{1,-5103.36,-3949.53,41.49},{1,-5103.36,-3949.53,41.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6583,kind="quest",names={enUS="The Test of Skulls, Somnus"},flags=0,spawns={[[{1,-5103.36,-3949.53,41.49},{1,-5103.36,-3949.53,41.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6584,kind="quest",names={enUS="The Test of Skulls, Chronalis"},flags=0,spawns={[[{1,-5103.36,-3949.53,41.49},{1,-5103.36,-3949.53,41.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6585,kind="quest",names={enUS="The Test of Skulls, Axtroz"},flags=0,spawns={[[{1,-5103.36,-3949.53,41.49},{1,-5103.36,-3949.53,41.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6601,kind="quest",names={enUS="Ascension..."},flags=0,spawns={[[{1,-5103.36,-3949.53,41.49},{1,-3211.73,2217.37,33.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6602,kind="quest",names={enUS="Blood of the Black Dragon Champion"},flags=0,spawns={[[{1,-3211.73,2217.37,33.83},{1,-3211.73,2217.37,33.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6603,kind="quest",names={enUS="Trouble in Winterspring!"},flags=0,spawns={[[{1,6726.73,-4623.79,721.06},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6604,kind="quest",names={enUS="Enraged Wildkin"},flags=0,spawns={[[{1,6714.13,-4655.94,721.72},{1,7093.02,-4018.56,744.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6605,kind="quest",names={enUS="A Strange One"},flags=0,spawns={[[{1,6714.13,-4655.94,721.72},{1,5126.82,-325.13,358.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6606,kind="quest",names={enUS="A Little Luck"},flags=0,spawns={[[{1,6714.13,-4655.94,721.72},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6607,kind="quest",names={enUS="Nat Pagle, Angler Extreme"},flags=0,spawns={[[{1,-4135.29,-4052.02,1.52},{1,-4135.29,-4052.02,1.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6608,kind="quest",names={enUS="You Too Good."},flags=0,spawns={[[{1,2000.62,-4659.66,26.5},{1,-4135.29,-4052.02,1.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6609,kind="quest",names={enUS="I Got Nothin' Left!"},flags=0,spawns={[[{0,-4605.72,-1093.62,511.73},{1,-4135.29,-4052.02,1.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6610,kind="quest",names={enUS="Clamlette Surprise"},flags=0,spawns={[[{1,-7168.27,-3850.27,8.85},{1,-7168.27,-3850.27,8.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6611,kind="quest",names={enUS="To Gadgetzan You Go!"},flags=0,spawns={[[{1,1769.16,-4485.63,45.5},{1,-7168.27,-3850.27,8.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6612,kind="quest",names={enUS="I Know A Guy..."},flags=0,spawns={[[{0,-4761.46,-1188.56,509.48},{1,-7168.27,-3850.27,8.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6621,kind="quest",names={enUS="King of the Foulweald"},flags=0,spawns={[[{1,3345.46,1013.93,3.4},{1,3345.46,1013.93,3.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6622,kind="quest",names={enUS="Triage"},flags=0,spawns={[[{0,-1018.77,-3509.47,63.03},{0,-1018.77,-3509.47,63.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6623,kind="quest",names={enUS="Horde Trauma"},flags=0,spawns={[[{1,1482.72,-4159.95,43.88},{0,-1018.77,-3509.47,63.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6624,kind="quest",names={enUS="Triage"},flags=0,spawns={[[{1,-3747.27,-4532.25,11.99},{1,-3747.27,-4532.25,11.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6625,kind="quest",names={enUS="Alliance Trauma"},flags=0,spawns={[[{0,-4876.63,-1149.14,512.52},{1,-3747.27,-4532.25,11.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6626,kind="quest",names={enUS="A Host of Evil"},flags=0,spawns={[[{1,-4801.73,-2343.74,116.1},{1,-4801.73,-2343.74,116.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6627,kind="quest",names={enUS="Test of Lore"},flags=0,spawns={[[{1,1429.03,-602.06,62.85},{1,1429.03,-602.06,62.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6628,kind="quest",names={enUS="Test of Lore"},flags=0,spawns={[[{0,1459.2,318.67,-50.77},{0,1459.2,318.67,-50.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6629,kind="quest",names={enUS="Kill Grundig Darkcloud"},flags=0,spawns={[[{1,-263.0,-943.0,12.44},{1,-263.0,-943.0,12.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6641,kind="quest",names={enUS="Vorsha the Lasher"},flags=0,spawns={[[{1,3341.65,1004.38,3.9},{1,3357.72,995.13,4.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6642,kind="quest",names={enUS="Favor Amongst the Brotherhood, Dark Iron Ore"},flags=2,spawns={[[{230,912.52,-185.86,-43.62},{230,912.52,-185.86,-43.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6643,kind="quest",names={enUS="Favor Amongst the Brotherhood, Fiery Core"},flags=2,spawns={[[{230,912.52,-185.86,-43.62},{230,912.52,-185.86,-43.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6644,kind="quest",names={enUS="Favor Amongst the Brotherhood, Lava Core"},flags=2,spawns={[[{230,912.52,-185.86,-43.62},{230,912.52,-185.86,-43.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6645,kind="quest",names={enUS="Favor Amongst the Brotherhood, Core Leather"},flags=2,spawns={[[{230,912.52,-185.86,-43.62},{230,912.52,-185.86,-43.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6646,kind="quest",names={enUS="Favor Amongst the Brotherhood, Blood of the Mountain"},flags=2,spawns={[[{230,912.52,-185.86,-43.62},{230,912.52,-185.86,-43.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6661,kind="quest",names={enUS="Deeprun Rat Roundup"},flags=0,spawns={[[{369,-19.63,40.08,-4.21},{369,-19.63,40.08,-4.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6662,kind="quest",names={enUS="Me Brother, Nipsy"},flags=0,spawns={[[{369,-19.63,40.08,-4.21},{369,-20.98,2459.93,-4.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6681,kind="quest",names={enUS="The Manor, Ravenholdt"},flags=1,spawns={[[{0,0.7,-1581.18,203.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6701,kind="quest",names={enUS="Syndicate Emblems"},flags=2,spawns={[[{0,65.32,-1497.15,174.15},{0,-28.81,-1404.96,170.13},{0,42.37,-1512.08,173.93},{0,65.32,-1497.15,174.15},{0,-28.81,-1404.96,170.13},{0,42.37,-1512.08,173.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6721,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{0,-5006.6,-1266.04,507.84},{1,9812.33,928.81,1308.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6722,kind="quest",names={enUS="The Hunter's Path"},flags=0,spawns={[[{0,-8415.76,552.7,95.53},{1,9812.33,928.81,1308.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6741,kind="quest",names={enUS="More Booty!"},flags=0,spawns={[[{30,-1251.5,-316.33,62.66},{30,-1251.5,-316.33,62.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6761,kind="quest",names={enUS="The New Frontier"},flags=0,spawns={[[{1,10173.0,2569.92,1366.96},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6762,kind="quest",names={enUS="Rabine Saturna"},flags=0,spawns={[[{1,10179.0,2563.98,1340.13},{1,7797.39,-2574.32,488.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6781,kind="quest",names={enUS="More Armor Scraps"},flags=0,spawns={[[{30,647.61,-61.15,41.74},{30,647.61,-61.15,41.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6801,kind="quest",names={enUS="Lokholar the Ice Lord"},flags=0,spawns={[[{30,-1319.56,-342.68,60.34},{30,-1319.56,-342.68,60.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6804,kind="quest",names={enUS="Poisoned Water"},flags=0,spawns={[[{1,2849.59,-7297.15,20.4},{1,2849.59,-7297.15,20.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6805,kind="quest",names={enUS="Stormers and Rumblers"},flags=0,spawns={[[{1,2849.59,-7297.15,20.4},{1,2849.59,-7297.15,20.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6821,kind="quest",names={enUS="Eye of the Emberseer"},flags=0,spawns={[[{1,2849.59,-7297.15,20.4},{1,2849.59,-7297.15,20.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6822,kind="quest",names={enUS="The Molten Core"},flags=0,spawns={[[{1,2849.59,-7297.15,20.4},{1,2849.59,-7297.15,20.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6823,kind="quest",names={enUS="Agent of Hydraxis"},flags=0,spawns={[[{1,2849.59,-7297.15,20.4},{1,2849.59,-7297.15,20.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6824,kind="quest",names={enUS="Hands of the Enemy"},flags=0,spawns={[[{1,2849.59,-7297.15,20.4},{1,2849.59,-7297.15,20.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6825,kind="quest",names={enUS="Call of Air - Guse's Fleet"},flags=0,spawns={[[{30,-1332.0,-331.24,91.26},{30,-1332.0,-331.24,91.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6826,kind="quest",names={enUS="Call of Air - Jeztor's Fleet"},flags=0,spawns={[[{30,367.08,-516.74,72.02},{30,367.08,-516.74,72.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6827,kind="quest",names={enUS="Call of Air - Mulverick's Fleet"},flags=0,spawns={[[{30,-1341.47,-330.75,91.15},{30,-1341.47,-330.75,91.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6844,kind="quest",names={enUS="Umber, Archivist"},flags=0,spawns={[[{1,-6398.14,-314.36,-1.42},{1,7943.56,-2417.24,494.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6845,kind="quest",names={enUS="Uncovering Past Secrets"},flags=0,spawns={[[{1,7943.56,-2417.24,494.06},{1,7797.39,-2574.32,488.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6846,kind="quest",names={enUS="Begin the Attack!"},flags=0,spawns={[[{30,-157.78,-437.91,33.28},{30,-157.78,-437.91,33.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6847,kind="quest",names={enUS="Master Ryson's All Seeing Eye"},flags=0,spawns={[[{30,-325.45,-631.5,121.55},{30,-325.45,-631.5,121.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6848,kind="quest",names={enUS="Master Ryson's All Seeing Eye"},flags=0,spawns={[[{30,-325.45,-631.5,121.55},{30,-325.45,-631.5,121.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6881,kind="quest",names={enUS="Ivus the Forest Lord"},flags=0,spawns={[[{30,729.2,-78.81,51.63},{30,729.2,-78.81,51.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6921,kind="quest",names={enUS="Amongst the Ruins"},flags=0,spawns={[[{1,3355.07,1033.14,6.03},{1,3355.07,1033.14,6.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6922,kind="quest",names={enUS="Baron Aquanis"},flags=1,spawns={[[{1,3355.07,1033.14,6.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6941,kind="quest",names={enUS="Call of Air - Vipore's Fleet"},flags=0,spawns={[[{30,-1218.89,-350.26,57.69},{30,-1218.89,-350.26,57.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6942,kind="quest",names={enUS="Call of Air - Slidore's Fleet"},flags=0,spawns={[[{30,569.96,-42.02,37.76},{30,569.96,-42.02,37.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6943,kind="quest",names={enUS="Call of Air - Ichman's Fleet"},flags=0,spawns={[[{30,-1297.57,-264.63,114.15},{30,-1297.57,-264.63,114.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6961,kind="quest",names={enUS="Great-father Winter is Here!"},flags=0,spawns={[[{1,1651.95,-4428.67,16.92},{1,1626.74,-4416.81,15.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6962,kind="quest",names={enUS="Treats for Great-father Winter"},flags=0,spawns={[[{1,1626.74,-4416.81,15.55},{1,1626.74,-4416.81,15.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6963,kind="quest",names={enUS="Stolen Winter Veil Treats"},flags=0,spawns={[[{1,1651.95,-4428.67,16.92},{0,147.42,-208.91,153.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6964,kind="quest",names={enUS="The Reason for the Season"},flags=0,spawns={[[{1,1663.45,-4393.85,22.23},{1,1937.84,-4222.84,42.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6981,kind="quest",names={enUS="The Glowing Shard"},flags=1,spawns={[[{1,-602.27,-2259.71,211.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6982,kind="quest",names={enUS="Coldtooth Supplies"},flags=0,spawns={[[{30,587.63,-45.98,37.54},{30,587.63,-45.98,37.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6983,kind="quest",names={enUS="You're a Mean One..."},flags=0,spawns={[[{0,147.42,-208.91,153.49},{1,1651.95,-4428.67,16.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6984,kind="quest",names={enUS="A Smokywood Pastures Thank You!"},flags=0,spawns={[[{1,1651.95,-4428.67,16.92},{1,1626.74,-4416.81,15.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6985,kind="quest",names={enUS="Irondeep Supplies"},flags=0,spawns={[[{30,-1293.79,-194.41,72.44},{30,-1293.79,-194.41,72.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7001,kind="quest",names={enUS="Empty Stables"},flags=0,spawns={[[{30,-1243.74,-640.96,52.58},{30,-1243.74,-640.96,52.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7002,kind="quest",names={enUS="Ram Hide Harnesses"},flags=0,spawns={[[{30,-1252.27,-636.15,52.55},{30,-1252.27,-636.15,52.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7003,kind="quest",names={enUS="Zapped Giants"},flags=0,spawns={[[{1,-4378.62,2327.33,1.55},{1,-4378.62,2327.33,1.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7021,kind="quest",names={enUS="Great-father Winter is Here!"},flags=0,spawns={[[{0,-4914.36,-976.11,501.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7022,kind="quest",names={enUS="Greatfather Winter is Here!"},flags=0,spawns={[[{0,1629.23,218.48,-43.02},{0,-4914.36,-976.11,501.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7023,kind="quest",names={enUS="Greatfather Winter is Here!"},flags=0,spawns={[[{0,1629.23,218.48,-43.02},{0,-4914.36,-976.11,501.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7024,kind="quest",names={enUS="Great-father Winter is Here!"},flags=0,spawns={[[{0,1629.23,218.48,-43.02},{0,-4914.36,-976.11,501.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7025,kind="quest",names={enUS="Treats for Greatfather Winter"},flags=0,spawns={[[{0,-4914.36,-976.11,501.45},{0,-4914.36,-976.11,501.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7026,kind="quest",names={enUS="Ram Riding Harnesses"},flags=0,spawns={[[{30,600.03,-2.92,42.08},{30,600.03,-2.92,42.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7027,kind="quest",names={enUS="Empty Stables"},flags=0,spawns={[[{30,610.24,-21.85,43.27},{30,610.24,-21.85,43.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7028,kind="quest",names={enUS="Twisted Evils"},flags=0,spawns={[[{1,-735.86,1437.12,91.28},{1,-735.86,1437.12,91.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7029,kind="quest",names={enUS="Vyletongue Corruption"},flags=0,spawns={[[{1,-1656.33,3189.54,44.9},{1,-1656.33,3189.54,44.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7041,kind="quest",names={enUS="Vyletongue Corruption"},flags=2,spawns={[[{1,185.94,1153.64,168.34},{1,185.94,1153.64,168.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7042,kind="quest",names={enUS="Stolen Winter Veil Treats"},flags=0,spawns={[[{0,-4923.96,-980.01,501.55},{0,171.68,-260.07,150.13},{0,361.08,-54.29,145.19},{0,313.33,-377.0,169.6},{0,147.42,-208.91,153.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7043,kind="quest",names={enUS="You're a Mean One..."},flags=0,spawns={[[{0,147.42,-208.91,153.49},{0,-4923.96,-980.01,501.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7044,kind="quest",names={enUS="Legends of Maraudon"},flags=0,spawns={[[{1,-1465.35,2790.2,94.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7045,kind="quest",names={enUS="A Smokywood Pastures Thank You!"},flags=0,spawns={[[{0,-4923.96,-980.01,501.55},{0,-4914.36,-976.11,501.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7061,kind="quest",names={enUS="The Feast of Winter Veil"},flags=0,spawns={[[{1,1937.84,-4222.84,42.18},{1,-1209.64,-112.7,163.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7062,kind="quest",names={enUS="The Reason for the Season"},flags=0,spawns={[[{0,-4882.52,-952.8,501.55},{0,-4631.63,-1326.66,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7063,kind="quest",names={enUS="The Feast of Winter Veil"},flags=0,spawns={[[{0,-4631.63,-1326.66,503.46},{0,-4865.73,-1022.67,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7064,kind="quest",names={enUS="Corruption of Earth and Seed"},flags=0,spawns={[[{1,-1876.34,3025.16,19.35},{1,-1876.34,3025.16,19.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7065,kind="quest",names={enUS="Corruption of Earth and Seed"},flags=0,spawns={[[{1,132.22,1363.84,199.16},{1,132.22,1363.84,199.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7066,kind="quest",names={enUS="Seed of Life"},flags=0,spawns={[[{1,7848.3,-2216.35,470.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7067,kind="quest",names={enUS="The Pariah's Instructions"},flags=0,spawns={[[{1,-2145.71,1966.42,84.49},{1,-2145.71,1966.42,84.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7068,kind="quest",names={enUS="Shadowshard Fragments"},flags=0,spawns={[[{1,1466.88,-4229.92,43.04},{1,1466.88,-4229.92,43.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7070,kind="quest",names={enUS="Shadowshard Fragments"},flags=0,spawns={[[{1,-3757.47,-4462.28,65.12},{1,-3757.47,-4462.28,65.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7081,kind="quest",names={enUS="Alterac Valley Graveyards"},flags=0,spawns={[[{0,59.1,-246.02,129.42},{0,59.1,-246.02,129.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7082,kind="quest",names={enUS="The Graveyards of Alterac"},flags=0,spawns={[[{0,470.82,-1052.1,108.39},{0,470.82,-1052.1,108.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7101,kind="quest",names={enUS="Towers and Bunkers"},flags=0,spawns={[[{0,470.82,-1052.1,108.39},{0,470.82,-1052.1,108.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7102,kind="quest",names={enUS="Towers and Bunkers"},flags=0,spawns={[[{0,59.1,-246.02,129.42},{0,59.1,-246.02,129.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7121,kind="quest",names={enUS="The Quartermaster"},flags=0,spawns={[[{30,613.42,-150.76,33.45},{30,587.63,-45.98,37.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7122,kind="quest",names={enUS="Capture a Mine"},flags=0,spawns={[[{0,59.1,-246.02,129.42},{0,59.1,-246.02,129.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7123,kind="quest",names={enUS="Speak with our Quartermaster"},flags=0,spawns={[[{30,-1213.91,-370.62,56.45},{30,-1293.79,-194.41,72.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7124,kind="quest",names={enUS="Capture a Mine"},flags=0,spawns={[[{0,470.82,-1052.1,108.39},{0,470.82,-1052.1,108.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7141,kind="quest",names={enUS="The Battle of Alterac"},flags=0,spawns={[[{0,14.91,-354.98,131.13},{30,704.35,-22.91,50.22},{0,14.91,-354.98,131.13},{30,704.35,-22.91,50.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7142,kind="quest",names={enUS="The Battle for Alterac"},flags=0,spawns={[[{0,371.2,-1004.14,109.34},{0,371.2,-1004.14,109.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7161,kind="quest",names={enUS="Proving Grounds"},flags=2,spawns={[[{0,400.81,-960.11,110.5},{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7162,kind="quest",names={enUS="Proving Grounds"},flags=2,spawns={[[{0,-16.33,-321.62,131.25},{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7163,kind="quest",names={enUS="Rise and Be Recognized"},flags=2,spawns={[[{0,400.81,-960.11,110.5},{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7164,kind="quest",names={enUS="Honored Amongst the Clan"},flags=2,spawns={[[{0,400.81,-960.11,110.5},{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7165,kind="quest",names={enUS="Earned Reverence"},flags=2,spawns={[[{0,400.81,-960.11,110.5},{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7166,kind="quest",names={enUS="Legendary Heroes"},flags=2,spawns={[[{0,400.81,-960.11,110.5},{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7167,kind="quest",names={enUS="The Eye of Command"},flags=2,spawns={[[{0,400.81,-960.11,110.5},{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7168,kind="quest",names={enUS="Rise and Be Recognized"},flags=2,spawns={[[{0,-16.33,-321.62,131.25},{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7169,kind="quest",names={enUS="Honored Amongst the Guard"},flags=2,spawns={[[{0,-16.33,-321.62,131.25},{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7170,kind="quest",names={enUS="Earned Reverence"},flags=2,spawns={[[{0,-16.33,-321.62,131.25},{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7171,kind="quest",names={enUS="Legendary Heroes"},flags=2,spawns={[[{0,-16.33,-321.62,131.25},{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7172,kind="quest",names={enUS="The Eye of Command"},flags=2,spawns={[[{0,-16.33,-321.62,131.25},{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7181,kind="quest",names={enUS="The Legend of Korrak"},flags=1,spawns={[[{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7201,kind="quest",names={enUS="The Last Element"},flags=0,spawns={[[{0,-6681.58,-2151.27,244.19},{0,-6681.58,-2151.27,244.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7202,kind="quest",names={enUS="Korrak the Bloodrager"},flags=1,spawns={[[{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7221,kind="quest",names={enUS="Speak with Prospector Stonehewer"},flags=1,spawns={[[{0,14.91,-354.98,131.13},{30,704.35,-22.91,50.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7222,kind="quest",names={enUS="Speak with Voggah Deathgrip"},flags=1,spawns={[[{0,371.2,-1004.14,109.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7223,kind="quest",names={enUS="Armor Scraps"},flags=0,spawns={[[{30,647.61,-61.15,41.74},{30,647.61,-61.15,41.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7224,kind="quest",names={enUS="Enemy Booty"},flags=0,spawns={[[{30,-1251.5,-316.33,62.66},{30,-1251.5,-316.33,62.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7241,kind="quest",names={enUS="In Defense of Frostwolf"},flags=0,spawns={[[{1,1607.92,-4376.44,9.66},{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7261,kind="quest",names={enUS="The Sovereign Imperative"},flags=0,spawns={[[{0,-4903.01,-968.24,501.53},{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7281,kind="quest",names={enUS="Brotherly Love"},flags=0,spawns={[[{30,-764.65,-355.08,90.88},{30,-764.65,-355.08,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7282,kind="quest",names={enUS="Brotherly Love"},flags=0,spawns={[[{30,196.84,-362.73,49.27},{30,196.84,-362.73,49.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7301,kind="quest",names={enUS="Fallen Sky Lords"},flags=0,spawns={[[{30,672.59,-296.52,30.39},{30,672.59,-296.52,30.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7302,kind="quest",names={enUS="Fallen Sky Lords"},flags=0,spawns={[[{30,-1410.34,-312.17,89.24},{30,-1410.34,-312.17,89.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7321,kind="quest",names={enUS="Soothing Turtle Bisque"},flags=0,spawns={[[{0,-6.25,-926.64,57.17},{0,-6.25,-926.64,57.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7341,kind="quest",names={enUS="A Fair Trade"},flags=0,spawns={[[{1,2048.03,-4727.28,25.65},{1,2048.03,-4727.28,25.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7342,kind="quest",names={enUS="Arrows Are For Sissies"},flags=0,spawns={[[{0,-4842.4,-868.65,502.0},{0,-4842.4,-868.65,502.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7381,kind="quest",names={enUS="The Return of Korrak"},flags=1,spawns={[[{0,400.81,-960.11,110.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7382,kind="quest",names={enUS="Korrak the Everliving"},flags=1,spawns={[[{0,-16.33,-321.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7383,kind="quest",names={enUS="Crown of the Earth"},flags=0,spawns={[[{1,9736.91,956.06,1294.19},{1,9736.91,956.06,1294.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7385,kind="quest",names={enUS="A Gallon of Blood"},flags=0,spawns={[[{30,-1319.56,-342.68,60.34},{30,-1319.56,-342.68,60.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7386,kind="quest",names={enUS="Crystal Cluster"},flags=0,spawns={[[{30,729.2,-78.81,51.63},{30,729.2,-78.81,51.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7401,kind="quest",names={enUS="Wanted: DWARVES!"},flags=0,spawns={[[{30,-1181.1,-370.75,53.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7429,kind="quest",names={enUS="Free Knot!"},flags=0,spawns={[[{429,581.08,523.29,-25.32},{429,581.08,523.29,-25.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7441,kind="quest",names={enUS="Pusillin and the Elder Azj'Tordin"},flags=0,spawns={[[{1,-4097.25,96.46,76.36},{1,-4097.25,96.46,76.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7461,kind="quest",names={enUS="The Madness Within"},flags=0,spawns={[[{429,11.75,396.11,25.14},{429,11.75,396.11,25.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7462,kind="quest",names={enUS="The Treasure of the Shen'dralar"},flags=0,spawns={[[{429,11.75,396.11,25.14},{429,129.48,544.97,-48.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7463,kind="quest",names={enUS="Arcane Refreshment"},flags=0,spawns={[[{429,164.34,522.5,-48.38},{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7481,kind="quest",names={enUS="Elven Legends"},flags=0,spawns={[[{1,-4405.43,273.86,25.18},{1,-4405.43,273.86,25.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7482,kind="quest",names={enUS="Elven Legends"},flags=0,spawns={[[{1,-4401.73,3275.46,12.2},{1,-4401.73,3275.46,12.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7483,kind="quest",names={enUS="Libram of Rapidity"},flags=2,spawns={[[{429,164.34,522.5,-48.38},{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7484,kind="quest",names={enUS="Libram of Focus"},flags=2,spawns={[[{429,164.34,522.5,-48.38},{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7485,kind="quest",names={enUS="Libram of Protection"},flags=2,spawns={[[{429,164.34,522.5,-48.38},{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7486,kind="quest",names={enUS="A Hero's Reward"},flags=0,spawns={[[{1,2849.59,-7297.15,20.4},{1,2810.26,-7295.31,-12.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7488,kind="quest",names={enUS="Lethtendris's Web"},flags=0,spawns={[[{1,-4505.91,3330.33,14.13},{1,-4505.91,3330.33,14.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7489,kind="quest",names={enUS="Lethtendris's Web"},flags=0,spawns={[[{1,-4397.66,146.92,25.6},{1,-4397.66,146.92,25.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7490,kind="quest",names={enUS="Victory for the Horde"},flags=1,spawns={[[{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7491,kind="quest",names={enUS="For All To See"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,1568.0,-4405.87,8.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7492,kind="quest",names={enUS="Camp Mojache"},flags=0,spawns={[[{1,1655.49,-4356.39,25.52},{1,-4397.66,146.92,25.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7493,kind="quest",names={enUS="The Journey Has Just Begun"},flags=0,spawns={[[{1,1568.0,-4405.87,8.13},{1,1568.0,-4405.87,8.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7494,kind="quest",names={enUS="Feathermoon Stronghold"},flags=0,spawns={[[{0,-8854.0,743.15,100.75},{0,-4998.68,-1155.7,501.65},{1,9659.84,2432.42,1335.68},{1,-4505.91,3330.33,14.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7495,kind="quest",names={enUS="Victory for the Alliance"},flags=1,spawns={[[{0,-8439.98,329.39,122.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7496,kind="quest",names={enUS="Celebrating Good Times"},flags=0,spawns={[[{0,-8439.98,329.39,122.58},{0,-8986.33,555.95,93.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7497,kind="quest",names={enUS="The Journey Has Just Begun"},flags=0,spawns={[[{0,-8986.33,555.95,93.94},{0,-8986.33,555.95,93.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7498,kind="quest",names={enUS="Garona: A Study on Stealth and Treachery"},flags=1,spawns={[[{429,135.15,441.45,-48.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7499,kind="quest",names={enUS="Codex of Defense"},flags=1,spawns={[[{429,135.15,441.45,-48.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7500,kind="quest",names={enUS="The Arcanist's Cookbook"},flags=1,spawns={[[{429,135.15,441.45,-48.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7501,kind="quest",names={enUS="The Light and How To Swing It"},flags=1,spawns={[[{429,193.17,473.24,-48.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7502,kind="quest",names={enUS="Harnessing Shadows"},flags=1,spawns={[[{429,193.17,473.24,-48.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7503,kind="quest",names={enUS="The Greatest Race of Hunters"},flags=1,spawns={[[{429,193.17,473.24,-48.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7504,kind="quest",names={enUS="Holy Bologna: What the Light Won't Tell You"},flags=1,spawns={[[{429,193.61,514.85,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7505,kind="quest",names={enUS="Frost Shock and You"},flags=1,spawns={[[{429,193.61,514.85,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7506,kind="quest",names={enUS="The Emerald Dream..."},flags=1,spawns={[[{429,193.61,514.85,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7507,kind="quest",names={enUS="Foror's Compendium"},flags=1,spawns={[[{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7508,kind="quest",names={enUS="The Forging of Quel'Serrar"},flags=1,spawns={[[{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7509,kind="quest",names={enUS="The Forging of Quel'Serrar"},flags=0,spawns={[[{429,164.34,522.5,-48.38},{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7541,kind="quest",names={enUS="Service to the Horde"},flags=0,spawns={[[{1,1914.65,-4226.58,42.18},{1,1914.65,-4226.58,42.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7562,kind="quest",names={enUS="Mor'zul Bloodbringer"},flags=0,spawns={[[{0,-8975.0,1035.97,101.49},{1,1836.86,-4347.13,-14.76},{0,-4601.3,-1130.24,501.97},{0,-10466.0,-3337.19,25.55},{0,-7648.9,-638.27,200.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7563,kind="quest",names={enUS="Rage of Blood"},flags=0,spawns={[[{0,-7648.9,-638.27,200.98},{0,-7648.9,-638.27,200.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7564,kind="quest",names={enUS="Wildeyes"},flags=0,spawns={[[{0,-7648.9,-638.27,200.98},{0,-7648.77,-630.92,200.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7581,kind="quest",names={enUS="The Prison's Bindings"},flags=0,spawns={[[{0,-11686.4,-2384.94,-0.2},{0,-11686.4,-2384.94,-0.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7582,kind="quest",names={enUS="The Prison's Casing"},flags=0,spawns={[[{0,-11686.4,-2384.94,-0.2},{0,-11686.4,-2384.94,-0.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7583,kind="quest",names={enUS="Suppression"},flags=0,spawns={[[{0,-11686.4,-2384.94,-0.2},{0,-11686.4,-2384.94,-0.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7601,kind="quest",names={enUS="What Niby Commands"},flags=0,spawns={[[{1,5405.92,-747.87,348.28},{1,5408.42,-747.09,348.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7602,kind="quest",names={enUS="Flawless Fel Essence"},flags=0,spawns={[[{1,5408.42,-747.09,348.03},{1,5408.42,-747.09,348.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7603,kind="quest",names={enUS="Kroshius' Infernal Core"},flags=2,spawns={[[{1,5408.42,-747.09,348.03},{1,5405.92,-747.87,348.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7604,kind="quest",names={enUS="A Binding Contract"},flags=1,spawns={[[{230,912.52,-185.86,-43.62}]]}}
]==]
if type(ns) == "table" and ns.AddLocationsPage then
    ns.AddLocationsPage(_raw)
else
    -- Standalone data readers use the original array format.
    local first = #BayzUIMapFinderData + 1
    assert(loadstring(_raw, "Locations"))()
    for i = first, #BayzUIMapFinderData do
        local list = BayzUIMapFinderData[i].spawns
        if type(list[1]) == "string" then
            local raw = list[1]
            list[1] = nil
            for m, x, y, z in raw:gmatch("{([^,]+),([^,]+),([^,]+),([^}]+)}") do
                list[#list + 1] = { tonumber(m), tonumber(x), tonumber(y), tonumber(z) }
            end
        end
    end
end
