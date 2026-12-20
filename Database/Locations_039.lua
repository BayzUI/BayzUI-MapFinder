BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2966,kind="quest",names={enUS="Seeing What Happens"},flags=0,spawns={[[{1,-1069.95,-272.89,159.11},{1,-9619.27,-2815.05,8.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2967,kind="quest",names={enUS="Return to Thunder Bluff"},flags=0,spawns={[[{1,-1069.95,-272.89,159.11},{1,-9619.27,-2815.05,8.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2968,kind="quest",names={enUS="A Future Task"},flags=0,spawns={[[{1,-1069.95,-272.89,159.11},{1,-1176.12,157.62,134.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2969,kind="quest",names={enUS="Freedom for All Creatures"},flags=0,spawns={[[{1,-4481.82,858.53,74.63},{1,-4481.82,858.53,74.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2970,kind="quest",names={enUS="Doling Justice"},flags=0,spawns={[[{1,-4479.81,858.48,74.61},{1,-4479.81,858.48,74.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2972,kind="quest",names={enUS="Doling Justice"},flags=0,spawns={[[{1,-4479.81,858.48,74.61},{1,9662.52,2524.57,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2973,kind="quest",names={enUS="A New Cloak's Sheen"},flags=0,spawns={[[{1,-4346.8,163.78,34.17},{1,-4346.8,163.78,34.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2974,kind="quest",names={enUS="A Grim Discovery"},flags=0,spawns={[[{1,-4346.8,163.78,34.17},{1,-4346.8,163.78,34.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2975,kind="quest",names={enUS="The Ogres of Feralas"},flags=0,spawns={[[{1,-4352.93,162.06,34.12},{1,-4352.93,162.06,34.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2976,kind="quest",names={enUS="A Grim Discovery"},flags=0,spawns={[[{1,-4346.8,163.78,34.17},{1,1953.59,-4735.77,48.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2977,kind="quest",names={enUS="Return to Ironforge"},flags=0,spawns={[[{0,-4631.63,-1326.66,503.46},{1,-9619.27,-2815.05,8.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2978,kind="quest",names={enUS="The Gordunni Scroll"},flags=1,spawns={[[{1,-4352.93,162.06,34.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2979,kind="quest",names={enUS="Dark Ceremony"},flags=0,spawns={[[{1,-4352.93,162.06,34.12},{1,-4352.93,162.06,34.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2980,kind="quest",names={enUS="The Ogres of Feralas"},flags=0,spawns={[[{1,-4352.93,162.06,34.12},{1,-4352.93,162.06,34.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2981,kind="quest",names={enUS="A Threat in Feralas"},flags=0,spawns={[[{1,1953.59,-4735.77,48.51},{1,-4352.93,162.06,34.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2982,kind="quest",names={enUS="The High Wilderness"},flags=0,spawns={[[{1,-4480.03,3229.6,13.81},{1,-4480.03,3229.6,13.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2983,kind="quest",names={enUS="Call of Fire"},flags=0,spawns={[[{1,307.11,-4839.91,10.61},{1,268.9,-3055.15,97.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2984,kind="quest",names={enUS="Call of Fire"},flags=0,spawns={[[{1,-2298.96,-437.74,-5.36},{1,268.9,-3055.15,97.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2985,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,307.11,-4839.91,10.61},{1,-1345.12,-4047.61,5.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2986,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{1,-2298.96,-437.74,-5.36},{1,-1345.12,-4047.61,5.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2987,kind="quest",names={enUS="Gordunni Cobalt"},flags=0,spawns={[[{1,-4419.57,180.71,29.34},{1,-4419.57,180.71,29.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2988,kind="quest",names={enUS="Witherbark Cages"},flags=0,spawns={[[{0,325.18,-1950.5,197.71},{0,325.18,-1950.5,197.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2989,kind="quest",names={enUS="The Altar of Zul"},flags=0,spawns={[[{0,325.18,-1950.5,197.71},{0,325.18,-1950.5,197.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2990,kind="quest",names={enUS="Thadius Grimshade"},flags=0,spawns={[[{0,325.18,-1950.5,197.71},{0,-11001.5,-3482.74,103.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2991,kind="quest",names={enUS="Nekrum's Medallion"},flags=0,spawns={[[{0,-11001.5,-3482.74,103.23},{0,-11001.5,-3482.74,103.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2992,kind="quest",names={enUS="The Divination"},flags=2,spawns={[[{0,-11001.5,-3482.74,103.23},{0,-11001.5,-3482.74,103.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2993,kind="quest",names={enUS="Return to the Hinterlands"},flags=0,spawns={[[{0,-11001.5,-3482.74,103.23},{0,325.18,-1950.5,197.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2994,kind="quest",names={enUS="Saving Sharpbeak"},flags=0,spawns={[[{0,325.18,-1950.5,197.71},{0,325.18,-1950.5,197.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2995,kind="quest",names={enUS="Lines of Communication"},flags=0,spawns={[[{0,1667.69,172.24,-62.07},{0,1667.69,172.24,-62.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2996,kind="quest",names={enUS="Seeking Strahad"},flags=0,spawns={[[{1,1850.31,-4357.3,-14.8},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2997,kind="quest",names={enUS="Tome of Divinity"},flags=0,spawns={[[{0,-5586.76,-542.16,403.62},{0,-4633.52,-932.02,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2998,kind="quest",names={enUS="Tome of Divinity"},flags=0,spawns={[[{0,-9468.14,108.98,57.66},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=2999,kind="quest",names={enUS="Tome of Divinity"},flags=0,spawns={[[{0,-4601.65,-896.47,502.85},{0,-4633.52,-932.02,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3000,kind="quest",names={enUS="Tome of Divinity"},flags=0,spawns={[[{0,-8577.5,881.47,106.6},{0,-4633.52,-932.02,524.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3001,kind="quest",names={enUS="Seeking Strahad"},flags=0,spawns={[[{0,1711.59,57.17,-62.21},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3002,kind="quest",names={enUS="The Gordunni Orb"},flags=0,spawns={[[{1,-4352.93,162.06,34.12},{1,1466.88,-4229.92,43.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3022,kind="quest",names={enUS="Handle With Care"},flags=0,spawns={[[{1,-7112.68,-3831.32,9.74},{1,8707.46,988.88,14.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3042,kind="quest",names={enUS="Troll Temper"},flags=0,spawns={[[{1,-7197.6,-3766.29,8.87},{1,-7197.6,-3766.29,8.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3062,kind="quest",names={enUS="Dark Heart"},flags=0,spawns={[[{1,-4397.66,146.92,25.6},{1,-4397.66,146.92,25.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3063,kind="quest",names={enUS="Vengeance on the Northspring"},flags=0,spawns={[[{1,-4397.66,146.92,25.6},{1,-4397.66,146.92,25.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3065,kind="quest",names={enUS="Simple Tablet"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-639.34,-4230.19,38.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3082,kind="quest",names={enUS="Etched Tablet"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-635.46,-4227.52,38.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3083,kind="quest",names={enUS="Encrypted Tablet"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-588.7,-4144.94,41.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3084,kind="quest",names={enUS="Rune-Inscribed Tablet"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-623.94,-4203.88,38.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3085,kind="quest",names={enUS="Hallowed Tablet"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-617.39,-4202.4,38.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3086,kind="quest",names={enUS="Glyphic Tablet"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-625.3,-4210.17,38.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3087,kind="quest",names={enUS="Etched Parchment"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-635.46,-4227.52,38.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3088,kind="quest",names={enUS="Encrypted Parchment"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-588.7,-4144.94,41.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3089,kind="quest",names={enUS="Rune-Inscribed Parchment"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-623.94,-4203.88,38.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3090,kind="quest",names={enUS="Tainted Parchment"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-606.87,-4111.87,43.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3091,kind="quest",names={enUS="Simple Note"},flags=0,spawns={[[{1,-2912.7,-257.54,53.02},{1,-2880.43,-213.02,54.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3092,kind="quest",names={enUS="Etched Note"},flags=0,spawns={[[{1,-2912.7,-257.54,53.02},{1,-2865.4,-225.73,54.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3093,kind="quest",names={enUS="Rune-Inscribed Note"},flags=0,spawns={[[{1,-2912.7,-257.54,53.02},{1,-2873.88,-264.71,54.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3094,kind="quest",names={enUS="Verdant Note"},flags=0,spawns={[[{1,-2912.7,-257.54,53.02},{1,-2873.57,-268.59,54.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3095,kind="quest",names={enUS="Simple Scroll"},flags=0,spawns={[[{0,1843.32,1639.9,97.81},{0,1862.46,1556.33,94.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3096,kind="quest",names={enUS="Encrypted Scroll"},flags=0,spawns={[[{0,1843.32,1639.9,97.81},{0,1859.65,1563.3,94.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3097,kind="quest",names={enUS="Hallowed Scroll"},flags=0,spawns={[[{0,1843.32,1639.9,97.81},{0,1848.32,1627.63,97.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3098,kind="quest",names={enUS="Glyphic Scroll"},flags=0,spawns={[[{0,1843.32,1639.9,97.81},{0,1847.39,1635.52,97.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3099,kind="quest",names={enUS="Tainted Scroll"},flags=0,spawns={[[{0,1843.32,1639.9,97.81},{0,1839.03,1636.54,97.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3100,kind="quest",names={enUS="Simple Letter"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8918.36,-208.41,82.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3101,kind="quest",names={enUS="Consecrated Letter"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8914.57,-215.02,82.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3102,kind="quest",names={enUS="Encrypted Letter"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8863.47,-210.91,80.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3103,kind="quest",names={enUS="Hallowed Letter"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8853.59,-193.34,82.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3104,kind="quest",names={enUS="Glyphic Letter"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8851.57,-188.23,89.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3105,kind="quest",names={enUS="Tainted Letter"},flags=0,spawns={[[{0,-8902.59,-162.61,82.02},{0,-8926.74,-195.59,80.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3106,kind="quest",names={enUS="Simple Rune"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6084.77,382.14,395.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3107,kind="quest",names={enUS="Consecrated Rune"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6120.68,382.09,395.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3108,kind="quest",names={enUS="Etched Rune"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6091.79,365.14,395.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3109,kind="quest",names={enUS="Encrypted Rune"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6093.75,404.92,395.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3110,kind="quest",names={enUS="Hallowed Rune"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6056.74,393.55,392.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3112,kind="quest",names={enUS="Simple Memorandum"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6084.77,382.14,395.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3113,kind="quest",names={enUS="Encrypted Memorandum"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6093.75,404.92,395.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3114,kind="quest",names={enUS="Glyphic Memorandum"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6056.09,388.18,392.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3115,kind="quest",names={enUS="Tainted Memorandum"},flags=0,spawns={[[{0,-6214.85,328.18,383.67},{0,-6048.79,391.08,398.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3116,kind="quest",names={enUS="Simple Sigil"},flags=0,spawns={[[{1,10328.9,826.05,1326.46},{1,10526.6,778.09,1329.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3117,kind="quest",names={enUS="Etched Sigil"},flags=0,spawns={[[{1,10328.9,826.05,1326.46},{1,10458.5,827.87,1381.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3118,kind="quest",names={enUS="Encrypted Sigil"},flags=0,spawns={[[{1,10328.9,826.05,1326.46},{1,10519.1,778.01,1329.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3119,kind="quest",names={enUS="Hallowed Sigil"},flags=0,spawns={[[{1,10328.9,826.05,1326.46},{1,10458.8,801.62,1346.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3120,kind="quest",names={enUS="Verdant Sigil"},flags=0,spawns={[[{1,10328.9,826.05,1326.46},{1,10464.0,829.54,1381.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3121,kind="quest",names={enUS="A Strange Request"},flags=0,spawns={[[{1,-4375.68,269.72,25.49},{1,1800.66,-4374.51,-17.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3122,kind="quest",names={enUS="Return to Witch Doctor Uzer'i"},flags=2,spawns={[[{1,1800.66,-4374.51,-17.35},{1,-4375.68,269.72,25.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3123,kind="quest",names={enUS="Testing the Vessel"},flags=0,spawns={[[{1,-4375.68,269.72,25.49},{1,-4375.68,269.72,25.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3124,kind="quest",names={enUS="Hippogryph Muisek"},flags=0,spawns={[[{1,-4375.68,269.72,25.49},{1,-4375.68,269.72,25.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3125,kind="quest",names={enUS="Faerie Dragon Muisek"},flags=0,spawns={[[{1,-4375.68,269.72,25.49},{1,-4375.68,269.72,25.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3126,kind="quest",names={enUS="Treant Muisek"},flags=0,spawns={[[{1,-4375.68,269.72,25.49},{1,-4375.68,269.72,25.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3127,kind="quest",names={enUS="Mountain Giant Muisek"},flags=0,spawns={[[{1,-4375.68,269.72,25.49},{1,-4375.68,269.72,25.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3128,kind="quest",names={enUS="Natural Materials"},flags=2,spawns={[[{1,-4375.68,269.72,25.49},{1,-4375.68,269.72,25.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3129,kind="quest",names={enUS="Weapons of Spirit"},flags=2,spawns={[[{1,-4375.68,269.72,25.49},{1,-4375.68,269.72,25.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3130,kind="quest",names={enUS="Against the Hatecrest"},flags=0,spawns={[[{1,-4505.82,3337.48,14.12},{1,-4505.91,3330.33,14.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3141,kind="quest",names={enUS="Loramus"},flags=0,spawns={[[{1,3098.16,-6361.3,8.19},{1,3098.16,-6361.3,8.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3161,kind="quest",names={enUS="Gahz'ridian"},flags=0,spawns={[[{1,-7987.52,-3855.62,17.82},{1,-7987.52,-3855.62,17.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3181,kind="quest",names={enUS="The Horn of the Beast"},flags=1,spawns={[[{0,-6032.95,-2495.33,310.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3182,kind="quest",names={enUS="Proof of Deed"},flags=0,spawns={[[{0,-6032.95,-2495.33,310.09},{0,-4652.28,-1278.88,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3201,kind="quest",names={enUS="At Last!"},flags=0,spawns={[[{0,-4652.28,-1278.88,503.46},{0,-6032.95,-2495.33,310.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3221,kind="quest",names={enUS="Speak with Renferrel"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{0,522.45,1652.3,125.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3261,kind="quest",names={enUS="Jorn Skyseer"},flags=0,spawns={[[{1,-482.48,-2670.19,97.52},{1,-2382.81,-1922.69,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3281,kind="quest",names={enUS="Stolen Silver"},flags=0,spawns={[[{1,-435.95,-2639.21,96.36},{1,-435.95,-2639.21,96.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3301,kind="quest",names={enUS="Mura Runetotem"},flags=0,spawns={[[{1,-544.99,-2672.77,95.87},{0,490.94,1647.89,125.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3321,kind="quest",names={enUS="Did You Lose This?"},flags=2,spawns={[[{1,-7197.6,-3766.29,8.87},{1,-7197.6,-3766.29,8.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3341,kind="quest",names={enUS="Bring the End"},flags=0,spawns={[[{0,1664.75,162.79,-62.05},{0,1664.75,162.79,-62.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3361,kind="quest",names={enUS="A Refugee's Quandary"},flags=0,spawns={[[{0,-6098.09,396.07,395.54},{0,-6098.09,396.07,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3362,kind="quest",names={enUS="Thistleshrub Valley"},flags=0,spawns={[[{1,-7105.84,-3776.83,8.79},{1,-7105.84,-3776.83,8.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3363,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,6900.0,-2033.33,583.7},{1,6900.0,-2033.33,583.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3364,kind="quest",names={enUS="Scalding Mornbrew Delivery"},flags=0,spawns={[[{0,-6371.13,571.82,385.83},{0,-6056.38,385.21,392.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3365,kind="quest",names={enUS="Bring Back the Mug"},flags=0,spawns={[[{0,-6056.38,385.21,392.85},{0,-6371.13,571.82,385.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3367,kind="quest",names={enUS="Suntara Stones"},flags=0,spawns={[[{0,-7007.21,-1749.16,234.18},{0,-6386.89,-1984.05,246.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3368,kind="quest",names={enUS="Suntara Stones"},flags=0,spawns={[[{0,-4652.28,-1278.88,503.46},{0,-6386.89,-1984.05,246.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3369,kind="quest",names={enUS="In Nightmares"},flags=0,spawns={[[{1,-602.27,-2259.71,211.58},{1,-1048.74,-303.95,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3370,kind="quest",names={enUS="In Nightmares"},flags=0,spawns={[[{1,-602.27,-2259.71,211.58},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3371,kind="quest",names={enUS="Dwarven Justice"},flags=0,spawns={[[{0,-4652.28,-1278.88,503.46},{0,-6480.21,-1240.93,180.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3372,kind="quest",names={enUS="Release Them"},flags=0,spawns={[[{0,-6480.21,-1240.93,180.21},{0,-6477.94,-1243.35,180.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3373,kind="quest",names={enUS="The Essence of Eranikus"},flags=1,spawns={[[{109,-634.35,-51.91,-90.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3374,kind="quest",names={enUS="The Essence of Eranikus"},flags=1,spawns={[[{0,-10717.5,-2536.47,28.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3375,kind="quest",names={enUS="Replacement Phial"},flags=2,spawns={[[{0,-4588.3,-1001.21,503.66},{0,-4588.3,-1001.21,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3376,kind="quest",names={enUS="Break Sharptusk!"},flags=0,spawns={[[{1,-2893.19,-239.58,53.63},{1,-2893.19,-239.58,53.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3377,kind="quest",names={enUS="Prayer to Elune"},flags=0,spawns={[[{0,-6491.07,-982.72,335.56},{0,-6491.07,-982.72,335.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3378,kind="quest",names={enUS="Prayer to Elune"},flags=0,spawns={[[{0,-6491.07,-982.72,335.56},{1,9667.02,2532.66,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3379,kind="quest",names={enUS="Shadoweaver"},flags=0,spawns={[[{0,-7214.83,-1237.47,254.78},{0,-7214.83,-1237.47,254.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3380,kind="quest",names={enUS="The Sunken Temple"},flags=0,spawns={[[{1,-4375.68,269.72,25.49},{1,-7987.52,-3855.62,17.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3382,kind="quest",names={enUS="A Crew Under Fire"},flags=0,spawns={[[{1,2373.58,-5968.04,10.53},{1,2373.58,-5968.04,10.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3385,kind="quest",names={enUS="The Undermarket"},flags=0,spawns={[[{0,-7214.83,-1237.47,254.78},{0,-7214.83,-1237.47,254.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3402,kind="quest",names={enUS="The Undermarket"},flags=0,spawns={[[{0,-7214.83,-1237.47,254.78},{1,-7133.52,-3738.63,8.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3421,kind="quest",names={enUS="Return Trip"},flags=0,spawns={[[{1,3777.06,-4619.17,227.41},{1,3777.06,-4619.17,227.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3441,kind="quest",names={enUS="Divine Retribution"},flags=0,spawns={[[{0,-6679.93,-1194.36,240.3},{0,-6679.93,-1194.36,240.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3442,kind="quest",names={enUS="The Flawless Flame"},flags=0,spawns={[[{0,-6679.93,-1194.36,240.3},{0,-6679.93,-1194.36,240.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3443,kind="quest",names={enUS="Forging the Shaft"},flags=0,spawns={[[{0,-6679.93,-1194.36,240.3},{0,-6679.93,-1194.36,240.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3444,kind="quest",names={enUS="The Stone Circle"},flags=0,spawns={[[{1,-7987.52,-3855.62,17.82},{1,-7987.52,-3855.62,17.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3445,kind="quest",names={enUS="The Sunken Temple"},flags=0,spawns={[[{1,-4480.03,3229.6,13.81},{1,-7987.52,-3855.62,17.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3446,kind="quest",names={enUS="Into the Depths"},flags=0,spawns={[[{1,-7987.52,-3855.62,17.82},{109,-420.85,94.75,-174.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3447,kind="quest",names={enUS="Secret of the Circle"},flags=0,spawns={[[{1,-7987.52,-3855.62,17.82},{109,-476.27,94.41,-189.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3448,kind="quest",names={enUS="Passing the Burden"},flags=0,spawns={[[{0,-4631.63,-1326.66,503.46},{0,-4594.7,-958.39,508.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3449,kind="quest",names={enUS="Arcane Runes"},flags=0,spawns={[[{0,-4594.7,-958.39,508.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3450,kind="quest",names={enUS="An Easy Pickup"},flags=2,spawns={[[{0,-4594.7,-958.39,508.96},{0,-5068.16,-1273.87,502.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3451,kind="quest",names={enUS="Signal for Pickup"},flags=0,spawns={[[{0,-5068.16,-1273.87,502.05},{0,-5068.16,-1273.87,502.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3452,kind="quest",names={enUS="The Flame's Casing"},flags=0,spawns={[[{0,-6679.93,-1194.36,240.3},{0,-6679.93,-1194.36,240.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3453,kind="quest",names={enUS="The Torch of Retribution"},flags=2,spawns={[[{0,-6679.93,-1194.36,240.3},{0,-6679.93,-1194.36,240.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3454,kind="quest",names={enUS="The Torch of Retribution"},flags=0,spawns={[[{0,-6679.93,-1194.36,240.3},{0,-6681.14,-1194.52,241.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3461,kind="quest",names={enUS="Return to Tymor"},flags=0,spawns={[[{0,-4594.7,-958.39,508.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3462,kind="quest",names={enUS="Squire Maltrake"},flags=0,spawns={[[{0,-6679.93,-1194.36,240.3},{0,-6680.07,-1196.85,240.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3463,kind="quest",names={enUS="Set Them Ablaze!"},flags=0,spawns={[[{0,-6680.07,-1196.85,240.33},{0,-6680.07,-1196.85,240.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3481,kind="quest",names={enUS="Trinkets..."},flags=0,spawns={[[{0,-6679.93,-1189.67,240.12},{0,-6679.93,-1189.67,240.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3483,kind="quest",names={enUS="Signal for Pickup"},flags=0,spawns={[[{0,-5068.16,-1273.87,502.05},{0,-5068.16,-1273.87,502.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3501,kind="quest",names={enUS="Everything Counts In Large Amounts"},flags=0,spawns={[[{0,-11362.8,-2982.84,0.8},{0,-11362.8,-2982.84,0.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3502,kind="quest",names={enUS="One Draenei's Junk..."},flags=0,spawns={[[{0,-11362.8,-2982.84,0.8},{0,-11362.8,-2982.84,0.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3503,kind="quest",names={enUS="Meeting with the Master"},flags=0,spawns={[[{1,3648.01,-4702.71,121.06},{1,3648.01,-4702.71,121.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3504,kind="quest",names={enUS="Betrayed"},flags=0,spawns={[[{1,1953.59,-4735.77,48.51},{1,3601.08,-4405.69,115.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3505,kind="quest",names={enUS="Betrayed"},flags=0,spawns={[[{1,3601.08,-4405.69,115.4},{1,4283.19,-6294.65,96.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3506,kind="quest",names={enUS="Betrayed"},flags=0,spawns={[[{1,3601.08,-4405.69,115.4},{1,4283.19,-6294.65,96.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3507,kind="quest",names={enUS="Betrayed"},flags=0,spawns={[[{1,3601.08,-4405.69,115.4},{1,1953.59,-4735.77,48.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3508,kind="quest",names={enUS="Breaking the Ward"},flags=2,spawns={[[{1,3098.16,-6361.3,8.19},{1,3098.16,-6361.3,8.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3509,kind="quest",names={enUS="The Name of the Beast"},flags=0,spawns={[[{1,3098.16,-6361.3,8.19},{1,3894.71,-7188.03,50.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3510,kind="quest",names={enUS="The Name of the Beast"},flags=0,spawns={[[{1,3894.71,-7188.03,50.88},{1,3894.71,-7188.03,50.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3511,kind="quest",names={enUS="The Name of the Beast"},flags=0,spawns={[[{1,3894.71,-7188.03,50.88},{1,3098.16,-6361.3,8.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3512,kind="quest",names={enUS="In Eranikus' Own Words"},flags=0,spawns={[[{0,-10717.5,-2536.47,28.29},{1,7235.04,-5131.35,732.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3513,kind="quest",names={enUS="The Runed Scroll"},flags=1,spawns={[[{1,1246.34,-2253.31,108.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3514,kind="quest",names={enUS="Horde Presence"},flags=0,spawns={[[{1,1246.34,-2253.31,108.37},{1,1246.34,-2253.31,108.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3517,kind="quest",names={enUS="Stealing Knowledge"},flags=0,spawns={[[{1,3603.02,-4421.08,112.08},{1,3603.02,-4421.08,112.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3518,kind="quest",names={enUS="Delivery to Magatha"},flags=0,spawns={[[{1,3603.02,-4421.08,112.08},{1,-1065.08,-212.4,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3519,kind="quest",names={enUS="A Friend in Need"},flags=0,spawns={[[{1,10711.6,1034.91,1347.34},{1,10407.2,713.79,1321.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3520,kind="quest",names={enUS="Screecher Spirits"},flags=0,spawns={[[{1,-6903.4,-4840.94,8.46},{1,-6903.4,-4840.94,8.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3521,kind="quest",names={enUS="Iverron's Antidote"},flags=0,spawns={[[{1,10407.2,713.79,1321.7},{1,10407.2,713.79,1321.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3522,kind="quest",names={enUS="Iverron's Antidote"},flags=0,spawns={[[{1,10407.2,713.79,1321.7},{1,10711.6,1034.91,1347.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3523,kind="quest",names={enUS="Scourge of the Downs"},flags=0,spawns={[[{129,2610.66,730.58,54.65},{129,2610.66,730.58,54.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3524,kind="quest",names={enUS="Washed Ashore"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,6342.4,543.0,16.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3525,kind="quest",names={enUS="Extinguishing the Idol"},flags=0,spawns={[[{129,2610.66,730.58,54.65},{129,2610.66,730.58,54.65},{129,2577.2,947.08,53.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3526,kind="quest",names={enUS="Goblin Engineering"},flags=0,spawns={[[{0,1409.82,150.42,-62.32},{1,-7131.99,-3839.67,9.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3527,kind="quest",names={enUS="The Prophecy of Mosh'aru"},flags=0,spawns={[[{1,-6903.4,-4840.94,8.46},{1,-6903.4,-4840.94,8.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3528,kind="quest",names={enUS="The God Hakkar"},flags=0,spawns={[[{1,-6903.4,-4840.94,8.46},{1,-6903.4,-4840.94,8.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3541,kind="quest",names={enUS="Delivery to Jes'rimon"},flags=0,spawns={[[{1,3603.02,-4421.08,112.08},{1,1955.1,-4459.36,54.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3542,kind="quest",names={enUS="Delivery to Andron Gant"},flags=0,spawns={[[{1,3603.02,-4421.08,112.08},{0,1389.34,347.31,-65.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3561,kind="quest",names={enUS="Delivery to Archmage Xylem"},flags=0,spawns={[[{1,3603.02,-4421.08,112.08},{1,3982.08,-4760.25,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3562,kind="quest",names={enUS="Magatha's Payment to Jediga"},flags=0,spawns={[[{1,-1065.08,-212.4,159.11},{1,3603.02,-4421.08,112.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3563,kind="quest",names={enUS="Jes'rimon's Payment to Jediga"},flags=0,spawns={[[{1,1955.1,-4459.36,54.78},{1,3603.02,-4421.08,112.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3564,kind="quest",names={enUS="Andron's Payment to Jediga"},flags=0,spawns={[[{0,1389.34,347.31,-65.96},{1,3603.02,-4421.08,112.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3565,kind="quest",names={enUS="Xylem's Payment to Jediga"},flags=0,spawns={[[{1,3982.08,-4760.25,304.8},{1,3603.02,-4421.08,112.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3566,kind="quest",names={enUS="Rise, Obsidion!"},flags=0,spawns={[[{0,-6480.21,-1240.93,180.21},{0,-4652.28,-1278.88,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3567,kind="quest",names={enUS="To the Top"},flags=0,spawns={[[{1,-3129.57,2257.48,39.87},{1,-3129.57,2257.48,39.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3568,kind="quest",names={enUS="Seeping Corruption"},flags=2,spawns={[[{0,1420.98,405.89,-85.16},{0,1420.98,405.89,-85.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3569,kind="quest",names={enUS="Seeping Corruption"},flags=0,spawns={[[{0,1420.98,405.89,-85.16},{0,1424.72,402.71,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3570,kind="quest",names={enUS="Seeping Corruption"},flags=0,spawns={[[{0,1420.98,405.89,-85.16},{0,1420.98,405.89,-85.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3601,kind="quest",names={enUS="Kim'jael Indeed!"},flags=0,spawns={[[{1,4603.83,-5987.55,169.72},{1,4603.83,-5987.55,169.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3602,kind="quest",names={enUS="Azsharite"},flags=0,spawns={[[{1,3098.16,-6361.3,8.19},{1,3098.16,-6361.3,8.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3621,kind="quest",names={enUS="The Formation of Felbane"},flags=0,spawns={[[{1,3098.16,-6361.3,8.19},{0,-12039.9,-1009.15,49.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3625,kind="quest",names={enUS="Enchanted Azsharite Fel Weaponry"},flags=0,spawns={[[{0,-12039.9,-1009.15,49.5},{0,-12039.9,-1009.15,49.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3626,kind="quest",names={enUS="Return to the Blasted Lands"},flags=0,spawns={[[{0,-12039.9,-1009.15,49.5},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3627,kind="quest",names={enUS="Uniting the Shattered Amulet"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3628,kind="quest",names={enUS="You Are Rakh'likh, Demon"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3629,kind="quest",names={enUS="Goblin Engineering"},flags=0,spawns={[[{0,-4798.97,-1254.84,502.09},{1,-7131.99,-3839.67,9.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3630,kind="quest",names={enUS="Gnome Engineering"},flags=0,spawns={[[{0,-8347.0,644.13,95.75},{0,-4834.77,-1263.45,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3631,kind="quest",names={enUS="Summon Felsteed"},flags=0,spawns={[[{1,1848.96,-4360.43,-14.8},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3632,kind="quest",names={enUS="Gnome Engineering"},flags=0,spawns={[[{0,-4798.97,-1254.84,502.09},{0,-4834.77,-1263.45,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3633,kind="quest",names={enUS="Goblin Engineering"},flags=0,spawns={[[{1,-840.88,-3727.2,19.97},{1,-7131.99,-3839.67,9.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3634,kind="quest",names={enUS="Gnome Engineering"},flags=0,spawns={[[{1,-840.88,-3727.2,19.97},{0,-4834.77,-1263.45,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3635,kind="quest",names={enUS="Gnome Engineering"},flags=0,spawns={[[{0,1409.82,150.42,-62.32},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3636,kind="quest",names={enUS="Bring the Light"},flags=0,spawns={[[{0,-8522.61,848.78,106.7},{0,-8522.61,848.78,106.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3637,kind="quest",names={enUS="Gnome Engineering"},flags=0,spawns={[[{1,-840.88,-3727.2,19.97},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3638,kind="quest",names={enUS="The Pledge of Secrecy"},flags=0,spawns={[[{1,-7131.99,-3839.67,9.15},{1,-7131.99,-3839.67,9.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3639,kind="quest",names={enUS="Show Your Work"},flags=0,spawns={[[{1,-7131.99,-3839.67,9.15},{1,-7131.99,-3839.67,9.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3640,kind="quest",names={enUS="The Pledge of Secrecy"},flags=0,spawns={[[{0,-4834.77,-1263.45,501.95},{0,-4834.77,-1263.45,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3641,kind="quest",names={enUS="Show Your Work"},flags=0,spawns={[[{0,-4834.77,-1263.45,501.95},{0,-4834.77,-1263.45,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3642,kind="quest",names={enUS="The Pledge of Secrecy"},flags=0,spawns={[[{0,-14417.0,411.29,22.78},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3643,kind="quest",names={enUS="Show Your Work"},flags=0,spawns={[[{0,-14417.0,411.29,22.78},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3644,kind="quest",names={enUS="Membership Card Renewal"},flags=0,spawns={[[{1,-7131.99,-3839.67,9.15},{1,-7131.99,-3839.67,9.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3645,kind="quest",names={enUS="Membership Card Renewal"},flags=0,spawns={[[{0,-4834.77,-1263.45,501.95},{0,-4834.77,-1263.45,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3646,kind="quest",names={enUS="Membership Card Renewal"},flags=0,spawns={[[{1,-836.96,-3729.88,19.97},{1,-836.96,-3729.88,19.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3647,kind="quest",names={enUS="Membership Card Renewal"},flags=0,spawns={[[{0,-14417.0,411.29,22.78},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3661,kind="quest",names={enUS="Favored of Elune?"},flags=0,spawns={[[{1,8707.46,988.88,14.2},{1,8707.46,988.88,14.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3681,kind="quest",names={enUS="Tome of Divinity"},flags=0,spawns={[[{0,-4601.65,-896.47,502.85},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3701,kind="quest",names={enUS="The Smoldering Ruins of Thaurissan"},flags=0,spawns={[[{0,-4861.04,-1016.93,505.8},{0,-4861.04,-1016.93,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3702,kind="quest",names={enUS="The Smoldering Ruins of Thaurissan"},flags=0,spawns={[[{0,-4861.04,-1016.93,505.8},{0,-4861.04,-1016.93,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3721,kind="quest",names={enUS="An OOX of Your Own"},flags=0,spawns={[[{0,-14417.0,411.29,22.78},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3741,kind="quest",names={enUS="Hilary's Necklace"},flags=0,spawns={[[{0,-9351.62,-2207.26,62.18},{0,-9351.52,-2205.56,62.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3761,kind="quest",names={enUS="Un'Goro Soil"},flags=0,spawns={[[{1,-1048.74,-303.95,159.11},{1,-1002.88,-291.78,159.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3762,kind="quest",names={enUS="Assisting Arch Druid Runetotem"},flags=0,spawns={[[{1,-1300.28,38.49,129.29},{1,-1048.74,-303.95,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3763,kind="quest",names={enUS="Assisting Arch Druid Staghelm"},flags=0,spawns={[[{1,10127.9,2224.79,1328.81},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3764,kind="quest",names={enUS="Un'Goro Soil"},flags=0,spawns={[[{1,10173.0,2569.92,1366.96},{1,10180.2,2605.13,1322.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3765,kind="quest",names={enUS="The Corruption Abroad"},flags=0,spawns={[[{0,-8779.0,1093.35,92.61},{1,6453.96,431.3,13.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3781,kind="quest",names={enUS="Morrowgrain Research"},flags=0,spawns={[[{1,10173.0,2569.92,1366.96},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3782,kind="quest",names={enUS="Morrowgrain Research"},flags=0,spawns={[[{1,-1048.74,-303.95,159.11},{1,-1087.89,-225.03,159.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3783,kind="quest",names={enUS="Are We There, Yeti?"},flags=0,spawns={[[{1,6752.67,-4639.33,721.84},{1,6752.67,-4639.33,721.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3784,kind="quest",names={enUS="Assisting Arch Druid Runetotem"},flags=0,spawns={[[{0,1635.4,223.33,-43.02},{1,-1048.74,-303.95,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3785,kind="quest",names={enUS="Morrowgrain Research"},flags=0,spawns={[[{1,10179.0,2563.98,1340.13},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3786,kind="quest",names={enUS="Morrowgrain Research"},flags=0,spawns={[[{1,-1087.89,-225.03,159.25},{1,-1087.89,-225.03,159.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3787,kind="quest",names={enUS="Jonespyre's Request"},flags=0,spawns={[[{0,-8969.99,779.64,95.97},{1,-4395.55,3186.61,58.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3788,kind="quest",names={enUS="Jonespyre's Request"},flags=0,spawns={[[{1,-4381.59,3289.45,13.63},{1,-4395.55,3186.61,58.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3789,kind="quest",names={enUS="Assisting Arch Druid Staghelm"},flags=0,spawns={[[{0,-8867.79,673.67,97.99},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3790,kind="quest",names={enUS="Assisting Arch Druid Staghelm"},flags=0,spawns={[[{0,-4840.67,-857.09,502.0},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3791,kind="quest",names={enUS="The Mystery of Morrowgrain"},flags=0,spawns={[[{1,-4395.55,3186.61,58.64},{1,-4395.55,3186.61,58.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3792,kind="quest",names={enUS="Morrowgrain to Feathermoon Stronghold"},flags=0,spawns={[[{1,-4395.55,3186.61,58.64},{1,-4395.55,3186.61,58.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3801,kind="quest",names={enUS="Dark Iron Legacy"},flags=0,spawns={[[{0,-7595.78,-1115.44,252.79},{0,-7595.78,-1115.44,252.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3802,kind="quest",names={enUS="Dark Iron Legacy"},flags=0,spawns={[[{0,-7595.78,-1115.44,252.79},{230,525.06,-238.9,-41.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3803,kind="quest",names={enUS="Morrowgrain to Darnassus"},flags=0,spawns={[[{1,10179.0,2563.98,1340.13},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3804,kind="quest",names={enUS="Morrowgrain to Thunder Bluff"},flags=0,spawns={[[{1,-1087.89,-225.03,159.25},{1,-1087.89,-225.03,159.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3821,kind="quest",names={enUS="Dreadmaul Rock"},flags=0,spawns={[[{0,-6686.64,-2162.67,244.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3822,kind="quest",names={enUS="Krom'Grul"},flags=0,spawns={[[{0,-6686.64,-2162.67,244.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3823,kind="quest",names={enUS="Extinguish the Firegut"},flags=0,spawns={[[{0,-8371.9,-2743.43,186.18},{0,-8371.9,-2743.43,186.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3824,kind="quest",names={enUS="Gor'tesh the Brute Lord"},flags=0,spawns={[[{0,-8371.9,-2743.43,186.18},{0,-8371.9,-2743.43,186.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3825,kind="quest",names={enUS="Ogre Head On A Stick = Party"},flags=0,spawns={[[{0,-8371.9,-2743.43,186.18},{0,-8371.9,-2743.43,186.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3841,kind="quest",names={enUS="An Orphan Looking For a Home"},flags=0,spawns={[[{1,-4481.82,858.53,74.63},{1,-6158.57,-3880.56,-58.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3842,kind="quest",names={enUS="A Short Incubation"},flags=0,spawns={[[{1,-6158.57,-3880.56,-58.83},{1,-6158.57,-3880.56,-58.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3843,kind="quest",names={enUS="The Newest Member of the Family"},flags=0,spawns={[[{1,-6158.57,-3880.56,-58.83},{0,347.08,-2119.98,104.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3844,kind="quest",names={enUS="It's a Secret to Everybody"},flags=0,spawns={[[{1,-7658.82,-1798.54,-272.08},{1,-7670.07,-1801.72,-278.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3845,kind="quest",names={enUS="It's a Secret to Everybody"},flags=0,spawns={[[{1,-6166.44,-1118.99,-213.34},{1,-7670.07,-1801.72,-278.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3861,kind="quest",names={enUS="CLUCK!"},flags=0,spawns={[[{0,-4080.96,-1256.69,146.68},{0,-4137.29,-1102.33,168.92},{0,-4117.23,-1101.1,168.95},{0,-4080.96,-1256.69,146.68},{0,-4137.29,-1102.33,168.92},{0,-4117.23,-1101.1,168.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3881,kind="quest",names={enUS="Expedition Salvation"},flags=0,spawns={[[{1,-6142.71,-1092.69,-200.19},{1,-6142.71,-1092.69,-200.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3882,kind="quest",names={enUS="Roll the Bones"},flags=0,spawns={[[{1,-6149.73,-1076.11,-198.91},{1,-6149.73,-1076.11,-198.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3883,kind="quest",names={enUS="Alien Ecology"},flags=0,spawns={[[{1,-6145.24,-1090.56,-200.2},{1,-6145.24,-1090.56,-200.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3884,kind="quest",names={enUS="Williden's Journal"},flags=1,spawns={[[{1,-6142.71,-1092.69,-200.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3901,kind="quest",names={enUS="Rattling the Rattlecages"},flags=0,spawns={[[{0,1843.32,1639.9,97.81},{0,1843.32,1639.9,97.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3902,kind="quest",names={enUS="Scavenging Deathknell"},flags=0,spawns={[[{0,1861.17,1605.02,94.92},{0,1861.17,1605.02,94.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3903,kind="quest",names={enUS="Milly Osworth"},flags=0,spawns={[[{0,-8933.54,-136.52,83.45},{0,-8850.29,-224.03,81.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3904,kind="quest",names={enUS="Milly's Harvest"},flags=0,spawns={[[{0,-8850.29,-224.03,81.78},{0,-8850.29,-224.03,81.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3905,kind="quest",names={enUS="Grape Manifest"},flags=0,spawns={[[{0,-8850.29,-224.03,81.78},{0,-8902.13,-181.65,113.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3906,kind="quest",names={enUS="Disharmony of Flame"},flags=0,spawns={[[{0,-6689.95,-2161.96,244.2},{0,-6689.95,-2161.96,244.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3907,kind="quest",names={enUS="Disharmony of Fire"},flags=0,spawns={[[{0,-6689.95,-2161.96,244.2},{0,-6689.95,-2161.96,244.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3908,kind="quest",names={enUS="It's a Secret to Everybody"},flags=2,spawns={[[{1,-6166.44,-1118.99,-213.34},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3909,kind="quest",names={enUS="The Videre Elixir"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3912,kind="quest",names={enUS="Meet at the Grave"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,-6948.18,-3939.48,31.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3913,kind="quest",names={enUS="A Grave Situation"},flags=0,spawns={[[{1,-6948.18,-3939.48,31.49},{1,-7211.86,-3931.95,8.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3914,kind="quest",names={enUS="Linken's Sword"},flags=0,spawns={[[{1,-6166.44,-1118.99,-213.34},{1,-7211.86,-3931.95,8.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3921,kind="quest",names={enUS="Wenikee Boltbucket"},flags=0,spawns={[[{1,-902.04,-3759.4,11.61},{1,858.14,-2347.64,91.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3922,kind="quest",names={enUS="Nugget Slugs"},flags=0,spawns={[[{1,858.14,-2347.64,91.92},{1,858.14,-2347.64,91.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3923,kind="quest",names={enUS="Rilli Greasygob"},flags=0,spawns={[[{1,858.14,-2347.64,91.92},{1,2045.53,-4753.81,29.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3924,kind="quest",names={enUS="Samophlange Manual"},flags=0,spawns={[[{1,2045.53,-4753.81,29.24},{1,2045.53,-4753.81,29.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3941,kind="quest",names={enUS="A Gnome's Assistance"},flags=2,spawns={[[{1,-6166.44,-1118.99,-213.34},{1,-6033.25,-1017.56,-217.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3942,kind="quest",names={enUS="Linken's Memory"},flags=0,spawns={[[{1,-6033.25,-1017.56,-217.06},{1,4008.81,-1310.94,254.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3961,kind="quest",names={enUS="Linken's Adventure"},flags=0,spawns={[[{1,-6033.25,-1017.56,-217.06},{1,-6166.44,-1118.99,-213.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3962,kind="quest",names={enUS="It's Dangerous to Go Alone"},flags=0,spawns={[[{1,-6166.44,-1118.99,-213.34},{1,-6166.44,-1118.99,-213.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3981,kind="quest",names={enUS="Commander Gor'shak"},flags=0,spawns={[[{0,-6681.06,-2227.46,278.58},{230,372.18,-178.31,-70.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=3982,kind="quest",names={enUS="What Is Going On?"},flags=0,spawns={[[{230,372.18,-178.31,-70.03},{230,372.18,-178.31,-70.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4001,kind="quest",names={enUS="What Is Going On?"},flags=0,spawns={[[{230,372.18,-178.31,-70.03},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4002,kind="quest",names={enUS="The Eastern Kingdom"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4003,kind="quest",names={enUS="The Royal Rescue"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{230,1384.64,-831.49,-87.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4004,kind="quest",names={enUS="The Princess Saved?"},flags=0,spawns={[[{230,1384.64,-831.49,-87.59},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4005,kind="quest",names={enUS="Aquementas"},flags=0,spawns={[[{1,4008.81,-1310.94,254.58},{1,-6033.25,-1017.56,-217.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4021,kind="quest",names={enUS="Counterattack!"},flags=0,spawns={[[{1,-307.14,-1971.95,96.48},{1,-307.14,-1971.95,96.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4022,kind="quest",names={enUS="A Taste of Flame"},flags=0,spawns={[[{0,-7647.31,-3051.95,131.25},{0,-7647.31,-3051.95,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4023,kind="quest",names={enUS="A Taste of Flame"},flags=0,spawns={[[{0,-7647.31,-3051.95,131.25},{0,-7647.31,-3051.95,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4024,kind="quest",names={enUS="A Taste of Flame"},flags=0,spawns={[[{0,-7647.31,-3051.95,131.25},{0,-7647.31,-3051.95,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4041,kind="quest",names={enUS="The Videre Elixir"},flags=0,spawns={[[{1,-3551.3,2305.97,62.82},{1,-3551.3,2305.97,62.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4061,kind="quest",names={enUS="The Rise of the Machines"},flags=0,spawns={[[{0,-6682.35,-2154.34,244.19},{0,-6682.35,-2154.34,244.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4062,kind="quest",names={enUS="The Rise of the Machines"},flags=0,spawns={[[{0,-6682.35,-2154.34,244.19},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4063,kind="quest",names={enUS="The Rise of the Machines"},flags=0,spawns={[[{0,-6633.66,-2724.62,243.43},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4081,kind="quest",names={enUS="KILL ON SIGHT: Dark Iron Dwarves"},flags=0,spawns={[[{0,-6677.64,-2223.66,278.63},{0,-6676.15,-2172.31,243.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4082,kind="quest",names={enUS="KILL ON SIGHT: High Ranking Dark Iron Officials"},flags=0,spawns={[[{0,-6677.64,-2223.66,278.63},{0,-6664.46,-2177.26,246.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4083,kind="quest",names={enUS="The Spectral Chalice"},flags=0,spawns={[[{230,1224.6,-244.54,-85.08},{230,1224.6,-244.54,-85.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4084,kind="quest",names={enUS="Silver Heart"},flags=0,spawns={[[{1,4008.81,-1310.94,254.58},{1,4008.81,-1310.94,254.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4101,kind="quest",names={enUS="Cleansing Felwood"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4102,kind="quest",names={enUS="Cleansing Felwood"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4103,kind="quest",names={enUS="Salve via Hunting"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4104,kind="quest",names={enUS="Salve via Mining"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4105,kind="quest",names={enUS="Salve via Gathering"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4106,kind="quest",names={enUS="Salve via Skinning"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4107,kind="quest",names={enUS="Salve via Disenchanting"},flags=0,spawns={[[{1,3804.74,-1471.87,210.39},{1,3804.74,-1471.87,210.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4108,kind="quest",names={enUS="Salve via Hunting"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4109,kind="quest",names={enUS="Salve via Mining"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4110,kind="quest",names={enUS="Salve via Gathering"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4111,kind="quest",names={enUS="Salve via Skinning"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4112,kind="quest",names={enUS="Salve via Disenchanting"},flags=0,spawns={[[{1,3946.78,-1046.39,246.12},{1,3946.78,-1046.39,246.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4113,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,6733.31,-1566.68,477.04},{1,6733.31,-1566.68,477.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4114,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,6599.87,-1266.64,448.41},{1,6599.87,-1266.64,448.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4115,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,4066.66,-1233.34,282.07},{1,4066.66,-1233.34,282.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4116,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,5133.34,-333.35,354.55},{1,5133.34,-333.35,354.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4117,kind="quest",names={enUS="Corrupted Whipper Root"},flags=0,spawns={[[{1,3866.64,-666.66,329.73},{1,3866.64,-666.66,329.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4118,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,4966.66,-666.68,295.08},{1,4966.66,-666.68,295.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4119,kind="quest",names={enUS="Corrupted Night Dragon"},flags=0,spawns={[[{1,4133.31,-700.02,283.63},{1,4133.31,-700.02,283.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4120,kind="quest",names={enUS="The Strength of Corruption"},flags=0,spawns={[[{1,-4397.66,146.92,25.6},{1,-4397.66,146.92,25.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4121,kind="quest",names={enUS="Precarious Predicament"},flags=0,spawns={[[{0,-7699.62,-1444.29,139.87},{0,-6679.48,-2225.47,278.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4122,kind="quest",names={enUS="Grark Lorkrub"},flags=0,spawns={[[{0,-6679.48,-2225.47,278.6},{0,-7699.62,-1444.29,139.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4123,kind="quest",names={enUS="The Heart of the Mountain"},flags=0,spawns={[[{0,-7497.99,-2175.15,165.61},{0,-7497.99,-2175.15,165.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4124,kind="quest",names={enUS="The Missing Courier"},flags=0,spawns={[[{1,-4505.91,3330.33,14.13},{1,-4457.71,3227.39,23.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4125,kind="quest",names={enUS="The Missing Courier"},flags=0,spawns={[[{1,-4457.71,3227.39,23.2},{1,-5376.7,2283.4,-2.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4126,kind="quest",names={enUS="Hurley Blackbreath"},flags=0,spawns={[[{0,-5596.21,-504.13,400.71},{0,-5596.21,-504.13,400.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4127,kind="quest",names={enUS="Boat Wreckage"},flags=0,spawns={[[{1,-4457.71,3227.39,23.2},{1,-5376.7,2283.4,-2.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4128,kind="quest",names={enUS="Ragnar Thunderbrew"},flags=0,spawns={[[{0,-11027.4,-3373.31,65.12},{0,-5596.21,-504.13,400.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4129,kind="quest",names={enUS="The Knife Revealed"},flags=2,spawns={[[{1,-4457.71,3227.39,23.2},{1,-4395.55,3186.61,58.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4130,kind="quest",names={enUS="Psychometric Reading"},flags=0,spawns={[[{1,-4395.55,3186.61,58.64},{1,-4457.71,3227.39,23.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4131,kind="quest",names={enUS="The Woodpaw Gnolls"},flags=0,spawns={[[{1,-4457.71,3227.39,23.2},{1,-4975.6,346.07,23.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4132,kind="quest",names={enUS="Operation: Death to Angerforge"},flags=0,spawns={[[{0,-6677.64,-2223.66,278.63},{0,-6677.64,-2223.66,278.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4133,kind="quest",names={enUS="Vivian Lagrave"},flags=0,spawns={[[{0,1442.86,392.13,-84.9},{0,-6681.58,-2151.27,244.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4134,kind="quest",names={enUS="Lost Thunderbrew Recipe"},flags=0,spawns={[[{0,-6681.58,-2151.27,244.19},{0,-6681.58,-2151.27,244.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4135,kind="quest",names={enUS="The Writhing Deep"},flags=0,spawns={[[{1,-4975.6,346.07,23.03},{1,-5318.97,433.02,13.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4136,kind="quest",names={enUS="Ribbly Screwspigot"},flags=0,spawns={[[{0,-7459.77,-2201.64,165.37},{0,-7459.77,-2201.64,165.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4141,kind="quest",names={enUS="Muigin and Larion"},flags=0,spawns={[[{1,-6204.39,-1055.46,-197.75},{1,-6204.39,-1055.46,-197.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4142,kind="quest",names={enUS="A Visit to Gregan"},flags=0,spawns={[[{1,-6204.39,-1055.46,-197.75},{1,-3551.3,2305.97,62.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4143,kind="quest",names={enUS="Haze of Evil"},flags=0,spawns={[[{1,-3551.3,2305.97,62.82},{1,-6204.39,-1055.46,-197.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4144,kind="quest",names={enUS="Bloodpetal Sprouts"},flags=0,spawns={[[{1,-6204.39,-1055.46,-197.75},{1,-6204.39,-1055.46,-197.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4145,kind="quest",names={enUS="Larion and Muigin"},flags=0,spawns={[[{1,-6181.69,-1151.78,-210.6},{1,-6181.69,-1151.78,-210.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4146,kind="quest",names={enUS="Zapper Fuel"},flags=0,spawns={[[{1,-1004.47,-3705.17,4.64},{1,-6181.69,-1151.78,-210.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4147,kind="quest",names={enUS="Marvon's Workshop"},flags=0,spawns={[[{1,-6181.69,-1151.78,-210.6},{1,-1004.47,-3705.17,4.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4148,kind="quest",names={enUS="Bloodpetal Zapper"},flags=0,spawns={[[{1,-6181.69,-1151.78,-210.6},{1,-6181.69,-1151.78,-210.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4161,kind="quest",names={enUS="Recipe of the Kaldorei"},flags=0,spawns={[[{1,9751.02,906.2,1295.6},{1,9751.02,906.2,1295.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4181,kind="quest",names={enUS="Goblin Engineering"},flags=0,spawns={[[{0,-8347.0,644.13,95.75},{1,-7131.99,-3839.67,9.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4182,kind="quest",names={enUS="Dragonkin Menace"},flags=0,spawns={[[{0,-8377.17,-2780.48,193.69},{0,-8377.17,-2780.48,193.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4183,kind="quest",names={enUS="The True Masters"},flags=0,spawns={[[{0,-8377.17,-2780.48,193.69},{0,-9218.61,-2221.8,67.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4184,kind="quest",names={enUS="The True Masters"},flags=0,spawns={[[{0,-9218.61,-2221.8,67.62},{0,-8439.98,329.39,122.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4185,kind="quest",names={enUS="The True Masters"},flags=0,spawns={[[{0,-8439.98,329.39,122.58},{0,-8439.98,329.39,122.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4186,kind="quest",names={enUS="The True Masters"},flags=0,spawns={[[{0,-8439.98,329.39,122.58},{0,-9218.61,-2221.8,67.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4201,kind="quest",names={enUS="The Love Potion"},flags=0,spawns={[[{230,874.38,-187.63,-43.62},{230,874.38,-187.63,-43.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4221,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,4866.69,-600.01,307.55},{1,4866.69,-600.01,307.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4222,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,5266.67,-333.33,325.47},{1,5266.67,-333.33,325.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4223,kind="quest",names={enUS="The True Masters"},flags=0,spawns={[[{0,-9218.61,-2221.8,67.62},{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4224,kind="quest",names={enUS="The True Masters"},flags=0,spawns={[[{0,-8378.54,-2748.94,186.72},{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4241,kind="quest",names={enUS="Marshal Windsor"},flags=0,spawns={[[{0,-8378.54,-2748.94,186.72},{230,316.34,-225.53,-77.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4242,kind="quest",names={enUS="Abandoned Hope"},flags=0,spawns={[[{230,316.34,-225.53,-77.73},{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4243,kind="quest",names={enUS="Chasing A-Me 01"},flags=0,spawns={[[{1,-6298.29,-1182.65,-269.1},{1,-6380.13,-1970.0,-257.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4244,kind="quest",names={enUS="Chasing A-Me 01"},flags=0,spawns={[[{1,-6380.13,-1970.0,-257.19},{1,-6380.13,-1970.0,-257.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4245,kind="quest",names={enUS="Chasing A-Me 01"},flags=0,spawns={[[{1,-6380.13,-1970.0,-257.19},{1,-6298.29,-1182.65,-269.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4261,kind="quest",names={enUS="Ancient Spirit"},flags=0,spawns={[[{1,2954.25,-3215.41,169.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4262,kind="quest",names={enUS="Overmaster Pyron"},flags=0,spawns={[[{0,-8398.89,-2768.59,194.88},{0,-8398.89,-2768.59,194.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4263,kind="quest",names={enUS="Incendius!"},flags=0,spawns={[[{0,-8398.89,-2768.59,194.88},{0,-8398.89,-2768.59,194.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4264,kind="quest",names={enUS="A Crumpled Up Note"},flags=1,spawns={[[{230,316.34,-225.53,-77.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4265,kind="quest",names={enUS="Freed from the Hive"},flags=0,spawns={[[{1,-4457.71,3227.39,23.2},{1,-5318.97,433.02,13.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4266,kind="quest",names={enUS="A Hero's Welcome"},flags=0,spawns={[[{1,-4457.71,3227.39,23.2},{1,-4505.82,3337.48,14.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4267,kind="quest",names={enUS="Rise of the Silithid"},flags=0,spawns={[[{1,-4505.82,3337.48,14.12},{1,9634.06,2495.63,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4281,kind="quest",names={enUS="Thalanaar Delivery"},flags=1,spawns={[[{1,-4524.3,-788.13,-41.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4282,kind="quest",names={enUS="A Shred of Hope"},flags=0,spawns={[[{230,316.34,-225.53,-77.73},{230,316.34,-225.53,-77.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4283,kind="quest",names={enUS="FIFTY! YEP!"},flags=0,spawns={[[{0,-8371.9,-2743.43,186.18},{0,-8371.9,-2743.43,186.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4284,kind="quest",names={enUS="Crystals of Power"},flags=0,spawns={[[{1,-6033.25,-1017.56,-217.06},{1,-6033.25,-1017.56,-217.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4285,kind="quest",names={enUS="The Northern Pylon"},flags=0,spawns={[[{1,-6033.25,-1017.56,-217.06},{1,-6033.25,-1017.56,-217.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4286,kind="quest",names={enUS="The Good Stuff"},flags=0,spawns={[[{0,-8371.9,-2743.43,186.18},{0,-8371.9,-2743.43,186.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4287,kind="quest",names={enUS="The Eastern Pylon"},flags=0,spawns={[[{1,-6033.25,-1017.56,-217.06},{1,-6033.25,-1017.56,-217.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4288,kind="quest",names={enUS="The Western Pylon"},flags=0,spawns={[[{1,-6033.25,-1017.56,-217.06},{1,-6033.25,-1017.56,-217.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4289,kind="quest",names={enUS="The Apes of Un'Goro"},flags=0,spawns={[[{1,-7840.34,-2117.32,-254.27},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4290,kind="quest",names={enUS="The Fare of Lar'korwi"},flags=0,spawns={[[{1,-7840.34,-2117.32,-254.27},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4291,kind="quest",names={enUS="The Scent of Lar'korwi"},flags=0,spawns={[[{1,-7840.34,-2117.32,-254.27},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4292,kind="quest",names={enUS="The Bait for Lar'korwi"},flags=0,spawns={[[{1,-7840.34,-2117.32,-254.27},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4293,kind="quest",names={enUS="A Sample of Slime..."},flags=0,spawns={[[{0,1408.45,417.94,-84.88},{0,1408.45,417.94,-84.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4294,kind="quest",names={enUS="... and a Batch of Ooze"},flags=0,spawns={[[{0,1408.45,417.94,-84.88},{0,1408.45,417.94,-84.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4295,kind="quest",names={enUS="Rocknot's Ale"},flags=0,spawns={[[{230,891.2,-197.92,-43.62},{230,891.2,-197.92,-43.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4296,kind="quest",names={enUS="Tablet of the Seven"},flags=0,spawns={[[{0,-7497.99,-2175.15,165.61},{0,-7497.99,-2175.15,165.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4297,kind="quest",names={enUS="Food for Baby"},flags=0,spawns={[[{0,347.08,-2119.98,104.7},{0,347.08,-2119.98,104.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4298,kind="quest",names={enUS="Becoming a Parent"},flags=0,spawns={[[{0,347.08,-2119.98,104.7},{0,347.08,-2119.98,104.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4300,kind="quest",names={enUS="Bone-Bladed Weapons"},flags=0,spawns={[[{1,1955.1,-4459.36,54.78},{1,1955.1,-4459.36,54.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4301,kind="quest",names={enUS="The Mighty U'cha"},flags=0,spawns={[[{1,-7840.34,-2117.32,-254.27},{1,-7840.34,-2117.32,-254.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4321,kind="quest",names={enUS="Making Sense of It"},flags=2,spawns={[[{1,-6033.25,-1017.56,-217.06},{1,-6033.25,-1017.56,-217.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4322,kind="quest",names={enUS="Jail Break!"},flags=0,spawns={[[{230,316.34,-225.53,-77.73},{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4324,kind="quest",names={enUS="Yuka Screwspigot"},flags=0,spawns={[[{1,-6979.65,-4844.17,8.12},{0,-7459.77,-2201.64,165.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4341,kind="quest",names={enUS="Kharan Mighthammer"},flags=0,spawns={[[{0,-4865.73,-1022.67,505.8},{230,418.04,-210.35,-64.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4342,kind="quest",names={enUS="Kharan's Tale"},flags=0,spawns={[[{230,418.04,-210.35,-64.99},{230,418.04,-210.35,-64.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4343,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,6292.07,-588.73,467.67},{1,6292.07,-588.73,467.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4361,kind="quest",names={enUS="The Bearer of Bad News"},flags=0,spawns={[[{230,418.04,-210.35,-64.99},{0,-4865.73,-1022.67,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4362,kind="quest",names={enUS="The Fate of the Kingdom"},flags=0,spawns={[[{0,-4865.73,-1022.67,505.8},{230,1384.64,-831.49,-87.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4363,kind="quest",names={enUS="The Princess's Surprise"},flags=0,spawns={[[{230,1384.64,-831.49,-87.59},{0,-4865.73,-1022.67,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4381,kind="quest",names={enUS="Crystal Restore"},flags=0,spawns={[[{1,-6276.06,-1557.95,-231.97},{1,-6276.06,-1557.95,-231.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4382,kind="quest",names={enUS="Crystal Force"},flags=0,spawns={[[{1,-7199.53,-2321.68,-227.07},{1,-7199.53,-2321.68,-227.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4383,kind="quest",names={enUS="Crystal Ward"},flags=0,spawns={[[{1,-7426.64,-349.64,-233.86},{1,-7426.64,-349.64,-233.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4384,kind="quest",names={enUS="Crystal Yield"},flags=0,spawns={[[{1,-7426.64,-349.64,-233.86},{1,-7426.64,-349.64,-233.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4385,kind="quest",names={enUS="Crystal Charge"},flags=0,spawns={[[{1,-6276.06,-1557.95,-231.97},{1,-6276.06,-1557.95,-231.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4386,kind="quest",names={enUS="Crystal Spire"},flags=0,spawns={[[{1,-7199.53,-2321.68,-227.07},{1,-7199.53,-2321.68,-227.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4401,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,5433.33,-666.65,348.09},{1,5433.33,-666.65,348.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4402,kind="quest",names={enUS="Galgar's Cactus Apple Surprise"},flags=0,spawns={[[{1,-561.63,-4221.8,41.67},{1,-561.63,-4221.8,41.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4403,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,6433.33,-966.66,422.41},{1,6433.33,-966.66,422.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4421,kind="quest",names={enUS="The Corruption of the Jadefire"},flags=0,spawns={[[{1,4008.81,-1310.94,254.58},{1,4008.81,-1310.94,254.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4441,kind="quest",names={enUS="Felbound Ancients"},flags=2,spawns={[[{1,4008.81,-1310.94,254.58},{1,4008.81,-1310.94,254.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4442,kind="quest",names={enUS="Purified!"},flags=0,spawns={[[{1,4008.81,-1310.94,254.58},{1,4008.81,-1310.94,254.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4443,kind="quest",names={enUS="Corrupted Whipper Root"},flags=0,spawns={[[{1,6433.25,-1266.62,383.21},{1,6433.25,-1266.62,383.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4444,kind="quest",names={enUS="Corrupted Whipper Root"},flags=0,spawns={[[{1,6666.67,-1200.0,471.33},{1,6666.67,-1200.0,471.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4445,kind="quest",names={enUS="Corrupted Whipper Root"},flags=0,spawns={[[{1,6400.0,-699.99,477.42},{1,6400.0,-699.99,477.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4446,kind="quest",names={enUS="Corrupted Whipper Root"},flags=0,spawns={[[{1,5333.33,-833.33,342.73},{1,5333.33,-833.33,342.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4447,kind="quest",names={enUS="Corrupted Night Dragon"},flags=0,spawns={[[{1,5966.68,-1266.65,381.83},{1,5966.68,-1266.65,381.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4448,kind="quest",names={enUS="Corrupted Night Dragon"},flags=0,spawns={[[{1,6599.99,-800.01,479.25},{1,6599.99,-800.01,479.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4449,kind="quest",names={enUS="Caught!"},flags=0,spawns={[[{0,-7024.78,-1786.5,265.83},{0,-7024.78,-1786.5,265.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4450,kind="quest",names={enUS="Ledger from Tanaris"},flags=0,spawns={[[{1,-7200.43,-3769.82,8.76},{0,-7024.78,-1786.5,265.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4451,kind="quest",names={enUS="The Key to Freedom"},flags=1,spawns={[[{0,-7024.78,-1786.5,265.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4461,kind="quest",names={enUS="Corrupted Whipper Root"},flags=0,spawns={[[{1,4824.34,-316.8,358.79},{1,4824.34,-316.8,358.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4462,kind="quest",names={enUS="Corrupted Night Dragon"},flags=0,spawns={[[{1,4874.41,-377.05,351.31},{1,4874.41,-377.05,351.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4463,kind="quest",names={enUS="Libram of Rumination"},flags=0,spawns={[[{0,-7491.63,-2170.43,165.39},{0,-7491.63,-2170.43,165.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4464,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,4233.32,-1133.32,322.63},{1,4233.32,-1133.32,322.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4465,kind="quest",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,3866.65,-1000.02,244.2},{1,3866.65,-1000.02,244.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4466,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,4757.87,-460.49,337.84},{1,4757.87,-460.49,337.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4467,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,5533.32,-933.35,376.88},{1,5533.32,-933.35,376.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4481,kind="quest",names={enUS="Libram of Constitution"},flags=0,spawns={[[{0,-7491.63,-2170.43,165.39},{0,-7491.63,-2170.43,165.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4482,kind="quest",names={enUS="Libram of Tenacity"},flags=0,spawns={[[{0,-7491.63,-2170.43,165.39},{0,-7491.63,-2170.43,165.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4483,kind="quest",names={enUS="Libram of Resilience"},flags=0,spawns={[[{0,-7491.63,-2170.43,165.39},{0,-7491.63,-2170.43,165.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4484,kind="quest",names={enUS="Libram of Voracity"},flags=0,spawns={[[{0,-7491.63,-2170.43,165.39},{0,-7491.63,-2170.43,165.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4485,kind="quest",names={enUS="The Tome of Nobility"},flags=0,spawns={[[{0,-8573.13,861.07,106.6},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4486,kind="quest",names={enUS="The Tome of Nobility"},flags=0,spawns={[[{0,-4601.65,-896.47,502.85},{0,-8545.84,845.8,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4487,kind="quest",names={enUS="Summon Felsteed"},flags=0,spawns={[[{0,-4599.08,-1111.67,505.02},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4488,kind="quest",names={enUS="Summon Felsteed"},flags=0,spawns={[[{0,-8980.0,1041.09,101.49},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4489,kind="quest",names={enUS="Summon Felsteed"},flags=0,spawns={[[{0,1775.98,46.13,-61.41},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4490,kind="quest",names={enUS="Summon Felsteed"},flags=0,spawns={[[{1,-785.91,-3723.26,40.52},{1,-785.91,-3723.26,40.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4491,kind="quest",names={enUS="A Little Help From My Friends"},flags=0,spawns={[[{1,-7196.18,-1387.11,-231.45},{1,-6176.27,-1080.49,-203.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4492,kind="quest",names={enUS="Lost!"},flags=0,spawns={[[{1,-6176.27,-1080.49,-203.81},{1,-7196.18,-1387.11,-231.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4493,kind="quest",names={enUS="March of the Silithid"},flags=2,spawns={[[{1,9634.06,2495.63,1354.89},{1,-7115.3,-3729.93,8.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4494,kind="quest",names={enUS="March of the Silithid"},flags=2,spawns={[[{1,1837.27,-4469.65,47.52},{1,-7115.3,-3729.93,8.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4495,kind="quest",names={enUS="A Good Friend"},flags=0,spawns={[[{1,10407.2,713.79,1321.7},{1,10711.6,1034.91,1347.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4496,kind="quest",names={enUS="Bungle in the Jungle"},flags=2,spawns={[[{1,-7115.3,-3729.93,8.86},{1,-7115.3,-3729.93,8.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4501,kind="quest",names={enUS="Beware of Pterrordax"},flags=0,spawns={[[{1,-6176.27,-1080.49,-203.81},{1,-6174.8,-1077.27,-202.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4502,kind="quest",names={enUS="Volcanic Activity"},flags=0,spawns={[[{1,-1004.47,-3705.17,4.64},{1,-1004.47,-3705.17,4.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4503,kind="quest",names={enUS="Shizzle's Flyer"},flags=0,spawns={[[{1,-6252.45,-1103.26,-218.34},{1,-6252.45,-1103.26,-218.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4504,kind="quest",names={enUS="Super Sticky"},flags=0,spawns={[[{1,-7105.84,-3776.83,8.79},{1,-7105.84,-3776.83,8.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4505,kind="quest",names={enUS="Well of Corruption"},flags=2,spawns={[[{1,5126.82,-325.13,358.93},{1,5126.82,-325.13,358.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4506,kind="quest",names={enUS="Corrupted Sabers"},flags=0,spawns={[[{1,5126.82,-325.13,358.93},{1,5126.82,-325.13,358.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4507,kind="quest",names={enUS="Pawn Captures Queen"},flags=0,spawns={[[{1,-7115.3,-3729.93,8.86},{1,-7115.3,-3729.93,8.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4508,kind="quest",names={enUS="Calm Before the Storm"},flags=0,spawns={[[{1,-7115.3,-3729.93,8.86},{1,9634.06,2495.63,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4509,kind="quest",names={enUS="Calm Before the Storm"},flags=0,spawns={[[{1,-7115.3,-3729.93,8.86},{1,1837.27,-4469.65,47.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4510,kind="quest",names={enUS="Calm Before the Storm"},flags=0,spawns={[[{1,9634.06,2495.63,1354.89},{1,9938.84,2521.53,1317.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4511,kind="quest",names={enUS="Calm Before the Storm"},flags=0,spawns={[[{1,1837.27,-4469.65,47.52},{1,1627.32,-4376.07,11.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4512,kind="quest",names={enUS="A Little Slime Goes a Long Way"},flags=2,spawns={[[{0,-4692.6,-1312.64,503.38},{0,-4692.6,-1312.64,503.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4513,kind="quest",names={enUS="A Little Slime Goes a Long Way"},flags=0,spawns={[[{0,-4692.6,-1312.64,503.38},{0,-4692.6,-1312.64,503.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4521,kind="quest",names={enUS="Wild Guardians"},flags=0,spawns={[[{1,5109.6,-355.18,357.2},{1,5109.6,-355.18,357.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4542,kind="quest",names={enUS="Message to Freewind Post"},flags=0,spawns={[[{1,-4617.0,-1851.97,86.15},{1,-5454.95,-2442.79,90.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4561,kind="quest",names={enUS="Testing for Impurities - Un'Goro Crater"},flags=0,spawns={[[{0,-4695.79,-1312.3,503.96},{0,1407.04,415.23,-83.89},{0,-4695.79,-1312.3,503.96},{0,1407.04,415.23,-83.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4581,kind="quest",names={enUS="Kayneth Stillwind"},flags=0,spawns={[[{1,2795.75,-299.37,107.18},{1,2954.25,-3215.41,169.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4601,kind="quest",names={enUS="The Sparklematic 5200!"},flags=0,spawns={[[{90,-550.03,206.15,-193.72},{90,-550.03,206.15,-193.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4602,kind="quest",names={enUS="The Sparklematic 5200!"},flags=0,spawns={[[{90,-496.93,185.13,-193.71},{90,-496.93,185.13,-193.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4603,kind="quest",names={enUS="More Sparklematic Action"},flags=0,spawns={[[{90,-550.03,206.15,-193.72},{90,-550.03,206.15,-193.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4604,kind="quest",names={enUS="More Sparklematic Action"},flags=0,spawns={[[{90,-496.93,185.13,-193.71},{90,-496.93,185.13,-193.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4605,kind="quest",names={enUS="The Sparklematic 5200!"},flags=0,spawns={[[{90,-550.03,206.15,-193.72},{90,-550.03,206.15,-193.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4606,kind="quest",names={enUS="The Sparklematic 5200!"},flags=0,spawns={[[{90,-496.93,185.13,-193.71},{90,-496.93,185.13,-193.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4621,kind="quest",names={enUS="Avast Ye, Admiral!"},flags=2,spawns={[[{0,-15024.5,269.35,7.52},{0,-15024.5,269.35,7.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4641,kind="quest",names={enUS="Your Place In The World"},flags=0,spawns={[[{1,-607.43,-4251.33,39.04},{1,-600.13,-4186.19,41.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4642,kind="quest",names={enUS="Melding of Influences"},flags=0,spawns={[[{0,1408.45,417.94,-84.88},{0,1408.45,417.94,-84.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4661,kind="quest",names={enUS="Testing for Corruption - Felwood"},flags=0,spawns={[[{0,-4695.56,-1311.49,503.96},{0,1407.62,414.14,-83.78},{0,-4695.56,-1311.49,503.96},{0,1407.62,414.14,-83.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4681,kind="quest",names={enUS="Washed Ashore"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,6342.4,543.0,16.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4701,kind="quest",names={enUS="Put Her Down"},flags=0,spawns={[[{0,-8377.17,-2780.48,193.69},{0,-8377.17,-2780.48,193.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4721,kind="quest",names={enUS="Wild Guardians"},flags=0,spawns={[[{1,5109.6,-355.18,357.2},{1,5109.6,-355.18,357.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4722,kind="quest",names={enUS="Beached Sea Turtle"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,5618.26,512.22,3.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4723,kind="quest",names={enUS="Beached Sea Creature"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,6956.49,195.47,0.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4724,kind="quest",names={enUS="The Pack Mistress"},flags=0,spawns={[[{0,-6681.06,-2227.46,278.58},{0,-6681.06,-2227.46,278.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4725,kind="quest",names={enUS="Beached Sea Turtle"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,7433.73,47.27,2.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4726,kind="quest",names={enUS="Broodling Essence"},flags=0,spawns={[[{0,-7499.82,-2177.6,165.76},{0,-7499.82,-2177.6,165.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4727,kind="quest",names={enUS="Beached Sea Turtle"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,7543.85,-537.26,0.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4728,kind="quest",names={enUS="Beached Sea Creature"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,5238.3,583.05,0.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4729,kind="quest",names={enUS="Kibler's Exotic Pets"},flags=0,spawns={[[{0,-7459.08,-2196.61,165.11},{0,-7459.08,-2196.61,165.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4730,kind="quest",names={enUS="Beached Sea Creature"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,4805.52,800.45,0.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4731,kind="quest",names={enUS="Beached Sea Turtle"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,4679.33,866.99,1.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4732,kind="quest",names={enUS="Beached Sea Turtle"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,4595.65,896.41,2.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4733,kind="quest",names={enUS="Beached Sea Creature"},flags=0,spawns={[[{1,6342.4,543.0,16.07},{1,4515.08,894.14,4.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4734,kind="quest",names={enUS="Egg Freezing"},flags=0,spawns={[[{0,-7499.82,-2177.6,165.76},{0,-7499.82,-2177.6,165.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4735,kind="quest",names={enUS="Egg Collection"},flags=0,spawns={[[{0,-7499.82,-2177.6,165.76},{0,-7499.82,-2177.6,165.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4736,kind="quest",names={enUS="In Search of Menara Voidrender"},flags=0,spawns={[[{0,-4599.08,-1111.67,505.02},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4737,kind="quest",names={enUS="In Search of Menara Voidrender"},flags=0,spawns={[[{1,1848.96,-4360.43,-14.8},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4738,kind="quest",names={enUS="In Search of Menara Voidrender"},flags=0,spawns={[[{0,-8980.0,1041.09,101.49},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4739,kind="quest",names={enUS="In Search of Menara Voidrender"},flags=0,spawns={[[{0,1775.98,46.13,-61.41},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4740,kind="quest",names={enUS="WANTED: Murkdeep!"},flags=0,spawns={[[{1,6437.92,472.23,7.85},{1,6402.21,503.89,8.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4741,kind="quest",names={enUS="Wild Guardians"},flags=0,spawns={[[{1,5109.6,-355.18,357.2},{1,5109.6,-355.18,357.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4761,kind="quest",names={enUS="Thundris Windweaver"},flags=0,spawns={[[{1,6434.59,362.81,14.02},{1,6580.97,492.29,8.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4762,kind="quest",names={enUS="The Cliffspring River"},flags=0,spawns={[[{1,6580.97,492.29,8.32},{1,6580.97,492.29,8.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4763,kind="quest",names={enUS="The Blackwood Corrupted"},flags=0,spawns={[[{1,6580.97,492.29,8.32},{1,6580.97,492.29,8.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4764,kind="quest",names={enUS="Doomrigger's Clasp"},flags=0,spawns={[[{0,-8380.58,-2751.88,187.12},{0,-8380.58,-2751.88,187.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4765,kind="quest",names={enUS="Delivery to Ridgewell"},flags=0,spawns={[[{0,-8380.58,-2751.88,187.12},{0,-8549.9,386.12,108.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4766,kind="quest",names={enUS="Mayara Brightwing"},flags=0,spawns={[[{0,-8549.9,386.12,108.47},{0,-8380.58,-2751.88,187.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4767,kind="quest",names={enUS="Wind Rider"},flags=0,spawns={[[{1,-5401.73,-2410.17,89.28},{1,-5401.73,-2410.17,89.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4768,kind="quest",names={enUS="The Darkstone Tablet"},flags=0,spawns={[[{0,-6681.58,-2151.27,244.19},{0,-6681.58,-2151.27,244.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4769,kind="quest",names={enUS="Vivian Lagrave and the Darkstone Tablet"},flags=0,spawns={[[{0,1442.86,392.13,-84.9},{0,-6681.58,-2151.27,244.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4770,kind="quest",names={enUS="Homeward Bound"},flags=0,spawns={[[{1,-5156.69,-1220.49,48.79},{1,-4915.57,-1381.18,-52.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4771,kind="quest",names={enUS="Dawn's Gambit"},flags=0,spawns={[[{0,2260.14,-5338.98,86.84},{0,2260.14,-5338.98,86.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4781,kind="quest",names={enUS="Components for the Enchanted Gold Bloodrobe"},flags=0,spawns={[[{1,-782.55,-3711.31,41.36},{0,-14439.6,388.91,32.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4782,kind="quest",names={enUS="Components for the Enchanted Gold Bloodrobe"},flags=0,spawns={[[{0,-14439.6,388.91,32.4},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4783,kind="quest",names={enUS="Components for the Enchanted Gold Bloodrobe"},flags=0,spawns={[[{1,-782.55,-3711.31,41.36},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4784,kind="quest",names={enUS="Components for the Enchanted Gold Bloodrobe"},flags=0,spawns={[[{1,-782.55,-3711.31,41.36},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4785,kind="quest",names={enUS="Fine Gold Thread"},flags=0,spawns={[[{0,-14439.6,388.91,32.4},{0,-14439.6,388.91,32.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4786,kind="quest",names={enUS="The Completed Robe"},flags=2,spawns={[[{1,-782.55,-3711.31,41.36},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4787,kind="quest",names={enUS="The Ancient Egg"},flags=0,spawns={[[{1,-6903.4,-4840.94,8.46},{1,-6903.4,-4840.94,8.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4788,kind="quest",names={enUS="The Final Tablets"},flags=0,spawns={[[{1,-6980.38,-4834.05,7.85},{1,-6980.38,-4834.05,7.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4801,kind="quest",names={enUS="Frostsaber E'ko"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4802,kind="quest",names={enUS="Winterfall E'ko"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4803,kind="quest",names={enUS="Shardtooth E'ko"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4804,kind="quest",names={enUS="Chillwind E'ko"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4805,kind="quest",names={enUS="Ice Thistle E'ko"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4806,kind="quest",names={enUS="Frostmaul E'ko"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4807,kind="quest",names={enUS="Wildkin E'ko"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4808,kind="quest",names={enUS="Felnok Steelspring"},flags=0,spawns={[[{0,-7499.82,-2177.6,165.76},{1,6705.58,-4692.07,721.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4809,kind="quest",names={enUS="Chillwind Horns"},flags=0,spawns={[[{1,6705.58,-4692.07,721.27},{1,6705.58,-4692.07,721.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4810,kind="quest",names={enUS="Return to Tinkee"},flags=0,spawns={[[{1,6705.58,-4692.07,721.27},{0,-7499.82,-2177.6,165.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4811,kind="quest",names={enUS="The Red Crystal"},flags=0,spawns={[[{1,6437.92,472.23,7.85},{1,6437.92,472.23,7.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4812,kind="quest",names={enUS="As Water Cascades"},flags=0,spawns={[[{1,6437.92,472.23,7.85},{1,6207.82,-157.76,80.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4813,kind="quest",names={enUS="The Fragments Within"},flags=0,spawns={[[{1,6437.92,472.23,7.85},{1,6207.82,-157.76,80.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4821,kind="quest",names={enUS="Alien Egg"},flags=0,spawns={[[{1,-5441.8,-2397.47,89.32},{1,-5441.8,-2397.47,89.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4841,kind="quest",names={enUS="Pacify the Centaur"},flags=0,spawns={[[{1,-5454.95,-2442.79,90.02},{1,-5454.95,-2442.79,90.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4842,kind="quest",names={enUS="Strange Sources"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4861,kind="quest",names={enUS="Enraged Wildkin"},flags=0,spawns={[[{1,7093.02,-4018.56,744.89},{1,5703.49,-4504.99,762.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4862,kind="quest",names={enUS="En-Ay-Es-Tee-Why"},flags=0,spawns={[[{0,-7459.08,-2196.61,165.11},{0,-7459.08,-2196.61,165.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4863,kind="quest",names={enUS="Enraged Wildkin"},flags=0,spawns={[[{1,5703.49,-4504.99,762.93},{1,5661.34,-4679.21,775.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4864,kind="quest",names={enUS="Enraged Wildkin"},flags=0,spawns={[[{1,7093.02,-4018.56,744.89},{1,5661.34,-4679.21,775.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4865,kind="quest",names={enUS="Serpent Wild"},flags=0,spawns={[[{1,-5441.8,-2397.47,89.32},{1,-4915.57,-1381.18,-52.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4866,kind="quest",names={enUS="Mother's Milk"},flags=0,spawns={[[{0,-7495.02,-2170.95,165.54},{0,-7495.02,-2170.95,165.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4867,kind="quest",names={enUS="Urok Doomhowl"},flags=0,spawns={[[{229,44.5,-372.65,48.79},{229,44.5,-372.65,48.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4881,kind="quest",names={enUS="Assassination Plot"},flags=1,spawns={[[{1,-4907.21,-1368.4,-52.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4882,kind="quest",names={enUS="Guarding Secrets"},flags=1,spawns={[[{1,5109.6,-355.18,357.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4883,kind="quest",names={enUS="Guarding Secrets"},flags=0,spawns={[[{1,5109.6,-355.18,357.2},{1,-1069.95,-272.89,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4901,kind="quest",names={enUS="Guardians of the Altar"},flags=0,spawns={[[{1,5717.89,-4794.96,778.15},{1,8707.46,988.88,14.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4902,kind="quest",names={enUS="Wildkin of Elune"},flags=0,spawns={[[{1,8707.46,988.88,14.2},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4903,kind="quest",names={enUS="Warlord's Command"},flags=1,spawns={[[{0,-6677.64,-2223.66,278.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4904,kind="quest",names={enUS="Free at Last"},flags=0,spawns={[[{1,-4742.52,-2103.0,83.71},{1,-5480.67,-2456.03,89.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4906,kind="quest",names={enUS="Further Corruption"},flags=0,spawns={[[{1,4008.81,-1310.94,254.58},{1,4008.81,-1310.94,254.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4907,kind="quest",names={enUS="Tinkee Steamboil"},flags=0,spawns={[[{1,6705.58,-4692.07,721.27},{0,-7499.82,-2177.6,165.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4921,kind="quest",names={enUS="Lost in Battle"},flags=0,spawns={[[{1,-520.98,-2641.41,95.87},{1,-520.98,-2641.41,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4941,kind="quest",names={enUS="Eitrigg's Wisdom"},flags=0,spawns={[[{0,-6677.64,-2223.66,278.63},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4961,kind="quest",names={enUS="Cleansing of the Orb of Orahil"},flags=2,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-4031.56,-3392.97,39.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4962,kind="quest",names={enUS="Shard of a Felhound"},flags=0,spawns={[[{1,-772.74,-3724.86,42.57},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4963,kind="quest",names={enUS="Shard of an Infernal"},flags=0,spawns={[[{1,-767.66,-3716.64,42.46},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4964,kind="quest",names={enUS="The Completed Orb of Dar'Orahil"},flags=2,spawns={[[{1,-782.55,-3711.31,41.36},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4965,kind="quest",names={enUS="Knowledge of the Orb of Orahil"},flags=0,spawns={[[{0,-4599.08,-1111.67,505.02},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4966,kind="quest",names={enUS="Protect Kanati Greycloud"},flags=0,spawns={[[{1,-4907.21,-1368.4,-52.53},{1,-4907.21,-1368.4,-52.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4967,kind="quest",names={enUS="Knowledge of the Orb of Orahil"},flags=0,spawns={[[{1,1848.96,-4360.43,-14.8},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4968,kind="quest",names={enUS="Knowledge of the Orb of Orahil"},flags=0,spawns={[[{0,-8980.0,1041.09,101.49},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4969,kind="quest",names={enUS="Knowledge of the Orb of Orahil"},flags=0,spawns={[[{0,1775.98,46.13,-61.41},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4970,kind="quest",names={enUS="Frostsaber Provisions"},flags=0,spawns={[[{1,8067.48,-3862.44,763.09},{1,8067.48,-3862.44,763.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4971,kind="quest",names={enUS="A Matter of Time"},flags=0,spawns={[[{0,1452.81,-1279.91,68.61},{0,1452.81,-1279.91,68.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4972,kind="quest",names={enUS="Counting Out Time"},flags=0,spawns={[[{0,1452.81,-1279.91,68.61},{0,1452.81,-1279.91,68.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4973,kind="quest",names={enUS="Counting Out Time"},flags=0,spawns={[[{0,1452.81,-1279.91,68.61},{0,1452.81,-1279.91,68.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4974,kind="quest",names={enUS="For The Horde!"},flags=0,spawns={[[{1,1920.07,-4125.69,43.0},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4975,kind="quest",names={enUS="The Completed Orb of Noh'Orahil"},flags=2,spawns={[[{1,-782.55,-3711.31,41.36},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4976,kind="quest",names={enUS="Returning the Cleansed Orb"},flags=0,spawns={[[{1,-4031.56,-3392.97,39.0},{1,-782.55,-3711.31,41.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4981,kind="quest",names={enUS="Operative Bijou"},flags=0,spawns={[[{0,-6679.48,-2225.47,278.6},{229,-11.28,-551.12,16.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4982,kind="quest",names={enUS="Bijou's Belongings"},flags=0,spawns={[[{229,-11.28,-551.12,16.22},{229,-11.28,-551.12,16.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4983,kind="quest",names={enUS="Bijou's Reconnaissance Report"},flags=0,spawns={[[{229,-11.28,-551.12,16.22},{0,-6679.48,-2225.47,278.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4984,kind="quest",names={enUS="The Wildlife Suffers Too"},flags=0,spawns={[[{0,1513.06,-1893.84,60.6},{0,1513.06,-1893.84,60.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4985,kind="quest",names={enUS="The Wildlife Suffers Too"},flags=0,spawns={[[{0,1513.06,-1893.84,60.6},{0,1513.06,-1893.84,60.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4986,kind="quest",names={enUS="Glyphed Oaken Branch"},flags=0,spawns={[[{0,1513.06,-1893.84,60.6},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=4987,kind="quest",names={enUS="Glyphed Oaken Branch"},flags=0,spawns={[[{0,1513.06,-1893.84,60.6},{1,-1069.95,-272.89,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5001,kind="quest",names={enUS="Bijou's Belongings"},flags=0,spawns={[[{229,-11.28,-551.12,16.22},{229,-11.28,-551.12,16.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5002,kind="quest",names={enUS="Message to Maxwell"},flags=0,spawns={[[{229,-11.28,-551.12,16.22},{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5021,kind="quest",names={enUS="Better Late Than Never"},flags=0,spawns={[[{0,1817.14,-1234.57,65.19},{0,1783.06,-1248.57,59.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5022,kind="quest",names={enUS="Better Late Than Never"},flags=0,spawns={[[{0,-8552.63,729.49,108.85},{0,1783.06,-1248.57,59.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5023,kind="quest",names={enUS="Better Late Than Never"},flags=0,spawns={[[{0,1601.69,203.62,-55.26},{0,1783.06,-1248.57,59.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5041,kind="quest",names={enUS="Supplies for the Crossroads"},flags=0,spawns={[[{1,-473.2,-2595.7,103.81},{1,-473.2,-2595.7,103.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5042,kind="quest",names={enUS="Agamaggan's Strength"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5043,kind="quest",names={enUS="Agamaggan's Agility"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5044,kind="quest",names={enUS="Wisdom of Agamaggan"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5045,kind="quest",names={enUS="Rising Spirit"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5046,kind="quest",names={enUS="Razorhide"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5047,kind="quest",names={enUS="Finkle Einhorn, At Your Service!"},flags=0,spawns={[[{1,6697.55,-4647.11,721.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5048,kind="quest",names={enUS="Good Natured Emma"},flags=0,spawns={[[{0,-8552.63,729.49,108.85},{0,-8656.45,676.94,108.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5049,kind="quest",names={enUS="The Jeremiah Blues"},flags=0,spawns={[[{0,1601.69,203.62,-55.26},{0,1595.27,224.66,-62.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5050,kind="quest",names={enUS="Good Luck Charm"},flags=0,spawns={[[{0,-8656.45,676.94,108.14},{0,1595.27,224.66,-62.02},{0,1817.14,-1234.57,65.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5051,kind="quest",names={enUS="Two Halves Become One"},flags=0,spawns={[[{0,1817.14,-1234.57,65.19},{0,1817.14,-1234.57,65.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5052,kind="quest",names={enUS="Blood Shards of Agamaggan"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5054,kind="quest",names={enUS="Ursius of the Shardtooth"},flags=0,spawns={[[{1,6716.85,-4713.84,721.7},{1,6716.85,-4713.84,721.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5055,kind="quest",names={enUS="Brumeran of the Chillwind"},flags=0,spawns={[[{1,6716.85,-4713.84,721.7},{1,6716.85,-4713.84,721.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5056,kind="quest",names={enUS="Shy-Rotam"},flags=0,spawns={[[{1,6716.85,-4713.84,721.7},{1,6716.85,-4713.84,721.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5057,kind="quest",names={enUS="Past Endeavors"},flags=0,spawns={[[{1,6716.85,-4713.84,721.7},{1,6716.85,-4713.84,721.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5058,kind="quest",names={enUS="Mrs. Dalson's Diary"},flags=0,spawns={[[{0,1914.1,-1638.53,60.39},{0,1914.1,-1638.53,60.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5059,kind="quest",names={enUS="Locked Away"},flags=0,spawns={[[{0,1943.25,-1652.02,59.46},{0,1943.25,-1652.02,59.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5060,kind="quest",names={enUS="Locked Away"},flags=0,spawns={[[{0,1944.04,-1619.52,65.82},{0,1944.04,-1619.52,65.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5061,kind="quest",names={enUS="Aquatic Form"},flags=0,spawns={[[{1,8020.0,-2678.74,524.53},{1,10179.0,2563.98,1340.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5062,kind="quest",names={enUS="Sacred Fire"},flags=0,spawns={[[{1,-4915.57,-1381.18,-52.6},{1,-1065.08,-212.4,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5063,kind="quest",names={enUS="Cap of the Scarlet Savant"},flags=0,spawns={[[{1,6697.55,-4647.11,721.09},{1,6696.57,-4648.01,721.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5064,kind="quest",names={enUS="Grimtotem Spying"},flags=0,spawns={[[{1,-5454.95,-2442.79,90.02},{1,-5454.95,-2442.79,90.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5065,kind="quest",names={enUS="The Lost Tablets of Mosh'aru"},flags=0,spawns={[[{1,-6980.38,-4834.05,7.85},{1,-6980.38,-4834.05,7.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5066,kind="quest",names={enUS="A Call to Arms: The Plaguelands!"},flags=0,spawns={[[{0,-8854.0,743.15,100.75},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5067,kind="quest",names={enUS="Leggings of Arcana"},flags=0,spawns={[[{1,6697.55,-4647.11,721.09},{1,6696.57,-4648.01,721.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5068,kind="quest",names={enUS="Breastplate of Bloodthirst"},flags=0,spawns={[[{1,6697.55,-4647.11,721.09},{1,6696.57,-4648.01,721.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5081,kind="quest",names={enUS="Maxwell's Mission"},flags=0,spawns={[[{0,-8378.54,-2748.94,186.72},{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5082,kind="quest",names={enUS="Threat of the Winterfall"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5083,kind="quest",names={enUS="Winterfall Firewater"},flags=1,spawns={[[{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5084,kind="quest",names={enUS="Falling to Corruption"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,6909.33,-1820.12,570.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5085,kind="quest",names={enUS="Mystery Goo"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,6909.33,-1820.12,570.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5086,kind="quest",names={enUS="Toxic Horrors"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5087,kind="quest",names={enUS="Winterfall Runners"},flags=2,spawns={[[{1,6395.57,-2536.75,541.55},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5088,kind="quest",names={enUS="Arikara"},flags=0,spawns={[[{1,-1065.08,-212.4,159.11},{1,-4915.57,-1381.18,-52.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5089,kind="quest",names={enUS="General Drakkisath's Command"},flags=1,spawns={[[{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5090,kind="quest",names={enUS="A Call to Arms: The Plaguelands!"},flags=0,spawns={[[{0,-4998.68,-1155.7,501.65},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5091,kind="quest",names={enUS="A Call to Arms: The Plaguelands!"},flags=0,spawns={[[{1,9659.84,2432.42,1335.68},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5092,kind="quest",names={enUS="Clear the Way"},flags=0,spawns={[[{0,957.71,-1419.47,66.35},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5093,kind="quest",names={enUS="A Call to Arms: The Plaguelands!"},flags=0,spawns={[[{1,1655.49,-4356.39,25.52},{0,1760.79,-723.18,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5094,kind="quest",names={enUS="A Call to Arms: The Plaguelands!"},flags=0,spawns={[[{0,1595.76,260.14,-57.08},{0,1760.79,-723.18,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5095,kind="quest",names={enUS="A Call to Arms: The Plaguelands!"},flags=0,spawns={[[{1,-1258.88,53.96,126.97},{0,1760.79,-723.18,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5096,kind="quest",names={enUS="Scarlet Diversions"},flags=0,spawns={[[{0,1760.79,-723.18,59.98},{0,1760.79,-723.18,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5097,kind="quest",names={enUS="All Along the Watchtowers"},flags=0,spawns={[[{0,957.71,-1419.47,66.35},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5098,kind="quest",names={enUS="All Along the Watchtowers"},flags=0,spawns={[[{0,1760.79,-723.18,59.98},{0,1760.79,-723.18,59.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5102,kind="quest",names={enUS="General Drakkisath's Demise"},flags=0,spawns={[[{0,-8378.54,-2748.94,186.72},{0,-8378.54,-2748.94,186.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5103,kind="quest",names={enUS="Hot Fiery Death"},flags=0,spawns={[[{1,6697.55,-4647.11,721.09},{229,-19.07,-361.99,-31.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5121,kind="quest",names={enUS="High Chief Winterfall"},flags=0,spawns={[[{1,6395.57,-2536.75,541.55},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5122,kind="quest",names={enUS="The Medallion of Faith"},flags=2,spawns={[[{329,3680.53,-3643.8,140.03},{329,3680.53,-3643.8,140.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5123,kind="quest",names={enUS="The Final Piece"},flags=1,spawns={[[{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5124,kind="quest",names={enUS="Fiery Plate Gauntlets"},flags=0,spawns={[[{1,6697.55,-4647.11,721.09},{1,6697.55,-4647.11,721.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5125,kind="quest",names={enUS="Aurius' Reckoning"},flags=2,spawns={[[{329,3680.53,-3643.8,140.03},{329,3680.53,-3643.8,140.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5126,kind="quest",names={enUS="Lorax's Tale"},flags=0,spawns={[[{1,5042.13,-4845.89,869.71},{1,5042.13,-4845.89,869.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=5127,kind="quest",names={enUS="The Demon Forge"},flags=0,spawns={[[{1,5042.13,-4845.89,869.71},{1,5042.13,-4845.89,869.71}]]}}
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
