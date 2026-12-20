BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1186,kind="quest",names={enUS="The Eighteenth Pilot"},flags=0,spawns={[[{1,-6192.6,-3961.18,-58.67},{1,-6198.75,-3967.77,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1187,kind="quest",names={enUS="Razzeric's Tweaking"},flags=0,spawns={[[{1,-6198.75,-3967.77,-58.67},{1,-6198.75,-3967.77,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1188,kind="quest",names={enUS="Safety First"},flags=0,spawns={[[{1,-6198.75,-3967.77,-58.67},{1,-7128.14,-3735.07,8.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1189,kind="quest",names={enUS="Safety First"},flags=0,spawns={[[{1,-7128.14,-3735.07,8.44},{1,-6198.75,-3967.77,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1190,kind="quest",names={enUS="Keeping Pace"},flags=0,spawns={[[{1,-6192.6,-3961.18,-58.67},{1,-6236.64,-3830.48,-58.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1191,kind="quest",names={enUS="Zamek's Distraction"},flags=2,spawns={[[{1,-6226.13,-3944.94,-58.63},{1,-6226.13,-3944.94,-58.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1192,kind="quest",names={enUS="Indurium Ore"},flags=0,spawns={[[{1,-6192.6,-3961.18,-58.67},{1,-6192.6,-3961.18,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1193,kind="quest",names={enUS="A Broken Trap"},flags=0,spawns={[[{429,558.81,550.07,-25.4},{429,558.81,550.07,-25.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1194,kind="quest",names={enUS="Rizzle's Schematics"},flags=0,spawns={[[{1,-6192.6,-3961.18,-58.67},{1,-6236.64,-3830.48,-58.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1195,kind="quest",names={enUS="The Sacred Flame"},flags=0,spawns={[[{1,-1207.75,-57.04,158.6},{1,-1207.75,-57.04,158.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1196,kind="quest",names={enUS="The Sacred Flame"},flags=0,spawns={[[{1,-1207.75,-57.04,158.6},{1,-5483.62,-2463.44,89.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1197,kind="quest",names={enUS="The Sacred Flame"},flags=0,spawns={[[{1,-5483.62,-2463.44,89.37},{1,-5483.62,-2463.44,89.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1198,kind="quest",names={enUS="In Search of Thaelrid"},flags=0,spawns={[[{1,10061.7,2352.46,1331.97},{48,-531.6,318.99,-49.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1199,kind="quest",names={enUS="Twilight Falls"},flags=0,spawns={[[{1,10069.0,2353.78,1331.97},{1,10069.0,2353.78,1331.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1200,kind="quest",names={enUS="Blackfathom Villainy"},flags=0,spawns={[[{48,-531.6,318.99,-49.96},{1,10066.2,2343.96,1331.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1201,kind="quest",names={enUS="Theramore Spies"},flags=0,spawns={[[{1,-3106.37,-2823.56,34.54},{1,-3106.37,-2823.56,34.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1202,kind="quest",names={enUS="The Theramore Docks"},flags=0,spawns={[[{1,-3106.37,-2823.56,34.54},{1,-3106.37,-2823.56,34.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1203,kind="quest",names={enUS="Jarl Needs a Blade"},flags=0,spawns={[[{1,-2952.76,-3885.41,34.31},{1,-2952.76,-3885.41,34.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1204,kind="quest",names={enUS="Mudrock Soup and Bugs"},flags=0,spawns={[[{1,-3624.75,-4457.63,13.71},{1,-3624.75,-4457.63,13.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1205,kind="quest",names={enUS="Deadmire"},flags=0,spawns={[[{1,-1413.06,-125.63,159.02},{1,-1413.06,-125.63,159.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1206,kind="quest",names={enUS="Jarl Needs Eyes"},flags=0,spawns={[[{1,-2952.76,-3885.41,34.31},{1,-2952.76,-3885.41,34.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1218,kind="quest",names={enUS="Soothing Spices"},flags=0,spawns={[[{1,-2952.76,-3885.41,34.31},{1,-2952.76,-3885.41,34.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1219,kind="quest",names={enUS="The Orc Report"},flags=0,spawns={[[{1,-3896.0,-4496.0,13.19},{1,-3778.0,-4609.0,10.94},{1,-3720.0,-4552.0,25.92},{1,-2940.56,-3885.85,34.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1220,kind="quest",names={enUS="Captain Vimes"},flags=0,spawns={[[{1,-3896.0,-4496.0,13.19},{1,-3778.0,-4609.0,10.94},{1,-3720.0,-4552.0,25.92},{1,-3735.06,-4556.2,27.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1221,kind="quest",names={enUS="Blueleaf Tubers"},flags=0,spawns={[[{1,-928.98,-3697.23,8.07},{1,-928.98,-3697.23,8.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1222,kind="quest",names={enUS="Stinky's Escape"},flags=0,spawns={[[{1,-2646.43,-3436.07,35.37},{1,-3624.75,-4457.63,13.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1238,kind="quest",names={enUS="The Lost Report"},flags=0,spawns={[[{1,-3106.37,-2823.56,34.54},{1,-2940.56,-3885.85,34.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1239,kind="quest",names={enUS="The Severed Head"},flags=0,spawns={[[{1,-3106.37,-2823.56,34.54},{1,-2940.56,-3885.85,34.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1240,kind="quest",names={enUS="The Troll Witchdoctor"},flags=2,spawns={[[{1,-3106.37,-2823.56,34.54},{0,-12347.4,161.43,3.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1241,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-8506.38,328.66,120.89},{0,-8981.78,397.36,75.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1242,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-8981.78,397.36,75.95},{0,-8854.12,575.65,101.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1243,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-8854.12,575.65,101.15},{0,-10512.7,-1187.08,28.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1244,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-10512.7,-1187.08,28.15},{0,-10512.7,-1187.08,28.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1245,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-10512.7,-1187.08,28.15},{0,-8854.12,575.65,101.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1246,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-8854.12,575.65,101.15},{0,-8681.22,432.53,99.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1247,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-8681.22,432.53,99.3},{0,-8854.12,575.65,101.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1248,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-8854.12,575.65,101.15},{0,-3822.89,-827.9,10.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1249,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-3822.89,-827.9,10.3},{0,-3822.89,-827.9,10.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1250,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-3808.82,-825.61,10.3},{0,-3822.89,-827.9,10.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1251,kind="quest",names={enUS="The Black Shield"},flags=0,spawns={[[{1,-3149.24,-2887.01,34.2},{1,-3734.91,-2530.63,73.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1252,kind="quest",names={enUS="Lieutenant Paval Reethe"},flags=0,spawns={[[{1,-3735.06,-4556.2,27.21},{1,-3721.85,-2541.17,69.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1253,kind="quest",names={enUS="The Black Shield"},flags=0,spawns={[[{1,-3735.06,-4556.2,27.21},{1,-3734.91,-2530.63,73.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1258,kind="quest",names={enUS="... and Bugs"},flags=0,spawns={[[{1,-3624.75,-4457.63,13.71},{1,-3624.75,-4457.63,13.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1259,kind="quest",names={enUS="Lieutenant Paval Reethe"},flags=0,spawns={[[{1,-3735.06,-4556.2,27.21},{1,-3717.31,-4547.4,25.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1260,kind="quest",names={enUS="Morgan Stern"},flags=0,spawns={[[{0,-9080.48,823.15,108.42},{1,-3624.75,-4457.63,13.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1261,kind="quest",names={enUS="Marg Speaks"},flags=0,spawns={[[{1,-3106.37,-2823.56,34.54},{0,-12342.9,165.09,2.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1262,kind="quest",names={enUS="Report to Zor"},flags=0,spawns={[[{1,-3106.37,-2823.56,34.54},{1,1914.65,-4226.58,42.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1264,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-3822.89,-827.9,10.3},{1,-3738.17,-4546.25,27.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1265,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{1,-3738.17,-4546.25,27.13},{1,-3757.47,-4462.28,65.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1266,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{1,-3757.47,-4462.28,65.12},{1,-2896.23,-3349.92,31.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1267,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{1,-3757.47,-4462.28,65.12},{1,-3749.69,-4454.15,64.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1268,kind="quest",names={enUS="Suspicious Hoofprints"},flags=0,spawns={[[{1,-3149.24,-2887.01,34.2},{1,-3700.58,-2534.09,68.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1269,kind="quest",names={enUS="Lieutenant Paval Reethe"},flags=0,spawns={[[{1,-3149.24,-2887.01,34.2},{1,-3721.85,-2541.17,69.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1270,kind="quest",names={enUS="Stinky's Escape"},flags=0,spawns={[[{1,-2646.43,-3436.07,35.37},{1,-928.98,-3697.23,8.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1271,kind="quest",names={enUS="Feast at the Blue Recluse"},flags=2,spawns={[[{0,-9080.48,823.15,108.42},{0,-9080.48,823.15,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1273,kind="quest",names={enUS="Questioning Reethe"},flags=0,spawns={[[{1,-3317.64,-3125.36,33.03},{1,-3149.24,-2887.01,34.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1274,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-8511.0,860.46,109.84},{0,-8506.38,328.66,120.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1275,kind="quest",names={enUS="Researching the Corruption"},flags=0,spawns={[[{1,6453.96,431.3,13.73},{1,6453.96,431.3,13.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1276,kind="quest",names={enUS="The Black Shield"},flags=0,spawns={[[{1,-3149.24,-2887.01,34.2},{1,-1412.01,-47.09,156.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1282,kind="quest",names={enUS="They Call Him Smiling Jim"},flags=0,spawns={[[{1,-3645.7,-4448.1,15.35},{1,-3735.06,-4556.2,27.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1284,kind="quest",names={enUS="Suspicious Hoofprints"},flags=0,spawns={[[{1,-3735.06,-4556.2,27.21},{1,-3700.58,-2534.09,68.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1285,kind="quest",names={enUS="Daelin's Men"},flags=0,spawns={[[{1,-3717.31,-4547.4,25.92},{1,-3735.06,-4556.2,27.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1286,kind="quest",names={enUS="The Deserters"},flags=0,spawns={[[{1,-3735.06,-4556.2,27.21},{1,-3934.05,-2869.68,51.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1287,kind="quest",names={enUS="The Deserters"},flags=0,spawns={[[{1,-3934.05,-2869.68,51.25},{1,-3735.06,-4556.2,27.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1301,kind="quest",names={enUS="James Hyal"},flags=0,spawns={[[{0,-9102.33,834.77,105.2},{0,-3849.96,-736.44,8.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1302,kind="quest",names={enUS="James Hyal"},flags=0,spawns={[[{0,-3849.96,-736.44,8.66},{1,-3721.74,-4538.6,25.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1319,kind="quest",names={enUS="The Black Shield"},flags=0,spawns={[[{1,-3735.06,-4556.2,27.21},{1,-3798.24,-4374.62,16.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1320,kind="quest",names={enUS="The Black Shield"},flags=0,spawns={[[{1,-3798.24,-4374.62,16.87},{1,-3735.06,-4556.2,27.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1321,kind="quest",names={enUS="The Black Shield"},flags=0,spawns={[[{1,-3149.24,-2887.01,34.2},{1,-3111.08,-2892.66,35.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1322,kind="quest",names={enUS="The Black Shield"},flags=0,spawns={[[{1,-3111.08,-2892.66,35.12},{1,-3111.08,-2892.66,35.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1323,kind="quest",names={enUS="The Black Shield"},flags=0,spawns={[[{1,-3111.08,-2892.66,35.12},{1,-3149.24,-2887.01,34.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1324,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{1,-2896.23,-3349.92,31.42},{1,-3757.47,-4462.28,65.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1338,kind="quest",names={enUS="Stormpike's Order"},flags=0,spawns={[[{0,-4825.92,-2676.82,341.21},{0,-8427.13,600.09,94.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1339,kind="quest",names={enUS="Mountaineer Stormpike's Task"},flags=0,spawns={[[{0,-5367.58,-2936.21,327.64},{0,-4825.92,-2676.82,341.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1358,kind="quest",names={enUS="Sample for Helbrim"},flags=0,spawns={[[{0,1442.86,392.13,-84.9},{1,-424.54,-2589.88,95.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1359,kind="quest",names={enUS="Zinge's Delivery"},flags=0,spawns={[[{0,522.45,1652.3,125.84},{0,1442.86,392.13,-84.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1360,kind="quest",names={enUS="Reclaimed Treasures"},flags=0,spawns={[[{0,-4618.8,-1300.12,503.46},{0,-4618.8,-1300.12,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1361,kind="quest",names={enUS="Regthar Deathgate"},flags=0,spawns={[[{0,-40.68,-957.0,56.28},{1,-307.14,-1971.95,96.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1362,kind="quest",names={enUS="The Kolkar of Desolace"},flags=0,spawns={[[{1,-307.14,-1971.95,96.48},{1,-1333.66,1706.99,89.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1363,kind="quest",names={enUS="Mazen's Behest"},flags=0,spawns={[[{0,-8855.71,822.81,98.4},{0,-8850.79,829.8,104.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1364,kind="quest",names={enUS="Mazen's Behest"},flags=0,spawns={[[{0,-8850.79,829.8,104.78},{0,-10994.7,-3507.89,103.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1365,kind="quest",names={enUS="Khan Dez'hepah"},flags=0,spawns={[[{1,-1333.66,1706.99,89.99},{1,-1333.66,1706.99,89.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1366,kind="quest",names={enUS="Centaur Bounty"},flags=0,spawns={[[{1,-1333.66,1706.99,89.99},{1,-1333.66,1706.99,89.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1367,kind="quest",names={enUS="Magram Alliance"},flags=0,spawns={[[{1,-1337.06,1702.54,89.99},{1,-1591.24,862.92,113.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1368,kind="quest",names={enUS="Gelkis Alliance"},flags=0,spawns={[[{1,-1337.06,1702.54,89.99},{1,-1923.64,2604.98,64.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1369,kind="quest",names={enUS="Broken Tears"},flags=0,spawns={[[{1,-1591.24,862.92,113.73},{1,-1591.24,862.92,113.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1370,kind="quest",names={enUS="Stealing Supplies"},flags=0,spawns={[[{1,-1923.64,2604.98,64.89},{1,-1923.64,2604.98,64.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1371,kind="quest",names={enUS="Gizmo for Warug"},flags=0,spawns={[[{1,-1591.24,862.92,113.73},{1,-1591.24,862.92,113.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1372,kind="quest",names={enUS="Nothing But The Truth"},flags=0,spawns={[[{0,-10358.0,-1537.57,92.31},{0,-10351.1,-1527.88,92.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1373,kind="quest",names={enUS="Ongeku"},flags=0,spawns={[[{1,-1923.64,2604.98,64.89},{1,-1923.64,2604.98,64.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1374,kind="quest",names={enUS="Khan Jehn"},flags=0,spawns={[[{1,-1923.64,2604.98,64.89},{1,-1923.64,2604.98,64.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1375,kind="quest",names={enUS="Khan Shaka"},flags=0,spawns={[[{1,-1591.24,862.92,113.73},{1,-1591.24,862.92,113.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1380,kind="quest",names={enUS="Khan Hratha"},flags=0,spawns={[[{1,-1923.64,2604.98,64.89},{1,-1923.64,2604.98,64.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1381,kind="quest",names={enUS="Khan Hratha"},flags=0,spawns={[[{1,-1591.24,862.92,113.73},{1,-1591.24,862.92,113.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1382,kind="quest",names={enUS="Strange Alliance"},flags=0,spawns={[[{1,124.29,1236.19,163.15},{1,-1923.64,2604.98,64.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1383,kind="quest",names={enUS="Nothing But The Truth"},flags=2,spawns={[[{0,-10351.1,-1527.88,92.72},{0,-10351.1,-1527.88,92.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1384,kind="quest",names={enUS="Raid on the Kolkar"},flags=0,spawns={[[{1,-1923.64,2604.98,64.89},{1,-1923.64,2604.98,64.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1385,kind="quest",names={enUS="Brutal Politics"},flags=0,spawns={[[{1,124.29,1236.19,163.15},{1,-1591.24,862.92,113.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1386,kind="quest",names={enUS="Assault on the Kolkar"},flags=0,spawns={[[{1,-1591.24,862.92,113.73},{1,-1591.24,862.92,113.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1387,kind="quest",names={enUS="Centaur Bounty"},flags=0,spawns={[[{1,126.21,1232.69,163.26},{1,126.21,1232.69,163.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1388,kind="quest",names={enUS="Nothing But The Truth"},flags=0,spawns={[[{0,-10351.1,-1527.88,92.72},{0,-10358.0,-1537.57,92.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1389,kind="quest",names={enUS="Draenethyst Crystals"},flags=0,spawns={[[{0,-10101.0,-2818.9,22.11},{0,-10101.0,-2818.9,22.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1391,kind="quest",names={enUS="Nothing But The Truth"},flags=0,spawns={[[{0,-10358.0,-1537.57,92.31},{0,-10422.5,-3238.74,20.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1392,kind="quest",names={enUS="Noboru the Cudgel"},flags=1,spawns={[[{0,-10101.0,-2818.9,22.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1393,kind="quest",names={enUS="Galen's Escape"},flags=0,spawns={[[{0,-9898.53,-3724.63,22.42},{0,-10228.8,-3319.46,22.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1394,kind="quest",names={enUS="Final Passage"},flags=0,spawns={[[{0,1459.2,318.67,-50.77},{1,-5183.59,-2806.95,-6.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1395,kind="quest",names={enUS="Supplies for Nethergarde"},flags=0,spawns={[[{0,-10547.5,-1212.67,27.0},{0,-11044.3,-3470.16,65.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1396,kind="quest",names={enUS="Encroaching Wildlife"},flags=0,spawns={[[{0,-10535.7,-2836.28,21.94},{0,-10535.7,-2836.28,21.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1398,kind="quest",names={enUS="Driftwood"},flags=0,spawns={[[{0,-10535.7,-2836.28,21.94},{0,-10535.7,-2836.28,21.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1418,kind="quest",names={enUS="Neeka Bloodscar"},flags=0,spawns={[[{0,-10465.0,-3317.89,40.04},{0,-6672.25,-2240.52,278.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1419,kind="quest",names={enUS="Coyote Thieves"},flags=0,spawns={[[{0,-6672.25,-2240.52,278.58},{0,-6672.25,-2240.52,278.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1420,kind="quest",names={enUS="Report to Helgrum"},flags=0,spawns={[[{0,-6672.25,-2240.52,278.58},{0,-10465.0,-3317.89,40.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1421,kind="quest",names={enUS="The Lost Caravan"},flags=0,spawns={[[{0,-10535.7,-2836.28,21.94},{0,-10535.7,-2836.28,21.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1422,kind="quest",names={enUS="Threat From the Sea"},flags=0,spawns={[[{0,-10859.0,-4088.09,22.31},{0,-10850.5,-4144.1,21.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1423,kind="quest",names={enUS="The Lost Supplies"},flags=1,spawns={[[{0,-11044.3,-3470.16,65.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1424,kind="quest",names={enUS="Pool of Tears"},flags=0,spawns={[[{0,-10458.5,-3322.33,40.04},{0,-10458.5,-3322.33,40.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1425,kind="quest",names={enUS="Deliver the Shipment"},flags=0,spawns={[[{0,-10535.7,-2836.28,21.94},{0,-11044.3,-3470.16,65.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1426,kind="quest",names={enUS="Threat From the Sea"},flags=0,spawns={[[{0,-10850.5,-4144.1,21.75},{0,-10850.5,-4144.1,21.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1427,kind="quest",names={enUS="Threat From the Sea"},flags=0,spawns={[[{0,-10850.5,-4144.1,21.75},{0,-10859.0,-4088.09,22.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1428,kind="quest",names={enUS="Continued Threat"},flags=0,spawns={[[{0,-10850.5,-4144.1,21.75},{0,-10850.5,-4144.1,21.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1429,kind="quest",names={enUS="The Atal'ai Exile"},flags=0,spawns={[[{0,-10458.5,-3322.33,40.04},{0,-463.68,-2874.4,96.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1430,kind="quest",names={enUS="Fresh Meat"},flags=0,spawns={[[{0,-10495.7,-3248.14,21.11},{0,-10495.7,-3248.14,21.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1431,kind="quest",names={enUS="Alliance Relations"},flags=0,spawns={[[{1,1806.88,-4321.14,-11.11},{1,1781.55,-3997.07,53.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1432,kind="quest",names={enUS="Alliance Relations"},flags=0,spawns={[[{1,1781.55,-3997.07,53.16},{1,-1178.41,1869.98,94.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1433,kind="quest",names={enUS="Alliance Relations"},flags=0,spawns={[[{1,-1178.41,1869.98,94.87},{1,-1150.1,1884.43,88.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1434,kind="quest",names={enUS="Befouled by Satyr"},flags=0,spawns={[[{1,-1178.41,1869.98,94.87},{1,-1178.41,1869.98,94.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1435,kind="quest",names={enUS="The Burning of Spirits"},flags=0,spawns={[[{1,-1150.1,1884.43,88.84},{1,-1150.1,1884.43,88.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1436,kind="quest",names={enUS="Alliance Relations"},flags=0,spawns={[[{1,-1178.41,1869.98,94.87},{1,1781.55,-3997.07,53.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1437,kind="quest",names={enUS="Vahlarriel's Search"},flags=0,spawns={[[{1,97.81,1246.16,164.16},{1,-82.79,1692.18,88.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1438,kind="quest",names={enUS="Vahlarriel's Search"},flags=0,spawns={[[{1,97.81,1246.16,164.16},{1,-331.14,1766.99,139.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1439,kind="quest",names={enUS="Search for Tyranis"},flags=0,spawns={[[{1,-331.14,1766.99,139.6},{1,-331.14,1766.99,139.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1440,kind="quest",names={enUS="Return to Vahlarriel"},flags=0,spawns={[[{1,-331.14,1766.99,139.6},{1,97.81,1246.16,164.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1442,kind="quest",names={enUS="Seeking the Kor Gem"},flags=0,spawns={[[{1,6580.97,492.29,8.32},{1,6580.97,492.29,8.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1444,kind="quest",names={enUS="Return to Fel'Zerul"},flags=0,spawns={[[{0,-463.68,-2874.4,96.85},{0,-10458.5,-3322.33,40.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1445,kind="quest",names={enUS="The Temple of Atal'Hakkar"},flags=2,spawns={[[{0,-10458.5,-3322.33,40.04},{0,-10458.5,-3322.33,40.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1446,kind="quest",names={enUS="Jammal'an the Prophet"},flags=0,spawns={[[{0,-463.68,-2874.4,96.85},{0,-463.68,-2874.4,96.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1447,kind="quest",names={enUS="The Missing Diplomat"},flags=0,spawns={[[{0,-8681.22,432.53,99.3},{0,-8681.22,432.53,99.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1448,kind="quest",names={enUS="In Search of The Temple"},flags=0,spawns={[[{0,-8463.8,516.19,100.64},{0,-8463.8,516.19,100.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1449,kind="quest",names={enUS="To The Hinterlands"},flags=0,spawns={[[{0,-8463.8,516.19,100.64},{0,266.6,-2029.53,171.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1450,kind="quest",names={enUS="Gryphon Master Talonaxe"},flags=0,spawns={[[{0,266.6,-2029.53,171.87},{0,325.18,-1950.5,197.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1451,kind="quest",names={enUS="Rhapsody Shindigger"},flags=0,spawns={[[{0,325.18,-1950.5,197.71},{0,219.6,-2612.21,160.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1452,kind="quest",names={enUS="Rhapsody's Kalimdor Kocktail"},flags=2,spawns={[[{0,219.6,-2612.21,160.45},{0,219.6,-2612.21,160.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1453,kind="quest",names={enUS="Reclaimers' Business in Desolace"},flags=0,spawns={[[{0,-4681.39,-1266.61,503.46},{1,163.49,1257.05,166.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1454,kind="quest",names={enUS="The Karnitol Shipwreck"},flags=0,spawns={[[{1,163.49,1257.05,166.78},{1,-460.79,2609.83,2.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1455,kind="quest",names={enUS="The Karnitol Shipwreck"},flags=0,spawns={[[{1,163.49,1257.05,166.78},{1,-460.79,2609.83,2.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1456,kind="quest",names={enUS="The Karnitol Shipwreck"},flags=0,spawns={[[{1,163.49,1257.05,166.78},{1,163.49,1257.05,166.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1457,kind="quest",names={enUS="The Karnitol Shipwreck"},flags=0,spawns={[[{1,163.49,1257.05,166.78},{0,-4681.39,-1266.61,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1458,kind="quest",names={enUS="Reagents for Reclaimers Inc."},flags=0,spawns={[[{1,163.49,1257.05,166.78},{1,163.49,1257.05,166.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1459,kind="quest",names={enUS="Reagents for Reclaimers Inc."},flags=0,spawns={[[{1,163.49,1257.05,166.78},{1,163.49,1257.05,166.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1462,kind="quest",names={enUS="Earth Sapta"},flags=0,spawns={[[{1,-2882.26,-250.2,53.99},{1,-2882.26,-250.2,53.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1463,kind="quest",names={enUS="Earth Sapta"},flags=0,spawns={[[{1,-630.02,-4204.55,38.22},{1,-630.02,-4204.55,38.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1464,kind="quest",names={enUS="Fire Sapta"},flags=0,spawns={[[{1,-269.97,-4000.87,168.22},{1,-269.97,-4000.87,168.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1465,kind="quest",names={enUS="Vahlarriel's Search"},flags=0,spawns={[[{1,97.81,1246.16,164.16},{1,-82.79,1692.18,88.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1466,kind="quest",names={enUS="Reagents for Reclaimers Inc."},flags=0,spawns={[[{1,163.49,1257.05,166.78},{1,163.49,1257.05,166.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1467,kind="quest",names={enUS="Reagents for Reclaimers Inc."},flags=0,spawns={[[{1,163.49,1257.05,166.78},{0,-4681.39,-1266.61,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1468,kind="quest",names={enUS="Children's Week"},flags=0,spawns={[[{0,-8621.17,744.42,96.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1469,kind="quest",names={enUS="Rhapsody's Tale"},flags=0,spawns={[[{0,219.6,-2612.21,160.45},{0,-8463.8,516.19,100.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1470,kind="quest",names={enUS="Piercing the Veil"},flags=0,spawns={[[{0,1836.94,1633.43,97.02},{0,1836.94,1633.43,97.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1471,kind="quest",names={enUS="The Binding"},flags=0,spawns={[[{0,1711.59,57.17,-62.21},{0,1711.59,57.17,-62.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1472,kind="quest",names={enUS="Devourer of Souls"},flags=0,spawns={[[{0,1711.59,57.17,-62.21},{0,1782.99,59.53,-61.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1473,kind="quest",names={enUS="Creature of the Void"},flags=0,spawns={[[{0,1711.59,57.17,-62.21},{0,1711.59,57.17,-62.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1474,kind="quest",names={enUS="The Binding"},flags=0,spawns={[[{0,1711.59,57.17,-62.21},{0,1711.59,57.17,-62.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1475,kind="quest",names={enUS="Into The Temple of Atal'Hakkar"},flags=0,spawns={[[{0,-8463.8,516.19,100.64},{0,-8463.8,516.19,100.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1476,kind="quest",names={enUS="Hearts of the Pure"},flags=2,spawns={[[{0,1782.99,59.53,-61.41},{0,1711.59,57.17,-62.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1477,kind="quest",names={enUS="Vital Supplies"},flags=0,spawns={[[{0,-9010.78,876.58,148.7},{0,-10547.5,-1212.67,27.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1478,kind="quest",names={enUS="Halgar's Summons"},flags=0,spawns={[[{0,2250.62,248.96,41.2},{0,1711.59,57.17,-62.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1480,kind="quest",names={enUS="The Corrupter"},flags=1,spawns={[[{1,-1150.1,1884.43,88.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1481,kind="quest",names={enUS="The Corrupter"},flags=0,spawns={[[{1,-1150.1,1884.43,88.84},{1,-1150.1,1884.43,88.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1482,kind="quest",names={enUS="The Corrupter"},flags=2,spawns={[[{1,-1150.1,1884.43,88.84},{1,-1150.1,1884.43,88.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1483,kind="quest",names={enUS="Ziz Fizziks"},flags=0,spawns={[[{1,-902.04,-3759.4,11.61},{1,878.29,365.19,23.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1484,kind="quest",names={enUS="The Corrupter"},flags=0,spawns={[[{1,-1150.1,1884.43,88.84},{1,-1178.41,1869.98,94.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1485,kind="quest",names={enUS="Vile Familiars"},flags=0,spawns={[[{1,-624.02,-4214.41,38.22},{1,-624.02,-4214.41,38.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1486,kind="quest",names={enUS="Deviate Hides"},flags=0,spawns={[[{1,-796.8,-2037.08,96.8},{1,-796.8,-2037.08,96.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1487,kind="quest",names={enUS="Deviate Eradication"},flags=0,spawns={[[{1,-802.19,-2039.24,96.62},{1,-802.19,-2039.24,96.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1488,kind="quest",names={enUS="The Corrupter"},flags=0,spawns={[[{1,-1178.41,1869.98,94.87},{1,-1178.41,1869.98,94.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1489,kind="quest",names={enUS="Hamuul Runetotem"},flags=0,spawns={[[{1,-544.99,-2672.77,95.87},{1,-1048.74,-303.95,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1490,kind="quest",names={enUS="Nara Wildmane"},flags=0,spawns={[[{1,-1048.74,-303.95,159.11},{1,-1069.95,-272.89,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1491,kind="quest",names={enUS="Smart Drinks"},flags=0,spawns={[[{1,-928.98,-3697.23,8.07},{1,-928.98,-3697.23,8.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1492,kind="quest",names={enUS="Wharfmaster Dizzywig"},flags=0,spawns={[[{1,-424.54,-2589.88,95.91},{1,-985.6,-3796.71,5.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1498,kind="quest",names={enUS="Path of Defense"},flags=0,spawns={[[{1,185.75,-3597.21,27.34},{1,185.75,-3597.21,27.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1499,kind="quest",names={enUS="Vile Familiars"},flags=0,spawns={[[{1,-624.02,-4214.41,38.22},{1,-629.05,-4228.06,38.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1501,kind="quest",names={enUS="Creature of the Void"},flags=0,spawns={[[{1,1850.31,-4357.3,-14.8},{1,1850.31,-4357.3,-14.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1502,kind="quest",names={enUS="Thun'grim Firegaze"},flags=0,spawns={[[{1,185.75,-3597.21,27.34},{1,-437.62,-3176.26,211.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1503,kind="quest",names={enUS="Forged Steel"},flags=0,spawns={[[{1,-437.62,-3176.26,211.38},{1,-437.62,-3176.26,211.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1504,kind="quest",names={enUS="The Binding"},flags=0,spawns={[[{1,1850.31,-4357.3,-14.8},{1,1850.31,-4357.3,-14.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1505,kind="quest",names={enUS="Veteran Uzzek"},flags=0,spawns={[[{1,-2347.98,-495.92,-8.96},{1,311.35,-4827.79,9.66},{1,1970.95,-4808.17,56.85},{1,185.75,-3597.21,27.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1506,kind="quest",names={enUS="Gan'rul's Summons"},flags=0,spawns={[[{1,352.95,-4837.45,10.89},{1,1850.31,-4357.3,-14.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1507,kind="quest",names={enUS="Devourer of Souls"},flags=0,spawns={[[{1,1850.31,-4357.3,-14.8},{1,1839.54,-4340.73,-15.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1508,kind="quest",names={enUS="Blind Cazul"},flags=0,spawns={[[{1,1839.54,-4340.73,-15.43},{1,1717.78,-4200.11,51.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1509,kind="quest",names={enUS="News of Dogran"},flags=0,spawns={[[{1,1717.78,-4200.11,51.74},{1,-435.95,-2639.21,96.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1510,kind="quest",names={enUS="News of Dogran"},flags=0,spawns={[[{1,-435.95,-2639.21,96.36},{1,-180.86,-331.13,9.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1511,kind="quest",names={enUS="Ken'zigla's Draught"},flags=0,spawns={[[{1,-180.86,-331.13,9.77},{1,-2392.16,-1898.79,95.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1512,kind="quest",names={enUS="Love's Gift"},flags=0,spawns={[[{1,-1622.75,-1765.32,91.75},{1,1850.31,-4357.3,-14.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1513,kind="quest",names={enUS="The Binding"},flags=0,spawns={[[{1,1850.31,-4357.3,-14.8},{1,1850.31,-4357.3,-14.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1514,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,6233.34,-1533.33,441.8},{1,6233.34,-1533.33,441.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1515,kind="quest",names={enUS="Dogran's Captivity"},flags=0,spawns={[[{1,-2392.16,-1898.79,95.96},{1,-1622.75,-1765.32,91.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1516,kind="quest",names={enUS="Call of Earth"},flags=0,spawns={[[{1,-630.02,-4204.55,38.22},{1,-630.02,-4204.55,38.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1517,kind="quest",names={enUS="Call of Earth"},flags=0,spawns={[[{1,-630.02,-4204.55,38.22},{1,-877.79,-4290.36,72.71},{1,-3031.36,-720.83,44.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1518,kind="quest",names={enUS="Call of Earth"},flags=0,spawns={[[{1,-877.79,-4290.36,72.71},{1,-3031.36,-720.83,44.89},{1,-630.02,-4204.55,38.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1519,kind="quest",names={enUS="Call of Earth"},flags=0,spawns={[[{1,-2882.26,-250.2,53.99},{1,-2882.26,-250.2,53.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1520,kind="quest",names={enUS="Call of Earth"},flags=0,spawns={[[{1,-2882.26,-250.2,53.99},{1,-877.79,-4290.36,72.71},{1,-3031.36,-720.83,44.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1521,kind="quest",names={enUS="Call of Earth"},flags=0,spawns={[[{1,-877.79,-4290.36,72.71},{1,-3031.36,-720.83,44.89},{1,-2882.26,-250.2,53.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1522,kind="quest",names={enUS="Call of Fire"},flags=0,spawns={[[{1,1920.95,-4212.99,42.18},{1,268.9,-3055.15,97.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1523,kind="quest",names={enUS="Call of Fire"},flags=0,spawns={[[{1,-980.84,287.17,138.08},{1,268.9,-3055.15,97.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1524,kind="quest",names={enUS="Call of Fire"},flags=0,spawns={[[{1,268.9,-3055.15,97.16},{1,-269.97,-4000.87,168.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1525,kind="quest",names={enUS="Call of Fire"},flags=0,spawns={[[{1,-269.97,-4000.87,168.22},{1,-269.97,-4000.87,168.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1526,kind="quest",names={enUS="Call of Fire"},flags=0,spawns={[[{1,-269.97,-4000.87,168.22},{1,-243.77,-4022.4,187.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1527,kind="quest",names={enUS="Call of Fire"},flags=0,spawns={[[{1,268.9,-3055.15,97.16},{1,-243.77,-4022.4,187.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1528,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,1920.95,-4212.99,42.18},{1,-1345.12,-4047.61,5.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1529,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-992.72,254.05,138.15},{1,-1345.12,-4047.61,5.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1530,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-1345.12,-4047.61,5.88},{1,-3617.51,-1776.77,135.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1531,kind="quest",names={enUS="Call of Air"},flags=0,spawns={[[{1,1920.95,-4212.99,42.18},{1,-5217.65,-2788.99,-7.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1532,kind="quest",names={enUS="Call of Air"},flags=0,spawns={[[{1,-992.72,254.05,138.15},{1,-5217.65,-2788.99,-7.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1534,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-3617.51,-1776.77,135.66},{1,-3617.51,-1776.77,135.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1535,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-3617.51,-1776.77,135.66},{1,-3617.51,-1776.77,135.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1536,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-3617.51,-1776.77,135.66},{1,-3617.51,-1776.77,135.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1559,kind="quest",names={enUS="Flash Bomb Recipe"},flags=0,spawns={[[{0,-6767.33,-3133.6,240.68},{0,-6767.33,-3133.6,240.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1560,kind="quest",names={enUS="Tooga's Quest"},flags=0,spawns={[[{1,-9285.7,-2412.92,9.0},{1,-7056.02,-4812.75,0.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1578,kind="quest",names={enUS="Supplying the Front"},flags=0,spawns={[[{0,-4793.38,-1098.17,498.89},{0,-5854.74,-2646.69,309.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1579,kind="quest",names={enUS="Gaffer Jacks"},flags=0,spawns={[[{1,6406.11,519.82,23.97},{1,6406.11,519.82,23.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1580,kind="quest",names={enUS="Electropellers"},flags=0,spawns={[[{1,6406.11,519.82,23.97},{1,6406.11,519.82,23.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1581,kind="quest",names={enUS="Elixirs for the Bladeleafs"},flags=0,spawns={[[{1,9872.26,959.28,1308.15},{1,9872.26,959.28,1308.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1582,kind="quest",names={enUS="Moonglow Vest"},flags=0,spawns={[[{1,10081.5,2256.75,1343.39},{1,10081.5,2256.75,1343.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1598,kind="quest",names={enUS="The Stolen Tome"},flags=0,spawns={[[{0,-8926.74,-195.59,80.77},{0,-8926.74,-195.59,80.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1599,kind="quest",names={enUS="Beginnings"},flags=0,spawns={[[{0,-6048.79,391.08,398.96},{0,-6048.79,391.08,398.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1618,kind="quest",names={enUS="Gearing Redridge"},flags=0,spawns={[[{0,-4793.38,-1098.17,498.89},{0,-9259.44,-2243.22,64.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1638,kind="quest",names={enUS="A Warrior's Training"},flags=0,spawns={[[{0,-9461.85,109.35,57.88},{0,-8688.56,325.76,109.52},{0,-8612.75,382.77,103.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1639,kind="quest",names={enUS="Bartleby the Drunk"},flags=0,spawns={[[{0,-8612.75,382.77,103.01},{0,-8604.47,389.1,102.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1640,kind="quest",names={enUS="Beat Bartleby"},flags=0,spawns={[[{0,-8604.47,389.1,102.92},{0,-8604.47,389.1,102.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1641,kind="quest",names={enUS="The Tome of Divinity"},flags=2,spawns={[[{0,-8545.84,845.8,106.6},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1642,kind="quest",names={enUS="The Tome of Divinity"},flags=1,spawns={[[{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1643,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-8545.84,845.8,106.6},{0,-8832.27,613.71,94.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1644,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-8832.27,613.71,94.28},{0,-8832.27,613.71,94.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1645,kind="quest",names={enUS="The Tome of Divinity"},flags=2,spawns={[[{0,-4633.52,-932.02,524.78},{0,-4633.52,-932.02,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1646,kind="quest",names={enUS="The Tome of Divinity"},flags=1,spawns={[[{0,-4633.52,-932.02,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1647,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-4633.52,-932.02,524.78},{0,-4895.61,-898.1,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1648,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-4895.61,-898.1,501.74},{0,-4895.61,-898.1,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1649,kind="quest",names={enUS="The Tome of Valor"},flags=1,spawns={[[{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1650,kind="quest",names={enUS="The Tome of Valor"},flags=0,spawns={[[{0,-8545.84,845.8,106.6},{0,-11482.3,1557.41,48.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1651,kind="quest",names={enUS="The Tome of Valor"},flags=0,spawns={[[{0,-11482.3,1557.41,48.71},{0,-11482.3,1557.41,48.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1652,kind="quest",names={enUS="The Tome of Valor"},flags=0,spawns={[[{0,-11482.3,1557.41,48.71},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1653,kind="quest",names={enUS="The Test of Righteousness"},flags=0,spawns={[[{0,-8545.84,845.8,106.6},{0,-5089.28,-782.95,495.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1654,kind="quest",names={enUS="The Test of Righteousness"},flags=0,spawns={[[{0,-5089.28,-782.95,495.28},{0,-5089.28,-782.95,495.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1655,kind="quest",names={enUS="Bailor's Ore Shipment"},flags=0,spawns={[[{0,-5313.59,-2985.5,322.2},{0,-5313.59,-2985.5,322.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1656,kind="quest",names={enUS="A Task Unfinished"},flags=0,spawns={[[{1,-3066.02,68.8,79.47},{1,-2365.37,-347.31,-8.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1657,kind="quest",names={enUS="Stinking Up Southshore"},flags=0,spawns={[[{0,1731.76,521.97,35.98},{0,1731.76,521.97,35.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1658,kind="quest",names={enUS="Crashing the Wickerman Festival (PvP)"},flags=0,spawns={[[{0,-826.32,-532.83,14.45},{0,-826.32,-532.83,14.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1661,kind="quest",names={enUS="The Tome of Nobility"},flags=0,spawns={[[{0,-8545.84,845.8,106.6},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1665,kind="quest",names={enUS="Bartleby's Mug"},flags=0,spawns={[[{0,-8604.47,389.1,102.92},{0,-8612.75,382.77,103.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1666,kind="quest",names={enUS="Marshal Haggard"},flags=0,spawns={[[{0,-8612.75,382.77,103.01},{0,-9545.33,-1401.1,54.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1667,kind="quest",names={enUS="Dead-tooth Jack"},flags=0,spawns={[[{0,-9545.33,-1401.1,54.15},{0,-9545.33,-1401.1,54.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1678,kind="quest",names={enUS="Vejrek"},flags=0,spawns={[[{0,-5045.53,-1273.09,510.41},{0,-5045.53,-1273.09,510.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1679,kind="quest",names={enUS="Muren Stormpike"},flags=0,spawns={[[{0,-5605.73,-530.38,399.74},{0,-5045.53,-1273.09,510.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1680,kind="quest",names={enUS="Tormus Deepforge"},flags=0,spawns={[[{0,-5045.53,-1273.09,510.41},{0,-4793.38,-1098.17,498.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1681,kind="quest",names={enUS="Ironband's Compound"},flags=0,spawns={[[{0,-4793.38,-1098.17,498.89},{0,-4793.38,-1098.17,498.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1682,kind="quest",names={enUS="Grey Iron Weapons"},flags=0,spawns={[[{0,-4793.38,-1098.17,498.89},{0,-4793.38,-1098.17,498.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1683,kind="quest",names={enUS="Vorlus Vilehoof"},flags=0,spawns={[[{1,9994.09,2331.89,1330.87},{1,9994.09,2331.89,1330.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1684,kind="quest",names={enUS="Elanaria"},flags=0,spawns={[[{1,9847.16,1033.06,1304.84},{1,9822.23,952.01,1308.86},{1,6431.5,384.18,23.41},{1,9994.09,2331.89,1330.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1685,kind="quest",names={enUS="Gakin's Summons"},flags=0,spawns={[[{0,-9473.43,-8.59,49.88},{0,-8983.0,1041.52,101.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1686,kind="quest",names={enUS="The Shade of Elura"},flags=0,spawns={[[{1,9994.09,2331.89,1330.87},{1,9994.09,2331.89,1330.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1688,kind="quest",names={enUS="Surena Caledon"},flags=0,spawns={[[{0,-8983.0,1041.52,101.49},{0,-8983.0,1041.52,101.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1689,kind="quest",names={enUS="The Binding"},flags=0,spawns={[[{0,-8983.0,1041.52,101.49},{0,-8983.0,1041.52,101.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1690,kind="quest",names={enUS="Wastewander Justice"},flags=0,spawns={[[{1,-7186.64,-3838.6,8.75},{1,-7186.64,-3838.6,8.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1691,kind="quest",names={enUS="More Wastewander Justice"},flags=0,spawns={[[{1,-7186.64,-3838.6,8.75},{1,-7186.64,-3838.6,8.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1692,kind="quest",names={enUS="Smith Mathiel"},flags=2,spawns={[[{1,9994.09,2331.89,1330.87},{1,9918.03,2308.6,1330.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1693,kind="quest",names={enUS="Weapons of Elunite"},flags=0,spawns={[[{1,9918.03,2308.6,1330.87},{1,9918.03,2308.6,1330.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1698,kind="quest",names={enUS="Yorus Barleybrew"},flags=0,spawns={[[{0,-8689.32,323.24,109.52},{1,9988.85,2314.61,1330.87},{0,-9222.58,-2147.87,63.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1699,kind="quest",names={enUS="The Rethban Gauntlet"},flags=2,spawns={[[{0,-9222.58,-2147.87,63.81},{0,-9222.58,-2147.87,63.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1700,kind="quest",names={enUS="Grimand Elmore"},flags=0,spawns={[[{0,-8427.13,600.09,94.75},{0,-8387.14,685.2,95.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1701,kind="quest",names={enUS="Fire Hardened Mail"},flags=2,spawns={[[{0,-8427.13,600.09,94.75},{0,-8427.13,600.09,94.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1702,kind="quest",names={enUS="The Shieldsmith"},flags=0,spawns={[[{0,-9222.58,-2147.87,63.81},{0,-8427.13,600.09,94.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1703,kind="quest",names={enUS="Mathiel"},flags=0,spawns={[[{0,-8427.13,600.09,94.75},{1,9918.03,2308.6,1330.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1704,kind="quest",names={enUS="Klockmort Spannerspan"},flags=0,spawns={[[{0,-8427.13,600.09,94.75},{0,-4812.48,-1250.62,502.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1705,kind="quest",names={enUS="Burning Blood"},flags=2,spawns={[[{0,-8387.14,685.2,95.36},{0,-8387.14,685.2,95.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1706,kind="quest",names={enUS="Grimand's Armor"},flags=0,spawns={[[{0,-8387.14,685.2,95.36},{0,-8387.14,685.2,95.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1707,kind="quest",names={enUS="Water Pouch Bounty"},flags=0,spawns={[[{1,-7183.48,-3840.23,8.81},{1,-7183.48,-3840.23,8.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1708,kind="quest",names={enUS="Iron Coral"},flags=2,spawns={[[{0,-4812.48,-1250.62,502.01},{0,-4812.48,-1250.62,502.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1709,kind="quest",names={enUS="Klockmort's Creation"},flags=0,spawns={[[{0,-4812.48,-1250.62,502.01},{0,-4812.48,-1250.62,502.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1710,kind="quest",names={enUS="Sunscorched Shells"},flags=2,spawns={[[{1,9918.03,2308.6,1330.87},{1,9918.03,2308.6,1330.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1711,kind="quest",names={enUS="Mathiel's Armor"},flags=0,spawns={[[{1,9918.03,2308.6,1330.87},{1,9918.03,2308.6,1330.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1712,kind="quest",names={enUS="Cyclonian"},flags=0,spawns={[[{0,250.84,-1470.58,55.45},{0,250.84,-1470.58,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1713,kind="quest",names={enUS="The Summoning"},flags=2,spawns={[[{0,250.84,-1470.58,55.45},{0,250.84,-1470.58,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1714,kind="quest",names={enUS="Essence of the Exile"},flags=0,spawns={[[{0,253.02,-1437.67,49.93},{0,253.02,-1437.67,49.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1715,kind="quest",names={enUS="The Slaughtered Lamb"},flags=0,spawns={[[{0,-4618.12,-1090.13,501.45},{0,-8983.0,1041.52,101.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1716,kind="quest",names={enUS="Devourer of Souls"},flags=0,spawns={[[{0,-8983.0,1041.52,101.49},{1,-2245.07,-2373.57,91.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1717,kind="quest",names={enUS="Gakin's Summons"},flags=0,spawns={[[{0,-4618.12,-1090.13,501.45},{0,-8983.0,1041.52,101.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1718,kind="quest",names={enUS="The Islander"},flags=0,spawns={[[{1,-1457.96,-80.81,159.1},{1,1970.95,-4808.17,56.85},{0,1767.26,418.44,-57.11},{0,-5047.54,-1269.69,510.41},{0,-8689.32,323.24,109.52},{1,9988.85,2314.61,1330.87},{1,-1709.14,-4330.07,4.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1719,kind="quest",names={enUS="The Affray"},flags=0,spawns={[[{1,-1709.14,-4330.07,4.33},{1,-1709.14,-4330.07,4.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1738,kind="quest",names={enUS="Heartswood"},flags=2,spawns={[[{1,-2245.07,-2373.57,91.75},{0,-8983.0,1041.52,101.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1739,kind="quest",names={enUS="The Binding"},flags=0,spawns={[[{0,-8983.0,1041.52,101.49},{0,-8983.0,1041.52,101.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1740,kind="quest",names={enUS="The Orb of Soran'ruk"},flags=0,spawns={[[{1,-2252.53,-2373.72,91.75},{1,-2252.53,-2373.72,91.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1758,kind="quest",names={enUS="Tome of the Cabal"},flags=0,spawns={[[{1,-785.91,-3723.26,40.52},{0,-4618.8,-1300.12,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1778,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-4895.61,-898.1,501.74},{0,-4633.52,-932.02,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1779,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-4633.52,-932.02,524.78},{0,-4613.03,-899.69,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1780,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-8832.27,613.71,94.28},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1781,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-8545.84,845.8,106.6},{0,-8516.89,862.32,109.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1782,kind="quest",names={enUS="Furen's Armor"},flags=0,spawns={[[{0,-8427.13,600.09,94.75},{0,-8427.13,600.09,94.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1783,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-4613.03,-899.69,524.78},{0,-5784.32,-2055.22,408.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1784,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-5784.32,-2055.22,408.23},{0,-4613.03,-899.69,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1785,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-4613.03,-899.69,524.78},{0,-4633.52,-932.02,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1786,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-8516.89,862.32,109.92},{0,-9129.59,-984.31,76.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1787,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-9129.59,-984.31,76.18},{0,-8516.89,862.32,109.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1788,kind="quest",names={enUS="The Tome of Divinity"},flags=0,spawns={[[{0,-8516.89,862.32,109.92},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1789,kind="quest",names={enUS="The Symbol of Life"},flags=2,spawns={[[{0,-4633.52,-932.02,524.78},{0,-4633.52,-932.02,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1790,kind="quest",names={enUS="The Symbol of Life"},flags=2,spawns={[[{0,-8545.84,845.8,106.6},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1791,kind="quest",names={enUS="The Windwatcher"},flags=0,spawns={[[{1,-1709.14,-4330.07,4.33},{0,250.84,-1470.58,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1792,kind="quest",names={enUS="Whirlwind Weapon"},flags=0,spawns={[[{0,250.84,-1470.58,55.45},{0,250.84,-1470.58,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1793,kind="quest",names={enUS="The Tome of Valor"},flags=0,spawns={[[{0,-8545.84,845.8,106.6},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1794,kind="quest",names={enUS="The Tome of Valor"},flags=0,spawns={[[{0,-4601.65,-896.47,502.85},{0,-4601.65,-896.47,502.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1795,kind="quest",names={enUS="The Binding"},flags=2,spawns={[[{1,-785.91,-3723.26,40.52},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1796,kind="quest",names={enUS="Components for the Enchanted Gold Bloodrobe"},flags=0,spawns={[[{1,-782.55,-3711.31,41.36},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1798,kind="quest",names={enUS="Seeking Strahad"},flags=0,spawns={[[{0,-8983.0,1041.52,101.49},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1799,kind="quest",names={enUS="Fragments of the Orb of Orahil"},flags=0,spawns={[[{1,-782.55,-3711.31,41.36},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1801,kind="quest",names={enUS="Tome of the Cabal"},flags=0,spawns={[[{1,-785.91,-3723.26,40.52},{0,1635.4,144.88,-62.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1802,kind="quest",names={enUS="Tome of the Cabal"},flags=0,spawns={[[{0,-4618.8,-1300.12,503.46},{0,-4618.8,-1300.12,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1803,kind="quest",names={enUS="Tome of the Cabal"},flags=0,spawns={[[{0,1635.4,144.88,-62.05},{0,1635.4,144.88,-62.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1804,kind="quest",names={enUS="Tome of the Cabal"},flags=0,spawns={[[{0,-4618.8,-1300.12,503.46},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1805,kind="quest",names={enUS="Tome of the Cabal"},flags=0,spawns={[[{0,1635.4,144.88,-62.05},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1806,kind="quest",names={enUS="The Test of Righteousness"},flags=2,spawns={[[{0,-5089.28,-782.95,495.28},{0,-5089.28,-782.95,495.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1818,kind="quest",names={enUS="Speak with Dillinger"},flags=0,spawns={[[{0,2254.76,238.44,33.72},{0,1767.26,418.44,-57.11},{0,2287.66,403.37,34.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1819,kind="quest",names={enUS="Ulag the Cleaver"},flags=0,spawns={[[{0,2287.66,403.37,34.0},{0,2287.66,403.37,34.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1820,kind="quest",names={enUS="Speak with Coleman"},flags=0,spawns={[[{0,2287.66,403.37,34.0},{0,2262.26,244.26,33.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1821,kind="quest",names={enUS="Agamand Heirlooms"},flags=0,spawns={[[{0,2262.26,244.26,33.72},{0,2262.26,244.26,33.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1822,kind="quest",names={enUS="Heirloom Weapon"},flags=0,spawns={[[{0,2262.26,244.26,33.72},{0,2262.26,244.26,33.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1823,kind="quest",names={enUS="Speak with Ruga"},flags=0,spawns={[[{1,1970.95,-4808.17,56.85},{1,-2402.35,-1904.08,96.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1824,kind="quest",names={enUS="Trial at the Field of Giants"},flags=0,spawns={[[{1,-2402.35,-1904.08,96.83},{1,-2402.35,-1904.08,96.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1825,kind="quest",names={enUS="Speak with Thun'grim"},flags=0,spawns={[[{1,-2402.35,-1904.08,96.83},{1,-437.62,-3176.26,211.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1838,kind="quest",names={enUS="Brutal Armor"},flags=2,spawns={[[{1,-437.62,-3176.26,211.38},{1,-437.62,-3176.26,211.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1839,kind="quest",names={enUS="Ula'elek and the Brutal Gauntlets"},flags=0,spawns={[[{1,-437.62,-3176.26,211.38},{1,-811.91,-4940.15,20.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1840,kind="quest",names={enUS="Orm Stonehoof and the Brutal Helm"},flags=0,spawns={[[{1,-437.62,-3176.26,211.38},{1,-1239.54,109.71,129.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1841,kind="quest",names={enUS="Velora Nitely and the Brutal Legguards"},flags=0,spawns={[[{1,-437.62,-3176.26,211.38},{0,1627.44,277.05,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1842,kind="quest",names={enUS="Satyr Hooves"},flags=2,spawns={[[{1,-811.91,-4940.15,20.62},{1,-811.91,-4940.15,20.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1843,kind="quest",names={enUS="Brutal Gauntlets"},flags=0,spawns={[[{1,-811.91,-4940.15,20.62},{1,-811.91,-4940.15,20.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1844,kind="quest",names={enUS="Chimaeric Horn"},flags=2,spawns={[[{1,-1239.54,109.71,129.58},{1,-1239.54,109.71,129.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1845,kind="quest",names={enUS="Brutal Helm"},flags=0,spawns={[[{1,-1239.54,109.71,129.58},{1,-1239.54,109.71,129.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1846,kind="quest",names={enUS="Dragonmaw Shinbones"},flags=2,spawns={[[{0,1627.44,277.05,-43.02},{0,1627.44,277.05,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1847,kind="quest",names={enUS="Brutal Legguards"},flags=0,spawns={[[{0,1627.44,277.05,-43.02},{0,1627.44,277.05,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1848,kind="quest",names={enUS="Brutal Hauberk"},flags=0,spawns={[[{1,-437.62,-3176.26,211.38},{1,-437.62,-3176.26,211.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1858,kind="quest",names={enUS="The Shattered Hand"},flags=0,spawns={[[{1,1772.94,-4279.93,7.95},{1,1772.94,-4279.93,7.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1859,kind="quest",names={enUS="Therzok"},flags=0,spawns={[[{1,268.13,-4710.94,17.57},{1,1772.94,-4279.93,7.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1860,kind="quest",names={enUS="Speak with Jennea"},flags=0,spawns={[[{0,-9471.67,34.45,63.9},{0,-8989.7,861.88,29.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1861,kind="quest",names={enUS="Mirror Lake"},flags=0,spawns={[[{0,-8989.7,861.88,29.7},{0,-8989.7,861.88,29.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1878,kind="quest",names={enUS="Water Pouch Bounty"},flags=0,spawns={[[{1,-7183.48,-3840.23,8.81},{1,-7183.48,-3840.23,8.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1879,kind="quest",names={enUS="Speak with Bink"},flags=0,spawns={[[{0,-5586.94,-537.17,403.62},{0,-4613.03,-929.03,501.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1880,kind="quest",names={enUS="Mage-tastic Gizmonitor"},flags=0,spawns={[[{0,-4613.03,-929.03,501.15},{0,-4613.03,-929.03,501.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1881,kind="quest",names={enUS="Speak with Anastasia"},flags=0,spawns={[[{0,2256.81,233.22,41.2},{0,1813.74,56.41,-47.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1882,kind="quest",names={enUS="The Balnir Farmstead"},flags=0,spawns={[[{0,1813.74,56.41,-47.3},{0,1813.74,56.41,-47.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1883,kind="quest",names={enUS="Speak with Un'thuwa"},flags=0,spawns={[[{1,1466.88,-4229.92,43.04},{1,-839.29,-4939.83,21.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1884,kind="quest",names={enUS="Ju-Ju Heaps"},flags=0,spawns={[[{1,-839.29,-4939.83,21.09},{1,-839.29,-4939.83,21.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1885,kind="quest",names={enUS="Mennet Carkad"},flags=0,spawns={[[{0,2271.04,243.0,41.2},{0,1435.6,71.97,-62.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1886,kind="quest",names={enUS="The Deathstalkers"},flags=0,spawns={[[{0,1435.6,71.97,-62.2},{0,1435.6,71.97,-62.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1898,kind="quest",names={enUS="The Deathstalkers"},flags=0,spawns={[[{0,1435.6,71.97,-62.2},{0,1389.34,347.31,-65.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1899,kind="quest",names={enUS="The Deathstalkers"},flags=0,spawns={[[{0,1389.34,347.31,-65.96},{0,1435.6,71.97,-62.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1918,kind="quest",names={enUS="The Befouled Element"},flags=1,spawns={[[{1,2366.48,-2548.22,103.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1919,kind="quest",names={enUS="Report to Jennea"},flags=0,spawns={[[{0,-9471.67,34.45,63.9},{0,-5586.94,-537.17,403.62},{0,-4614.48,-928.36,501.15},{0,-8989.7,861.88,29.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1920,kind="quest",names={enUS="Investigate the Blue Recluse"},flags=0,spawns={[[{0,-8989.7,861.88,29.7},{0,-8989.7,861.88,29.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1921,kind="quest",names={enUS="Gathering Materials"},flags=2,spawns={[[{0,-8989.7,861.88,29.7},{0,-8963.19,822.12,109.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1938,kind="quest",names={enUS="Ur's Treatise on Shadow Magic"},flags=0,spawns={[[{0,-9010.78,876.58,148.7},{0,-9010.78,876.58,148.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1939,kind="quest",names={enUS="High Sorcerer Andromath"},flags=0,spawns={[[{0,-8989.7,861.88,29.7},{0,-9010.78,876.58,148.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1940,kind="quest",names={enUS="Pristine Spider Silk"},flags=2,spawns={[[{0,-9010.78,876.58,148.7},{0,-8963.19,822.12,109.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1941,kind="quest",names={enUS="Manaweave Robe"},flags=0,spawns={[[{0,-8963.19,822.12,109.45},{0,-8963.19,822.12,109.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1942,kind="quest",names={enUS="Astral Knot Garment"},flags=0,spawns={[[{0,-8963.19,822.12,109.45},{0,-8963.19,822.12,109.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1943,kind="quest",names={enUS="Speak with Deino"},flags=0,spawns={[[{0,1813.74,56.41,-47.3},{1,1468.18,-4219.88,43.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1944,kind="quest",names={enUS="Waters of Xavian"},flags=0,spawns={[[{1,1468.18,-4219.88,43.04},{1,1468.18,-4219.88,43.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1945,kind="quest",names={enUS="Laughing Sisters"},flags=2,spawns={[[{1,1468.18,-4219.88,43.04},{1,-529.43,-2667.07,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1946,kind="quest",names={enUS="Nether-lace Garment"},flags=0,spawns={[[{1,-529.43,-2667.07,95.87},{1,-529.43,-2667.07,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1947,kind="quest",names={enUS="Journey to the Marsh"},flags=0,spawns={[[{0,-8989.7,861.88,29.7},{1,1468.18,-4219.88,43.04},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1948,kind="quest",names={enUS="Items of Power"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1949,kind="quest",names={enUS="Hidden Secrets"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-6187.18,-3878.24,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1950,kind="quest",names={enUS="Get the Scoop"},flags=0,spawns={[[{1,-6187.18,-3878.24,-58.67},{1,-6187.18,-3878.24,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1951,kind="quest",names={enUS="Rituals of Power"},flags=0,spawns={[[{1,-6187.18,-3878.24,-58.67},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1952,kind="quest",names={enUS="Mage's Wand"},flags=2,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1953,kind="quest",names={enUS="Return to the Marsh"},flags=0,spawns={[[{0,1813.74,56.41,-47.3},{0,-4613.03,-929.03,501.15},{0,-8989.7,861.88,29.7},{1,1466.88,-4229.92,43.04},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1954,kind="quest",names={enUS="The Infernal Orb"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1955,kind="quest",names={enUS="The Exorcism"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1956,kind="quest",names={enUS="Power in Uldaman"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1957,kind="quest",names={enUS="Mana Surges"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1958,kind="quest",names={enUS="Celestial Power"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1959,kind="quest",names={enUS="Report to Anastasia"},flags=0,spawns={[[{1,1466.88,-4229.92,43.04},{0,1813.74,56.41,-47.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1960,kind="quest",names={enUS="Investigate the Alchemist Shop"},flags=0,spawns={[[{0,1813.74,56.41,-47.3},{0,1813.74,56.41,-47.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1961,kind="quest",names={enUS="Gathering Materials"},flags=2,spawns={[[{0,1813.74,56.41,-47.3},{0,1681.49,194.36,-62.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1962,kind="quest",names={enUS="Spellfire Robes"},flags=0,spawns={[[{0,1681.49,194.36,-62.09},{0,1681.49,194.36,-62.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1963,kind="quest",names={enUS="The Shattered Hand"},flags=0,spawns={[[{1,1772.94,-4279.93,7.95},{1,1772.94,-4279.93,7.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1978,kind="quest",names={enUS="The Deathstalkers"},flags=0,spawns={[[{0,1435.6,71.97,-62.2},{0,1287.77,333.51,-60.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1998,kind="quest",names={enUS="Fenwick Thatros"},flags=0,spawns={[[{0,1435.6,71.97,-62.2},{0,1435.6,71.97,-62.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1999,kind="quest",names={enUS="Tools of the Trade"},flags=0,spawns={[[{0,1435.6,71.97,-62.2},{0,1435.6,71.97,-62.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2038,kind="quest",names={enUS="Bingles' Missing Supplies"},flags=0,spawns={[[{0,-5368.99,-3746.97,304.8},{0,-5368.99,-3746.97,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2039,kind="quest",names={enUS="Find Bingles"},flags=0,spawns={[[{0,-4835.97,-1260.58,501.95},{0,-5368.99,-3746.97,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2040,kind="quest",names={enUS="Underground Assault"},flags=0,spawns={[[{0,-8391.0,634.76,94.89},{0,-8391.0,634.76,94.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2041,kind="quest",names={enUS="Speak with Shoni"},flags=0,spawns={[[{0,-4835.97,-1260.58,501.95},{0,-8391.0,634.76,94.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2078,kind="quest",names={enUS="Gyromast's Revenge"},flags=0,spawns={[[{1,7744.51,-769.24,5.44},{1,7744.51,-769.24,5.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2098,kind="quest",names={enUS="Gyromast's Retrieval"},flags=0,spawns={[[{1,7744.51,-769.24,5.44},{1,7744.51,-769.24,5.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2118,kind="quest",names={enUS="Plagued Lands"},flags=0,spawns={[[{1,6437.48,397.48,11.79},{1,6437.48,397.48,11.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2138,kind="quest",names={enUS="Cleansing of the Infected"},flags=0,spawns={[[{1,6437.48,397.48,11.79},{1,6437.48,397.48,11.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2139,kind="quest",names={enUS="Tharnariun's Hope"},flags=0,spawns={[[{1,6437.48,397.48,11.79},{1,6437.48,397.48,11.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2158,kind="quest",names={enUS="Rest and Relaxation"},flags=0,spawns={[[{0,-9044.56,-45.98,88.42},{0,-9462.66,16.19,57.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2159,kind="quest",names={enUS="Dolanaar Delivery"},flags=0,spawns={[[{1,10214.3,700.55,1360.68},{1,9802.21,982.61,1313.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2160,kind="quest",names={enUS="Supplies to Tannok"},flags=0,spawns={[[{0,-6248.84,135.04,431.67},{0,-5590.81,-523.34,399.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2161,kind="quest",names={enUS="A Peon's Burden"},flags=0,spawns={[[{1,-599.45,-4715.32,35.23},{1,340.36,-4686.29,16.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2178,kind="quest",names={enUS="Easy Strider Living"},flags=0,spawns={[[{1,6557.88,472.97,9.1},{1,6557.88,472.97,9.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2198,kind="quest",names={enUS="The Shattered Necklace"},flags=1,spawns={[[{0,-4588.3,-1001.21,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2199,kind="quest",names={enUS="Lore for a Price"},flags=0,spawns={[[{0,-4588.3,-1001.21,503.66},{0,-4588.3,-1001.21,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2200,kind="quest",names={enUS="Back to Uldaman"},flags=0,spawns={[[{0,-4588.3,-1001.21,503.66},{70,-176.0,169.17,-47.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2201,kind="quest",names={enUS="Find the Gems"},flags=0,spawns={[[{70,-176.0,169.17,-47.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2202,kind="quest",names={enUS="Uldaman Reagent Run"},flags=0,spawns={[[{0,-6653.35,-2139.33,251.91},{0,-6653.35,-2139.33,251.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2203,kind="quest",names={enUS="Badlands Reagent Run II"},flags=0,spawns={[[{0,-6653.35,-2139.33,251.91},{0,-6653.35,-2139.33,251.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2204,kind="quest",names={enUS="Restoring the Necklace"},flags=2,spawns={[[{0,-4588.3,-1001.21,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2205,kind="quest",names={enUS="Seek out SI: 7"},flags=0,spawns={[[{0,-9465.79,12.65,63.9},{0,-8815.27,362.3,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2206,kind="quest",names={enUS="Snatch and Grab"},flags=0,spawns={[[{0,-8815.27,362.3,109.6},{0,-8815.27,362.3,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2218,kind="quest",names={enUS="Road to Salvation"},flags=0,spawns={[[{0,-5604.44,-540.32,399.18},{0,-4647.56,-1124.38,501.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2238,kind="quest",names={enUS="Simple Subterfugin'"},flags=0,spawns={[[{0,-4647.56,-1124.38,501.97},{0,-5336.66,562.82,395.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2239,kind="quest",names={enUS="Onin's Report"},flags=0,spawns={[[{0,-5336.66,562.82,395.9},{0,-4647.56,-1124.38,501.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2240,kind="quest",names={enUS="The Hidden Chamber"},flags=0,spawns={[[{70,-353.01,117.19,-44.37},{0,-4631.19,-1303.73,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2241,kind="quest",names={enUS="The Apple Falls"},flags=0,spawns={[[{1,9790.31,943.87,1308.86},{1,10083.7,2546.87,1295.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2242,kind="quest",names={enUS="Destiny Calls"},flags=0,spawns={[[{1,10083.7,2546.87,1295.12},{1,10083.7,2546.87,1295.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2258,kind="quest",names={enUS="Badlands Reagent Run"},flags=0,spawns={[[{0,-6653.35,-2139.33,251.91},{0,-6653.35,-2139.33,251.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2259,kind="quest",names={enUS="Erion Shadewhisper"},flags=0,spawns={[[{1,9790.31,943.87,1308.86},{1,10055.3,2573.02,1282.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2260,kind="quest",names={enUS="Erion's Behest"},flags=0,spawns={[[{1,10055.3,2573.02,1282.55},{0,-8819.92,362.53,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2278,kind="quest",names={enUS="The Platinum Discs"},flags=0,spawns={[[{70,161.83,298.28,-51.37},{70,161.83,298.28,-51.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2279,kind="quest",names={enUS="The Platinum Discs"},flags=0,spawns={[[{0,-4667.12,-1266.46,503.46},{70,161.83,298.28,-51.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2280,kind="quest",names={enUS="The Platinum Discs"},flags=0,spawns={[[{1,-1176.12,157.62,134.81},{70,161.83,298.28,-51.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2281,kind="quest",names={enUS="Redridge Rendezvous"},flags=0,spawns={[[{0,-8819.92,362.53,109.6},{0,-9328.45,-2180.02,64.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2282,kind="quest",names={enUS="Alther's Mill"},flags=0,spawns={[[{0,-9328.45,-2180.02,64.04},{0,-9328.45,-2180.02,64.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2283,kind="quest",names={enUS="Necklace Recovery"},flags=0,spawns={[[{1,1932.33,-4516.34,29.36},{1,1932.33,-4516.34,29.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2284,kind="quest",names={enUS="Necklace Recovery, Take 2"},flags=0,spawns={[[{1,1932.33,-4516.34,29.36},{70,-176.0,169.17,-47.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2298,kind="quest",names={enUS="Kingly Shakedown"},flags=0,spawns={[[{0,-4647.56,-1124.38,501.97},{0,-8819.92,362.53,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2299,kind="quest",names={enUS="To Hulfdan!"},flags=0,spawns={[[{0,-5604.44,-540.32,399.18},{0,-4647.56,-1124.38,501.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2300,kind="quest",names={enUS="SI:7"},flags=0,spawns={[[{0,-9465.79,12.65,63.9},{0,-8819.92,362.53,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2318,kind="quest",names={enUS="Translating the Journal"},flags=0,spawns={[[{70,-176.0,169.17,-47.33},{0,-6653.35,-2139.33,251.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2338,kind="quest",names={enUS="Translating the Journal"},flags=2,spawns={[[{0,-6653.35,-2139.33,251.91},{0,-6653.35,-2139.33,251.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2339,kind="quest",names={enUS="Find the Gems and Power Source"},flags=2,spawns={[[{0,-6653.35,-2139.33,251.91},{0,-6653.35,-2139.33,251.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2340,kind="quest",names={enUS="Deliver the Gems"},flags=0,spawns={[[{0,-6653.35,-2139.33,251.91},{1,1932.33,-4516.34,29.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2341,kind="quest",names={enUS="Necklace Recovery, Take 3"},flags=0,spawns={[[{1,1932.33,-4516.34,29.36},{0,-6653.35,-2139.33,251.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2342,kind="quest",names={enUS="Reclaimed Treasures"},flags=0,spawns={[[{0,1566.8,275.3,-43.02},{0,1566.8,275.3,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2358,kind="quest",names={enUS="Horns of Nez'ra"},flags=0,spawns={[[{0,-9332.6,-2180.06,62.07},{0,-9332.6,-2180.06,62.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2359,kind="quest",names={enUS="Klaven's Tower"},flags=0,spawns={[[{0,-11035.2,619.35,35.42},{0,-8815.27,362.3,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2360,kind="quest",names={enUS="Mathias and the Defias"},flags=0,spawns={[[{0,-8815.27,362.3,109.6},{0,-11035.2,619.35,35.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2361,kind="quest",names={enUS="Restoring the Necklace"},flags=0,spawns={[[{0,-4588.3,-1001.21,503.66},{0,-4588.3,-1001.21,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2378,kind="quest",names={enUS="Find the Shattered Hand"},flags=0,spawns={[[{0,1435.6,71.97,-62.2},{1,1771.21,-4284.42,7.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2379,kind="quest",names={enUS="Zando'zan"},flags=0,spawns={[[{1,1771.21,-4284.42,7.84},{1,1778.55,-4279.88,7.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2380,kind="quest",names={enUS="To Orgrimmar!"},flags=0,spawns={[[{1,268.13,-4710.94,17.57},{1,1771.21,-4284.42,7.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2381,kind="quest",names={enUS="Plundering the Plunderers"},flags=0,spawns={[[{1,-841.13,-3767.78,17.97},{1,-841.13,-3767.78,17.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2382,kind="quest",names={enUS="Wrenix of Ratchet"},flags=0,spawns={[[{1,1778.55,-4279.88,7.59},{1,-841.13,-3767.78,17.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2383,kind="quest",names={enUS="Simple Parchment"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-639.34,-4230.19,38.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2398,kind="quest",names={enUS="The Lost Dwarves"},flags=0,spawns={[[{0,-4631.19,-1303.73,503.46},{70,-353.01,117.19,-44.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2399,kind="quest",names={enUS="The Sprouted Fronds"},flags=0,spawns={[[{1,9504.34,721.47,1255.94},{1,9502.75,718.02,1255.94},{1,9503.46,720.08,1255.94},{1,9504.34,721.47,1255.94},{1,9502.75,718.02,1255.94},{1,9503.46,720.08,1255.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2418,kind="quest",names={enUS="Power Stones"},flags=0,spawns={[[{0,-6767.33,-3133.6,240.68},{0,-6767.33,-3133.6,240.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2438,kind="quest",names={enUS="The Emerald Dreamcatcher"},flags=0,spawns={[[{1,9898.59,984.97,1354.89},{1,9898.59,984.97,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2439,kind="quest",names={enUS="The Platinum Discs"},flags=0,spawns={[[{0,-4667.12,-1266.46,503.46},{0,-4881.3,-981.43,504.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2440,kind="quest",names={enUS="The Platinum Discs"},flags=0,spawns={[[{1,-1176.12,157.62,134.81},{1,-1080.81,30.11,140.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2458,kind="quest",names={enUS="Deep Cover"},flags=0,spawns={[[{1,1771.21,-4284.42,7.84},{1,1236.78,-2994.62,91.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2459,kind="quest",names={enUS="Ferocitas the Dream Eater"},flags=0,spawns={[[{1,9898.59,984.97,1354.89},{1,9898.59,984.97,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2460,kind="quest",names={enUS="The Shattered Salute"},flags=0,spawns={[[{1,1771.21,-4284.42,7.84},{1,1771.21,-4284.42,7.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2478,kind="quest",names={enUS="Mission: Possible But Not Probable"},flags=0,spawns={[[{1,1236.78,-2994.62,91.79},{1,1771.21,-4284.42,7.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2479,kind="quest",names={enUS="Hinott's Assistance"},flags=0,spawns={[[{1,1771.21,-4284.42,7.84},{0,-9.29,-905.47,57.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2480,kind="quest",names={enUS="Hinott's Assistance"},flags=0,spawns={[[{0,-9.29,-905.47,57.56},{0,-9.29,-905.47,57.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2498,kind="quest",names={enUS="Return to Denalan"},flags=0,spawns={[[{1,10085.6,2534.25,1317.64},{1,9506.92,713.77,1255.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2499,kind="quest",names={enUS="Oakenscowl"},flags=0,spawns={[[{1,9506.92,713.77,1255.89},{1,9506.92,713.77,1255.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2500,kind="quest",names={enUS="Badlands Reagent Run"},flags=0,spawns={[[{0,-5395.86,-3016.18,327.66},{0,-5395.86,-3016.18,327.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2501,kind="quest",names={enUS="Badlands Reagent Run II"},flags=0,spawns={[[{0,-5395.86,-3016.18,327.66},{0,-5395.86,-3016.18,327.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2518,kind="quest",names={enUS="Tears of the Moon"},flags=0,spawns={[[{1,9631.88,2550.45,1354.89},{1,9631.88,2550.45,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2519,kind="quest",names={enUS="The Temple of the Moon"},flags=0,spawns={[[{1,9915.08,2632.12,1316.87},{1,9631.88,2550.45,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2520,kind="quest",names={enUS="Sathrah's Sacrifice"},flags=0,spawns={[[{1,9631.88,2550.45,1354.89},{1,9631.88,2550.45,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2521,kind="quest",names={enUS="To Serve Kum'isha"},flags=2,spawns={[[{0,-11362.8,-2982.84,0.8},{0,-11362.8,-2982.84,0.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2522,kind="quest",names={enUS="Kum'isha's Endeavors"},flags=0,spawns={[[{0,-11362.8,-2982.84,0.8},{0,-11362.8,-2982.84,0.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2523,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,3766.65,-1400.0,203.65},{1,3766.65,-1400.0,203.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2541,kind="quest",names={enUS="The Sleeping Druid"},flags=0,spawns={[[{1,9740.98,1526.17,1280.4},{1,9740.98,1526.17,1280.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2561,kind="quest",names={enUS="Druid of the Claw"},flags=0,spawns={[[{1,9740.98,1526.17,1280.4},{1,9740.98,1526.17,1280.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2581,kind="quest",names={enUS="Snickerfang Jowls"},flags=0,spawns={[[{0,-10883.9,-2935.1,13.01},{0,-10883.9,-2935.1,13.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2582,kind="quest",names={enUS="Rage of Ages"},flags=0,spawns={[[{0,-10883.9,-2935.1,13.01},{0,-10883.9,-2935.1,13.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2583,kind="quest",names={enUS="A Boar's Vitality"},flags=0,spawns={[[{0,-10883.9,-2935.1,13.01},{0,-10883.9,-2935.1,13.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2584,kind="quest",names={enUS="Spirit of the Boar"},flags=0,spawns={[[{0,-10883.9,-2935.1,13.01},{0,-10883.9,-2935.1,13.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2585,kind="quest",names={enUS="The Decisive Striker"},flags=0,spawns={[[{0,-10883.9,-2935.1,13.01},{0,-10883.9,-2935.1,13.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2586,kind="quest",names={enUS="Salt of the Scorpok"},flags=0,spawns={[[{0,-10883.9,-2935.1,13.01},{0,-10883.9,-2935.1,13.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2601,kind="quest",names={enUS="The Basilisk's Bite"},flags=0,spawns={[[{0,-10886.0,-2938.13,13.14},{0,-10886.0,-2938.13,13.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2602,kind="quest",names={enUS="Infallible Mind"},flags=0,spawns={[[{0,-10886.0,-2938.13,13.14},{0,-10886.0,-2938.13,13.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2603,kind="quest",names={enUS="Vulture's Vigor"},flags=0,spawns={[[{0,-10886.0,-2938.13,13.14},{0,-10886.0,-2938.13,13.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2604,kind="quest",names={enUS="Spiritual Domination"},flags=0,spawns={[[{0,-10886.0,-2938.13,13.14},{0,-10886.0,-2938.13,13.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2605,kind="quest",names={enUS="The Thirsty Goblin"},flags=0,spawns={[[{1,-7193.42,-3793.48,9.76},{1,-7193.42,-3793.48,9.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2606,kind="quest",names={enUS="In Good Taste"},flags=0,spawns={[[{1,-7193.42,-3793.48,9.76},{1,-7111.11,-3741.78,8.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2607,kind="quest",names={enUS="The Touch of Zanzil"},flags=0,spawns={[[{0,-8815.27,362.3,109.6},{0,-8805.56,331.97,95.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2608,kind="quest",names={enUS="The Touch of Zanzil"},flags=0,spawns={[[{0,-8805.56,331.97,95.1},{0,-8805.56,331.97,95.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2609,kind="quest",names={enUS="The Touch of Zanzil"},flags=0,spawns={[[{0,-8805.56,331.97,95.1},{0,-8805.56,331.97,95.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2621,kind="quest",names={enUS="The Disgraced One"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10460.9,-3319.07,39.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2622,kind="quest",names={enUS="The Missing Orders"},flags=0,spawns={[[{0,-10460.9,-3319.07,39.94},{0,-10498.1,-3254.38,21.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2623,kind="quest",names={enUS="The Swamp Talker"},flags=0,spawns={[[{0,-10498.1,-3254.38,21.11},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2641,kind="quest",names={enUS="Sprinkle's Secret Ingredient"},flags=2,spawns={[[{1,-7111.11,-3741.78,8.61},{1,-7111.11,-3741.78,8.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2661,kind="quest",names={enUS="Delivery for Marin"},flags=0,spawns={[[{1,-7111.11,-3741.78,8.61},{1,-7193.42,-3793.48,9.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2662,kind="quest",names={enUS="Noggenfogger Elixir"},flags=2,spawns={[[{1,-7193.42,-3793.48,9.76},{1,-7193.42,-3793.48,9.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2681,kind="quest",names={enUS="The Stones That Bind Us"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2701,kind="quest",names={enUS="Heroes of Old"},flags=0,spawns={[[{0,-10632.1,-2988.86,28.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2702,kind="quest",names={enUS="Heroes of Old"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2721,kind="quest",names={enUS="Kirith"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2741,kind="quest",names={enUS="The Super Egg-O-Matic"},flags=0,spawns={[[{1,-7115.47,-3833.45,9.45},{1,-7115.47,-3833.45,9.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2742,kind="quest",names={enUS="Rin'ji is Trapped!"},flags=0,spawns={[[{0,262.98,-2758.03,122.64},{0,-47.88,-4897.72,20.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2743,kind="quest",names={enUS="The Cover of Darkness"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2744,kind="quest",names={enUS="The Demon Hunter"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{1,3098.16,-6361.3,8.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2745,kind="quest",names={enUS="Infiltrating the Castle"},flags=0,spawns={[[{0,-8854.12,575.65,101.15},{0,-8407.93,450.66,123.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2746,kind="quest",names={enUS="Items of Some Consequence"},flags=0,spawns={[[{0,-8407.93,450.66,123.84},{0,-8407.93,450.66,123.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2747,kind="quest",names={enUS="An Extraordinary Egg"},flags=0,spawns={[[{1,-7112.68,-3831.32,9.74},{1,-7112.68,-3831.32,9.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2748,kind="quest",names={enUS="A Fine Egg"},flags=0,spawns={[[{1,-7112.68,-3831.32,9.74},{1,-7112.68,-3831.32,9.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2749,kind="quest",names={enUS="An Ordinary Egg"},flags=0,spawns={[[{1,-7112.68,-3831.32,9.74},{1,-7112.68,-3831.32,9.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2750,kind="quest",names={enUS="A Bad Egg"},flags=0,spawns={[[{1,-7112.68,-3831.32,9.74},{1,-7112.68,-3831.32,9.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2751,kind="quest",names={enUS="Barbaric Battlements"},flags=0,spawns={[[{1,2064.33,-4791.98,22.97},{1,2064.33,-4791.98,22.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2752,kind="quest",names={enUS="On Iron Pauldrons"},flags=0,spawns={[[{1,2064.33,-4791.98,22.97},{1,2064.33,-4791.98,22.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2753,kind="quest",names={enUS="Trampled Under Foot"},flags=0,spawns={[[{1,2064.33,-4791.98,22.97},{1,2064.33,-4791.98,22.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2754,kind="quest",names={enUS="Horns of Frenzy"},flags=0,spawns={[[{1,2064.33,-4791.98,22.97},{1,2064.33,-4791.98,22.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2755,kind="quest",names={enUS="Joys of Omosh"},flags=0,spawns={[[{1,2064.33,-4791.98,22.97},{1,2064.33,-4791.98,22.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2756,kind="quest",names={enUS="The Old Ways"},flags=0,spawns={[[{1,2055.71,-4815.9,22.93},{1,2055.71,-4815.9,22.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2757,kind="quest",names={enUS="Booty Bay or Bust!"},flags=0,spawns={[[{1,2053.86,-4808.95,22.44},{0,-14377.2,378.48,23.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2758,kind="quest",names={enUS="The Origins of Smithing"},flags=0,spawns={[[{0,-8422.17,630.88,95.84},{0,-8422.17,630.88,95.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2759,kind="quest",names={enUS="In Search of Galvan"},flags=0,spawns={[[{0,-8422.17,630.88,95.84},{0,-14377.2,378.48,23.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2760,kind="quest",names={enUS="The Mithril Order"},flags=0,spawns={[[{0,-14377.2,378.48,23.46},{0,-12039.9,-1009.15,49.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2761,kind="quest",names={enUS="Smelt On, Smelt Off"},flags=0,spawns={[[{0,-12039.9,-1009.15,49.5},{0,-12039.9,-1009.15,49.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2762,kind="quest",names={enUS="The Great Silver Deceiver"},flags=0,spawns={[[{0,-12039.9,-1009.15,49.5},{0,-12039.9,-1009.15,49.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2763,kind="quest",names={enUS="The Art of the Imbue"},flags=0,spawns={[[{0,-12039.9,-1009.15,49.5},{0,-12039.9,-1009.15,49.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2764,kind="quest",names={enUS="Galvan's Finest Pupil"},flags=2,spawns={[[{0,-12039.9,-1009.15,49.5},{1,-7197.6,-3766.29,8.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2765,kind="quest",names={enUS="Expert Blacksmith!"},flags=2,spawns={[[{0,-12039.9,-1009.15,49.5},{0,-12039.9,-1009.15,49.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2766,kind="quest",names={enUS="Find OOX-22/FE!"},flags=1,spawns={[[{1,-4947.29,1733.71,62.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2767,kind="quest",names={enUS="Rescue OOX-22/FE!"},flags=0,spawns={[[{1,-4947.29,1733.71,62.25},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2768,kind="quest",names={enUS="Divino-matic Rod"},flags=0,spawns={[[{1,-7186.64,-3838.6,8.75},{1,-7186.64,-3838.6,8.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2769,kind="quest",names={enUS="The Brassbolts Brothers"},flags=0,spawns={[[{0,-4812.48,-1250.62,502.01},{1,-6228.86,-3871.63,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2770,kind="quest",names={enUS="Gahz'rilla"},flags=0,spawns={[[{1,-6228.86,-3871.63,-58.67},{1,-6228.86,-3871.63,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2771,kind="quest",names={enUS="A Good Head On Your Shoulders"},flags=0,spawns={[[{1,-7197.6,-3766.29,8.87},{1,-7197.6,-3766.29,8.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2772,kind="quest",names={enUS="The World At Your Feet"},flags=0,spawns={[[{1,-7197.6,-3766.29,8.87},{1,-7197.6,-3766.29,8.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2773,kind="quest",names={enUS="The Mithril Kid"},flags=0,spawns={[[{1,-7197.6,-3766.29,8.87},{1,-7197.6,-3766.29,8.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2781,kind="quest",names={enUS="WANTED: Caliph Scorpidsting"},flags=0,spawns={[[{1,-7186.64,-3838.6,8.75},{1,-7118.87,-3795.27,8.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2782,kind="quest",names={enUS="Rin'ji's Secret"},flags=0,spawns={[[{0,1667.69,172.24,-62.07},{0,-47.88,-4897.72,20.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2783,kind="quest",names={enUS="Petty Squabbles"},flags=0,spawns={[[{0,-10997.5,-3505.23,103.21},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2784,kind="quest",names={enUS="Fall From Grace"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2801,kind="quest",names={enUS="A Tale of Sorrow"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2821,kind="quest",names={enUS="The Mark of Quality"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2822,kind="quest",names={enUS="The Mark of Quality"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2841,kind="quest",names={enUS="Rig Wars"},flags=0,spawns={[[{1,2036.22,-4746.5,29.24},{1,2036.22,-4746.5,29.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2842,kind="quest",names={enUS="Chief Engineer Scooty"},flags=0,spawns={[[{1,2036.63,-4739.49,29.24},{0,-14464.9,459.58,15.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2843,kind="quest",names={enUS="Gnomer-gooooone!"},flags=0,spawns={[[{0,-14464.9,459.58,15.25},{0,-14464.9,459.58,15.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2844,kind="quest",names={enUS="The Giant Guardian"},flags=0,spawns={[[{1,-3385.91,2495.84,23.56},{1,-2843.75,2785.17,94.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2845,kind="quest",names={enUS="Wandering Shay"},flags=0,spawns={[[{1,-2843.75,2785.17,94.48},{1,-3385.91,2495.84,23.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2846,kind="quest",names={enUS="Tiara of the Deep"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2847,kind="quest",names={enUS="Wild Leather Armor"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2848,kind="quest",names={enUS="Wild Leather Shoulders"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2849,kind="quest",names={enUS="Wild Leather Vest"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2850,kind="quest",names={enUS="Wild Leather Helmet"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2851,kind="quest",names={enUS="Wild Leather Boots"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2852,kind="quest",names={enUS="Wild Leather Leggings"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2853,kind="quest",names={enUS="Master of the Wild Leather"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,10086.3,2256.49,1343.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2854,kind="quest",names={enUS="Wild Leather Armor"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2855,kind="quest",names={enUS="Wild Leather Shoulders"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2856,kind="quest",names={enUS="Wild Leather Vest"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2857,kind="quest",names={enUS="Wild Leather Helmet"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2858,kind="quest",names={enUS="Wild Leather Boots"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2859,kind="quest",names={enUS="Wild Leather Leggings"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2860,kind="quest",names={enUS="Master of the Wild Leather"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-1146.21,83.48,145.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2861,kind="quest",names={enUS="Tabetha's Task"},flags=0,spawns={[[{1,-948.74,248.39,97.23},{0,1813.74,56.41,-47.3},{0,-4613.03,-929.03,501.15},{0,-8989.7,861.88,29.7},{1,1468.18,-4219.88,43.04},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2862,kind="quest",names={enUS="War on the Woodpaw"},flags=0,spawns={[[{1,-4334.14,235.57,25.71},{1,-4334.14,235.57,25.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2863,kind="quest",names={enUS="Alpha Strike"},flags=0,spawns={[[{1,-4334.14,235.57,25.71},{1,-4334.14,235.57,25.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2864,kind="quest",names={enUS="Tran'rek"},flags=0,spawns={[[{0,-14453.3,501.46,26.36},{1,-7105.84,-3776.83,8.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2865,kind="quest",names={enUS="Scarab Shells"},flags=0,spawns={[[{1,-7105.84,-3776.83,8.79},{1,-7105.84,-3776.83,8.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2866,kind="quest",names={enUS="The Ruins of Solarsal "},flags=0,spawns={[[{1,-4505.82,3337.48,14.12},{1,-4791.75,3613.3,12.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2867,kind="quest",names={enUS="Return to Feathermoon Stronghold"},flags=0,spawns={[[{1,-4505.82,3337.48,14.12},{1,-4791.75,3613.3,12.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2869,kind="quest",names={enUS="Against the Hatecrest"},flags=0,spawns={[[{1,-4505.91,3330.33,14.13},{1,-4505.91,3330.33,14.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2870,kind="quest",names={enUS="Against Lord Shalzaru"},flags=0,spawns={[[{1,-4505.91,3330.33,14.13},{1,-4505.91,3330.33,14.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2871,kind="quest",names={enUS="Delivering the Relic"},flags=0,spawns={[[{1,-4505.91,3330.33,14.13},{1,-4454.42,3351.35,14.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2872,kind="quest",names={enUS="Stoley's Debt"},flags=0,spawns={[[{0,-14447.4,448.0,15.83},{1,-6978.01,-4849.36,8.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2873,kind="quest",names={enUS="Stoley's Shipment"},flags=0,spawns={[[{1,-6978.01,-4849.36,8.06},{1,-6978.01,-4849.36,8.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2874,kind="quest",names={enUS="Deliver to MacKinley"},flags=0,spawns={[[{1,-6978.01,-4849.36,8.06},{0,-14447.4,448.0,15.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2875,kind="quest",names={enUS="WANTED: Andre Firebeard"},flags=0,spawns={[[{1,-6974.01,-4845.69,8.07},{1,-6900.14,-4829.42,7.99},{1,-7118.87,-3795.27,8.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2876,kind="quest",names={enUS="Ship Schedules"},flags=1,spawns={[[{1,-6974.01,-4845.69,8.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2877,kind="quest",names={enUS="Skulk Rock Clean-up"},flags=0,spawns={[[{0,322.77,-2146.14,123.31},{0,322.77,-2146.14,123.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2878,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,6266.67,-2000.02,573.43},{1,6266.67,-2000.02,573.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2879,kind="quest",names={enUS="The Stave of Equinex"},flags=0,spawns={[[{1,-4474.76,3233.09,13.81},{1,-2976.94,2743.2,53.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2880,kind="quest",names={enUS="Troll Necklace Bounty"},flags=0,spawns={[[{0,322.77,-2146.14,123.31},{0,322.77,-2146.14,123.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2881,kind="quest",names={enUS="Troll Necklace Bounty"},flags=0,spawns={[[{0,322.77,-2146.14,123.31},{0,322.77,-2146.14,123.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2902,kind="quest",names={enUS="Woodpaw Investigation"},flags=0,spawns={[[{1,-4334.14,235.57,25.71},{1,-4957.59,463.2,18.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2903,kind="quest",names={enUS="The Battle Plans"},flags=0,spawns={[[{1,-4334.14,235.57,25.71},{1,-4957.59,463.2,18.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2904,kind="quest",names={enUS="A Fine Mess"},flags=0,spawns={[[{90,-618.83,153.15,-199.65},{90,-637.05,101.84,-194.48},{90,-639.87,71.65,-183.18},{0,-14464.9,459.58,15.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2922,kind="quest",names={enUS="Save Techbot's Brain!"},flags=0,spawns={[[{0,-4834.77,-1263.45,501.95},{0,-4834.77,-1263.45,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2923,kind="quest",names={enUS="Tinkmaster Overspark"},flags=0,spawns={[[{0,-8556.37,835.86,106.6},{0,-4834.77,-1263.45,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2924,kind="quest",names={enUS="Essential Artificials"},flags=0,spawns={[[{0,-4812.48,-1250.62,502.01},{0,-4812.48,-1250.62,502.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2925,kind="quest",names={enUS="Klockmort's Essentials"},flags=0,spawns={[[{1,9918.03,2308.6,1330.87},{0,-4812.48,-1250.62,502.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2926,kind="quest",names={enUS="Gnogaine"},flags=0,spawns={[[{0,-5498.74,-457.93,395.44},{0,-5498.74,-457.93,395.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2927,kind="quest",names={enUS="The Day After"},flags=0,spawns={[[{0,-4835.97,-1260.58,501.95},{0,-5498.74,-457.93,395.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2928,kind="quest",names={enUS="Gyrodrillmatic Excavationators"},flags=0,spawns={[[{0,-8391.0,634.76,94.89},{0,-8391.0,634.76,94.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2929,kind="quest",names={enUS="The Grand Betrayal"},flags=0,spawns={[[{0,-4827.63,-1257.16,506.12},{0,-4827.63,-1257.16,506.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2930,kind="quest",names={enUS="Data Rescue"},flags=0,spawns={[[{0,-4823.04,-1265.7,501.95},{0,-4823.04,-1265.7,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2931,kind="quest",names={enUS="Castpipe's Task"},flags=0,spawns={[[{1,730.22,339.51,64.48},{0,-4823.04,-1265.7,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2932,kind="quest",names={enUS="Grim Message"},flags=0,spawns={[[{0,-12348.2,168.52,3.16},{0,-12348.2,168.52,3.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2933,kind="quest",names={enUS="Venom Bottles"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,-42.53,-2481.28,119.15},{0,-38.59,-2468.76,121.66},{0,-38.47,-2468.8,121.81},{0,-43.77,-2481.39,118.98},{0,-43.81,-2480.73,118.92},{0,-38.73,-2468.43,121.5},{0,-15.09,-2789.53,123.97},{0,-14.85,-2789.0,123.86},{0,-14.14,-2789.71,123.86},{0,-15.02,-2789.39,123.86},{0,-15.97,-2789.68,123.86},{0,-14.66,-2460.39,122.16},{0,-15.16,-2460.22,122.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2934,kind="quest",names={enUS="Undamaged Venom Sac"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2935,kind="quest",names={enUS="Consult Master Gadrin"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{1,-825.64,-4920.76,19.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2936,kind="quest",names={enUS="The Spider God"},flags=0,spawns={[[{1,-825.64,-4920.76,19.74},{1,-825.64,-4920.76,19.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2937,kind="quest",names={enUS="Summoning Shadra"},flags=0,spawns={[[{1,-825.64,-4920.76,19.74},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2938,kind="quest",names={enUS="Venom to the Undercity"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,1434.48,404.85,-85.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2939,kind="quest",names={enUS="In Search of Knowledge"},flags=0,spawns={[[{1,-4474.76,3233.09,13.81},{1,8701.16,993.12,23.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2940,kind="quest",names={enUS="Feralas: A History"},flags=0,spawns={[[{1,8701.16,993.12,23.59},{1,8727.45,1002.96,23.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2941,kind="quest",names={enUS="The Borrower"},flags=0,spawns={[[{1,8701.16,993.12,23.59},{1,-7112.68,-3831.32,9.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2942,kind="quest",names={enUS="The Morrow Stone"},flags=0,spawns={[[{1,-4474.76,3233.09,13.81},{1,-2976.94,2743.2,53.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2943,kind="quest",names={enUS="Return to Troyas"},flags=2,spawns={[[{1,8701.16,993.12,23.59},{1,-4474.76,3233.09,13.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2944,kind="quest",names={enUS="The Super Snapper FX"},flags=0,spawns={[[{1,-7112.68,-3831.32,9.74},{1,8701.16,993.12,23.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2945,kind="quest",names={enUS="Grime-Encrusted Ring"},flags=1,spawns={[[{90,-519.32,163.12,-193.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2946,kind="quest",names={enUS="Seeing What Happens"},flags=0,spawns={[[{0,-4631.63,-1326.66,503.46},{1,-9619.27,-2815.05,8.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2947,kind="quest",names={enUS="Return of the Ring"},flags=0,spawns={[[{0,-4588.3,-1001.21,503.66},{90,-519.32,163.12,-193.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2948,kind="quest",names={enUS="Gnome Improvement"},flags=0,spawns={[[{0,-4588.3,-1001.21,503.66},{0,-4588.3,-1001.21,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2949,kind="quest",names={enUS="Return of the Ring"},flags=0,spawns={[[{1,2036.22,-4746.5,29.24},{90,-519.32,163.12,-193.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2950,kind="quest",names={enUS="Nogg's Ring Redo"},flags=0,spawns={[[{1,2036.22,-4746.5,29.24},{1,2036.22,-4746.5,29.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2951,kind="quest",names={enUS="The Sparklematic 5200!"},flags=0,spawns={[[{90,-519.32,163.12,-193.73},{90,-519.32,163.12,-193.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2952,kind="quest",names={enUS="The Sparklematic 5200!"},flags=0,spawns={[[{90,-519.32,163.12,-193.73},{90,-519.32,163.12,-193.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2953,kind="quest",names={enUS="More Sparklematic Action"},flags=0,spawns={[[{90,-519.32,163.12,-193.73},{90,-519.32,163.12,-193.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2954,kind="quest",names={enUS="The Stone Watcher"},flags=0,spawns={[[{1,-9619.27,-2815.05,8.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2962,kind="quest",names={enUS="The Only Cure is More Green Glow"},flags=0,spawns={[[{0,-5498.74,-457.93,395.44},{0,-5498.74,-457.93,395.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2963,kind="quest",names={enUS="Portents of Uldum"},flags=0,spawns={[[{0,-4667.12,-1266.46,503.46},{0,-4631.63,-1326.66,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2964,kind="quest",names={enUS="A Future Task"},flags=0,spawns={[[{0,-4631.63,-1326.66,503.46},{0,-4667.12,-1266.46,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2965,kind="quest",names={enUS="Portents of Uldum"},flags=0,spawns={[[{1,-1176.12,157.62,134.81},{1,-1069.95,-272.89,159.11}]]}}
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
