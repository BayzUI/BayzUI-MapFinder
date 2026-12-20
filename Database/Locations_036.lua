BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181541,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2760.58,-3688.31,274.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181542,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2764.29,-3698.09,274.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181543,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2772.08,-3692.15,274.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181544,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2774.96,-3701.13,274.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181545,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2772.29,-3711.44,274.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181546,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2761.82,-3711.92,274.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181547,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2754.19,-3718.12,274.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181548,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2765.76,-3718.73,274.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181549,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2776.16,-3721.79,274.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181550,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2765.33,-3728.61,274.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181551,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2774.99,-3731.79,274.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181552,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2784.17,-3724.73,274.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181560,kind="object",names={enUS="Flame of the Barrens"},flags=0,spawns={[[{1,-1041.07,-3434.1,70.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181561,kind="object",names={enUS="Flame of Ashenvale"},flags=0,spawns={[[{1,1919.91,-2037.51,103.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181562,kind="object",names={enUS="Flame of Stonetalon"},flags=0,spawns={[[{1,560.52,342.83,52.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181563,kind="object",names={enUS="Flame of Darkshore"},flags=0,spawns={[[{1,4373.8,222.26,51.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181564,kind="object",names={enUS="Flame of Silverpine"},flags=0,spawns={[[{0,-278.22,1171.19,63.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181565,kind="object",names={enUS="Flame of Westfall"},flags=0,spawns={[[{0,-11276.1,1826.11,38.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181566,kind="object",names={enUS="Flame of Hillsbrad"},flags=0,spawns={[[{0,-325.53,-674.73,54.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181567,kind="object",names={enUS="Flame of the Wetlands"},flags=0,spawns={[[{0,-2624.47,-2508.33,82.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181575,kind="object",names={enUS="Naxxramas Portal"},flags=0,spawns={[[{533,3465.18,-3940.4,308.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181576,kind="object",names={enUS="Naxxramas Portal"},flags=0,spawns={[[{533,3539.02,-2936.82,302.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181577,kind="object",names={enUS="Naxxramas Portal"},flags=0,spawns={[[{533,2909.0,-4025.02,273.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181578,kind="object",names={enUS="Naxxramas Portal"},flags=0,spawns={[[{533,2493.02,-2921.78,241.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181596,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6670.07,-2152.7,244.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181598,kind="object",names={enUS="Silithyst Geyser"},flags=0,spawns={[[{1,-6999.92,823.2,13.15},{1,-7851.41,1617.03,3.52},{1,-7849.86,1811.71,1.98},{1,-7478.8,1447.77,6.13},{1,-6477.6,1146.2,2.6},{1,-7757.84,1258.98,-2.27},{1,-7822.73,1879.87,5.45},{1,-7135.93,780.04,7.28},{1,-7836.4,1182.2,-1.61},{1,-6653.26,1280.47,4.89},{1,-7935.15,836.74,-1.24},{1,-6849.17,1282.89,-0.14},{1,-7323.53,473.76,9.39},{1,-7604.34,307.64,5.17},{1,-7421.76,426.21,0.29},{1,-7118.89,514.72,5.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181603,kind="object",names={enUS="Sillithus Flag Stand, Alliance"},flags=0,spawns={[[{1,-7142.01,1397.95,4.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181605,kind="object",names={enUS="Ribbon Pole"},flags=0,spawns={[[{1,3897.53,-5389.21,139.65},{0,-11280.7,-3047.9,-0.16},{1,1942.17,-2044.73,98.39},{1,-1032.65,-3426.6,72.53},{0,1650.0,228.96,62.59},{0,-11267.5,1817.16,39.17},{0,-7199.02,-1052.55,241.49},{0,1928.43,-4422.3,75.45},{1,8729.67,928.16,19.58},{1,-1034.63,314.93,134.59},{1,1970.86,-4272.42,31.57},{0,-8843.22,845.66,99.01},{0,-4703.92,-1237.25,501.66},{1,4367.74,217.93,52.58},{0,-2647.08,-2499.77,79.99},{0,107.73,-3972.54,137.13},{1,-7823.89,-2049.48,-272.87},{1,6483.43,-2476.31,569.4},{1,552.39,332.78,52.91},{1,-6391.83,-194.59,5.22},{0,-315.9,-663.3,54.22},{0,-263.59,1174.46,63.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181617,kind="object",names={enUS="Sillithus Flag Stand, Horde"},flags=0,spawns={[[{1,-7588.78,756.78,-16.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181618,kind="object",names={enUS="ToWoW - Flag Cap Counter, Alliance"},flags=0,spawns={[[{1,-7141.96,1397.97,4.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181619,kind="object",names={enUS="ToWoW - Flag Cap Counter, Horde"},flags=0,spawns={[[{1,-7588.6,756.81,-16.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181620,kind="object",names={enUS="Unopened Crate"},flags=0,spawns={[[{0,-351.38,-711.55,57.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181624,kind="object",names={enUS="Tarantula Cage"},flags=0,spawns={[[{0,-9983.32,-3665.64,20.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181625,kind="object",names={enUS="Jaguar - Crocolisk Cage"},flags=0,spawns={[[{0,-9968.59,-3723.42,21.83},{0,-9959.85,-3610.43,21.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181627,kind="object",names={enUS="Weapon Rack"},flags=0,spawns={[[{0,-6335.34,-3115.09,299.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181631,kind="object",names={enUS="Robotron Control Panel"},flags=0,spawns={[[{1,-4923.73,-1377.86,-52.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181633,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-7553.39,764.24,-18.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181634,kind="object",names={enUS="Brazier"},flags=0,spawns={[[{1,-7568.23,771.08,-18.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181635,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-7178.94,1384.41,2.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181636,kind="object",names={enUS="Altar of Naias"},flags=0,spawns={[[{0,-12130.5,958.99,4.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181639,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{1,2681.93,1487.06,233.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181643,kind="object",names={enUS="Featherbeard's Remains"},flags=0,spawns={[[{0,-369.67,-3005.33,111.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181645,kind="object",names={enUS="Gryphon Egg"},flags=0,spawns={[[{0,-398.89,-2957.72,94.68},{0,-399.68,-2958.68,94.38},{0,-400.91,-2957.13,94.3},{0,-401.47,-2890.84,86.47},{0,-403.66,-2888.74,84.94},{0,-411.62,-2919.19,80.41},{0,-438.9,-2793.9,81.92},{0,-458.23,-2872.08,97.05},{0,-459.64,-2875.02,97.05},{0,-460.19,-2875.95,97.05},{0,-389.21,-2954.05,82.35},{0,-386.47,-2799.88,78.61},{0,-365.56,-3002.2,109.88},{0,-364.4,-2829.43,77.08},{0,-359.92,-2987.33,105.7},{0,-340.9,-2952.54,80.02},{0,-335.85,-2750.58,84.28},{0,-330.47,-2789.95,82.6},{0,-330.31,-2802.43,82.11},{0,-322.86,-2933.1,79.13},{0,-320.54,-2961.81,81.16},{0,-307.9,-2819.48,86.92},{0,-294.95,-2861.15,78.79},{0,-279.65,-2895.99,85.23},{0,-278.41,-2889.81,84.97},{0,-257.61,-2810.08,115.94},{0,-248.56,-3100.29,126.73},{0,-229.46,-3109.93,127.05},{0,-228.69,-3109.74,127.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181649,kind="object",names={enUS="Featherbeard's Journal"},flags=0,spawns={[[{0,48.7,-2092.3,111.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181676,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2771.37,-3681.64,273.67},{533,2753.28,-3643.09,273.62},{533,2766.39,-3642.32,273.85},{533,2779.17,-3684.18,273.67},{533,2765.45,-3663.31,273.67},{533,2746.33,-3649.14,273.62},{533,2783.05,-3681.86,273.67},{533,2771.77,-3652.75,273.66},{533,2776.29,-3642.56,273.96},{533,2746.2,-3658.67,273.62},{533,2771.85,-3665.62,273.67},{533,2761.93,-3648.03,273.63},{533,2771.63,-3642.94,274.38},{533,2762.27,-3672.94,273.67},{533,2752.57,-3655.19,273.63},{533,2782.95,-3641.68,273.59},{533,2759.67,-3641.1,273.59},{533,2752.82,-3666.02,273.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181677,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2735.92,-3697.26,273.65},{533,2778.21,-3694.98,273.64},{533,2747.86,-3676.92,273.66},{533,2745.5,-3666.69,273.64},{533,2755.71,-3682.96,273.67},{533,2768.83,-3701.38,273.67},{533,2747.2,-3693.01,273.67},{533,2734.93,-3688.94,273.63},{533,2766.62,-3687.92,273.66},{533,2729.2,-3673.43,273.62},{533,2729.52,-3697.78,273.62},{533,2729.02,-3684.86,274.37},{533,2734.0,-3663.36,273.62},{533,2740.54,-3681.25,273.64},{533,2761.62,-3693.18,273.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181678,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2807.49,-3668.25,273.64},{533,2819.54,-3677.43,273.64},{533,2808.35,-3685.41,273.64},{533,2802.32,-3659.69,273.63},{533,2795.44,-3687.74,273.62},{533,2821.09,-3691.97,275.8},{533,2818.81,-3672.17,273.63},{533,2787.77,-3674.88,273.67},{533,2793.97,-3656.83,273.64},{533,2789.24,-3668.48,273.67},{533,2793.0,-3646.92,273.62},{533,2813.31,-3699.76,273.62},{533,2817.4,-3684.56,273.62},{533,2786.82,-3647.31,273.63},{533,2817.31,-3687.08,273.62},{533,2803.58,-3675.67,273.67},{533,2815.57,-3697.73,273.62},{533,2811.57,-3663.93,273.62},{533,2796.98,-3671.73,273.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181681,kind="object",names={enUS="Chalice of Elune"},flags=0,spawns={[[{1,2793.46,-2994.22,153.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181682,kind="object",names={enUS="Curing Shrine"},flags=0,spawns={[[{0,3167.72,-4355.91,138.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181686,kind="object",names={enUS="Lumber Pile"},flags=0,spawns={[[{1,2326.93,-3442.23,99.26},{1,2359.19,-3086.81,124.37},{1,2445.14,-3138.4,125.83},{1,2668.58,-3358.48,120.03},{1,2404.46,-3229.97,113.41},{1,2343.2,-3172.04,118.34},{1,2542.95,-3374.97,102.28},{1,2458.62,-3452.61,95.38},{1,2417.05,-3491.19,92.24},{1,2463.75,-3423.16,100.56},{1,2560.24,-3307.61,125.4},{1,2471.21,-3183.81,119.55},{1,2389.21,-3411.21,110.44},{1,2402.91,-3127.16,125.25},{1,2333.19,-3307.22,103.89},{1,2325.87,-3311.5,103.27},{1,2177.59,-3381.64,94.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181687,kind="object",names={enUS="Lumber Pile"},flags=0,spawns={[[{1,2274.8,-3464.14,104.98},{1,2257.98,-3412.15,100.14},{1,2287.93,-3245.51,108.55},{1,2460.66,-3147.01,124.21},{1,2484.91,-3316.05,115.08},{1,2316.64,-3215.0,111.82},{1,2554.45,-3392.81,103.47},{1,2464.93,-3500.12,92.56},{1,2475.78,-3479.79,92.55},{1,2411.95,-3495.13,92.48},{1,2514.54,-3298.02,120.08},{1,2511.9,-3168.57,130.36},{1,2357.74,-3438.98,110.42},{1,2494.26,-3364.92,110.41},{1,2221.07,-3321.84,97.62},{1,2235.63,-3395.21,92.88},{1,2281.71,-3395.36,100.59},{1,2646.53,-3271.61,140.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181695,kind="object",names={enUS="Plague Fissure"},flags=0,spawns={[[{533,2749.96,-3724.48,273.62},{533,2745.57,-3720.84,273.65},{533,2771.05,-3717.31,273.67},{533,2757.5,-3708.95,273.67},{533,2752.93,-3699.58,273.67},{533,2766.44,-3708.41,273.67},{533,2760.5,-3732.28,273.63},{533,2791.41,-3726.31,273.62},{533,2787.4,-3731.16,273.62},{533,2779.75,-3728.21,273.64},{533,2771.59,-3736.93,273.62},{533,2745.73,-3711.43,273.62},{533,2759.15,-3718.01,273.67},{533,2759.64,-3724.62,273.66},{533,2771.05,-3727.31,273.67},{533,2737.57,-3710.51,273.62},{533,2781.85,-3735.08,273.62},{533,2731.62,-3706.18,273.62},{533,2755.07,-3728.92,273.63},{533,2781.35,-3720.31,273.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181825,kind="object",names={enUS="Concealed Control Panel"},flags=0,spawns={[[{1,-4514.99,-848.97,-41.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181899,kind="object",names={enUS="Doodad_BattlefieldBanner_State_Base_Plaguelands01"},flags=0,spawns={[[{0,3181.08,-4379.36,174.12},{0,3181.08,-4379.36,174.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181916,kind="object",names={enUS="Tainted Wood"},flags=0,spawns={[[{1,2740.74,-2986.94,140.79},{1,2766.35,-2984.25,146.83},{1,2710.46,-3007.98,141.22},{1,2764.24,-2914.53,146.79},{1,2784.98,-2960.43,147.21},{1,2768.88,-2943.1,143.5},{1,2772.44,-3023.73,154.81},{1,2790.69,-3030.88,158.21},{1,2687.78,-2975.13,141.78},{1,2699.01,-2958.23,140.52},{1,2757.15,-2921.62,145.55},{1,2711.03,-2927.82,140.28},{1,2822.18,-2994.07,158.01},{1,2814.72,-2963.26,155.93},{1,2825.96,-3011.43,159.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181955,kind="object",names={enUS="Curing Shrine"},flags=0,spawns={[[{0,3167.5,-4356.24,138.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181963,kind="object",names={enUS="Charred Bone Fragment"},flags=0,spawns={[[{0,-11182.6,-1958.32,55.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182059,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,3247.73,-4534.92,107.58},{0,3222.39,-4567.55,109.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182063,kind="object",names={enUS="Basin of Holy Water"},flags=0,spawns={[[{0,1796.55,-5422.54,83.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182075,kind="object",names={enUS="ElvenWoodenTable"},flags=0,spawns={[[{0,3235.73,-4263.08,98.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182076,kind="object",names={enUS="Elf Crate"},flags=0,spawns={[[{0,3230.51,-4261.45,98.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182077,kind="object",names={enUS="Night Elf Stool"},flags=0,spawns={[[{0,3228.59,-4256.07,97.96},{0,3234.45,-4264.41,98.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182078,kind="object",names={enUS="Nightelf Glowing Bowl"},flags=0,spawns={[[{0,3228.7,-4252.13,97.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182079,kind="object",names={enUS="Nightelf Stone Rune"},flags=0,spawns={[[{0,3238.49,-4259.48,98.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182080,kind="object",names={enUS="Nightelf Stone Rune"},flags=0,spawns={[[{0,3229.37,-4248.63,97.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182081,kind="object",names={enUS="Nightelf Stone Rune"},flags=0,spawns={[[{0,3225.94,-4249.87,97.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182096,kind="object",names={enUS="Doodad_BattlefieldBanner_State_Base_Plaguelands02"},flags=0,spawns={[[{0,1860.85,-3731.23,196.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182097,kind="object",names={enUS="Doodad_BattlefieldBanner_State_Base_Plaguelands03"},flags=0,spawns={[[{0,2574.51,-4794.89,144.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182098,kind="object",names={enUS="Doodad_BattlefieldBanner_State_Base_Plaguelands04"},flags=0,spawns={[[{0,2962.71,-3042.31,154.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182106,kind="object",names={enUS="Tower Banner"},flags=0,spawns={[[{0,2539.61,-4801.55,115.77},{0,2569.6,-4772.93,115.4},{0,3148.17,-4365.51,145.03},{0,3188.76,-4358.5,144.56},{0,1838.42,-3703.56,167.71},{0,1877.6,-3716.76,167.19},{0,2992.63,-3022.95,125.59},{0,2975.5,-3060.36,125.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182483,kind="object",names={enUS="Uther Shrine Lightbeam"},flags=0,spawns={[[{0,968.68,-1826.15,77.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=183356,kind="object",names={enUS="Theatric Lightning"},flags=0,spawns={[[{1,3512.29,-6618.08,0.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184006,kind="object",names={enUS="Temporal Prison"},flags=0,spawns={[[{1,-8600.29,-4190.28,-207.98},{1,-8600.3,-4190.27,-202.5},{1,-8369.65,-4253.11,-203.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184164,kind="object",names={enUS="Karazhan Gatehouse Portcullis"},flags=0,spawns={[[{0,-11111.1,-2004.48,49.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184530,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-8492.07,-4155.35,-205.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184531,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-8495.34,-4154.96,-204.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184532,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-8503.1,-4169.81,-204.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184616,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-158.69,-864.0,56.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184617,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-160.12,-866.33,56.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184618,kind="object",names={enUS="Cooking Fire"},flags=0,spawns={[[{0,-13.63,-949.08,56.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=185321,kind="object",names={enUS="Meeting Stone"},flags=0,spawns={[[{1,-4753.15,-3652.78,46.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=185433,kind="object",names={enUS="Meeting Stone"},flags=0,spawns={[[{0,-11888.1,-873.1,35.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=185493,kind="object",names={enUS="Moonglade Fountain"},flags=0,spawns={[[{1,7457.92,-3122.74,437.77},{1,7459.25,-3121.18,437.64},{1,7460.14,-3124.89,437.76},{1,7461.55,-3123.44,437.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=185498,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,962.5,-1429.08,64.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=185580,kind="object",names={enUS="Moonstone Altar"},flags=0,spawns={[[{1,3725.26,-3994.24,94.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186218,kind="object",names={enUS="Moon Well"},flags=0,spawns={[[{1,-8236.72,-4312.28,-202.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186233,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4578.58,-3158.45,34.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186243,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-3018.73,-4345.71,7.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186264,kind="object",names={enUS="Missing: Kyle"},flags=0,spawns={[[{1,-2096.65,-429.23,-5.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186283,kind="object",names={enUS="Shipwreck Debris"},flags=0,spawns={[[{1,-3022.92,-4480.41,-18.75},{1,-2503.76,-4335.51,-10.13},{1,-2563.15,-4305.0,-18.76},{1,-2738.74,-4420.66,-11.18},{1,-2705.81,-4468.4,-9.34},{1,-2738.53,-4376.88,-20.04},{1,-2761.82,-4496.42,-21.12},{1,-2597.8,-4356.95,-15.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186322,kind="object",names={enUS="Hyal Family Monument"},flags=0,spawns={[[{1,-3532.04,-4317.98,6.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186330,kind="object",names={enUS="Stonemaul Banner"},flags=0,spawns={[[{1,-4464.58,-2975.96,30.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186420,kind="object",names={enUS="Syndicate Documents"},flags=0,spawns={[[{0,-33.49,-558.88,152.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186426,kind="object",names={enUS="Wanted Poster"},flags=0,spawns={[[{1,-4592.87,-3166.94,34.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186451,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,7511.87,-1528.24,156.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186465,kind="object",names={enUS="Lighthouse Beam"},flags=0,spawns={[[{1,-3663.72,-4751.45,0.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186469,kind="object",names={enUS="Alcaz Rune Circle"},flags=0,spawns={[[{1,-2806.1,-4951.42,68.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186630,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,-3150.39,-2857.27,34.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186631,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,-3148.2,-2855.86,34.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186896,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8030.42,-5210.64,1.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186897,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8016.52,-5205.16,2.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186898,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8022.96,-5207.63,2.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186899,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8017.87,-5196.56,4.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186900,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8022.25,-5198.28,4.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186901,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8026.69,-5200.05,4.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186902,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8019.38,-5192.82,4.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186903,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8023.76,-5194.54,4.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186904,kind="object",names={enUS="Bench"},flags=0,spawns={[[{1,-8028.2,-5196.31,4.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187252,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-2787.12,-3954.07,35.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187254,kind="object",names={enUS="Rolled Scroll"},flags=0,spawns={[[{0,-32.65,-559.0,152.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187260,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{1,5103.54,-360.52,357.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187273,kind="object",names={enUS="Suspicious Hoofprint"},flags=0,spawns={[[{1,-3700.58,-2534.09,68.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187576,kind="object",names={enUS="Hanging, Square, Small - MFF"},flags=0,spawns={[[{1,-1042.19,-3671.98,25.16},{1,-6111.11,-1150.63,-186.8},{1,-6111.11,-1150.63,-186.8},{1,6436.52,528.04,12.48},{1,6429.35,505.7,12.76},{1,2774.42,-412.95,114.75},{1,2746.52,-410.95,114.57},{1,2763.33,-443.49,114.8},{0,2308.39,-5340.95,93.12},{0,2038.43,155.88,36.02},{0,-6642.27,-2175.37,245.93},{0,-9499.94,66.94,57.2},{0,-7477.69,-2192.74,168.94},{0,-7479.02,-2191.29,168.97},{0,-1221.52,-2542.8,25.8},{0,-1216.53,-2521.38,24.69},{1,-890.42,-3771.18,12.85},{1,-953.44,-3760.35,6.54},{0,-10523.1,-1175.39,31.03},{0,-5593.13,-489.44,398.36},{0,-5357.04,-528.77,392.57},{0,-5608.48,-521.51,401.21},{0,-10523.1,-1175.39,31.03},{0,-9497.0,-1188.62,50.72},{0,-6599.94,-1036.08,252.42},{0,-9536.68,-1208.95,49.4},{0,522.93,1658.99,112.47},{0,-14460.8,484.58,16.15},{1,-452.3,-2662.49,95.58},{1,-6114.17,-1156.72,-187.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187653,kind="object",names={enUS="Standing, Post - MFF"},flags=0,spawns={[[{1,-959.7,-3739.06,5.66},{1,-974.59,-3647.97,17.5},{1,-6141.71,-1125.0,-211.05},{1,-6218.41,-1121.9,-224.41},{1,-6142.6,-1109.23,-208.51},{1,-6218.41,-1121.9,-224.41},{1,-6297.5,-1159.24,-259.62},{1,-2342.56,-1953.9,95.8},{1,-5414.06,-2451.41,88.74},{0,2251.88,-5356.36,86.85},{0,2312.06,-5308.85,82.0},{0,-7495.18,-2186.27,167.18},{1,-959.7,-3739.06,5.66},{1,-955.36,-3602.35,22.27},{0,-5441.49,-464.61,397.61},{0,-9547.07,-1245.07,44.23},{0,-6541.2,-1109.72,309.81},{0,-6509.77,-1147.0,307.98},{0,-6486.31,-1132.05,307.12},{1,-6179.71,-1108.33,-214.9},{0,-11308.9,-197.34,75.46},{1,-6253.03,-1134.19,-238.03},{1,-6275.61,-1149.73,-249.29},{1,-6121.04,-1160.71,-187.93},{1,-6275.61,-1149.73,-249.29},{1,-6179.71,-1108.33,-214.9},{1,-6126.01,-1152.72,-190.44},{0,-15.4,-947.08,56.37},{0,-44.54,-864.4,56.18},{0,6.73,-848.1,59.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187667,kind="object",names={enUS="Hanging, Tall/Thin, Small - MFF"},flags=0,spawns={[[{0,-9228.71,-2144.67,65.57},{1,6681.54,-4656.6,723.67},{1,-2367.68,-1972.13,99.66},{1,5103.54,-359.07,360.62},{1,5112.39,-350.24,358.79},{1,-5484.04,-2459.64,93.58},{1,-5481.5,-2465.37,93.73},{1,-3149.6,-2921.31,38.21},{1,-3093.08,-2850.68,38.21},{1,-3147.39,-2924.04,38.22},{0,-5375.3,-2974.96,326.06},{0,-11304.8,-190.67,77.75},{0,-11294.6,-206.13,77.44},{0,390.25,-2088.93,132.21},{0,407.76,-2127.53,127.74},{0,-16.68,-930.98,58.58},{1,6678.0,-4683.67,723.7},{0,-812.73,-553.7,17.34},{1,-3128.59,-2829.04,38.98},{1,-3092.74,-2857.66,38.31},{1,-3134.31,-2832.46,38.55},{1,-3162.55,-2912.96,39.13},{0,-9235.18,-2148.32,66.45},{1,6692.63,-4656.67,723.7},{0,-11295.3,-209.85,77.53},{0,-11308.0,-188.82,77.82},{0,402.98,-2106.39,122.48},{0,-10652.3,1161.82,35.68},{0,-10637.5,1193.37,35.62},{0,-866.21,-562.6,13.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187918,kind="object",names={enUS="Twilight Bonfire"},flags=0,spawns={[[{1,4196.36,1167.5,6.97},{1,4136.66,1124.69,2.53},{1,4179.25,1111.98,29.72},{1,4161.91,1137.89,7.36},{1,4111.82,1150.44,1.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187988,kind="object",names={enUS="Twilight Torch"},flags=0,spawns={[[{1,4172.34,1165.87,5.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187989,kind="object",names={enUS="Twilight Torch"},flags=0,spawns={[[{1,4136.73,1076.6,2.72},{1,4172.75,1166.26,5.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=188123,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{1,10122.1,2227.4,1328.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=188174,kind="object",names={enUS="Midsummer Music Doodad"},flags=0,spawns={[[{1,8703.02,947.47,13.45},{1,-1036.25,297.62,135.54},{1,1952.99,-4271.15,30.58},{0,-4695.86,-1218.79,501.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=300016,kind="object",names={enUS="TEMP Witherbark Village"},flags=0,spawns={[[{0,-21.77,-2802.7,121.85},{0,450.2,-3341.62,119.65},{0,100.38,-4382.3,121.6},{0,-24.03,-2472.91,122.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=300065,kind="object",names={enUS="TEMP Blackrock Depths Arena"},flags=0,spawns={[[{230,596.82,-188.77,-54.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=300142,kind="object",names={enUS="TEMP Shrine of Remulos"},flags=0,spawns={[[{1,7853.95,-2212.3,472.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2,kind="quest",names={enUS="Sharptalon's Claw"},flags=1,spawns={[[{1,2310.52,-2554.7,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5,kind="quest",names={enUS="Jitters' Growling Gut"},flags=0,spawns={[[{0,-10731.3,337.1,38.52},{0,-10499.3,-1157.98,28.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=6,kind="quest",names={enUS="Bounty on Garrick Padfoot"},flags=0,spawns={[[{0,-8933.54,-136.52,83.45},{0,-8933.54,-136.52,83.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7,kind="quest",names={enUS="Kobold Camp Cleanup"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8902.59,-162.61,82.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8,kind="quest",names={enUS="A Rogue's Deal"},flags=0,spawns={[[{0,2126.65,1305.98,53.99},{0,2269.51,244.94,34.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=9,kind="quest",names={enUS="The Killing Fields"},flags=0,spawns={[[{0,-10128.7,1055.21,36.43},{0,-10128.7,1055.21,36.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=10,kind="quest",names={enUS="The Scrimshank Redemption"},flags=0,spawns={[[{1,-7139.19,-3683.27,21.03},{1,-7139.19,-3683.27,21.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=11,kind="quest",names={enUS="Riverpaw Gnoll Bounty"},flags=0,spawns={[[{0,-9662.75,694.32,36.94},{0,-9662.75,694.32,36.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=12,kind="quest",names={enUS="The People's Militia"},flags=0,spawns={[[{0,-10508.8,1045.23,60.7},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=13,kind="quest",names={enUS="The People's Militia"},flags=0,spawns={[[{0,-10508.8,1045.23,60.7},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=14,kind="quest",names={enUS="The People's Militia"},flags=0,spawns={[[{0,-10508.8,1045.23,60.7},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=15,kind="quest",names={enUS="Investigate Echo Ridge"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8902.59,-162.61,82.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=16,kind="quest",names={enUS="Give Gerard a Drink"},flags=0,spawns={[[{0,-9918.6,39.36,32.69},{0,-9918.6,39.36,32.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=17,kind="quest",names={enUS="Uldaman Reagent Run"},flags=0,spawns={[[{0,-5395.86,-3016.18,327.66},{0,-5395.86,-3016.18,327.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=18,kind="quest",names={enUS="Brotherhood of Thieves"},flags=0,spawns={[[{0,-8933.54,-136.52,83.45},{0,-8933.54,-136.52,83.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=19,kind="quest",names={enUS="Tharil'zun"},flags=0,spawns={[[{0,-9284.03,-2298.16,67.58},{0,-9284.03,-2298.16,67.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=20,kind="quest",names={enUS="Blackrock Menace"},flags=0,spawns={[[{0,-9284.03,-2298.16,67.58},{0,-9284.03,-2298.16,67.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=21,kind="quest",names={enUS="Skirmish at Echo Ridge"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8902.59,-162.61,82.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22,kind="quest",names={enUS="Goretusk Liver Pie"},flags=0,spawns={[[{0,-10112.1,1042.1,37.55},{0,-10112.1,1042.1,37.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23,kind="quest",names={enUS="Ursangous's Paw"},flags=1,spawns={[[{1,2310.52,-2554.7,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24,kind="quest",names={enUS="Shadumbra's Head"},flags=1,spawns={[[{1,2310.52,-2554.7,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25,kind="quest",names={enUS="Stonetalon Standstill"},flags=0,spawns={[[{1,2366.48,-2548.22,103.27},{1,2366.48,-2548.22,103.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=26,kind="quest",names={enUS="A Lesson to Learn"},flags=0,spawns={[[{1,10179.0,2563.98,1340.13},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=27,kind="quest",names={enUS="A Lesson to Learn"},flags=0,spawns={[[{1,-1039.41,-281.56,159.11},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28,kind="quest",names={enUS="Trial of the Lake"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,7874.23,-2224.18,469.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29,kind="quest",names={enUS="Trial of the Lake"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,7874.23,-2224.18,469.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=30,kind="quest",names={enUS="Trial of the Sea Lion"},flags=0,spawns={[[{1,7874.23,-2224.18,469.16},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31,kind="quest",names={enUS="Aquatic Form"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,-1039.41,-281.56,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32,kind="quest",names={enUS="Rise of the Silithid"},flags=0,spawns={[[{1,-7139.19,-3683.27,21.03},{1,1837.27,-4469.65,47.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=33,kind="quest",names={enUS="Wolves Across the Border"},flags=0,spawns={[[{0,-8869.22,-163.24,80.97},{0,-8869.22,-163.24,80.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34,kind="quest",names={enUS="An Unwelcome Guest"},flags=0,spawns={[[{0,-9245.81,-2045.33,77.19},{0,-9245.81,-2045.33,77.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35,kind="quest",names={enUS="Further Concerns"},flags=0,spawns={[[{0,-9465.52,74.01,56.78},{0,-9610.23,-1032.05,41.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36,kind="quest",names={enUS="Westfall Stew"},flags=0,spawns={[[{0,-9853.05,919.54,30.46},{0,-10112.1,1042.1,37.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37,kind="quest",names={enUS="Find the Lost Guards"},flags=0,spawns={[[{0,-9610.23,-1032.05,41.31},{0,-9336.17,-986.38,67.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38,kind="quest",names={enUS="Westfall Stew"},flags=0,spawns={[[{0,-10112.1,1042.1,37.55},{0,-10112.1,1042.1,37.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=39,kind="quest",names={enUS="Deliver Thomas' Report"},flags=0,spawns={[[{0,-9610.23,-1032.05,41.31},{0,-9465.52,74.01,56.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40,kind="quest",names={enUS="A Fishy Peril"},flags=0,spawns={[[{0,-9496.32,72.83,56.6},{0,-9465.52,74.01,56.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=45,kind="quest",names={enUS="Discover Rolf's Fate"},flags=0,spawns={[[{0,-9336.17,-986.38,67.19},{0,-9224.19,-1234.33,73.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=46,kind="quest",names={enUS="Bounty on Murlocs"},flags=0,spawns={[[{0,-9610.23,-1032.05,41.31},{0,-9610.23,-1032.05,41.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=47,kind="quest",names={enUS="Gold Dust Exchange"},flags=0,spawns={[[{0,-9496.32,72.83,56.6},{0,-9496.32,72.83,56.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48,kind="quest",names={enUS="Sweet Amber"},flags=0,spawns={[[{0,-11272.6,1455.03,89.63},{0,-11272.6,1455.03,89.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=49,kind="quest",names={enUS="Sweet Amber"},flags=0,spawns={[[{0,-11272.6,1455.03,89.63},{0,-11272.6,1455.03,89.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50,kind="quest",names={enUS="Sweet Amber"},flags=0,spawns={[[{0,-11272.6,1455.03,89.63},{0,-11272.6,1455.03,89.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51,kind="quest",names={enUS="Sweet Amber"},flags=0,spawns={[[{0,-11272.6,1455.03,89.63},{0,-11272.6,1455.03,89.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=52,kind="quest",names={enUS="Protect the Frontier"},flags=0,spawns={[[{0,-9610.23,-1032.05,41.31},{0,-9610.23,-1032.05,41.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=53,kind="quest",names={enUS="Sweet Amber"},flags=0,spawns={[[{0,-11272.6,1455.03,89.63},{0,-11272.6,1455.03,89.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=54,kind="quest",names={enUS="Report to Goldshire"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-9465.52,74.01,56.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=55,kind="quest",names={enUS="Morbent Fel"},flags=0,spawns={[[{0,-10329.9,623.24,26.87},{0,-10329.9,623.24,26.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56,kind="quest",names={enUS="The Night Watch"},flags=0,spawns={[[{0,-10559.5,-1152.25,28.08},{0,-10559.5,-1152.25,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=57,kind="quest",names={enUS="The Night Watch"},flags=0,spawns={[[{0,-10559.5,-1152.25,28.08},{0,-10559.5,-1152.25,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58,kind="quest",names={enUS="The Night Watch"},flags=0,spawns={[[{0,-10559.5,-1152.25,28.08},{0,-10559.5,-1152.25,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59,kind="quest",names={enUS="Cloth and Leather Armor"},flags=0,spawns={[[{0,-9465.52,74.01,56.78},{0,-9531.76,-1222.42,47.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=60,kind="quest",names={enUS="Kobold Candles"},flags=0,spawns={[[{0,-9460.3,31.94,57.05},{0,-9460.3,31.94,57.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61,kind="quest",names={enUS="Shipment to Stormwind"},flags=0,spawns={[[{0,-9460.3,31.94,57.05},{0,-8857.69,625.5,96.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=62,kind="quest",names={enUS="The Fargodeep Mine"},flags=0,spawns={[[{0,-9465.52,74.01,56.78},{0,-9465.52,74.01,56.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=63,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-1345.12,-4047.61,5.88},{0,419.04,1843.15,11.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64,kind="quest",names={enUS="The Forgotten Heirloom"},flags=0,spawns={[[{0,-9851.68,918.3,30.51},{0,-9851.68,918.3,30.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=65,kind="quest",names={enUS="The Defias Brotherhood"},flags=0,spawns={[[{0,-10508.8,1045.23,60.7},{0,-9231.59,-2145.62,71.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=66,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-10532.4,-1213.12,28.12},{0,-10560.3,-1125.19,30.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=67,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-10560.3,-1125.19,30.07},{0,-10957.0,1563.67,45.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=68,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-10560.3,-1125.19,30.07},{0,-10957.0,1563.67,45.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=69,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-10560.3,-1125.19,30.07},{0,-9462.66,16.19,57.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=70,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-9462.66,16.19,57.05},{0,-8833.99,984.07,98.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=71,kind="quest",names={enUS="Report to Thomas"},flags=0,spawns={[[{0,-9610.23,-1032.05,41.31},{0,-9224.19,-1234.33,73.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=72,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-8833.99,984.07,98.55},{0,-8830.35,985.12,98.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=74,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-9545.33,-1401.1,54.15},{0,-8830.35,985.12,98.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=75,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-9545.33,-1401.1,54.15},{0,-9545.33,-1401.1,54.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=76,kind="quest",names={enUS="The Jasperlode Mine"},flags=0,spawns={[[{0,-9465.52,74.01,56.78},{0,-9465.52,74.01,56.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=77,kind="quest",names={enUS="A Sticky Situation"},flags=0,spawns={[[{0,219.42,-2603.37,160.36},{0,219.42,-2603.37,160.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=78,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-9545.33,-1401.1,54.15},{0,-10517.4,-1158.66,28.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=79,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-10517.4,-1158.66,28.1},{0,-10559.5,-1152.25,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=80,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-10559.5,-1152.25,28.08},{0,-10560.3,-1125.19,30.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=81,kind="quest",names={enUS="Ripple Delivery"},flags=0,spawns={[[{0,219.42,-2603.37,160.36},{1,1932.33,-4516.34,29.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=82,kind="quest",names={enUS="Noxious Lair Investigation"},flags=0,spawns={[[{1,-7139.19,-3683.27,21.03},{1,-7115.3,-3729.93,8.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=83,kind="quest",names={enUS="Red Linen Goods"},flags=0,spawns={[[{0,-9531.76,-1222.42,47.84},{0,-9531.76,-1222.42,47.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=84,kind="quest",names={enUS="Back to Billy"},flags=0,spawns={[[{0,-9889.68,338.47,36.65},{0,-9923.68,38.39,32.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=85,kind="quest",names={enUS="Lost Necklace"},flags=0,spawns={[[{0,-9889.68,338.47,36.65},{0,-9923.68,38.39,32.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=86,kind="quest",names={enUS="Pie for Billy"},flags=0,spawns={[[{0,-9923.68,38.39,32.6},{0,-9889.68,338.47,36.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=87,kind="quest",names={enUS="Goldtooth"},flags=0,spawns={[[{0,-9923.68,38.39,32.6},{0,-9889.68,338.47,36.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=88,kind="quest",names={enUS="Princess Must Die!"},flags=0,spawns={[[{0,-9895.0,332.42,36.55},{0,-9895.0,332.42,36.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=89,kind="quest",names={enUS="The Everstill Bridge"},flags=0,spawns={[[{0,-9279.22,-2268.53,67.63},{0,-9279.22,-2268.53,67.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=90,kind="quest",names={enUS="Seasoned Wolf Kabobs"},flags=0,spawns={[[{0,-10499.3,-1157.98,28.09},{0,-10499.3,-1157.98,28.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=91,kind="quest",names={enUS="Solomon's Law"},flags=0,spawns={[[{0,-9215.92,-2215.91,66.52},{0,-9215.92,-2215.91,66.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=92,kind="quest",names={enUS="Redridge Goulash"},flags=0,spawns={[[{0,-9209.71,-2063.14,78.28},{0,-9209.71,-2063.14,78.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=93,kind="quest",names={enUS="Dusky Crab Cakes"},flags=0,spawns={[[{0,-10499.3,-1157.98,28.09},{0,-10499.3,-1157.98,28.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=94,kind="quest",names={enUS="A Watchful Eye"},flags=0,spawns={[[{0,-9553.08,-728.15,99.25},{0,-9253.08,-3404.9,104.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=95,kind="quest",names={enUS="Sven's Revenge"},flags=0,spawns={[[{0,-10329.9,623.24,26.87},{0,-11115.5,-512.67,32.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=96,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-1345.12,-4047.61,5.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=97,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-10560.3,-1125.19,30.07},{0,-10559.5,-1152.25,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=98,kind="quest",names={enUS="The Legend of Stalvan"},flags=0,spawns={[[{0,-10559.5,-1152.25,28.08},{0,-10532.4,-1213.12,28.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=99,kind="quest",names={enUS="Arugal's Folly"},flags=0,spawns={[[{0,552.07,1593.59,130.11},{0,552.07,1593.59,130.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=100,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{0,419.04,1843.15,11.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=101,kind="quest",names={enUS="The Totem of Infliction"},flags=0,spawns={[[{0,-10532.4,-1213.12,28.12},{0,-10532.4,-1213.12,28.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=102,kind="quest",names={enUS="Patrolling Westfall"},flags=0,spawns={[[{0,-10511.2,1041.84,60.7},{0,-10511.2,1041.84,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=103,kind="quest",names={enUS="Keeper of the Flame"},flags=0,spawns={[[{0,-11407.1,1966.15,10.51},{0,-11407.1,1966.15,10.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=104,kind="quest",names={enUS="The Coastal Menace"},flags=0,spawns={[[{0,-11407.1,1966.15,10.51},{0,-11407.1,1966.15,10.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=105,kind="quest",names={enUS="Alas, Andorhal"},flags=0,spawns={[[{0,1760.79,-723.18,59.98},{0,1760.79,-723.18,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=106,kind="quest",names={enUS="Young Lovers"},flags=0,spawns={[[{0,-10014.0,37.6,35.25},{0,-9930.05,499.73,32.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=107,kind="quest",names={enUS="Note to William"},flags=0,spawns={[[{0,-9880.63,322.62,37.82},{0,-9460.3,31.94,57.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=109,kind="quest",names={enUS="Report to Gryan Stoutmantle"},flags=0,spawns={[[{0,-10128.7,1055.21,36.43},{0,-9851.68,918.3,30.51},{0,-9465.52,74.01,56.78},{0,-9610.23,-1032.05,41.31},{0,-9545.33,-1401.1,54.15},{0,-9662.75,694.32,36.94},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=110,kind="quest",names={enUS="Insect Part Analysis"},flags=0,spawns={[[{1,-7139.19,-3683.27,21.03},{1,-7115.3,-3729.93,8.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=111,kind="quest",names={enUS="Speak with Gramma"},flags=0,spawns={[[{0,-9930.05,499.73,32.52},{0,-9880.63,322.62,37.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=112,kind="quest",names={enUS="Collecting Kelp"},flags=0,spawns={[[{0,-9460.3,31.94,57.05},{0,-9460.3,31.94,57.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=113,kind="quest",names={enUS="Insect Part Analysis"},flags=0,spawns={[[{1,-7115.3,-3729.93,8.86},{1,-7139.19,-3683.27,21.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=114,kind="quest",names={enUS="The Escape"},flags=0,spawns={[[{0,-9460.3,31.94,57.05},{0,-10014.0,37.6,35.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=115,kind="quest",names={enUS="Shadow Magic"},flags=0,spawns={[[{0,-9284.03,-2298.16,67.58},{0,-9284.03,-2298.16,67.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=116,kind="quest",names={enUS="Dry Times"},flags=0,spawns={[[{0,-9211.5,-2145.7,64.44},{0,-9211.5,-2145.7,64.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=117,kind="quest",names={enUS="Thunderbrew Lager"},flags=0,spawns={[[{0,-11272.6,1455.03,89.63},{0,-11272.6,1455.03,89.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=118,kind="quest",names={enUS="The Price of Shoes"},flags=0,spawns={[[{0,-9259.44,-2243.22,64.06},{0,-9456.65,87.86,58.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=119,kind="quest",names={enUS="Return to Verner"},flags=0,spawns={[[{0,-9456.65,87.86,58.43},{0,-9259.44,-2243.22,64.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=120,kind="quest",names={enUS="Messenger to Stormwind"},flags=0,spawns={[[{0,-9218.61,-2221.8,67.62},{0,-8953.95,521.02,96.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=121,kind="quest",names={enUS="Messenger to Stormwind"},flags=0,spawns={[[{0,-8953.95,521.02,96.54},{0,-9218.61,-2221.8,67.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=122,kind="quest",names={enUS="Underbelly Scales"},flags=0,spawns={[[{0,-9259.44,-2243.22,64.06},{0,-9259.44,-2243.22,64.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=123,kind="quest",names={enUS="The Collector"},flags=1,spawns={[[{0,-9465.52,74.01,56.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=124,kind="quest",names={enUS="A Baying of Gnolls"},flags=0,spawns={[[{0,-9259.44,-2243.22,64.06},{0,-9259.44,-2243.22,64.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=125,kind="quest",names={enUS="The Lost Tools"},flags=0,spawns={[[{0,-9279.22,-2268.53,67.63},{0,-9279.22,-2268.53,67.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=126,kind="quest",names={enUS="Howling in the Hills"},flags=0,spawns={[[{0,-9259.44,-2243.22,64.06},{0,-9259.44,-2243.22,64.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=127,kind="quest",names={enUS="Selling Fish"},flags=0,spawns={[[{0,-9261.03,-2172.66,64.2},{0,-9261.03,-2172.66,64.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=128,kind="quest",names={enUS="Blackrock Bounty"},flags=0,spawns={[[{0,-9412.65,-2255.45,67.6},{0,-9412.65,-2255.45,67.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=129,kind="quest",names={enUS="A Free Lunch"},flags=0,spawns={[[{0,-9216.47,-2148.66,64.35},{0,-9609.64,-1902.4,59.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=130,kind="quest",names={enUS="Visit the Herbalist"},flags=0,spawns={[[{0,-9609.64,-1902.4,59.82},{0,-9245.81,-2045.33,77.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=131,kind="quest",names={enUS="Delivering Daffodils"},flags=0,spawns={[[{0,-9245.81,-2045.33,77.19},{0,-9216.47,-2148.66,64.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=132,kind="quest",names={enUS="The Defias Brotherhood"},flags=0,spawns={[[{0,-9231.59,-2145.62,71.4},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=133,kind="quest",names={enUS="Ghoulish Effigy"},flags=0,spawns={[[{0,-10283.0,74.4,38.93},{0,-10283.0,74.4,38.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=134,kind="quest",names={enUS="Ogre Thieves"},flags=0,spawns={[[{0,-10283.0,74.4,38.93},{0,-10283.0,74.4,38.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=135,kind="quest",names={enUS="The Defias Brotherhood"},flags=0,spawns={[[{0,-10508.8,1045.23,60.7},{0,-8815.27,362.3,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=136,kind="quest",names={enUS="Captain Sander's Hidden Treasure"},flags=1,spawns={[[{0,-10514.2,2109.99,2.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=138,kind="quest",names={enUS="Captain Sander's Hidden Treasure"},flags=0,spawns={[[{0,-10514.2,2109.99,2.69},{0,-10515.2,1598.61,44.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=139,kind="quest",names={enUS="Captain Sander's Hidden Treasure"},flags=0,spawns={[[{0,-10515.2,1598.61,44.03},{0,-9797.29,1594.66,39.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=140,kind="quest",names={enUS="Captain Sander's Hidden Treasure"},flags=0,spawns={[[{0,-9797.29,1594.66,39.7},{0,-9794.49,2107.64,12.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=141,kind="quest",names={enUS="The Defias Brotherhood"},flags=0,spawns={[[{0,-8815.27,362.3,109.6},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=142,kind="quest",names={enUS="The Defias Brotherhood"},flags=0,spawns={[[{0,-10508.8,1045.23,60.7},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=143,kind="quest",names={enUS="Messenger to Westfall"},flags=0,spawns={[[{0,-9218.61,-2221.8,67.62},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=144,kind="quest",names={enUS="Messenger to Westfall"},flags=0,spawns={[[{0,-10508.8,1045.23,60.7},{0,-9218.61,-2221.8,67.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=145,kind="quest",names={enUS="Messenger to Darkshire"},flags=0,spawns={[[{0,-9218.61,-2221.8,67.62},{0,-10552.2,-1108.79,31.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=146,kind="quest",names={enUS="Messenger to Darkshire"},flags=0,spawns={[[{0,-10552.2,-1108.79,31.51},{0,-9218.61,-2221.8,67.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=147,kind="quest",names={enUS="Manhunt"},flags=0,spawns={[[{0,-9465.52,74.01,56.78},{0,-9465.52,74.01,56.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=148,kind="quest",names={enUS="Supplies from Darkshire"},flags=0,spawns={[[{0,-10283.0,74.4,38.93},{0,-10532.4,-1213.12,28.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149,kind="quest",names={enUS="Ghost Hair Thread"},flags=0,spawns={[[{0,-10532.4,-1213.12,28.12},{0,-10780.2,-1380.28,39.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150,kind="quest",names={enUS="Murloc Poachers"},flags=0,spawns={[[{0,-9261.03,-2172.66,64.2},{0,-9261.03,-2172.66,64.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151,kind="quest",names={enUS="Poor Old Blanchy"},flags=0,spawns={[[{0,-9853.05,919.54,30.46},{0,-9853.05,919.54,30.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152,kind="quest",names={enUS="The Coast Isn't Clear"},flags=0,spawns={[[{0,-11407.1,1966.15,10.51},{0,-11407.1,1966.15,10.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153,kind="quest",names={enUS="Red Leather Bandanas"},flags=0,spawns={[[{0,-10636.3,1127.26,33.88},{0,-10636.3,1127.26,33.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=154,kind="quest",names={enUS="Return the Comb"},flags=0,spawns={[[{0,-10780.2,-1380.28,39.72},{0,-10532.4,-1213.12,28.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=155,kind="quest",names={enUS="The Defias Brotherhood"},flags=0,spawns={[[{0,-10508.4,1068.0,55.21},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=156,kind="quest",names={enUS="Gather Rot Blossoms"},flags=0,spawns={[[{0,-10517.4,-1158.66,28.1},{0,-10517.4,-1158.66,28.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157,kind="quest",names={enUS="Deliver the Thread"},flags=0,spawns={[[{0,-10532.4,-1213.12,28.12},{0,-10283.0,74.4,38.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158,kind="quest",names={enUS="Zombie Juice"},flags=0,spawns={[[{0,-10283.0,74.4,38.93},{0,-10517.4,-1158.66,28.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=159,kind="quest",names={enUS="Juice Delivery"},flags=0,spawns={[[{0,-10517.4,-1158.66,28.1},{0,-10283.0,74.4,38.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160,kind="quest",names={enUS="Note to the Mayor"},flags=0,spawns={[[{0,-10283.0,74.4,38.93},{0,-10552.2,-1108.79,31.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161,kind="quest",names={enUS="A Dark Threat Looms"},flags=0,spawns={[[{0,-4737.9,-3263.86,310.34},{0,-2648.59,-2459.22,80.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=162,kind="quest",names={enUS="Rise of the Silithid"},flags=0,spawns={[[{1,-7139.19,-3683.27,21.03},{1,9634.06,2495.63,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=163,kind="quest",names={enUS="Raven Hill"},flags=0,spawns={[[{0,-10594.1,-1200.87,28.5},{0,-10731.3,337.1,38.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164,kind="quest",names={enUS="Deliveries to Sven"},flags=0,spawns={[[{0,-10594.1,-1200.87,28.5},{0,-10329.9,623.24,26.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165,kind="quest",names={enUS="The Hermit"},flags=0,spawns={[[{0,-10594.1,-1200.87,28.5},{0,-10283.0,74.4,38.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=166,kind="quest",names={enUS="The Defias Brotherhood"},flags=0,spawns={[[{0,-10508.8,1045.23,60.7},{0,-10508.8,1045.23,60.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167,kind="quest",names={enUS="Oh Brother. . ."},flags=0,spawns={[[{0,-8468.64,501.28,99.91},{0,-8468.64,501.28,99.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=168,kind="quest",names={enUS="Collecting Memories"},flags=0,spawns={[[{0,-8468.64,501.28,99.91},{0,-8468.64,501.28,99.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169,kind="quest",names={enUS="Wanted: Gath'Ilzogg"},flags=0,spawns={[[{0,-9218.61,-2221.8,67.62},{0,-9243.42,-2213.92,67.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170,kind="quest",names={enUS="A New Threat"},flags=0,spawns={[[{0,-6216.53,339.0,383.45},{0,-6216.53,339.0,383.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171,kind="quest",names={enUS="A Warden of the Alliance"},flags=0,spawns={[[{0,-8621.17,744.42,96.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172,kind="quest",names={enUS="Children's Week"},flags=0,spawns={[[{1,2038.21,-4672.55,25.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173,kind="quest",names={enUS="Worgen in the Woods"},flags=0,spawns={[[{0,-10572.9,-1211.98,26.22},{0,-10572.9,-1211.98,26.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174,kind="quest",names={enUS="Look To The Stars"},flags=0,spawns={[[{0,-10581.1,-1321.31,50.39},{0,-10581.1,-1321.31,50.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=175,kind="quest",names={enUS="Look To The Stars"},flags=0,spawns={[[{0,-10581.1,-1321.31,50.39},{0,-10780.2,-1380.28,39.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=176,kind="quest",names={enUS="Wanted:  \"Hogger\""},flags=0,spawns={[[{0,-9465.52,74.01,56.78},{0,-9668.23,683.39,36.33},{0,-9750.33,682.77,27.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=177,kind="quest",names={enUS="Look To The Stars"},flags=0,spawns={[[{0,-10780.2,-1380.28,39.72},{0,-10581.1,-1321.31,50.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=178,kind="quest",names={enUS="Theocritus' Retrieval"},flags=1,spawns={[[{0,-9553.08,-728.15,99.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=179,kind="quest",names={enUS="Dwarven Outfitters"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6214.85,328.18,383.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=180,kind="quest",names={enUS="Wanted: Lieutenant Fangore"},flags=0,spawns={[[{0,-9218.61,-2221.8,67.62},{0,-9247.36,-2151.6,63.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=181,kind="quest",names={enUS="Look To The Stars"},flags=0,spawns={[[{0,-10581.1,-1321.31,50.39},{0,-10581.1,-1321.31,50.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=182,kind="quest",names={enUS="The Troll Cave"},flags=0,spawns={[[{0,-6363.0,567.09,385.85},{0,-6363.0,567.09,385.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=183,kind="quest",names={enUS="The Boar Hunter"},flags=0,spawns={[[{0,-6222.47,688.97,385.0},{0,-6222.47,688.97,385.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=184,kind="quest",names={enUS="Furlbrow's Deed"},flags=1,spawns={[[{0,-9851.68,918.3,30.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=185,kind="quest",names={enUS="Tiger Mastery"},flags=0,spawns={[[{0,-11620.5,-51.9,11.23},{0,-11620.5,-51.9,11.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=186,kind="quest",names={enUS="Tiger Mastery"},flags=0,spawns={[[{0,-11620.5,-51.9,11.23},{0,-11620.5,-51.9,11.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=187,kind="quest",names={enUS="Tiger Mastery"},flags=0,spawns={[[{0,-11620.5,-51.9,11.23},{0,-11620.5,-51.9,11.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=188,kind="quest",names={enUS="Tiger Mastery"},flags=0,spawns={[[{0,-11620.5,-51.9,11.23},{0,-11620.5,-51.9,11.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=189,kind="quest",names={enUS="Bloodscalp Ears"},flags=0,spawns={[[{0,-14449.8,497.93,26.37},{0,-14449.8,497.93,26.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=190,kind="quest",names={enUS="Panther Mastery"},flags=0,spawns={[[{0,-11617.4,-48.01,11.06},{0,-11617.4,-48.01,11.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=191,kind="quest",names={enUS="Panther Mastery"},flags=0,spawns={[[{0,-11617.4,-48.01,11.06},{0,-11617.4,-48.01,11.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=192,kind="quest",names={enUS="Panther Mastery"},flags=0,spawns={[[{0,-11617.4,-48.01,11.06},{0,-11617.4,-48.01,11.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=193,kind="quest",names={enUS="Panther Mastery"},flags=0,spawns={[[{0,-11617.4,-48.01,11.06},{0,-11617.4,-48.01,11.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=194,kind="quest",names={enUS="Raptor Mastery"},flags=0,spawns={[[{0,-11628.6,-54.56,11.02},{0,-11628.6,-54.56,11.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=195,kind="quest",names={enUS="Raptor Mastery"},flags=0,spawns={[[{0,-11628.6,-54.56,11.02},{0,-11628.6,-54.56,11.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=196,kind="quest",names={enUS="Raptor Mastery"},flags=0,spawns={[[{0,-11628.6,-54.56,11.02},{0,-11628.6,-54.56,11.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=197,kind="quest",names={enUS="Raptor Mastery"},flags=0,spawns={[[{0,-11628.6,-54.56,11.02},{0,-11628.6,-54.56,11.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=198,kind="quest",names={enUS="Supplies to Private Thorsen"},flags=0,spawns={[[{0,-14453.3,501.46,26.36},{0,-11313.9,-202.77,75.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=199,kind="quest",names={enUS="A Dark Threat Looms"},flags=0,spawns={[[{0,-4737.9,-3263.86,310.34},{0,-4730.98,-3539.81,302.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=200,kind="quest",names={enUS="Bookie Herod"},flags=0,spawns={[[{0,-11296.9,-206.69,75.88},{0,-11567.5,-565.94,33.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=201,kind="quest",names={enUS="Investigate the Camp"},flags=0,spawns={[[{0,-14453.3,501.46,26.36},{0,-14453.3,501.46,26.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=202,kind="quest",names={enUS="Colonel Kurzen"},flags=0,spawns={[[{0,-11296.9,-206.69,75.88},{0,-11296.9,-206.69,75.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=203,kind="quest",names={enUS="The Second Rebellion"},flags=0,spawns={[[{0,-11310.4,-205.12,75.36},{0,-11310.4,-205.12,75.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=204,kind="quest",names={enUS="Bad Medicine"},flags=0,spawns={[[{0,-11310.4,-205.12,75.36},{0,-11310.4,-205.12,75.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=205,kind="quest",names={enUS="Troll Witchery"},flags=0,spawns={[[{0,-11320.2,-193.34,76.23},{0,-11320.2,-193.34,76.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=206,kind="quest",names={enUS="Mai'Zoth"},flags=0,spawns={[[{0,-11320.2,-193.34,76.23},{0,-11320.2,-193.34,76.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=207,kind="quest",names={enUS="Kurzen's Mystery"},flags=2,spawns={[[{0,-11320.2,-193.34,76.23},{0,-11320.2,-193.34,76.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=208,kind="quest",names={enUS="Big Game Hunter"},flags=0,spawns={[[{0,-11628.6,-54.56,11.02},{0,-11628.6,-54.56,11.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=209,kind="quest",names={enUS="Skullsplitter Tusks"},flags=0,spawns={[[{0,-14449.8,497.93,26.37},{0,-14449.8,497.93,26.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=210,kind="quest",names={enUS="Krazek's Cookery"},flags=0,spawns={[[{0,-11309.1,-187.43,75.65},{0,-14453.3,501.46,26.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=211,kind="quest",names={enUS="Alas, Andorhal"},flags=0,spawns={[[{0,957.71,-1419.47,66.35},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=212,kind="quest",names={enUS="A Meal Served Cold"},flags=0,spawns={[[{0,-9080.48,823.15,108.42},{0,-9080.48,823.15,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=213,kind="quest",names={enUS="Hostile Takeover"},flags=0,spawns={[[{0,-14449.8,497.93,26.37},{0,-14449.8,497.93,26.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=214,kind="quest",names={enUS="Red Silk Bandanas"},flags=0,spawns={[[{0,-10504.8,1033.25,95.8},{0,-10504.8,1033.25,95.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=215,kind="quest",names={enUS="Jungle Secrets"},flags=2,spawns={[[{0,-11313.9,-202.77,75.58},{0,-11296.9,-206.69,75.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=216,kind="quest",names={enUS="Between a Rock and a Thistlefur"},flags=0,spawns={[[{1,3345.46,1013.93,3.4},{1,3345.46,1013.93,3.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=217,kind="quest",names={enUS="In Defense of the King's Lands"},flags=0,spawns={[[{0,-5842.82,-2634.58,323.05},{0,-5842.82,-2634.58,323.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=218,kind="quest",names={enUS="The Stolen Journal"},flags=0,spawns={[[{0,-6363.0,567.09,385.85},{0,-6363.0,567.09,385.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=219,kind="quest",names={enUS="Missing In Action"},flags=0,spawns={[[{0,-8756.77,-2187.12,139.97},{0,-9284.03,-2298.16,67.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=220,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-3617.51,-1776.77,135.66},{1,-1345.12,-4047.61,5.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=221,kind="quest",names={enUS="Worgen in the Woods"},flags=0,spawns={[[{0,-10572.9,-1211.98,26.22},{0,-10572.9,-1211.98,26.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=222,kind="quest",names={enUS="Worgen in the Woods"},flags=0,spawns={[[{0,-10572.9,-1211.98,26.22},{0,-10572.9,-1211.98,26.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=223,kind="quest",names={enUS="Worgen in the Woods"},flags=0,spawns={[[{0,-10572.9,-1211.98,26.22},{0,-10599.1,-1200.37,28.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=224,kind="quest",names={enUS="In Defense of the King's Lands"},flags=0,spawns={[[{0,-5832.74,-2602.53,314.07},{0,-5832.74,-2602.53,314.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=225,kind="quest",names={enUS="The Weathered Grave"},flags=0,spawns={[[{0,-10573.9,-1127.32,29.17},{0,-10240.1,354.66,50.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=226,kind="quest",names={enUS="Wolves at Our Heels"},flags=0,spawns={[[{0,-10314.2,625.04,26.62},{0,-10314.2,625.04,26.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=227,kind="quest",names={enUS="Morgan Ladimore"},flags=0,spawns={[[{0,-10573.9,-1127.32,29.17},{0,-10559.5,-1152.25,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=228,kind="quest",names={enUS="Mor'Ladim"},flags=0,spawns={[[{0,-10559.5,-1152.25,28.08},{0,-10559.5,-1152.25,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=229,kind="quest",names={enUS="The Daughter Who Lived"},flags=0,spawns={[[{0,-10559.5,-1152.25,28.08},{0,-10577.5,-1165.16,28.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=230,kind="quest",names={enUS="Sven's Camp"},flags=0,spawns={[[{0,-10329.9,623.24,26.87},{0,-11115.5,-512.67,32.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=231,kind="quest",names={enUS="A Daughter's Love"},flags=0,spawns={[[{0,-10577.5,-1165.16,28.15},{0,-10240.1,354.66,50.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=232,kind="quest",names={enUS="Errand for Apothecary Zinge"},flags=0,spawns={[[{0,1442.86,392.13,-84.9},{0,1527.93,310.86,-62.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=233,kind="quest",names={enUS="Coldridge Valley Mail Delivery"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6222.47,688.97,385.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=234,kind="quest",names={enUS="Coldridge Valley Mail Delivery"},flags=0,spawns={[[{0,-6222.47,688.97,385.0},{0,-6363.0,567.09,385.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=235,kind="quest",names={enUS="The Ashenvale Hunt"},flags=0,spawns={[[{1,1655.49,-4356.39,25.52},{1,2310.52,-2554.7,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=237,kind="quest",names={enUS="In Defense of the King's Lands"},flags=0,spawns={[[{0,-5893.03,-2642.99,311.01},{0,-5893.03,-2642.99,311.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=238,kind="quest",names={enUS="Errand for Apothecary Zinge"},flags=0,spawns={[[{0,1527.93,310.86,-62.06},{0,1442.86,392.13,-84.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=239,kind="quest",names={enUS="Westbrook Garrison Needs Help!"},flags=0,spawns={[[{0,-9465.52,74.01,56.78},{0,-9662.75,694.32,36.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=240,kind="quest",names={enUS="Return to Jitters"},flags=0,spawns={[[{0,-10499.3,-1157.98,28.09},{0,-10731.3,337.1,38.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=243,kind="quest",names={enUS="Into the Field"},flags=0,spawns={[[{0,1442.86,392.13,-84.9},{1,-7186.64,-3838.6,8.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=244,kind="quest",names={enUS="Encroaching Gnolls"},flags=0,spawns={[[{0,-9609.64,-1902.4,59.82},{0,-9443.69,-2238.0,70.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=245,kind="quest",names={enUS="Eight-Legged Menaces"},flags=0,spawns={[[{0,-10923.2,-384.93,39.43},{0,-10923.2,-384.93,39.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=246,kind="quest",names={enUS="Assessing the Threat"},flags=0,spawns={[[{0,-9443.69,-2238.0,70.69},{0,-9443.69,-2238.0,70.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=247,kind="quest",names={enUS="The Hunt Completed"},flags=0,spawns={[[{1,2310.52,-2554.7,101.95},{1,2310.52,-2554.7,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=248,kind="quest",names={enUS="Looking Further"},flags=0,spawns={[[{0,-9253.08,-3404.9,104.35},{0,-9296.65,-2943.81,164.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=249,kind="quest",names={enUS="Morganth"},flags=0,spawns={[[{0,-9553.08,-728.15,99.25},{0,-9553.08,-728.15,99.25},{0,-9253.08,-3404.9,104.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=250,kind="quest",names={enUS="A Dark Threat Looms"},flags=0,spawns={[[{0,-4737.9,-3263.86,310.34},{0,-4730.98,-3539.81,302.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=251,kind="quest",names={enUS="Translate Abercrombie's Note"},flags=0,spawns={[[{0,-10552.2,-1108.79,31.51},{0,-10573.9,-1127.32,29.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=252,kind="quest",names={enUS="Translation to Ello"},flags=0,spawns={[[{0,-10573.9,-1127.32,29.17},{0,-10552.2,-1108.79,31.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=253,kind="quest",names={enUS="Bride of the Embalmer"},flags=0,spawns={[[{0,-10552.2,-1108.79,31.51},{0,-10552.2,-1108.79,31.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=254,kind="quest",names={enUS="Digging Through the Dirt"},flags=0,spawns={[[{0,-10270.2,53.87,41.84},{0,-10270.2,53.87,41.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=255,kind="quest",names={enUS="Mercenaries"},flags=0,spawns={[[{0,-5305.5,-2948.04,334.18},{0,-5305.5,-2948.04,334.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=256,kind="quest",names={enUS="WANTED: Chok'sul"},flags=0,spawns={[[{0,-5305.5,-2948.04,334.18},{0,-5343.25,-3022.68,324.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=257,kind="quest",names={enUS="A Hunter's Boast"},flags=0,spawns={[[{0,-5691.63,-4296.11,407.83},{0,-5691.63,-4296.11,407.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=258,kind="quest",names={enUS="A Hunter's Challenge"},flags=0,spawns={[[{0,-5691.63,-4296.11,407.83},{0,-5691.63,-4296.11,407.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=261,kind="quest",names={enUS="Down the Scarlet Path"},flags=0,spawns={[[{1,215.07,1242.78,197.28},{1,215.07,1242.78,197.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=262,kind="quest",names={enUS="The Shadowy Figure"},flags=0,spawns={[[{0,-10329.9,623.24,26.87},{0,-10532.4,-1213.12,28.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=263,kind="quest",names={enUS="In Defense of the King's Lands"},flags=0,spawns={[[{0,-5858.19,-2641.15,309.16},{0,-5858.19,-2641.15,309.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=264,kind="quest",names={enUS="Until Death Do Us Part"},flags=0,spawns={[[{1,-1033.71,215.33,110.77},{0,471.82,1594.13,126.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=265,kind="quest",names={enUS="The Shadowy Search Continues"},flags=0,spawns={[[{0,-10532.4,-1213.12,28.12},{0,-10560.3,-1125.19,30.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=266,kind="quest",names={enUS="Inquire at the Inn"},flags=0,spawns={[[{0,-10560.3,-1125.19,30.07},{0,-10517.4,-1158.66,28.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=267,kind="quest",names={enUS="The Trogg Threat"},flags=0,spawns={[[{0,-5842.82,-2634.58,323.05},{0,-5842.82,-2634.58,323.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=268,kind="quest",names={enUS="Return to Sven"},flags=0,spawns={[[{0,-10731.3,337.1,38.52},{0,-10329.9,623.24,26.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=269,kind="quest",names={enUS="Seeking Wisdom"},flags=0,spawns={[[{0,-10329.9,623.24,26.87},{0,-8528.55,855.31,106.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=270,kind="quest",names={enUS="The Doomed Fleet"},flags=0,spawns={[[{0,-8528.55,855.31,106.7},{0,-3818.05,-827.3,9.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=271,kind="quest",names={enUS="Vyrin's Revenge"},flags=0,spawns={[[{0,-5667.48,-4248.17,407.19},{0,-5691.63,-4296.11,407.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=272,kind="quest",names={enUS="Trial of the Sea Lion"},flags=0,spawns={[[{1,7874.23,-2224.18,469.16},{1,8020.0,-2678.74,524.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=273,kind="quest",names={enUS="Resupplying the Excavation"},flags=0,spawns={[[{0,-5359.14,-3020.87,319.56},{0,-5762.77,-3433.36,305.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=274,kind="quest",names={enUS="A Dark Threat Looms"},flags=0,spawns={[[{0,-2648.59,-2459.22,80.48},{0,-4737.9,-3263.86,310.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=275,kind="quest",names={enUS="Blisters on The Land"},flags=0,spawns={[[{0,-3261.47,-2720.74,9.54},{0,-3261.47,-2720.74,9.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=276,kind="quest",names={enUS="Tramping Paws"},flags=0,spawns={[[{0,-3261.47,-2720.74,9.54},{0,-3261.47,-2720.74,9.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=277,kind="quest",names={enUS="Fire Taboo"},flags=0,spawns={[[{0,-3261.47,-2720.74,9.54},{0,-3261.47,-2720.74,9.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=278,kind="quest",names={enUS="A Dark Threat Looms"},flags=0,spawns={[[{0,-4737.9,-3263.86,310.34},{0,-4737.9,-3263.86,310.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=279,kind="quest",names={enUS="Claws from the Deep"},flags=0,spawns={[[{0,-3762.36,-733.71,8.05},{0,-3762.36,-733.71,8.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=280,kind="quest",names={enUS="A Dark Threat Looms"},flags=0,spawns={[[{0,-4737.9,-3263.86,310.34},{0,-4750.57,-3389.01,284.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=281,kind="quest",names={enUS="Reclaiming Goods"},flags=0,spawns={[[{0,-3762.36,-733.71,8.05},{0,-3288.32,-948.69,8.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=282,kind="quest",names={enUS="Senir's Observations"},flags=0,spawns={[[{0,-6363.0,567.09,385.85},{0,-6235.87,152.99,428.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=283,kind="quest",names={enUS="A Dark Threat Looms"},flags=0,spawns={[[{0,-4737.9,-3263.86,310.34},{0,-4750.57,-3389.01,284.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=284,kind="quest",names={enUS="The Search Continues"},flags=0,spawns={[[{0,-3288.32,-948.69,8.94},{0,-3201.4,-952.17,8.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=285,kind="quest",names={enUS="Search More Hovels"},flags=0,spawns={[[{0,-3201.4,-952.17,8.45},{0,-3107.43,-966.18,7.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=286,kind="quest",names={enUS="Return the Statuette"},flags=0,spawns={[[{0,-3762.36,-733.71,8.05},{0,-3107.43,-966.18,7.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=287,kind="quest",names={enUS="Frostmane Hold"},flags=0,spawns={[[{0,-5644.37,-499.16,396.75},{0,-5644.37,-499.16,396.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=288,kind="quest",names={enUS="The Third Fleet"},flags=0,spawns={[[{0,-3791.88,-840.34,9.97},{0,-3791.88,-840.34,9.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=289,kind="quest",names={enUS="The Cursed Crew"},flags=0,spawns={[[{0,-3791.88,-840.34,9.97},{0,-3791.88,-840.34,9.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=290,kind="quest",names={enUS="Lifting the Curse"},flags=0,spawns={[[{0,-3791.88,-840.34,9.97},{0,-2810.56,-984.15,-13.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=291,kind="quest",names={enUS="The Reports"},flags=0,spawns={[[{0,-5644.37,-499.16,396.75},{0,-4872.56,-1026.28,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=292,kind="quest",names={enUS="The Eye of Paleth"},flags=0,spawns={[[{0,-3818.05,-827.3,9.68},{0,-2810.56,-984.15,-13.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=293,kind="quest",names={enUS="Cleansing the Eye"},flags=0,spawns={[[{0,-3818.05,-827.3,9.68},{0,-8522.61,848.78,106.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=294,kind="quest",names={enUS="Ormer's Revenge"},flags=0,spawns={[[{0,-3550.55,-1968.44,114.89},{0,-3550.55,-1968.44,114.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=295,kind="quest",names={enUS="Ormer's Revenge"},flags=0,spawns={[[{0,-3550.55,-1968.44,114.89},{0,-3550.55,-1968.44,114.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=296,kind="quest",names={enUS="Ormer's Revenge"},flags=0,spawns={[[{0,-3550.55,-1968.44,114.89},{0,-3550.55,-1968.44,114.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=297,kind="quest",names={enUS="Gathering Idols"},flags=0,spawns={[[{0,-5713.75,-3783.78,323.02},{0,-5713.75,-3783.78,323.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=298,kind="quest",names={enUS="Excavation Progress Report"},flags=0,spawns={[[{0,-5694.65,-3812.45,321.7},{0,-5359.14,-3020.87,319.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=299,kind="quest",names={enUS="Uncovering the Past"},flags=0,spawns={[[{0,-3591.81,-1994.5,116.97},{0,-3591.81,-1994.5,116.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=301,kind="quest",names={enUS="Report to Ironforge"},flags=0,spawns={[[{0,-5359.14,-3020.87,319.56},{0,-4631.19,-1303.73,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=302,kind="quest",names={enUS="Powder to Ironband"},flags=0,spawns={[[{0,-4631.19,-1303.73,503.46},{0,-5359.14,-3020.87,319.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=303,kind="quest",names={enUS="The Dark Iron War"},flags=0,spawns={[[{0,-2650.41,-2443.47,80.16},{0,-2650.41,-2443.47,80.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=304,kind="quest",names={enUS="A Grim Task"},flags=0,spawns={[[{0,-2651.19,-2449.16,80.12},{0,-2651.19,-2449.16,80.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=305,kind="quest",names={enUS="In Search of The Excavation Team"},flags=0,spawns={[[{0,-3585.97,-865.16,12.93},{0,-3590.51,-1998.6,117.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=306,kind="quest",names={enUS="In Search of The Excavation Team"},flags=0,spawns={[[{0,-3590.51,-1998.6,117.02},{0,-3585.97,-865.16,12.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=307,kind="quest",names={enUS="Filthy Paws"},flags=0,spawns={[[{0,-4825.92,-2676.82,341.21},{0,-4825.92,-2676.82,341.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=308,kind="quest",names={enUS="Distracting Jarven"},flags=2,spawns={[[{0,-5605.96,-544.45,392.43},{0,-5605.96,-544.45,392.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=309,kind="quest",names={enUS="Protecting the Shipment"},flags=0,spawns={[[{0,-5764.81,-3433.93,305.89},{0,-5694.65,-3812.45,321.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=310,kind="quest",names={enUS="Bitter Rivals"},flags=0,spawns={[[{0,-5372.03,315.43,394.44},{0,-5607.24,-547.93,392.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=311,kind="quest",names={enUS="Return to Marleth"},flags=0,spawns={[[{0,-5372.03,315.43,394.44},{0,-5607.24,-547.93,392.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=312,kind="quest",names={enUS="Tundra MacGrann's Stolen Stash"},flags=0,spawns={[[{0,-5573.01,99.33,483.91},{0,-5573.01,99.33,483.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=313,kind="quest",names={enUS="The Grizzled Den"},flags=0,spawns={[[{0,-5473.19,-641.8,393.3},{0,-5473.19,-641.8,393.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=314,kind="quest",names={enUS="Protecting the Herd"},flags=0,spawns={[[{0,-5513.78,-1304.71,404.61},{0,-5513.78,-1304.71,404.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=315,kind="quest",names={enUS="The Perfect Stout"},flags=0,spawns={[[{0,-5378.4,315.29,394.29},{0,-5378.4,315.29,394.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=317,kind="quest",names={enUS="Stocking Jetsteam"},flags=0,spawns={[[{0,-5466.53,-632.14,393.94},{0,-5466.53,-632.14,393.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=318,kind="quest",names={enUS="Evershine"},flags=0,spawns={[[{0,-5466.53,-632.14,393.94},{0,-5378.4,315.29,394.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=319,kind="quest",names={enUS="A Favor for Evershine"},flags=0,spawns={[[{0,-5378.4,315.29,394.29},{0,-5378.4,315.29,394.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=320,kind="quest",names={enUS="Return to Bellowfiz"},flags=0,spawns={[[{0,-5378.4,315.29,394.29},{0,-5466.53,-632.14,393.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=321,kind="quest",names={enUS="Lightforge Iron"},flags=0,spawns={[[{0,-3818.05,-827.3,9.68},{0,-3917.21,-890.29,0.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=322,kind="quest",names={enUS="Blessed Arm"},flags=0,spawns={[[{0,-3818.05,-827.3,9.68},{0,-8387.14,685.2,95.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=323,kind="quest",names={enUS="Proving Your Worth"},flags=0,spawns={[[{0,-10329.9,623.24,26.87},{0,-10329.9,623.24,26.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=324,kind="quest",names={enUS="The Lost Ingots"},flags=0,spawns={[[{0,-3818.05,-827.3,9.68},{0,-3917.21,-890.29,0.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=325,kind="quest",names={enUS="Armed and Ready"},flags=0,spawns={[[{0,-8387.14,685.2,95.36},{0,-10329.9,623.24,26.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=328,kind="quest",names={enUS="The Hidden Key"},flags=0,spawns={[[{0,-11567.5,-565.94,33.78},{0,-11490.5,-945.31,29.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=329,kind="quest",names={enUS="The Spy Revealed!"},flags=0,spawns={[[{0,-11296.9,-206.69,75.88},{0,-11490.5,-945.31,29.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=330,kind="quest",names={enUS="Patrol Schedules"},flags=0,spawns={[[{0,-11296.9,-206.69,75.88},{0,-11313.0,-182.6,75.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=331,kind="quest",names={enUS="Report to Doren"},flags=0,spawns={[[{0,-11313.0,-182.6,75.31},{0,-11296.9,-206.69,75.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=332,kind="quest",names={enUS="Wine Shop Advert"},flags=0,spawns={[[{0,-8848.26,614.98,95.27},{0,-8884.88,675.55,100.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=333,kind="quest",names={enUS="Harlan Needs a Resupply"},flags=0,spawns={[[{0,-8782.9,640.19,97.41},{0,-8777.6,713.5,99.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=334,kind="quest",names={enUS="Package for Thurman"},flags=0,spawns={[[{0,-8777.6,713.5,99.62},{0,-8961.84,809.21,109.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=335,kind="quest",names={enUS="A Noble Brew"},flags=0,spawns={[[{0,-8984.0,1025.49,101.59},{0,-8984.0,1025.49,101.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=336,kind="quest",names={enUS="A Noble Brew"},flags=0,spawns={[[{0,-8984.0,1025.49,101.59},{0,-8562.78,369.69,108.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=337,kind="quest",names={enUS="An Old History Book"},flags=1,spawns={[[{0,-8345.72,383.77,122.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=338,kind="quest",names={enUS="The Green Hills of Stranglethorn"},flags=0,spawns={[[{0,-11616.7,-54.83,11.14},{0,-11616.7,-54.83,11.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=339,kind="quest",names={enUS="Chapter I"},flags=0,spawns={[[{0,-11616.7,-54.83,11.14},{0,-11616.7,-54.83,11.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=340,kind="quest",names={enUS="Chapter II"},flags=0,spawns={[[{0,-11616.7,-54.83,11.14},{0,-11616.7,-54.83,11.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=341,kind="quest",names={enUS="Chapter III"},flags=0,spawns={[[{0,-11616.7,-54.83,11.14},{0,-11616.7,-54.83,11.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=342,kind="quest",names={enUS="Chapter IV"},flags=0,spawns={[[{0,-11616.7,-54.83,11.14},{0,-11616.7,-54.83,11.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=343,kind="quest",names={enUS="Speaking of Fortitude"},flags=0,spawns={[[{0,-8623.24,766.65,97.4},{0,-8345.72,383.77,122.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=344,kind="quest",names={enUS="Brother Paxton"},flags=0,spawns={[[{0,-8345.72,383.77,122.36},{0,-8874.87,-186.33,82.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=345,kind="quest",names={enUS="Ink Supplies"},flags=0,spawns={[[{0,-8874.87,-186.33,82.12},{0,-9279.22,-2268.53,67.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=346,kind="quest",names={enUS="Return to Kristoff"},flags=0,spawns={[[{0,-8874.87,-186.33,82.12},{0,-8623.24,766.65,97.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=347,kind="quest",names={enUS="Rethban Ore"},flags=0,spawns={[[{0,-9279.22,-2268.53,67.63},{0,-8874.87,-186.33,82.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=348,kind="quest",names={enUS="Stranglethorn Fever"},flags=0,spawns={[[{0,-14433.2,458.99,15.53},{0,-14433.2,458.99,15.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=349,kind="quest",names={enUS="Stranglethorn Fever"},flags=0,spawns={[[{0,-13738.46,-29.74,44.64},{0,-13738.46,-29.74,44.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=350,kind="quest",names={enUS="Look to an Old Friend"},flags=0,spawns={[[{0,-8815.27,362.3,109.6},{0,-8854.12,575.65,101.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=351,kind="quest",names={enUS="Find OOX-17/TN!"},flags=1,spawns={[[{1,-8851.94,-4374.93,44.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=353,kind="quest",names={enUS="Stormpike's Delivery"},flags=0,spawns={[[{0,-8387.14,685.2,95.36},{0,-4825.92,-2676.82,341.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=354,kind="quest",names={enUS="Deaths in the Family"},flags=0,spawns={[[{0,2262.26,244.26,33.72},{0,2262.26,244.26,33.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=355,kind="quest",names={enUS="Speak with Sevren"},flags=0,spawns={[[{0,2262.26,244.26,33.72},{0,2305.91,265.16,38.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=356,kind="quest",names={enUS="Rear Guard Patrol"},flags=0,spawns={[[{0,2022.33,74.05,36.53},{0,2022.33,74.05,36.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=357,kind="quest",names={enUS="The Lich's Identity"},flags=0,spawns={[[{0,1766.27,66.63,-46.24},{0,1766.27,66.63,-46.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=358,kind="quest",names={enUS="Graverobbers"},flags=0,spawns={[[{0,2305.91,265.16,38.75},{0,2305.91,265.16,38.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=359,kind="quest",names={enUS="Forsaken Duties"},flags=0,spawns={[[{0,2305.91,265.16,38.75},{0,2022.33,74.05,36.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=360,kind="quest",names={enUS="Return to the Magistrate"},flags=0,spawns={[[{0,2022.33,74.05,36.53},{0,2305.91,265.16,38.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=361,kind="quest",names={enUS="A Letter Undelivered"},flags=1,spawns={[[{0,2252.83,250.67,34.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=362,kind="quest",names={enUS="The Haunted Mills"},flags=0,spawns={[[{0,2262.26,244.26,33.72},{0,2262.26,244.26,33.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=363,kind="quest",names={enUS="Rude Awakening"},flags=0,spawns={[[{0,1678.99,1667.86,135.85},{0,1843.32,1639.9,97.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=364,kind="quest",names={enUS="The Mindless Ones"},flags=0,spawns={[[{0,1843.32,1639.9,97.81},{0,1843.32,1639.9,97.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=365,kind="quest",names={enUS="Fields of Grief"},flags=0,spawns={[[{0,2205.75,1184.52,32.33},{0,2259.04,347.05,36.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=366,kind="quest",names={enUS="Return the Book"},flags=0,spawns={[[{0,1766.27,66.63,-46.24},{0,2574.63,-48.26,33.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=367,kind="quest",names={enUS="A New Plague"},flags=0,spawns={[[{0,2259.04,347.05,36.1},{0,2259.04,347.05,36.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=368,kind="quest",names={enUS="A New Plague"},flags=0,spawns={[[{0,2259.04,347.05,36.1},{0,2259.04,347.05,36.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=369,kind="quest",names={enUS="A New Plague"},flags=0,spawns={[[{0,2259.04,347.05,36.1},{0,2259.04,347.05,36.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=370,kind="quest",names={enUS="At War With The Scarlet Crusade"},flags=0,spawns={[[{0,2278.08,295.59,36.82},{0,2278.08,295.59,36.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=371,kind="quest",names={enUS="At War With The Scarlet Crusade"},flags=0,spawns={[[{0,2278.08,295.59,36.82},{0,2278.08,295.59,36.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=372,kind="quest",names={enUS="At War With The Scarlet Crusade"},flags=0,spawns={[[{0,2278.08,295.59,36.82},{0,2278.08,295.59,36.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=373,kind="quest",names={enUS="The Unsent Letter"},flags=1,spawns={[[{0,-8550.24,719.66,101.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=374,kind="quest",names={enUS="Proof of Demise"},flags=0,spawns={[[{0,2270.7,280.0,36.72},{0,2270.7,280.0,36.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=375,kind="quest",names={enUS="The Chill of Death"},flags=0,spawns={[[{0,2249.06,236.78,41.3},{0,2249.06,236.78,41.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=376,kind="quest",names={enUS="The Damned"},flags=0,spawns={[[{0,1847.73,1638.65,97.02},{0,1847.73,1638.65,97.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=377,kind="quest",names={enUS="Crime and Punishment"},flags=0,spawns={[[{0,-10576.9,-1108.48,30.07},{0,-10576.9,-1108.48,30.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=378,kind="quest",names={enUS="The Fury Runs Deep"},flags=0,spawns={[[{0,-2650.41,-2443.47,80.16},{0,-2650.41,-2443.47,80.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=379,kind="quest",names={enUS="Slake That Thirst"},flags=0,spawns={[[{1,-7186.64,-3838.6,8.75},{1,-7186.64,-3838.6,8.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=380,kind="quest",names={enUS="Night Web's Hollow"},flags=0,spawns={[[{0,1848.82,1580.47,94.75},{0,1848.82,1580.47,94.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=381,kind="quest",names={enUS="The Scarlet Crusade"},flags=0,spawns={[[{0,1848.82,1580.47,94.75},{0,1848.82,1580.47,94.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=382,kind="quest",names={enUS="The Red Messenger"},flags=0,spawns={[[{0,1848.82,1580.47,94.75},{0,1848.82,1580.47,94.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=383,kind="quest",names={enUS="Vital Intelligence"},flags=0,spawns={[[{0,1848.82,1580.47,94.75},{0,2278.08,295.59,36.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=384,kind="quest",names={enUS="Beer Basted Boar Ribs"},flags=0,spawns={[[{0,-5596.21,-504.13,400.71},{0,-5596.21,-504.13,400.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=385,kind="quest",names={enUS="Crocolisk Hunting"},flags=0,spawns={[[{0,-5621.8,-4248.88,408.01},{0,-5621.8,-4248.88,408.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=386,kind="quest",names={enUS="What Comes Around..."},flags=0,spawns={[[{0,-9249.39,-2140.79,64.23},{0,-9249.39,-2140.79,64.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=387,kind="quest",names={enUS="Quell The Uprising"},flags=0,spawns={[[{0,-8799.57,828.4,97.63},{0,-8799.57,828.4,97.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=388,kind="quest",names={enUS="The Color of Blood"},flags=0,spawns={[[{0,-8733.15,394.31,98.35},{0,-8733.15,394.31,98.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=389,kind="quest",names={enUS="Bazil Thredd"},flags=0,spawns={[[{0,-8550.24,719.66,101.8},{0,-8799.57,828.4,97.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=391,kind="quest",names={enUS="The Stockade Riots"},flags=0,spawns={[[{0,-8799.57,828.4,97.63},{0,-8799.57,828.4,97.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=392,kind="quest",names={enUS="The Curious Visitor"},flags=0,spawns={[[{0,-8799.57,828.4,97.63},{0,-8550.24,719.66,101.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=393,kind="quest",names={enUS="Shadow of the Past"},flags=0,spawns={[[{0,-8550.24,719.66,101.8},{0,-8815.27,362.3,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=394,kind="quest",names={enUS="The Head of the Beast"},flags=0,spawns={[[{0,-8854.12,575.65,101.15},{0,-8815.27,362.3,109.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=395,kind="quest",names={enUS="Brotherhood's End"},flags=0,spawns={[[{0,-8815.27,362.3,109.6},{0,-8550.24,719.66,101.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=396,kind="quest",names={enUS="An Audience with the King"},flags=0,spawns={[[{0,-8550.24,719.66,101.8},{0,-8437.96,331.03,122.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=397,kind="quest",names={enUS="You Have Served Us Well"},flags=0,spawns={[[{0,-8984.0,1025.49,101.59},{0,-8984.0,1024.26,101.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=398,kind="quest",names={enUS="Wanted: Maggot Eye"},flags=0,spawns={[[{0,2278.08,295.59,36.82},{0,2285.97,288.69,35.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=399,kind="quest",names={enUS="Humble Beginnings"},flags=0,spawns={[[{0,-8550.24,719.66,101.8},{0,-8550.24,719.66,101.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=400,kind="quest",names={enUS="Tools for Steelgrill"},flags=0,spawns={[[{0,-5573.78,-464.45,402.14},{0,-5488.99,-682.33,394.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=401,kind="quest",names={enUS="Wait for Sirra to Finish"},flags=2,spawns={[[{0,-10573.9,-1127.32,29.17},{0,-10573.9,-1127.32,29.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=403,kind="quest",names={enUS="Guarded Thunderbrew Barrel"},flags=2,spawns={[[{0,-5607.24,-547.93,392.99},{0,-5607.24,-547.93,392.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=404,kind="quest",names={enUS="A Putrid Task"},flags=0,spawns={[[{0,2287.66,403.37,34.0},{0,2287.66,403.37,34.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=405,kind="quest",names={enUS="The Prodigal Lich"},flags=0,spawns={[[{0,2305.91,265.16,38.75},{0,1766.27,66.63,-46.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=407,kind="quest",names={enUS="Fields of Grief"},flags=0,spawns={[[{0,2259.04,347.05,36.1},{0,2292.45,233.12,27.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=408,kind="quest",names={enUS="The Family Crypt"},flags=0,spawns={[[{0,2305.91,265.16,38.75},{0,2305.91,265.16,38.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=409,kind="quest",names={enUS="Proving Allegiance"},flags=0,spawns={[[{0,2574.63,-48.26,33.8},{0,2574.63,-48.26,33.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=410,kind="quest",names={enUS="The Dormant Shade"},flags=0,spawns={[[{0,2485.43,22.14,26.88},{0,2485.43,22.14,26.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=411,kind="quest",names={enUS="The Prodigal Lich Returns"},flags=0,spawns={[[{0,2574.63,-48.26,33.8},{0,1766.27,66.63,-46.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=412,kind="quest",names={enUS="Operation Recombobulation"},flags=2,spawns={[[{0,-5497.94,-455.83,395.44},{0,-5497.94,-455.83,395.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=413,kind="quest",names={enUS="Shimmer Stout"},flags=0,spawns={[[{0,-5378.4,315.29,394.29},{0,-5479.75,-2447.09,400.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=414,kind="quest",names={enUS="Stout to Kadrell"},flags=0,spawns={[[{0,-5479.75,-2447.09,400.68},{0,-5367.58,-2936.21,327.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=415,kind="quest",names={enUS="Rejold's New Brew"},flags=0,spawns={[[{0,-5573.78,-464.45,402.14},{0,-5378.4,315.29,394.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=416,kind="quest",names={enUS="Rat Catching"},flags=0,spawns={[[{0,-5367.58,-2936.21,327.64},{0,-5367.58,-2936.21,327.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=417,kind="quest",names={enUS="A Pilot's Revenge"},flags=0,spawns={[[{0,-5163.74,-2329.58,400.68},{0,-5064.78,-2121.73,404.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=418,kind="quest",names={enUS="Thelsamar Blood Sausages"},flags=0,spawns={[[{0,-5394.1,-2954.41,322.14},{0,-5394.1,-2954.41,322.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=419,kind="quest",names={enUS="The Lost Pilot"},flags=0,spawns={[[{0,-5163.74,-2329.58,400.68},{0,-5064.78,-2121.73,404.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=420,kind="quest",names={enUS="Senir's Observations"},flags=0,spawns={[[{0,-6235.87,152.99,428.4},{0,-5644.37,-499.16,396.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=421,kind="quest",names={enUS="Prove Your Worth"},flags=0,spawns={[[{0,552.07,1593.59,130.11},{0,552.07,1593.59,130.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=422,kind="quest",names={enUS="Arugal's Folly"},flags=0,spawns={[[{0,552.07,1593.59,130.11},{0,552.07,1593.59,130.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=423,kind="quest",names={enUS="Arugal's Folly"},flags=0,spawns={[[{0,552.07,1593.59,130.11},{0,552.07,1593.59,130.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=424,kind="quest",names={enUS="Arugal's Folly"},flags=0,spawns={[[{0,552.07,1593.59,130.11},{0,552.07,1593.59,130.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=425,kind="quest",names={enUS="Ivar the Foul"},flags=0,spawns={[[{0,1290.69,1204.7,52.8},{0,1290.69,1204.7,52.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=426,kind="quest",names={enUS="The Mills Overrun"},flags=0,spawns={[[{0,2287.66,403.37,34.0},{0,2287.66,403.37,34.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=427,kind="quest",names={enUS="At War With The Scarlet Crusade"},flags=0,spawns={[[{0,2278.08,295.59,36.82},{0,2278.08,295.59,36.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=428,kind="quest",names={enUS="Lost Deathstalkers"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{0,1290.69,1204.7,52.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=429,kind="quest",names={enUS="Wild Hearts"},flags=2,spawns={[[{0,1290.69,1204.7,52.8},{0,522.45,1652.3,125.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=430,kind="quest",names={enUS="Return to Quinn"},flags=0,spawns={[[{0,522.45,1652.3,125.84},{0,1314.01,1205.91,58.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=431,kind="quest",names={enUS="Candles of Beckoning"},flags=0,spawns={[[{0,2571.7,-46.74,33.43},{0,2571.7,-46.74,33.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=432,kind="quest",names={enUS="Those Blasted Troggs!"},flags=0,spawns={[[{0,-5726.58,-1600.29,386.08},{0,-5726.58,-1600.29,386.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=433,kind="quest",names={enUS="The Public Servant"},flags=0,spawns={[[{0,-5714.72,-1580.0,383.29},{0,-5714.72,-1580.0,383.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=434,kind="quest",names={enUS="The Attack!"},flags=2,spawns={[[{0,-8407.93,450.66,123.84},{0,-8854.12,575.65,101.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=435,kind="quest",names={enUS="Escorting Erland"},flags=0,spawns={[[{0,1409.68,1090.26,53.77},{0,1290.69,1204.7,52.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=436,kind="quest",names={enUS="Ironband's Excavation"},flags=0,spawns={[[{0,-5359.14,-3020.87,319.56},{0,-5713.75,-3783.78,323.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=437,kind="quest",names={enUS="The Dead Fields"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{0,522.45,1626.15,105.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=438,kind="quest",names={enUS="The Decrepit Ferry"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{0,689.52,995.65,33.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=439,kind="quest",names={enUS="Rot Hide Clues"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{0,689.52,995.65,33.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=440,kind="quest",names={enUS="The Engraved Ring"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{0,2305.91,265.16,38.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=441,kind="quest",names={enUS="Raleigh and the Undercity"},flags=0,spawns={[[{0,2305.91,265.16,38.75},{0,1604.32,278.27,-55.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=442,kind="quest",names={enUS="Assault on Fenris Isle"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{0,522.45,1626.15,105.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=443,kind="quest",names={enUS="Rot Hide Ichor"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{0,522.45,1652.3,125.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=444,kind="quest",names={enUS="Rot Hide Origins"},flags=2,spawns={[[{0,522.45,1652.3,125.84},{0,1766.27,66.63,-46.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=445,kind="quest",names={enUS="Delivery to Silverpine Forest"},flags=0,spawns={[[{0,2259.04,347.05,36.1},{0,522.45,1652.3,125.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=446,kind="quest",names={enUS="Thule Ravenclaw"},flags=0,spawns={[[{0,1766.27,66.63,-46.24},{0,522.45,1652.3,125.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=447,kind="quest",names={enUS="A Recipe For Death"},flags=0,spawns={[[{0,522.45,1652.3,125.84},{0,1434.48,404.85,-85.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=448,kind="quest",names={enUS="Report to Hadrec"},flags=0,spawns={[[{0,522.45,1652.3,125.84},{0,522.45,1626.15,105.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=449,kind="quest",names={enUS="The Deathstalkers' Report"},flags=0,spawns={[[{0,1290.69,1204.7,52.8},{0,522.45,1626.15,105.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=450,kind="quest",names={enUS="A Recipe For Death"},flags=0,spawns={[[{0,1434.48,404.85,-85.18},{0,522.45,1652.3,125.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=451,kind="quest",names={enUS="A Recipe For Death"},flags=0,spawns={[[{0,522.45,1652.3,125.84},{0,1434.48,404.85,-85.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=452,kind="quest",names={enUS="Pyrewood Ambush"},flags=0,spawns={[[{0,-416.18,1496.91,19.85},{0,-416.18,1496.91,19.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=453,kind="quest",names={enUS="Finding the Shadowy Figure"},flags=0,spawns={[[{0,-10517.4,-1158.66,28.1},{0,-10731.3,337.1,38.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=454,kind="quest",names={enUS="After the Ambush"},flags=0,spawns={[[{0,-5762.77,-3433.36,305.76},{0,-5764.81,-3433.93,305.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=455,kind="quest",names={enUS="The Algaz Gauntlet"},flags=0,spawns={[[{0,-4678.5,-2695.41,319.61},{0,-3716.14,-807.06,10.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=456,kind="quest",names={enUS="The Balance of Nature"},flags=0,spawns={[[{1,10328.9,826.05,1326.46},{1,10328.9,826.05,1326.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=457,kind="quest",names={enUS="The Balance of Nature"},flags=0,spawns={[[{1,10328.9,826.05,1326.46},{1,10328.9,826.05,1326.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=458,kind="quest",names={enUS="The Woodland Protector"},flags=0,spawns={[[{1,10389.8,763.48,1320.33},{1,10296.9,870.23,1335.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=459,kind="quest",names={enUS="The Woodland Protector"},flags=0,spawns={[[{1,10296.9,870.23,1335.91},{1,10296.9,870.23,1335.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=460,kind="quest",names={enUS="Resting in Pieces"},flags=1,spawns={[[{0,970.84,599.32,53.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=461,kind="quest",names={enUS="The Hidden Niche"},flags=0,spawns={[[{0,970.84,599.32,53.95},{0,971.94,704.89,85.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=463,kind="quest",names={enUS="The Greenwarden"},flags=0,spawns={[[{0,-3791.88,-840.34,9.97},{0,-3261.47,-2720.74,9.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=464,kind="quest",names={enUS="War Banners"},flags=0,spawns={[[{0,-3732.46,-797.35,26.78},{0,-3732.46,-797.35,26.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=465,kind="quest",names={enUS="Nek'rosh's Gambit"},flags=0,spawns={[[{0,-3732.46,-797.35,26.78},{0,-3443.71,-2352.21,51.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=466,kind="quest",names={enUS="Search for Incendicite"},flags=0,spawns={[[{0,-5473.19,-641.8,393.3},{0,-5473.19,-641.8,393.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=467,kind="quest",names={enUS="Stonegear's Search"},flags=0,spawns={[[{0,-5367.58,-2936.21,327.64},{0,-5065.23,-1288.6,502.05},{0,-5473.19,-641.8,393.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=468,kind="quest",names={enUS="Report to Mountaineer Rockgar"},flags=0,spawns={[[{0,-5367.58,-2936.21,327.64},{0,-4678.5,-2695.41,319.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=469,kind="quest",names={enUS="Daily Delivery"},flags=0,spawns={[[{0,-3232.96,-2453.78,15.47},{0,-3684.2,-743.03,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=470,kind="quest",names={enUS="Digging Through the Ooze"},flags=0,spawns={[[{0,-3746.29,-877.42,10.13},{0,-3746.29,-877.42,10.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=471,kind="quest",names={enUS="Apprentice's Duties"},flags=0,spawns={[[{0,-3684.2,-743.03,10.1},{0,-3684.2,-743.03,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=472,kind="quest",names={enUS="Fall of Dun Modr"},flags=0,spawns={[[{0,-3688.57,-838.11,11.25},{0,-2651.19,-2449.16,80.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=473,kind="quest",names={enUS="Report to Captain Stoutfist"},flags=0,spawns={[[{0,-3716.14,-807.06,10.06},{0,-3732.46,-797.35,26.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=474,kind="quest",names={enUS="Defeat Nek'rosh"},flags=0,spawns={[[{0,-3732.46,-797.35,26.78},{0,-3443.71,-2352.21,51.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=475,kind="quest",names={enUS="A Troubling Breeze"},flags=0,spawns={[[{1,9887.53,965.54,1313.9},{1,9845.15,440.93,1317.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=476,kind="quest",names={enUS="Gnarlpine Corruption"},flags=0,spawns={[[{1,9845.15,440.93,1317.27},{1,9887.53,965.54,1313.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=477,kind="quest",names={enUS="Border Crossings"},flags=0,spawns={[[{0,520.62,1602.92,126.53},{0,-22.5,1354.5,59.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=478,kind="quest",names={enUS="Maps and Runes"},flags=0,spawns={[[{0,520.62,1602.92,126.53},{0,-22.5,1354.5,59.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=479,kind="quest",names={enUS="Ambermill Investigations"},flags=0,spawns={[[{0,520.62,1602.92,126.53},{0,520.62,1602.92,126.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=480,kind="quest",names={enUS="The Weaver"},flags=0,spawns={[[{0,520.62,1602.92,126.53},{0,520.62,1602.92,126.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=481,kind="quest",names={enUS="Dalar's Analysis"},flags=0,spawns={[[{0,520.62,1602.92,126.53},{0,552.07,1593.59,130.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=482,kind="quest",names={enUS="Dalaran's Intentions"},flags=0,spawns={[[{0,552.07,1593.59,130.11},{0,520.62,1602.92,126.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=483,kind="quest",names={enUS="The Relics of Wakening"},flags=0,spawns={[[{1,9887.53,965.54,1313.9},{1,9887.53,965.54,1313.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=484,kind="quest",names={enUS="Young Crocolisk Skins"},flags=2,spawns={[[{0,-3684.2,-743.03,10.1},{0,-3684.2,-743.03,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=485,kind="quest",names={enUS="Find OOX-09/HL!"},flags=1,spawns={[[{0,500.16,-3475.07,116.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=486,kind="quest",names={enUS="Ursal the Mauler"},flags=0,spawns={[[{1,9887.53,965.54,1313.9},{1,9887.53,965.54,1313.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=487,kind="quest",names={enUS="The Road to Darnassus"},flags=0,spawns={[[{1,9847.16,1033.06,1304.84},{1,9847.16,1033.06,1304.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=488,kind="quest",names={enUS="Zenn's Bidding"},flags=0,spawns={[[{1,9920.41,735.95,1313.98},{1,9920.41,735.95,1313.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=489,kind="quest",names={enUS="Seek Redemption!"},flags=0,spawns={[[{1,9872.26,959.28,1308.15},{1,9920.41,735.95,1313.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=491,kind="quest",names={enUS="Wand to Bethor"},flags=0,spawns={[[{0,1766.27,66.63,-46.24},{0,971.94,704.89,85.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=492,kind="quest",names={enUS="A New Plague"},flags=0,spawns={[[{0,2259.04,347.05,36.1},{0,2288.94,234.3,27.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=493,kind="quest",names={enUS="Journey to Hillsbrad Foothills"},flags=0,spawns={[[{0,522.45,1652.3,125.84},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=494,kind="quest",names={enUS="Time To Strike"},flags=0,spawns={[[{0,-611.3,401.46,83.14},{0,-36.33,-927.89,54.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=495,kind="quest",names={enUS="The Crown of Will"},flags=0,spawns={[[{0,1277.51,320.32,-60.0},{0,-40.45,-937.46,54.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=496,kind="quest",names={enUS="Elixir of Suffering"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=498,kind="quest",names={enUS="The Rescue"},flags=0,spawns={[[{0,-40.68,-957.0,56.28},{0,-40.68,-957.0,56.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=499,kind="quest",names={enUS="Elixir of Suffering"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,-8.37,-902.87,57.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=500,kind="quest",names={enUS="Crushridge Bounty"},flags=0,spawns={[[{0,-852.95,-516.4,12.1},{0,-852.95,-516.4,12.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=501,kind="quest",names={enUS="Elixir of Pain"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=502,kind="quest",names={enUS="Elixir of Pain"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,-353.51,21.4,54.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=503,kind="quest",names={enUS="Gol'dir"},flags=0,spawns={[[{0,-40.68,-957.0,56.28},{0,683.52,-895.47,171.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=504,kind="quest",names={enUS="Crushridge Warmongers"},flags=0,spawns={[[{0,-852.95,-516.4,12.1},{0,-852.95,-516.4,12.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=505,kind="quest",names={enUS="Syndicate Assassins"},flags=0,spawns={[[{0,-860.98,-473.7,13.36},{0,-860.98,-473.7,13.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=506,kind="quest",names={enUS="Blackmoore's Legacy"},flags=0,spawns={[[{0,683.52,-895.47,171.89},{0,-40.68,-957.0,56.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=507,kind="quest",names={enUS="Lord Aliden Perenolde"},flags=0,spawns={[[{0,-40.68,-957.0,56.28},{0,1232.95,-317.01,48.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=508,kind="quest",names={enUS="Taretha's Gift"},flags=0,spawns={[[{0,1232.95,-317.01,48.48},{0,-40.68,-957.0,56.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=509,kind="quest",names={enUS="Elixir of Agony"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=510,kind="quest",names={enUS="Foreboding Plans"},flags=0,spawns={[[{0,-860.98,-473.7,13.36},{0,232.15,-849.55,147.57},{0,-33.49,-558.88,152.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=511,kind="quest",names={enUS="Encrypted Letter"},flags=0,spawns={[[{0,-817.95,-551.61,15.4},{0,232.15,-849.55,147.57},{0,-33.49,-558.88,152.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=512,kind="quest",names={enUS="Noble Deaths"},flags=0,spawns={[[{0,-860.98,-473.7,13.36},{0,-860.98,-473.7,13.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=513,kind="quest",names={enUS="Elixir of Agony"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,1434.48,404.85,-85.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=514,kind="quest",names={enUS="Letter to Stormpike"},flags=0,spawns={[[{0,-817.95,-551.61,15.4},{0,-4631.19,-1303.73,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=515,kind="quest",names={enUS="Elixir of Agony"},flags=0,spawns={[[{0,1434.48,404.85,-85.18},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=516,kind="quest",names={enUS="Beren's Peril"},flags=0,spawns={[[{0,520.62,1602.92,126.53},{0,520.62,1602.92,126.53}]]}}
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
