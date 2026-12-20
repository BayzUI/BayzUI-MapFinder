BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22831,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-9194.12,-2153.2,64.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22832,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-9223.55,-2143.14,64.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22833,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-9225.59,-2142.23,64.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22834,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-9226.46,-2143.56,64.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22835,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-9224.99,-2143.59,64.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22836,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-9193.56,-2154.42,64.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22854,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9214.95,-2145.31,64.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22855,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9228.66,-2149.66,63.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22856,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9229.52,-2160.1,63.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22858,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9222.76,-2165.33,71.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22860,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-9212.89,-2150.85,71.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22864,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9226.35,-2165.27,71.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22865,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9226.19,-2147.0,71.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22879,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-9212.89,-2152.8,71.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22880,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-9222.83,-2146.47,71.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22882,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-843.3,-570.72,11.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22883,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-842.43,-568.66,11.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22884,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-843.77,-567.82,11.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22885,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-852.84,-600.32,12.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22886,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-843.78,-569.28,11.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22887,kind="object",names={enUS="Cozy Fire"},flags=0,spawns={[[{0,-854.05,-600.89,12.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22904,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-844.02,-564.78,18.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22908,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-844.91,-576.28,11.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22909,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-853.65,-577.24,18.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22910,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-846.12,-555.81,18.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22915,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-846.49,-576.04,11.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22916,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-848.16,-576.3,11.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22917,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-844.97,-579.06,11.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22918,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-846.5,-579.37,11.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22919,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-844.22,-567.4,18.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22920,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-848.06,-579.01,11.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22921,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-864.94,-565.02,11.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22922,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-863.57,-564.73,11.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22923,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-858.64,-564.97,11.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22924,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-860.35,-564.7,11.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22925,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-861.96,-564.72,11.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22926,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-865.15,-566.35,11.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=22927,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-847.92,-555.81,18.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23013,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3776.99,-4605.54,10.86},{1,-3900.93,-4503.69,13.11},{0,-676.78,-436.34,31.64},{0,-9791.04,709.84,33.12},{0,-10510.3,1024.23,60.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23014,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3779.99,-4603.93,10.86},{1,-3898.6,-4501.2,13.11},{0,-674.74,-433.62,31.64},{0,-9792.56,712.89,33.12},{0,-10507.1,1023.07,60.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23015,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3792.49,-4615.11,10.83},{1,-3906.16,-4486.24,13.08},{0,-683.82,-419.53,31.61},{0,-9809.22,711.05,33.09},{0,-10496.3,1035.87,60.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23016,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-2887.87,-3418.33,39.36},{1,-3466.69,-4103.57,17.11},{0,2827.59,-1544.08,151.21},{0,2687.23,-1951.62,72.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23017,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-2889.55,-3421.29,39.36},{1,-3470.09,-4103.39,17.11},{0,2828.32,-1547.41,151.21},{0,2690.57,-1952.27,72.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23018,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-2878.71,-3434.07,39.33},{1,-3476.69,-4118.79,17.08},{0,2844.93,-1549.65,151.18},{0,2699.25,-1937.94,72.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23295,kind="object",names={enUS="Canal Tailor and Fit Shop"},flags=0,spawns={[[{0,-8754.73,723.02,101.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23296,kind="object",names={enUS="Larson Clothiers"},flags=0,spawns={[[{0,-8980.3,823.3,113.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23299,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8707.29,909.09,102.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23300,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8897.94,909.43,110.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23301,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8808.0,938.99,101.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23302,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-8421.0,616.39,95.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23303,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-8425.0,614.48,95.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23304,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-8421.0,613.44,95.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23305,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-8425.0,618.07,95.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23570,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-209.72,-3005.01,91.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23571,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,400.98,-2212.36,183.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23572,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,309.01,-2183.67,214.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23573,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,393.15,-2082.42,132.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23574,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-115.61,-2020.06,91.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23575,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,166.86,-1823.44,91.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23577,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-200.54,-1665.36,91.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23879,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-2972.72,-1269.14,72.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23880,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-4610.73,-1264.22,-52.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=23881,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-4631.1,-1242.39,-53.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24388,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8923.91,604.16,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24389,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8631.84,757.71,97.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24390,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8417.17,279.93,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24391,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8443.97,386.03,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24392,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8334.8,552.89,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24393,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8635.49,770.86,97.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24394,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8303.8,571.12,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24395,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8641.14,769.49,97.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24396,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8630.66,768.04,97.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24398,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8629.09,762.63,97.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24399,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8644.11,764.32,97.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24400,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8331.71,549.02,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24401,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8637.17,755.95,97.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24402,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8569.66,842.99,106.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24403,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8544.2,810.98,106.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24404,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8462.33,500.75,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24405,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8537.04,816.68,106.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24406,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8548.21,860.05,106.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24407,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8522.75,828.05,106.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24408,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8428.54,465.51,123.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24409,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8425.62,461.84,123.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24410,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8414.05,447.29,123.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24411,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8410.9,443.33,123.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24412,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8402.45,442.55,123.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24413,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8326.77,580.67,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24414,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8398.78,445.47,123.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24415,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8397.02,490.58,123.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24416,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8394.1,486.91,123.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24417,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8405.34,491.7,123.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24418,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8450.8,500.89,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24419,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8422.86,689.9,96.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24420,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8421.33,688.13,96.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24421,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8421.65,686.17,96.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24422,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8720.9,1051.01,96.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24423,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8461.47,494.33,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24424,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8443.62,491.9,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24425,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8720.49,1053.53,96.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24426,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8718.16,1053.77,96.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24427,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8716.78,1052.48,96.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24428,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8457.3,497.45,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24429,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8716.9,1049.97,96.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24430,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8719.39,1049.55,96.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24431,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8704.69,1049.75,96.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24432,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8702.5,1049.67,96.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24433,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8702.46,1047.57,96.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24434,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8704.62,1047.45,96.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24435,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8851.73,1080.93,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24436,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8459.58,498.37,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24437,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8845.74,1089.18,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24438,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8848.68,1086.39,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24439,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8843.11,1080.57,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24440,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8847.76,1088.58,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24441,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8857.44,1072.93,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24442,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8850.39,1070.48,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24443,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8851.57,1068.64,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24444,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8860.2,1067.42,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24445,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8858.18,856.27,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24446,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8458.96,493.74,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24447,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8861.17,1065.46,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24448,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8865.02,1089.0,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24449,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8861.76,1081.64,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24450,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8868.08,1088.21,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24451,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8344.29,564.8,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24452,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8409.29,488.55,123.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24453,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8310.17,579.19,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24454,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8866.09,1086.82,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24455,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8461.5,496.96,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24456,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8858.28,1075.92,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24457,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8860.58,1083.29,102.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24458,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9086.42,816.85,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24459,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9087.25,814.73,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24460,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8629.15,836.19,96.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24461,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8297.6,563.41,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24462,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8626.67,838.4,96.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24463,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8620.5,843.24,96.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24464,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8618.52,844.43,96.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24465,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8648.9,815.86,96.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24466,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8939.01,958.19,117.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24467,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8939.37,963.45,117.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24468,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9093.04,837.8,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24469,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8861.7,671.9,97.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24470,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8859.18,671.66,97.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24471,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9089.19,830.86,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24472,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8461.75,479.78,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24473,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9096.14,836.81,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24474,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9093.92,835.67,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24475,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9085.34,825.55,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24476,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9088.41,832.58,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24477,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9073.92,839.84,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24478,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9082.61,829.7,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24479,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8614.78,394.16,102.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24480,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8705.53,320.45,103.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24481,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8848.55,1069.37,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24482,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9084.33,815.84,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24483,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8455.23,481.52,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24484,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9087.19,829.71,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24485,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9072.42,836.41,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24486,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8882.89,612.29,95.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24487,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8886.57,610.9,95.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24488,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8886.54,618.39,95.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24489,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8890.1,616.55,95.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24490,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8889.22,619.03,95.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24491,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8457.3,494.99,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24492,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8885.36,613.68,102.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24493,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8736.72,654.49,112.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24494,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8569.96,808.86,106.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24495,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8577.3,818.08,106.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24496,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8907.24,623.35,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24497,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8316.44,586.89,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24498,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8911.46,631.01,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24499,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8338.08,557.09,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24500,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8745.53,653.1,105.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24501,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8747.54,654.68,105.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24502,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8750.01,654.41,105.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24503,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8751.01,652.08,105.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24504,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8741.02,654.92,105.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24505,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8739.25,653.74,105.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24506,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8845.2,1079.97,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24507,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8545.67,542.93,109.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24508,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8540.45,555.15,102.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24509,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8843.8,1087.69,95.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24510,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8739.99,656.82,105.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24511,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8738.03,655.7,105.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24512,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8552.68,717.1,108.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24513,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8551.69,719.33,101.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24514,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8553.82,721.75,101.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24515,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8551.76,721.55,101.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24516,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8542.18,556.99,102.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24517,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8543.43,551.56,102.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24518,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8560.62,729.75,101.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24519,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8559.68,730.1,108.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24520,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8556.47,732.65,108.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24521,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8416.52,407.87,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24522,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8367.69,402.37,122.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24523,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8331.86,398.72,122.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24524,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8334.09,399.01,122.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24525,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8426.48,682.42,103.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24526,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8332.09,396.32,122.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24527,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8338.72,401.05,122.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24528,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8917.39,607.75,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24529,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8913.85,609.64,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24530,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8910.58,611.41,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24531,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8904.06,615.05,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24532,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8936.54,627.55,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24533,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8930.02,631.19,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24534,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8926.75,632.97,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24535,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8307.09,575.32,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24536,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8916.7,638.44,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24537,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8923.21,634.86,99.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24538,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8548.0,391.5,108.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24539,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8537.45,358.17,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24540,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8527.79,365.85,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24541,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8563.98,361.29,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24542,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8546.33,389.41,108.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24543,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8547.25,350.37,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24544,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8567.58,375.92,108.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24545,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8565.92,373.83,108.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24546,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8551.28,395.44,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24547,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8552.04,356.33,108.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24548,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8550.38,354.24,108.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24549,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8526.71,375.12,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24550,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8570.74,379.96,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24551,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8542.18,394.58,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24552,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8560.94,387.75,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24553,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8532.46,371.91,108.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24554,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8530.79,369.82,108.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24555,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8571.77,371.09,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24556,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8556.29,351.63,108.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24557,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8419.84,408.35,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24558,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8345.8,409.9,122.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24559,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8353.99,388.77,122.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24560,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8361.06,397.72,122.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24561,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8367.69,400.17,122.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24562,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8551.11,371.23,108.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24563,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8551.15,374.91,108.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24564,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8547.77,373.78,108.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24565,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8314.28,545.67,99.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24566,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8547.85,370.83,108.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24567,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8517.83,328.1,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24568,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8420.84,385.02,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24569,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8519.2,329.89,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24570,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8519.69,326.57,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24571,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8514.88,352.73,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24572,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8518.2,353.22,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24573,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8516.41,354.59,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24574,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8419.47,383.23,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24575,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8304.55,553.27,99.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24576,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8491.91,351.8,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24577,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8493.7,350.42,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24578,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8490.38,349.94,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24579,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8495.19,323.77,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24580,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8418.05,409.72,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24581,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8494.7,327.1,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24582,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8493.33,325.31,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24583,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8395.27,295.03,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24584,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8395.04,297.42,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24585,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8397.27,297.72,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24586,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8381.92,278.42,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24587,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8442.55,412.51,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24588,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8421.33,381.7,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24589,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8423.27,684.97,103.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24590,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8379.69,278.12,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24591,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8379.92,275.73,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24592,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8399.42,260.4,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24593,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8399.13,262.63,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24594,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8401.82,260.63,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24595,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8414.48,281.93,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24596,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8414.77,279.7,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24597,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8459.5,479.33,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24598,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9076.9,820.73,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24599,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9077.67,818.8,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24600,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8613.6,392.71,102.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24601,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8545.36,545.54,102.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24602,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9074.4,835.58,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24603,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8454.87,483.76,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24604,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8449.35,486.37,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24605,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9072.51,830.6,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24606,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8542.23,545.0,102.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24607,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8544.04,543.65,102.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24608,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9071.92,838.5,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24609,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8445.34,387.82,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24610,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8445.83,384.49,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24611,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8934.69,955.0,117.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24612,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8569.12,817.2,106.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24613,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8557.45,814.06,106.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24614,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8569.19,828.86,106.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24615,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8589.54,812.67,106.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24616,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8577.77,797.89,106.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24617,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8578.29,809.91,106.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24618,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8533.89,871.44,106.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24619,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8508.43,839.44,106.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24620,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8562.49,848.69,106.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24621,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8325.44,541.32,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24622,kind="object",names={enUS="Stone Bench"},flags=0,spawns={[[{0,-8335.74,573.54,99.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24623,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9074.96,819.79,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24624,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9069.08,827.88,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24625,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9068.53,830.03,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24626,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9071.09,827.0,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24627,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8616.92,389.98,102.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24628,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9081.79,827.79,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24629,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9081.58,832.04,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24630,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9078.49,829.07,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24631,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8856.19,576.13,101.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24632,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8858.72,573.46,101.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24633,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8884.17,607.83,95.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24634,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8881.11,609.42,95.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24635,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8327.59,547.3,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24636,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8326.39,545.58,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24637,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8464.03,499.52,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24638,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8315.54,582.55,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24639,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8302.67,566.88,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24640,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8301.25,565.16,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24641,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8313.99,580.62,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24642,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8340.08,563.18,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24643,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8338.49,561.13,99.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24644,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8407.52,543.86,102.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24645,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8464.49,504.24,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24646,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8409.46,543.56,95.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24647,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8411.34,546.01,95.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24648,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8411.6,543.74,95.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24649,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8418.18,554.44,95.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24650,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8418.6,551.88,95.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24651,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8416.88,549.81,95.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24652,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8414.31,550.17,95.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24653,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8864.89,680.33,97.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24654,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8864.29,682.38,97.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24655,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8450.68,502.97,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24656,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8466.29,502.85,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24657,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8441.02,410.66,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24658,kind="object",names={enUS="Highback Chair"},flags=0,spawns={[[{0,-8444.34,411.14,121.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24659,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8409.19,545.87,95.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24660,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8430.34,697.82,103.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24661,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8424.65,690.32,96.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24662,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8443.25,494.21,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24663,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9086.18,823.72,115.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24664,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8448.99,488.62,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24665,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9073.26,828.16,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24666,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9079.69,826.85,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24667,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9079.09,831.02,108.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24668,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9031.5,853.68,107.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24669,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9030.18,850.78,107.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24670,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9028.44,846.87,107.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24671,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9026.85,843.91,107.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24672,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8446.85,488.25,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24673,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9034.79,837.92,107.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24674,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9036.78,840.76,107.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24675,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8569.69,887.59,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24676,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8558.23,873.32,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24677,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8585.14,877.4,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24678,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8585.83,875.0,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24679,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8558.51,871.1,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24680,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8452.77,483.3,107.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24681,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8571.99,887.92,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24682,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8528.03,802.49,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24683,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8516.74,788.3,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24684,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8514.44,815.46,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24685,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8514.44,788.05,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24686,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8867.01,680.74,97.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24687,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8865.77,684.56,104.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24688,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8448.77,500.59,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24689,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8501.16,798.67,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24690,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8500.72,801.05,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24691,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8527.75,804.88,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24692,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8462.01,503.3,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24693,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8512.07,815.23,106.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24694,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8498.38,822.4,96.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24695,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8496.03,822.13,96.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24696,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8485.34,808.66,96.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24697,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8485.57,806.18,96.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24698,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8510.78,812.49,96.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24699,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8510.99,810.21,96.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24700,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8559.96,902.14,96.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24701,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8557.66,901.77,96.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24702,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8546.88,888.22,96.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24703,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8547.14,885.77,96.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24704,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8561.78,876.33,96.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24705,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8559.55,875.96,96.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24706,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8466.44,500.13,99.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24715,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8873.65,754.27,96.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24717,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8713.17,725.94,97.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24718,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8706.59,867.79,96.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24719,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8727.88,894.59,100.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24720,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8825.22,959.16,99.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24721,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8843.1,924.15,101.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24723,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-869.52,-2738.32,91.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24724,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-1109.71,-2797.25,91.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24725,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-1284.28,-2829.89,91.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24726,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-1406.18,-2739.77,91.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24727,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-1348.17,-4052.75,5.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24728,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-1157.97,-3149.83,91.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24729,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-1492.0,-3031.95,91.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24745,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-8420.0,633.52,95.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24746,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-8427.56,631.03,95.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24758,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{0,-8882.69,1084.04,92.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24759,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{0,-9109.69,830.98,105.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24760,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{0,-8882.17,1083.55,92.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24761,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{0,-8451.59,465.88,96.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24762,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{0,-8451.33,466.54,96.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24763,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{0,-8604.54,357.72,100.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24764,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{0,-8604.28,358.38,100.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24765,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{0,-9110.25,831.42,105.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24776,kind="object",names={enUS="Yuriv's Tombstone"},flags=0,spawns={[[{0,471.82,1594.13,126.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24777,kind="object",names={enUS="Yuriv's Tombstone"},flags=0,spawns={[[{0,471.74,1597.1,126.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=24798,kind="object",names={enUS="Sundried Driftwood"},flags=0,spawns={[[{0,-10109.2,-4331.78,-1.11},{0,-10179.1,-4361.93,0.39},{0,-10252.2,-4393.17,-1.27},{0,-10255.4,-4389.32,-0.54},{0,-10304.1,-4397.31,0.89},{0,-10385.2,-4394.04,3.7},{0,-10417.2,-4400.32,3.35},{0,-10493.8,-4378.04,5.89},{0,-10535.1,-4399.61,0.5},{0,-10600.7,-4373.9,3.2},{0,-10634.0,-4366.1,2.39},{0,-10670.4,-4330.51,2.08},{0,-10727.6,-4302.85,0.14},{0,-10753.7,-4282.67,2.36},{0,-10815.3,-4229.25,4.92},{0,-10866.3,-4203.48,4.94},{0,-10902.7,-4162.44,5.68},{0,-10920.1,-4198.96,2.19},{0,-10962.2,-4168.2,5.67},{0,-10982.5,-4142.48,4.32},{0,-11032.1,-4111.75,2.37},{0,-10043.6,-4313.01,0.56},{0,-10017.0,-4286.86,4.52},{0,-9962.73,-4282.53,1.22},{0,-9912.7,-4220.89,3.01},{0,-9831.49,-4138.32,1.66},{0,-9764.88,-4070.3,1.08},{0,-9742.82,-4054.58,-1.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25328,kind="object",names={enUS="Pestle's Apothecary"},flags=0,spawns={[[{0,-8859.34,609.42,96.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25329,kind="object",names={enUS="Kurdran Wildhammer"},flags=0,spawns={[[{0,-9010.01,487.06,98.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25330,kind="object",names={enUS="General Turalyon"},flags=0,spawns={[[{0,-8950.24,523.95,98.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25331,kind="object",names={enUS="Ranger Captain Alleria Windrunner"},flags=0,spawns={[[{0,-8970.09,497.94,98.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25332,kind="object",names={enUS="Danath Trollbane"},flags=0,spawns={[[{0,-8999.85,474.26,98.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25333,kind="object",names={enUS="Archmage Khadgar of the Kirin Tor"},flags=0,spawns={[[{0,-8980.14,510.78,98.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25336,kind="object",names={enUS="Old Town"},flags=0,spawns={[[{0,-8620.57,515.03,115.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25337,kind="object",names={enUS="Old Town"},flags=0,spawns={[[{0,-8604.14,494.38,115.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25338,kind="object",names={enUS="Cathedral Square"},flags=0,spawns={[[{0,-8556.2,666.57,103.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25339,kind="object",names={enUS="Cathedral Square"},flags=0,spawns={[[{0,-8576.98,671.77,109.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25340,kind="object",names={enUS="Cathedral Square"},flags=0,spawns={[[{0,-8684.51,709.81,109.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25341,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8806.95,956.34,112.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25342,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8703.75,904.83,108.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25346,kind="object",names={enUS="Old Town"},flags=0,spawns={[[{0,-8730.09,500.05,107.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25347,kind="object",names={enUS="Old Town"},flags=0,spawns={[[{0,-8709.44,516.48,107.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25348,kind="object",names={enUS="Mage Quarter"},flags=0,spawns={[[{0,-8893.7,749.8,105.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25349,kind="object",names={enUS="Mage Quarter"},flags=0,spawns={[[{0,-8873.05,766.22,105.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25350,kind="object",names={enUS="Mage Quarter"},flags=0,spawns={[[{0,-8863.89,943.26,114.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25351,kind="object",names={enUS="Mage Quarter"},flags=0,spawns={[[{0,-8851.11,920.18,114.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25352,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8704.11,926.34,113.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25353,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8812.22,935.57,108.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25354,kind="object",names={enUS="The Park"},flags=0,spawns={[[{0,-8790.71,935.93,112.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25355,kind="object",names={enUS="Cathedral Square"},flags=0,spawns={[[{0,-8687.9,885.32,103.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25356,kind="object",names={enUS="Cathedral Square"},flags=0,spawns={[[{0,-8667.11,880.12,109.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=25357,kind="object",names={enUS="Cathedral Square"},flags=0,spawns={[[{0,-8687.7,863.74,109.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=26449,kind="object",names={enUS="Recombobulator"},flags=0,spawns={[[{0,-5495.18,-457.48,395.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=26494,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4824.23,-1013.84,502.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=26495,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4634.05,-922.37,502.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=26496,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4883.13,-1063.89,502.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=26499,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4953.63,-928.33,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28024,kind="object",names={enUS="Caravan Chest"},flags=0,spawns={[[{0,-9900.72,-3701.58,22.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28027,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8722.04,517.24,96.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28028,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8615.96,521.97,103.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28029,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8576.75,536.52,101.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28030,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8506.89,657.75,99.96},{0,-8506.89,657.75,99.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28031,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8536.95,680.95,97.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28032,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8711.52,723.93,97.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28033,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8649.44,475.23,102.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28034,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8547.07,499.24,99.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28035,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8830.74,615.17,93.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28036,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8752.45,551.91,95.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28037,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8737.6,704.9,97.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28038,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8538.83,681.09,96.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28039,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8706.82,865.91,96.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28040,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8713.38,724.09,96.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28041,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8723.89,517.55,95.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28042,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8873.67,752.36,95.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28043,kind="object",names={enUS="Stormwind Gate"},flags=0,spawns={[[{0,-8839.73,728.6,95.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28044,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8479.61,679.04,111.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28046,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8458.72,695.65,111.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28047,kind="object",names={enUS="Dwarven District"},flags=0,spawns={[[{0,-8551.27,495.74,105.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28048,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5510.75,-704.53,392.19},{30,41.17,-426.87,44.69},{30,39.1,-425.75,44.69},{30,25.76,-425.84,47.64},{30,27.68,-427.69,47.64},{30,25.25,-433.1,47.64},{30,41.17,-426.87,44.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28049,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5511.02,-702.2,392.2},{30,39.1,-425.75,44.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28050,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5323.69,-1046.14,393.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28051,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5325.76,-1054.79,393.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28052,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5498.38,-1281.43,402.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28053,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5324.66,-1056.73,393.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28054,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5502.77,-1275.6,402.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28055,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5499.3,-1283.6,402.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28056,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5501.9,-1282.55,402.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28069,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5216.88,-3089.58,299.79},{0,-5345.51,-2916.22,320.98},{0,-5385.02,-3015.67,327.25},{0,53.62,-2091.78,110.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28070,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5270.11,-2969.55,338.73},{0,-5310.25,-2992.6,322.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28071,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5207.99,-3089.1,300.12},{0,-5336.89,-2918.44,321.31},{0,-5391.84,-3009.96,327.59},{0,53.07,-2082.9,111.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28072,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5206.44,-3087.5,300.12},{0,-5334.93,-2917.38,321.31},{0,-5394.07,-3010.07,327.59},{0,51.45,-2081.37,111.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28073,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5268.46,-2966.62,338.74},{0,-5307.01,-2991.73,322.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28074,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5271.56,-2971.41,338.73},{0,-5312.6,-2992.87,322.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28075,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5273.8,-2969.72,338.73},{0,-5312.97,-2990.09,322.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28603,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5495.43,-463.23,395.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28604,kind="object",names={enUS="Scattered Crate"},flags=0,spawns={[[{0,-10205.3,-2548.35,26.2},{0,-10206.7,-2908.95,19.12},{0,-10324.5,-2994.49,19.8},{0,-10387.1,-2904.32,18.81},{0,-9933.41,-3711.39,23.2},{0,-9952.99,-3599.49,22.72},{0,-9964.91,-3651.28,21.69},{0,-9977.94,-3693.06,22.32},{0,-9998.53,-3528.52,22.07},{0,-10077.2,-2446.37,26.84},{0,-10088.6,-3470.51,18.84},{0,-10098.0,-2334.39,27.7},{0,-10129.4,-3215.96,19.98},{0,-10147.4,-2516.78,25.97},{0,-10164.9,-3273.83,18.93},{0,-10173.8,-3073.73,20.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28605,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5527.77,-665.42,400.0},{30,25.25,-433.1,47.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28606,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5521.28,-668.73,400.0},{30,25.76,-425.84,47.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28607,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5523.73,-669.78,400.0},{30,27.68,-427.69,47.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28608,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5600.5,-1285.22,391.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28609,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5600.46,-1282.55,391.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28610,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5928.42,-2029.77,408.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28611,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-5917.42,-2032.5,400.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28612,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-5917.26,-2035.65,400.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=28613,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5590.75,-1275.23,384.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29150,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-5286.71,-2941.47,330.65},{0,-5362.05,-3024.74,320.13},{0,-2561.86,-2343.63,80.5},{0,-4118.35,-1259.76,142.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29151,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-5286.72,-2940.35,330.65},{0,-5362.0,-3025.85,320.13},{0,-2561.78,-2342.52,80.5},{0,-4119.26,-1260.4,142.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29152,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5287.12,-2948.15,336.76},{0,-5361.81,-3018.05,326.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29154,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5292.09,-2942.82,336.76},{0,-5356.7,-3023.25,326.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29155,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5289.42,-2942.68,336.76},{0,-5359.36,-3023.46,326.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29740,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5214.66,-2337.91,405.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29741,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5473.07,-2403.97,399.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29742,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5484.13,-2404.33,406.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29743,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5471.25,-2419.8,399.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29744,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5483.36,-2402.16,406.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29745,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5469.14,-2420.16,399.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29746,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5487.6,-2426.36,406.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29747,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5471.29,-2402.22,399.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29748,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5210.15,-2359.33,398.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29749,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5215.0,-2335.06,405.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29750,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5200.65,-2348.88,405.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29751,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5201.42,-2345.04,405.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29752,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5203.0,-2346.51,405.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29753,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5221.29,-2345.5,398.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29754,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5227.5,-2346.06,398.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29755,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5223.18,-2344.17,398.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29756,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5198.82,-2346.97,405.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29757,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5227.88,-2348.17,398.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29758,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5212.29,-2359.42,398.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29759,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4810.68,-2658.94,327.14},{0,263.38,-2194.11,118.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29760,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4829.66,-2668.8,334.01},{0,245.13,-2205.28,125.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29761,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4810.07,-2656.89,327.14},{0,263.85,-2192.02,118.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29762,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4826.62,-2658.81,327.14},{0,247.47,-2195.09,118.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29763,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4827.6,-2669.83,334.01},{0,247.26,-2206.16,125.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29764,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4806.16,-2675.97,334.01},{0,269.07,-2210.78,125.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29765,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4828.14,-2656.83,327.14},{0,245.82,-2193.22,118.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29766,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5845.22,-2642.17,315.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29767,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5845.04,-2638.25,315.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29768,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5855.8,-2625.29,315.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29769,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5846.92,-2639.3,315.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29770,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5864.43,-2633.89,308.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29771,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5870.59,-2632.94,308.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29772,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5865.94,-2632.16,308.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29773,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5871.47,-2634.89,308.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29774,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5856.16,-2628.13,315.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29775,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5856.97,-2650.01,308.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29776,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5842.98,-2640.77,315.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29777,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5859.07,-2649.58,308.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29780,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5587.01,-424.29,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29781,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5565.96,-426.13,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29782,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5574.24,-420.94,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=29783,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5575.62,-419.93,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=30854,kind="object",names={enUS="Atal'ai Artifact"},flags=0,spawns={[[{0,-10528.7,-3820.75,-18.89},{0,-10245.3,-3823.93,16.31},{0,-10362.3,-4017.44,22.4},{0,-10429.8,-3654.53,18.61},{0,-10591.8,-3972.0,18.91},{0,-10376.2,-3875.26,2.91},{0,-10341.0,-3736.78,14.75},{0,-10474.9,-3939.92,-19.84},{0,-10630.2,-3842.42,22.64},{0,-10428.9,-3783.61,10.97},{0,-10267.9,-3918.14,17.29},{0,-10495.1,-4029.64,17.46},{0,-10494.4,-3721.4,-19.68},{0,-10505.9,-3634.01,19.15},{0,-10582.8,-3766.84,16.84},{0,-10317.9,-3823.2,-9.31},{0,-10400.7,-3942.54,-19.52},{0,-10549.9,-3884.26,-19.63},{0,-10611.5,-3912.47,16.21},{0,-10411.3,-3724.11,-18.87},{0,-10284.0,-3724.22,18.09},{0,-10433.0,-3886.55,2.3},{0,-10304.3,-3960.32,17.49},{0,-10304.4,-3876.28,-19.75},{0,-10281.0,-3787.93,14.22},{0,-10544.9,-3952.77,14.31},{0,-10353.6,-3927.38,-20.3},{0,-10440.7,-3973.38,14.13},{0,-10486.5,-3843.2,12.15},{0,-10505.5,-3780.27,-20.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=30855,kind="object",names={enUS="Atal'ai Artifact"},flags=0,spawns={[[{0,-10528.7,-3820.75,-18.89},{0,-10245.3,-3823.93,16.31},{0,-10362.3,-4017.44,22.4},{0,-10429.8,-3654.53,18.61},{0,-10591.8,-3972.0,18.91},{0,-10376.2,-3875.26,2.91},{0,-10341.0,-3736.78,14.75},{0,-10474.9,-3939.92,-19.84},{0,-10630.2,-3842.42,22.64},{0,-10428.9,-3783.61,10.97},{0,-10267.9,-3918.14,17.29},{0,-10495.1,-4029.64,17.46},{0,-10494.4,-3721.4,-19.68},{0,-10505.9,-3634.01,19.15},{0,-10582.8,-3766.84,16.84},{0,-10317.9,-3823.2,-9.31},{0,-10400.7,-3942.54,-19.52},{0,-10549.9,-3884.26,-19.63},{0,-10611.5,-3912.47,16.21},{0,-10411.3,-3724.11,-18.87},{0,-10284.0,-3724.22,18.09},{0,-10433.0,-3886.55,2.3},{0,-10304.3,-3960.32,17.49},{0,-10304.4,-3876.28,-19.75},{0,-10281.0,-3787.93,14.22},{0,-10544.9,-3952.77,14.31},{0,-10353.6,-3927.38,-20.3},{0,-10440.7,-3973.38,14.13},{0,-10486.5,-3843.2,12.15},{0,-10505.5,-3780.27,-20.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=30856,kind="object",names={enUS="Atal'ai Artifact"},flags=0,spawns={[[{0,-10528.7,-3820.75,-18.89},{0,-10245.3,-3823.93,16.31},{0,-10362.3,-4017.44,22.4},{0,-10429.8,-3654.53,18.61},{0,-10591.8,-3972.0,18.91},{0,-10376.2,-3875.26,2.91},{0,-10341.0,-3736.78,14.75},{0,-10474.9,-3939.92,-19.84},{0,-10630.2,-3842.42,22.64},{0,-10428.9,-3783.61,10.97},{0,-10267.9,-3918.14,17.29},{0,-10495.1,-4029.64,17.46},{0,-10494.4,-3721.4,-19.68},{0,-10505.9,-3634.01,19.15},{0,-10582.8,-3766.84,16.84},{0,-10317.9,-3823.2,-9.31},{0,-10400.7,-3942.54,-19.52},{0,-10549.9,-3884.26,-19.63},{0,-10611.5,-3912.47,16.21},{0,-10411.3,-3724.11,-18.87},{0,-10284.0,-3724.22,18.09},{0,-10433.0,-3886.55,2.3},{0,-10304.3,-3960.32,17.49},{0,-10304.4,-3876.28,-19.75},{0,-10281.0,-3787.93,14.22},{0,-10544.9,-3952.77,14.31},{0,-10353.6,-3927.38,-20.3},{0,-10440.7,-3973.38,14.13},{0,-10486.5,-3843.2,12.15},{0,-10505.5,-3780.27,-20.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31407,kind="object",names={enUS="Roaring Bonfire"},flags=0,spawns={[[{1,433.77,-4223.81,24.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31408,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,29.51,-4321.03,68.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31409,kind="object",names={enUS="Raging Bonfire"},flags=0,spawns={[[{1,63.73,-4462.45,46.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31410,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,89.58,-4563.51,54.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31411,kind="object",names={enUS="Raging Bonfire"},flags=0,spawns={[[{1,-794.0,-4905.74,19.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31504,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,216.33,-1951.09,140.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31507,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,217.71,-1952.11,140.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31508,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,204.9,-1955.35,140.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31509,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,225.94,-1957.37,140.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31511,kind="object",names={enUS="Bright Campfire"},flags=0,spawns={[[{0,-1620.47,-1879.07,81.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31572,kind="object",names={enUS="Medium Brazier"},flags=0,spawns={[[{1,366.67,-4720.59,13.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31573,kind="object",names={enUS="Medium Brazier"},flags=0,spawns={[[{1,389.97,-4707.05,13.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31574,kind="object",names={enUS="Smoking Rack"},flags=0,spawns={[[{1,307.91,-4662.34,16.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31575,kind="object",names={enUS="Tall Brazier"},flags=0,spawns={[[{1,334.81,-4708.16,14.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31576,kind="object",names={enUS="Medium Brazier"},flags=0,spawns={[[{1,332.33,-4763.42,12.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31577,kind="object",names={enUS="Tall Brazier"},flags=0,spawns={[[{1,316.25,-4769.36,11.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31578,kind="object",names={enUS="Tall Brazier"},flags=0,spawns={[[{1,292.93,-4709.42,13.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31579,kind="object",names={enUS="Tall Brazier"},flags=0,spawns={[[{1,292.01,-4769.12,11.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=31580,kind="object",names={enUS="Bubbling Cauldron"},flags=0,spawns={[[{1,351.65,-4854.58,10.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32107,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{0,-10446.6,-809.49,50.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32109,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{1,-5091.73,-2324.65,-54.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32110,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-5451.91,-2437.63,89.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32349,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-4845.78,-879.3,501.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32355,kind="object",names={enUS="Ironforge Main Gate"},flags=0,spawns={[[{0,-4676.6,-938.84,504.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32358,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4806.63,-1019.93,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32383,kind="object",names={enUS="The Forlorn Cavern"},flags=0,spawns={[[{0,-4675.36,-940.24,504.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32385,kind="object",names={enUS="The Military Ward"},flags=0,spawns={[[{0,-4892.57,-899.25,504.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32389,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4613.51,-1010.71,501.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32391,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4737.56,-1152.55,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32404,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4870.76,-1135.6,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32416,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4770.98,-1171.26,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32424,kind="object",names={enUS="The Great Forge"},flags=0,spawns={[[{0,-4890.83,-898.61,503.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32425,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4588.64,-903.06,502.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32427,kind="object",names={enUS="The Mystic Ward"},flags=0,spawns={[[{0,-4981.57,-972.54,504.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32429,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4846.84,-1159.43,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32431,kind="object",names={enUS="The Great Forge"},flags=0,spawns={[[{0,-4982.63,-974.1,503.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32569,kind="object",names={enUS="Galen's Strongbox"},flags=0,spawns={[[{0,-10228.8,-3319.46,22.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32570,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5584.55,-422.7,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32571,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5583.51,-432.11,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32572,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5577.89,-430.32,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32573,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5580.43,-430.33,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32574,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5574.81,-432.11,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32578,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5588.48,-424.54,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32580,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5570.31,-424.38,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32581,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5573.68,-422.41,397.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32582,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-2607.76,-2280.84,86.02},{0,208.33,-1963.2,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32583,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-2602.08,-2279.25,86.02},{0,213.97,-1961.46,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32584,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-2604.61,-2279.17,86.02},{0,211.43,-1961.45,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32585,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-2599.06,-2281.14,86.02},{0,217.03,-1963.27,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32590,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,226.31,-1961.5,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32591,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,221.6,-1955.59,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32592,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,207.38,-1953.78,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32593,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,218.25,-1953.59,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32594,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,203.43,-1955.59,140.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32595,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5509.44,-1282.58,402.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32596,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5281.09,-2967.8,338.4},{0,-5316.71,-2983.54,321.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32833,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6111.88,389.14,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32834,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6047.87,394.27,398.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32835,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6048.58,396.13,398.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32842,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6056.05,382.6,392.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32843,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6057.87,395.22,392.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32844,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6059.39,395.14,392.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32845,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6061.45,395.09,392.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32846,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6063.75,394.88,392.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32847,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6101.89,379.64,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32848,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6098.5,377.48,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32849,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6103.49,382.03,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32850,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6098.49,390.63,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32851,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6103.5,386.09,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32852,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6101.91,388.45,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32853,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6063.43,384.1,392.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32854,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6063.28,378.32,392.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32855,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6053.41,385.92,398.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32856,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6116.4,370.41,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32857,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6089.07,365.58,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32858,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6116.53,387.41,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32859,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6111.63,401.24,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32860,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6121.29,380.16,395.54}]]}}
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
