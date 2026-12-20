BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16437,kind="npc",names={enUS="Spectral Spirit"},flags=0,spawns={[[{0,-5210.28,-574.28,401.21},{0,-5193.85,-607.42,398.4},{0,-5193.39,-638.08,402.87},{0,-5193.12,-558.7,396.16},{0,-5192.87,-574.93,398.67},{0,-5175.58,-625.29,396.43},{0,-5170.58,-667.44,408.43},{0,-5159.05,-658.8,401.21},{0,-5158.7,-607.25,399.5},{0,-5156.75,-588.14,398.98},{0,-5144.27,-622.65,396.52},{0,-5139.87,-641.97,396.46},{0,-5127.95,-672.58,408.15},{0,-5125.79,-573.42,402.44},{0,-5124.48,-608.45,398.77},{1,-1578.75,46.79,-0.28},{1,-1576.99,79.1,-7.79},{1,-1576.34,21.81,4.11},{1,-1558.21,41.72,7.01},{1,-1558.07,-22.86,8.73},{1,-1544.19,56.88,3.73},{1,-1543.07,89.15,-1.02},{1,-1542.7,22.58,12.61},{1,-1523.34,54.3,6.27},{1,-1522.45,42.59,10.25},{1,-1509.13,91.33,3.28},{1,-1507.26,75.99,6.12},{1,-1491.41,58.64,12.22},{1,-1488.16,90.97,6.65},{1,-1473.9,7.46,26.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16438,kind="npc",names={enUS="Skeletal Trooper"},flags=0,spawns={[[{0,-5210.48,-612.78,405.83},{0,-5210.41,-609.39,405.46},{0,-5193.67,-589.22,398.73},{0,-5192.42,-625.46,400.09},{0,-5191.67,-662.5,414.18},{0,-5177.41,-590.89,397.78},{0,-5177.37,-551.87,398.44},{0,-5176.08,-646.35,400.25},{0,-5173.44,-574.82,396.75},{0,-5172.56,-607.5,397.49},{0,-5159.18,-644.22,396.35},{0,-5156.71,-574.0,399.16},{0,-5153.88,-621.49,397.33},{0,-5145.44,-585.31,399.92},{0,-5144.87,-609.6,398.97},{0,-5142.01,-657.81,401.13},{1,-1592.76,22.44,0.01},{1,-1591.95,55.84,-7.8},{1,-1591.9,41.98,-3.43},{1,-1575.94,59.03,-3.27},{1,-1558.68,23.93,8.83},{1,-1556.82,56.69,2.5},{1,-1553.38,77.71,-2.75},{1,-1546.34,44.59,7.68},{1,-1541.32,-22.45,13.2},{1,-1540.62,79.17,-0.05},{1,-1525.98,76.69,3.24},{1,-1522.57,25.06,14.54},{1,-1511.19,44.41,10.72},{1,-1507.85,58.35,8.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16446,kind="npc",names={enUS="Plagued Gargoyle"},flags=0,spawns={[[{533,3427.51,-3607.61,267.76},{533,3432.96,-3608.77,267.76},{533,3460.86,-3620.38,267.76},{533,3466.38,-3620.15,267.76},{533,3449.12,-3660.24,287.96},{533,3467.94,-3654.33,285.04},{533,3438.73,-3247.45,267.76},{533,3441.82,-3248.31,267.76},{533,3469.97,-3241.55,270.71},{533,3472.53,-3251.75,267.76},{533,3171.23,-3860.22,267.67},{533,3178.83,-3862.77,267.67},{533,3171.97,-3905.79,267.67},{533,3175.97,-3908.23,267.67},{533,2820.6,-3868.79,267.67},{533,2819.04,-3866.24,267.67},{533,2815.63,-3894.83,268.9},{533,2816.2,-3892.22,268.6},{533,2574.61,-3627.24,270.79},{533,2571.22,-3628.07,271.2},{533,2572.66,-3654.74,285.25},{533,2536.56,-3609.99,267.75},{533,2536.01,-3614.99,267.75},{533,2551.16,-3658.94,287.46},{533,2573.9,-3248.34,255.17},{533,2575.57,-3247.1,254.44},{533,2774.89,-3885.45,289.17},{533,2787.71,-3891.92,283.63},{533,3173.02,-3007.77,267.76},{533,3177.43,-3007.74,267.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16447,kind="npc",names={enUS="Plagued Ghoul"},flags=0,spawns={[[{533,3106.93,-3914.09,267.59},{533,3106.67,-3910.21,267.59},{533,3100.49,-3911.09,267.59},{533,3100.27,-3915.21,267.59},{533,3286.14,-3887.51,294.66},{533,3281.92,-3887.01,294.66},{533,3281.23,-3882.03,294.66},{533,3285.97,-3882.85,294.66},{533,3475.74,-3750.32,294.66},{533,3479.1,-3751.97,294.66},{533,3477.0,-3756.19,294.66},{533,3473.84,-3754.28,294.66},{533,3425.76,-3537.69,267.59},{533,3429.05,-3537.64,267.59},{533,3428.26,-3532.98,267.59},{533,3424.03,-3532.38,267.59},{533,2581.59,-3339.19,267.59},{533,2584.99,-3339.21,267.6},{533,2578.69,-3334.62,267.6},{533,2581.03,-3334.71,267.6},{533,2530.77,-3338.58,267.6},{533,2527.65,-3338.24,267.6},{533,2528.64,-3333.91,267.6},{533,2531.55,-3335.07,267.6},{533,2581.83,-3128.81,240.53},{533,2585.23,-3128.83,240.54},{533,2578.93,-3124.24,240.54},{533,2581.27,-3124.33,240.54},{533,2531.01,-3128.2,240.54},{533,2527.89,-3127.86,240.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16448,kind="npc",names={enUS="Plagued Deathhound"},flags=0,spawns={[[{533,2556.55,-3559.21,267.68},{533,2548.4,-3571.59,267.68},{533,2565.08,-3571.76,267.68},{533,2677.19,-3007.87,240.61},{533,2666.93,-3002.33,240.61},{533,2681.07,-3018.24,240.61},{533,2733.26,-2996.31,240.61},{533,2730.42,-2985.55,240.61},{533,2733.39,-2976.12,240.61},{533,2873.94,-2995.66,267.68},{533,2876.89,-2986.14,267.68},{533,2872.32,-2976.87,267.68},{533,3444.64,-3304.95,267.68},{533,3453.7,-3307.19,267.68},{533,3448.7,-3167.01,294.74},{533,3461.75,-3305.01,267.68},{533,3137.97,-2995.63,267.68},{533,3133.9,-2985.52,267.68},{533,3139.12,-2975.49,267.68},{533,3279.49,-2996.51,294.74},{533,3283.77,-2987.33,294.74},{533,3280.45,-2978.7,294.74},{533,3329.13,-3019.2,294.74},{533,3332.28,-3010.84,294.74},{533,3340.09,-3007.24,294.74},{533,3429.66,-3116.48,294.74},{533,3436.85,-3112.03,294.74},{533,3442.47,-3105.74,294.74},{533,3455.57,-3164.4,294.74},{533,3462.31,-3166.76,294.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16449,kind="npc",names={enUS="Spirit of Naxxramas"},flags=0,spawns={[[{533,3101.95,-3883.86,267.59},{533,3453.53,-3739.18,294.66},{533,3310.0,-3882.32,294.66},{533,3453.54,-3530.66,267.59},{533,2556.06,-3338.6,267.6},{533,2556.3,-3128.22,240.54},{533,2699.83,-2984.99,240.54},{533,2909.61,-2985.24,267.6},{533,3453.39,-3338.29,267.6},{533,3453.59,-3128.38,294.67},{533,3310.4,-2989.6,294.67},{533,3102.75,-2985.11,267.6},{533,2556.38,-3528.95,267.6},{533,2700.12,-3882.46,294.67},{533,2556.93,-3738.71,294.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16451,kind="npc",names={enUS="Deathknight Vindicator"},flags=0,spawns={[[{533,2556.66,-3500.7,267.75},{533,2878.69,-3883.07,268.04},{533,3100.57,-2985.92,267.76},{533,3453.61,-3336.38,267.76},{533,2894.09,-2985.54,267.76},{533,2556.71,-3334.41,267.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16452,kind="npc",names={enUS="Necro Knight Guardian"},flags=0,spawns={[[{533,2561.66,-3505.7,267.75},{533,2551.66,-3495.7,267.75},{533,2873.69,-3888.07,268.04},{533,2883.69,-3878.07,268.04},{533,3105.57,-2990.92,267.76},{533,3095.57,-2980.92,267.76},{533,3458.61,-3341.38,267.76},{533,3448.61,-3331.38,267.76},{533,2899.09,-2990.54,267.76},{533,2889.09,-2980.54,267.76},{533,2551.71,-3339.41,267.75},{533,2561.71,-3329.41,267.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16453,kind="npc",names={enUS="Necro Stalker"},flags=0,spawns={[[{533,3215.67,-3742.42,284.38},{533,3215.67,-3742.42,284.38},{533,3232.14,-3779.08,273.24},{533,3232.14,-3779.08,273.24},{533,3452.43,-3503.11,267.76},{533,3452.43,-3503.11,267.76},{533,3101.42,-3882.53,267.67},{533,3101.42,-3882.53,267.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16458,kind="npc",names={enUS="Innkeeper Faralia"},flags=135,spawns={[[{1,2729.88,1498.14,237.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16478,kind="npc",names={enUS="Lieutenant Orrin"},flags=2,spawns={[[{0,-8955.32,523.41,96.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16484,kind="npc",names={enUS="Lieutenant Nevell"},flags=2,spawns={[[{0,-5027.18,-806.98,496.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16490,kind="npc",names={enUS="Lieutenant Lisande"},flags=2,spawns={[[{1,-1346.69,192.28,61.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16493,kind="npc",names={enUS="Lieutenant Dagel"},flags=2,spawns={[[{1,1512.33,-4403.79,19.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16494,kind="npc",names={enUS="Lieutenant Rukag"},flags=2,spawns={[[{0,1736.87,239.56,62.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16495,kind="npc",names={enUS="Lieutenant Beitha"},flags=2,spawns={[[{1,9939.37,2114.4,1328.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16505,kind="npc",names={enUS="Naxxramas Follower"},flags=0,spawns={[[{533,3360.75,-3619.67,261.08},{533,3346.33,-3617.49,261.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16506,kind="npc",names={enUS="Naxxramas Worshipper"},flags=0,spawns={[[{533,3350.26,-3619.11,261.08},{533,3342.45,-3618.66,261.08},{533,3356.71,-3620.05,261.08},{533,3364.0,-3622.05,261.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16543,kind="npc",names={enUS="Garon Hutchins"},flags=5,spawns={[[{1,-6856.12,708.38,43.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16547,kind="npc",names={enUS="Speedy"},flags=0,spawns={[[{0,-8621.33,744.71,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16548,kind="npc",names={enUS="Mr. Wiggles"},flags=0,spawns={[[{0,-8621.33,744.71,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16549,kind="npc",names={enUS="Whiskers the Rat"},flags=0,spawns={[[{0,-8621.33,744.71,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16573,kind="npc",names={enUS="Crypt Guard"},flags=0,spawns={[[{533,3291.26,-3502.08,287.26},{533,3285.29,-3446.64,287.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16604,kind="npc",names={enUS="Blackwing Spell Marker"},flags=0,spawns={[[{469,-7571.81,-1058.2,408.24},{469,-7532.15,-1062.56,407.28},{469,-7566.78,-1095.09,413.46},{469,-7595.42,-1053.45,408.24},{469,-7607.38,-1115.99,407.28},{469,-7619.05,-1048.82,408.24},{469,-7659.47,-1043.87,407.28},{469,-7592.7,-1029.95,408.24},{469,-7626.67,-1009.63,413.46},{469,-7599.65,-1077.8,408.24},{469,-7583.24,-990.03,407.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16781,kind="npc",names={enUS="Midsummer Celebrant"},flags=1,spawns={[[{1,-7836.2,-2059.24,-271.73},{1,-6392.99,-183.17,7.49},{1,-7841.17,-2061.07,-271.91},{1,4376.08,217.11,51.84},{1,4371.72,216.44,52.29},{1,4373.31,228.44,52.55},{1,3880.34,-5385.74,141.41},{1,3881.67,-5382.37,141.84},{0,-2636.15,-2510.17,81.59},{1,561.21,336.83,59.57},{0,-322.45,-681.17,54.58},{0,-11273.8,1818.9,39.67},{0,-11282.9,1824.87,38.86},{0,-11284.2,1828.1,38.74},{1,-1047.07,-3432.12,71.46},{1,-1045.86,-3436.85,70.77},{1,556.76,348.04,53.37},{1,562.16,349.07,53.65},{1,554.07,338.36,53.53},{0,-11262.1,-3059.61,-0.31},{0,-11258.4,-3058.96,-0.16},{0,-11267.5,-3052.15,0.12},{0,1935.46,-4415.73,74.3},{0,1933.09,-4417.37,74.55},{0,100.63,-3959.24,138.66},{0,95.14,-3960.27,138.86},{0,-7190.33,-1049.59,240.59},{0,-7180.49,-1053.55,241.47},{0,-7179.44,-1057.86,241.51},{0,-11273.0,-3051.26,0.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16786,kind="npc",names={enUS="Argent Quartermaster"},flags=2,spawns={[[{0,-8835.75,644.28,95.61},{0,-4926.95,-981.72,501.55},{0,-4893.32,-947.54,501.55},{1,9917.67,2524.46,1317.53},{0,2257.84,-5322.27,81.89},{1,9907.45,2519.83,1316.41},{0,-8836.57,647.61,96.3},{0,-4885.84,-945.79,501.55},{0,2253.82,-5310.68,82.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16787,kind="npc",names={enUS="Argent Outfitter"},flags=2,spawns={[[{0,1579.84,245.19,-61.99},{1,1586.28,-4425.21,7.96},{1,-1255.95,67.09,127.59},{0,2263.72,-5313.31,81.92},{1,1583.22,-4412.06,7.73},{0,1585.96,249.99,-61.99},{1,-1256.72,76.74,128.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16788,kind="npc",names={enUS="Festival Flamekeeper"},flags=2,spawns={[[{1,1953.88,-4278.32,30.07},{0,1647.56,243.82,62.59},{1,8711.14,934.72,14.82},{0,-8828.25,864.71,98.86},{0,-4699.39,-1215.96,501.66},{1,-1032.18,291.73,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16803,kind="npc",names={enUS="Deathknight Understudy"},flags=0,spawns={[[{533,2762.05,-3085.6,267.86},{533,2782.45,-3088.03,267.86},{533,2778.56,-3113.74,267.86},{533,2758.28,-3111.99,267.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16817,kind="npc",names={enUS="Festival Loremaster"},flags=3,spawns={[[{1,8701.29,939.09,14.08},{0,-4702.79,-1218.05,501.74},{0,-8829.29,853.59,99.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16818,kind="npc",names={enUS="Festival Talespinner"},flags=3,spawns={[[{1,-1038.96,291.75,135.72},{1,1946.98,-4280.55,29.43},{0,1636.23,235.53,62.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16861,kind="npc",names={enUS="Death Lord"},flags=0,spawns={[[{533,2924.5,-3188.19,273.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16980,kind="npc",names={enUS="The Lich King"},flags=0,spawns={[[{533,3762.38,-5115.86,143.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16995,kind="npc",names={enUS="Mouth of Kel'Thuzad"},flags=0,spawns={[[{0,-4978.74,-886.33,501.72},{0,1805.6,238.5,62.84},{0,-8955.74,570.62,93.88},{1,1488.39,-4415.53,23.75},{1,-1300.34,173.28,68.64},{1,9952.88,2246.56,1334.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16998,kind="npc",names={enUS="Mr. Bigglesworth"},flags=0,spawns={[[{533,3007.71,-3432.56,293.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17038,kind="npc",names={enUS="Stormwind Firebreather"},flags=0,spawns={[[{0,-8825.75,870.48,98.73},{0,-8830.82,872.0,98.65},{0,-8840.25,860.39,98.64},{0,-8838.72,862.81,98.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17041,kind="npc",names={enUS="Orgrimmar Fireeater"},flags=0,spawns={[[{1,1963.1,-4291.02,27.35},{1,1958.1,-4279.34,29.9},{1,1957.07,-4283.17,29.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17048,kind="npc",names={enUS="Ironforge Firebreather"},flags=0,spawns={[[{0,-4693.69,-1222.14,501.66},{0,-4706.53,-1221.01,501.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17049,kind="npc",names={enUS="Darnassus Firebreather"},flags=0,spawns={[[{1,8700.34,928.73,15.88},{1,8697.29,929.42,15.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17050,kind="npc",names={enUS="Thunder Bluff Fireeater"},flags=0,spawns={[[{1,-1044.52,298.88,135.18},{1,-1040.79,303.78,135.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17051,kind="npc",names={enUS="Undercity Fireeater"},flags=0,spawns={[[{0,1638.53,244.59,62.59},{0,1646.16,234.94,62.59},{0,1644.04,233.99,62.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17066,kind="npc",names={enUS="Ribbon Pole Debug Target"},flags=0,spawns={[[{0,-4703.13,-1236.91,508.24},{1,8727.2,965.53,19.08},{1,8727.2,965.53,19.08},{1,-1025.2,313.88,141.88},{0,-8843.22,845.66,105.6},{0,-4703.92,-1237.25,508.24},{1,1940.93,-4322.39,27.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17068,kind="npc",names={enUS="Chief Expeditionary Requisitioner Enkles"},flags=0,spawns={[[{1,-7144.84,1376.44,3.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17069,kind="npc",names={enUS="Emmisary Whitebeard"},flags=2,spawns={[[{0,2267.96,-5332.84,87.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17070,kind="npc",names={enUS="Apothecary Quinard"},flags=0,spawns={[[{1,-7576.72,769.74,-17.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17072,kind="npc",names={enUS="Emmisary Gormok"},flags=2,spawns={[[{0,2317.35,-5283.65,81.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17074,kind="npc",names={enUS="Cenarion Scout"},flags=0,spawns={[[{1,-6840.21,889.89,33.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17079,kind="npc",names={enUS="General Kirika"},flags=2,spawns={[[{1,-7573.79,769.7,-17.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17080,kind="npc",names={enUS="Marshal Bluewall"},flags=2,spawns={[[{1,-7144.34,1377.83,3.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17081,kind="npc",names={enUS="Scout Bloodfist"},flags=2,spawns={[[{1,-6810.62,832.31,50.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17082,kind="npc",names={enUS="Rifleman Torrig"},flags=2,spawns={[[{1,-6764.52,772.22,89.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17090,kind="npc",names={enUS="Silithus Dust Turnin Quest Doodad"},flags=0,spawns={[[{1,-7138.58,1389.88,3.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17209,kind="npc",names={enUS="윌리엄 키일러"},flags=1,spawns={[[{0,2791.53,-3211.31,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17231,kind="npc",names={enUS="Garden Gas"},flags=0,spawns={[[{533,2801.12,-3535.08,250.24},{533,2798.66,-3525.69,250.24},{533,2794.29,-3536.64,250.24},{533,2789.92,-3525.28,250.24},{533,2787.71,-3534.53,250.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17249,kind="npc",names={enUS="Landro Longshot"},flags=1,spawns={[[{0,-14397.5,426.08,7.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17286,kind="npc",names={enUS="Invisible Man"},flags=0,spawns={[[{533,3489.61,-3839.83,322.0},{533,3507.45,-3838.96,322.0},{533,3526.49,-3842.83,322.0},{533,3541.51,-3852.34,322.0},{533,3551.26,-3865.88,322.0},{533,3558.49,-3883.9,321.5},{533,3760.57,-5173.32,143.8},{533,3701.34,-5180.58,143.76},{533,3732.47,-5029.1,143.91},{533,3782.52,-5063.37,143.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17293,kind="npc",names={enUS="Plague Wave"},flags=0,spawns={[[{533,2772.57,-3685.28,273.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17598,kind="npc",names={enUS="Renn'az"},flags=4,spawns={[[{0,-622.67,-4533.81,11.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17689,kind="npc",names={enUS="<TXT>Crown Guard Capture Quest Doodad"},flags=0,spawns={[[{0,1853.88,-3722.89,162.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17690,kind="npc",names={enUS="<TXT>Eastwall Capture Quest Doodad"},flags=0,spawns={[[{0,2562.09,-4796.25,110.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17696,kind="npc",names={enUS="<TXT>Northpass Capture Quest Doodad"},flags=0,spawns={[[{0,3169.98,-4374.98,139.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17698,kind="npc",names={enUS="<TXT>Plaguewood Capture Quest Doodad"},flags=0,spawns={[[{0,2973.23,-3037.31,120.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17765,kind="npc",names={enUS="Alliance Silithyst Sentinel"},flags=0,spawns={[[{1,-7134.42,1400.67,5.39},{1,-7135.28,1395.17,5.22},{1,-7135.84,1389.38,4.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17766,kind="npc",names={enUS="Horde Silithyst Sentinel"},flags=0,spawns={[[{1,-7595.51,757.49,-16.63},{1,-7595.09,751.35,-17.0},{1,-7592.46,763.08,-16.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17795,kind="npc",names={enUS="Horde Tower Buffer"},flags=0,spawns={[[{0,2963.02,-3041.9,155.97},{0,2574.0,-4794.79,145.88},{0,3180.48,-4379.07,175.0},{0,1860.48,-3731.34,197.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17804,kind="npc",names={enUS="Squire Rowe"},flags=1,spawns={[[{0,-9042.23,434.24,93.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18199,kind="npc",names={enUS="Silithus Dust Turnin Quest Doodad Horde"},flags=0,spawns={[[{1,-7568.77,763.38,-17.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32287,kind="npc",names={enUS="Archmage Alvareaux"},flags=4,spawns={[[{0,320.27,391.33,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=49808,kind="npc",names={enUS="그렌힐트 다크탈론"},flags=0,spawns={[[{0,-5374.18,-2997.78,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=185334,kind="npc",names={enUS="이삭 피어슨"},flags=0,spawns={[[{1,-995.41,-3639.48,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=185335,kind="npc",names={enUS="소환된 인큐버스"},flags=0,spawns={[[{1,1847.33,-4356.66,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=203079,kind="npc",names={enUS="Wandering Swordsman"},flags=0,spawns={[[{1,66.98,-4130.37,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=204070,kind="npc",names={enUS="Soboz"},flags=0,spawns={[[{1,-1286.62,-5536.85,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=205382,kind="npc",names={enUS="Mokwa"},flags=0,spawns={[[{1,-2055.11,226.74,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=205729,kind="npc",names={enUS="보어튼 셰이드토템"},flags=1,spawns={[[{1,-1306.47,103.34,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=208124,kind="npc",names={enUS="Raluk"},flags=0,spawns={[[{1,-715.57,-5579.15,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=208812,kind="npc",names={enUS="Jorul"},flags=0,spawns={[[{0,-5269.22,-59.57,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=208841,kind="npc",names={enUS="Revered Champion"},flags=0,spawns={[[{0,-7663.72,-1508.63,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=208845,kind="npc",names={enUS="Par'kourc"},flags=1,spawns={[[{0,-9414.79,-3114.0,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=208846,kind="npc",names={enUS="Sun Admirer"},flags=0,spawns={[[{1,-9269.8,-2316.35,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=208847,kind="npc",names={enUS="The Snatcher"},flags=1,spawns={[[{0,-10954.0,1434.67,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=209742,kind="npc",names={enUS="Desert Mirage"},flags=0,spawns={[[{1,-981.9,-3193.62,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=209797,kind="npc",names={enUS="브루즈"},flags=0,spawns={[[{1,-1022.44,-3933.35,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=209928,kind="npc",names={enUS="Mowgh"},flags=0,spawns={[[{1,10724.89,1452.05,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=211951,kind="npc",names={enUS="Koartul"},flags=0,spawns={[[{0,-321.07,-859.73,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=214456,kind="npc",names={enUS="Dro'zem the Blasphemous"},flags=0,spawns={[[{0,-9188.92,-3005.46,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=217836,kind="npc",names={enUS="Needletooth"},flags=0,spawns={[[{0,-1770.13,-3336.27,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=218273,kind="npc",names={enUS="Wandering Swordsman"},flags=0,spawns={[[{0,-6964.18,-2795.57,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=221333,kind="npc",names={enUS="Doomkin"},flags=0,spawns={[[{0,357.87,-3746.4,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=222243,kind="npc",names={enUS="Zopilote"},flags=0,spawns={[[{1,-7273.4,-3392.75,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=222726,kind="npc",names={enUS="Tyrant of the Hive"},flags=0,spawns={[[{1,-5239.33,62.37,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=224965,kind="npc",names={enUS="Khonsu"},flags=1,spawns={[[{1,-8165.1,2126.47,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=227853,kind="npc",names={enUS="Pix Xizzix"},flags=4,spawns={[[{0,-14393.41,408.56,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=228611,kind="npc",names={enUS="Wandering Swordsman"},flags=0,spawns={[[{1,-6557.65,1339.23,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=228721,kind="npc",names={enUS="Lieutenant Skarresh"},flags=0,spawns={[[{0,-6474.85,-1291.28,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=228728,kind="npc",names={enUS="Flamebringer Kelris"},flags=1,spawns={[[{0,-6662.27,-648.68,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=228814,kind="npc",names={enUS="Arcterris"},flags=0,spawns={[[{1,7700.27,-4803.87,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=228969,kind="npc",names={enUS="Lord Gazzran"},flags=0,spawns={[[{0,-7135.3,-1318.05,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=228970,kind="npc",names={enUS="Galenges"},flags=0,spawns={[[{0,-7269.17,-804.87,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=243046,kind="npc",names={enUS="Scarlet Captain"},flags=0,spawns={[[{0,1306.6,-5173.06,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=243893,kind="npc",names={enUS="High General Abbendis"},flags=0,spawns={[[{0,1570.33,-5697.92,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248196,kind="npc",names={enUS="Apothecary Durelle"},flags=4,spawns={[[{1,-387.35,-2423.48,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248197,kind="npc",names={enUS="Gor'mak"},flags=4,spawns={[[{1,-387.35,-2423.48,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248198,kind="npc",names={enUS="Aza'bek"},flags=4,spawns={[[{1,-360.33,-2403.22,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248199,kind="npc",names={enUS="Beneris"},flags=4,spawns={[[{1,-400.86,-2403.22,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248200,kind="npc",names={enUS="Fizzlefuse"},flags=4,spawns={[[{1,-387.35,-2423.48,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248201,kind="npc",names={enUS="Pawani"},flags=4,spawns={[[{1,-387.35,-2403.22,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248202,kind="npc",names={enUS="Jim'bek"},flags=4,spawns={[[{1,-387.35,-2403.22,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248840,kind="npc",names={enUS="트레반 롤"},flags=0,spawns={[[{0,518.67,1627.2,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=249226,kind="npc",names={enUS="Death Wailer"},flags=0,spawns={[[{1,5035.77,-1742.52,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=250936,kind="npc",names={enUS="Den'dralass"},flags=1,spawns={[[{2991,3576.75,827.0,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=251905,kind="npc",names={enUS="Fimbo Greasemitz"},flags=0,spawns={[[{2991,3332.0,1794.88,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=251991,kind="npc",names={enUS="Taleen Shimmerthread"},flags=0,spawns={[[{2991,3317.17,1739.25,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=253139,kind="npc",names={enUS="Gorhak"},flags=4,spawns={[[{1,-1928.26,1257.09,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=253140,kind="npc",names={enUS="Molkar"},flags=4,spawns={[[{1,-2306.0,2632.82,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=254151,kind="npc",names={enUS="Vayn Moongaze"},flags=4,spawns={[[{2991,3621.25,682.38,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=255183,kind="npc",names={enUS="Jezerelle the Swaying"},flags=0,spawns={[[{1,5554.24,-2576.02,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=255887,kind="npc",names={enUS="Slydris"},flags=0,spawns={[[{2991,3065.0,1438.88,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=255894,kind="npc",names={enUS="Innkeeper Zizplink"},flags=0,spawns={[[{0,-8212.67,-5713.47,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=255895,kind="npc",names={enUS="Grizzek"},flags=4,spawns={[[{0,-8186.8,-5606.77,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=255897,kind="npc",names={enUS="Friz Frazzlespark"},flags=4,spawns={[[{0,-8177.1,-5631.02,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256028,kind="npc",names={enUS="The Lost One"},flags=0,spawns={[[{2991,3235.58,1338.75,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256384,kind="npc",names={enUS="기샤"},flags=4,spawns={[[{1,-373.84,-2382.95,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256386,kind="npc",names={enUS="도키미"},flags=1,spawns={[[{1,-360.33,-2443.75,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256389,kind="npc",names={enUS="Tamelyn Aldridge"},flags=4,spawns={[[{0,-4925.9,-908.09,0.0},{0,-9607.36,-1909.19,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256492,kind="npc",names={enUS="Fernfeather"},flags=0,spawns={[[{2991,2034.08,1238.63,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256729,kind="npc",names={enUS="Nina Surefire"},flags=4,spawns={[[{0,-9624.74,-1915.7,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256730,kind="npc",names={enUS="Stondry Darkhammer"},flags=4,spawns={[[{0,-9653.7,-1907.02,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256731,kind="npc",names={enUS="Kalsey Sanden"},flags=4,spawns={[[{0,-9624.74,-1915.7,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256732,kind="npc",names={enUS="Alynsia"},flags=4,spawns={[[{0,-9610.26,-1924.38,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256733,kind="npc",names={enUS="Fritz Fizzle"},flags=4,spawns={[[{0,-9649.35,-1907.02,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256734,kind="npc",names={enUS="Daniel Stitchsong"},flags=4,spawns={[[{0,-9624.74,-1898.33,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256735,kind="npc",names={enUS="Mivin Shadowweave"},flags=4,spawns={[[{0,-9624.74,-1898.33,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=257006,kind="npc",names={enUS="Nyalah Brightfire"},flags=0,spawns={[[{2991,2264.0,860.38,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=258043,kind="npc",names={enUS="노릭 록세인"},flags=0,spawns={[[{0,-4835.18,-3146.73,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=258203,kind="npc",names={enUS="헤르브다나 새그룬드"},flags=0,spawns={[[{0,-4253.69,-3106.55,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=258306,kind="npc",names={enUS="Granny Finespindle"},flags=4,spawns={[[{0,-4745.46,-1025.89,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=258568,kind="npc",names={enUS="Antonio Bolero"},flags=4,spawns={[[{0,-8943.35,793.36,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259118,kind="npc",names={enUS="멀른 어스퓨리"},flags=2,spawns={[[{1,-657.6,421.5,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259119,kind="npc",names={enUS="알라나 스톰워커"},flags=1,spawns={[[{1,-652.2,423.68,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259385,kind="npc",names={enUS="Tel'daeor the Stormspeaker"},flags=0,spawns={[[{2991,2961.17,560.0,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259388,kind="npc",names={enUS="Mystmane"},flags=0,spawns={[[{2991,3591.58,882.62,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259394,kind="npc",names={enUS="Snapbeak the Quick"},flags=0,spawns={[[{2991,2731.25,2328.88,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259398,kind="npc",names={enUS="Galemender Delanea"},flags=0,spawns={[[{2991,2660.79,715.75,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259649,kind="npc",names={enUS="울릭 프로스트베일"},flags=0,spawns={[[{1,3350.67,1019.53,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259860,kind="npc",names={enUS="Martha Wellsworth"},flags=4,spawns={[[{0,-9182.67,-5005.37,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259962,kind="npc",names={enUS="Fimbo Greasemitz"},flags=0,spawns={[[{0,-8219.13,-5723.17,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=260487,kind="npc",names={enUS="Gritta Chumwater"},flags=4,spawns={[[{0,-8248.23,-5694.07,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=260560,kind="npc",names={enUS="Fimbo Greasemitz"},flags=4,spawns={[[{0,-8118.9,-5616.47,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=260565,kind="npc",names={enUS="Kor'gar"},flags=4,spawns={[[{0,-8109.2,-5655.27,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=260566,kind="npc",names={enUS="Fizzix Boomshot"},flags=4,spawns={[[{0,-8196.5,-5698.92,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=260823,kind="npc",names={enUS="Overseer Myoleth"},flags=1,spawns={[[{1,4614.52,-2694.1,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=261366,kind="npc",names={enUS="월튼"},flags=0,spawns={[[{1,842.29,-1633.08,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=263384,kind="npc",names={enUS="Mister Graphed"},flags=4,spawns={[[{0,-8144.77,-5679.52,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264072,kind="npc",names={enUS="요른 그림토템"},flags=2,spawns={[[{1,-556.0,480.8,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264074,kind="npc",names={enUS="마주콘"},flags=2,spawns={[[{1,-581.9,476.6,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264078,kind="npc",names={enUS="Sutara Plainstalker"},flags=4,spawns={[[{1,-668.61,355.98,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264079,kind="npc",names={enUS="그늘돋이 새끼"},flags=0,spawns={[[{1,-652.2,423.68,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264081,kind="npc",names={enUS="그늘돋이 타래꾼"},flags=0,spawns={[[{1,-553.75,485.22,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264082,kind="npc",names={enUS="무리어미 발락스"},flags=0,spawns={[[{1,-28.68,423.68,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264083,kind="npc",names={enUS="그늘돋이 병사"},flags=0,spawns={[[{1,-652.2,423.68,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264096,kind="npc",names={enUS="갉아 먹힌 시체"},flags=0,spawns={[[{1,-578.36,485.22,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264797,kind="npc",names={enUS="Aisarra Nightmeadow"},flags=4,spawns={[[{1,5119.1,-3388.69,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=265574,kind="npc",names={enUS="윙클스파크"},flags=4,spawns={[[{1,-927.85,-3720.55,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=265575,kind="npc",names={enUS="Gezzy Gunkgear"},flags=4,spawns={[[{0,-14350.87,421.32,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=265756,kind="npc",names={enUS="Genn Fairweather"},flags=4,spawns={[[{2991,1945.08,1238.63,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=265810,kind="npc",names={enUS="카가 와일드후프"},flags=1,spawns={[[{1,-2489.93,-364.06,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=266735,kind="npc",names={enUS="Excitable Slime"},flags=0,spawns={[[{0,1689.75,362.81,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=266901,kind="npc",names={enUS="Pexmit"},flags=4,spawns={[[{1,5251.03,-2978.88,0.0},{1,5336.67,-2964.99,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=267307,kind="npc",names={enUS="촐라루크"},flags=0,spawns={[[{1,-225.2,-3193.62,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=267309,kind="npc",names={enUS="베인햄"},flags=0,spawns={[[{1,-1049.46,-3639.48,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=267310,kind="npc",names={enUS="구라크"},flags=0,spawns={[[{1,-346.81,-2707.22,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=268558,kind="npc",names={enUS="차쿠야크"},flags=0,spawns={[[{1,-2321.75,109.81,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=268622,kind="npc",names={enUS="접근하는 병사"},flags=0,spawns={[[{1,-2393.96,-1896.55,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=268623,kind="npc",names={enUS="격분한 약탈자"},flags=0,spawns={[[{1,-2393.96,-1896.55,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=268840,kind="npc",names={enUS="Spectral Bear Cub"},flags=0,spawns={[[{1,-1049.46,-3659.75,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=268925,kind="npc",names={enUS="나이트 엘프 급사"},flags=0,spawns={[[{1,1620.68,872.53,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=269452,kind="npc",names={enUS="민감한 수액괴물"},flags=0,spawns={[[{0,1689.75,362.81,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=270637,kind="npc",names={enUS="호윈 카인드페더"},flags=0,spawns={[[{0,-3308.3,-2428.34,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271080,kind="npc",names={enUS="Blightsculler"},flags=0,spawns={[[{0,2246.9,2219.96,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271460,kind="npc",names={enUS="모드르"},flags=0,spawns={[[{0,-2621.99,-2523.46,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271462,kind="npc",names={enUS="골름"},flags=0,spawns={[[{0,-4126.9,-3185.12,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271465,kind="npc",names={enUS="Falfaan Halfwind"},flags=4,spawns={[[{2991,2145.33,927.12,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271478,kind="npc",names={enUS="Elaria Anvilwind"},flags=4,spawns={[[{2991,2134.21,921.56,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271480,kind="npc",names={enUS="Taliaa Brightsky"},flags=4,spawns={[[{2991,2130.5,932.69,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271483,kind="npc",names={enUS="Ergaan Eastwind"},flags=4,spawns={[[{2991,2141.63,910.44,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271972,kind="npc",names={enUS="Brown Prairie Dog"},flags=4,spawns={[[{1,-1257.76,-132.55,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=272045,kind="npc",names={enUS="Brother Zendraas"},flags=4,spawns={[[{2991,3027.92,1016.13,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=272054,kind="npc",names={enUS="세일리난의 화신"},flags=1,spawns={[[{1,7361.61,-2396.92,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=272173,kind="npc",names={enUS="투자개발회사 개벌꾼"},flags=0,spawns={[[{1,-1497.23,-1016.4,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=272646,kind="npc",names={enUS="Miranda Turner"},flags=0,spawns={[[{0,-9137.4,-4976.27,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=273391,kind="npc",names={enUS="Baby Crocolisk"},flags=0,spawns={[[{0,-8741.8,1177.34,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=274300,kind="npc",names={enUS="Coldrasp"},flags=0,spawns={[[{0,1879.37,2138.62,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=275666,kind="npc",names={enUS="젊은 아고르"},flags=0,spawns={[[{1,1212.61,-5076.84,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=275767,kind="npc",names={enUS="약탈자 헤라크"},flags=0,spawns={[[{1,-2182.28,-1244.1,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=275789,kind="npc",names={enUS="말라 롱윈드"},flags=0,spawns={[[{1,-2325.85,-1065.63,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276061,kind="npc",names={enUS="Decrepit Harvester"},flags=0,spawns={[[{0,2108.32,593.21,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276089,kind="npc",names={enUS="The Condemned One"},flags=0,spawns={[[{0,2542.12,69.03,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276099,kind="npc",names={enUS="Wrathvine"},flags=0,spawns={[[{1,9903.6,1003.98,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276101,kind="npc",names={enUS="Nightscreech"},flags=0,spawns={[[{1,10690.95,1452.05,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276105,kind="npc",names={enUS="Stormherald Ukta"},flags=0,spawns={[[{1,-2120.75,-1225.64,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276108,kind="npc",names={enUS="Thornstarter Igleg"},flags=0,spawns={[[{1,-988.57,-1164.1,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276109,kind="npc",names={enUS="Snarlsnout"},flags=0,spawns={[[{1,-2342.26,435.98,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276111,kind="npc",names={enUS="Ghostfang"},flags=0,spawns={[[{0,-5420.25,-2157.62,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276171,kind="npc",names={enUS="오우라 스톰스피너"},flags=1,spawns={[[{1,-652.2,374.44,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276180,kind="npc",names={enUS="Elder Finseer"},flags=0,spawns={[[{0,-9258.9,-1178.77,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276189,kind="npc",names={enUS="Matriarch Bristlefur"},flags=0,spawns={[[{0,-9786.62,-283.3,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276194,kind="npc",names={enUS="Dustwind Eggtender"},flags=0,spawns={[[{1,1131.53,-4680.27,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276198,kind="npc",names={enUS="Shal'ma"},flags=0,spawns={[[{1,-1350.07,-5166.72,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=277182,kind="npc",names={enUS="아합 윗후프"},flags=1,spawns={[[{1,-2096.13,-425.6,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31,kind="object",names={enUS="Old Lion Statue"},flags=0,spawns={[[{0,-9253.08,-3404.9,104.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32,kind="object",names={enUS="Sunken Chest"},flags=0,spawns={[[{0,-9366.48,-2472.26,17.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=33,kind="object",names={enUS="Locked Chest"},flags=0,spawns={[[{0,-9794.49,2107.64,12.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34,kind="object",names={enUS="Old Jug"},flags=0,spawns={[[{0,-9797.29,1594.66,39.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35,kind="object",names={enUS="Captain's Footlocker"},flags=0,spawns={[[{0,-10514.2,2109.99,2.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36,kind="object",names={enUS="Broken Barrel"},flags=0,spawns={[[{0,-10515.2,1598.61,44.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37,kind="object",names={enUS="Eliza's Tombstone"},flags=0,spawns={[[{0,-10266.3,54.11,41.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41,kind="object",names={enUS="Ambassador's Locker"},flags=0,spawns={[[{0,-10906.9,-921.37,71.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=47,kind="object",names={enUS="Wanted: Lieutenant Fangore"},flags=0,spawns={[[{0,-9247.36,-2151.6,63.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=52,kind="object",names={enUS="Fall of Gurubashi"},flags=0,spawns={[[{0,-11680.0,756.47,50.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=54,kind="object",names={enUS="The Emperor's Tomb"},flags=0,spawns={[[{0,-11548.5,644.69,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=55,kind="object",names={enUS="A half-eaten body"},flags=0,spawns={[[{0,-9336.17,-986.38,67.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56,kind="object",names={enUS="Rolf's corpse"},flags=0,spawns={[[{0,-9224.19,-1234.33,73.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=57,kind="object",names={enUS="Moon Over the Vale"},flags=0,spawns={[[{0,-11983.2,339.58,2.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58,kind="object",names={enUS="Gri'lek the Wanderer"},flags=0,spawns={[[{0,-12148.3,636.77,-70.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59,kind="object",names={enUS="Mound of loose dirt"},flags=0,spawns={[[{0,-11115.5,-512.67,32.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=60,kind="object",names={enUS="Wanted: Gath'Ilzogg"},flags=0,spawns={[[{0,-9243.42,-2213.92,67.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61,kind="object",names={enUS="A Weathered Grave"},flags=0,spawns={[[{0,-10240.1,354.66,50.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=68,kind="object",names={enUS="Wanted Poster"},flags=0,spawns={[[{0,-9668.23,683.39,36.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=76,kind="object",names={enUS="An Empty Jar"},flags=0,spawns={[[{0,-9296.65,-2943.81,164.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=80,kind="object",names={enUS="Old Coast Road"},flags=0,spawns={[[{0,-9979.13,1007.33,32.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=81,kind="object",names={enUS="Sentinel Hill"},flags=0,spawns={[[{0,-9978.25,1006.51,31.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=82,kind="object",names={enUS="Elwynn Forest"},flags=0,spawns={[[{0,-9978.59,1007.75,32.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=83,kind="object",names={enUS="Jangolode Mine"},flags=0,spawns={[[{0,-9977.34,1009.86,31.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=84,kind="object",names={enUS="Old Coast Road"},flags=0,spawns={[[{0,-10912.0,1420.35,42.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=85,kind="object",names={enUS="Duskwood"},flags=0,spawns={[[{0,-10910.9,1420.14,43.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=86,kind="object",names={enUS="Elwynn Forest"},flags=0,spawns={[[{0,-10670.3,1022.06,32.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=87,kind="object",names={enUS="Moonbrook"},flags=0,spawns={[[{0,-10670.6,1020.86,33.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=88,kind="object",names={enUS="Duskwood"},flags=0,spawns={[[{0,-10670.6,1020.91,31.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=89,kind="object",names={enUS="Northshire Abbey"},flags=0,spawns={[[{0,-9430.91,62.54,56.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=90,kind="object",names={enUS="Stormwind City"},flags=0,spawns={[[{0,-9430.87,64.51,56.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=91,kind="object",names={enUS="Northshire Abbey"},flags=0,spawns={[[{0,-9499.41,66.82,56.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=92,kind="object",names={enUS="Stormwind City"},flags=0,spawns={[[{0,-9499.42,66.83,56.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=93,kind="object",names={enUS="Westbrook Garrison"},flags=0,spawns={[[{0,-9500.09,68.0,56.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=94,kind="object",names={enUS="Westfall"},flags=0,spawns={[[{0,-9500.08,67.98,55.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=95,kind="object",names={enUS="Eastvale Logging Camp"},flags=0,spawns={[[{0,-9500.56,66.08,56.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=96,kind="object",names={enUS="Redridge"},flags=0,spawns={[[{0,-9500.54,66.07,56.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=97,kind="object",names={enUS="Goldshire"},flags=0,spawns={[[{0,-9647.84,-1335.74,49.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=98,kind="object",names={enUS="Stormwind City"},flags=0,spawns={[[{0,-9647.84,-1335.76,49.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=99,kind="object",names={enUS="Redridge"},flags=0,spawns={[[{0,-9648.32,-1337.66,49.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=100,kind="object",names={enUS="Eastvale Logging Camp"},flags=0,spawns={[[{0,-9647.18,-1336.91,49.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=101,kind="object",names={enUS="Stranglethorn"},flags=0,spawns={[[{0,-10542.5,-1180.26,27.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=102,kind="object",names={enUS="Raven Hill"},flags=0,spawns={[[{0,-10542.6,-1180.24,26.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=103,kind="object",names={enUS="Deadwind Pass"},flags=0,spawns={[[{0,-10541.7,-1181.69,27.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=104,kind="object",names={enUS="Redridge"},flags=0,spawns={[[{0,-10540.3,-1180.84,27.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=105,kind="object",names={enUS="Stranglethorn"},flags=0,spawns={[[{0,-10812.5,304.43,31.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=106,kind="object",names={enUS="Westfall"},flags=0,spawns={[[{0,-10813.3,306.68,31.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=107,kind="object",names={enUS="Darkshire"},flags=0,spawns={[[{0,-10812.5,304.34,30.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=108,kind="object",names={enUS="Raven Hill"},flags=0,spawns={[[{0,-10811.8,305.9,31.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=109,kind="object",names={enUS="Westfall"},flags=0,spawns={[[{0,-10891.9,-366.62,37.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=110,kind="object",names={enUS="Stranglethorn"},flags=0,spawns={[[{0,-10893.4,-367.55,38.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=111,kind="object",names={enUS="Raven Hill"},flags=0,spawns={[[{0,-10892.0,-366.71,38.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=112,kind="object",names={enUS="Darkshire"},flags=0,spawns={[[{0,-10892.6,-369.0,38.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=113,kind="object",names={enUS="Duskwood"},flags=0,spawns={[[{0,-9590.62,-1929.1,63.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=114,kind="object",names={enUS="Lakeshire"},flags=0,spawns={[[{0,-9589.4,-1929.75,63.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=115,kind="object",names={enUS="Elwynn"},flags=0,spawns={[[{0,-9588.76,-1928.54,63.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=116,kind="object",names={enUS="Stonewatch Keep"},flags=0,spawns={[[{0,-9589.39,-1929.77,62.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=117,kind="object",names={enUS="Lakeshire"},flags=0,spawns={[[{0,-9635.47,-2087.19,61.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=118,kind="object",names={enUS="Stonewatch Keep"},flags=0,spawns={[[{0,-9637.23,-2086.35,61.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=119,kind="object",names={enUS="Abercrombie's Crate"},flags=0,spawns={[[{0,-11091.0,-68.96,15.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=121,kind="object",names={enUS="Duskwood"},flags=0,spawns={[[{0,-10924.2,995.37,34.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=122,kind="object",names={enUS="Sentinel Hill"},flags=0,spawns={[[{0,-10925.0,996.34,34.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=123,kind="object",names={enUS="Elwynn Forest"},flags=0,spawns={[[{0,-10924.8,996.46,35.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=124,kind="object",names={enUS="Moonbrook"},flags=0,spawns={[[{0,-10925.0,994.95,36.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256,kind="object",names={enUS="WANTED"},flags=0,spawns={[[{0,-5343.25,-3022.68,324.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=257,kind="object",names={enUS="Suspicious Barrel"},flags=0,spawns={[[{0,-4730.98,-3539.81,302.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=259,kind="object",names={enUS="Half-buried Barrel"},flags=0,spawns={[[{0,-3107.43,-966.18,7.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=261,kind="object",names={enUS="Damaged Crate"},flags=0,spawns={[[{0,-3288.32,-948.69,8.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=263,kind="object",names={enUS="Kurzen Supplies"},flags=0,spawns={[[{0,-11574.4,-593.41,27.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264,kind="object",names={enUS="Kurzen Supplies"},flags=0,spawns={[[{0,-11582.3,-618.5,28.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=269,kind="object",names={enUS="Guarded Thunder Ale Barrel"},flags=0,spawns={[[{0,-5607.24,-547.93,392.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=270,kind="object",names={enUS="Unguarded Thunder Ale Barrel"},flags=0,spawns={[[{0,-5607.24,-547.93,392.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271,kind="object",names={enUS="Miners' League Crates"},flags=0,spawns={[[{0,-4853.3,-2971.94,321.51},{0,-4868.35,-2998.27,317.41},{0,-4891.73,-2966.21,316.63},{0,-4893.47,-2984.15,316.95},{0,-4918.71,-2956.49,316.89},{0,-4934.41,-2978.7,321.8},{0,-4936.05,-2967.32,317.69},{0,-4943.1,-2993.83,319.94},{0,-4945.44,-2957.41,321.24},{0,-4967.33,-3007.32,318.48},{0,-4974.81,-2937.46,315.9},{0,-4979.14,-2953.52,314.86},{0,-4982.02,-2961.62,316.31},{0,-4996.73,-2983.76,314.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=272,kind="object",names={enUS="MacGrann's Meat Locker"},flags=0,spawns={[[{0,-5647.73,-94.76,418.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276,kind="object",names={enUS="Shimmerweed Basket"},flags=0,spawns={[[{0,-5018.67,-284.39,441.67},{0,-5024.29,-195.5,446.73},{0,-5031.96,-269.44,442.05},{0,-5034.07,-201.52,445.09},{0,-5046.3,-297.85,441.89},{0,-5056.12,-233.67,443.63},{0,-5060.25,-264.21,442.91},{0,-5071.55,-292.78,442.04},{0,-5314.01,-238.1,440.64},{0,-5314.48,-231.65,441.06},{0,-5328.52,-251.36,441.85},{0,-5328.81,-237.06,440.41},{0,-5334.47,-239.97,440.42},{0,-5338.93,-227.35,440.07},{0,-5343.17,-217.97,441.23},{0,-5350.65,-229.05,441.57},{0,-5054.04,-264.37,441.49},{0,-5012.76,-241.56,442.94},{0,-5018.09,-203.39,446.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=287,kind="object",names={enUS="Bookie Herod's Records"},flags=0,spawns={[[{0,-11567.5,-565.94,33.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=288,kind="object",names={enUS="Bookie Herod's Strongbox"},flags=0,spawns={[[{0,-11490.5,-945.31,29.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=290,kind="object",names={enUS="Furlbrow's Wardrobe"},flags=0,spawns={[[{0,-9849.81,1290.18,41.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=298,kind="object",names={enUS="Thelsamar"},flags=0,spawns={[[{0,-5409.05,-2879.46,342.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=299,kind="object",names={enUS="Searing Gorge"},flags=0,spawns={[[{0,-5409.98,-2878.57,342.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=301,kind="object",names={enUS="Wetlands"},flags=0,spawns={[[{0,-5408.02,-2878.55,342.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=302,kind="object",names={enUS="Dun Morogh"},flags=0,spawns={[[{0,-5409.98,-2878.56,342.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=303,kind="object",names={enUS="Dun Morogh"},flags=0,spawns={[[{0,-4899.1,-2720.52,329.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=304,kind="object",names={enUS="Wetlands"},flags=0,spawns={[[{0,-4898.03,-2722.11,329.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=305,kind="object",names={enUS="Thelsamar"},flags=0,spawns={[[{0,-4899.37,-2721.83,329.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=306,kind="object",names={enUS="Thelsamar"},flags=0,spawns={[[{0,-5795.8,-2629.07,319.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=307,kind="object",names={enUS="Searing Gorge"},flags=0,spawns={[[{0,-5797.04,-2627.59,319.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=308,kind="object",names={enUS="Dun Morogh"},flags=0,spawns={[[{0,-5795.63,-2627.75,319.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=309,kind="object",names={enUS="Anvilmar"},flags=0,spawns={[[{0,-5594.03,-489.79,397.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=310,kind="object",names={enUS="Ironforge"},flags=0,spawns={[[{0,-5592.13,-489.76,397.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=311,kind="object",names={enUS="Loch Modan"},flags=0,spawns={[[{0,-5356.59,-529.64,391.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=312,kind="object",names={enUS="Kharanos"},flags=0,spawns={[[{0,-5357.91,-528.19,391.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=313,kind="object",names={enUS="Anvilmar"},flags=0,spawns={[[{0,-5357.88,-528.19,391.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=314,kind="object",names={enUS="Ironforge"},flags=0,spawns={[[{0,-5356.56,-528.31,391.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=315,kind="object",names={enUS="Ironforge"},flags=0,spawns={[[{0,-5263.36,-484.31,387.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=316,kind="object",names={enUS="Kharanos"},flags=0,spawns={[[{0,-5264.51,-483.68,387.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=317,kind="object",names={enUS="Anvilmar"},flags=0,spawns={[[{0,-5264.56,-483.69,386.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=318,kind="object",names={enUS="Loch Modan"},flags=0,spawns={[[{0,-5264.58,-483.7,386.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=321,kind="object",names={enUS="Tear of Tilloa"},flags=0,spawns={[[{0,-10363.7,-1282.15,35.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=324,kind="object",names={enUS="Small Thorium Vein"},flags=0,spawns={[[{1,4728.88,-4661.0,878.26},{1,6420.98,-4358.0,669.89},{1,6435.36,-4274.0,665.46},{1,6467.91,-4259.0,664.49},{1,4371.08,-4549.0,907.07},{1,6509.89,-4329.0,669.42},{1,4765.79,-353.0,366.31},{1,6589.0,-1109.0,461.5},{1,4619.51,-4749.0,896.16},{1,4339.73,-4504.0,906.65},{1,4802.39,-4596.0,875.65},{1,4298.21,-4370.0,912.07},{1,6417.55,-4285.0,665.53},{1,5758.97,-4952.0,828.55},{1,4541.62,-4654.0,890.98},{1,4331.35,-4464.0,904.25},{1,5506.0,-4658.0,792.84},{1,5532.42,-4548.0,789.69},{1,5256.66,-5014.92,867.9},{1,6650.88,-5297.41,753.44},{1,6217.66,-4274.55,658.45},{1,4651.27,-4620.2,888.46},{1,5641.72,-4419.73,800.44},{1,7781.68,-4619.14,695.57},{1,5102.72,-4388.88,918.34},{1,6978.94,-4386.25,750.31},{1,6897.81,-4905.29,711.17},{1,7126.63,-4905.99,708.73},{1,6567.14,-5122.41,770.09},{1,7320.12,-4313.58,699.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=331,kind="object",names={enUS="Loose Soil"},flags=0,spawns={[[{0,-3425.58,-1758.09,28.03},{0,-3308.06,-1899.06,31.74},{0,-3485.88,-1727.12,34.54},{0,-3563.83,-1767.35,79.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=333,kind="object",names={enUS="Ancient Relic"},flags=0,spawns={[[{0,-3461.63,-1803.47,25.71},{0,-3420.89,-1856.84,16.99},{0,-3371.96,-1846.54,16.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=334,kind="object",names={enUS="Ancient Relic"},flags=0,spawns={[[{0,-3568.4,-1845.56,24.36},{0,-3408.6,-1807.26,17.87},{0,-3373.47,-1810.15,16.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=372,kind="object",names={enUS="Battleground Shield"},flags=0,spawns={[[{0,-5577.32,-432.01,397.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=375,kind="object",names={enUS="Tirisfal Pumpkin"},flags=0,spawns={[[{0,2420.79,1561.38,32.87},{0,2419.36,1592.7,33.33},{0,2316.56,1412.85,33.43},{0,2431.47,1591.2,37.06},{0,2363.91,1348.38,33.33},{0,2362.05,1474.94,33.33},{0,2360.47,1399.62,33.08},{0,2355.96,1348.1,33.43},{0,2351.13,1324.59,33.33},{0,2348.16,1405.88,33.32},{0,2341.88,1344.28,33.33},{0,2340.72,1352.37,33.33},{0,2339.75,1485.74,33.44},{0,2337.31,1453.2,33.33},{0,2337.0,1446.25,33.33},{0,2333.19,1478.31,33.33},{0,2329.93,1378.17,33.33},{0,2318.93,1398.0,33.33},{0,2305.16,1357.46,33.33},{0,2305.13,1347.16,33.33},{0,2304.68,1471.36,33.33},{0,2304.19,1477.65,33.33},{0,2304.0,1439.05,33.43},{0,2300.79,1352.3,33.33},{0,2294.94,1477.74,33.33},{0,2293.58,1396.66,33.43},{0,2287.5,1419.42,33.33},{0,2284.49,1470.76,33.43},{0,2279.18,1450.29,33.43},{0,2276.21,1362.27,33.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=376,kind="object",names={enUS="Dun Modr"},flags=0,spawns={[[{0,-3231.32,-2453.92,15.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=377,kind="object",names={enUS="Menethil"},flags=0,spawns={[[{0,-3231.99,-2454.2,13.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=378,kind="object",names={enUS="Loch Modan"},flags=0,spawns={[[{0,-3231.02,-2454.87,14.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=379,kind="object",names={enUS="Loch Modan"},flags=0,spawns={[[{0,-3597.21,-2714.68,19.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=380,kind="object",names={enUS="Menethil"},flags=0,spawns={[[{0,-3597.88,-2713.78,18.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=381,kind="object",names={enUS="Grim Batol"},flags=0,spawns={[[{0,-3600.88,-2714.84,18.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=382,kind="object",names={enUS="Dun Modr"},flags=0,spawns={[[{0,-3597.65,-2713.63,18.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=386,kind="object",names={enUS="Metal Mace"},flags=0,spawns={[[{0,-5581.09,-429.38,398.68},{0,-5581.48,-432.39,397.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=387,kind="object",names={enUS="Loch Modan"},flags=0,spawns={[[{0,-2620.74,-2491.65,79.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=388,kind="object",names={enUS="Arathi Highlands"},flags=0,spawns={[[{0,-2620.21,-2490.75,78.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=389,kind="object",names={enUS="Dun Modr"},flags=0,spawns={[[{0,-2621.4,-2491.45,80.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=711,kind="object",names={enUS="Wanted!"},flags=0,spawns={[[{0,2285.97,288.69,35.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=759,kind="object",names={enUS="The Holy Spring"},flags=0,spawns={[[{0,-13803.3,372.89,93.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1162,kind="object",names={enUS="Menethil Harbor"},flags=0,spawns={[[{0,-2621.21,-2491.46,78.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1165,kind="object",names={enUS="Gunther's Books"},flags=0,spawns={[[{0,2569.4,-37.68,33.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1166,kind="object",names={enUS="Alexston's Chest"},flags=0,spawns={[[{0,-10672.2,1748.32,40.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1323,kind="object",names={enUS="Uther's Tomb Statue"},flags=0,spawns={[[{0,968.68,-1826.15,77.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1324,kind="object",names={enUS="Grom's Monument"},flags=0,spawns={[[{1,1632.57,-3075.0,85.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1557,kind="object",names={enUS="Lillith's Dinner Table"},flags=0,spawns={[[{0,2485.43,22.14,26.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1560,kind="object",names={enUS="Storage Chest"},flags=0,spawns={[[{0,-9463.14,-2.23,63.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1561,kind="object",names={enUS="Sealed Crate"},flags=0,spawns={[[{0,-8830.35,985.12,98.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1562,kind="object",names={enUS="Marshal Haggard's Chest"},flags=0,spawns={[[{0,-9549.08,-1439.21,62.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1564,kind="object",names={enUS="Ironforge"},flags=0,spawns={[[{0,-5507.56,-2050.34,399.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1565,kind="object",names={enUS="Loch Modan"},flags=0,spawns={[[{0,-5508.53,-2051.25,399.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1566,kind="object",names={enUS="Kharanos"},flags=0,spawns={[[{0,-5507.55,-2050.3,399.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1567,kind="object",names={enUS="Loch Modan"},flags=0,spawns={[[{0,-5592.13,-489.77,397.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1568,kind="object",names={enUS="Loch Modan"},flags=0,spawns={[[{0,-5608.29,-1503.12,399.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1569,kind="object",names={enUS="Ironforge"},flags=0,spawns={[[{0,-5608.28,-1501.34,399.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1570,kind="object",names={enUS="Kharanos"},flags=0,spawns={[[{0,-5608.29,-1501.34,398.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1571,kind="object",names={enUS="Dusty Spellbooks"},flags=0,spawns={[[{0,866.42,1231.33,52.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1572,kind="object",names={enUS="Kharanos"},flags=0,spawns={[[{0,-6239.47,315.57,383.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1573,kind="object",names={enUS="Kharanos"},flags=0,spawns={[[{0,-5910.55,57.52,372.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1585,kind="object",names={enUS="Explosive Charge"},flags=0,spawns={[[{0,-4750.57,-3389.01,284.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1586,kind="object",names={enUS="Crate of Candles"},flags=0,spawns={[[{0,2571.7,-46.74,33.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1587,kind="object",names={enUS="Turkey Leg"},flags=0,spawns={[[{0,-5663.7,-1566.62,384.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1593,kind="object",names={enUS="Corpse Laden Boat"},flags=0,spawns={[[{0,689.52,995.65,33.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1594,kind="object",names={enUS="Berard's Bookshelf"},flags=0,spawns={[[{0,-382.26,1644.94,24.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1595,kind="object",names={enUS="Westbrook Garrison"},flags=0,spawns={[[{0,-9752.12,683.76,27.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1596,kind="object",names={enUS="Westfall"},flags=0,spawns={[[{0,-9753.13,684.66,27.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1597,kind="object",names={enUS="Stormwind City"},flags=0,spawns={[[{0,-9752.96,682.69,27.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1598,kind="object",names={enUS="Goldshire"},flags=0,spawns={[[{0,-9752.95,682.68,26.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1599,kind="object",names={enUS="Shallow Grave"},flags=0,spawns={[[{0,970.84,599.32,53.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1604,kind="object",names={enUS="Black Smoke Emitter"},flags=0,spawns={[[{0,-3444.03,-2352.13,54.06},{0,-3453.85,-2358.36,54.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1605,kind="object",names={enUS="White Smoke Emitter"},flags=0,spawns={[[{0,-3445.06,-2351.94,54.18},{0,-3443.92,-2353.34,53.56},{0,-3443.19,-2351.28,53.56},{0,-3453.66,-2358.2,54.04},{0,-3452.61,-2359.31,53.5},{0,-3452.63,-2357.11,54.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1607,kind="object",names={enUS="Big Flame Emitter"},flags=0,spawns={[[{0,-3444.01,-2352.07,54.06},{0,-3443.27,-2351.39,51.93},{0,-3444.09,-2353.4,51.92},{0,-3441.88,-2352.9,52.95},{0,-3451.37,-2358.24,52.9},{0,-3453.76,-2358.25,53.97},{0,-3453.48,-2356.71,53.74},{0,-3453.4,-2359.79,51.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1609,kind="object",names={enUS="Dragonmaw Catapult"},flags=0,spawns={[[{0,-3443.71,-2352.21,51.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1610,kind="object",names={enUS="Incendicite Mineral Vein"},flags=0,spawns={[[{0,-3864.54,-2323.02,44.06},{0,-3870.25,-2383.63,26.58},{0,-3929.86,-2318.63,23.0},{0,-3813.83,-2279.43,33.75},{0,-3799.52,-2390.45,28.53},{0,-3863.12,-2476.62,41.49},{0,-3837.11,-2527.33,38.99},{0,-3805.75,-2471.3,27.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1617,kind="object",names={enUS="Silverleaf"},flags=0,spawns={[[{1,-560.9,-469.3,0.0},{0,-9715.0,1432.14,45.34},{1,5048.67,329.37,31.48},{1,7237.7,-783.0,26.59},{1,6172.95,366.95,33.24},{1,426.64,-2819.96,91.67},{0,2317.02,491.92,34.03},{1,1326.19,-4245.0,32.27},{1,1303.82,-4208.95,27.43},{1,62.31,-4479.89,47.77},{0,-10516.0,1896.24,38.19},{1,4454.28,467.75,50.93},{1,6645.38,361.74,26.85},{0,-10332.2,1244.15,39.59},{1,451.24,-3405.39,91.68},{1,8.51,-4230.0,76.86},{1,7184.15,-644.26,41.51},{1,-1156.79,-411.42,-26.67},{1,7039.44,44.65,18.1},{1,129.6,-2920.54,92.47},{1,-1589.33,-315.05,-28.37},{1,-1878.0,-3042.0,89.08},{1,1285.33,-4089.0,30.21},{1,1301.37,-4127.0,28.35},{1,600.74,-1319.0,91.67},{1,678.51,-1315.0,93.49},{1,6900.44,-524.0,43.78},{0,1139.96,1260.25,41.27},{1,7131.54,74.17,14.96},{1,7145.9,52.23,14.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1618,kind="object",names={enUS="Peacebloom"},flags=0,spawns={[[{0,-5933.92,-563.98,406.12},{0,-5968.41,-466.68,407.08},{1,-2013.9,-119.34,-7.14},{1,-41.51,-3118.83,91.67},{0,2188.6,953.8,35.98},{1,-912.0,-608.0,-55.0},{1,1166.19,-4927.81,16.6},{1,6719.4,207.84,23.21},{0,1292.74,861.81,35.73},{1,729.12,-2256.0,91.87},{0,-9797.62,1221.15,40.83},{0,1930.88,800.38,38.87},{1,-453.35,-4824.06,38.12},{1,-1717.0,283.77,50.03},{1,211.5,-4300.72,43.44},{1,-1950.0,-353.0,-4.0},{1,-592.27,-211.79,15.79},{1,-1684.0,-583.0,-24.0},{1,-978.5,78.12,31.38},{1,556.68,-1995.76,92.39},{1,193.47,-2882.15,92.46},{0,-9746.0,-1772.0,52.66},{1,-2383.87,-2246.75,91.69},{1,-86.0,-3649.0,27.18},{0,-9889.21,1136.34,34.28},{0,-470.1,1245.04,47.27},{0,1046.95,1074.42,38.26},{0,-9141.0,-2938.0,95.44},{0,-366.05,1367.42,34.43},{1,6536.77,-176.0,36.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1619,kind="object",names={enUS="Earthroot"},flags=0,spawns={[[{1,-603.9,151.3,0.0},{0,-5832.01,-546.66,398.91},{0,-5911.13,-516.64,403.77},{0,-5898.41,-19.0,369.38},{0,-10188.0,1545.83,45.0},{1,-1937.26,379.61,132.7},{0,98.57,786.72,73.79},{0,-10035.0,1424.36,41.56},{1,4482.3,31.69,88.28},{1,-1887.71,333.71,107.34},{0,-5612.0,-3104.0,366.22},{1,5174.2,355.33,36.26},{1,350.45,-1597.26,91.67},{1,288.73,-3507.36,26.28},{1,-2173.0,-1689.0,121.94},{0,2330.47,210.88,36.9},{1,-1683.05,-3926.45,14.77},{0,827.72,1257.76,55.36},{1,-1753.0,-3692.0,34.27},{0,-10418.8,2031.94,32.49},{1,-725.99,-1698.86,91.67},{1,-730.94,-1711.28,91.67},{1,663.15,-4806.97,26.25},{1,-1219.48,-3603.84,91.71},{1,-1568.58,-3925.92,5.33},{0,-593.01,748.07,116.33},{1,-1399.08,-3937.55,16.41},{1,-1427.45,-3886.49,11.18},{1,-1380.69,-3920.57,13.48},{1,-1399.88,-3897.8,10.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1620,kind="object",names={enUS="Mageroyal"},flags=0,spawns={[[{1,44.79,-1622.0,91.67},{0,-9159.08,-2782.82,89.21},{1,-3381.0,-2215.0,94.82},{1,-640.0,-2383.0,25.49},{0,-9699.21,1276.32,10.19},{1,58.78,-4299.0,64.14},{1,-1367.0,-3002.0,93.63},{1,-1153.0,-2355.0,92.64},{0,717.63,1453.1,61.33},{1,-2006.0,-2653.0,92.73},{1,-1823.0,-2687.0,94.97},{0,-10818.0,1641.0,39.94},{1,-1165.9,-2065.73,92.3},{1,-2051.0,-2569.0,91.67},{1,7358.92,-1121.79,45.06},{1,1001.31,-4820.73,16.75},{1,-1106.0,-3033.0,94.56},{1,-2016.0,-2487.0,94.06},{1,4533.32,422.4,33.74},{0,-5266.11,-3118.4,300.49},{1,-1700.0,-2615.0,93.2},{1,-1755.6,-2587.81,91.67},{0,-10017.7,1736.41,33.71},{1,544.44,-2343.0,96.57},{1,-3285.0,-1723.0,91.67},{1,-23.0,-2077.0,94.59},{1,-3283.59,-2118.74,91.84},{1,7194.74,70.15,11.28},{1,7334.58,-218.0,12.31},{0,-10184.0,1916.1,37.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1621,kind="object",names={enUS="Briarthorn"},flags=0,spawns={[[{1,1242.43,-3667.0,91.89},{0,-9927.0,814.63,30.06},{0,-472.0,-381.0,50.76},{1,1770.13,-2185.0,95.02},{0,726.71,1387.03,72.84},{0,-336.0,-621.0,54.96},{0,-856.86,-105.34,24.88},{1,-1836.0,-2734.0,91.9},{1,-2576.0,-1783.0,93.47},{1,7286.81,-139.0,14.47},{1,3109.13,-309.0,123.84},{1,-2009.0,-1792.0,91.73},{0,-10339.0,-800.0,50.32},{1,2052.25,-930.0,97.92},{1,7110.92,-809.0,68.49},{1,-3004.0,-1978.0,91.68},{0,79.43,1247.94,65.57},{0,-9874.0,1417.02,58.86},{1,-4032.0,-1959.0,92.49},{0,-9273.0,-2757.0,88.8},{1,-1796.0,-3535.0,92.62},{1,-1797.42,-2472.61,91.67},{0,-831.0,151.92,37.32},{1,-658.0,-3382.0,91.73},{1,1058.32,-3678.57,36.06},{0,-10548.4,-1001.86,56.34},{0,-10425.0,49.22,44.25},{1,2175.57,-667.0,113.11},{1,5449.31,113.31,33.99},{1,-1874.0,-1981.0,92.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1622,kind="object",names={enUS="Bruiseweed"},flags=0,spawns={[[{1,-6462.0,-4217.0,-58.57},{0,-10503.0,330.8,30.44},{0,-9795.0,1013.02,30.41},{0,-10516.0,1570.3,46.94},{0,-2464.0,-1783.0,16.3},{0,-2870.0,-1531.0,9.69},{0,-2947.0,-1722.0,11.9},{0,-10837.0,-1379.0,52.75},{0,-10857.0,-1362.0,53.92},{0,-10720.0,1720.89,43.41},{0,-10104.0,1067.56,37.35},{0,-224.0,-628.0,66.96},{1,-1709.0,1956.0,61.77},{1,-1792.0,2033.69,69.62},{0,-2989.0,-2947.0,31.61},{0,-2789.0,-2233.0,50.76},{0,-10964.0,-303.0,28.78},{0,-10270.0,1371.04,40.99},{0,-11076.0,-220.0,21.89},{0,-11002.0,-313.0,39.97},{1,-1629.0,-1645.0,91.79},{0,-4900.0,-4015.0,303.92},{1,-3283.0,-1813.0,94.38},{1,2337.95,214.03,154.47},{1,2300.08,195.73,153.28},{0,-670.0,457.74,74.42},{1,-72.0,-706.0,-1.0},{1,-128.0,-650.0,-2.0},{1,-1249.0,2688.31,111.56},{0,-9912.0,971.18,35.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1623,kind="object",names={enUS="Wild Steelbloom"},flags=0,spawns={[[{1,739.28,1989.3,44.66},{1,-5476.0,-3215.0,-19.0},{1,2893.93,831.05,130.24},{0,-11461.0,-358.0,62.92},{0,-13827.0,428.95,94.32},{0,-1897.0,-1690.0,65.49},{1,1648.87,1053.38,138.94},{1,2095.36,-2128.0,137.01},{1,2697.95,-805.0,148.43},{0,-3598.0,-1910.0,100.26},{0,-969.0,-3802.0,150.96},{1,-3017.0,-2237.0,144.78},{0,-1244.0,-2132.0,80.89},{1,-4888.0,-1246.0,-32.0},{0,-934.0,-2518.0,61.79},{1,599.2,1983.93,11.99},{1,590.94,1979.96,18.21},{0,-7321.0,-3131.0,324.81},{0,-923.0,-2652.0,105.41},{0,-3074.0,-3262.0,99.64},{0,-3084.0,-3144.0,100.43},{0,-3090.0,-3148.0,99.59},{1,1291.34,1352.82,153.69},{1,1599.41,107.94,22.43},{1,-4632.0,-1353.0,-35.0},{1,214.27,-431.0,30.88},{0,-6541.0,-3421.0,290.76},{1,1705.22,637.66,198.43},{0,-12224.0,-29.0,20.0},{0,-3496.0,-2266.0,81.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1624,kind="object",names={enUS="Kingsblood"},flags=0,spawns={[[{0,-2949.0,-2520.0,28.25},{0,-47.92,116.63,58.51},{1,3492.29,34.01,2.16},{0,-10226.6,-3333.69,22.4},{0,-10108.0,-3616.0,22.88},{0,-689.93,-1151.69,58.92},{1,580.5,1534.3,-11.0},{0,-10660.1,151.21,40.38},{0,-11699.0,-823.0,35.56},{1,-967.0,2084.36,62.11},{0,-1348.0,-3081.0,36.64},{1,-1858.0,-3239.0,81.33},{1,-5675.0,-2252.0,-54.0},{0,-13909.5,79.0,15.09},{0,-12606.2,-901.58,52.71},{1,624.49,1695.42,-19.0},{0,-751.51,120.36,42.11},{1,-579.0,-2064.0,55.55},{1,-3135.0,-2235.9,91.95},{0,-1120.17,-2289.11,50.13},{0,-7087.0,-2413.0,243.66},{1,-3918.0,-2120.0,91.68},{0,-378.0,-422.0,53.2},{1,-6613.46,-3584.18,-58.75},{0,-12135.6,-598.05,14.62},{1,-6176.0,-4247.0,-59.0},{1,-28.72,-721.87,-7.72},{0,-11048.5,-694.96,47.58},{0,-11970.0,67.42,13.57},{1,682.09,1628.0,-22.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1627,kind="object",names={enUS="Dalaran Crate"},flags=0,spawns={[[{0,-22.5,1354.5,59.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1628,kind="object",names={enUS="Grave Moss"},flags=0,spawns={[[{0,-10358.0,237.7,34.27},{0,-10566.0,228.78,29.45},{0,-2887.61,-2191.98,25.58},{0,-10555.0,442.75,37.03},{0,-10983.0,-1280.0,52.85},{1,-1243.92,1856.61,50.15},{0,-10482.0,203.28,31.13},{0,-10497.0,175.28,33.87},{0,-11005.0,-1287.0,53.09},{1,-1356.0,2032.14,50.14},{1,-3996.0,-1863.0,91.67},{1,-1359.0,2032.18,50.14},{0,488.09,-316.0,155.56},{0,479.01,-310.0,156.11},{0,-10357.0,216.2,33.13},{0,-10334.0,228.52,32.8},{0,-10427.0,379.12,44.27},{0,-1498.0,-1847.0,68.77},{0,504.44,-291.0,152.69},{1,-1228.0,1975.78,50.16},{0,-10444.0,221.3,31.83},{0,-2874.28,-2189.41,24.36},{0,-11003.0,-1333.63,51.95},{0,-11042.0,-1317.0,53.63},{0,-2844.0,-2231.0,30.75},{0,-2852.0,-2202.0,30.73},{0,-10557.0,226.47,29.6},{0,-1505.0,-1886.0,68.43},{0,-2884.0,-2157.0,25.29},{0,-10550.0,282.7,28.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1630,kind="object",names={enUS="Brill"},flags=0,spawns={[[{0,1938.4,1584.38,81.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1631,kind="object",names={enUS="Agamand Mills"},flags=0,spawns={[[{0,2199.82,1182.34,31.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1632,kind="object",names={enUS="Brill"},flags=0,spawns={[[{0,2199.82,1182.32,30.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1633,kind="object",names={enUS="Brill"},flags=0,spawns={[[{0,2208.14,1053.3,29.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1634,kind="object",names={enUS="Agamand Mills"},flags=0,spawns={[[{0,2210.21,1054.52,29.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1638,kind="object",names={enUS="Deathknell"},flags=0,spawns={[[{0,2200.22,1183.99,31.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1639,kind="object",names={enUS="Deathknell"},flags=0,spawns={[[{0,2208.55,1054.92,29.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1643,kind="object",names={enUS="Brill"},flags=0,spawns={[[{0,2188.94,660.64,33.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1644,kind="object",names={enUS="Agamand Mills"},flags=0,spawns={[[{0,2187.56,662.6,31.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1645,kind="object",names={enUS="Deathknell"},flags=0,spawns={[[{0,2187.58,662.57,33.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1646,kind="object",names={enUS="Silverpine"},flags=0,spawns={[[{0,2217.73,259.58,32.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1647,kind="object",names={enUS="Deathknell"},flags=0,spawns={[[{0,2219.78,260.83,34.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1648,kind="object",names={enUS="Agamand Mills"},flags=0,spawns={[[{0,2219.77,260.81,32.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1649,kind="object",names={enUS="Monastery"},flags=0,spawns={[[{0,2037.2,155.57,33.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1650,kind="object",names={enUS="Plaguelands"},flags=0,spawns={[[{0,2037.14,155.52,32.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1651,kind="object",names={enUS="Deathknell"},flags=0,spawns={[[{0,2038.91,157.14,32.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1652,kind="object",names={enUS="Brill"},flags=0,spawns={[[{0,2038.89,157.16,33.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1653,kind="object",names={enUS="Silverpine"},flags=0,spawns={[[{0,2037.23,157.22,32.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1654,kind="object",names={enUS="Silverpine"},flags=0,spawns={[[{0,2028.62,53.38,32.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1655,kind="object",names={enUS="Monastery"},flags=0,spawns={[[{0,2029.8,52.21,33.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1656,kind="object",names={enUS="Plaguelands"},flags=0,spawns={[[{0,2028.64,51.04,33.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1657,kind="object",names={enUS="Monastery"},flags=0,spawns={[[{0,2659.37,-639.66,109.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1658,kind="object",names={enUS="Brill"},flags=0,spawns={[[{0,1981.24,248.25,36.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1659,kind="object",names={enUS="Plaguelands"},flags=0,spawns={[[{0,1981.36,248.16,35.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1660,kind="object",names={enUS="Silverpine"},flags=0,spawns={[[{0,1980.1,250.34,37.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1661,kind="object",names={enUS="The Undercity"},flags=0,spawns={[[{0,2208.14,1053.3,28.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1662,kind="object",names={enUS="The Undercity"},flags=0,spawns={[[{0,2188.92,660.63,31.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1663,kind="object",names={enUS="The Undercity"},flags=0,spawns={[[{0,2217.72,259.56,34.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1664,kind="object",names={enUS="The Undercity"},flags=0,spawns={[[{0,2037.23,157.22,33.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1665,kind="object",names={enUS="The Undercity"},flags=0,spawns={[[{0,2028.6,53.35,33.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1666,kind="object",names={enUS="The Undercity"},flags=0,spawns={[[{0,1979.63,248.69,37.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1667,kind="object",names={enUS="Incendicite Mineral Vein"},flags=0,spawns={[[{0,-3785.22,-2375.88,30.6},{0,-3895.7,-2362.62,22.89},{0,-3856.98,-2304.95,43.18},{0,-3833.58,-2299.88,30.47},{0,-3830.57,-2431.7,26.53},{0,-3877.42,-2484.44,41.59},{0,-3758.25,-2456.14,28.31},{0,-3884.85,-2310.76,25.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1668,kind="object",names={enUS="Dun Algaz"},flags=0,spawns={[[{0,-3597.3,-2714.84,17.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1669,kind="object",names={enUS="Dun Algaz"},flags=0,spawns={[[{0,-3231.02,-2454.8,14.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1673,kind="object",names={enUS="Fel Cone"},flags=0,spawns={[[{1,9607.42,1053.84,1269.58},{1,9516.17,1272.43,1297.37},{1,9551.78,1168.37,1267.01},{1,9751.86,1151.12,1281.73},{1,9299.34,1331.47,1286.07},{1,9215.11,1379.79,1308.75},{1,9330.11,641.2,1315.31},{1,9303.36,763.68,1311.37},{1,9490.28,744.07,1256.12},{1,9196.3,1237.08,1315.23},{1,9143.59,1357.98,1323.15},{1,9236.33,1168.09,1314.27},{1,9868.68,321.11,1321.75},{1,9827.02,1256.3,1295.36},{1,9927.07,808.98,1316.98},{1,9948.04,820.45,1331.09},{1,9952.19,853.89,1320.45},{1,9682.39,1866.22,1303.84},{1,9490.06,1695.61,1290.97},{1,10017.8,677.3,1323.01},{1,10038.3,1515.71,1291.4},{1,10050.3,1391.07,1277.51},{1,9719.25,808.45,1295.91},{1,9752.63,810.28,1299.55},{1,9867.27,1833.8,1319.41},{1,9999.05,1708.6,1326.85},{1,9928.43,1736.16,1329.72},{1,9343.47,1481.88,1274.27},{1,9251.32,1542.67,1294.0},{1,9809.61,1118.13,1293.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1674,kind="object",names={enUS="Gnomeregan"},flags=0,spawns={[[{0,-5262.73,-483.06,387.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1675,kind="object",names={enUS="The Sepulcher"},flags=0,spawns={[[{0,1292.7,1078.13,53.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1676,kind="object",names={enUS="Pyrewood Village"},flags=0,spawns={[[{0,1292.71,1078.12,53.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1677,kind="object",names={enUS="Tirisfal"},flags=0,spawns={[[{0,1292.74,1078.11,53.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1678,kind="object",names={enUS="Ambermill"},flags=0,spawns={[[{0,639.81,1290.94,86.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1679,kind="object",names={enUS="Pyrewood Village"},flags=0,spawns={[[{0,639.84,1290.95,85.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1680,kind="object",names={enUS="Shadowfang Keep"},flags=0,spawns={[[{0,639.84,1290.94,85.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1681,kind="object",names={enUS="Tirisfal"},flags=0,spawns={[[{0,639.94,1291.03,86.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1685,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-4816.34,-1250.14,501.9},{1,9916.11,2308.03,1330.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1686,kind="object",names={enUS="The Sepulcher"},flags=0,spawns={[[{0,639.83,1291.0,86.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1687,kind="object",names={enUS="The Sepulcher"},flags=0,spawns={[[{0,342.82,1249.18,81.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1688,kind="object",names={enUS="Tirisfal"},flags=0,spawns={[[{0,342.82,1249.18,80.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1689,kind="object",names={enUS="Ambermill"},flags=0,spawns={[[{0,342.65,1249.23,81.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1690,kind="object",names={enUS="Pyrewood"},flags=0,spawns={[[{0,342.67,1249.23,80.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1691,kind="object",names={enUS="Shadowfang Keep"},flags=0,spawns={[[{0,342.67,1249.23,80.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1692,kind="object",names={enUS="Deep Elem Mine"},flags=0,spawns={[[{0,340.22,1249.68,80.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1693,kind="object",names={enUS="Ambermill"},flags=0,spawns={[[{0,-138.25,1182.22,63.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1694,kind="object",names={enUS="The Sepulcher"},flags=0,spawns={[[{0,-138.22,1182.31,63.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1695,kind="object",names={enUS="Pyrewood Village"},flags=0,spawns={[[{0,-138.36,1182.31,63.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1696,kind="object",names={enUS="Shadowfang Keep"},flags=0,spawns={[[{0,-138.33,1182.32,63.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1697,kind="object",names={enUS="Tirisfal"},flags=0,spawns={[[{0,-138.24,1182.3,63.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1698,kind="object",names={enUS="Gilneas"},flags=0,spawns={[[{0,-138.33,1182.32,62.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1699,kind="object",names={enUS="Hillsbrad Plains"},flags=0,spawns={[[{0,-138.32,1182.32,62.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1700,kind="object",names={enUS="Pyrewood Village"},flags=0,spawns={[[{0,-140.43,872.05,63.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1701,kind="object",names={enUS="Shadowfang Keep"},flags=0,spawns={[[{0,-140.43,872.06,62.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1702,kind="object",names={enUS="The Sepulcher"},flags=0,spawns={[[{0,-140.42,872.05,62.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1703,kind="object",names={enUS="Gilneas"},flags=0,spawns={[[{0,-140.41,872.05,61.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1704,kind="object",names={enUS="Hillsbrad Plains"},flags=0,spawns={[[{0,-140.52,871.97,63.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1705,kind="object",names={enUS="Pyrewood Village"},flags=0,spawns={[[{0,-362.58,1185.08,65.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1706,kind="object",names={enUS="Shadowfang Keep"},flags=0,spawns={[[{0,-362.58,1185.07,64.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1707,kind="object",names={enUS="Gilneas"},flags=0,spawns={[[{0,-362.57,1185.07,64.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1708,kind="object",names={enUS="Ambermill"},flags=0,spawns={[[{0,-362.61,1185.03,65.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1709,kind="object",names={enUS="The Sepulcher"},flags=0,spawns={[[{0,-362.62,1185.01,64.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1710,kind="object",names={enUS="Hillsbrad Foothills"},flags=0,spawns={[[{0,-362.61,1185.03,65.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1711,kind="object",names={enUS="Gilneas"},flags=0,spawns={[[{0,-358.39,1313.26,36.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1712,kind="object",names={enUS="Ambermill"},flags=0,spawns={[[{0,-358.35,1313.27,36.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1713,kind="object",names={enUS="Hillsbrad Plains"},flags=0,spawns={[[{0,-358.35,1313.27,35.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1714,kind="object",names={enUS="Pyrewood Village"},flags=0,spawns={[[{0,-358.35,1313.35,36.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1715,kind="object",names={enUS="Shadowfang Keep"},flags=0,spawns={[[{0,-358.35,1313.35,35.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1720,kind="object",names={enUS="Stanley's Dish"},flags=0,spawns={[[{0,-351.93,20.16,54.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1721,kind="object",names={enUS="Locked ball and chain"},flags=0,spawns={[[{0,-485.26,-1343.86,53.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1722,kind="object",names={enUS="Locked ball and chain"},flags=0,spawns={[[{0,-445.85,-1486.69,92.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1723,kind="object",names={enUS="Mudsnout Blossom"},flags=0,spawns={[[{0,-874.06,-979.79,30.35},{0,-904.67,-973.27,30.35},{0,-942.5,-1009.07,30.35},{0,-922.7,-1002.16,30.35},{0,-895.92,-1028.62,30.35},{0,-912.23,-1042.36,30.35},{0,-879.27,-1003.03,30.35},{0,-897.24,-961.19,30.35},{0,-906.84,-1006.82,30.35},{0,-935.59,-985.06,30.35},{0,-916.1,-974.29,30.35},{0,-904.9,-950.07,30.79},{0,-910.74,-1026.56,30.35},{0,-881.3,-985.35,30.35},{0,-925.71,-944.54,31.27},{0,-895.22,-1006.31,30.35},{0,-914.49,-987.07,30.35},{0,-933.91,-1017.14,30.35},{0,-906.77,-999.29,30.35},{0,-883.67,-1021.39,30.35},{0,-933.46,-964.13,30.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1726,kind="object",names={enUS="Missing: Corporal Keeshan"},flags=0,spawns={[[{0,-9247.39,-2145.58,63.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1727,kind="object",names={enUS="Keg of Shindigger Stout"},flags=0,spawns={[[{0,-1302.09,-1251.33,32.12},{0,-1308.41,-1259.48,38.79},{0,-1325.47,-1222.34,32.12},{0,-1331.36,-1238.03,32.12},{0,-1309.97,-1225.24,22.96},{0,-1327.42,-1223.41,38.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1728,kind="object",names={enUS="Dusty Rug"},flags=0,spawns={[[{0,0.49,-943.41,61.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1729,kind="object",names={enUS="Tainted Keg"},flags=0,spawns={[[{0,0.44,-942.79,61.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1730,kind="object",names={enUS="Tainted Keg Smoke"},flags=0,spawns={[[{0,0.44,-942.79,61.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1731,kind="object",names={enUS="Copper Vein"},flags=0,spawns={[[{1,-2000.81,-1117.73,83.83},{1,6061.28,89.87,44.25},{1,-303.0,-4871.0,36.64},{1,497.18,-4427.0,47.45},{1,647.76,-4755.22,22.25},{1,463.74,-4203.0,26.99},{1,193.14,-4449.0,32.77},{1,110.43,-4593.55,69.83},{1,-1530.36,-3934.37,11.9},{1,6636.36,-84.09,30.02},{1,-4977.0,-1838.0,-38.0},{1,1127.29,-4691.03,19.82},{1,-3003.0,269.92,104.59},{1,-4937.0,-1566.0,-26.0},{1,-5576.58,-3465.93,-46.91},{1,1178.94,-4858.16,24.75},{1,5665.6,352.15,17.62},{1,696.49,313.62,72.75},{1,-4629.0,-1709.0,-27.0},{1,-507.0,-5222.0,13.4},{1,1466.95,-4775.0,8.58},{1,1199.76,-4642.0,19.92},{1,-5079.0,-2066.0,-51.0},{1,6896.85,-630.0,85.77},{1,-9.0,-4221.0,94.55},{1,-4624.0,-1722.0,-29.0},{1,-5073.0,-1271.0,-30.0},{1,48.07,-281.0,22.87},{1,-191.01,1279.91,96.07},{1,37.76,-4547.0,83.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1732,kind="object",names={enUS="Tin Vein"},flags=0,spawns={[[{1,7387.24,-372.0,4.48},{1,626.58,-1219.0,92.14},{1,2730.26,-3700.82,92.1},{1,-1940.0,1653.59,62.65},{1,2524.86,1767.01,357.39},{1,3319.0,-680.59,163.89},{1,-1521.0,1964.46,67.37},{1,2508.13,-1446.0,172.04},{1,7476.1,-941.81,24.66},{1,4180.47,1107.06,28.84},{1,3826.41,240.9,5.25},{1,5954.85,-58.0,47.11},{1,-1120.0,2109.99,85.87},{1,5662.14,10.9,68.68},{1,3340.94,49.98,25.13},{1,7263.68,-972.0,48.55},{1,3045.58,279.5,50.12},{1,5738.26,499.74,6.8},{1,-1277.0,2161.87,99.14},{1,-704.54,1343.63,94.38},{1,5573.86,468.62,20.34},{1,-5135.0,-2361.0,-52.0},{1,-284.0,1431.68,105.8},{1,4896.88,826.58,-1.0},{1,-1443.0,994.0,96.11},{1,-1729.69,-3879.37,25.87},{1,7062.76,-212.0,47.98},{1,7948.17,-1082.0,35.58},{1,-2057.46,2282.55,68.23},{1,73.37,-294.0,37.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1733,kind="object",names={enUS="Silver Vein"},flags=0,spawns={[[{1,-1659.0,-2294.0,87.1},{1,2274.85,-2824.09,131.83},{1,2347.68,-2822.3,129.36},{1,2272.06,-2966.93,120.69},{1,2259.0,-2947.02,113.53},{1,1948.91,-2897.51,101.79},{1,1877.71,-2865.41,76.11},{1,1836.67,-2941.54,97.79},{1,1989.7,-3208.08,101.04},{1,2052.12,-3289.35,93.93},{1,1866.93,-3179.24,93.99},{1,1824.93,-3199.7,93.04},{1,1758.81,-3191.94,94.09},{1,1739.98,-3154.85,92.23},{1,1649.73,-3048.86,91.99},{1,1598.2,-3088.08,90.23},{1,1999.45,-2641.09,102.07},{1,2124.21,-2423.28,102.96},{1,2129.12,-2323.16,110.79},{1,2096.34,-2264.55,112.14},{1,1995.14,-2046.14,109.71},{1,2350.81,-1913.7,72.32},{1,2348.42,-1912.43,70.21},{1,2350.46,-1911.86,70.97},{1,2349.66,-1912.81,73.11},{1,2350.45,-1914.29,77.62},{1,2346.65,-1913.4,72.45},{1,2427.41,-2280.99,138.64},{1,2435.44,-2368.75,145.75},{1,2604.09,-2360.54,168.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1734,kind="object",names={enUS="Gold Vein"},flags=0,spawns={[[{1,-8210.0,-5065.0,28.39},{1,-6948.0,-4198.0,25.86},{1,-8296.0,-5138.0,7.18},{1,-6725.0,-3720.0,-24.0},{1,-9394.0,-3066.0,24.97},{1,-6925.0,-3290.0,30.68},{1,-4618.0,-1479.0,-41.0},{1,-5798.0,-3914.0,-96.0},{1,-9425.0,-4073.0,-47.0},{1,-8108.0,-5173.0,16.27},{1,-5173.0,-1433.0,-30.0},{1,-5154.0,-1302.0,-39.0},{1,-7128.0,-2875.0,11.84},{1,-6798.0,-2720.0,40.75},{1,-4922.0,-1123.0,-36.0},{1,-5214.0,-1490.0,-38.0},{1,-8342.0,-4487.0,23.46},{1,-8486.0,-4531.0,12.76},{1,-4872.0,-2122.0,-40.0},{1,-5275.0,-2826.0,-50.0},{1,-7351.0,-4522.0,11.51},{1,-7602.0,-4191.0,15.4},{1,-7309.0,-4503.0,12.75},{1,-9441.0,-3371.0,33.08},{1,-8943.0,-2349.0,13.03},{1,-9538.0,-2230.0,63.65},{1,-9543.0,-2498.0,27.53},{1,-9505.0,-3490.0,48.51},{1,-4780.0,-1545.0,-38.0},{1,-6148.0,-4358.0,-51.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1735,kind="object",names={enUS="Iron Deposit"},flags=0,spawns={[[{1,2053.78,-2336.0,104.59},{1,1487.92,-2473.0,124.79},{1,2468.39,-2019.0,142.32},{1,-5334.0,-1621.0,-52.0},{1,2400.0,-2055.0,138.42},{1,-5590.0,-3001.0,-46.0},{1,-5575.0,-2488.0,-50.0},{1,-1895.0,2640.62,77.92},{1,-5486.0,-3330.0,-28.0},{1,-4813.0,-1691.0,-48.0},{1,-6662.0,-3458.0,-57.0},{1,1767.08,-3204.0,95.83},{1,-5568.0,-1577.0,10.08},{1,-4761.0,-1064.0,-54.13},{1,-4709.0,-988.0,-50.42},{1,-5688.0,-2550.0,-50.0},{1,2234.63,-2851.0,121.67},{1,-4877.0,-1188.0,-47.0},{1,-1426.0,2782.99,112.29},{1,1824.87,-3198.0,92.7},{1,-1167.23,2198.37,89.18},{1,1402.95,-2432.0,137.07},{1,-4732.0,-1166.0,-34.0},{1,2053.67,-2256.0,121.6},{1,-5426.0,-3045.0,-27.0},{1,-6613.0,-3895.0,-56.0},{1,-4785.0,-1944.0,-40.0},{1,-864.0,2058.47,70.01},{1,-1830.0,2358.91,84.6},{1,2616.05,-2379.0,172.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1736,kind="object",names={enUS="Shipment of Iron"},flags=0,spawns={[[{0,-569.5,42.27,49.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1740,kind="object",names={enUS="Syndicate Documents"},flags=0,spawns={[[{0,232.15,-849.55,147.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1743,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,2039.03,150.28,34.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1744,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,2038.58,147.19,34.25},{529,991.35,1014.72,-42.6},{529,996.23,1001.88,-42.6},{529,991.05,1001.65,-42.6},{529,984.52,1007.21,-42.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1745,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-11042.4,1452.14,45.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1748,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5581.04,-429.56,397.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1749,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-5579.04,-428.93,397.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1759,kind="object",names={enUS="Hillsbrad Town Registry"},flags=0,spawns={[[{0,-486.06,121.95,60.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1760,kind="object",names={enUS="Weathered Bookcase"},flags=0,spawns={[[{0,634.33,-292.52,152.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1761,kind="object",names={enUS="Hillsbrad Proclamation"},flags=0,spawns={[[{0,-490.59,115.35,61.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1763,kind="object",names={enUS="WANTED"},flags=0,spawns={[[{0,-42.73,-937.62,54.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1764,kind="object",names={enUS="Locked ball and chain"},flags=0,spawns={[[{0,684.73,-895.3,171.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1765,kind="object",names={enUS="Worn Wooden Chest"},flags=0,spawns={[[{0,1226.3,-313.66,43.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1766,kind="object",names={enUS="Fire"},flags=0,spawns={[[{0,-6372.62,571.35,385.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1767,kind="object",names={enUS="Helcular's Grave"},flags=0,spawns={[[{0,-738.66,-621.41,18.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1768,kind="object",names={enUS="Flame of Azel"},flags=0,spawns={[[{0,-198.58,-337.76,72.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1769,kind="object",names={enUS="Flame of Veraz"},flags=0,spawns={[[{0,-166.44,-342.88,53.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1770,kind="object",names={enUS="Flame of Uzel"},flags=0,spawns={[[{0,263.44,-268.0,145.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1771,kind="object",names={enUS="Southshore"},flags=0,spawns={[[{0,-679.39,39.6,47.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1772,kind="object",names={enUS="Tarren Mill"},flags=0,spawns={[[{0,-679.39,39.61,46.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1773,kind="object",names={enUS="Hillsbrad"},flags=0,spawns={[[{0,-679.17,39.72,47.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1774,kind="object",names={enUS="Silverpine Forest"},flags=0,spawns={[[{0,-679.38,39.81,47.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1775,kind="object",names={enUS="Tarren Mill"},flags=0,spawns={[[{0,-429.71,-582.91,53.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1776,kind="object",names={enUS="Durnholde Keep"},flags=0,spawns={[[{0,-429.72,-582.91,53.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1777,kind="object",names={enUS="Silverpine Forest"},flags=0,spawns={[[{0,-429.7,-582.7,53.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1778,kind="object",names={enUS="Hillsbrad"},flags=0,spawns={[[{0,-429.69,-582.7,53.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1779,kind="object",names={enUS="Southshore"},flags=0,spawns={[[{0,-429.87,-582.82,53.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1780,kind="object",names={enUS="Tarren Mill"},flags=0,spawns={[[{0,-373.46,-771.21,54.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1781,kind="object",names={enUS="Alterac Mountains"},flags=0,spawns={[[{0,-373.47,-771.2,54.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1782,kind="object",names={enUS="Hillsbrad"},flags=0,spawns={[[{0,-373.62,-771.1,54.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1783,kind="object",names={enUS="Southshore"},flags=0,spawns={[[{0,-373.6,-771.1,54.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1784,kind="object",names={enUS="Dun Garok"},flags=0,spawns={[[{0,-373.6,-771.24,54.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1785,kind="object",names={enUS="Durnholde Keep"},flags=0,spawns={[[{0,-373.58,-771.25,54.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1786,kind="object",names={enUS="Dun Garok"},flags=0,spawns={[[{0,-668.67,-1308.53,66.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1787,kind="object",names={enUS="Arathi Highlands"},flags=0,spawns={[[{0,-668.68,-1308.52,65.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1788,kind="object",names={enUS="Southshore"},flags=0,spawns={[[{0,-668.59,-1308.38,65.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1789,kind="object",names={enUS="Tarren Mill"},flags=0,spawns={[[{0,-668.59,-1308.38,66.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1790,kind="object",names={enUS="Durnholde Keep"},flags=0,spawns={[[{0,-668.59,-1308.5,66.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1791,kind="object",names={enUS="Arathi Highlands"},flags=0,spawns={[[{0,-777.36,-1471.55,61.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1792,kind="object",names={enUS="Durnholde Keep"},flags=0,spawns={[[{0,-777.27,-1471.47,61.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1793,kind="object",names={enUS="Dun Garok"},flags=0,spawns={[[{0,-777.49,-1471.47,61.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1794,kind="object",names={enUS="Tarren Mill"},flags=0,spawns={[[{0,-777.27,-1471.47,61.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1795,kind="object",names={enUS="Southshore"},flags=0,spawns={[[{0,-777.27,-1471.47,60.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1796,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-551.63,-1434.63,52.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1797,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-550.34,-1437.02,52.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1798,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10326.5,624.47,26.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1799,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10927.8,-382.36,39.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1801,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8959.95,-2079.81,132.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1802,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8694.52,-2343.68,156.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1803,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8887.98,-2170.61,132.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1804,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8941.22,-2313.92,132.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1805,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-8982.22,-2184.03,132.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1806,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9036.92,-2411.91,129.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1807,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9101.38,-2034.23,128.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1808,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9462.8,-1895.16,82.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1809,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9498.0,-1905.51,79.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1810,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9199.0,-2896.18,112.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1811,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9295.96,-3199.75,105.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1812,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9373.79,-3164.97,83.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1813,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9444.47,-3078.38,136.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1814,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9163.2,-3286.05,101.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1815,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9229.14,-3303.42,101.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1816,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9257.98,-3217.15,101.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1817,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9410.35,-3387.38,88.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1818,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9552.73,-3260.94,48.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1819,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9791.94,-2205.93,58.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1820,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9792.47,-2242.62,69.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1821,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9715.57,-3180.91,58.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1822,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10259.4,-734.09,45.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1824,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11033.8,-895.49,63.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1825,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11073.0,-813.82,58.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1826,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11183.9,-843.71,76.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1827,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10795.3,-1363.71,39.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1828,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11014.6,-1111.94,39.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1829,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9954.27,-3637.75,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1830,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9963.63,-3715.78,21.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1831,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-10370.7,-3371.53,21.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1832,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-10852.7,-4088.34,21.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1833,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9913.26,1772.61,10.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1834,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10024.6,1881.3,13.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1835,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10024.8,1817.23,37.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1836,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9724.96,1444.73,44.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1837,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9752.11,1192.54,40.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1838,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9884.45,1552.73,43.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1839,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9714.08,1045.22,35.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1840,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10143.8,1732.91,31.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1841,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10662.8,2042.55,8.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1842,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10490.9,1328.44,42.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1843,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10653.5,1003.77,32.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1844,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10720.9,1864.91,32.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1845,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10752.1,1954.68,37.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1846,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10925.4,1990.61,34.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1847,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11013.4,2031.0,10.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1848,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11017.5,1926.7,34.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1849,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11159.7,1709.93,42.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1850,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10825.8,1325.7,34.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1851,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-10859.6,1163.74,37.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1852,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11032.0,1041.22,36.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1853,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11048.9,898.37,36.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1854,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11038.5,782.85,37.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1855,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11130.1,938.9,36.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1856,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11102.7,789.15,37.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1857,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11134.0,1040.79,33.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1858,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11134.0,886.57,38.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1859,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11154.7,735.0,32.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1860,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11322.4,1720.98,36.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1864,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11241.8,1156.04,89.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1865,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11269.6,1450.98,89.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1866,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-2904.37,-1841.74,9.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1867,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-2905.01,-2045.62,9.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1868,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-2967.61,-1690.36,9.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1869,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-3054.14,-1684.7,9.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1870,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-3086.72,-1999.12,9.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1871,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,2530.24,-902.41,56.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1872,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,1791.16,1340.98,89.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1873,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,2029.24,72.61,34.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1874,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-2907.9,-2574.9,33.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1875,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-2999.5,-2512.56,11.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1876,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-3025.01,-2255.72,9.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1877,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-3041.22,-2163.51,9.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1878,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-3102.52,-2194.55,9.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1879,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-3101.83,-2273.5,9.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1880,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-2825.36,-2873.02,32.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1881,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-2873.63,-2953.91,33.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1882,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-2928.25,-2969.52,30.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1883,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-3330.28,-2271.18,51.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1884,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-3396.1,-2284.52,51.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1885,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-3433.04,-2428.64,52.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1886,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-3643.82,-2599.13,51.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1887,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-4242.64,-2374.14,204.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1888,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-3759.18,-2916.86,12.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1889,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-4063.97,-2981.95,11.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1890,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-4141.47,-2941.38,11.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1891,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-4220.16,-2692.18,41.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1892,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,1178.17,-550.93,71.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1893,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,1112.12,-716.39,71.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1894,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,996.47,-787.11,108.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1895,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,935.95,-844.89,114.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1896,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-819.25,-571.79,15.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1897,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-821.99,-572.15,15.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1898,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,235.28,-847.55,146.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1901,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,1870.57,-1325.53,60.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1902,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,2317.88,-1870.18,91.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1903,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,2208.55,-1774.02,62.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1904,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,2092.69,-1809.75,56.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1905,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,3003.51,-1510.75,145.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1906,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,2393.66,-1500.97,60.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1908,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-4789.69,-3026.56,301.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1909,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-4942.91,-3016.25,328.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1911,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-5283.56,-2700.25,343.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1912,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-4977.35,-3497.51,305.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1914,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-5534.63,-2729.63,367.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1915,kind="object",names={enUS="Cooking Fire"},flags=0,spawns={[[{0,-5707.29,-3785.8,322.83}]]}}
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
