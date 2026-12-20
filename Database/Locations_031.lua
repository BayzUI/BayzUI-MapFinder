BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170581,kind="object",names={enUS="Doodad_DarkIronDwarfRune_D01"},flags=0,spawns={[[{230,1029.29,-224.06,-61.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170582,kind="object",names={enUS="Doodad_DarkIronDwarfRune_E01"},flags=0,spawns={[[{230,995.26,-257.97,-61.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170583,kind="object",names={enUS="Doodad_DarkIronDwarfRune_F01"},flags=0,spawns={[[{230,1012.31,-207.09,-61.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170584,kind="object",names={enUS="Doodad_DarkIronDwarfRune_G01"},flags=0,spawns={[[{230,978.34,-240.97,-61.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170592,kind="object",names={enUS="Imperial Throne"},flags=0,spawns={[[{230,1380.52,-834.3,-86.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170607,kind="object",names={enUS="Dark Iron Keg Shotgun"},flags=0,spawns={[[{230,848.27,-197.16,-43.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171524,kind="object",names={enUS="Tinker Town"},flags=0,spawns={[[{0,-4982.6,-974.08,503.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171525,kind="object",names={enUS="The Great Forge"},flags=0,spawns={[[{0,-4979.23,-1197.92,503.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171526,kind="object",names={enUS="Ironforge Main Gate"},flags=0,spawns={[[{0,-4980.52,-1197.82,504.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171527,kind="object",names={enUS="Tinker Town"},flags=0,spawns={[[{0,-4979.33,-1199.22,504.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171528,kind="object",names={enUS="Tinker Town"},flags=0,spawns={[[{0,-4709.26,-1213.95,504.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171529,kind="object",names={enUS="The Great Forge"},flags=0,spawns={[[{0,-4709.14,-1212.74,504.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171530,kind="object",names={enUS="The Forlorn Cavern"},flags=0,spawns={[[{0,-4707.88,-1212.86,504.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171531,kind="object",names={enUS="The Library"},flags=0,spawns={[[{0,-4707.97,-1214.16,504.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171532,kind="object",names={enUS="Hall of Explorers"},flags=0,spawns={[[{0,-4751.98,-1142.97,504.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171533,kind="object",names={enUS="The Military Ward"},flags=0,spawns={[[{0,-4753.31,-1142.94,504.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171534,kind="object",names={enUS="The Mystic Ward"},flags=0,spawns={[[{0,-4751.91,-1141.76,504.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171535,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4988.84,-1108.41,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171536,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5022.02,-1116.98,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171537,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5011.37,-1054.44,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171538,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4989.85,-1056.28,497.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171539,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4989.99,-1080.22,497.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171540,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5025.33,-1083.12,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171541,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4756.94,-917.03,501.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171542,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4743.02,-885.34,501.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171543,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4764.52,-880.7,501.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171544,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4808.22,-870.31,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171545,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4808.47,-911.88,497.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171546,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4781.68,-874.99,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171547,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4784.52,-913.6,497.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171548,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4626.56,-1222.81,503.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171549,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4618.1,-1211.71,503.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171550,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4714.76,-1295.98,503.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171551,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4727.5,-1301.81,503.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171552,kind="object",names={enUS="Hot Coals"},flags=0,spawns={[[{0,-4970.59,-1209.67,501.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171553,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4911.82,-1227.7,501.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171554,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4931.68,-1279.03,501.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171555,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4960.58,-1274.09,501.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171556,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-4949.82,-1277.37,501.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171557,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4973.9,-1159.04,501.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171558,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5035.62,-1158.8,501.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171559,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5023.6,-1206.5,501.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171560,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4654.32,-1239.36,501.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171561,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4664.09,-1232.73,501.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171562,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4676.99,-1231.75,501.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171563,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4689.1,-1236.89,501.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171564,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4696.58,-1248.01,501.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171565,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4697.92,-1260.76,501.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171566,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4693.13,-1271.5,501.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171569,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4838.78,-867.56,501.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171570,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4839.02,-865.45,501.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171571,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4835.33,-867.29,501.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171572,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4835.57,-865.18,501.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171573,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4845.32,-864.48,501.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171574,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4847.42,-863.05,501.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171575,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4849.17,-864.95,501.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171576,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4847.09,-866.29,501.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171577,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4848.01,-865.87,510.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171578,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4849.86,-864.62,510.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171579,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4851.67,-866.41,510.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171580,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4962.61,-1022.17,503.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171581,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4960.31,-1021.42,503.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171582,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4960.93,-1023.36,503.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171583,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4962.63,-1020.54,503.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171584,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4955.28,-1013.97,503.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171585,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4957.44,-1012.4,503.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171586,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4955.04,-1016.11,503.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171587,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4961.01,-1015.29,503.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171588,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4959.62,-1012.45,503.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171589,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4665.03,-1161.72,503.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171590,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4663.27,-1159.31,503.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171591,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4662.45,-1161.73,503.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171592,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4665.54,-1159.51,503.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171593,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4673.17,-869.06,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171594,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4673.33,-866.65,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171595,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4671.61,-867.72,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171596,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4674.75,-868.69,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171597,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4681.96,-858.8,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171598,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4684.0,-860.51,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171599,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4679.82,-859.08,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171600,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4682.06,-864.67,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171601,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4684.48,-862.64,503.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171602,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4598.81,-959.1,502.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171603,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4595.86,-957.8,502.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171604,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4804.58,-1186.27,512.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171605,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4803.19,-1188.24,512.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171606,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4804.75,-1189.88,512.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171607,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4806.2,-1187.97,512.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171608,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5015.06,-991.25,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171609,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5018.6,-993.23,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171610,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5017.16,-990.12,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171611,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5015.82,-994.4,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171612,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5023.07,-1001.75,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171613,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5020.95,-1003.37,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171614,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5023.25,-999.6,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171615,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-5017.31,-1000.57,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171616,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-5018.77,-1003.38,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171617,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-5011.57,-1006.97,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171618,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-5010.82,-1005.3,503.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171623,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4610.69,-1123.34,501.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171624,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4634.48,-1113.25,501.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171625,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4628.21,-1134.49,501.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171626,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4632.59,-1169.81,501.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171627,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4624.23,-1150.43,501.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171628,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4623.18,-1055.84,500.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171629,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4606.99,-1114.95,511.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171630,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4608.79,-1113.57,511.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171631,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4607.04,-1111.92,511.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171632,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4605.18,-1113.36,511.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171633,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4896.83,-1012.27,504.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171634,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4904.64,-1000.83,504.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171635,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4879.56,-980.15,504.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171636,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4870.01,-990.16,504.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171638,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5031.0,-1252.47,505.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171639,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5023.4,-1261.69,505.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171640,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5048.86,-1280.78,501.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171641,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5026.75,-1289.01,507.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171642,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5054.79,-1273.57,501.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171643,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5058.56,-1250.43,507.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171644,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5071.54,-1288.02,512.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171645,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-5065.9,-1294.86,512.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171646,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4735.55,-1012.83,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171647,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4735.35,-1009.61,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171648,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4827.55,-919.39,502.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171649,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4827.11,-922.52,502.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171650,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5022.18,-1127.52,511.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171651,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5025.38,-1127.88,511.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171652,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-5037.57,-1104.63,501.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171653,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-5037.43,-1107.79,501.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171654,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5037.39,-1108.51,508.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171655,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5039.2,-1112.08,508.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171656,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5037.01,-1112.12,508.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171657,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5039.72,-1108.76,508.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171658,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5058.27,-1165.86,503.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171659,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-5055.12,-1165.15,503.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171660,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4775.48,-927.57,503.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171661,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4774.29,-924.57,503.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171664,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4969.41,-1278.77,501.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171665,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4971.16,-1277.57,501.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171666,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4966.4,-1285.25,501.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171667,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4965.73,-1287.7,501.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171668,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4963.39,-1287.29,501.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171669,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4963.88,-1285.02,501.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171670,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4976.34,-1283.11,510.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171671,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4973.88,-1282.49,510.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171672,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4976.54,-1280.59,510.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171673,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4974.25,-1280.15,510.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171678,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4758.79,-1216.12,510.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171679,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4757.44,-1218.91,510.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171680,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4712.93,-873.65,501.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171681,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4714.41,-876.43,501.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171682,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4714.32,-877.41,508.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171683,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4718.2,-879.13,508.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171684,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4715.5,-880.49,508.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171685,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4716.78,-876.26,508.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171686,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4650.05,-1123.46,501.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171687,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4650.19,-1120.79,501.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171688,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4651.12,-1131.64,508.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171689,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4651.06,-1128.31,508.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171690,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4653.37,-1129.94,508.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171691,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4649.2,-1129.97,508.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171692,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4826.51,-876.09,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171693,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4857.2,-879.59,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171694,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4830.09,-909.81,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171695,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4858.64,-916.32,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171696,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4941.36,-918.3,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171697,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4899.76,-968.25,501.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171698,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4912.94,-979.08,501.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171699,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-4910.38,-976.21,501.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171700,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4891.32,-883.55,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171701,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4916.48,-895.25,501.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171702,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4881.91,-955.41,501.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171703,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4857.61,-947.22,501.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171704,kind="object",names={enUS="Ironforge Armory"},flags=0,spawns={[[{0,-4887.03,-954.82,510.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171705,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4747.62,-1048.82,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171706,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4821.71,-1177.98,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171707,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4882.58,-1091.71,502.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171708,kind="object",names={enUS="The Military Ward"},flags=0,spawns={[[{0,-4866.08,-1108.47,504.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171709,kind="object",names={enUS="The High Seat"},flags=0,spawns={[[{0,-4865.38,-1107.33,504.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171710,kind="object",names={enUS="Hall of Explorers"},flags=0,spawns={[[{0,-4865.06,-1109.14,504.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171711,kind="object",names={enUS="The High Seat"},flags=0,spawns={[[{0,-4782.01,-1039.75,504.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171712,kind="object",names={enUS="Hall of Explorers"},flags=0,spawns={[[{0,-4780.26,-1040.27,504.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171713,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-4789.21,-1128.66,498.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171714,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-4792.54,-1127.9,498.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171715,kind="object",names={enUS="The Great Anvil"},flags=0,spawns={[[{0,-4799.36,-1107.18,498.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171716,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-4762.97,-1117.11,499.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171717,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-4807.86,-1130.18,499.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171722,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4809.95,-1003.43,510.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171723,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4810.09,-1006.53,510.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171724,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4705.47,-1107.0,504.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171725,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4707.96,-1106.05,504.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171726,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4704.68,-1109.01,504.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171727,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4710.65,-1109.76,504.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171728,kind="object",names={enUS="Dwarven High Back Chair"},flags=0,spawns={[[{0,-4710.05,-1106.66,504.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171729,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4723.9,-1055.38,504.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171730,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4831.98,-1184.63,502.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171731,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4834.0,-1183.99,502.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171732,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4823.24,-1187.74,502.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171733,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4825.41,-1189.06,502.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171734,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4824.4,-1191.44,502.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171735,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4822.32,-1190.1,502.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171736,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4838.07,-1187.07,509.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171737,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4839.2,-1185.15,509.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171738,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4841.6,-1185.98,509.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171739,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4826.54,-1190.02,509.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171740,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4828.48,-1191.12,509.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171741,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4827.69,-1193.53,509.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171742,kind="object",names={enUS="Potbelly Stove"},flags=0,spawns={[[{0,-4773.95,-1190.97,509.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171743,kind="object",names={enUS="Potbelly Stove"},flags=0,spawns={[[{0,-4772.97,-1193.28,509.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171744,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4597.54,-1014.79,511.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171745,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4596.31,-1018.27,511.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171746,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4863.04,-1172.48,504.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171747,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4860.68,-1170.29,504.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171748,kind="object",names={enUS="Berryfizz's Potions and Mixed Drinks"},flags=0,spawns={[[{0,-4845.31,-1247.75,506.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171749,kind="object",names={enUS="Things That Go Boom!"},flags=0,spawns={[[{0,-4844.61,-1282.68,505.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171750,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4839.75,-1286.23,501.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171751,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4828.33,-1287.59,501.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171752,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-4828.28,-1285.05,501.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171753,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4858.43,-1300.34,501.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171754,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4847.71,-1302.0,501.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171755,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4790.85,-1249.23,502.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171756,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4796.79,-1240.82,502.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171757,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4849.57,-1006.95,453.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171758,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4856.98,-997.96,453.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171759,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4811.94,-1030.88,438.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171760,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4820.3,-986.57,464.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171761,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4831.21,-973.33,464.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171762,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4820.14,-964.21,464.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171763,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4809.23,-977.44,464.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171764,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4883.28,-1055.7,502.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171765,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4643.84,-1021.33,501.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171766,kind="object",names={enUS="The Great Forge"},flags=0,spawns={[[{0,-4676.62,-940.11,504.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171767,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4695.73,-874.0,501.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171768,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4707.69,-898.56,501.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171769,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4733.11,-941.82,501.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171770,kind="object",names={enUS="Longberry's Reagents"},flags=0,spawns={[[{0,-4710.98,-941.69,504.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171771,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4687.63,-1007.01,502.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171772,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4690.03,-1008.18,502.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171773,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4679.67,-1004.79,508.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171774,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4682.76,-1006.04,508.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171775,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4680.37,-1007.54,508.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171776,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4681.97,-1003.68,508.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171938,kind="object",names={enUS="Cactus Apple"},flags=0,spawns={[[{1,-696.94,-4355.8,54.18},{1,-364.98,-4333.73,55.19},{1,-413.36,-4058.05,52.31},{1,-523.08,-4182.39,76.94},{1,-260.52,-4211.04,58.73},{1,-475.43,-4323.95,44.02},{1,-255.69,-4160.31,55.86},{1,-261.12,-4159.08,54.93},{1,-183.5,-4181.8,80.82},{1,-482.64,-4083.92,65.42},{1,-298.44,-4332.24,56.6},{1,-330.87,-4393.1,58.53},{1,-489.84,-4464.14,51.98},{1,-182.64,-4183.35,81.11},{1,-489.68,-4089.52,64.56},{1,-317.6,-4105.12,54.33},{1,-408.21,-4395.52,42.77},{1,-322.21,-4438.69,56.77},{1,-601.58,-4075.62,75.86},{1,-427.71,-4185.25,50.45},{1,-674.29,-4300.25,44.95},{1,-317.47,-4438.41,57.44},{1,-407.97,-4061.42,51.86},{1,-413.09,-4398.37,43.59},{1,-469.63,-4378.43,48.38},{1,-422.69,-4187.55,51.65},{1,-746.49,-4276.66,43.77},{1,-516.89,-4187.04,77.14},{1,-423.57,-4175.42,50.84},{1,-406.41,-4460.83,51.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171939,kind="object",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,3866.65,-1000.02,244.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171940,kind="object",names={enUS="Cleansed Songflower"},flags=0,spawns={[[{1,3866.73,-999.98,244.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171941,kind="object",names={enUS="Keg Trap"},flags=0,spawns={[[{230,848.11,-194.88,-43.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171942,kind="object",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,4233.32,-1133.32,322.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=171943,kind="object",names={enUS="Cleansed Songflower"},flags=0,spawns={[[{1,4233.32,-1133.32,322.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172619,kind="object",names={enUS="Un'Goro Flat Rock"},flags=0,spawns={[[{1,-7197.65,-2423.59,-220.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172911,kind="object",names={enUS="The Black Anvil"},flags=0,spawns={[[{230,895.11,-273.56,-71.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172941,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1766.3,-4497.01,44.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172942,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1798.63,-4496.64,45.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172944,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1952.68,-4429.13,24.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172945,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1736.65,-4476.9,32.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172946,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1826.98,-4508.03,21.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172947,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1901.55,-4439.03,49.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172948,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1855.11,-4474.31,47.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172949,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1919.03,-4453.21,23.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172950,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1954.33,-4372.81,22.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172951,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1915.35,-4417.57,21.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172952,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1746.71,-4415.49,36.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172953,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1733.02,-4424.7,36.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172954,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1800.97,-4513.69,21.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172955,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1871.62,-4521.0,26.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172956,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1900.65,-4386.07,48.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172957,kind="object",names={enUS="Valley of Wisdom"},flags=0,spawns={[[{1,1494.56,-4423.78,26.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172958,kind="object",names={enUS="Valley of Honor"},flags=0,spawns={[[{1,1494.56,-4423.78,25.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172959,kind="object",names={enUS="The Drag"},flags=0,spawns={[[{1,1494.66,-4423.75,24.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172960,kind="object",names={enUS="Cleft of Shadow"},flags=0,spawns={[[{1,1500.39,-4423.78,26.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172961,kind="object",names={enUS="Valley of Spirits"},flags=0,spawns={[[{1,1500.39,-4423.78,25.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172962,kind="object",names={enUS="Valley of Wisdom"},flags=0,spawns={[[{1,1724.03,-4375.56,34.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172963,kind="object",names={enUS="The Drag"},flags=0,spawns={[[{1,1724.03,-4375.56,33.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172964,kind="object",names={enUS="Valley of Honor"},flags=0,spawns={[[{1,1724.08,-4375.65,32.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172965,kind="object",names={enUS="Valley of Spirits"},flags=0,spawns={[[{1,1666.79,-4391.71,24.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172966,kind="object",names={enUS="Valley of Spirits"},flags=0,spawns={[[{1,1665.11,-4318.87,65.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172967,kind="object",names={enUS="Valley of Spirits"},flags=0,spawns={[[{1,1732.3,-4357.58,34.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172968,kind="object",names={enUS="Valley of Spirits"},flags=0,spawns={[[{1,1695.05,-4290.51,34.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172969,kind="object",names={enUS="Valley of Spirits"},flags=0,spawns={[[{1,1675.1,-4248.63,54.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172970,kind="object",names={enUS="Valley of Spirits"},flags=0,spawns={[[{1,1568.39,-4200.61,46.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172971,kind="object",names={enUS="Talon Gate"},flags=0,spawns={[[{1,1569.01,-4200.2,45.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172972,kind="object",names={enUS="Talon Gate"},flags=0,spawns={[[{1,1675.07,-4248.65,52.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172973,kind="object",names={enUS="Cleft of Shadow"},flags=0,spawns={[[{1,1675.93,-4248.12,53.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172974,kind="object",names={enUS="Valley of Wisdom"},flags=0,spawns={[[{1,1675.95,-4248.22,54.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172975,kind="object",names={enUS="Cleft of Shadow"},flags=0,spawns={[[{1,1766.85,-4223.18,43.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172976,kind="object",names={enUS="Valley of Wisdom"},flags=0,spawns={[[{1,1767.18,-4222.86,44.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172977,kind="object",names={enUS="The Drag"},flags=0,spawns={[[{1,1767.18,-4222.86,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172978,kind="object",names={enUS="Thrall's Fortress"},flags=0,spawns={[[{1,1918.0,-4294.39,31.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172979,kind="object",names={enUS="The Drag"},flags=0,spawns={[[{1,1918.12,-4295.11,31.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172980,kind="object",names={enUS="Cleft of Shadow"},flags=0,spawns={[[{1,1917.55,-4294.4,30.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172981,kind="object",names={enUS="Valley of Honor"},flags=0,spawns={[[{1,1918.19,-4295.18,29.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172982,kind="object",names={enUS="Valley of Strength"},flags=0,spawns={[[{1,1880.33,-4535.97,30.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172983,kind="object",names={enUS="Cleft of Shadow"},flags=0,spawns={[[{1,1880.71,-4535.49,30.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172984,kind="object",names={enUS="Valley of Honor"},flags=0,spawns={[[{1,1881.27,-4536.24,29.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172985,kind="object",names={enUS="Valley of Wisdom"},flags=0,spawns={[[{1,1881.18,-4535.69,30.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172986,kind="object",names={enUS="Orgrimmar Main Gate"},flags=0,spawns={[[{1,1880.33,-4535.97,29.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172987,kind="object",names={enUS="Cleft of Shadow"},flags=0,spawns={[[{1,1886.24,-4484.23,23.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172988,kind="object",names={enUS="Valley of Strength"},flags=0,spawns={[[{1,1885.63,-4484.75,24.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172989,kind="object",names={enUS="Valley of Honor"},flags=0,spawns={[[{1,1886.38,-4485.16,22.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172990,kind="object",names={enUS="Valley of Wisdom"},flags=0,spawns={[[{1,1886.59,-4484.65,24.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172991,kind="object",names={enUS="Orgrimmar Main Gate"},flags=0,spawns={[[{1,1885.63,-4484.75,23.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172992,kind="object",names={enUS="The Drag"},flags=0,spawns={[[{1,1917.91,-4659.26,33.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172993,kind="object",names={enUS="Valley of Strength"},flags=0,spawns={[[{1,1766.42,-4222.41,44.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172994,kind="object",names={enUS="Orgrimmar Main Gate"},flags=0,spawns={[[{1,1766.42,-4222.41,43.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172995,kind="object",names={enUS="Valley of Spirits"},flags=0,spawns={[[{1,1766.28,-4222.36,42.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172996,kind="object",names={enUS="Valley of Strength"},flags=0,spawns={[[{1,1569.15,-4200.98,46.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=172997,kind="object",names={enUS="Orgrimmar Main Gate"},flags=0,spawns={[[{1,1569.15,-4200.98,44.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173006,kind="object",names={enUS="Spiritfury Reagents"},flags=0,spawns={[[{1,1729.76,-4315.75,29.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173007,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1722.65,-4204.29,51.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173008,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1457.86,-4427.24,25.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173009,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1428.53,-4412.34,25.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173010,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1430.61,-4430.64,25.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173011,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1426.41,-4394.38,25.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173012,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1438.43,-4373.89,25.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173013,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1408.85,-4359.43,25.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173014,kind="object",names={enUS="Meat Rack"},flags=0,spawns={[[{1,1784.89,-4495.34,45.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173015,kind="object",names={enUS="Meat Rack"},flags=0,spawns={[[{1,1782.19,-4497.99,44.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173016,kind="object",names={enUS="Borstan's Firepit"},flags=0,spawns={[[{1,1763.44,-4494.94,44.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173017,kind="object",names={enUS="Gotri's Travelling Gear"},flags=0,spawns={[[{1,1761.81,-4511.88,26.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173018,kind="object",names={enUS="Magar's Cloth Goods"},flags=0,spawns={[[{1,1814.15,-4540.27,21.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173019,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1757.45,-4533.91,28.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173020,kind="object",names={enUS="Jandi's Arboretum"},flags=0,spawns={[[{1,1885.8,-4454.53,50.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173021,kind="object",names={enUS="Yelmak's Alchemy and Potions"},flags=0,spawns={[[{1,1942.49,-4481.45,25.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173022,kind="object",names={enUS="Godan's Runeworks"},flags=0,spawns={[[{1,1927.56,-4421.84,22.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173023,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1929.07,-4499.71,27.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173024,kind="object",names={enUS="Droffers And Sons Salvage"},flags=0,spawns={[[{1,1925.88,-4502.0,27.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173025,kind="object",names={enUS="Stranglethorn Imported Fruits"},flags=0,spawns={[[{1,1773.82,-4215.27,39.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173026,kind="object",names={enUS="Meat Rack"},flags=0,spawns={[[{1,1768.76,-4482.94,45.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173027,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1776.2,-4480.38,45.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173028,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1786.78,-4508.49,27.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173029,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1778.94,-4495.76,27.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173030,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1791.09,-4557.93,22.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173031,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1815.54,-4556.47,22.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173032,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1796.53,-4575.21,22.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173033,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1813.52,-4574.06,22.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173034,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1865.54,-4559.36,24.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173035,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1844.26,-4568.07,24.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173036,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1841.13,-4458.72,47.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173037,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1833.63,-4472.11,47.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173038,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1920.52,-4570.01,33.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173039,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1920.58,-4591.22,33.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173040,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1901.62,-4593.54,33.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173041,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1886.24,-4603.91,33.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173042,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1896.28,-4618.79,33.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173043,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1854.7,-4546.16,25.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173044,kind="object",names={enUS="Kodohide Leatherworkers"},flags=0,spawns={[[{1,1837.78,-4552.43,22.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173045,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1912.65,-4547.59,30.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173046,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1894.74,-4559.66,30.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173047,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{1,1894.97,-4553.88,29.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173048,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1916.48,-4428.22,24.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173049,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1956.85,-4468.36,42.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173050,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1968.63,-4463.09,25.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173051,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1956.14,-4470.62,25.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173052,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1956.55,-4468.75,35.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173053,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1909.75,-4461.53,53.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173054,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1933.28,-4510.89,29.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173055,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1922.93,-4518.17,29.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173056,kind="object",names={enUS="Asoran's Market"},flags=0,spawns={[[{1,1910.85,-4321.73,21.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173057,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1938.21,-4277.06,30.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173058,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1920.61,-4279.69,30.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173059,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1884.1,-4312.75,23.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173060,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1886.55,-4328.41,23.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173061,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1875.4,-4320.84,32.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173062,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1788.69,-4201.4,40.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173063,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,2021.61,-4688.13,25.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173064,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,2048.72,-4812.21,22.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173065,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,2057.71,-4798.63,22.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173066,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,2052.75,-4806.18,22.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173067,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2103.47,-4676.45,44.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173068,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2023.87,-4656.08,27.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173069,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1965.15,-4733.15,49.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173070,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2051.75,-4734.88,26.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173071,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2063.59,-4700.42,37.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173072,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2092.57,-4721.56,40.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173073,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2065.84,-4804.09,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173074,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2102.43,-4706.35,40.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173075,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1941.16,-4695.53,29.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173076,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1893.41,-4697.28,37.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173077,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1917.28,-4759.56,34.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173078,kind="object",names={enUS="Arms of Legend"},flags=0,spawns={[[{1,2083.53,-4820.11,23.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173079,kind="object",names={enUS="Kiro's Harnesses"},flags=0,spawns={[[{1,1884.89,-4686.29,36.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173080,kind="object",names={enUS="Orgrimmar Bowyer"},flags=0,spawns={[[{1,1918.08,-4754.23,33.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173081,kind="object",names={enUS="Red Canyon Mining"},flags=0,spawns={[[{1,2012.51,-4709.56,25.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173082,kind="object",names={enUS="Nogg's Machine Shop"},flags=0,spawns={[[{1,2038.61,-4729.11,25.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173083,kind="object",names={enUS="The Burning Anvil"},flags=0,spawns={[[{1,2069.84,-4823.96,23.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173084,kind="object",names={enUS="Hall of the Brave"},flags=0,spawns={[[{1,1951.54,-4737.43,48.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173085,kind="object",names={enUS="Hunter's Hall"},flags=0,spawns={[[{1,2096.93,-4652.21,49.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173086,kind="object",names={enUS="Lumak's Fishing"},flags=0,spawns={[[{1,1999.51,-4644.98,25.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173087,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1871.92,-4699.32,39.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173088,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1882.76,-4718.2,39.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173089,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1911.25,-4791.89,36.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173090,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1904.41,-4773.03,36.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173091,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2034.78,-4710.6,26.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173092,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2046.44,-4756.55,29.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173093,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2030.85,-4740.4,29.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173094,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,2056.67,-4836.1,24.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173095,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,2051.63,-4838.97,24.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173096,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2056.66,-4846.36,24.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173097,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2107.63,-4834.74,24.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173098,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2088.97,-4827.37,24.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173099,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2035.21,-4638.21,29.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173100,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2022.51,-4635.41,29.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173101,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1750.06,-4258.67,27.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173102,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1733.05,-4285.26,16.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173103,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1855.12,-4422.16,6.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173104,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1888.35,-4416.65,11.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173105,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1888.19,-4451.45,19.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173106,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1636.69,-4351.04,4.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173107,kind="object",names={enUS="Orc Cooker"},flags=0,spawns={[[{1,1620.57,-4305.25,3.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173108,kind="object",names={enUS="Meat Rack"},flags=0,spawns={[[{1,1627.12,-4299.51,3.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173109,kind="object",names={enUS="Meat Rack"},flags=0,spawns={[[{1,1611.8,-4302.14,3.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173110,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1629.5,-4301.75,3.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173111,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1615.66,-4314.0,3.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173112,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1516.76,-4349.4,18.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173113,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1581.33,-4295.08,26.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173114,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1635.84,-4450.78,15.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173115,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1639.73,-4438.38,15.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173116,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1742.33,-4314.65,33.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173117,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1703.04,-4266.29,33.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173118,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1993.18,-4802.81,56.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173119,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1984.04,-4806.71,56.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173120,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1975.43,-4803.2,56.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173121,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1996.23,-4794.01,56.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173122,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1983.14,-4781.51,56.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173123,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1973.83,-4786.46,56.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173125,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1676.38,-4336.09,32.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173127,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1927.89,-4156.86,40.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173128,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1915.93,-4157.83,40.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173129,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1891.22,-4154.87,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173130,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1897.49,-4167.99,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173131,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1905.06,-4174.18,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173132,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1927.4,-4180.39,40.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173133,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1941.7,-4171.87,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173134,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1947.82,-4164.22,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173135,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1952.79,-4150.57,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173136,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1920.19,-4180.52,40.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173137,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1934.18,-4217.94,42.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173138,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1918.4,-4219.04,42.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173139,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1912.47,-4210.89,42.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173140,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1913.95,-4228.37,42.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173141,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1940.42,-4226.31,42.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173142,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1938.89,-4208.65,42.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173143,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1928.46,-4198.14,41.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173144,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1921.37,-4198.65,41.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173145,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1920.59,-4184.83,41.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173146,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1927.67,-4184.3,41.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173147,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1914.64,-4135.08,40.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173148,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1926.6,-4134.1,40.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173149,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1937.86,-4121.46,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173150,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1945.58,-4127.67,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173151,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1924.28,-4116.57,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173152,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1914.41,-4117.59,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173153,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1901.38,-4123.78,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173154,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1895.1,-4131.42,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173155,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1890.28,-4145.08,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173156,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1951.69,-4140.78,43.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173157,kind="object",names={enUS="Skyfury Staves"},flags=0,spawns={[[{1,1594.85,-4106.7,32.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173158,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1788.38,-3998.3,53.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173159,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1576.84,-4098.22,36.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173160,kind="object",names={enUS="Spirit Lodge"},flags=0,spawns={[[{1,1543.78,-4173.82,40.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173161,kind="object",names={enUS="Darkbriar Lodge"},flags=0,spawns={[[{1,1524.85,-4219.19,41.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173162,kind="object",names={enUS="Survival of the Fittest"},flags=0,spawns={[[{1,1476.59,-4146.67,40.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173163,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1776.04,-4277.56,7.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173164,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1743.32,-4327.31,5.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173165,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1804.12,-4294.39,5.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173166,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1760.99,-4301.22,6.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173167,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1794.18,-4301.78,4.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173168,kind="object",names={enUS="The Slow Blade"},flags=0,spawns={[[{1,1763.93,-4317.85,6.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173169,kind="object",names={enUS="Rekkul's Poisons"},flags=0,spawns={[[{1,1807.5,-4290.3,5.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173170,kind="object",names={enUS="Shadowswift Brotherhood"},flags=0,spawns={[[{1,1770.24,-4294.3,6.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173171,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1779.92,-4369.31,-16.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173172,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1827.71,-4324.88,-15.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173173,kind="object",names={enUS="Shadowdeep Reagents"},flags=0,spawns={[[{1,1831.88,-4339.11,-15.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173174,kind="object",names={enUS="Dark Earth Fungus and Mushrooms"},flags=0,spawns={[[{1,1780.97,-4365.1,-16.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173175,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1804.83,-4309.08,-11.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173176,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1769.61,-4333.75,-8.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173177,kind="object",names={enUS="Ironwood Staves and Wands"},flags=0,spawns={[[{1,1818.26,-4316.23,-11.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173178,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2139.87,-4731.3,50.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173179,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2131.42,-4744.47,50.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173180,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2188.85,-4744.81,55.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173181,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2182.04,-4787.51,55.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173182,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2193.79,-4733.5,67.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173183,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2179.63,-4730.01,67.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173184,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2153.22,-4740.77,67.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173185,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2156.99,-4792.74,67.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173186,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2147.59,-4781.6,67.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173187,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2184.68,-4799.56,67.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173188,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2212.18,-4755.3,67.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173189,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2206.41,-4775.41,64.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173190,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2164.83,-4783.25,55.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173191,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2200.26,-4758.37,55.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173192,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2200.15,-4785.75,64.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173193,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2212.03,-4786.6,64.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173194,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2145.53,-4753.15,67.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173195,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2141.06,-4789.56,56.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173196,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,2184.29,-4720.51,56.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173197,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1568.64,-4408.59,7.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173198,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1555.24,-4384.33,3.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173199,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1537.42,-4377.83,16.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173200,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1520.58,-4428.06,17.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173202,kind="object",names={enUS="Soran's Leather and Steel Armory"},flags=0,spawns={[[{1,1585.99,-4449.31,5.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173203,kind="object",names={enUS="Orgrimmar General Store"},flags=0,spawns={[[{1,1526.93,-4366.51,17.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173204,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1570.73,-4355.52,1.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173205,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1604.9,-4343.5,3.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173206,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1596.16,-4385.23,9.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173207,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1548.71,-4325.49,20.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173208,kind="object",names={enUS="Meat Rack"},flags=0,spawns={[[{1,1617.57,-4322.31,2.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173209,kind="object",names={enUS="Meat Rack"},flags=0,spawns={[[{1,1637.32,-4311.27,0.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173210,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1685.0,-4344.48,61.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173211,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1657.96,-4309.97,2.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173212,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1665.07,-4325.22,61.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173213,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1682.25,-4323.06,61.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173214,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1661.73,-4339.47,61.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173215,kind="object",names={enUS="The Shattered Axe"},flags=0,spawns={[[{1,1613.34,-4346.47,4.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173216,kind="object",names={enUS="Bank of Orgrimmar"},flags=0,spawns={[[{1,1613.29,-4388.24,10.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173217,kind="object",names={enUS="The Chophouse"},flags=0,spawns={[[{1,1625.36,-4322.42,1.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173218,kind="object",names={enUS="Boomstick Imports"},flags=0,spawns={[[{1,1677.2,-4410.67,19.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173219,kind="object",names={enUS="The Skytower"},flags=0,spawns={[[{1,1653.82,-4350.22,26.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173220,kind="object",names={enUS="Horde Embassy"},flags=0,spawns={[[{1,1573.01,-4308.58,22.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173221,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{1,1615.58,-4391.6,10.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173222,kind="object",names={enUS="Orgrimmar Auction House"},flags=0,spawns={[[{1,1671.67,-4426.38,17.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173223,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1644.12,-4376.15,12.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173224,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1637.6,-4361.3,12.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173225,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1618.12,-4365.36,12.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173226,kind="object",names={enUS="Mighty Blaze"},flags=0,spawns={[[{1,1626.66,-4387.85,12.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173232,kind="object",names={enUS="Blacksmithing Plans"},flags=0,spawns={[[{230,1107.97,-156.91,-74.36},{230,709.66,57.0,-44.14},{230,860.41,36.97,-53.64},{230,793.13,-32.26,-52.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173234,kind="object",names={enUS="Blacksmithing Plans"},flags=0,spawns={[[{230,852.16,-327.89,-49.37},{230,686.84,-8.78,-58.84},{230,631.13,-70.6,-44.45},{230,388.33,-159.25,-64.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173265,kind="object",names={enUS="Wooden Outhouse"},flags=0,spawns={[[{0,-7024.78,-1786.5,265.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173266,kind="object",names={enUS="Goodsteel Ledger"},flags=0,spawns={[[{0,-7025.07,-1784.32,265.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173284,kind="object",names={enUS="Corrupted Whipper Root"},flags=0,spawns={[[{1,6433.25,-1266.62,383.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173324,kind="object",names={enUS="Corrupted Night Dragon"},flags=0,spawns={[[{1,5966.68,-1266.65,381.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173325,kind="object",names={enUS="Cleansed Night Dragon"},flags=0,spawns={[[{1,5966.65,-1266.66,381.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173326,kind="object",names={enUS="Cleansed Windblossom"},flags=0,spawns={[[{1,6233.33,-1533.32,441.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=173327,kind="object",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,6233.34,-1533.33,441.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174045,kind="object",names={enUS="The Black Forge"},flags=0,spawns={[[{230,1211.41,-443.72,-102.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174407,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,359.07,-122.45,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174408,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,356.27,-123.49,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174409,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,356.92,-121.02,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174410,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,358.28,-124.57,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174411,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,571.65,-84.37,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174412,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,574.87,-100.65,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174413,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,571.92,-103.17,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174414,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,578.09,-100.77,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174415,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,565.6,-100.67,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174416,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,562.38,-100.63,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174417,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,556.02,-103.13,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174418,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,558.99,-103.13,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174419,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,568.03,-95.25,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174420,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,564.94,-95.26,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174421,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,568.03,-84.59,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174422,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,564.94,-84.61,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174423,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,564.94,-93.13,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174424,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,564.94,-86.96,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174425,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,568.03,-86.94,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174426,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,568.03,-93.45,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174427,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,572.02,-93.24,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174428,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,571.63,-96.32,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174429,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,714.68,46.49,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174430,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,711.07,49.35,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174431,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,711.07,55.86,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174432,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,707.99,55.84,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174433,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,707.99,49.67,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174434,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,707.99,58.19,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174435,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,711.07,58.21,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174436,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,707.99,47.54,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174437,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,711.07,47.55,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174438,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,714.7,58.43,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174439,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,705.43,42.17,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174440,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,708.65,42.13,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174441,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,717.91,42.16,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174442,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,715.07,49.56,-45.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174443,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,714.97,39.63,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174444,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,721.14,42.03,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174445,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,699.07,39.67,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174446,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,702.03,39.67,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174447,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,831.31,-165.4,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174448,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,826.89,-170.86,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174449,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,823.45,-165.34,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174450,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,820.84,-166.99,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174451,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,824.11,-172.22,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174452,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,819.59,-164.99,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174453,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,822.2,-163.34,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174454,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,825.24,-174.03,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174455,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,827.85,-172.38,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174456,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,812.78,-171.89,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174457,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,816.7,-178.89,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174458,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,818.06,-181.82,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174459,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,830.01,-162.58,-49.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174460,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,822.98,-182.3,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174461,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,860.21,-171.95,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174462,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,844.28,-189.47,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174463,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,857.41,-173.56,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174464,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,825.5,-180.73,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174465,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,868.34,-145.55,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174466,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,870.34,-162.51,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174467,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,861.17,-139.93,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174468,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,858.56,-141.57,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174469,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,867.55,-163.88,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174470,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,857.32,-139.58,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174471,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,859.92,-137.93,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174472,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,868.68,-165.69,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174473,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,871.29,-164.04,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174474,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,862.88,-135.83,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174475,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,870.39,-169.87,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174476,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,872.21,-172.53,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174477,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,865.75,-143.84,-49.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174478,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,865.29,-177.09,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174479,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,886.16,-164.35,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174480,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,878.79,-168.69,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174481,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,883.36,-165.95,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174482,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,867.8,-175.51,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174483,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,858.46,-164.22,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174484,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,858.87,-166.32,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=174485,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,861.83,-165.58,-49.74}]]}}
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
