BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10209,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8603.98,392.58,102.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10210,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8564.63,702.33,103.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10211,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8566.48,704.9,103.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10212,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8564.42,704.55,103.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10213,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8566.76,702.61,103.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10214,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8568.68,709.47,103.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10215,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8571.62,707.77,103.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10216,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8602.05,380.56,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10217,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8573.43,710.86,103.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10218,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8596.46,386.36,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10219,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8571.09,712.62,103.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10220,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8860.45,863.9,99.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10222,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8857.95,865.66,99.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10223,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8599.53,380.3,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10224,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8858.19,863.52,99.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10388,kind="object",names={enUS="Cooking Fire"},flags=0,spawns={[[{1,-4608.19,-1216.53,-55.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=11713,kind="object",names={enUS="Death Cap"},flags=0,spawns={[[{1,6808.75,-745.47,69.88},{1,6758.94,-698.87,69.73},{1,6794.09,-750.83,69.67},{1,6752.75,-709.93,89.83},{1,6766.05,-684.71,69.76},{1,6750.5,-690.5,89.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=11714,kind="object",names={enUS="Scaber Stalk"},flags=0,spawns={[[{1,6822.92,-669.14,64.35},{1,6831.38,-695.99,64.19},{1,6848.88,-679.09,83.34},{1,6877.56,-663.55,84.19},{1,6818.76,-666.78,86.85},{1,6826.27,-709.84,80.97},{1,6779.85,-680.78,89.24},{1,6792.66,-694.19,73.22},{1,6822.92,-753.83,58.99},{1,6778.14,-660.19,67.45},{1,6735.58,-703.06,69.89},{1,6829.69,-766.54,67.83},{1,6726.14,-661.75,68.28},{1,6796.66,-769.3,69.66},{1,6857.62,-795.15,62.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=11898,kind="object",names={enUS="Mesa Elevator"},flags=0,spawns={[[{1,-4665.43,-1827.67,85.41},{1,-5399.19,-2504.62,89.02},{209,2600.81,1228.72,89.02},{47,1734.57,1372.33,85.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=11899,kind="object",names={enUS="Mesa Elevator"},flags=0,spawns={[[{1,-4670.77,-1849.61,-44.14},{1,-5382.5,-2489.42,-40.53},{209,2617.51,1243.92,-40.53},{47,1729.23,1350.39,-44.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12144,kind="object",names={enUS="Twilight Tome"},flags=0,spawns={[[{1,4566.1,419.45,34.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12351,kind="object",names={enUS="Dolanaar"},flags=0,spawns={[[{1,10374.6,743.24,1322.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12352,kind="object",names={enUS="Starbreeze Village"},flags=0,spawns={[[{1,10374.6,743.26,1321.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12353,kind="object",names={enUS="Shadowglen"},flags=0,spawns={[[{1,9955.03,659.75,1310.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12354,kind="object",names={enUS="Aldrassil"},flags=0,spawns={[[{1,9955.03,659.75,1309.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12355,kind="object",names={enUS="Starbreeze Village"},flags=0,spawns={[[{1,9954.96,659.81,1310.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12356,kind="object",names={enUS="Dolanaar"},flags=0,spawns={[[{1,9955.04,659.8,1310.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12357,kind="object",names={enUS="Darnassus"},flags=0,spawns={[[{1,9955.04,659.78,1309.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12358,kind="object",names={enUS="Starbreeze Village"},flags=0,spawns={[[{1,9891.84,919.78,1307.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12359,kind="object",names={enUS="Shadowglen"},flags=0,spawns={[[{1,9891.84,919.77,1306.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12360,kind="object",names={enUS="The Oracle Glade"},flags=0,spawns={[[{1,9891.9,919.85,1306.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12361,kind="object",names={enUS="Dolanaar"},flags=0,spawns={[[{1,9891.89,919.88,1307.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12362,kind="object",names={enUS="Aldrassil"},flags=0,spawns={[[{1,9891.83,919.75,1306.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12363,kind="object",names={enUS="Darnassus"},flags=0,spawns={[[{1,9891.89,919.88,1306.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12364,kind="object",names={enUS="Dolanaar"},flags=0,spawns={[[{1,10019.2,1825.5,1319.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12365,kind="object",names={enUS="The Oracle Glade"},flags=0,spawns={[[{1,10019.2,1825.55,1319.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12366,kind="object",names={enUS="Darnassus"},flags=0,spawns={[[{1,10019.2,1825.56,1319.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12654,kind="object",names={enUS="Mathystra Relic"},flags=0,spawns={[[{1,7319.75,-1041.32,35.47},{1,7284.45,-984.77,34.17},{1,7506.25,-1025.4,-9.88},{1,7274.62,-892.33,33.29},{1,7490.88,-887.41,16.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12665,kind="object",names={enUS="Cooking Table"},flags=0,spawns={[[{1,-563.02,-4217.51,41.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12666,kind="object",names={enUS="Twilight Tome"},flags=0,spawns={[[{1,4575.75,417.03,34.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12893,kind="object",names={enUS="Grove of the Ancients"},flags=0,spawns={[[{1,4982.94,218.76,38.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12894,kind="object",names={enUS="Ameth'Aran"},flags=0,spawns={[[{1,4983.03,218.75,38.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12895,kind="object",names={enUS="Ashenvale"},flags=0,spawns={[[{1,4982.93,218.84,38.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12896,kind="object",names={enUS="Auberdine"},flags=0,spawns={[[{1,4983.03,218.74,38.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12897,kind="object",names={enUS="Ameth'Aran"},flags=0,spawns={[[{1,5633.76,324.24,19.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12898,kind="object",names={enUS="Grove of the Ancients"},flags=0,spawns={[[{1,5633.67,324.35,19.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12899,kind="object",names={enUS="Ashenvale"},flags=0,spawns={[[{1,5633.67,324.35,19.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12900,kind="object",names={enUS="Bashal'Aran"},flags=0,spawns={[[{1,5633.85,324.27,19.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12901,kind="object",names={enUS="Auberdine"},flags=0,spawns={[[{1,5633.85,324.27,19.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12902,kind="object",names={enUS="Bashal'Aran"},flags=0,spawns={[[{1,6303.99,325.89,24.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12903,kind="object",names={enUS="Mathystra"},flags=0,spawns={[[{1,6303.99,325.89,23.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12904,kind="object",names={enUS="Ashenvale"},flags=0,spawns={[[{1,6303.93,326.03,24.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12907,kind="object",names={enUS="Mathystra"},flags=0,spawns={[[{1,6817.33,48.41,16.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12908,kind="object",names={enUS="Auberdine"},flags=0,spawns={[[{1,6817.33,48.56,16.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12909,kind="object",names={enUS="Bashal'Aran"},flags=0,spawns={[[{1,6817.28,48.54,16.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13348,kind="object",names={enUS="Darkshore"},flags=0,spawns={[[{1,3230.7,233.38,10.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13349,kind="object",names={enUS="Astranaar"},flags=0,spawns={[[{1,3230.65,233.42,10.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13350,kind="object",names={enUS="Astranaar"},flags=0,spawns={[[{1,2834.15,158.17,102.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13351,kind="object",names={enUS="Darkshore"},flags=0,spawns={[[{1,2834.15,158.12,102.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13352,kind="object",names={enUS="The Shrine of Aessina"},flags=0,spawns={[[{1,2834.15,158.17,102.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13353,kind="object",names={enUS="The Shrine of Aessina"},flags=0,spawns={[[{1,3230.65,233.42,9.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13354,kind="object",names={enUS="The Shrine of Aessina"},flags=0,spawns={[[{1,2797.61,-298.65,107.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13355,kind="object",names={enUS="Darkshore"},flags=0,spawns={[[{1,2797.62,-298.64,106.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13356,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,2667.99,-417.02,107.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13357,kind="object",names={enUS="Felwood"},flags=0,spawns={[[{1,2668.0,-417.04,106.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13358,kind="object",names={enUS="Azshara"},flags=0,spawns={[[{1,2668.04,-416.99,106.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13359,kind="object",names={enUS="Cat Figurine"},flags=0,spawns={[[{1,7388.81,-1064.92,38.51},{1,7312.25,-954.66,32.27},{1,7667.91,-994.12,35.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13360,kind="object",names={enUS="Mathystra Relic"},flags=0,spawns={[[{1,7240.45,-887.03,34.74},{1,7351.27,-772.62,7.95},{1,7378.4,-874.38,21.2},{1,7456.8,-868.26,1.34},{1,7483.87,-839.69,13.02},{1,7438.97,-1085.67,37.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13405,kind="object",names={enUS="Felwood"},flags=0,spawns={[[{1,2270.18,-1739.42,112.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13406,kind="object",names={enUS="Astranaar"},flags=0,spawns={[[{1,2270.15,-1739.35,112.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13407,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,2270.17,-1739.4,112.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13408,kind="object",names={enUS="Azshara"},flags=0,spawns={[[{1,2270.17,-1739.39,111.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13409,kind="object",names={enUS="Azshara"},flags=0,spawns={[[{1,1937.49,-2172.0,94.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13410,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,1937.48,-2171.9,94.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13411,kind="object",names={enUS="Felwood"},flags=0,spawns={[[{1,1937.5,-2171.93,94.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13412,kind="object",names={enUS="Astranaar"},flags=0,spawns={[[{1,1937.5,-2171.93,93.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13872,kind="object",names={enUS="Mathystra Relic"},flags=0,spawns={[[{1,7204.22,-859.88,41.36},{1,7384.89,-1008.86,31.51},{1,7502.27,-976.04,-9.84},{1,7299.35,-862.12,29.84},{1,7430.48,-864.88,3.55},{1,7525.01,-1073.16,36.73},{1,7471.83,-1072.76,34.76},{1,7586.5,-920.02,19.55},{1,7395.16,-1123.29,41.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13873,kind="object",names={enUS="Cat Figurine"},flags=0,spawns={[[{1,7395.53,-782.86,7.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13891,kind="object",names={enUS="Serpentbloom"},flags=0,spawns={[[{1,-651.43,-2350.74,20.85},{1,-542.54,-2247.05,43.36},{1,-611.49,-2189.51,50.52},{1,-598.61,-2130.15,50.86},{1,-566.24,-2327.57,26.32},{1,-717.18,-2105.74,65.75},{1,-599.77,-2044.96,57.17},{1,-790.11,-2090.43,75.38},{1,-695.57,-2347.81,19.97},{1,-577.17,-2250.14,40.01},{1,-564.22,-2206.49,49.08},{1,-733.29,-2059.56,69.56},{1,-672.65,-2006.37,64.68},{1,-705.33,-2249.4,16.44},{1,-674.61,-2202.58,25.47},{43,-382.75,-100.2,-64.46},{43,-111.87,-38.75,-28.45},{43,-360.63,43.28,-100.91},{43,3.28,411.87,-65.94},{43,45.95,275.33,-89.1},{43,-293.32,-319.38,-68.23},{43,-164.13,-337.61,-68.92},{43,48.04,-165.49,-81.72},{43,-36.3,-281.64,-66.58},{43,-94.13,-264.68,-55.59},{43,-169.72,-224.06,-55.66},{43,-0.31,-42.18,-65.02},{43,-232.34,-148.22,-62.75},{43,-147.21,-146.16,-66.95},{43,-178.29,-101.69,-65.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13949,kind="object",names={enUS="Pitted Iron Chest"},flags=0,spawns={[[{48,-330.54,212.01,-69.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13965,kind="object",names={enUS="Factory Door"},flags=0,spawns={[[{36,-191.41,-457.45,54.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=15068,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-2265.87,-307.14,-9.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=15069,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-2386.13,-390.92,-3.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16393,kind="object",names={enUS="Ancient Flame"},flags=0,spawns={[[{1,5633.84,166.19,32.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16394,kind="object",names={enUS="Ancient Flame"},flags=0,spawns={[[{1,5633.83,166.26,34.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16396,kind="object",names={enUS="Moonbrook"},flags=0,spawns={[[{0,-9979.23,1007.14,31.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16397,kind="object",names={enUS="Iron Clad Door"},flags=0,spawns={[[{36,-100.5,-668.77,7.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16398,kind="object",names={enUS="Defias Cannon"},flags=0,spawns={[[{36,-107.56,-659.67,7.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16399,kind="object",names={enUS="Foundry Door"},flags=0,spawns={[[{36,-168.51,-579.86,19.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16400,kind="object",names={enUS="Mast Room Door"},flags=0,spawns={[[{36,-290.29,-536.96,49.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17153,kind="object",names={enUS="Heavy Door"},flags=0,spawns={[[{36,-262.71,-482.36,49.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17154,kind="object",names={enUS="Heavy Door"},flags=0,spawns={[[{36,-242.97,-578.56,51.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17155,kind="object",names={enUS="Defias Gunpowder"},flags=0,spawns={[[{36,-106.41,-617.28,13.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17156,kind="object",names={enUS="Door Lever"},flags=0,spawns={[[{0,-6039.81,-2489.11,311.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17157,kind="object",names={enUS="Door Lever"},flags=0,spawns={[[{0,-6350.34,-2079.46,244.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17182,kind="object",names={enUS="Buzzbox 827"},flags=0,spawns={[[{1,6313.35,541.66,13.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17183,kind="object",names={enUS="Buzzbox 411"},flags=0,spawns={[[{1,7083.71,193.24,0.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17184,kind="object",names={enUS="Buzzbox 323"},flags=0,spawns={[[{1,7260.43,-417.56,26.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17185,kind="object",names={enUS="Buzzbox 525"},flags=0,spawns={[[{1,4815.38,230.72,49.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17188,kind="object",names={enUS="The Lay of Ameth'Aran"},flags=0,spawns={[[{1,5771.17,105.76,35.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17189,kind="object",names={enUS="The Fall of Ameth'Aran"},flags=0,spawns={[[{1,5576.07,147.81,28.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17190,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,-1981.14,442.02,133.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17191,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,-1978.85,443.6,133.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17249,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8608.17,375.81,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17250,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8954.27,1008.3,122.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17251,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8956.6,1008.58,122.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17252,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8617.62,394.26,102.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17253,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9076.53,836.78,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17254,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9070.64,831.41,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17255,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8618.09,391.59,102.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17256,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9075.87,839.09,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17257,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9084.21,822.61,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17258,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8596.63,383.5,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17259,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8861.44,854.28,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17260,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8858.79,851.65,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17261,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8909.32,614.13,99.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17262,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8907.33,615.29,99.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17263,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8918.03,635.64,99.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17264,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8920.27,634.51,99.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17265,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8931.5,628.36,99.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17266,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8612.39,371.32,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17267,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8933.21,627.35,99.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17268,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8920.59,607.74,99.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17269,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8922.39,606.78,99.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17270,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8938.35,1005.09,122.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17271,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8939.65,1006.7,122.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17272,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8942.29,1006.78,122.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17273,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8942.79,1004.3,122.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17274,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8605.59,375.39,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17275,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8614.85,371.6,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17276,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8608.41,373.17,110.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17277,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8941.54,1002.57,122.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17278,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8939.07,1002.53,122.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17279,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8953.95,1010.44,122.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17280,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8956.34,1010.81,122.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17281,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8613.99,389.68,102.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17282,kind="object",names={enUS="Plant Bundle"},flags=0,spawns={[[{1,3722.3,-37.07,-2.38},{1,3866.55,-83.86,6.67},{1,3692.97,-55.56,-1.3},{1,3769.16,-149.36,2.34},{1,3801.19,-165.12,1.0},{1,3797.38,-67.86,4.67},{1,3729.87,-157.55,6.13},{1,3763.18,-68.08,-0.76},{1,3837.68,-155.8,0.38},{1,3853.51,-252.53,7.92},{1,3822.99,-207.99,3.26},{1,3791.12,-137.19,0.58},{1,3782.52,-177.97,4.07},{1,3838.51,-111.63,1.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17284,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,3470.87,848.71,5.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17783,kind="object",names={enUS="Ancient Statuette"},flags=0,spawns={[[{1,3879.52,880.97,0.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18033,kind="object",names={enUS="Mulgore"},flags=0,spawns={[[{1,-2348.22,-1910.58,98.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18034,kind="object",names={enUS="The Crossroads"},flags=0,spawns={[[{1,-2348.0,-1913.21,98.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18035,kind="object",names={enUS="Tribal Fire"},flags=0,spawns={[[{1,-2240.59,-401.03,-9.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18036,kind="object",names={enUS="Bottle of Disease"},flags=0,spawns={[[{1,1908.14,-2643.02,83.67},{1,1909.85,-2642.83,84.22},{1,1896.83,-2641.82,83.88},{1,1913.1,-2640.38,83.09},{1,1898.27,-2642.36,83.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18043,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,220.98,-2606.29,160.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18045,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-26.28,-2465.58,122.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18046,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-28.41,-2806.42,122.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18063,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-200.95,-3908.78,215.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18064,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-219.45,-3975.78,195.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18065,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-216.87,-4046.03,173.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18066,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-275.1,-3908.01,215.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18067,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-275.0,-4018.38,174.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18068,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-350.38,-4215.59,152.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18069,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-392.79,-3803.21,238.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18070,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-374.33,-4057.11,174.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18071,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-414.07,-4018.49,195.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18072,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-404.46,-4195.62,174.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18073,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-466.48,-4189.62,195.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18074,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-528.59,-4181.07,215.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18075,kind="object",names={enUS="Cooking Table"},flags=0,spawns={[[{1,315.73,-4666.47,16.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18076,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,317.67,-4671.1,16.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18077,kind="object",names={enUS="Smoking Rack"},flags=0,spawns={[[{1,-782.76,-4903.25,19.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18079,kind="object",names={enUS="Bubbling Cauldron"},flags=0,spawns={[[{1,313.72,-4661.79,16.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18083,kind="object",names={enUS="Bubbling Cauldron"},flags=0,spawns={[[{1,-557.68,-4219.21,41.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18084,kind="object",names={enUS="Bubbling Cauldron"},flags=0,spawns={[[{1,-1265.08,-5510.95,5.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18085,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,869.4,-4186.35,-13.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18087,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-6235.4,-3854.96,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18089,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10464.0,-812.86,51.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18090,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10640.4,-889.79,49.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18340,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,-5049.23,-2679.08,319.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18341,kind="object",names={enUS="Bubbling Cauldron"},flags=0,spawns={[[{0,-5275.48,-2706.69,342.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18342,kind="object",names={enUS="Boiling Cauldron"},flags=0,spawns={[[{0,-4840.23,-4040.98,315.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18343,kind="object",names={enUS="Cooking Fire"},flags=0,spawns={[[{0,-4866.01,-4041.11,314.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18344,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-4941.19,-4029.23,301.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18345,kind="object",names={enUS="Bubbling Cauldron"},flags=0,spawns={[[{0,-6039.7,-2985.6,401.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18596,kind="object",names={enUS="Crackling Campfire"},flags=0,spawns={[[{1,1791.6,-1234.65,149.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18603,kind="object",names={enUS="Ancient Statuette"},flags=0,spawns={[[{1,3471.96,847.07,5.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18643,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,2208.02,-1421.51,90.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18644,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,2218.27,-1537.09,88.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18645,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,2247.52,-1565.23,87.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18895,kind="object",names={enUS="Courtyard Door"},flags=0,spawns={[[{33,-242.58,2159.05,90.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18899,kind="object",names={enUS="Lever"},flags=0,spawns={[[{33,-113.76,2165.08,157.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18900,kind="object",names={enUS="Lever"},flags=0,spawns={[[{33,-252.7,2114.22,82.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18901,kind="object",names={enUS="Lever"},flags=0,spawns={[[{33,-249.22,2123.1,82.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18930,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-903.61,-2931.61,91.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18934,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{33,-251.24,2116.38,81.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18935,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{33,-244.14,2134.41,81.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18936,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{33,-247.76,2125.23,81.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18971,kind="object",names={enUS="Arugal's Lair"},flags=0,spawns={[[{33,-118.11,2161.86,155.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18972,kind="object",names={enUS="Sorcerer's Gate"},flags=0,spawns={[[{33,-129.03,2166.16,129.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18973,kind="object",names={enUS="Arugal's Focus"},flags=0,spawns={[[{33,-146.39,2173.0,150.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19015,kind="object",names={enUS="Elune's Tear"},flags=0,spawns={[[{1,2908.22,-972.49,201.76},{1,2906.27,-966.66,201.54},{1,2894.13,-959.72,199.57},{1,2883.09,-956.49,197.73},{1,2869.01,-972.12,197.03},{1,2869.9,-986.37,196.67},{1,2905.43,-987.23,199.08},{1,2882.52,-993.01,197.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19016,kind="object",names={enUS="Stardust Covered Bush"},flags=0,spawns={[[{1,2036.25,-209.53,98.66},{1,2073.01,-232.02,97.13},{1,2060.09,-221.89,97.06},{1,2113.95,-257.08,97.49},{1,2042.3,-192.18,97.07},{1,2072.58,-270.35,94.02},{1,2034.09,-227.39,96.37},{1,2089.97,-218.55,97.06},{1,2100.94,-178.59,96.82},{1,2045.81,-197.15,97.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19017,kind="object",names={enUS="Giant Clam"},flags=0,spawns={[[{1,-1725.04,-3959.15,-7.28},{1,-1795.0,-3811.41,-5.59},{1,-1811.82,-3876.19,-6.81},{1,-1898.69,-3837.65,-13.91},{1,-2158.09,-3927.81,-12.53},{1,-1383.11,-4079.08,-29.28},{1,-2049.98,-3822.86,-8.51},{0,-10280.3,2274.59,-38.41},{0,-10676.5,2242.93,-22.26},{0,-11583.1,1775.77,-20.02},{0,-10993.4,2237.13,-26.13},{0,-9489.83,1377.83,-20.17},{0,-11485.0,2019.67,-24.08},{1,-1127.55,-3949.3,-64.38},{1,-1186.6,-4108.33,-82.84},{1,-1240.06,-3986.87,-14.94},{1,-1480.74,-4023.45,-11.22},{1,-1612.91,-4012.49,-2.8},{1,-1126.61,-3861.84,-26.53},{1,-1085.12,-4114.9,-67.65},{1,-967.79,-3883.59,-65.07},{1,-922.27,-4008.96,-55.82},{1,5811.37,1006.28,-37.15},{1,4336.19,1274.6,-49.5},{1,4481.62,1134.2,-44.25},{1,4482.54,899.81,-2.97},{1,4545.3,825.71,-4.14},{1,4699.86,957.88,-14.32},{1,4890.71,867.02,-10.47},{1,5066.94,883.78,-33.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19018,kind="object",names={enUS="Giant Clam"},flags=0,spawns={[[{48,-770.51,-189.07,-48.81},{48,-790.22,-176.53,-45.17},{48,-760.68,-155.53,-51.51},{48,-781.43,-165.56,-47.91},{48,-741.05,-152.38,-56.76},{48,-734.43,-96.03,-36.96},{48,-732.47,-67.33,-38.44},{48,-730.43,-31.51,-41.47},{48,-807.62,-120.47,-37.31},{48,-784.33,-82.74,-43.05},{48,-766.49,-62.31,-44.0},{48,-710.16,-49.47,-41.6},{48,-727.02,-118.42,-37.01},{48,-700.2,-100.68,-35.68},{48,-753.17,-21.33,-37.5},{48,-354.93,308.11,-69.82},{48,-450.11,130.31,-71.38},{48,-346.63,291.61,-70.79},{48,-368.94,256.86,-71.79},{48,-308.6,198.45,-65.1},{48,-345.41,222.05,-67.92},{48,-359.86,279.13,-77.02},{48,-489.73,144.38,-72.41},{48,-526.05,149.89,-79.71},{48,-410.67,348.69,-71.74},{48,-405.57,319.07,-68.08},{48,-400.43,279.81,-71.14},{48,-472.57,130.78,-72.33},{48,-302.45,48.79,-67.43},{48,-348.72,-34.5,-68.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19019,kind="object",names={enUS="Box of Assorted Parts"},flags=0,spawns={[[{0,-10543.9,2119.12,0.08},{0,-9750.41,1811.15,0.34},{0,-11098.1,2090.4,-0.06},{0,-10036.0,1945.72,0.04},{1,1367.9,-3651.88,97.26},{1,1332.44,-3449.7,95.16},{1,1326.78,-3639.1,91.74},{1,1294.64,-3592.48,91.9},{0,-10949.5,1572.38,46.98},{0,-10981.8,1477.53,50.61},{0,-11013.9,1528.84,43.77},{0,-11059.0,1445.25,43.32},{36,-43.05,-691.14,4.21},{36,-209.95,-595.73,20.98},{36,-185.02,-692.19,8.82},{36,-200.77,-574.16,20.98},{36,-123.42,-706.0,8.44},{36,-236.25,-560.5,19.31},{36,-141.93,-770.3,2.45},{36,-170.77,-588.51,19.33},{36,-214.7,-545.26,19.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19020,kind="object",names={enUS="Box of Assorted Parts"},flags=0,spawns={[[{1,-4125.63,-2222.27,50.18},{1,-4075.15,-2302.65,125.64},{90,-527.6,-134.66,-152.5},{90,-466.2,104.8,-150.11},{90,-541.04,15.71,-179.73},{90,-472.19,509.81,-230.6},{1,-4163.62,-2197.79,50.18},{1,-4111.56,-2305.06,125.46},{1,-4144.57,-2178.27,50.4},{1,-4168.89,-2187.92,50.23},{1,-4187.06,-2192.49,50.19},{1,-4071.55,-2166.92,50.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19022,kind="object",names={enUS="Worn Chest"},flags=0,spawns={[[{1,3312.35,-1438.02,176.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19024,kind="object",names={enUS="Hidden Shrine"},flags=0,spawns={[[{1,2781.92,-1549.56,261.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19025,kind="object",names={enUS="Ancient Inscription"},flags=0,spawns={[[{1,3150.38,-1200.59,216.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19027,kind="object",names={enUS="Tome of Mel'Thandris"},flags=0,spawns={[[{1,3168.89,-1211.61,216.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19028,kind="object",names={enUS="Scarlet Watch Post"},flags=0,spawns={[[{0,2654.7,-633.42,108.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19030,kind="object",names={enUS="Mound of Dirt"},flags=0,spawns={[[{0,-11141.2,-1151.89,43.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19033,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-1795.64,-18.64,-8.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19283,kind="object",names={enUS="Compendium of the Fallen"},flags=0,spawns={[[{189,277.48,-425.39,20.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19284,kind="object",names={enUS="Mythology of the Titans"},flags=0,spawns={[[{189,281.39,-352.26,20.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19463,kind="object",names={enUS="Cliffspring Falls Cave Mouth"},flags=0,spawns={[[{1,6878.81,-655.54,84.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19464,kind="object",names={enUS="Dreadmist Peak Pool"},flags=0,spawns={[[{1,336.56,-2281.51,239.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19534,kind="object",names={enUS="Anton's Letter of Commendation"},flags=0,spawns={[[{0,-848.56,-576.39,19.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19536,kind="object",names={enUS="Crackling Campfire"},flags=0,spawns={[[{1,4687.8,-5392.43,112.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19538,kind="object",names={enUS="World Tree Portal"},flags=0,spawns={[[{1,2780.11,-1552.79,266.25},{1,2779.46,-1552.08,265.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19539,kind="object",names={enUS="Grinding Wheel"},flags=0,spawns={[[{1,2781.14,-1553.91,267.74},{1,2779.82,-1552.47,263.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19540,kind="object",names={enUS="Orc Manacle"},flags=0,spawns={[[{1,2782.03,-1554.47,267.0},{1,2780.24,-1552.93,264.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19541,kind="object",names={enUS="Deepmoss Eggs"},flags=0,spawns={[[{1,456.92,677.47,78.43},{1,1498.51,-566.27,61.44},{1,1597.57,767.38,132.16},{1,962.66,85.6,20.78},{1,1436.58,-79.0,22.02},{1,1297.68,313.88,25.5},{1,1139.26,-545.7,7.49},{1,1524.91,1054.84,147.48},{1,896.03,336.88,22.96},{1,1402.17,853.09,147.0},{1,1365.57,-418.83,19.88},{1,1069.0,247.82,19.58},{1,1524.46,604.21,145.68},{1,587.42,559.3,85.51},{1,1525.06,-389.07,32.09},{1,1257.89,-615.09,24.67},{1,1400.5,-208.66,9.52},{1,809.26,234.27,23.88},{1,1241.14,-480.33,12.39},{1,919.0,200.07,27.68},{1,1400.6,278.44,15.63},{1,602.86,660.72,79.69},{1,1495.26,-482.56,38.56},{1,1469.62,896.44,135.36},{1,989.75,166.38,22.71},{1,496.88,617.08,70.76},{1,1331.13,250.06,13.3},{1,983.02,238.11,22.92},{1,1167.74,-482.09,11.83},{1,1421.24,-458.84,24.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19542,kind="object",names={enUS="Deepmoss Eggs"},flags=0,spawns={[[{1,456.92,677.47,78.43},{1,1498.51,-566.27,61.44},{1,1597.57,767.38,132.16},{1,962.66,85.6,20.78},{1,1436.58,-79.0,22.02},{1,1297.68,313.88,25.5},{1,1139.26,-545.7,7.49},{1,1524.91,1054.84,147.48},{1,896.03,336.88,22.96},{1,1402.17,853.09,147.0},{1,1365.57,-418.83,19.88},{1,1069.0,247.82,19.58},{1,1524.46,604.21,145.68},{1,587.42,559.3,85.51},{1,1525.06,-389.07,32.09},{1,1257.89,-615.09,24.67},{1,1400.5,-208.66,9.52},{1,809.26,234.27,23.88},{1,1241.14,-480.33,12.39},{1,919.0,200.07,27.68},{1,1400.6,278.44,15.63},{1,602.86,660.72,79.69},{1,1495.26,-482.56,38.56},{1,1469.62,896.44,135.36},{1,989.75,166.38,22.71},{1,496.88,617.08,70.76},{1,1331.13,250.06,13.3},{1,983.02,238.11,22.92},{1,1167.74,-482.09,11.83},{1,1421.24,-458.84,24.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19543,kind="object",names={enUS="Deepmoss Eggs trap"},flags=0,spawns={[[{1,1069.0,247.82,19.58},{1,1139.26,-545.7,7.49},{1,1597.57,767.38,132.16},{1,1425.79,-197.04,20.33},{1,1297.68,313.88,25.5},{1,1402.17,853.09,147.0},{1,862.68,209.65,27.71},{1,1524.46,604.21,145.68},{1,1503.16,1011.93,142.6},{1,989.75,166.38,22.71},{1,1525.06,-389.07,32.09},{1,1498.51,-566.27,61.44},{1,543.95,595.89,74.17},{1,524.56,580.35,90.99},{1,456.92,677.47,78.43},{1,544.57,667.32,78.87},{1,962.66,85.6,20.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19544,kind="object",names={enUS="Jin'Zil's Smoke"},flags=0,spawns={[[{1,-274.04,-396.3,18.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19545,kind="object",names={enUS="The Oracle Glade"},flags=0,spawns={[[{1,9988.92,1958.52,1326.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19546,kind="object",names={enUS="Dolanaar"},flags=0,spawns={[[{1,9988.91,1958.51,1325.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19547,kind="object",names={enUS="Venture Co. Explosives Wagon"},flags=0,spawns={[[{1,1169.03,49.43,-0.83},{1,1432.74,49.07,21.73},{1,1268.82,-300.33,6.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19548,kind="object",names={enUS="Eye of Azora"},flags=0,spawns={[[{0,-9552.76,-719.37,99.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19549,kind="object",names={enUS="Shadowglen Moonwell"},flags=0,spawns={[[{1,10709.6,762.34,1320.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19550,kind="object",names={enUS="Starbreeze Village Moonwell"},flags=0,spawns={[[{1,9859.68,587.28,1299.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19551,kind="object",names={enUS="Pools of Arlithrien Moonwell"},flags=0,spawns={[[{1,9554.56,1655.09,1297.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19552,kind="object",names={enUS="Oracle Glade Moonwell"},flags=0,spawns={[[{1,10675.3,1857.27,1323.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19553,kind="object",names={enUS="Greatwood Vale"},flags=0,spawns={[[{1,-247.69,-990.2,18.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19554,kind="object",names={enUS="Stonetalon Peak"},flags=0,spawns={[[{1,-247.79,-990.7,16.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19555,kind="object",names={enUS="Windshear Crag"},flags=0,spawns={[[{1,-247.69,-990.17,17.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19556,kind="object",names={enUS="The Charred Vale"},flags=0,spawns={[[{1,-247.62,-990.05,17.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19557,kind="object",names={enUS="Welcome"},flags=0,spawns={[[{1,-249.25,-992.1,16.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19558,kind="object",names={enUS="Windshear Crag"},flags=0,spawns={[[{1,92.31,-55.58,22.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19559,kind="object",names={enUS="Sun Rock Retreat"},flags=0,spawns={[[{1,92.33,-55.55,21.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19560,kind="object",names={enUS="Stonetalon Peak"},flags=0,spawns={[[{1,92.44,-55.48,21.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19561,kind="object",names={enUS="Greatwood Vale"},flags=0,spawns={[[{1,92.59,-56.89,19.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19562,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,92.13,-57.33,19.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19563,kind="object",names={enUS="Windshear Crag"},flags=0,spawns={[[{1,603.94,326.39,47.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19564,kind="object",names={enUS="Greatwood Vale"},flags=0,spawns={[[{1,603.02,325.88,46.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19565,kind="object",names={enUS="Sun Rock Retreat"},flags=0,spawns={[[{1,602.86,327.27,45.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19566,kind="object",names={enUS="Desolace"},flags=0,spawns={[[{1,602.78,327.07,44.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19567,kind="object",names={enUS="Stonetalon Peak"},flags=0,spawns={[[{1,602.77,327.7,44.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19568,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,603.36,325.84,46.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19569,kind="object",names={enUS="End of Venture Co. Lands"},flags=0,spawns={[[{1,633.42,359.59,52.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19570,kind="object",names={enUS="DANGER!"},flags=0,spawns={[[{1,633.26,359.9,51.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19571,kind="object",names={enUS="KEEP OUT!"},flags=0,spawns={[[{1,633.12,359.46,50.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19572,kind="object",names={enUS="Desolace"},flags=0,spawns={[[{1,1576.59,1026.5,137.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19573,kind="object",names={enUS="Stonetalon Peak"},flags=0,spawns={[[{1,1576.64,1026.36,137.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19574,kind="object",names={enUS="Windshear Crag"},flags=0,spawns={[[{1,1576.49,1026.46,137.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19575,kind="object",names={enUS="Greatwood Vale"},flags=0,spawns={[[{1,1576.49,1026.45,137.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19576,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,1576.5,1026.46,136.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19577,kind="object",names={enUS="The Charred Vale"},flags=0,spawns={[[{1,1576.05,1027.92,138.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19578,kind="object",names={enUS="Windshear Crag"},flags=0,spawns={[[{1,2397.4,1168.34,311.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19579,kind="object",names={enUS="Desolace"},flags=0,spawns={[[{1,2397.41,1168.34,311.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19580,kind="object",names={enUS="Greatwood Vale"},flags=0,spawns={[[{1,2397.39,1168.35,310.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19581,kind="object",names={enUS="Stonetalon Peak"},flags=0,spawns={[[{1,2397.48,1168.49,311.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19583,kind="object",names={enUS="Sun Rock Retreat"},flags=0,spawns={[[{1,101.52,-244.56,8.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19585,kind="object",names={enUS="Venture Co. Stonetalon Mtns. Project"},flags=0,spawns={[[{1,-248.93,-992.05,15.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19590,kind="object",names={enUS="Venture Co. Wagon Trap"},flags=0,spawns={[[{1,1048.91,-440.57,4.02},{1,1168.98,49.81,-3.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19591,kind="object",names={enUS="Venture Co. Wagon (Blue)"},flags=0,spawns={[[{1,1166.8,51.13,-0.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19592,kind="object",names={enUS="NG-5 Explosives (Red)"},flags=0,spawns={[[{1,1049.03,-442.1,4.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19594,kind="object",names={enUS="Venture Co. Copter Pad"},flags=0,spawns={[[{1,1435.89,-2.29,23.43},{1,1435.6,-2.2,37.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19595,kind="object",names={enUS="Gatekeeper's Hold"},flags=0,spawns={[[{1,2415.62,1785.69,393.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19596,kind="object",names={enUS="Sleepers' Cache"},flags=0,spawns={[[{1,2546.77,1998.05,347.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19597,kind="object",names={enUS="Druids' Cache"},flags=0,spawns={[[{1,2400.82,1802.94,360.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19598,kind="object",names={enUS="Barrow Cache"},flags=0,spawns={[[{1,2466.91,1880.6,363.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19599,kind="object",names={enUS="Talon Den Hoard"},flags=0,spawns={[[{1,2562.67,1947.02,347.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19600,kind="object",names={enUS="Venture Co. Wagon (Red)"},flags=0,spawns={[[{1,1049.96,-442.42,3.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19601,kind="object",names={enUS="NG-5 Explosives (Blue)"},flags=0,spawns={[[{1,1168.32,50.78,0.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19602,kind="object",names={enUS="Venture Co. Engineering Plans"},flags=0,spawns={[[{1,1245.09,18.26,-4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19603,kind="object",names={enUS="Venture Co. Documents"},flags=0,spawns={[[{1,985.85,-390.18,9.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19839,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-4731.76,-1811.68,-43.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19840,kind="object",names={enUS="Freewind Post"},flags=0,spawns={[[{1,-4734.31,-1810.87,-43.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19841,kind="object",names={enUS="The Shimmering Flats"},flags=0,spawns={[[{1,-4734.33,-1810.85,-44.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19842,kind="object",names={enUS="Feralas"},flags=0,spawns={[[{1,-4971.38,-1716.99,-59.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19843,kind="object",names={enUS="Freewind Post"},flags=0,spawns={[[{1,-4973.21,-1719.14,-59.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19844,kind="object",names={enUS="The Great Lift"},flags=0,spawns={[[{1,-4971.3,-1718.92,-59.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19845,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-4971.33,-1718.9,-60.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19846,kind="object",names={enUS="The Shimmering Flats"},flags=0,spawns={[[{1,-4973.23,-1719.17,-60.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19847,kind="object",names={enUS="Thalanaar"},flags=0,spawns={[[{1,-4971.37,-1714.06,-61.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19848,kind="object",names={enUS="Freewind Post"},flags=0,spawns={[[{1,-5342.75,-2338.28,-44.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19849,kind="object",names={enUS="The Shimmering Flats"},flags=0,spawns={[[{1,-5341.05,-2339.33,-44.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19850,kind="object",names={enUS="Tanaris"},flags=0,spawns={[[{1,-5341.03,-2339.36,-45.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19851,kind="object",names={enUS="The Great Lift"},flags=0,spawns={[[{1,-5341.59,-2336.64,-44.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19852,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-5341.58,-2336.67,-45.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19853,kind="object",names={enUS="Freewind Post"},flags=0,spawns={[[{1,-5643.92,-3489.95,-54.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19854,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-5643.93,-3489.95,-55.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19855,kind="object",names={enUS="Tanaris"},flags=0,spawns={[[{1,-5645.22,-3492.39,-54.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19856,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-4389.27,-875.88,-57.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19857,kind="object",names={enUS="The Shimmering Flats"},flags=0,spawns={[[{1,-4389.27,-875.87,-58.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19858,kind="object",names={enUS="Thalanaar"},flags=0,spawns={[[{1,-4389.35,-875.72,-57.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19859,kind="object",names={enUS="Feralas"},flags=0,spawns={[[{1,-4389.22,-875.85,-57.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19861,kind="object",names={enUS="Henrig Lonebrow's Journal"},flags=0,spawns={[[{1,-4680.84,-1785.27,-41.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19862,kind="object",names={enUS="Glowing Soulgem"},flags=0,spawns={[[{1,3184.06,190.81,4.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19863,kind="object",names={enUS="Maestra's Post"},flags=0,spawns={[[{1,3230.68,233.38,10.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19868,kind="object",names={enUS="Rocket Car Rubble"},flags=0,spawns={[[{1,-6151.0,-4225.0,-58.75},{1,-5642.04,-3523.45,-58.49},{1,-6315.38,-3584.66,-58.75},{1,-6581.3,-3983.66,-58.75},{1,-5617.07,-3981.65,-58.75},{1,-5980.43,-3654.72,-58.75},{1,-5890.01,-4314.93,-58.75},{1,-5548.86,-3750.82,-58.75},{1,-6436.92,-3811.53,-58.75},{1,-6343.72,-4323.64,-57.91},{1,-5761.04,-3687.94,-58.75},{1,-5819.38,-3514.21,-58.36},{1,-6151.79,-3616.54,-58.75},{1,-5770.62,-4201.37,-60.1},{1,-6592.22,-3791.08,-58.75},{1,-6508.61,-4118.54,-58.64},{1,-6020.15,-4256.3,-58.75},{1,-6221.4,-4334.12,-58.75},{1,-6472.0,-3925.88,-58.75},{1,-5584.51,-3880.64,-58.75},{1,-5661.89,-3664.85,-60.38},{1,-6224.45,-3541.54,-58.75},{1,-5700.76,-3933.39,-60.15},{1,-6077.33,-3557.8,-58.75},{1,-6605.92,-3882.93,-58.52},{1,-5910.95,-3523.16,-58.74},{1,-6496.94,-4018.07,-58.75},{1,-5731.72,-3522.13,-58.54},{1,-5807.53,-3616.33,-59.84},{1,-6517.26,-3784.58,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19869,kind="object",names={enUS="Rocket Car Rubble"},flags=0,spawns={[[{1,-6151.0,-4225.0,-58.75},{1,-5642.04,-3523.45,-58.49},{1,-6315.38,-3584.66,-58.75},{1,-6581.3,-3983.66,-58.75},{1,-5617.07,-3981.65,-58.75},{1,-5980.43,-3654.72,-58.75},{1,-5890.01,-4314.93,-58.75},{1,-5548.86,-3750.82,-58.75},{1,-6436.92,-3811.53,-58.75},{1,-6343.72,-4323.64,-57.91},{1,-5761.04,-3687.94,-58.75},{1,-5819.38,-3514.21,-58.36},{1,-6151.79,-3616.54,-58.75},{1,-5770.62,-4201.37,-60.1},{1,-6592.22,-3791.08,-58.75},{1,-6508.61,-4118.54,-58.64},{1,-6020.15,-4256.3,-58.75},{1,-6221.4,-4334.12,-58.75},{1,-6472.0,-3925.88,-58.75},{1,-5584.51,-3880.64,-58.75},{1,-5661.89,-3664.85,-60.38},{1,-6224.45,-3541.54,-58.75},{1,-5700.76,-3933.39,-60.15},{1,-6077.33,-3557.8,-58.75},{1,-6605.92,-3882.93,-58.52},{1,-5910.95,-3523.16,-58.74},{1,-6496.94,-4018.07,-58.75},{1,-5731.72,-3522.13,-58.54},{1,-5807.53,-3616.33,-59.84},{1,-6517.26,-3784.58,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19870,kind="object",names={enUS="Rocket Car Rubble"},flags=0,spawns={[[{1,-6151.0,-4225.0,-58.75},{1,-5642.04,-3523.45,-58.49},{1,-6315.38,-3584.66,-58.75},{1,-6581.3,-3983.66,-58.75},{1,-5617.07,-3981.65,-58.75},{1,-5980.43,-3654.72,-58.75},{1,-5890.01,-4314.93,-58.75},{1,-5548.86,-3750.82,-58.75},{1,-6436.92,-3811.53,-58.75},{1,-6343.72,-4323.64,-57.91},{1,-5761.04,-3687.94,-58.75},{1,-5819.38,-3514.21,-58.36},{1,-6151.79,-3616.54,-58.75},{1,-5770.62,-4201.37,-60.1},{1,-6592.22,-3791.08,-58.75},{1,-6508.61,-4118.54,-58.64},{1,-6020.15,-4256.3,-58.75},{1,-6221.4,-4334.12,-58.75},{1,-6472.0,-3925.88,-58.75},{1,-5584.51,-3880.64,-58.75},{1,-5661.89,-3664.85,-60.38},{1,-6224.45,-3541.54,-58.75},{1,-5700.76,-3933.39,-60.15},{1,-6077.33,-3557.8,-58.75},{1,-6605.92,-3882.93,-58.52},{1,-5910.95,-3523.16,-58.74},{1,-6496.94,-4018.07,-58.75},{1,-5731.72,-3522.13,-58.54},{1,-5807.53,-3616.33,-59.84},{1,-6517.26,-3784.58,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19871,kind="object",names={enUS="Rocket Car Rubble"},flags=0,spawns={[[{1,-6151.0,-4225.0,-58.75},{1,-5642.04,-3523.45,-58.49},{1,-6315.38,-3584.66,-58.75},{1,-6581.3,-3983.66,-58.75},{1,-5617.07,-3981.65,-58.75},{1,-5980.43,-3654.72,-58.75},{1,-5890.01,-4314.93,-58.75},{1,-5548.86,-3750.82,-58.75},{1,-6436.92,-3811.53,-58.75},{1,-6343.72,-4323.64,-57.91},{1,-5761.04,-3687.94,-58.75},{1,-5819.38,-3514.21,-58.36},{1,-6151.79,-3616.54,-58.75},{1,-5770.62,-4201.37,-60.1},{1,-6592.22,-3791.08,-58.75},{1,-6508.61,-4118.54,-58.64},{1,-6020.15,-4256.3,-58.75},{1,-6221.4,-4334.12,-58.75},{1,-6472.0,-3925.88,-58.75},{1,-5584.51,-3880.64,-58.75},{1,-5661.89,-3664.85,-60.38},{1,-6224.45,-3541.54,-58.75},{1,-5700.76,-3933.39,-60.15},{1,-6077.33,-3557.8,-58.75},{1,-6605.92,-3882.93,-58.52},{1,-5910.95,-3523.16,-58.74},{1,-6496.94,-4018.07,-58.75},{1,-5731.72,-3522.13,-58.54},{1,-5807.53,-3616.33,-59.84},{1,-6517.26,-3784.58,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19872,kind="object",names={enUS="Rocket Car Rubble"},flags=0,spawns={[[{1,-6151.0,-4225.0,-58.75},{1,-5642.04,-3523.45,-58.49},{1,-6315.38,-3584.66,-58.75},{1,-6581.3,-3983.66,-58.75},{1,-5617.07,-3981.65,-58.75},{1,-5980.43,-3654.72,-58.75},{1,-5890.01,-4314.93,-58.75},{1,-5548.86,-3750.82,-58.75},{1,-6436.92,-3811.53,-58.75},{1,-6343.72,-4323.64,-57.91},{1,-5761.04,-3687.94,-58.75},{1,-5819.38,-3514.21,-58.36},{1,-6151.79,-3616.54,-58.75},{1,-5770.62,-4201.37,-60.1},{1,-6592.22,-3791.08,-58.75},{1,-6508.61,-4118.54,-58.64},{1,-6020.15,-4256.3,-58.75},{1,-6221.4,-4334.12,-58.75},{1,-6472.0,-3925.88,-58.75},{1,-5584.51,-3880.64,-58.75},{1,-5661.89,-3664.85,-60.38},{1,-6224.45,-3541.54,-58.75},{1,-5700.76,-3933.39,-60.15},{1,-6077.33,-3557.8,-58.75},{1,-6605.92,-3882.93,-58.52},{1,-5910.95,-3523.16,-58.74},{1,-6496.94,-4018.07,-58.75},{1,-5731.72,-3522.13,-58.54},{1,-5807.53,-3616.33,-59.84},{1,-6517.26,-3784.58,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19873,kind="object",names={enUS="Rocket Car Rubble"},flags=0,spawns={[[{1,-6151.0,-4225.0,-58.75},{1,-5642.04,-3523.45,-58.49},{1,-6315.38,-3584.66,-58.75},{1,-6581.3,-3983.66,-58.75},{1,-5617.07,-3981.65,-58.75},{1,-5980.43,-3654.72,-58.75},{1,-5890.01,-4314.93,-58.75},{1,-5548.86,-3750.82,-58.75},{1,-6436.92,-3811.53,-58.75},{1,-6343.72,-4323.64,-57.91},{1,-5761.04,-3687.94,-58.75},{1,-5819.38,-3514.21,-58.36},{1,-6151.79,-3616.54,-58.75},{1,-5770.62,-4201.37,-60.1},{1,-6592.22,-3791.08,-58.75},{1,-6508.61,-4118.54,-58.64},{1,-6020.15,-4256.3,-58.75},{1,-6221.4,-4334.12,-58.75},{1,-6472.0,-3925.88,-58.75},{1,-5584.51,-3880.64,-58.75},{1,-5661.89,-3664.85,-60.38},{1,-6224.45,-3541.54,-58.75},{1,-5700.76,-3933.39,-60.15},{1,-6077.33,-3557.8,-58.75},{1,-6605.92,-3882.93,-58.52},{1,-5910.95,-3523.16,-58.74},{1,-6496.94,-4018.07,-58.75},{1,-5731.72,-3522.13,-58.54},{1,-5807.53,-3616.33,-59.84},{1,-6517.26,-3784.58,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19874,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5577.35,-429.41,397.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19876,kind="object",names={enUS="Flame of Uzel"},flags=0,spawns={[[{0,263.34,-267.68,143.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19877,kind="object",names={enUS="Velinde's Locker"},flags=0,spawns={[[{1,9650.52,2279.11,1346.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19878,kind="object",names={enUS="Parts Crate"},flags=0,spawns={[[{1,-6232.26,-3854.72,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19879,kind="object",names={enUS="Red Soulgem"},flags=0,spawns={[[{1,2482.02,-2141.87,201.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19897,kind="object",names={enUS="Cask of Fool's Stout"},flags=0,spawns={[[{1,-6233.25,-3857.11,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19901,kind="object",names={enUS="Circle of Imprisonment"},flags=0,spawns={[[{1,2482.07,-2141.97,201.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19902,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-6763.66,-3125.51,242.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19903,kind="object",names={enUS="Indurium Mineral Vein"},flags=0,spawns={[[{70,-52.29,271.08,-46.72},{70,-133.77,358.59,-42.55},{70,-89.29,190.29,-48.18},{70,-248.93,220.85,-46.61},{70,-14.07,300.25,-46.2},{70,-143.01,210.89,-46.49},{70,-119.96,269.69,-45.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19904,kind="object",names={enUS="Mok'Morokk's Snuff"},flags=0,spawns={[[{1,-4344.74,-3312.62,34.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19905,kind="object",names={enUS="Mok'Morokk's Grog"},flags=0,spawns={[[{1,-4328.22,-3004.77,35.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19906,kind="object",names={enUS="Mok'Morokk's Strongbox"},flags=0,spawns={[[{1,-4468.35,-2898.64,21.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20351,kind="object",names={enUS="Blue Soulgem"},flags=0,spawns={[[{1,2805.8,-3005.47,157.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20352,kind="object",names={enUS="Circle of Imprisonment"},flags=0,spawns={[[{1,2805.86,-3005.34,157.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20356,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-5227.14,-2803.95,-8.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20358,kind="object",names={enUS="White Smoke Emitter - scale 0.2"},flags=0,spawns={[[{0,-6763.94,-3125.04,243.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20359,kind="object",names={enUS="Egg of Onyxia"},flags=0,spawns={[[{1,-4672.63,-3950.24,39.97},{1,-4671.64,-3949.5,40.11},{1,-4971.42,-3719.98,39.61},{1,-4971.79,-3718.97,39.97},{1,-4970.59,-3718.54,39.49},{1,-4610.62,-3520.07,33.96},{1,-4609.87,-3520.61,34.05},{1,-4610.09,-3519.29,33.76},{1,-4670.55,-3949.92,40.42},{1,-4900.21,-3916.78,47.54},{1,-4899.57,-3916.47,47.48},{1,-4900.9,-3915.55,48.15},{1,-4899.75,-3915.34,47.51},{1,-4970.68,-3719.99,39.46},{1,-4693.17,-3514.73,38.4},{1,-4692.87,-3515.56,38.07},{1,-4692.06,-3514.8,38.48},{1,-4693.95,-3515.32,38.7},{1,-4609.01,-3519.81,34.03},{1,-4571.9,-3786.92,35.23},{1,-4571.62,-3787.61,35.05},{1,-4572.65,-3787.5,35.55},{1,-4571.22,-3786.65,35.64},{1,-4672.53,-3949.18,40.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20447,kind="object",names={enUS="Harpy Foodstuffs"},flags=0,spawns={[[{1,-5567.63,-1574.0,9.91},{1,-5573.47,-1570.52,9.83},{1,-5570.18,-1571.24,9.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20649,kind="object",names={enUS="Undervator"},flags=0,spawns={[[{0,1596.15,291.8,14.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20650,kind="object",names={enUS="upperLdoor"},flags=0,spawns={[[{0,1596.04,282.74,55.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20651,kind="object",names={enUS="lowerLdoor"},flags=0,spawns={[[{0,1596.21,302.4,-40.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20652,kind="object",names={enUS="Undervator"},flags=0,spawns={[[{0,1595.26,188.64,-40.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20653,kind="object",names={enUS="upperLdoor"},flags=0,spawns={[[{0,1595.38,197.71,55.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20654,kind="object",names={enUS="lowerLdoor"},flags=0,spawns={[[{0,1595.21,178.69,-40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20655,kind="object",names={enUS="Undervator"},flags=0,spawns={[[{0,1544.24,240.77,-40.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20656,kind="object",names={enUS="upperLdoor"},flags=0,spawns={[[{0,1553.3,240.66,55.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20657,kind="object",names={enUS="lowerLdoor"},flags=0,spawns={[[{0,1533.88,240.83,-32.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20689,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10357.0,-1251.07,35.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20691,kind="object",names={enUS="Cozzle's Footlocker"},flags=0,spawns={[[{0,-12033.5,-544.27,14.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20692,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,508.54,916.67,128.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20693,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,483.14,986.4,128.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20694,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,1103.72,-4938.1,15.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20724,kind="object",names={enUS="Dor'Danil Pillar"},flags=0,spawns={[[{1,1813.94,-2657.88,52.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20725,kind="object",names={enUS="The Legacy of the Aspects"},flags=0,spawns={[[{1,1814.23,-2657.59,54.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20726,kind="object",names={enUS="Beginnings of the Undead Threat"},flags=0,spawns={[[{189,238.55,-307.69,21.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20727,kind="object",names={enUS="Gizmorium Shipping Crate"},flags=0,spawns={[[{1,-4010.62,-3813.58,37.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20738,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,787.84,-1821.5,91.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20739,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,785.53,-1821.2,91.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20805,kind="object",names={enUS="Rizzle's Unguarded Plans"},flags=0,spawns={[[{1,-6236.64,-3830.48,-58.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20806,kind="object",names={enUS="Ashenvale Moonwell"},flags=0,spawns={[[{1,1870.43,-1771.57,61.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20807,kind="object",names={enUS="Ancient Brazier"},flags=0,spawns={[[{1,-4889.76,-2281.96,-70.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20810,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,171.92,-3597.01,27.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20829,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-2560.16,-3815.43,1.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20830,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-2564.28,-3988.05,8.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20831,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-2585.09,-3998.99,6.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20849,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-3128.13,-2875.01,33.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20850,kind="object",names={enUS="Crackling Campfire"},flags=0,spawns={[[{1,4311.79,-5731.2,101.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20869,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,610.18,-427.19,161.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20870,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,565.05,-277.39,150.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20871,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,844.3,-562.16,141.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20872,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,681.54,-593.63,162.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20873,kind="object",names={enUS="Smoldering Brazier"},flags=0,spawns={[[{1,3586.01,-4382.09,110.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20874,kind="object",names={enUS="Smoldering Brazier"},flags=0,spawns={[[{1,3617.23,-4411.15,112.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20875,kind="object",names={enUS="Smoldering Brazier"},flags=0,spawns={[[{1,3618.39,-4429.87,111.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20876,kind="object",names={enUS="Smoldering Brazier"},flags=0,spawns={[[{1,3593.64,-4426.62,110.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20877,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,-5663.11,-1566.88,383.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20878,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,-3899.46,-3033.81,11.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20879,kind="object",names={enUS="Crackling Campfire"},flags=0,spawns={[[{1,4591.83,-5577.89,98.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20881,kind="object",names={enUS="Flickering Campfire"},flags=0,spawns={[[{1,4024.34,-5412.36,116.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20898,kind="object",names={enUS="Burning Pile of Bones"},flags=0,spawns={[[{1,4491.25,-6363.81,124.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20899,kind="object",names={enUS="Venture Co. Explosives Wagon"},flags=0,spawns={[[{1,1048.63,-440.45,3.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20917,kind="object",names={enUS="Blue aura. short column. scale 3"},flags=0,spawns={[[{1,-2370.01,-4091.62,9.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20918,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,3896.5,-5845.14,6.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20919,kind="object",names={enUS="Tuber Node"},flags=0,spawns={[[{47,2072.84,1582.57,82.14},{47,2077.92,1740.42,77.01},{47,2141.6,1634.92,81.88},{47,2197.64,1611.29,81.05},{47,2176.8,1526.98,71.55},{47,2014.35,1546.19,80.72},{47,2188.1,1819.3,62.06},{47,2165.94,1854.16,57.48},{47,2038.78,1860.75,55.8},{47,2067.48,1848.23,55.26},{47,2125.36,1851.84,50.27},{47,2133.34,1809.76,46.87},{47,2062.74,1773.09,57.92},{47,2034.71,1730.53,60.91},{47,2082.86,1704.65,56.28},{47,2137.09,1736.08,51.81},{47,2146.11,1679.81,58.08},{47,2105.7,1672.02,59.09},{47,2064.12,1648.8,61.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20920,kind="object",names={enUS="Blueleaf Tuber"},flags=0,spawns={[[{47,1991.49,1608.53,81.16},{47,2000.85,1533.93,80.4},{47,2179.95,1514.06,69.07},{47,2156.98,1542.26,72.85},{47,2207.92,1596.91,80.74},{47,2126.0,1661.15,82.48},{47,2075.75,1742.04,76.72},{47,2200.15,1897.64,71.32},{47,2091.33,1861.73,51.03},{47,2030.32,1867.61,56.29},{47,2196.64,1827.96,61.47},{47,2055.28,1767.7,58.46},{47,2080.89,1703.36,56.64},{47,2159.43,1687.49,57.54},{47,2082.74,1671.82,61.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20921,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11374.3,1796.17,8.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20922,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11388.2,1793.76,8.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20923,kind="object",names={enUS="Stone of Remembrance"},flags=0,spawns={[[{0,-9135.07,-1050.37,70.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20924,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,2211.71,-6377.91,2.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20925,kind="object",names={enUS="Captain's Footlocker"},flags=0,spawns={[[{1,-3825.0,-4730.16,-25.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20926,kind="object",names={enUS="Flickering Campfire"},flags=0,spawns={[[{1,4777.12,-6628.49,111.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20939,kind="object",names={enUS="Bogbean Plant"},flags=0,spawns={[[{1,-2820.73,-3596.14,31.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20960,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,3262.54,-364.49,153.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20961,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,3361.12,-479.11,154.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20962,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,2930.07,-109.98,96.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20963,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,3181.12,-269.17,120.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20964,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,2943.09,-2821.35,214.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20965,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-2891.88,-3340.39,32.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20966,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-3004.97,-3249.17,34.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20968,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-3374.3,-2819.65,33.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20969,kind="object",names={enUS="Scourge Campfire"},flags=0,spawns={[[{0,2821.23,-4738.76,75.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20970,kind="object",names={enUS="Bubbling Cauldron"},flags=0,spawns={[[{0,2783.29,-4814.73,80.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20972,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,1651.62,-4805.73,85.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20975,kind="object",names={enUS="Brazier"},flags=0,spawns={[[{0,273.66,-2178.75,119.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20976,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-238.13,-3108.89,125.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20977,kind="object",names={enUS="Troll Bonfire"},flags=0,spawns={[[{0,-262.21,-3461.06,189.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20978,kind="object",names={enUS="Troll Bonfire"},flags=0,spawns={[[{0,-294.68,-3427.3,187.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20979,kind="object",names={enUS="Troll Bonfire"},flags=0,spawns={[[{0,-294.63,-3495.95,188.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20980,kind="object",names={enUS="Troll Bonfire"},flags=0,spawns={[[{0,-329.64,-3459.66,189.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20981,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-237.57,-4180.51,121.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20982,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-2374.35,-4082.6,6.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20985,kind="object",names={enUS="Loose Dirt"},flags=0,spawns={[[{1,-2940.56,-3885.85,34.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20986,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-3794.98,-862.1,11.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20989,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,10498.3,1054.03,1325.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20990,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,10335.3,1034.1,1339.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20991,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,10269.9,966.04,1340.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20992,kind="object",names={enUS="Black Shield"},flags=0,spawns={[[{1,-3734.91,-2530.63,73.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21004,kind="object",names={enUS="Monument to Grom Hellscream"},flags=0,spawns={[[{1,1632.57,-3075.2,85.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21007,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8752.72,-190.93,85.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21008,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8768.92,-115.09,83.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21009,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8789.56,-248.09,82.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21042,kind="object",names={enUS="Theramore Guard Badge"},flags=0,spawns={[[{1,-3721.85,-2541.17,69.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21052,kind="object",names={enUS="Defias Strongbox"},flags=0,spawns={[[{0,-11014.0,187.36,28.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21053,kind="object",names={enUS="Sentry Point"},flags=0,spawns={[[{1,-3583.8,-4305.53,6.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21054,kind="object",names={enUS="North Point Tower"},flags=0,spawns={[[{1,-3583.81,-4305.52,5.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21055,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-3583.81,-4305.49,5.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21056,kind="object",names={enUS="Theramore Isle"},flags=0,spawns={[[{1,-3583.86,-4305.61,6.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21057,kind="object",names={enUS="Foothold Citadel"},flags=0,spawns={[[{1,-3677.8,-4399.56,11.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21058,kind="object",names={enUS="The Docks"},flags=0,spawns={[[{1,-3677.79,-4399.55,10.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21059,kind="object",names={enUS="Dustwallow Marsh"},flags=0,spawns={[[{1,-3677.09,-4397.97,11.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21060,kind="object",names={enUS="The Docks"},flags=0,spawns={[[{1,-3687.77,-4472.92,12.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21061,kind="object",names={enUS="Foothold Citadel"},flags=0,spawns={[[{1,-3686.36,-4472.84,12.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21062,kind="object",names={enUS="Dustwallow Marsh"},flags=0,spawns={[[{1,-3686.51,-4471.49,12.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21063,kind="object",names={enUS="Foothold Citadel"},flags=0,spawns={[[{1,-3790.34,-4507.05,11.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21064,kind="object",names={enUS="Dustwallow Marsh"},flags=0,spawns={[[{1,-3790.35,-4507.04,11.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21065,kind="object",names={enUS="The Docks"},flags=0,spawns={[[{1,-3791.75,-4507.05,11.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21066,kind="object",names={enUS="The Docks"},flags=0,spawns={[[{1,-3795.56,-4403.87,11.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21067,kind="object",names={enUS="Foothold Citadel"},flags=0,spawns={[[{1,-3795.58,-4403.87,10.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21068,kind="object",names={enUS="Dustwallow Marsh"},flags=0,spawns={[[{1,-3794.17,-4402.55,11.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21069,kind="object",names={enUS="Theramore Isle"},flags=0,spawns={[[{1,-3417.2,-4173.47,10.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21070,kind="object",names={enUS="Sentry Point"},flags=0,spawns={[[{1,-3417.16,-4173.41,10.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21071,kind="object",names={enUS="North Point Tower"},flags=0,spawns={[[{1,-3417.04,-4173.36,10.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21072,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-3417.03,-4173.34,9.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21073,kind="object",names={enUS="Sentry Point"},flags=0,spawns={[[{1,-2822.02,-3416.97,34.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21074,kind="object",names={enUS="Theramore Isle"},flags=0,spawns={[[{1,-2822.02,-3416.97,33.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21075,kind="object",names={enUS="North Point Tower"},flags=0,spawns={[[{1,-2822.12,-3416.87,34.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21076,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-2822.02,-3416.86,34.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21077,kind="object",names={enUS="Shady Rest Inn"},flags=0,spawns={[[{1,-2822.03,-3416.84,33.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21078,kind="object",names={enUS="North Point Tower"},flags=0,spawns={[[{1,-3649.7,-2729.78,33.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21079,kind="object",names={enUS="Theramore Isle"},flags=0,spawns={[[{1,-3649.69,-2729.78,33.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21080,kind="object",names={enUS="Shady Rest Inn"},flags=0,spawns={[[{1,-3649.81,-2729.7,33.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21081,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-3649.81,-2729.71,33.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21082,kind="object",names={enUS="Brackenwall Village"},flags=0,spawns={[[{1,-3367.02,-3031.36,34.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21083,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-3367.53,-3031.18,34.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21084,kind="object",names={enUS="Stonemaul"},flags=0,spawns={[[{1,-3367.55,-3031.16,33.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21085,kind="object",names={enUS="The Barrens"},flags=0,spawns={[[{1,-3937.7,-2767.51,36.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21086,kind="object",names={enUS="Brackenwall Village"},flags=0,spawns={[[{1,-3937.73,-2767.52,35.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21087,kind="object",names={enUS="Stonemaul"},flags=0,spawns={[[{1,-3938.55,-2767.51,36.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21088,kind="object",names={enUS="BEWARE!"},flags=0,spawns={[[{1,-4108.34,-2756.56,35.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21089,kind="object",names={enUS="You are entering the Dragonmurk"},flags=0,spawns={[[{1,-4108.27,-2756.6,34.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21099,kind="object",names={enUS="ward"},flags=0,spawns={[[{47,2060.41,2015.7,62.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21117,kind="object",names={enUS="Portal of Aku'Mai"},flags=0,spawns={[[{48,-818.36,-200.65,-25.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21118,kind="object",names={enUS="Fire of Aku'mai"},flags=0,spawns={[[{48,-813.47,-158.53,-24.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21119,kind="object",names={enUS="Fire of Aku'mai"},flags=0,spawns={[[{48,-813.58,-170.46,-24.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21120,kind="object",names={enUS="Fire of Aku'mai"},flags=0,spawns={[[{48,-823.96,-170.41,-24.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21121,kind="object",names={enUS="Fire of Aku'mai"},flags=0,spawns={[[{48,-823.88,-158.53,-24.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21127,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-3364.15,-3212.08,33.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21128,kind="object",names={enUS="Orc Spy Report"},flags=0,spawns={[[{1,-3735.52,-4554.6,28.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21145,kind="object",names={enUS="Feast Boar"},flags=0,spawns={[[{0,-9058.3,837.4,110.22},{0,-9082.94,825.94,109.61},{0,-9084.64,830.32,109.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21146,kind="object",names={enUS="Feast Fish"},flags=0,spawns={[[{0,-9059.53,839.95,110.23},{0,-9074.48,836.47,109.43},{0,-9070.34,830.48,109.44},{0,-9079.9,818.18,109.61},{0,-9080.44,819.65,109.61},{0,-9080.98,821.02,109.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21147,kind="object",names={enUS="Feast Fruit"},flags=0,spawns={[[{0,-9071.5,829.08,109.45},{0,-9083.82,828.12,109.61},{0,-9081.27,822.61,109.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21148,kind="object",names={enUS="Feast Goblet"},flags=0,spawns={[[{0,-9057.81,838.72,110.23},{0,-9059.74,838.84,110.22},{0,-9094.81,836.34,116.71},{0,-9093.54,836.91,116.73},{0,-9085.21,815.25,116.72},{0,-9087.12,831.97,116.78},{0,-9087.68,830.55,116.73},{0,-9072.99,838.19,109.43},{0,-9072.33,837.09,109.42},{0,-9075.43,838.11,109.47},{0,-9069.08,829.03,109.43},{0,-9071.01,828.13,109.43},{0,-9072.72,829.45,109.47},{0,-9081.13,830.22,109.45},{0,-9081.09,828.56,109.43},{0,-9079.41,828.79,109.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21277,kind="object",names={enUS="Crate with Holes"},flags=0,spawns={[[{1,-928.64,-3692.39,8.71},{1,-929.27,-3692.56,8.71},{1,-928.4,-3693.33,8.71},{1,-930.23,-3693.21,7.77},{1,-929.62,-3691.45,7.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21282,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8955.8,-425.02,65.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21308,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10612.6,1947.38,37.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21327,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{48,-534.79,317.35,-49.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21459,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-3099.51,-3213.96,34.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21509,kind="object",names={enUS="The Shady Rest Inn"},flags=0,spawns={[[{1,-3695.83,-2517.3,69.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21530,kind="object",names={enUS="Snufflenose Owner's Manual"},flags=0,spawns={[[{1,-929.44,-3693.2,8.71},{1,-929.35,-3693.59,8.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21581,kind="object",names={enUS="Aftermath of the Second War"},flags=0,spawns={[[{0,-10911.8,-3396.66,83.14},{1,10144.7,2352.27,1332.66},{189,280.9,-354.2,20.4},{0,-8365.65,400.98,123.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21582,kind="object",names={enUS="Beyond the Dark Portal"},flags=0,spawns={[[{0,-14458.6,506.59,27.16},{0,-11077.3,-3425.05,83.2},{189,244.77,-423.12,19.89},{0,-8332.08,397.55,123.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21583,kind="object",names={enUS="The Kaldorei and the Well of Eternity"},flags=0,spawns={[[{0,-3817.16,-819.05,17.9},{0,-8341.53,415.2,124.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21678,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,-1067.05,-3530.39,64.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21679,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-14380.5,371.75,23.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21701,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10123.2,1058.27,36.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22205,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-5316.78,-1045.95,393.39},{0,-5508.45,-1275.1,402.92},{0,-5500.65,-709.02,392.24},{30,50.64,-421.17,44.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22207,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-5525.87,-671.84,393.89},{0,-5595.19,-1272.47,385.54},{30,30.42,-428.85,41.53},{30,30.42,-428.85,41.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22208,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-5595.12,-1271.35,385.54},{30,31.22,-428.08,41.53},{0,-5525.48,-672.88,393.89},{30,31.22,-428.08,41.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22216,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-6076.42,395.93,393.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22217,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-6114.61,399.39,395.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22218,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-6090.2,405.17,395.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22219,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-6076.36,372.1,393.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22220,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-6090.2,362.75,395.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22221,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-6114.65,368.75,395.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22222,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-6122.56,384.07,395.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22223,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-5219.02,-3083.0,300.16},{0,-5278.2,-2960.83,338.78},{0,-5345.58,-2909.31,321.35},{0,-5309.71,-2980.72,322.16},{0,-5387.93,-3021.94,327.62},{0,-2559.14,-2373.68,77.65},{0,-2667.69,-2384.03,87.67},{0,-2866.83,-1447.43,8.65},{0,47.07,-2093.99,111.27},{0,-4152.31,-1137.39,167.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22229,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-2661.63,-2330.44,77.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22230,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-2644.11,-2310.99,77.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22231,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-2663.13,-2330.35,77.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22234,kind="object",names={enUS="Signal Torch"},flags=0,spawns={[[{1,-4054.51,-2734.62,34.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22245,kind="object",names={enUS="Sack of Meat"},flags=0,spawns={[[{1,-1962.47,1274.3,91.5},{1,-1979.55,1247.86,91.18},{1,-1962.53,1242.16,91.16},{1,-1901.59,977.03,90.86},{1,-1904.84,1086.4,92.72},{1,-1798.71,943.65,92.67},{1,-1864.22,1121.96,92.31},{1,-1809.68,1045.78,92.24},{1,-1760.62,930.16,92.49},{1,-1725.56,903.26,91.76},{1,-1733.64,921.22,91.81},{1,-1774.14,924.5,92.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22246,kind="object",names={enUS="Tear of Theradras"},flags=0,spawns={[[{1,-2388.48,2397.53,75.99},{1,-2301.26,2477.97,71.45},{1,-2365.34,2465.82,75.57},{1,-2423.63,2408.19,76.04},{1,-2392.94,2450.82,75.04},{1,-2346.49,2500.98,70.62},{1,-2397.13,2421.27,75.1},{1,-2303.65,2412.44,68.83},{1,-2420.36,2439.34,74.5},{1,-2356.41,2410.15,76.31},{1,-2344.93,2450.73,67.32},{1,-2309.08,2500.5,73.94},{1,-2273.5,2500.06,74.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22248,kind="object",names={enUS="Merchant Chair"},flags=0,spawns={[[{0,459.3,-213.66,152.53},{0,1017.4,714.46,60.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22250,kind="object",names={enUS="Wooden Seat"},flags=0,spawns={[[{0,488.28,-214.18,152.53},{0,1004.23,688.64,60.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22251,kind="object",names={enUS="Wooden Seat"},flags=0,spawns={[[{0,486.85,-211.54,152.53},{0,1007.24,688.77,60.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22253,kind="object",names={enUS="Head Chair"},flags=0,spawns={[[{0,496.71,-221.85,152.53},{0,993.64,684.42,60.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22254,kind="object",names={enUS="Merchant Chair"},flags=0,spawns={[[{0,457.16,-215.45,152.53},{0,1016.73,717.16,60.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22255,kind="object",names={enUS="Merchant Chair"},flags=0,spawns={[[{0,458.69,-216.71,152.53},{0,1014.93,716.35,60.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22257,kind="object",names={enUS="War Room Chair"},flags=0,spawns={[[{0,480.35,-209.02,167.85},{0,1012.35,693.51,76.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22258,kind="object",names={enUS="War Room Chair"},flags=0,spawns={[[{0,483.38,-207.41,167.85},{0,1012.47,690.07,76.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22259,kind="object",names={enUS="War Room Chair"},flags=0,spawns={[[{0,486.94,-205.52,167.85},{0,1012.61,686.05,76.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22260,kind="object",names={enUS="War Room Chair"},flags=0,spawns={[[{0,494.8,-207.87,167.85},{0,1007.05,680.01,76.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22261,kind="object",names={enUS="War Room Chair"},flags=0,spawns={[[{0,492.76,-204.4,167.85},{0,1011.06,680.33,76.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22262,kind="object",names={enUS="War Room Chair"},flags=0,spawns={[[{0,475.15,-213.76,167.85},{0,1010.37,700.26,76.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22530,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10511.6,-1296.05,41.31},{0,-10594.3,-1259.56,37.49},{0,570.34,1576.86,132.8},{0,-353.3,1527.56,24.95},{0,-442.98,1536.19,19.65},{0,-219.16,813.98,75.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22531,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10518.1,-1302.46,41.3},{0,-10592.3,-1250.65,37.48},{0,568.37,1567.93,132.79},{0,-362.28,1529.3,24.94},{0,-441.01,1545.12,19.64},{0,-224.46,806.53,75.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22533,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10513.8,-1304.96,41.3},{0,-10597.2,-1250.85,37.48},{0,573.32,1568.17,132.79},{0,-361.91,1524.36,24.94},{0,-445.95,1544.88,19.64},{0,-219.81,804.82,75.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22534,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10516.1,-1303.69,41.3},{0,-10594.6,-1250.71,37.48},{0,570.74,1568.01,132.79},{0,-362.13,1526.93,24.94},{0,-443.38,1545.04,19.64},{0,-222.24,805.68,75.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22535,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-438.06,-108.33,55.06},{0,-9315.35,290.55,70.55},{0,-9803.62,-933.39,39.87},{0,-9539.15,-1219.5,48.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22536,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-446.52,-111.91,55.05},{0,-9308.22,284.75,70.55},{0,-9812.06,-929.75,39.86},{0,-9536.22,-1210.79,48.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22537,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-446.86,-109.35,55.05},{0,-9310.32,283.26,70.55},{0,-9810.44,-927.74,39.86},{0,-9534.08,-1212.24,48.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22538,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-447.1,-106.99,55.05},{0,-9312.28,281.93,70.55},{0,-9808.91,-925.93,39.86},{0,-9532.16,-1213.62,48.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22540,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9175.76,-2116.49,88.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22541,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9168.06,-2111.56,88.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22543,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9172.1,-2119.82,88.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22544,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9174.03,-2118.11,88.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22545,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-812.11,-560.49,16.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22546,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-821.21,-559.54,16.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22547,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-820.41,-564.43,16.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22549,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-820.86,-561.89,16.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22550,kind="object",names={enUS="Draenethyst Crystals"},flags=0,spawns={[[{0,-9968.0,-3708.24,22.18},{0,-9931.97,-3722.25,21.68},{0,-9970.3,-3712.3,22.85},{0,-10063.3,-3501.32,23.07},{0,-10080.8,-3486.49,23.7},{0,-10002.2,-3539.66,22.92},{0,-9960.04,-3603.0,22.25},{0,-9964.19,-3646.9,22.15},{0,-9981.25,-3652.04,21.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22563,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-11578.1,-575.13,28.97},{0,-10325.5,372.06,60.56},{0,-10525.2,-1219.4,28.17},{0,-10597.4,-1206.48,28.55},{0,1308.83,1213.53,53.8},{0,27.18,790.65,65.01},{0,-326.0,1556.99,25.34},{0,-417.03,1571.64,19.6},{0,-403.79,1448.48,26.97},{0,-156.98,783.33,64.82},{0,1867.47,1564.01,94.37},{33,-326.0,2090.32,25.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22564,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-11577.5,-575.25,33.89},{0,-10324.9,371.94,65.47},{0,-10525.8,-1219.32,33.09},{0,-10597.3,-1205.84,33.47},{0,1308.66,1212.92,58.72},{0,27.8,790.5,69.92},{0,-326.14,1556.36,30.26},{0,-416.88,1572.26,24.52},{0,-403.9,1449.11,31.88},{0,-157.58,783.55,69.74},{0,1866.85,1564.15,99.28},{33,-326.14,2089.7,30.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22565,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-11576.9,-574.68,28.97},{0,-10324.4,372.51,60.56},{0,-10526.3,-1219.94,28.17},{0,-10598.0,-1205.39,28.55},{0,1309.2,1212.35,53.8},{0,28.34,791.07,65.01},{0,-325.57,1555.83,25.34},{0,-417.44,1572.8,19.6},{0,-404.62,1449.4,26.97},{0,-158.19,783.07,64.82},{0,1866.31,1563.59,94.37},{33,-325.57,2089.16,25.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22566,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-11577.5,-575.47,28.97},{0,-10324.9,371.72,60.56},{0,-10525.8,-1219.11,28.17},{0,-10597.1,-1205.81,28.55},{0,1308.44,1212.93,53.8},{0,27.8,790.29,65.01},{0,-326.36,1556.36,25.34},{0,-416.66,1572.25,19.6},{0,-403.7,1449.19,26.97},{0,-157.55,783.77,64.82},{0,1866.85,1564.36,94.37},{33,-326.36,2089.7,25.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22567,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-11576.9,-574.46,33.89},{0,-10324.4,372.73,65.47},{0,-10526.2,-1220.15,33.09},{0,-10598.2,-1205.42,33.47},{0,1309.41,1212.34,58.72},{0,28.34,791.28,69.92},{0,-325.36,1555.83,30.26},{0,-417.65,1572.8,24.52},{0,-404.82,1449.31,31.88},{0,-158.22,782.86,69.74},{0,1866.31,1563.37,99.28},{33,-325.36,2089.16,30.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22569,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,29.73,783.89,64.94},{0,-332.74,1554.37,25.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22576,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,40.77,780.89,69.72},{0,-335.63,1543.31,30.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22577,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,40.77,784.29,69.72},{0,-332.24,1543.34,30.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22578,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10316.7,362.27,60.52},{0,-10534.7,-1210.33,28.13},{0,-406.93,1580.13,19.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22579,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10315.4,363.14,60.52},{0,-10535.9,-1211.3,28.13},{0,-407.76,1581.41,19.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22580,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10315.4,366.44,60.52},{0,-10535.6,-1214.58,28.13},{0,-411.06,1581.5,19.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22581,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10316.5,367.73,60.52},{0,-10534.5,-1215.79,28.13},{0,-412.38,1580.53,19.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22582,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10322.6,365.41,60.52},{0,-10528.5,-1212.99,28.13},{0,-410.28,1574.26,19.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22587,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10322.3,364.16,65.28},{0,-10529.0,-1211.78,32.9},{0,-409.02,1574.54,24.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22588,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10322.4,366.88,65.28},{0,-10528.7,-1214.48,32.9},{0,-411.74,1574.57,24.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22589,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10599.7,-1203.17,33.29},{0,-160.81,782.03,69.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22590,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10606.2,-1200.37,33.36},{0,-165.34,776.62,69.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22591,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10603.4,-1201.83,33.36},{0,-163.14,778.91,69.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22592,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10605.4,-1201.94,33.36},{0,-163.6,776.98,69.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22593,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10605.7,-1198.55,33.36},{0,-166.95,777.57,69.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22594,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10603.9,-1198.08,33.36},{0,-166.89,779.44,69.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22595,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10597.9,-1202.47,33.29},{0,-160.97,783.94,69.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22598,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10601.5,-1204.42,28.51},{0,-160.11,780.01,64.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22599,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10602.6,-1203.81,28.51},{0,-161.01,779.09,64.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22600,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10591.2,-1202.86,28.5},{0,-158.69,790.31,64.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22602,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3842.72,-4460.19,17.45},{0,-3694.06,-717.41,16.2},{0,-337.33,9.47,60.49},{0,-9380.32,-65.93,69.41},{0,-9546.69,-1432.06,62.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22603,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3843.65,-4460.37,17.45},{0,-3693.23,-716.94,16.2},{0,-337.06,8.57,60.49},{0,-9379.46,-65.52,69.41},{0,-9547.23,-1432.84,62.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22604,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3843.5,-4460.22,12.54},{0,-3693.33,-717.14,11.28},{0,-337.23,8.7,55.57},{0,-9379.57,-65.7,64.49},{0,-9547.23,-1432.62,57.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22605,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3842.37,-4460.72,12.54},{0,-3694.56,-717.01,11.28},{0,-336.83,9.87,55.57},{0,-9380.79,-65.5,64.49},{0,-9546.07,-1432.21,57.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22606,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3842.57,-4460.04,12.54},{0,-3694.16,-717.6,11.28},{0,-337.5,9.61,55.57},{0,-9380.42,-66.11,64.49},{0,-9546.69,-1431.85,57.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22622,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9373.76,-80.68,69.21},{0,-9559.67,-1422.45,62.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22623,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9372.08,-77.72,69.21},{0,-9559.67,-1425.85,62.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22638,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9381.89,-72.64,64.42},{0,-9548.63,-1425.45,57.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22639,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,2923.51,-1516.34,147.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22647,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,2913.54,-1521.94,152.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22648,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,2915.92,-1524.36,152.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22649,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,1216.76,-321.85,43.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22650,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,1217.99,-322.76,43.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22651,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,1221.11,-321.68,43.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22652,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,1222.01,-320.31,43.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22654,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,1217.85,-315.18,43.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22658,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,1216.77,-315.88,48.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22659,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-9198.67,-2066.57,82.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22660,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-9199.25,-2064.89,82.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22661,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-9199.4,-2068.3,82.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22662,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-9201.22,-2064.69,82.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22664,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,1219.32,-314.95,48.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22665,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9204.63,-2062.79,82.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22666,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9206.5,-2063.2,82.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22667,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9202.71,-2061.83,78.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22668,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9201.69,-2062.61,78.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22670,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-780.71,-496.75,23.83},{0,-10110.0,1048.27,42.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22671,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-779.81,-496.44,23.83},{0,-10109.7,1047.36,42.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22672,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-779.94,-496.61,18.91},{0,-10109.9,1047.49,37.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22673,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-781.13,-496.27,18.91},{0,-10109.5,1048.67,37.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22674,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-780.83,-496.92,18.91},{0,-10110.2,1048.4,37.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22684,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-775.86,-512.15,23.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22685,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-773.86,-509.4,23.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22706,kind="object",names={enUS="Faustin's Alchemy Set"},flags=0,spawns={[[{0,-10350.1,-1528.64,93.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22707,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-10522.6,-1152.43,28.05},{0,-391.01,1626.5,17.38},{0,2262.8,253.24,34.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22708,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-10491.7,-1160.78,28.54},{0,-380.52,1656.77,17.87},{0,2290.66,237.41,34.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22709,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-10524.7,-1151.72,28.05},{0,-391.86,1624.43,17.38},{0,2260.93,254.46,34.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22710,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-10525.5,-1153.12,28.05},{0,-390.52,1623.6,17.38},{0,2259.87,253.28,34.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22711,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-10492.4,-1159.62,28.54},{0,-381.73,1656.18,17.87},{0,2290.3,238.71,34.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22712,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-10524.0,-1153.02,28.05},{0,-390.52,1625.07,17.38},{0,2261.31,253.02,34.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22719,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-384.36,1621.56,16.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22727,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-373.89,1620.98,16.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22732,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10517.0,-1153.6,28.11},{0,2268.0,250.68,34.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22733,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10517.1,-1155.19,28.11},{0,2267.49,249.17,34.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22734,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-368.85,1627.87,24.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22735,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10516.7,-1156.84,28.11},{0,2267.46,247.48,34.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22736,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-383.58,1637.36,24.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22737,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10515.3,-1162.23,35.07},{0,2267.44,241.92,41.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22738,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10537.3,-1156.41,35.07},{0,2247.64,253.04,41.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22739,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10514.2,-1153.44,28.11},{0,2270.73,250.15,34.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22740,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10513.8,-1154.94,28.11},{0,2270.77,248.59,34.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22741,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-368.82,1624.28,24.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22742,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10514.0,-1156.52,28.11},{0,2270.14,247.11,34.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22743,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10528.5,-1153.61,34.95},{0,2256.83,253.56,41.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22744,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-389.06,1635.15,17.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22745,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10526.6,-1174.45,27.48},{0,2253.44,232.92,33.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22746,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10527.0,-1173.1,27.48},{0,2253.39,234.32,33.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22747,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10527.1,-1168.18,27.48},{0,2254.48,239.12,33.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22748,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10527.3,-1169.9,27.48},{0,2253.92,237.49,33.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22749,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10527.1,-1171.51,27.48},{0,2253.66,235.9,33.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22750,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10525.3,-1174.55,27.48},{0,2254.71,232.48,33.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22751,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-387.08,1623.96,24.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22752,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10505.6,-1158.54,34.95},{0,2277.74,243.07,41.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22753,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10537.1,-1158.2,35.07},{0,2247.32,251.28,41.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22754,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-381.63,1637.4,24.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22755,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-387.7,1627.3,24.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22772,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3609.18,-4462.32,14.2},{0,-3818.22,-841.15,10.04},{0,-9456.12,21.38,56.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22773,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3608.34,-4460.25,14.2},{0,-3816.17,-842.07,10.04},{0,-9455.0,23.32,56.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22774,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3609.7,-4459.43,14.2},{0,-3815.31,-840.74,10.04},{0,-9456.23,24.32,56.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22775,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3618.2,-4492.08,14.73},{0,-3847.64,-831.1,10.57},{0,-9469.2,-6.83,57.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22776,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3619.4,-4492.68,14.73},{0,-3848.2,-829.88,10.57},{0,-9470.47,-7.26,57.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22777,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{1,-3609.68,-4460.89,14.2},{0,-3816.77,-840.71,10.04},{0,-9456.42,22.87,56.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22783,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3616.32,-4478.92,21.1},{0,-9465.5,5.93,63.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22803,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3610.7,-4467.91,14.26},{0,-9458.4,16.06,56.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22804,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3612.28,-4467.7,14.26},{0,-9459.94,16.49,56.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22806,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3613.95,-4467.99,14.26},{0,-9461.63,16.43,56.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22811,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3630.92,-4457.0,13.63},{0,-9476.91,29.67,56.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22812,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3629.55,-4456.69,13.63},{0,-9475.51,29.79,56.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22813,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3624.63,-4456.84,13.63},{0,-9470.65,28.96,56.34}]]}}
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
