BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8639,kind="quest",names={enUS="Deathdealer's Helm"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8640,kind="quest",names={enUS="Deathdealer's Leggings"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8641,kind="quest",names={enUS="Deathdealer's Spaulders"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8642,kind="quest",names={enUS="Silvervein the Elder"},flags=0,spawns={[[{0,-5339.71,-2900.36,343.36},{0,-5339.71,-2900.36,343.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8643,kind="quest",names={enUS="Highpeak the Elder"},flags=0,spawns={[[{0,233.46,-3499.97,161.03},{0,233.46,-3499.97,161.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8644,kind="quest",names={enUS="Stonefort the Elder"},flags=0,spawns={[[{229,31.55,-401.32,48.7},{229,31.55,-401.32,48.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8645,kind="quest",names={enUS="Obsidian the Elder"},flags=0,spawns={[[{0,514.75,1560.97,130.15},{0,514.75,1560.97,130.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8646,kind="quest",names={enUS="Hammershout the Elder"},flags=0,spawns={[[{0,-8761.99,1092.71,94.88},{0,-8761.99,1092.71,94.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8647,kind="quest",names={enUS="Bellowrage the Elder"},flags=0,spawns={[[{0,-11793.4,-3181.84,-30.27},{0,-11793.4,-3181.84,-30.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8648,kind="quest",names={enUS="Darkcore the Elder"},flags=0,spawns={[[{0,1633.3,233.93,62.67},{0,1633.3,233.93,62.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8649,kind="quest",names={enUS="Stormbrow the Elder"},flags=0,spawns={[[{0,-9413.27,154.29,57.15},{0,-9413.27,154.29,57.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8650,kind="quest",names={enUS="Snowcrown the Elder"},flags=0,spawns={[[{0,2237.86,-5340.41,84.71},{0,2237.86,-5340.41,84.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8651,kind="quest",names={enUS="Ironband the Elder"},flags=0,spawns={[[{0,-7274.65,-801.76,296.87},{0,-7274.65,-801.76,296.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8652,kind="quest",names={enUS="Graveborn the Elder"},flags=0,spawns={[[{0,2215.43,237.54,34.73},{0,2215.43,237.54,34.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8653,kind="quest",names={enUS="Goldwell the Elder"},flags=0,spawns={[[{0,-5571.58,-503.61,403.09},{0,-5571.58,-503.61,403.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8654,kind="quest",names={enUS="Primestone the Elder"},flags=0,spawns={[[{1,-6202.55,1801.27,19.4},{1,-6202.55,1801.27,19.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8655,kind="quest",names={enUS="Avenger's Greaves"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8656,kind="quest",names={enUS="Striker's Hauberk"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8657,kind="quest",names={enUS="Striker's Diadem"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8658,kind="quest",names={enUS="Striker's Leggings"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8659,kind="quest",names={enUS="Striker's Pauldrons"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8660,kind="quest",names={enUS="Doomcaller's Footwraps"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8661,kind="quest",names={enUS="Doomcaller's Robes"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8662,kind="quest",names={enUS="Doomcaller's Circlet"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8663,kind="quest",names={enUS="Doomcaller's Trousers"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8664,kind="quest",names={enUS="Doomcaller's Mantle"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8665,kind="quest",names={enUS="Genesis Boots"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8666,kind="quest",names={enUS="Genesis Vest"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8667,kind="quest",names={enUS="Genesis Helm"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8668,kind="quest",names={enUS="Genesis Trousers"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8669,kind="quest",names={enUS="Genesis Shoulderpads"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8670,kind="quest",names={enUS="Runetotem the Elder"},flags=0,spawns={[[{1,268.44,-4775.68,11.88},{1,268.44,-4775.68,11.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8671,kind="quest",names={enUS="Ragetotem the Elder"},flags=0,spawns={[[{1,-9560.5,-2700.24,12.28},{1,-9560.5,-2700.24,12.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8672,kind="quest",names={enUS="Stonespire the Elder"},flags=0,spawns={[[{1,6746.22,-4679.31,725.61},{1,6746.22,-4679.31,725.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8673,kind="quest",names={enUS="Bloodhoof the Elder"},flags=0,spawns={[[{1,-2103.06,-438.98,-7.23},{1,-2103.06,-438.98,-7.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8674,kind="quest",names={enUS="Winterhoof the Elder"},flags=0,spawns={[[{0,-14327.7,458.5,8.04},{0,-14327.7,458.5,8.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8675,kind="quest",names={enUS="Skychaser the Elder"},flags=0,spawns={[[{0,-10499.3,1033.81,95.61},{0,-10499.3,1033.81,95.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8676,kind="quest",names={enUS="Wildmane the Elder"},flags=0,spawns={[[{209,1689.15,1147.89,8.88},{209,1689.15,1147.89,8.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8677,kind="quest",names={enUS="Darkhorn the Elder"},flags=0,spawns={[[{1,1957.36,-4257.51,31.38},{1,1957.36,-4257.51,31.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8678,kind="quest",names={enUS="Proudhorn the Elder"},flags=0,spawns={[[{1,-1012.62,-245.09,159.36},{1,-1012.62,-245.09,159.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8679,kind="quest",names={enUS="Grimtotem the Elder"},flags=0,spawns={[[{1,-4122.88,109.93,75.8},{1,-4122.88,109.93,75.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8680,kind="quest",names={enUS="Windtotem the Elder"},flags=0,spawns={[[{1,-869.85,-3725.6,24.47},{1,-869.85,-3725.6,24.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8681,kind="quest",names={enUS="Thunderhorn the Elder"},flags=0,spawns={[[{1,-7842.99,-1329.69,-265.09},{1,-7842.99,-1329.69,-265.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8682,kind="quest",names={enUS="Skyseer the Elder"},flags=0,spawns={[[{1,-5435.71,-2431.92,89.36},{1,-5435.71,-2431.92,89.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8683,kind="quest",names={enUS="Dawnstrider the Elder"},flags=0,spawns={[[{0,-7498.78,-2154.67,146.66},{0,-7498.78,-2154.67,146.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8684,kind="quest",names={enUS="Dreamseer the Elder"},flags=0,spawns={[[{1,-7116.61,-3780.11,8.67},{1,-7116.61,-3780.11,8.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8685,kind="quest",names={enUS="Mistwalker the Elder"},flags=0,spawns={[[{1,-3801.35,1092.59,131.97},{1,-3801.35,1092.59,131.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8686,kind="quest",names={enUS="High Mountain the Elder"},flags=0,spawns={[[{1,-2300.68,-1946.13,96.28},{1,-2300.68,-1946.13,96.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8687,kind="quest",names={enUS="Target: Hive'Zora Tunnelers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8688,kind="quest",names={enUS="Windrun the Elder"},flags=0,spawns={[[{0,1853.99,-3721.45,162.31},{0,1853.99,-3721.45,162.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8689,kind="quest",names={enUS="Shroud of Infinite Wisdom"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8690,kind="quest",names={enUS="Cloak of the Gathering Storm"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8691,kind="quest",names={enUS="Drape of Vaulted Secrets"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8692,kind="quest",names={enUS="Cloak of Unending Life"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8693,kind="quest",names={enUS="Cloak of Veiled Shadows"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8694,kind="quest",names={enUS="Shroud of Unspoken Names"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8695,kind="quest",names={enUS="Cape of Eternal Justice"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8696,kind="quest",names={enUS="Cloak of the Unseen Path"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8697,kind="quest",names={enUS="Ring of Infinite Wisdom"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8698,kind="quest",names={enUS="Ring of the Gathering Storm"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8699,kind="quest",names={enUS="Band of Vaulted Secrets"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8700,kind="quest",names={enUS="Band of Unending Life"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8701,kind="quest",names={enUS="Band of Veiled Shadows"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8702,kind="quest",names={enUS="Ring of Unspoken Names"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8703,kind="quest",names={enUS="Ring of Eternal Justice"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8704,kind="quest",names={enUS="Signet of the Unseen Path"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8705,kind="quest",names={enUS="Gavel of Infinite Wisdom"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8706,kind="quest",names={enUS="Hammer of the Gathering Storm"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8707,kind="quest",names={enUS="Blade of Vaulted Secrets"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8708,kind="quest",names={enUS="Mace of Unending Life"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8709,kind="quest",names={enUS="Dagger of Veiled Shadows"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8710,kind="quest",names={enUS="Kris of Unspoken Names"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8711,kind="quest",names={enUS="Blade of Eternal Justice"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8712,kind="quest",names={enUS="Scythe of the Unseen Path"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8713,kind="quest",names={enUS="Starsong the Elder"},flags=0,spawns={[[{109,-414.84,5.39,-90.77},{109,-414.84,5.39,-90.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8714,kind="quest",names={enUS="Moonstrike the Elder"},flags=0,spawns={[[{0,1261.16,-2558.27,118.29},{0,1261.16,-2558.27,118.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8715,kind="quest",names={enUS="Bladeleaf the Elder"},flags=0,spawns={[[{1,9768.83,897.05,1296.84},{1,9768.83,897.05,1296.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8716,kind="quest",names={enUS="Starglade the Elder"},flags=0,spawns={[[{0,-11953.6,-1166.55,77.67},{0,-11953.6,-1166.55,77.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8717,kind="quest",names={enUS="Moonwarden the Elder"},flags=0,spawns={[[{1,-460.24,-2586.04,99.48},{1,-460.24,-2586.04,99.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8718,kind="quest",names={enUS="Bladeswift the Elder"},flags=0,spawns={[[{1,10137.4,2583.92,1325.58},{1,10137.4,2583.92,1325.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8719,kind="quest",names={enUS="Bladesing the Elder"},flags=0,spawns={[[{1,-6833.13,831.95,49.46},{1,-6833.13,831.95,49.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8720,kind="quest",names={enUS="Skygleam the Elder"},flags=0,spawns={[[{1,2459.51,-6956.14,111.24},{1,2459.51,-6956.14,111.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8721,kind="quest",names={enUS="Starweave the Elder"},flags=0,spawns={[[{1,6290.95,530.87,16.26},{1,6290.95,530.87,16.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8722,kind="quest",names={enUS="Meadowrun the Elder"},flags=0,spawns={[[{0,1995.88,-2420.17,59.38},{0,1995.88,-2420.17,59.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8723,kind="quest",names={enUS="Nightwind the Elder"},flags=0,spawns={[[{1,5101.63,-522.69,335.06},{1,5101.63,-522.69,335.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8724,kind="quest",names={enUS="Morningdew the Elder"},flags=0,spawns={[[{1,-6234.48,-3941.96,-58.75},{1,-6234.48,-3941.96,-58.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8725,kind="quest",names={enUS="Riversong the Elder"},flags=0,spawns={[[{1,2809.42,-298.31,109.2},{1,2809.42,-298.31,109.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8726,kind="quest",names={enUS="Brightspear the Elder"},flags=0,spawns={[[{1,6466.88,-4265.45,663.76},{1,6466.88,-4265.45,663.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8727,kind="quest",names={enUS="Farwhisper the Elder"},flags=0,spawns={[[{329,3708.25,-3453.13,130.55},{329,3708.25,-3453.13,130.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8728,kind="quest",names={enUS="The Good News and The Bad News"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{1,-6729.7,-4720.48,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8729,kind="quest",names={enUS="The Wrath of Neptulon"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8730,kind="quest",names={enUS="Nefarius's Corruption"},flags=2,spawns={[[{469,-7483.79,-1015.99,408.65},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8731,kind="quest",names={enUS="Field Duty"},flags=0,spawns={[[{1,-6802.81,796.45,51.36},{1,-6802.81,796.45,51.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8732,kind="quest",names={enUS="Field Duty Papers"},flags=0,spawns={[[{1,-7547.94,718.82,-16.29},{1,-7547.94,718.82,-16.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8733,kind="quest",names={enUS="Eranikus, Tyrant of the Dream"},flags=2,spawns={[[{1,10205.0,1902.57,1333.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8734,kind="quest",names={enUS="Tyrande and Remulos"},flags=2,spawns={[[{1,10205.0,1902.57,1333.15},{1,7848.3,-2216.35,470.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8735,kind="quest",names={enUS="The Nightmare's Corruption"},flags=2,spawns={[[{1,7848.3,-2216.35,470.89},{1,7848.3,-2216.35,470.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8736,kind="quest",names={enUS="The Nightmare Manifests"},flags=2,spawns={[[{1,7848.3,-2216.35,470.89},{1,7848.3,-2216.35,470.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8737,kind="quest",names={enUS="Azure Templar"},flags=1,spawns={[[{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8738,kind="quest",names={enUS="Hive'Regal Scout Report"},flags=1,spawns={[[{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8739,kind="quest",names={enUS="Hive'Ashi Scout Report"},flags=1,spawns={[[{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8740,kind="quest",names={enUS="Twilight Marauders"},flags=1,spawns={[[{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8741,kind="quest",names={enUS="The Champion Returns"},flags=2,spawns={[[{1,7848.3,-2216.35,470.89},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8742,kind="quest",names={enUS="The Might of Kalimdor"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8743,kind="quest",names={enUS="Bang a Gong!"},flags=2,spawns={[[{1,-8069.05,1641.72,27.03},{1,-8069.05,1641.72,27.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8744,kind="quest",names={enUS="A Carefully Wrapped Present"},flags=0,spawns={[[{0,-4915.83,-981.3,501.76},{1,1623.6,-4415.36,15.12},{0,-4915.83,-981.3,501.76},{1,1623.6,-4415.36,15.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8745,kind="quest",names={enUS="Treasure of the Timeless One"},flags=2,spawns={[[{1,-8071.32,1633.95,24.42},{1,-8071.32,1633.95,24.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8746,kind="quest",names={enUS="Metzen the Reindeer"},flags=0,spawns={[[{1,1651.95,-4428.67,16.92},{1,1651.95,-4428.67,16.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8747,kind="quest",names={enUS="The Path of the Protector"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8748,kind="quest",names={enUS="The Path of the Protector"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8749,kind="quest",names={enUS="The Path of the Protector"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8750,kind="quest",names={enUS="The Path of the Protector"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8751,kind="quest",names={enUS="The Protector of Kalimdor"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8752,kind="quest",names={enUS="The Path of the Conqueror"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8753,kind="quest",names={enUS="The Path of the Conqueror"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8754,kind="quest",names={enUS="The Path of the Conqueror"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8755,kind="quest",names={enUS="The Path of the Conqueror"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8756,kind="quest",names={enUS="The Qiraji Conqueror"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8757,kind="quest",names={enUS="The Path of the Invoker"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8758,kind="quest",names={enUS="The Path of the Invoker"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8759,kind="quest",names={enUS="The Path of the Invoker"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8760,kind="quest",names={enUS="The Path of the Invoker"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8761,kind="quest",names={enUS="The Grand Invoker"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8762,kind="quest",names={enUS="Metzen the Reindeer"},flags=0,spawns={[[{0,-4923.96,-980.01,501.55},{0,-4923.96,-980.01,501.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8763,kind="quest",names={enUS="The Hero of the Day"},flags=0,spawns={[[{0,-4923.96,-980.01,501.55},{0,-8801.03,643.39,94.28},{0,-4928.87,-990.33,501.45},{1,1645.58,-4431.99,16.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8764,kind="quest",names={enUS="The Changing of Paths - Protector No More"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8765,kind="quest",names={enUS="The Changing of Paths - Invoker No More"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8766,kind="quest",names={enUS="The Changing of Paths - Conqueror No More"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8767,kind="quest",names={enUS="A Gently Shaken Gift"},flags=0,spawns={[[{0,-4915.18,-978.1,501.45},{1,1624.53,-4414.58,15.9},{0,-4915.18,-978.1,501.45},{1,1624.53,-4414.58,15.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8768,kind="quest",names={enUS="A Gaily Wrapped Present"},flags=0,spawns={[[{0,-4919.58,-980.67,501.46},{1,1626.71,-4414.16,15.83},{0,-4919.58,-980.67,501.46},{1,1626.71,-4414.16,15.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8769,kind="quest",names={enUS="A Ticking Present"},flags=0,spawns={[[{1,1625.77,-4413.86,16.09},{0,-4921.04,-981.62,501.46},{1,1625.77,-4413.86,16.09},{0,-4921.04,-981.62,501.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8770,kind="quest",names={enUS="Target: Hive'Ashi Defenders"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8771,kind="quest",names={enUS="Target: Hive'Ashi Sandstalkers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8772,kind="quest",names={enUS="Target: Hive'Zora Waywatchers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8773,kind="quest",names={enUS="Target: Hive'Zora Reavers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8774,kind="quest",names={enUS="Target: Hive'Regal Ambushers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8775,kind="quest",names={enUS="Target: Hive'Regal Spitfires"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8776,kind="quest",names={enUS="Target: Hive'Regal Slavemakers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8777,kind="quest",names={enUS="Target: Hive'Regal Burrowers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8778,kind="quest",names={enUS="The Ironforge Brigade Needs Explosives!"},flags=1,spawns={[[{1,-7166.91,1404.12,2.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8779,kind="quest",names={enUS="Scrying Materials"},flags=1,spawns={[[{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8780,kind="quest",names={enUS="Armor Kits for the Field"},flags=1,spawns={[[{1,-7178.58,1392.09,2.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8781,kind="quest",names={enUS="Arms for the Field"},flags=1,spawns={[[{1,-7178.58,1392.09,2.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8782,kind="quest",names={enUS="Uniform Supplies"},flags=1,spawns={[[{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8783,kind="quest",names={enUS="Extraordinary Materials"},flags=1,spawns={[[{1,-6860.93,753.04,42.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8784,kind="quest",names={enUS="Secrets of the Qiraji"},flags=1,spawns={[[{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8785,kind="quest",names={enUS="The Orgrimmar Legion Needs Mojo!"},flags=1,spawns={[[{1,-7556.6,749.01,-17.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8786,kind="quest",names={enUS="Arms for the Field"},flags=1,spawns={[[{1,-7537.15,731.18,-16.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8787,kind="quest",names={enUS="Armor Kits for the Field"},flags=1,spawns={[[{1,-7537.15,731.18,-16.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8788,kind="quest",names={enUS="A Gently Shaken Gift"},flags=0,spawns={[[{0,-4915.18,-978.1,501.45},{1,1624.53,-4414.58,15.9},{0,-4915.18,-978.1,501.45},{1,1624.53,-4414.58,15.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8789,kind="quest",names={enUS="Imperial Qiraji Armaments"},flags=0,spawns={[[{531,-8663.46,2029.89,108.66},{531,-8663.46,2029.89,108.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8790,kind="quest",names={enUS="Imperial Qiraji Regalia"},flags=0,spawns={[[{531,-8652.15,2020.91,108.66},{531,-8652.15,2020.91,108.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8791,kind="quest",names={enUS="The Fall of Ossirian"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8792,kind="quest",names={enUS="The Horde Needs Your Help!"},flags=0,spawns={[[{1,-1209.58,100.22,134.66},{1,1643.9,-4098.41,33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8793,kind="quest",names={enUS="The Horde Needs Your Help!"},flags=0,spawns={[[{0,1572.58,272.71,-43.02},{1,1643.9,-4098.41,33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8794,kind="quest",names={enUS="The Horde Needs Your Help!"},flags=0,spawns={[[{1,1653.07,-4403.81,18.58},{1,1643.9,-4098.41,33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8795,kind="quest",names={enUS="The Alliance Needs Your Help!"},flags=0,spawns={[[{0,-4956.09,-931.13,503.35},{0,-5014.82,-1177.38,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8796,kind="quest",names={enUS="The Alliance Needs Your Help!"},flags=0,spawns={[[{0,-8813.75,654.07,96.16},{0,-5014.82,-1177.38,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8797,kind="quest",names={enUS="The Alliance Needs Your Help!"},flags=0,spawns={[[{1,9945.15,2494.24,1317.52},{0,-5014.82,-1177.38,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8798,kind="quest",names={enUS="A Yeti of Your Own"},flags=0,spawns={[[{1,6752.67,-4639.33,721.84},{1,6752.67,-4639.33,721.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8799,kind="quest",names={enUS="The Hero of the Day"},flags=0,spawns={[[{1,1651.95,-4428.67,16.92},{0,-8801.03,643.39,94.28},{0,-4928.87,-990.33,501.45},{1,1645.58,-4431.99,16.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8800,kind="quest",names={enUS="Cenarion Battlegear"},flags=0,spawns={[[{1,-6802.81,796.45,51.36},{1,-6860.93,753.04,42.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8801,kind="quest",names={enUS="C'Thun's Legacy"},flags=1,spawns={[[{531,-8660.59,2022.34,108.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8802,kind="quest",names={enUS="The Savior of Kalimdor"},flags=0,spawns={[[{531,-8660.59,2022.34,108.66},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8803,kind="quest",names={enUS="A Festive Gift"},flags=0,spawns={[[{0,-4916.73,-982.11,501.88},{1,1625.46,-4415.83,15.45},{0,-4916.73,-982.11,501.88},{1,1625.46,-4415.83,15.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8804,kind="quest",names={enUS="Desert Survival Kits"},flags=1,spawns={[[{1,-6868.04,729.91,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8805,kind="quest",names={enUS="Boots for the Guard"},flags=1,spawns={[[{1,-6740.08,769.56,128.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8806,kind="quest",names={enUS="Grinding Stones for the Guard"},flags=1,spawns={[[{1,-6740.08,769.56,128.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8807,kind="quest",names={enUS="Scrying Materials"},flags=1,spawns={[[{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8808,kind="quest",names={enUS="Uniform Supplies"},flags=1,spawns={[[{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8809,kind="quest",names={enUS="Extraordinary Materials"},flags=1,spawns={[[{1,-6860.93,753.04,42.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8810,kind="quest",names={enUS="Bandages for the Field"},flags=1,spawns={[[{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8811,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{0,-4935.17,-1197.7,501.62},{0,-8859.14,638.29,96.35},{0,-8859.14,638.29,96.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8812,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{0,-4952.53,-1176.97,501.64},{0,-4814.48,-1055.52,502.27},{0,-4814.48,-1055.52,502.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8813,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{0,-4975.34,-1196.76,501.75},{1,9965.52,2533.72,1319.0},{1,9965.52,2533.72,1319.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8814,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{0,-4934.99,-1214.31,501.72},{0,-4811.98,-1264.85,501.95},{0,-4811.98,-1264.85,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8815,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{1,1584.77,-4112.94,33.38},{1,1911.7,-4276.77,31.66},{1,1911.7,-4276.77,31.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8816,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{1,1618.44,-4101.76,32.95},{0,1587.89,279.28,-43.02},{0,1587.89,279.28,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8817,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{1,1660.36,-4107.45,34.62},{1,-1246.48,74.26,128.37},{1,-1246.48,74.26,128.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8818,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{1,1603.89,-4142.9,33.78},{1,1945.32,-4330.31,22.1},{1,1945.32,-4330.31,22.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8819,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{0,-4935.17,-1197.7,501.62},{0,-8859.14,638.29,96.35},{0,-8859.14,638.29,96.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8820,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{0,-4952.53,-1176.97,501.64},{0,-4814.48,-1055.52,502.27},{0,-4814.48,-1055.52,502.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8821,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{0,-4975.34,-1196.76,501.75},{1,9965.52,2533.72,1319.0},{1,9965.52,2533.72,1319.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8822,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{0,-4934.99,-1214.31,501.72},{0,-4811.98,-1264.85,501.95},{0,-4811.98,-1264.85,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8823,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{1,1584.77,-4112.94,33.38},{1,1911.7,-4276.77,31.66},{1,1911.7,-4276.77,31.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8824,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{1,1618.44,-4101.76,32.95},{0,1587.89,279.28,-43.02},{0,1587.89,279.28,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8825,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{1,1603.89,-4142.9,33.78},{1,-1246.48,74.26,128.37},{1,-1246.48,74.26,128.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8826,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{1,1660.36,-4107.45,34.62},{1,1945.32,-4330.31,22.1},{1,1945.32,-4330.31,22.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8827,kind="quest",names={enUS="Winter's Presents"},flags=0,spawns={[[{0,-8823.24,543.75,96.76},{0,-5046.5,-816.26,495.22},{0,-14296.0,519.29,9.03},{0,-4914.36,-976.11,501.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8828,kind="quest",names={enUS="Winter's Presents"},flags=0,spawns={[[{0,-8823.24,543.75,96.76},{0,-5046.5,-816.26,495.22},{0,-14296.0,519.29,9.03},{1,1626.74,-4416.81,15.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8829,kind="quest",names={enUS="The Ultimate Deception"},flags=1,spawns={[[{1,-6844.67,727.63,42.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8830,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{0,-8859.14,638.29,96.35},{0,-8859.14,638.29,96.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8831,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{0,-8859.14,638.29,96.35},{0,-8859.14,638.29,96.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8832,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{1,1911.7,-4276.77,31.66},{1,1911.7,-4276.77,31.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8833,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{1,1911.7,-4276.77,31.66},{1,1911.7,-4276.77,31.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8834,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{0,-4814.48,-1055.52,502.27},{0,-4814.48,-1055.52,502.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8835,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{0,-4814.48,-1055.52,502.27},{0,-4814.48,-1055.52,502.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8836,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{1,9965.52,2533.72,1319.0},{1,9965.52,2533.72,1319.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8837,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{1,9965.52,2533.72,1319.0},{1,9965.52,2533.72,1319.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8838,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{0,-4811.98,-1264.85,501.95},{0,-4811.98,-1264.85,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8839,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{0,-4811.98,-1264.85,501.95},{0,-4811.98,-1264.85,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8840,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{0,1587.89,279.28,-43.02},{0,1587.89,279.28,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8841,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{0,1587.89,279.28,-43.02},{0,1587.89,279.28,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8842,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{1,-1246.48,74.26,128.37},{1,-1246.48,74.26,128.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8843,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{1,-1246.48,74.26,128.37},{1,-1246.48,74.26,128.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8844,kind="quest",names={enUS="One Commendation Signet"},flags=0,spawns={[[{1,1945.32,-4330.31,22.1},{1,1945.32,-4330.31,22.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8845,kind="quest",names={enUS="Ten Commendation Signets"},flags=0,spawns={[[{1,1945.32,-4330.31,22.1},{1,1945.32,-4330.31,22.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8846,kind="quest",names={enUS="Five Signets for War Supplies"},flags=0,spawns={[[{0,-5014.82,-1177.38,501.67},{0,-5014.82,-1177.38,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8847,kind="quest",names={enUS="Ten Signets for War Supplies"},flags=0,spawns={[[{0,-5014.82,-1177.38,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8848,kind="quest",names={enUS="Fifteen Signets for War Supplies"},flags=0,spawns={[[{0,-5014.82,-1177.38,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8849,kind="quest",names={enUS="Twenty Signets for War Supplies"},flags=0,spawns={[[{0,-5014.82,-1177.38,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8850,kind="quest",names={enUS="Thirty Signets for War Supplies"},flags=0,spawns={[[{0,-5014.82,-1177.38,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8851,kind="quest",names={enUS="Five Signets for War Supplies"},flags=0,spawns={[[{1,1643.9,-4098.41,33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8852,kind="quest",names={enUS="Ten Signets for War Supplies"},flags=0,spawns={[[{1,1643.9,-4098.41,33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8853,kind="quest",names={enUS="Fifteen Signets for War Supplies"},flags=0,spawns={[[{1,1643.9,-4098.41,33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8854,kind="quest",names={enUS="Twenty Signets for War Supplies"},flags=0,spawns={[[{1,1643.9,-4098.41,33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8855,kind="quest",names={enUS="Thirty Signets for War Supplies"},flags=0,spawns={[[{1,1643.9,-4098.41,33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8857,kind="quest",names={enUS="Secrets of the Colossus - Ashi"},flags=0,spawns={[[{1,-6824.03,813.17,51.44},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8858,kind="quest",names={enUS="Secrets of the Colossus - Regal"},flags=0,spawns={[[{1,-6825.01,811.39,51.85},{0,-6501.13,-1173.36,325.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8859,kind="quest",names={enUS="Secrets of the Colossus - Zora"},flags=0,spawns={[[{1,-6826.11,813.57,51.64},{0,2303.82,-5349.5,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8860,kind="quest",names={enUS="New Year Celebrations!"},flags=0,spawns={[[{0,-8823.24,543.75,96.76},{0,-5046.5,-816.26,495.22},{0,-14296.0,519.29,9.03},{0,-8867.79,673.67,97.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8861,kind="quest",names={enUS="New Year Celebrations!"},flags=0,spawns={[[{0,-8823.24,543.75,96.76},{0,-5046.5,-816.26,495.22},{0,-14296.0,519.29,9.03},{1,-1300.28,38.49,129.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8862,kind="quest",names={enUS="Elune's Candle"},flags=0,spawns={[[{1,7948.88,-2619.7,492.72},{1,7948.88,-2619.7,492.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8863,kind="quest",names={enUS="Festival Dumplings"},flags=0,spawns={[[{1,7948.88,-2619.7,492.72},{1,7948.88,-2619.7,492.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8864,kind="quest",names={enUS="Festive Lunar Dresses"},flags=0,spawns={[[{1,7948.88,-2619.7,492.72},{1,7948.88,-2619.7,492.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8865,kind="quest",names={enUS="Festive Lunar Pant Suits"},flags=0,spawns={[[{1,7948.88,-2619.7,492.72},{1,7948.88,-2619.7,492.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8866,kind="quest",names={enUS="Bronzebeard the Elder"},flags=0,spawns={[[{0,-4659.2,-944.43,500.46},{0,-4659.2,-944.43,500.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8867,kind="quest",names={enUS="Lunar Fireworks"},flags=0,spawns={[[{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05},{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8868,kind="quest",names={enUS="Elune's Blessing"},flags=0,spawns={[[{1,7948.88,-2619.7,492.72},{1,7948.88,-2619.7,492.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8870,kind="quest",names={enUS="The Lunar Festival"},flags=2,spawns={[[{0,-8745.4,1078.03,90.86},{0,-4894.18,-958.15,501.54},{0,-4657.51,-957.6,500.46},{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8871,kind="quest",names={enUS="The Lunar Festival"},flags=2,spawns={[[{0,-8745.4,1078.03,90.86},{0,-4894.18,-958.15,501.54},{0,-4657.51,-957.6,500.46},{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8872,kind="quest",names={enUS="The Lunar Festival"},flags=2,spawns={[[{0,-8745.4,1078.03,90.86},{0,-4894.18,-958.15,501.54},{0,-4657.51,-957.6,500.46},{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8873,kind="quest",names={enUS="The Lunar Festival"},flags=2,spawns={[[{1,1614.23,-4395.6,10.38},{1,-1036.33,-233.7,160.02},{1,-1291.3,116.18,131.22},{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8874,kind="quest",names={enUS="The Lunar Festival"},flags=2,spawns={[[{1,1614.23,-4395.6,10.38},{1,-1036.33,-233.7,160.02},{1,-1291.3,116.18,131.22},{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8875,kind="quest",names={enUS="The Lunar Festival"},flags=2,spawns={[[{1,1614.23,-4395.6,10.38},{1,-1036.33,-233.7,160.02},{1,-1291.3,116.18,131.22},{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8876,kind="quest",names={enUS="Small Rockets"},flags=0,spawns={[[{1,7947.82,-2622.94,492.85},{1,7947.82,-2622.94,492.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8877,kind="quest",names={enUS="Firework Launcher"},flags=0,spawns={[[{1,7947.82,-2622.94,492.85},{1,7947.82,-2622.94,492.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8878,kind="quest",names={enUS="Festive Recipes"},flags=0,spawns={[[{1,7947.82,-2622.94,492.85},{1,7947.82,-2622.94,492.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8879,kind="quest",names={enUS="Large Rockets"},flags=0,spawns={[[{1,7947.82,-2622.94,492.85},{1,7947.82,-2622.94,492.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8880,kind="quest",names={enUS="Cluster Rockets"},flags=0,spawns={[[{1,7947.82,-2622.94,492.85},{1,7947.82,-2622.94,492.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8881,kind="quest",names={enUS="Large Cluster Rockets"},flags=0,spawns={[[{1,7947.82,-2622.94,492.85},{1,7947.82,-2622.94,492.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8882,kind="quest",names={enUS="Cluster Launcher"},flags=0,spawns={[[{1,7947.82,-2622.94,492.85},{1,7947.82,-2622.94,492.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8883,kind="quest",names={enUS="Valadar Starsong"},flags=0,spawns={[[{0,1647.51,243.69,62.67},{1,1974.7,-4264.86,32.2},{1,-1046.25,-225.61,160.05},{1,7948.88,-2619.7,492.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8893,kind="quest",names={enUS="The Super Egg-O-Matic"},flags=0,spawns={[[{1,-7115.47,-3833.45,9.45},{1,-7115.47,-3833.45,9.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8897,kind="quest",names={enUS="Dearest Colara,"},flags=0,spawns={[[{0,-8813.1,613.86,95.25},{0,-8870.16,650.8,96.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8898,kind="quest",names={enUS="Dearest Colara,"},flags=0,spawns={[[{0,-4918.69,-971.67,501.56},{0,-8870.16,650.8,96.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8899,kind="quest",names={enUS="Dearest Colara,"},flags=0,spawns={[[{1,9939.5,2494.36,1317.7},{0,-8870.16,650.8,96.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8900,kind="quest",names={enUS="Dearest Elenia,"},flags=0,spawns={[[{1,1617.32,-4399.98,11.51},{0,1588.39,231.04,-52.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8901,kind="quest",names={enUS="Dearest Elenia,"},flags=0,spawns={[[{1,-1268.37,49.41,128.26},{0,1588.39,231.04,-52.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8902,kind="quest",names={enUS="Dearest Elenia,"},flags=0,spawns={[[{0,2045.68,292.21,55.84},{0,1588.39,231.04,-52.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8903,kind="quest",names={enUS="Dangerous Love"},flags=0,spawns={[[{0,-8864.16,647.05,96.68},{0,-8864.16,647.05,96.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8904,kind="quest",names={enUS="Dangerous Love"},flags=0,spawns={[[{0,1591.72,233.59,-52.06},{0,1591.72,233.59,-52.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8905,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8906,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8907,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8908,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8909,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8910,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8911,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8912,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8913,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8914,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8915,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8916,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8917,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8918,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8919,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8920,kind="quest",names={enUS="An Earnest Proposition"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8921,kind="quest",names={enUS="The Ectoplasmic Distiller"},flags=0,spawns={[[{1,-7127.41,-3838.92,9.05},{1,-7127.41,-3838.92,9.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8922,kind="quest",names={enUS="A Supernatural Device"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{1,-7127.41,-3838.92,9.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8923,kind="quest",names={enUS="A Supernatural Device"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,-7127.41,-3838.92,9.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8924,kind="quest",names={enUS="Hunting for Ectoplasm"},flags=0,spawns={[[{1,-7127.41,-3838.92,9.05},{1,-7127.41,-3838.92,9.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8925,kind="quest",names={enUS="A Portable Power Source"},flags=0,spawns={[[{1,-7127.41,-3838.92,9.05},{1,-7127.41,-3838.92,9.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8926,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8927,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8928,kind="quest",names={enUS="A Shifty Merchant"},flags=0,spawns={[[{1,-7127.41,-3838.92,9.05},{1,-7127.41,-3838.92,9.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8929,kind="quest",names={enUS="In Search of Anthion"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,3357.47,-3379.74,144.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8930,kind="quest",names={enUS="In Search of Anthion"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{0,3357.47,-3379.74,144.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8931,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8932,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8933,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8934,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8935,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8936,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8937,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8938,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8939,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8940,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8941,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8942,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8943,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8944,kind="quest",names={enUS="Just Compensation"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8945,kind="quest",names={enUS="Dead Man's Plea"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8946,kind="quest",names={enUS="Proof of Life"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8947,kind="quest",names={enUS="Anthion's Strange Request"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,3357.47,-3379.74,144.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8948,kind="quest",names={enUS="Anthion's Old Friend"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{429,122.67,444.58,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8949,kind="quest",names={enUS="Falrin's Vendetta"},flags=0,spawns={[[{429,122.67,444.58,-48.38},{429,122.67,444.58,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8950,kind="quest",names={enUS="The Instigator's Enchantment"},flags=0,spawns={[[{429,122.67,444.58,-48.38},{429,122.67,444.58,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8951,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8952,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8953,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8954,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8955,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8956,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8957,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8958,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8959,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8960,kind="quest",names={enUS="Bodley's Unfortunate Fate"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8961,kind="quest",names={enUS="Three Kings of Flame"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8962,kind="quest",names={enUS="Components of Importance"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8963,kind="quest",names={enUS="Components of Importance"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8964,kind="quest",names={enUS="Components of Importance"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8965,kind="quest",names={enUS="Components of Importance"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8966,kind="quest",names={enUS="The Left Piece of Lord Valthalak's Amulet"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8967,kind="quest",names={enUS="The Left Piece of Lord Valthalak's Amulet"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8968,kind="quest",names={enUS="The Left Piece of Lord Valthalak's Amulet"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8969,kind="quest",names={enUS="The Left Piece of Lord Valthalak's Amulet"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8970,kind="quest",names={enUS="I See Alcaz Island In Your Future..."},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8977,kind="quest",names={enUS="Return to Deliana"},flags=0,spawns={[[{1,-7127.41,-3838.92,9.05},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8978,kind="quest",names={enUS="Return to Mokvar"},flags=0,spawns={[[{1,-7127.41,-3838.92,9.05},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8979,kind="quest",names={enUS="Fenstad's Hunch"},flags=0,spawns={[[{0,1591.72,233.59,-52.06},{0,1442.86,392.13,-84.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8980,kind="quest",names={enUS="Zinge's Assessment"},flags=0,spawns={[[{0,1442.86,392.13,-84.9},{0,1591.72,233.59,-52.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8981,kind="quest",names={enUS="Gift Giving"},flags=0,spawns={[[{0,1302.19,343.65,-64.94},{1,9670.28,2534.94,1360.08},{0,-4867.87,-1032.22,502.27},{0,1302.19,343.65,-64.94},{1,9670.28,2534.94,1360.08},{0,-4867.87,-1032.22,502.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8982,kind="quest",names={enUS="Tracing the Source"},flags=0,spawns={[[{0,1591.72,233.59,-52.06},{0,1635.4,223.33,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8983,kind="quest",names={enUS="Tracing the Source"},flags=0,spawns={[[{0,1635.4,223.33,-43.02},{0,1696.74,189.56,-62.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8984,kind="quest",names={enUS="The Source Revealed"},flags=0,spawns={[[{0,1696.74,189.56,-62.17},{0,90.3,-1723.58,220.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8985,kind="quest",names={enUS="More Components of Importance"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8986,kind="quest",names={enUS="More Components of Importance"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8987,kind="quest",names={enUS="More Components of Importance"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8988,kind="quest",names={enUS="More Components of Importance"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8989,kind="quest",names={enUS="The Right Piece of Lord Valthalak's Amulet"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8990,kind="quest",names={enUS="The Right Piece of Lord Valthalak's Amulet"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8991,kind="quest",names={enUS="The Right Piece of Lord Valthalak's Amulet"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8992,kind="quest",names={enUS="The Right Piece of Lord Valthalak's Amulet"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8993,kind="quest",names={enUS="Gift Giving"},flags=0,spawns={[[{0,1302.19,343.65,-64.94},{1,9670.28,2534.94,1360.08},{0,-4867.87,-1032.22,502.27},{0,1302.19,343.65,-64.94},{1,9670.28,2534.94,1360.08},{0,-4867.87,-1032.22,502.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8994,kind="quest",names={enUS="Final Preparations"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8995,kind="quest",names={enUS="Mea Culpa, Lord Valthalak"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8996,kind="quest",names={enUS="Return to Bodley"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8997,kind="quest",names={enUS="Back to the Beginning"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8998,kind="quest",names={enUS="Back to the Beginning"},flags=0,spawns={[[{0,-7534.79,-1212.62,285.44},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8999,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9000,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9001,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9002,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9003,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9004,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9005,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9006,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{0,-4846.98,-1057.77,502.19},{0,-4846.98,-1057.77,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9007,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9008,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9009,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9010,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9011,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9012,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9013,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9014,kind="quest",names={enUS="Saving the Best for Last"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9015,kind="quest",names={enUS="The Challenge"},flags=0,spawns={[[{429,122.67,444.58,-48.38},{0,3357.47,-3379.74,144.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9016,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9017,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9018,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9019,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9020,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9021,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9022,kind="quest",names={enUS="Anthion's Parting Words"},flags=0,spawns={[[{0,3357.47,-3379.74,144.87},{1,1915.67,-4170.77,41.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9023,kind="quest",names={enUS="The Perfect Poison"},flags=0,spawns={[[{1,-6867.52,721.72,45.75},{1,-6867.52,721.72,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9024,kind="quest",names={enUS="Aristan's Hunch"},flags=0,spawns={[[{0,-8864.16,647.05,96.68},{0,-8857.69,625.5,96.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9025,kind="quest",names={enUS="Morgan's Discovery"},flags=0,spawns={[[{0,-8857.69,625.5,96.17},{0,-8864.16,647.05,96.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9026,kind="quest",names={enUS="Tracing the Source"},flags=0,spawns={[[{0,-8864.16,647.05,96.68},{0,-8867.79,673.67,97.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9027,kind="quest",names={enUS="Tracing the Source"},flags=0,spawns={[[{0,-8867.79,673.67,97.99},{0,-8691.85,840.51,98.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9028,kind="quest",names={enUS="The Source Revealed"},flags=2,spawns={[[{0,-8691.85,840.51,98.69},{0,90.3,-1723.58,220.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9029,kind="quest",names={enUS="A Bubbling Cauldron"},flags=0,spawns={[[{0,87.64,-1724.96,220.19},{0,87.64,-1724.96,220.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9032,kind="quest",names={enUS="Bodley's Unfortunate Fate"},flags=0,spawns={[[{1,1915.67,-4170.77,41.01},{0,-7534.79,-1212.62,285.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9033,kind="quest",names={enUS="Echoes of War"},flags=0,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9034,kind="quest",names={enUS="Dreadnaught Breastplate"},flags=2,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9036,kind="quest",names={enUS="Dreadnaught Legplates"},flags=2,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9037,kind="quest",names={enUS="Dreadnaught Helmet"},flags=2,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9038,kind="quest",names={enUS="Dreadnaught Pauldrons"},flags=2,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9039,kind="quest",names={enUS="Dreadnaught Sabatons"},flags=2,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9040,kind="quest",names={enUS="Dreadnaught Gauntlets"},flags=2,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9041,kind="quest",names={enUS="Dreadnaught Waistguard"},flags=2,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9042,kind="quest",names={enUS="Dreadnaught Bracers"},flags=2,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9043,kind="quest",names={enUS="Redemption Tunic"},flags=2,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9044,kind="quest",names={enUS="Redemption Legguards"},flags=2,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9045,kind="quest",names={enUS="Redemption Headpiece"},flags=2,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9046,kind="quest",names={enUS="Redemption Spaulders"},flags=2,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9047,kind="quest",names={enUS="Redemption Boots"},flags=2,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9048,kind="quest",names={enUS="Redemption Handguards"},flags=2,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9049,kind="quest",names={enUS="Redemption Girdle"},flags=2,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9050,kind="quest",names={enUS="Redemption Wristguards"},flags=2,spawns={[[{0,2298.86,-5341.83,90.88},{0,2298.86,-5341.83,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9051,kind="quest",names={enUS="Toxic Test"},flags=0,spawns={[[{1,-7840.34,-2117.32,-254.27},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9052,kind="quest",names={enUS="Bloodpetal Poison"},flags=0,spawns={[[{1,-7840.34,-2117.32,-254.27},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9053,kind="quest",names={enUS="A Better Ingredient"},flags=0,spawns={[[{1,-7840.34,-2117.32,-254.27},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9054,kind="quest",names={enUS="Cryptstalker Tunic"},flags=2,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9055,kind="quest",names={enUS="Cryptstalker Legguards"},flags=2,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9056,kind="quest",names={enUS="Cryptstalker Headpiece"},flags=2,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9057,kind="quest",names={enUS="Cryptstalker Spaulders"},flags=2,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9058,kind="quest",names={enUS="Cryptstalker Boots"},flags=2,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9059,kind="quest",names={enUS="Cryptstalker Handguards"},flags=2,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9060,kind="quest",names={enUS="Cryptstalker Girdle"},flags=2,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9061,kind="quest",names={enUS="Cryptstalker Wristguards"},flags=2,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9063,kind="quest",names={enUS="Torwa Pathfinder"},flags=0,spawns={[[{1,-1039.41,-281.56,159.11},{1,-1037.98,-288.51,159.11},{1,10179.0,2563.98,1340.13},{1,10186.3,2570.38,1326.05},{0,-8776.3,1100.09,92.63},{0,-8741.68,1095.5,93.8},{1,-4325.8,160.51,34.2},{1,6192.75,-1919.04,569.57},{1,7867.13,-2593.73,486.92},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9068,kind="quest",names={enUS="Earthshatter Tunic"},flags=2,spawns={[[{0,2276.66,-5325.3,88.79},{0,2276.66,-5325.3,88.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9069,kind="quest",names={enUS="Earthshatter Legguards"},flags=2,spawns={[[{0,2276.66,-5325.3,88.79},{0,2276.66,-5325.3,88.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9070,kind="quest",names={enUS="Earthshatter Headpiece"},flags=2,spawns={[[{0,2276.66,-5325.3,88.79},{0,2276.66,-5325.3,88.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9071,kind="quest",names={enUS="Earthshatter Spaulders"},flags=2,spawns={[[{0,2276.66,-5325.3,88.79},{0,2276.66,-5325.3,88.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9072,kind="quest",names={enUS="Earthshatter Boots"},flags=2,spawns={[[{0,2276.66,-5325.3,88.79},{0,2276.66,-5325.3,88.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9073,kind="quest",names={enUS="Earthshatter Handguards"},flags=2,spawns={[[{0,2276.66,-5325.3,88.79},{0,2276.66,-5325.3,88.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9074,kind="quest",names={enUS="Earthshatter Girdle"},flags=2,spawns={[[{0,2276.66,-5325.3,88.79},{0,2276.66,-5325.3,88.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9075,kind="quest",names={enUS="Earthshatter Wristguards"},flags=2,spawns={[[{0,2276.66,-5325.3,88.79},{0,2276.66,-5325.3,88.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9077,kind="quest",names={enUS="Bonescythe Breastplate"},flags=2,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9078,kind="quest",names={enUS="Bonescythe Legplates"},flags=2,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9079,kind="quest",names={enUS="Bonescythe Helmet"},flags=2,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9080,kind="quest",names={enUS="Bonescythe Pauldrons"},flags=2,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9081,kind="quest",names={enUS="Bonescythe Sabatons"},flags=2,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9082,kind="quest",names={enUS="Bonescythe Gauntlets"},flags=2,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9083,kind="quest",names={enUS="Bonescythe Waistguard"},flags=2,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9084,kind="quest",names={enUS="Bonescythe Bracers"},flags=2,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9085,kind="quest",names={enUS="Shadows of Doom"},flags=0,spawns={[[{0,2240.87,-5317.26,82.25},{0,2240.87,-5317.26,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9086,kind="quest",names={enUS="Dreamwalker Tunic"},flags=2,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9087,kind="quest",names={enUS="Dreamwalker Legguards"},flags=2,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9088,kind="quest",names={enUS="Dreamwalker Headpiece"},flags=2,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9089,kind="quest",names={enUS="Dreamwalker Spaulders"},flags=2,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9090,kind="quest",names={enUS="Dreamwalker Boots"},flags=2,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9091,kind="quest",names={enUS="Dreamwalker Handguards"},flags=2,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9092,kind="quest",names={enUS="Dreamwalker Girdle"},flags=2,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9093,kind="quest",names={enUS="Dreamwalker Wristguards"},flags=2,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9094,kind="quest",names={enUS="Argent Dawn Gloves"},flags=0,spawns={[[{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55},{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9095,kind="quest",names={enUS="Frostfire Robe"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9096,kind="quest",names={enUS="Frostfire Leggings"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9097,kind="quest",names={enUS="Frostfire Circlet"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9098,kind="quest",names={enUS="Frostfire Shoulderpads"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9099,kind="quest",names={enUS="Frostfire Sandals"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9100,kind="quest",names={enUS="Frostfire Gloves"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9101,kind="quest",names={enUS="Frostfire Belt"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9102,kind="quest",names={enUS="Frostfire Bindings"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9103,kind="quest",names={enUS="Plagueheart Robe"},flags=2,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9104,kind="quest",names={enUS="Plagueheart Leggings"},flags=2,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9105,kind="quest",names={enUS="Plagueheart Circlet"},flags=2,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9106,kind="quest",names={enUS="Plagueheart Shoulderpads"},flags=2,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9107,kind="quest",names={enUS="Plagueheart Sandals"},flags=2,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9108,kind="quest",names={enUS="Plagueheart Gloves"},flags=2,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9109,kind="quest",names={enUS="Plagueheart Belt"},flags=2,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9110,kind="quest",names={enUS="Plagueheart Bindings"},flags=2,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9111,kind="quest",names={enUS="Robe of Faith"},flags=2,spawns={[[{0,2298.9,-5339.02,90.88},{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9112,kind="quest",names={enUS="Leggings of Faith"},flags=2,spawns={[[{0,2298.9,-5339.02,90.88},{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9113,kind="quest",names={enUS="Circlet of Faith"},flags=2,spawns={[[{0,2298.9,-5339.02,90.88},{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9114,kind="quest",names={enUS="Shoulderpads of Faith"},flags=2,spawns={[[{0,2298.9,-5339.02,90.88},{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9115,kind="quest",names={enUS="Sandals of Faith"},flags=2,spawns={[[{0,2298.9,-5339.02,90.88},{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9116,kind="quest",names={enUS="Gloves of Faith"},flags=2,spawns={[[{0,2298.9,-5339.02,90.88},{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9117,kind="quest",names={enUS="Belt of Faith"},flags=2,spawns={[[{0,2298.9,-5339.02,90.88},{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9118,kind="quest",names={enUS="Bindings of Faith"},flags=2,spawns={[[{0,2298.9,-5339.02,90.88},{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9120,kind="quest",names={enUS="The Fall of Kel'Thuzad"},flags=1,spawns={[[{0,2298.9,-5339.02,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9121,kind="quest",names={enUS="The Dread Citadel - Naxxramas"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9122,kind="quest",names={enUS="The Dread Citadel - Naxxramas"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9123,kind="quest",names={enUS="The Dread Citadel - Naxxramas"},flags=2,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9124,kind="quest",names={enUS="Cryptstalker Armor Doesn't Make Itself..."},flags=0,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9125,kind="quest",names={enUS="Crypt Fiend Parts"},flags=0,spawns={[[{0,2288.55,-5340.35,90.96},{0,2288.55,-5340.35,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9126,kind="quest",names={enUS="Bonescythe Digs"},flags=0,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9127,kind="quest",names={enUS="Bone Fragments"},flags=0,spawns={[[{0,2289.73,-5337.32,90.96},{0,2289.73,-5337.32,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9128,kind="quest",names={enUS="The Elemental Equation"},flags=0,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9129,kind="quest",names={enUS="Core of Elements"},flags=0,spawns={[[{0,2296.01,-5340.98,90.88},{0,2296.01,-5340.98,90.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9131,kind="quest",names={enUS="Binding the Dreadnaught"},flags=0,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9132,kind="quest",names={enUS="Dark Iron Scraps"},flags=0,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9136,kind="quest",names={enUS="Savage Flora"},flags=0,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9137,kind="quest",names={enUS="Savage Fronds"},flags=0,spawns={[[{0,2277.14,-5328.59,88.83},{0,2277.14,-5328.59,88.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9141,kind="quest",names={enUS="They Call Me \"The Rooster\""},flags=0,spawns={[[{0,2314.55,-5322.86,82.05},{0,2314.55,-5322.86,82.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9142,kind="quest",names={enUS="Craftsman's Writ"},flags=0,spawns={[[{0,2314.55,-5322.86,82.05},{0,2314.55,-5322.86,82.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9153,kind="quest",names={enUS="Under the Shadow"},flags=0,spawns={[[{0,2240.87,-5317.26,82.25},{0,2240.87,-5317.26,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9154,kind="quest",names={enUS="Light's Hope Chapel"},flags=0,spawns={[[{0,-8832.87,642.78,94.81},{0,-4928.73,-982.99,501.55},{0,-4894.5,-949.38,501.55},{0,1578.88,238.56,-61.99},{1,1584.58,-4416.35,8.3},{1,-1258.69,67.87,127.66},{0,2242.44,-5317.31,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9165,kind="quest",names={enUS="Writ of Safe Passage"},flags=0,spawns={[[{0,2305.29,-5286.12,82.06},{0,2314.55,-5322.86,82.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9178,kind="quest",names={enUS="Craftsman's Writ - Dense Weightstone"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9179,kind="quest",names={enUS="Craftsman's Writ - Imperial Plate Chest"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9181,kind="quest",names={enUS="Craftsman's Writ - Volcanic Hammer"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9182,kind="quest",names={enUS="Craftsman's Writ - Huge Thorium Battleaxe"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9183,kind="quest",names={enUS="Craftsman's Writ - Radiant Circlet"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9184,kind="quest",names={enUS="Craftsman's Writ - Wicked Leather Headband"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9185,kind="quest",names={enUS="Craftsman's Writ - Rugged Armor Kit"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9186,kind="quest",names={enUS="Craftsman's Writ - Wicked Leather Belt"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9187,kind="quest",names={enUS="Craftsman's Writ - Runic Leather Pants"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9188,kind="quest",names={enUS="Craftsman's Writ - Brightcloth Pants"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9190,kind="quest",names={enUS="Craftsman's Writ - Runecloth Boots"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9191,kind="quest",names={enUS="Craftsman's Writ - Runecloth Bag"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9194,kind="quest",names={enUS="Craftsman's Writ - Runecloth Robe"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9195,kind="quest",names={enUS="Craftsman's Writ - Goblin Sapper Charge"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9196,kind="quest",names={enUS="Craftsman's Writ - Thorium Grenade"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9197,kind="quest",names={enUS="Craftsman's Writ - Gnomish Battle Chicken"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9198,kind="quest",names={enUS="Craftsman's Writ - Thorium Tube"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9200,kind="quest",names={enUS="Craftsman's Writ - Major Mana Potion"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9201,kind="quest",names={enUS="Craftsman's Writ - Greater Arcane Protection Potion"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9202,kind="quest",names={enUS="Craftsman's Writ - Major Healing Potion"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9203,kind="quest",names={enUS="Craftsman's Writ - Flask of Petrification"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9204,kind="quest",names={enUS="Craftsman's Writ - Stonescale Eel"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9205,kind="quest",names={enUS="Craftsman's Writ - Plated Armorfish"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9206,kind="quest",names={enUS="Craftsman's Writ - Lightning Eel"},flags=1,spawns={[[{0,2302.23,-5296.91,82.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9208,kind="quest",names={enUS="The Savage Guard - Arcanum of Protection"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9209,kind="quest",names={enUS="The Savage Guard - Arcanum of Rapidity"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9210,kind="quest",names={enUS="The Savage Guard - Arcanum of Focus"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9211,kind="quest",names={enUS="The Ice Guard"},flags=0,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9213,kind="quest",names={enUS="The Shadow Guard"},flags=0,spawns={[[{0,2296.98,-5335.87,90.96},{0,2296.98,-5335.87,90.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9221,kind="quest",names={enUS="Superior Armaments of Battle - Friend of the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9222,kind="quest",names={enUS="Epic Armaments of Battle - Friend of the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9223,kind="quest",names={enUS="Superior Armaments of Battle - Honored Amongst the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9224,kind="quest",names={enUS="Epic Armaments of Battle - Honored Amongst the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9225,kind="quest",names={enUS="Epic Armaments of Battle - Revered Amongst the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9226,kind="quest",names={enUS="Superior Armaments of Battle - Revered Amongst the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9227,kind="quest",names={enUS="Superior Armaments of Battle - Exalted Amongst the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9228,kind="quest",names={enUS="Epic Armaments of Battle - Exalted Amongst the Dawn"},flags=2,spawns={[[{0,2251.3,-5344.98,87.01},{0,2251.3,-5344.98,87.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9229,kind="quest",names={enUS="The Fate of Ramaladni"},flags=0,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9230,kind="quest",names={enUS="Ramaladni's Icy Grasp"},flags=0,spawns={[[{0,2300.91,-5351.64,91.66},{0,2300.91,-5351.64,91.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9232,kind="quest",names={enUS="The Only Song I Know..."},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9233,kind="quest",names={enUS="Omarion's Handbook"},flags=1,spawns={[[{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9234,kind="quest",names={enUS="Icebane Gauntlets"},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9235,kind="quest",names={enUS="Icebane Bracers"},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9236,kind="quest",names={enUS="Icebane Breastplate"},flags=2,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9237,kind="quest",names={enUS="Glacial Cloak"},flags=2,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9238,kind="quest",names={enUS="Glacial Wrists"},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9239,kind="quest",names={enUS="Glacial Gloves"},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9240,kind="quest",names={enUS="Glacial Vest"},flags=2,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9241,kind="quest",names={enUS="Polar Bracers"},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9242,kind="quest",names={enUS="Polar Gloves"},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9243,kind="quest",names={enUS="Polar Tunic"},flags=2,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9244,kind="quest",names={enUS="Icy Scale Bracers"},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9245,kind="quest",names={enUS="Icy Scale Gauntlets"},flags=0,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9246,kind="quest",names={enUS="Icy Scale Breastplate"},flags=2,spawns={[[{0,2261.17,-5321.3,81.95},{0,2261.17,-5321.3,81.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9247,kind="quest",names={enUS="The Keeper's Call"},flags=1,spawns={[[{0,2242.44,-5317.31,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9248,kind="quest",names={enUS="A Humble Offering"},flags=2,spawns={[[{1,-6844.67,727.63,42.62},{1,-6844.67,727.63,42.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9250,kind="quest",names={enUS="Frame of Atiesh"},flags=1,spawns={[[{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9251,kind="quest",names={enUS="Atiesh, the Befouled Greatstaff"},flags=0,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9257,kind="quest",names={enUS="Atiesh, Greatstaff of the Guardian"},flags=0,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9259,kind="quest",names={enUS="Traitor to the Bloodsail"},flags=2,spawns={[[{0,-14184.4,192.76,20.69},{0,-14184.4,192.76,20.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9260,kind="quest",names={enUS="Investigate the Scourge of Stormwind"},flags=0,spawns={[[{0,-8955.32,523.41,96.44},{0,-8955.32,523.41,96.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9261,kind="quest",names={enUS="Investigate the Scourge of Ironforge"},flags=0,spawns={[[{0,-5027.18,-806.98,496.48},{0,-5027.18,-806.98,496.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9262,kind="quest",names={enUS="Investigate the Scourge of Darnassus"},flags=0,spawns={[[{1,9939.37,2114.4,1328.61},{1,9939.37,2114.4,1328.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9263,kind="quest",names={enUS="Investigate the Scourge of Orgrimmar"},flags=0,spawns={[[{1,1512.33,-4403.79,19.53},{1,1512.33,-4403.79,19.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9264,kind="quest",names={enUS="Investigate the Scourge of Thunder Bluff"},flags=0,spawns={[[{1,-1346.69,192.28,61.57},{1,-1346.69,192.28,61.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9265,kind="quest",names={enUS="Investigate the Scourge of the Undercity"},flags=0,spawns={[[{0,1736.87,239.56,62.79},{0,1736.87,239.56,62.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9266,kind="quest",names={enUS="Making Amends"},flags=2,spawns={[[{1,6652.99,-4560.46,717.6},{1,6652.99,-4560.46,717.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9267,kind="quest",names={enUS="Mending Old Wounds"},flags=2,spawns={[[{1,-944.93,-3580.12,27.58},{1,-944.93,-3580.12,27.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9268,kind="quest",names={enUS="War at Sea"},flags=2,spawns={[[{1,-7082.3,-3697.1,9.53},{1,-7082.3,-3697.1,9.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9269,kind="quest",names={enUS="Atiesh, Greatstaff of the Guardian"},flags=0,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9270,kind="quest",names={enUS="Atiesh, Greatstaff of the Guardian"},flags=0,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9271,kind="quest",names={enUS="Atiesh, Greatstaff of the Guardian"},flags=0,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9272,kind="quest",names={enUS="Dressing the Part"},flags=2,spawns={[[{0,-15024.5,269.35,7.52},{0,-15024.5,269.35,7.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9292,kind="quest",names={enUS="Cracked Necrotic Crystal"},flags=0,spawns={[[{0,-8955.32,523.41,96.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9295,kind="quest",names={enUS="Letter from the Front"},flags=1,spawns={[[{0,2242.44,-5317.31,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9299,kind="quest",names={enUS="Note from the Front"},flags=1,spawns={[[{0,2242.44,-5317.31,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9300,kind="quest",names={enUS="Page from the Front"},flags=1,spawns={[[{0,2242.44,-5317.31,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9301,kind="quest",names={enUS="Envelope from the Front"},flags=1,spawns={[[{0,2242.44,-5317.31,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9302,kind="quest",names={enUS="Missive from the Front"},flags=1,spawns={[[{0,2242.44,-5317.31,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9304,kind="quest",names={enUS="Document from the Front"},flags=1,spawns={[[{0,2242.44,-5317.31,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9310,kind="quest",names={enUS="Faint Necrotic Crystal"},flags=0,spawns={[[{0,1736.87,239.56,62.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9317,kind="quest",names={enUS="Consecrated Sharpening Stones"},flags=0,spawns={[[{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55},{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9318,kind="quest",names={enUS="Blessed Wizard Oil"},flags=0,spawns={[[{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55},{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9319,kind="quest",names={enUS="A Light in Dark Places"},flags=0,spawns={[[{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82},{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9320,kind="quest",names={enUS="Major Mana Potion"},flags=0,spawns={[[{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59},{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9321,kind="quest",names={enUS="Major Healing Potion"},flags=0,spawns={[[{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55},{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9322,kind="quest",names={enUS="Wild Fires in Kalimdor"},flags=0,spawns={[[{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82},{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9323,kind="quest",names={enUS="Wild Fires in the Eastern Kingdoms"},flags=0,spawns={[[{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82},{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9324,kind="quest",names={enUS="Stealing Orgrimmar's Flame"},flags=1,spawns={[[{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9325,kind="quest",names={enUS="Stealing Thunder Bluff's Flame"},flags=1,spawns={[[{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9326,kind="quest",names={enUS="Stealing the Undercity's Flame"},flags=1,spawns={[[{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9330,kind="quest",names={enUS="Stealing Stormwind's Flame"},flags=1,spawns={[[{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9331,kind="quest",names={enUS="Stealing Ironforge's Flame"},flags=1,spawns={[[{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9332,kind="quest",names={enUS="Stealing Darnassus's Flame"},flags=1,spawns={[[{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9333,kind="quest",names={enUS="Argent Dawn Gloves"},flags=0,spawns={[[{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59},{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9334,kind="quest",names={enUS="Blessed Wizard Oil"},flags=0,spawns={[[{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59},{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9335,kind="quest",names={enUS="Consecrated Sharpening Stones"},flags=0,spawns={[[{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59},{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9336,kind="quest",names={enUS="Major Healing Potion"},flags=0,spawns={[[{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59},{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9337,kind="quest",names={enUS="Major Mana Potion"},flags=0,spawns={[[{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55},{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9338,kind="quest",names={enUS="Allegiance to Cenarion Circle"},flags=0,spawns={[[{1,-6802.81,796.45,51.36},{1,-6802.81,796.45,51.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9339,kind="quest",names={enUS="A Thief's Reward"},flags=0,spawns={[[{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59},{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9341,kind="quest",names={enUS="Tabard of the Argent Dawn"},flags=0,spawns={[[{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55},{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9343,kind="quest",names={enUS="Tabard of the Argent Dawn"},flags=0,spawns={[[{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59},{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9362,kind="quest",names={enUS="Warlord Krellian"},flags=0,spawns={[[{1,3982.08,-4760.25,304.8},{1,3982.08,-4760.25,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9364,kind="quest",names={enUS="Fragmented Magic"},flags=0,spawns={[[{1,3982.08,-4760.25,304.8},{1,3982.08,-4760.25,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9365,kind="quest",names={enUS="A Thief's Reward"},flags=0,spawns={[[{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18},{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9367,kind="quest",names={enUS="The Festival of Fire"},flags=0,spawns={[[{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18},{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9368,kind="quest",names={enUS="The Festival of Fire"},flags=0,spawns={[[{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59},{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9386,kind="quest",names={enUS="A Light in Dark Places"},flags=0,spawns={[[{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82},{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9388,kind="quest",names={enUS="Flickering Flames in Kalimdor"},flags=0,spawns={[[{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18},{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59},{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9389,kind="quest",names={enUS="Flickering Flames in the Eastern Kingdoms"},flags=0,spawns={[[{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18},{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59},{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9415,kind="quest",names={enUS="Report to Marshal Bluewall"},flags=0,spawns={[[{1,-6764.52,772.22,89.73},{1,-7144.34,1377.83,3.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9416,kind="quest",names={enUS="Report to General Kirika"},flags=0,spawns={[[{1,-6810.62,832.31,50.09},{1,-7573.79,769.7,-17.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9419,kind="quest",names={enUS="Scouring the Desert"},flags=0,spawns={[[{1,-7144.34,1377.83,3.26},{1,-7144.34,1377.83,3.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9422,kind="quest",names={enUS="Scouring the Desert"},flags=0,spawns={[[{1,-7573.79,769.7,-17.66},{1,-7573.79,769.7,-17.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9664,kind="quest",names={enUS="Establishing New Outposts"},flags=0,spawns={[[{0,2267.96,-5332.84,87.27},{0,2267.96,-5332.84,87.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9665,kind="quest",names={enUS="Bolstering Our Defenses"},flags=0,spawns={[[{0,2317.35,-5283.65,81.89},{0,2317.35,-5283.65,81.89}]]}}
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
