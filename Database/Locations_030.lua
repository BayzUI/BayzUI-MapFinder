BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149410,kind="object",names={enUS="Light of Retribution"},flags=0,spawns={[[{0,-6681.09,-1194.03,239.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149412,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4857.79,-1232.98,501.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149413,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4950.79,-1025.79,501.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149417,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4830.92,-1011.86,502.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149418,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4848.26,-937.49,501.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149419,kind="object",names={enUS="Meat Smoker"},flags=0,spawns={[[{0,-5056.14,-258.08,441.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149420,kind="object",names={enUS="Ani"},flags=0,spawns={[[{1,3490.97,-5131.95,85.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149424,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9213.11,-2061.77,78.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149431,kind="object",names={enUS="forcefield"},flags=0,spawns={[[{109,-518.15,-85.24,-74.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149432,kind="object",names={enUS="DOOR1"},flags=0,spawns={[[{109,-518.38,276.62,-90.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149433,kind="object",names={enUS="DOOR2"},flags=0,spawns={[[{109,-415.71,276.62,-90.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149480,kind="object",names={enUS="Rune of Jin'yael"},flags=0,spawns={[[{1,3642.44,-5283.04,90.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149481,kind="object",names={enUS="Rune of Beth'Amara"},flags=0,spawns={[[{1,3543.91,-5148.91,82.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149482,kind="object",names={enUS="Rune of Markri"},flags=0,spawns={[[{1,3465.71,-5272.91,89.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149483,kind="object",names={enUS="Rune of Sael'hai"},flags=0,spawns={[[{1,3172.75,-5426.29,90.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=149502,kind="object",names={enUS="Hoard of the Black Dragonflight"},flags=0,spawns={[[{0,-6679.93,-1189.67,240.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150075,kind="object",names={enUS="Wanted Poster"},flags=0,spawns={[[{1,-7118.87,-3795.27,8.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150079,kind="object",names={enUS="Mithril Deposit"},flags=0,spawns={[[{0,-10678.0,-3063.91,19.33},{0,-10552.4,-3171.3,5.98},{0,-10857.4,-3167.36,47.14},{0,-10530.1,-3547.74,-9.49},{0,-10625.0,-3655.0,-15.69},{0,-10503.3,-3453.36,-14.0},{0,-10718.5,-3096.47,35.69},{0,-10613.0,-3328.92,-7.07},{0,-10673.9,-3564.52,-33.58},{0,-10732.7,-3276.7,-10.67},{0,-10544.9,-3499.9,-10.42},{0,-10776.8,-3546.58,-27.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150080,kind="object",names={enUS="Gold Vein"},flags=0,spawns={[[{0,-10678.0,-3063.91,19.33},{0,-10552.4,-3171.3,5.98},{0,-10857.4,-3167.36,47.14},{0,-10530.1,-3547.74,-9.49},{0,-10625.0,-3655.0,-15.69},{0,-10503.3,-3453.36,-14.0},{0,-10718.5,-3096.47,35.69},{0,-10613.0,-3328.92,-7.07},{0,-10673.9,-3564.52,-33.58},{0,-10732.7,-3276.7,-10.67},{0,-10544.9,-3499.9,-10.42},{0,-10776.8,-3546.58,-27.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150081,kind="object",names={enUS="Truesilver Deposit"},flags=0,spawns={[[{0,-10678.0,-3063.91,19.33},{0,-10552.4,-3171.3,5.98},{0,-10857.4,-3167.36,47.14},{0,-10530.1,-3547.74,-9.49},{0,-10625.0,-3655.0,-15.69},{0,-10503.3,-3453.36,-14.0},{0,-10718.5,-3096.47,35.69},{0,-10613.0,-3328.92,-7.07},{0,-10673.9,-3564.52,-33.58},{0,-10732.7,-3276.7,-10.67},{0,-10544.9,-3499.9,-10.42},{0,-10776.8,-3546.58,-27.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150082,kind="object",names={enUS="Small Thorium Vein"},flags=0,spawns={[[{0,-10678.0,-3063.91,19.33},{0,-10552.4,-3171.3,5.98},{0,-10857.4,-3167.36,47.14},{0,-10530.1,-3547.74,-9.49},{0,-10625.0,-3655.0,-15.69},{0,-10503.3,-3453.36,-14.0},{0,-10718.5,-3096.47,35.69},{0,-10613.0,-3328.92,-7.07},{0,-10673.9,-3564.52,-33.58},{0,-10732.7,-3276.7,-10.67},{0,-10544.9,-3499.9,-10.42},{0,-10776.8,-3546.58,-27.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150086,kind="object",names={enUS="Makeshift Helipad"},flags=0,spawns={[[{1,2253.68,-7221.79,10.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150087,kind="object",names={enUS="Burbik's Supplies"},flags=0,spawns={[[{0,-4725.75,-1090.37,505.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150137,kind="object",names={enUS="Door"},flags=0,spawns={[[{0,-6355.19,-2079.83,243.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150138,kind="object",names={enUS="Door"},flags=0,spawns={[[{0,-6034.97,-2488.73,311.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150140,kind="object",names={enUS="Arcane Focusing Crystal"},flags=0,spawns={[[{1,4280.73,-6291.0,95.57},{1,4275.73,-6296.56,95.56},{1,4282.6,-6298.72,95.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=150713,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,4261.92,-6274.79,90.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151286,kind="object",names={enUS="Kaldorei Tome of Summoning"},flags=0,spawns={[[{1,4283.19,-6294.65,96.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151951,kind="object",names={enUS="Idol Oven Fire"},flags=0,spawns={[[{129,2586.83,937.34,54.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151952,kind="object",names={enUS="Idol Cup Fire"},flags=0,spawns={[[{129,2579.3,933.34,63.88},{129,2590.95,944.9,63.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151953,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8883.07,-155.2,81.93},{0,1765.7,-5396.68,82.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151954,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8920.58,-208.07,89.16},{0,1736.92,-5454.77,89.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151955,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8888.92,-151.53,81.93},{0,1759.35,-5393.98,82.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151956,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8861.49,-180.36,81.94},{0,1790.95,-5418.15,82.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151957,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8847.94,-187.0,81.92},{0,1805.37,-5422.6,82.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151958,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8917.3,-164.07,81.93},{0,1733.28,-5410.8,82.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151959,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8853.78,-180.46,81.94},{0,1798.57,-5417.04,82.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151960,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8882.17,-188.22,81.94},{0,1771.75,-5429.15,82.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151961,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8873.38,-172.74,81.94},{0,1778.01,-5412.49,82.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151962,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8866.22,-175.56,81.94},{0,1785.52,-5414.15,82.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151963,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8874.48,-171.57,89.29},{0,1776.74,-5411.5,89.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151964,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8876.24,-191.12,89.29},{0,1778.06,-5431.09,89.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151965,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8910.39,-167.96,113.15},{0,1740.71,-5413.56,113.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151966,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8911.89,-182.81,81.93},{0,1741.55,-5428.46,82.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151967,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8849.78,-192.78,89.32},{0,1804.46,-5428.6,89.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151968,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8889.9,-162.1,113.12},{0,1760.03,-5404.57,113.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151969,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8905.3,-182.08,113.12},{0,1747.94,-5426.71,113.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151970,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8912.84,-189.94,89.15},{0,1741.73,-5435.66,89.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151971,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8899.14,-195.71,89.15},{0,1756.17,-5439.21,89.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151972,kind="object",names={enUS="Wooden Bench"},flags=0,spawns={[[{0,-8905.1,-210.85,89.15},{0,1752.64,-5455.09,89.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151973,kind="object",names={enUS="Idol Mouth Fire"},flags=0,spawns={[[{129,2582.49,941.55,64.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151974,kind="object",names={enUS="Gadgetzan"},flags=0,spawns={[[{1,-6947.41,-3722.05,47.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151975,kind="object",names={enUS="Steamwheedle Port"},flags=0,spawns={[[{1,-6947.56,-3721.54,46.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151976,kind="object",names={enUS="Shimmering Flats"},flags=0,spawns={[[{1,-6946.26,-3722.2,45.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151977,kind="object",names={enUS="Shimmering Flats"},flags=0,spawns={[[{1,-7070.47,-3756.78,8.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151978,kind="object",names={enUS="Gadgetzan"},flags=0,spawns={[[{1,-7070.33,-3757.64,9.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151979,kind="object",names={enUS="Steamwheedle Port"},flags=0,spawns={[[{1,-7069.45,-3757.33,9.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151980,kind="object",names={enUS="Shimmering Flats"},flags=0,spawns={[[{1,-7079.28,-3799.45,8.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151981,kind="object",names={enUS="Steamwheedle Port"},flags=0,spawns={[[{1,-7078.09,-3800.28,9.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151982,kind="object",names={enUS="Gadgetzan"},flags=0,spawns={[[{1,-7078.33,-3800.17,8.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151983,kind="object",names={enUS="Gadgetzan"},flags=0,spawns={[[{1,-6949.26,-4786.35,6.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=151984,kind="object",names={enUS="Steamwheedle Port"},flags=0,spawns={[[{1,-6948.1,-4786.37,6.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152032,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6831.79,-1226.23,240.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152033,kind="object",names={enUS="Stone Anvil"},flags=0,spawns={[[{0,-6828.09,-1220.51,240.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152034,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-6831.69,-1222.37,240.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152035,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-7219.7,-1236.47,254.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152036,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6796.31,-1086.7,243.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152037,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6858.24,-1172.34,240.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152038,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6740.06,-1257.47,246.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152039,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6683.8,-1163.12,240.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152040,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6705.27,-1281.97,240.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152041,kind="object",names={enUS="Stone Anvil"},flags=0,spawns={[[{0,-6744.2,-1246.11,246.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152042,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-6745.46,-1248.99,246.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152043,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6596.88,-1864.24,244.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152044,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6689.93,-1419.03,242.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152045,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-6686.63,-1428.49,241.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152046,kind="object",names={enUS="Stone Anvil"},flags=0,spawns={[[{0,-6689.93,-1426.46,241.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152093,kind="object",names={enUS="Talon Den"},flags=0,spawns={[[{1,2511.77,1986.62,347.7},{1,2501.17,1911.33,344.06},{1,2403.67,1809.85,359.99},{1,2445.36,1994.02,339.37},{1,2457.19,1931.27,362.05},{1,2470.74,1863.08,348.47},{1,2460.92,1798.0,352.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152094,kind="object",names={enUS="Hyacinth Mushroom"},flags=0,spawns={[[{1,10328.4,593.56,1333.13},{1,10336.7,632.36,1329.06},{1,10521.0,1103.35,1335.61},{1,10805.6,713.68,1336.18},{1,10469.0,1075.79,1336.42},{1,10678.7,815.35,1324.22},{1,10416.6,1038.97,1335.62},{1,10380.4,494.98,1334.13},{1,10355.8,617.69,1328.6},{1,10502.9,1066.79,1326.02},{1,10246.8,733.19,1351.85},{1,10275.8,785.1,1341.64},{1,10231.6,811.77,1353.23},{1,10482.6,1045.08,1326.4},{1,10549.0,1078.95,1324.49},{1,10473.6,1033.94,1326.3},{1,10356.7,705.12,1327.86},{1,10423.7,831.66,1318.99},{1,10439.0,570.62,1336.44},{1,10547.7,1029.52,1324.01},{1,10330.2,742.57,1330.22},{1,10366.7,1042.07,1342.14},{1,10276.0,892.48,1336.67},{1,10269.1,771.64,1345.13},{1,10667.1,682.76,1330.08},{1,10238.9,833.84,1345.72},{1,10544.8,597.51,1334.83},{1,10499.2,946.19,1319.29},{1,10364.6,640.28,1328.36},{1,10557.1,678.68,1322.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152095,kind="object",names={enUS="Moonpetal Lily"},flags=0,spawns={[[{1,10556.1,819.9,1308.99},{1,10556.9,923.95,1314.9},{1,10577.1,915.57,1313.2},{1,10602.6,851.28,1316.24},{1,10623.2,857.36,1313.07},{1,10608.5,887.88,1312.11},{1,10594.2,839.12,1309.62},{1,10485.0,895.09,1311.08},{1,10587.3,858.92,1308.61},{1,10557.5,874.98,1309.68},{1,10574.6,872.67,1308.19},{1,10535.9,827.38,1310.91},{1,10526.5,859.3,1308.92},{1,10563.7,813.34,1309.69},{1,10534.3,863.33,1308.24},{1,10536.5,922.48,1311.03},{1,10510.7,937.24,1315.91},{1,10504.7,913.55,1310.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152097,kind="object",names={enUS="Belnistrasz's Brazier"},flags=0,spawns={[[{129,2577.2,947.08,53.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152098,kind="object",names={enUS="Magus Rimtori's Journal"},flags=0,spawns={[[{1,4258.43,-6259.35,92.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152324,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,4703.96,-5909.27,109.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152325,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,-10972.7,-3392.57,68.44},{0,-11032.3,-3389.17,68.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152326,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,-10919.7,-3392.57,81.69},{0,-11069.1,-3427.26,81.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152327,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,-10937.3,-3375.7,90.57},{0,-11044.8,-3426.34,90.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152328,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,-10969.8,-3380.0,68.44},{0,-11025.3,-3399.98,68.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152329,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,-10915.6,-3380.51,90.57},{0,-11063.3,-3438.62,90.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152330,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,-10923.5,-3415.79,90.57},{0,-11083.2,-3408.44,90.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152331,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,-10922.3,-3403.12,81.69},{0,-11074.9,-3418.08,81.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152332,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,-10945.5,-3410.69,90.57},{0,-11064.3,-3396.17,90.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152574,kind="object",names={enUS="The Twin Colossals"},flags=0,spawns={[[{1,-4446.32,2055.25,46.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152575,kind="object",names={enUS="Desolace"},flags=0,spawns={[[{1,-4446.34,2055.23,45.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152576,kind="object",names={enUS="Feathermoon Stronghold"},flags=0,spawns={[[{1,-4446.4,2055.31,46.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152577,kind="object",names={enUS="High Wilderness"},flags=0,spawns={[[{1,-4446.41,2055.24,46.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152578,kind="object",names={enUS="Lower Wilds"},flags=0,spawns={[[{1,-4446.41,2055.24,45.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152579,kind="object",names={enUS="Thousand Needles"},flags=0,spawns={[[{1,-4446.38,2055.25,44.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152580,kind="object",names={enUS="Ravenwind"},flags=0,spawns={[[{1,-4445.28,2058.18,45.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152581,kind="object",names={enUS="Feathermoon Stronghold"},flags=0,spawns={[[{1,-2481.32,2319.05,117.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152582,kind="object",names={enUS="Desolace"},flags=0,spawns={[[{1,-2481.34,2319.08,117.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152583,kind="object",names={enUS="AuctionNode"},flags=0,spawns={[[{1,-1257.84,24.42,128.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152584,kind="object",names={enUS="High Wilderness"},flags=0,spawns={[[{1,-4394.5,193.81,27.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152585,kind="object",names={enUS="The Twin Colossals"},flags=0,spawns={[[{1,-4394.48,193.83,27.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152586,kind="object",names={enUS="Desolace"},flags=0,spawns={[[{1,-4394.51,193.68,26.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152587,kind="object",names={enUS="Thousand Needles"},flags=0,spawns={[[{1,-4394.08,191.27,28.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152598,kind="object",names={enUS="the First Tide Pool"},flags=0,spawns={[[{1,3278.15,-5710.01,-1.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152604,kind="object",names={enUS="the Second Tide Pool"},flags=0,spawns={[[{1,3604.16,-5703.09,-3.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152605,kind="object",names={enUS="the Third Tide Pool"},flags=0,spawns={[[{1,3701.84,-5743.96,-0.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152606,kind="object",names={enUS="the Fourth Tide Pool"},flags=0,spawns={[[{1,3779.38,-5680.15,-6.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152608,kind="object",names={enUS="Kolkar's Booty"},flags=0,spawns={[[{1,-932.07,-1869.0,102.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152614,kind="object",names={enUS="Elevator"},flags=0,spawns={[[{0,-5067.46,438.98,423.76},{1,2263.7,-5565.56,33.94},{1,-11341.9,-4760.26,19.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152618,kind="object",names={enUS="Kolkar's Booty"},flags=0,spawns={[[{1,-1214.16,-2720.71,106.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152619,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,5108.47,-358.46,356.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152620,kind="object",names={enUS="Azsharite Formation"},flags=0,spawns={[[{1,2452.77,-5903.56,107.47},{1,2644.68,-6366.55,105.7},{1,2992.79,-5596.36,149.27},{1,2524.7,-6099.0,104.75},{1,2813.64,-6089.12,124.94},{1,2967.44,-5812.43,134.01},{1,2691.13,-5749.98,108.46},{1,2690.67,-5991.23,94.22},{1,2614.46,-6518.56,103.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152621,kind="object",names={enUS="Azsharite Formation"},flags=0,spawns={[[{1,2638.2,-6317.19,93.88},{1,2364.99,-6452.86,104.87},{1,2286.88,-6286.94,112.17},{1,2455.02,-5932.56,92.72},{1,2399.31,-5674.11,119.47},{1,2692.91,-5940.59,96.51},{1,2400.9,-6095.08,104.63},{1,2296.7,-5937.91,142.54},{1,2639.86,-5603.31,112.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152622,kind="object",names={enUS="Azsharite Formation"},flags=0,spawns={[[{1,2314.11,-5960.15,120.28},{1,2283.25,-6079.93,108.18},{1,2524.26,-6327.23,107.58},{1,2978.43,-5570.77,153.85},{1,2368.67,-6502.16,110.96},{1,2414.94,-6326.1,93.59},{1,2678.63,-6121.11,105.75},{1,2294.57,-6258.64,114.55},{1,2399.99,-6180.49,100.6},{1,2441.85,-5797.37,109.12},{1,2400.63,-5670.19,121.13},{1,2749.44,-5906.21,100.46},{1,2393.23,-5822.98,113.65},{1,2568.2,-6044.43,101.81},{1,2477.72,-5963.47,96.52},{1,2703.98,-5637.23,136.08},{1,2973.12,-5816.2,133.85},{1,2851.58,-6082.01,112.4},{1,2678.63,-6335.86,95.01},{1,2841.39,-5739.23,121.98},{1,2586.29,-5831.84,99.39},{1,2529.03,-5704.89,101.33},{1,2484.5,-6458.48,95.18},{1,2753.01,-6214.48,103.04},{1,2673.61,-6006.06,99.16},{1,2508.9,-6205.66,107.22},{1,2655.94,-5737.8,112.93},{1,2415.41,-6055.81,109.94},{1,2319.23,-6376.81,109.03},{1,2481.12,-5603.33,110.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=152631,kind="object",names={enUS="Azsharite Formation"},flags=0,spawns={[[{1,2655.94,-5737.8,112.93},{1,2438.59,-6459.73,101.95},{1,2910.19,-5680.45,127.09},{1,2633.52,-5833.2,97.23},{1,2673.61,-6006.06,99.16},{1,2300.2,-6302.26,108.12},{1,2841.39,-5739.23,121.98},{1,2678.63,-6335.86,95.01},{1,2720.12,-5567.12,121.73},{1,2314.11,-5960.15,120.28},{1,2400.63,-5670.19,121.13},{1,2508.9,-6205.66,107.22},{1,2851.58,-6082.01,112.4},{1,2340.54,-6138.33,118.63},{1,2489.1,-5912.39,105.03},{1,2973.12,-5816.2,133.85},{1,2753.01,-6214.48,103.04},{1,2529.03,-5704.89,101.33},{1,2393.23,-5822.98,113.65},{1,2978.43,-5570.77,153.85},{1,2824.23,-5866.91,84.24},{1,2524.26,-6327.23,107.58},{1,2678.63,-6121.11,105.75},{1,2568.2,-6044.43,101.81},{1,2415.41,-6055.81,109.94},{1,2414.94,-6326.1,93.59},{1,2763.0,-5667.07,134.02},{1,2481.12,-5603.33,110.15},{1,2418.17,-6549.97,123.28},{1,2825.23,-5993.45,105.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153123,kind="object",names={enUS="Kim'jael's Equipment"},flags=0,spawns={[[{1,4320.38,-6121.56,127.93},{1,4359.46,-6245.76,96.78},{1,4384.8,-6168.82,128.81},{1,4369.16,-6131.61,122.73},{1,4370.78,-6256.68,96.73},{1,4497.24,-6244.04,102.32},{1,4295.74,-6299.57,96.01},{1,4258.23,-6276.52,90.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153124,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,-5499.22,1197.74,18.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153125,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,-5504.06,1197.65,18.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153126,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-5763.0,1131.59,68.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153157,kind="object",names={enUS="Charred Dark Iron Remains"},flags=0,spawns={[[{0,-6684.15,-1166.29,240.18},{0,-6682.2,-1191.0,240.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153158,kind="object",names={enUS="Mutilated Dark Iron Remains"},flags=0,spawns={[[{0,-6686.13,-1163.59,240.29},{0,-6675.42,-1192.03,240.63},{0,-6684.32,-1193.03,240.02},{0,-6684.08,-1197.95,240.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153159,kind="object",names={enUS="Mutilated Dark Iron Remains"},flags=0,spawns={[[{0,-6677.52,-1171.99,240.36},{0,-6673.68,-1199.42,241.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153160,kind="object",names={enUS="Charred Dark Iron Remains"},flags=0,spawns={[[{0,-6687.28,-1159.13,240.54},{0,-6679.2,-1162.72,240.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153203,kind="object",names={enUS="Rune of the Defiler"},flags=0,spawns={[[{0,-11204.6,-2730.84,15.21},{0,-11208.5,-2960.48,9.3},{0,-11337.4,-2848.64,9.62},{0,-11079.8,-2855.81,10.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153205,kind="object",names={enUS="Altar of the Defiler"},flags=0,spawns={[[{0,-11247.5,-2831.07,159.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153220,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,-11524.3,-2852.42,7.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153221,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11489.8,-3345.22,7.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153239,kind="object",names={enUS="Wildkin Feather"},flags=0,spawns={[[{0,-22.09,-3577.59,121.25},{0,45.35,-3618.53,119.94},{0,285.88,-3754.58,116.06},{0,341.39,-3687.71,114.49},{0,452.42,-3558.39,119.95},{0,243.31,-3785.42,119.59},{0,404.68,-3684.76,117.13},{0,422.91,-3617.97,117.34},{0,448.78,-3508.33,107.07},{0,-73.5,-3340.48,117.2},{0,302.65,-3761.67,118.61},{0,202.32,-3889.58,126.21},{0,381.48,-3613.84,117.45},{0,-114.57,-4014.36,127.39},{0,342.22,-3890.87,120.69},{0,-162.85,-3447.7,133.75},{0,147.38,-3603.38,118.67},{0,-146.35,-3547.11,124.38},{0,190.28,-4018.84,118.13},{0,280.75,-3824.38,121.16},{0,258.21,-3643.98,118.2},{0,121.7,-3955.49,136.6},{0,181.67,-3377.25,115.1},{0,70.38,-3212.33,117.14},{0,177.21,-3011.15,125.57},{0,-54.21,-3266.13,117.09},{0,328.75,-3276.33,115.3},{0,362.09,-2938.3,119.81},{0,251.46,-2852.89,111.91},{0,364.28,-2857.0,117.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153240,kind="object",names={enUS="Stone Anvil"},flags=0,spawns={[[{0,-6471.14,-884.15,324.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153241,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6490.67,-900.26,323.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153242,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6610.97,-864.18,244.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153350,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6840.75,-3636.45,253.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153399,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-1478.22,-986.47,148.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153400,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-1523.76,-988.68,150.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153402,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-1457.84,-1068.05,142.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153451,kind="object",names={enUS="Solid Chest"},flags=0,spawns={[[{1,-7994.46,-5416.43,1.12},{1,-7894.02,-5157.05,5.62},{1,-8374.43,-2975.6,8.52},{0,-189.69,-3919.23,215.86},{0,381.92,-3787.64,168.51},{0,-584.52,-4174.72,238.35},{0,-416.23,-4202.66,174.14},{0,476.85,-3619.85,118.36},{1,3011.3,-4169.73,101.56},{1,3725.06,-5226.18,85.91},{1,3810.42,-4919.1,146.87},{1,3600.0,-4900.19,125.4},{0,-161.01,-3784.68,239.55},{0,-417.44,-4015.42,195.18},{1,-7901.72,-5206.91,0.79},{1,-8383.04,-3083.96,8.62},{1,-8497.94,-3061.38,9.53},{1,3448.36,-4623.76,103.71},{1,3231.76,-4316.57,131.01},{1,3549.59,-4760.24,110.66},{1,3570.11,-5089.52,84.79},{1,3653.14,-5367.08,111.55},{0,-245.53,-4179.18,121.95},{0,-256.57,-3821.27,238.35},{0,445.38,-3321.57,120.82},{0,213.65,-4312.45,117.84},{0,-678.64,-4035.07,238.37},{0,-204.85,-3964.76,195.57},{0,-281.37,-3918.6,215.86},{0,-402.94,-3824.5,238.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153453,kind="object",names={enUS="Solid Chest"},flags=0,spawns={[[{0,-7694.8,-1534.44,131.68},{0,-8239.28,-2523.26,140.57},{0,-7905.95,-2664.47,168.28},{0,-8249.01,-1181.16,143.01},{0,-8170.18,-1574.75,138.86},{0,1276.58,-1438.97,54.75},{0,1663.49,-2362.48,66.44},{0,1943.14,-1619.81,65.83},{0,1453.66,-1275.51,68.52},{0,2199.86,-1767.21,60.86},{0,2929.34,-3728.45,114.78},{0,1845.01,-3719.17,162.22},{0,2027.14,-4550.41,74.99},{1,2741.59,-6620.59,105.23},{1,3790.53,-7157.24,26.48},{1,2627.98,-5204.92,112.09},{1,2175.34,-6428.31,7.65},{1,4654.68,-5378.01,107.96},{1,4495.38,-6402.13,126.72},{0,-7550.28,-2740.63,136.65},{0,-7763.62,-1524.23,131.93},{0,-7956.8,-904.65,131.55},{0,-8073.49,-2968.62,134.25},{0,-8092.34,-1403.27,130.93},{0,-8225.17,-1954.8,142.57},{0,2704.41,-1942.55,72.15},{1,4459.83,-5529.17,109.14},{1,4376.94,-6132.56,122.39},{1,4301.38,-7222.64,24.71},{1,2754.89,-5400.19,116.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153454,kind="object",names={enUS="Solid Chest"},flags=0,spawns={[[{0,3003.64,-4886.26,108.38},{0,3191.12,-4639.98,119.95},{0,2544.61,-3704.67,179.64},{0,2601.59,-5512.31,158.71},{0,1753.27,-5410.36,113.53},{0,1829.56,-5210.25,113.11},{1,6417.92,-4281.62,666.03},{1,6520.67,-3264.04,574.94},{1,6796.87,-2666.08,544.78},{1,6796.38,-5150.05,732.1},{0,3333.82,-5000.1,168.71},{0,2796.36,-5403.23,162.93},{0,2416.02,-3709.41,177.68},{0,3021.77,-4980.58,106.66},{0,3459.3,-4918.52,170.46},{0,1558.68,-5417.94,75.2},{0,1599.41,-5315.48,91.1},{0,2506.89,-3804.47,177.65},{0,2560.83,-4806.04,114.98},{0,2780.84,-5550.98,160.7},{1,6313.62,-2395.12,556.7},{1,6491.73,-3132.61,570.65},{1,6617.37,-4081.4,662.52},{1,6830.53,-3584.34,718.54},{1,6843.17,-2482.17,561.01},{1,6834.71,-5028.52,691.34},{1,6863.55,-5118.35,695.74},{1,6779.0,-5047.81,722.83},{0,1608.74,-5415.46,76.4},{1,6356.18,-3952.89,685.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153459,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-10894.9,-3185.49,49.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153460,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10896.0,-3187.26,49.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153463,kind="object",names={enUS="Large Solid Chest"},flags=0,spawns={[[{0,2989.21,-1601.67,184.45},{0,2939.02,-1376.05,167.24},{0,2851.75,-1403.16,148.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153464,kind="object",names={enUS="Large Solid Chest"},flags=0,spawns={[[{229,62.92,-471.06,26.05},{329,3555.39,-3424.3,136.75},{429,68.39,-397.18,-4.22},{429,582.93,608.08,-25.4},{429,-95.04,367.08,-3.49},{329,4080.21,-3533.44,124.62},{429,335.61,366.15,2.85},{329,3816.5,-3715.44,143.09},{229,-211.49,-486.09,87.39},{229,163.14,-241.76,110.95},{329,3736.93,-3273.18,130.05},{429,122.56,392.1,28.6},{229,-43.72,-302.81,70.94},{229,-64.87,-586.9,29.19},{329,3471.28,-3311.51,132.56},{229,-74.0,-453.33,-18.93},{229,183.65,-369.15,117.14},{229,86.86,-587.5,30.61},{429,476.61,570.67,27.92},{329,3607.98,-3519.02,138.11},{329,4022.24,-3610.68,131.66},{329,3850.91,-3629.15,146.9},{429,-16.15,-383.79,-58.62},{229,-20.29,-361.81,50.64},{229,-84.27,-350.1,70.95},{229,1.77,-476.38,-18.8},{229,-161.15,-494.67,-18.46},{229,171.16,-290.78,110.94},{229,-110.61,-423.63,-18.93},{229,-71.48,-542.88,29.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153468,kind="object",names={enUS="Large Mithril Bound Chest"},flags=0,spawns={[[{0,2939.02,-1376.05,167.24},{0,2989.21,-1601.67,184.45},{0,2851.75,-1403.16,148.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153469,kind="object",names={enUS="Large Mithril Bound Chest"},flags=0,spawns={[[{229,62.92,-471.06,26.05},{329,3555.39,-3424.3,136.75},{429,68.39,-397.18,-4.22},{429,582.93,608.08,-25.4},{429,-95.04,367.08,-3.49},{329,4080.21,-3533.44,124.62},{429,335.61,366.15,2.85},{329,3816.5,-3715.44,143.09},{229,-211.49,-486.09,87.39},{229,163.14,-241.76,110.95},{329,3736.93,-3273.18,130.05},{429,122.56,392.1,28.6},{229,-43.72,-302.81,70.94},{229,-64.87,-586.9,29.19},{329,3471.28,-3311.51,132.56},{229,-74.0,-453.33,-18.93},{229,183.65,-369.15,117.14},{229,86.86,-587.5,30.61},{429,476.61,570.67,27.92},{329,3607.98,-3519.02,138.11},{329,4022.24,-3610.68,131.66},{329,3850.91,-3629.15,146.9},{429,-16.15,-383.79,-58.62},{229,-20.29,-361.81,50.64},{229,-84.27,-350.1,70.95},{229,1.77,-476.38,-18.8},{229,-161.15,-494.67,-18.46},{229,171.16,-290.78,110.94},{229,-110.61,-423.63,-18.93},{229,-71.48,-542.88,29.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153470,kind="object",names={enUS="Food Crate"},flags=0,spawns={[[{0,472.78,-3328.22,120.24},{0,382.35,-2130.22,121.01},{0,373.29,-3779.54,169.85},{0,362.76,-2828.82,121.56},{0,352.86,-2092.25,120.45},{0,332.64,-2122.37,104.62},{0,240.62,-2203.65,125.17},{0,235.02,-2852.96,111.0},{0,117.55,-4399.23,120.31},{0,80.09,-2092.69,112.91},{0,-26.6,-2803.9,122.03},{0,-266.57,-4607.67,-0.76},{0,-375.36,-4217.46,174.07},{0,454.53,-3626.2,119.97},{0,389.52,-2113.48,131.56},{0,213.53,-2612.98,160.82},{0,195.44,-1986.69,145.44},{0,111.5,-3508.02,108.16},{0,-44.07,-2462.24,119.18},{0,-238.32,-4190.93,121.41},{0,-689.35,-4559.89,-0.79},{1,-3373.84,-2834.7,33.98},{1,-4019.69,-3809.71,40.56},{1,-4024.68,-3397.13,38.47},{1,-4350.11,-3295.58,34.96},{1,-4415.2,-4113.46,-0.25},{1,-3932.84,-2858.54,46.48},{1,-4221.43,-3921.18,-0.83},{1,-4284.75,-2701.82,35.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153471,kind="object",names={enUS="Food Crate"},flags=0,spawns={[[{0,3011.26,-1497.19,146.33},{0,2824.81,-1544.42,151.2},{0,2774.89,-1438.41,146.27},{0,2426.08,-1660.85,102.5},{0,2395.77,-1490.48,102.56},{0,2207.68,-1784.19,63.9},{0,2101.49,-1815.66,56.46},{0,1908.64,-1619.02,60.48},{0,1769.98,-1251.8,60.02},{0,1638.44,-2280.04,59.89},{0,1578.1,-1556.24,62.45},{0,1491.99,-1821.35,61.62},{0,1419.75,-1269.23,61.78},{0,1377.65,-1645.25,65.8},{0,1296.44,-1385.05,49.53},{0,2833.18,-1430.73,146.35},{0,2713.43,-1637.06,131.47},{0,2558.21,-1812.66,34.13},{0,2317.03,-1867.21,91.1},{0,1999.12,-2418.34,60.12},{0,1879.78,-1331.77,59.82},{0,1547.82,-1440.9,65.07},{0,1269.15,-1584.73,59.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153472,kind="object",names={enUS="Food Crate"},flags=0,spawns={[[{0,1660.01,-735.28,59.88},{0,1741.42,-738.6,59.64},{0,2040.9,-461.89,35.91},{0,2277.38,254.76,34.7},{0,2670.02,954.97,114.08},{0,2831.79,822.44,113.14},{0,2904.5,385.57,30.4},{0,2948.7,727.59,103.69},{0,1784.45,-734.31,59.43},{0,1957.49,-454.83,35.62},{0,1981.42,-406.39,35.45},{0,2059.48,300.75,57.14},{0,2151.47,660.64,33.6},{0,2744.26,786.46,114.35},{0,2824.09,300.03,27.43},{0,2835.51,415.34,20.92},{0,2860.1,1095.11,117.53},{0,2868.01,930.2,121.03},{0,2939.65,570.44,91.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153473,kind="object",names={enUS="Food Crate"},flags=0,spawns={[[{0,1782.73,698.26,45.76},{0,2166.61,-561.0,79.27},{0,2340.66,1306.41,34.06},{0,3081.58,-565.61,131.49},{0,1798.7,746.05,48.85},{0,1808.27,724.8,48.99},{0,2144.11,-505.62,81.66},{0,2159.47,-524.26,86.47},{0,2417.42,1596.05,33.33},{0,2620.58,1714.67,0.0},{0,2960.99,116.61,-0.02},{0,3050.19,-574.39,122.45},{0,3100.69,-548.57,126.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153482,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-1350.14,-1126.14,141.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153516,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,6822.58,-2086.34,623.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153556,kind="object",names={enUS="Thaurissan Relic"},flags=0,spawns={[[{0,-7716.94,-2033.14,133.44},{0,-7766.91,-2013.52,135.34},{0,-7820.68,-2203.07,133.44},{0,-7715.64,-1846.73,135.94},{0,-7884.96,-2246.48,136.31},{0,-7793.7,-1961.65,134.12},{0,-7891.04,-2188.15,133.44},{0,-7779.31,-1855.2,134.13},{0,-7741.91,-2292.93,136.29},{0,-7888.89,-2004.36,135.83},{0,-7835.78,-2067.96,136.25},{0,-7800.4,-1900.31,135.09},{0,-7748.03,-2078.4,133.44},{0,-7843.89,-1992.06,139.81},{0,-7844.55,-1945.58,137.3},{0,-7775.43,-2313.51,137.08},{0,-7725.99,-2125.54,133.44},{0,-7793.45,-1804.18,132.18},{0,-7741.42,-1948.2,136.46},{0,-7710.73,-2178.15,131.9},{0,-7774.49,-2235.0,134.13},{0,-7828.93,-2265.71,137.19},{0,-7804.24,-2103.44,133.44},{0,-7693.64,-2387.06,147.66},{0,-7892.84,-2144.82,120.55},{0,-7757.94,-2159.73,133.44},{0,-7829.12,-1853.6,133.12},{0,-7759.27,-1889.67,133.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153576,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,-3741.4,207.09,121.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153577,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,-3993.01,-179.92,139.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153578,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{1,-2351.58,-1944.75,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153579,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,-3661.65,260.98,143.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153580,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4993.05,415.06,16.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153581,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4907.84,272.28,41.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153582,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4916.3,197.12,52.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153583,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4999.7,71.42,103.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153584,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4950.27,642.32,42.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153695,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,1589.73,274.31,-55.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153716,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-10644.5,1158.04,33.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=153723,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{469,-7752.4,-1155.65,396.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=154357,kind="object",names={enUS="Glinting Mud"},flags=0,spawns={[[{0,-9360.17,-2243.55,45.5},{0,-9324.1,-1986.69,43.58},{0,-9360.54,-2372.21,40.87},{0,-9316.16,-2146.72,45.99},{0,-9375.87,-2303.81,45.55},{0,-9363.99,-2396.56,36.88},{0,-9344.8,-2042.31,40.94},{0,-9357.17,-2129.56,42.34},{0,-9367.63,-2094.21,45.35},{0,-9386.96,-2175.24,42.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=156561,kind="object",names={enUS="Wanted Poster"},flags=0,spawns={[[{0,-9750.33,682.77,27.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157636,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-11331.5,-962.01,30.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157637,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-10464.0,-3265.26,20.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157816,kind="object",names={enUS="Holding Pen"},flags=0,spawns={[[{129,2586.09,765.23,55.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157817,kind="object",names={enUS="Holding Pen"},flags=0,spawns={[[{129,2605.48,726.65,55.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157818,kind="object",names={enUS="Holding Pen"},flags=0,spawns={[[{129,2600.1,709.11,55.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157819,kind="object",names={enUS="Holding Pen"},flags=0,spawns={[[{129,2581.85,698.97,55.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157820,kind="object",names={enUS="Holding Pen"},flags=0,spawns={[[{129,2561.65,692.78,55.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157923,kind="object",names={enUS="Giant Doors"},flags=0,spawns={[[{230,723.11,-105.87,-71.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157936,kind="object",names={enUS="Un'Goro Dirt Pile"},flags=0,spawns={[[{1,-7692.89,-595.73,-270.11},{1,-7514.03,-502.89,-270.15},{1,-7912.12,-612.45,-259.46},{1,-7578.91,-691.73,-251.34},{1,-7108.55,-412.24,-268.51},{1,-7364.38,-599.33,-270.89},{1,-7404.52,-2182.91,-274.1},{1,-6800.07,-1100.01,-270.06},{1,-6808.24,-614.83,-272.1},{1,-7308.93,-1120.48,-271.8},{1,-8189.08,-1333.48,-219.31},{1,-7369.24,-1537.5,-271.29},{1,-7087.07,-1419.23,-234.66},{1,-7934.62,-987.56,-275.37},{1,-7437.97,-974.36,-271.75},{1,-7106.7,-793.55,-271.68},{1,-6941.92,-906.05,-266.17},{1,-7162.44,-1296.78,-184.39},{1,-7148.2,-1808.66,-271.07},{1,-7087.89,-1028.41,-272.09},{1,-6812.4,-1324.52,-272.22},{1,-8025.02,-1559.29,-271.56},{1,-6862.71,-1617.43,-271.0},{1,-6929.41,-1448.56,-272.53},{1,-7913.36,-1408.92,-265.5},{1,-6918.28,-277.85,-197.94},{1,-6673.42,-1523.11,-270.83},{1,-7345.9,-1421.37,-267.3},{1,-6977.26,-1836.79,-273.33},{1,-7687.05,-811.71,-268.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157968,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-9465.61,-2002.43,96.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=157969,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,-11406.2,-796.04,14.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158545,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,634.13,-227.8,-37.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158546,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,651.51,-180.2,-37.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158547,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,326.07,-138.22,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158548,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,651.5,-184.89,-37.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158549,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,647.25,-220.08,-35.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158550,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,649.1,-215.77,-35.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158551,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,634.13,-233.81,-35.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158552,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,628.82,-238.59,-35.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158553,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,653.56,-172.16,-35.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158554,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,651.89,-167.78,-35.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158555,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,548.26,-215.42,-37.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158556,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,546.4,-211.11,-37.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158557,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,647.24,-156.35,-35.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158558,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,626.09,-133.31,-34.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158559,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,550.55,-226.08,-35.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158560,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,555.78,-230.75,-35.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158561,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,564.61,-239.38,-35.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158562,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,547.47,-155.24,-35.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158563,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,544.52,-171.7,-37.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158564,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,546.18,-167.31,-37.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158565,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,537.95,-179.56,-35.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158566,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,537.97,-184.25,-35.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158567,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,544.5,-161.74,-35.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158568,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,531.75,-180.29,-34.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158569,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,568.55,-141.4,-36.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158570,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,572.76,-139.97,-36.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158571,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,327.12,-139.95,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158572,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,637.4,-224.44,-37.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158576,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,328.05,-143.88,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158579,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1071.45,-542.28,-81.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158580,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,577.72,-138.12,-36.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158581,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,580.42,-137.03,-36.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158582,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,583.85,-131.55,-35.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158583,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,582.32,-254.62,-34.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158584,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,578.61,-253.2,-34.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158585,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,571.2,-250.14,-34.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158599,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.44,-786.73,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158608,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1293.62,-447.09,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158674,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-783.72,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158678,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,581.15,-132.63,-35.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158679,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,573.84,-135.43,-35.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=158680,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,571.14,-136.51,-35.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160409,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-8064.89,-5228.13,2.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160410,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-8066.98,-5227.7,2.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160411,kind="object",names={enUS="Stove"},flags=0,spawns={[[{1,-1728.02,-4310.6,6.2},{1,-8086.16,-5300.1,1.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160413,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-1726.75,-4311.79,6.49},{1,-8087.75,-5299.39,2.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160414,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-1728.1,-4312.16,6.49},{1,-8086.61,-5298.59,2.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160415,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-1725.98,-4310.74,6.49},{1,-8088.13,-5300.64,2.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160416,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-1714.68,-4345.0,6.2},{1,-8110.22,-5272.12,1.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160418,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-8007.82,-5202.63,5.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160419,kind="object",names={enUS="Chair"},flags=0,spawns={[[{1,-8015.64,-5195.34,13.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160420,kind="object",names={enUS="Stove"},flags=0,spawns={[[{1,-8015.71,-5190.44,13.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160421,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,-1639.15,-4382.72,17.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160426,kind="object",names={enUS="Brazier"},flags=0,spawns={[[{1,-1227.38,-19.88,165.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160436,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8708.19,326.77,111.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160437,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8709.33,328.89,111.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160438,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8708.7,331.56,111.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160439,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8706.19,333.21,111.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160440,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8703.11,333.41,111.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160441,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8705.77,325.56,111.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160442,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8866.53,682.95,97.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160443,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8861.79,676.57,97.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160444,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8862.7,674.18,97.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160445,kind="object",names={enUS="Sha'ni Proudtusk's Remains"},flags=0,spawns={[[{0,-7919.95,-2603.77,223.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160468,kind="object",names={enUS="Bench"},flags=0,spawns={[[{0,-9345.64,-2298.73,71.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160469,kind="object",names={enUS="Bench"},flags=0,spawns={[[{0,-9351.31,-2298.29,71.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160470,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,-9340.69,-2297.04,71.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160836,kind="object",names={enUS="Relic Coffer"},flags=0,spawns={[[{230,796.29,-350.17,-48.94},{230,810.22,-363.7,-48.94},{230,796.98,-342.9,-48.94},{230,817.22,-364.33,-48.94},{230,821.33,-360.3,-48.94},{230,826.02,-356.07,-48.94},{230,810.21,-330.35,-48.94},{230,801.53,-338.64,-48.94},{230,805.94,-359.27,-48.94},{230,805.92,-334.67,-48.94},{230,830.27,-352.14,-48.94},{230,800.5,-354.72,-48.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160839,kind="object",names={enUS="Gor'tesh's Lopped Off Head"},flags=0,spawns={[[{0,-7944.79,-2639.03,218.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160840,kind="object",names={enUS="Soft Dirt Mound"},flags=0,spawns={[[{0,-7944.63,-2639.22,218.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160845,kind="object",names={enUS="Dark Coffer"},flags=0,spawns={[[{230,803.86,-356.36,-47.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160866,kind="object",names={enUS="Pew"},flags=0,spawns={[[{0,-11182.3,-1851.33,73.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160867,kind="object",names={enUS="Pew"},flags=0,spawns={[[{0,-11185.0,-1852.35,73.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160868,kind="object",names={enUS="Pew"},flags=0,spawns={[[{0,-11181.5,-1861.52,73.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160869,kind="object",names={enUS="Pew"},flags=0,spawns={[[{0,-11171.7,-1859.7,73.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160870,kind="object",names={enUS="Pew"},flags=0,spawns={[[{0,-11175.2,-1860.02,73.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=160871,kind="object",names={enUS="Pew"},flags=0,spawns={[[{0,-11177.5,-1848.64,73.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161456,kind="object",names={enUS="Dark Keeper Portrait"},flags=0,spawns={[[{230,831.47,-339.58,-46.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161457,kind="object",names={enUS="Dark Keeper Portrait"},flags=0,spawns={[[{230,831.47,-339.58,-46.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161458,kind="object",names={enUS="Dark Keeper Portrait"},flags=0,spawns={[[{230,831.47,-339.58,-46.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161459,kind="object",names={enUS="Dark Keeper Portrait"},flags=0,spawns={[[{230,831.47,-339.58,-46.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161460,kind="object",names={enUS="The Shadowforge Lock"},flags=0,spawns={[[{230,615.61,-49.78,-60.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161461,kind="object",names={enUS="Giant Door Mechanism"},flags=0,spawns={[[{230,614.02,-46.89,-59.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161462,kind="object",names={enUS="Giant Door Fake Collision"},flags=0,spawns={[[{230,723.11,-105.86,-71.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161476,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9006.84,882.8,148.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161477,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-8999.93,877.17,29.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161478,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9006.42,859.19,29.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161479,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9004.77,860.18,148.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161480,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-9015.59,862.67,148.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161488,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{30,360.92,-497.1,71.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161489,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{30,360.38,-527.55,71.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161495,kind="object",names={enUS="Secret Safe"},flags=0,spawns={[[{230,803.48,-357.45,-48.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161504,kind="object",names={enUS="A Small Pack"},flags=0,spawns={[[{1,-7670.07,-1801.72,-278.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161505,kind="object",names={enUS="A Wrecked Raft"},flags=0,spawns={[[{1,-7658.82,-1798.54,-272.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161516,kind="object",names={enUS="BigDoorDummyCollision02"},flags=0,spawns={[[{230,702.11,-125.75,-45.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161521,kind="object",names={enUS="Research Equipment"},flags=0,spawns={[[{1,-7596.07,-889.45,-271.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161522,kind="object",names={enUS="ArenaGate02"},flags=0,spawns={[[{230,637.64,-177.8,-52.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161523,kind="object",names={enUS="ArenaGate04"},flags=0,spawns={[[{230,555.75,-199.74,-52.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161524,kind="object",names={enUS="ArenaGate03"},flags=0,spawns={[[{230,585.74,-147.76,-52.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161525,kind="object",names={enUS="ArenaGate01"},flags=0,spawns={[[{230,607.67,-229.65,-52.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161526,kind="object",names={enUS="Crate of Foodstuffs"},flags=0,spawns={[[{1,-6867.92,-2002.76,-272.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161527,kind="object",names={enUS="Dinosaur Bone"},flags=0,spawns={[[{1,-7746.34,-612.64,-267.13},{1,-7780.08,-675.24,-258.41},{1,-7890.34,-610.22,-259.98},{1,-7876.51,-614.43,-261.05},{1,-7847.43,-648.26,-260.87},{1,-7874.33,-621.35,-260.63},{1,-7513.46,-682.22,-254.2},{1,-7884.15,-618.19,-260.14},{1,-7889.81,-618.47,-259.85},{1,-7824.72,-917.79,-267.95},{1,-7760.56,-843.39,-269.01},{1,-7752.41,-750.97,-266.48},{1,-7741.71,-742.49,-262.38},{1,-7879.14,-896.52,-271.63},{1,-7573.92,-808.23,-266.54},{1,-7632.41,-753.31,-262.8},{1,-7665.87,-633.52,-266.97},{1,-7712.33,-586.95,-269.26},{1,-7758.49,-548.04,-263.93},{1,-7837.3,-784.11,-272.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161536,kind="object",names={enUS="Quarry Gate"},flags=0,spawns={[[{0,-6756.73,-1166.7,187.04},{469,-6756.73,-1166.7,187.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161557,kind="object",names={enUS="Milly's Harvest"},flags=0,spawns={[[{0,-9105.75,-323.82,73.27},{0,-9074.0,-314.57,73.45},{0,-9095.93,-318.19,73.37},{0,-9113.1,-341.45,73.32},{0,-9052.65,-319.39,73.45},{0,-9064.08,-312.04,73.45},{0,-9041.35,-334.08,73.46},{0,-9096.34,-358.27,73.45},{0,-9081.92,-352.13,73.45},{0,-9071.23,-371.27,73.45},{0,-9039.74,-343.69,73.51},{0,-9026.81,-331.99,73.7},{0,-9085.58,-340.11,73.45},{0,-9092.74,-345.37,73.45},{0,-9038.2,-325.14,73.47},{0,-9045.19,-351.08,73.53},{0,-9054.42,-358.9,73.47},{0,-9074.82,-379.74,73.45},{0,-9050.2,-303.81,73.67},{0,-9062.97,-358.68,73.45},{0,-9085.33,-361.12,73.45},{0,-9073.2,-298.48,73.45},{0,-9083.89,-370.7,73.45},{0,-9056.31,-348.57,73.45},{0,-9086.57,-310.06,73.39},{0,-9068.66,-336.24,73.45},{0,-9105.36,-332.53,73.43},{0,-9095.65,-334.19,73.45},{0,-9068.64,-344.94,73.45},{0,-9060.96,-297.31,73.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=161752,kind="object",names={enUS="Tool Bucket"},flags=0,spawns={[[{1,1151.02,-3041.97,92.66},{1,1126.89,-3185.26,91.72},{1,1105.72,-3096.35,82.31},{1,1036.49,-3049.19,98.73},{1,1035.26,-3072.98,91.73},{1,1019.11,-3136.19,82.32},{1,1017.15,-3121.49,81.57},{1,998.25,-3170.05,92.33},{1,993.27,-3064.57,81.66},{1,973.02,-3022.74,91.74},{1,953.52,-3055.37,93.26},{1,1022.57,-3087.2,105.31},{1,1022.38,-3088.87,91.73},{1,1015.2,-3011.76,91.95},{1,1146.49,-3074.65,95.91},{1,1129.37,-3030.57,92.05},{1,1126.37,-3082.27,94.65},{1,1072.66,-3001.29,91.68},{1,1063.56,-3088.78,91.75},{1,1056.95,-3175.03,75.26},{1,1033.55,-3084.78,105.12},{1,1025.42,-3071.7,105.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=162024,kind="object",names={enUS="Samophlange"},flags=0,spawns={[[{1,-900.61,-3758.95,11.33},{1,859.0,-2346.59,92.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=163313,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-6673.95,-2174.35,244.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=163645,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-12387.6,145.81,2.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164618,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-10995.9,-3387.51,62.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164644,kind="object",names={enUS="The Dead Tree"},flags=0,spawns={[[{1,-428.5,-3452.4,92.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164651,kind="object",names={enUS="Echeyakee's Lair"},flags=0,spawns={[[{1,459.8,-3036.0,91.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164658,kind="object",names={enUS="Blue Power Crystal"},flags=0,spawns={[[{1,-7200.99,-228.84,-217.91},{1,-8070.46,-1759.09,-242.58},{1,-7460.76,-1546.48,-270.63},{1,-6962.56,-1972.7,-267.13},{1,-7527.69,-605.4,-266.36},{1,-7452.55,-1668.97,-278.89},{1,-7844.96,-1571.41,-261.49},{1,-7485.05,-1365.9,-267.23},{1,-7824.44,-1802.7,-271.36},{1,-8250.33,-1160.34,-215.21},{1,-6920.72,-1145.22,-272.18},{1,-7294.72,-421.11,-269.89},{1,-6382.26,-1086.21,-272.26},{1,-6495.31,-1090.01,-274.72},{1,-6957.37,-2275.87,-268.83},{1,-7783.46,-2117.94,-267.11},{1,-7529.58,-2119.8,-270.77},{1,-7681.36,-2038.85,-272.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164659,kind="object",names={enUS="Green Power Crystal"},flags=0,spawns={[[{1,-7705.3,-589.18,-270.11},{1,-7022.14,-354.99,-254.28},{1,-7780.48,-675.07,-258.38},{1,-6686.33,-445.27,-241.66},{1,-7495.1,-2423.85,-182.38},{1,-6929.17,-2481.08,-180.7},{1,-6423.42,-623.84,-231.14},{1,-7235.6,-1984.13,-272.76},{1,-6680.39,-2385.79,-147.99},{1,-6666.97,-2314.54,-176.79},{1,-7619.77,-394.85,-239.74},{1,-7595.11,-1050.06,-263.7},{1,-7606.44,-864.2,-259.71},{1,-6949.07,-412.1,-268.13},{1,-7701.74,-1772.88,-272.8},{1,-7657.55,-1718.38,-270.71},{1,-6828.98,-1381.9,-267.92},{1,-8092.18,-1048.67,-247.88},{1,-6431.63,-2050.41,-241.33},{1,-7269.22,-1053.33,-272.15},{1,-6300.73,-1373.72,-267.31},{1,-7441.65,-1996.55,-271.26},{1,-7283.78,-2196.4,-269.27},{1,-7655.08,-1773.75,-275.52},{1,-6269.98,-1557.91,-229.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164660,kind="object",names={enUS="Red Power Crystal"},flags=0,spawns={[[{1,-6925.48,-193.84,-182.61},{1,-6999.32,-875.53,-265.82},{1,-7395.25,-2404.37,-217.66},{1,-7808.78,-1089.33,-261.38},{1,-7668.57,-804.19,-272.07},{1,-6233.27,-1623.96,-199.56},{1,-7591.39,-1620.3,-271.19},{1,-7247.95,-2159.51,-269.64},{1,-7200.33,-967.77,-271.79},{1,-6955.72,-2359.59,-205.66},{1,-7060.37,-718.95,-266.25},{1,-6338.23,-1199.65,-272.24},{1,-6284.52,-1218.43,-266.02},{1,-7390.01,-2304.82,-243.53},{1,-7547.96,-2065.22,-270.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164661,kind="object",names={enUS="Yellow Power Crystal"},flags=0,spawns={[[{1,-7697.24,-482.51,-265.08},{1,-7971.04,-618.9,-232.25},{1,-6490.55,-2138.65,-241.49},{1,-6786.35,-2135.73,-267.81},{1,-6474.13,-863.78,-274.34},{1,-6339.74,-1721.6,-240.36},{1,-7197.75,-1617.81,-266.71},{1,-7420.76,-343.37,-230.77},{1,-6182.74,-1618.7,-190.08},{1,-7025.89,-2098.73,-274.0},{1,-7374.74,-2219.99,-269.66},{1,-7939.63,-2035.41,-264.45},{1,-6843.06,-2143.14,-268.64},{1,-7194.68,-2445.46,-217.21},{1,-6694.15,-2234.51,-254.5},{1,-6424.27,-1541.21,-269.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164662,kind="object",names={enUS="Equipment Boxes"},flags=0,spawns={[[{0,1891.29,1548.12,88.08},{0,1867.64,1541.64,88.32},{0,1956.45,1616.72,82.14},{0,1912.53,1492.64,88.26},{0,1909.97,1507.27,89.19},{0,1903.3,1487.85,93.95},{0,1848.6,1516.77,88.08},{0,1891.99,1506.2,88.08},{0,1991.39,1552.15,79.08},{0,1858.63,1535.83,88.59},{0,1899.36,1562.73,88.08},{0,1971.21,1598.49,82.33},{0,1985.14,1593.29,82.49},{0,1898.85,1570.28,89.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164688,kind="object",names={enUS="Ironfel"},flags=0,spawns={[[{230,525.07,-238.77,-41.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164689,kind="object",names={enUS="Monument of Franclorn Forgewright"},flags=0,spawns={[[{230,525.06,-238.9,-41.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164704,kind="object",names={enUS="Blazing Fire"},flags=0,spawns={[[{0,-12432.4,192.82,31.2},{1,1350.54,-4663.39,53.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164724,kind="object",names={enUS="Aquementas Spell Focus"},flags=0,spawns={[[{1,-8170.22,-5077.53,16.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164725,kind="object",names={enUS="Dragonspine Door"},flags=0,spawns={[[{229,126.88,-319.11,70.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164726,kind="object",names={enUS="Doodad_PortcullisActive01"},flags=0,spawns={[[{229,108.04,-420.33,110.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164728,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-12686.5,-1019.71,94.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164729,kind="object",names={enUS="Miblon's Door"},flags=0,spawns={[[{1,-2849.0,2339.68,40.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164738,kind="object",names={enUS="Miblon's Spell Focus (DND)"},flags=0,spawns={[[{1,-2854.0,2340.44,40.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164778,kind="object",names={enUS="Blue Power Crystal"},flags=0,spawns={[[{1,-6929.17,-2481.08,-180.7},{1,-7917.53,-567.69,-255.84},{1,-7481.7,-276.42,-197.85},{1,-8245.26,-1316.05,-217.32},{1,-6677.41,-2267.72,-207.24},{1,-7126.9,-1934.21,-271.77},{1,-7593.15,-1148.31,-270.26},{1,-7899.59,-1636.08,-271.7},{1,-7878.78,-1699.88,-271.73},{1,-6323.31,-922.84,-231.76},{1,-7934.18,-1878.3,-270.04},{1,-7438.45,-1699.25,-278.19},{1,-6466.14,-1658.19,-275.04},{1,-6216.75,-1588.22,-210.32},{1,-6161.68,-1527.1,-218.16},{1,-7090.2,-1057.54,-270.8},{1,-6537.55,-1812.25,-271.91},{1,-7541.97,-2219.23,-272.21},{1,-6965.33,-1766.03,-266.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164779,kind="object",names={enUS="Green Power Crystal"},flags=0,spawns={[[{1,-7565.03,-563.75,-262.06},{1,-7471.83,-1203.94,-263.89},{1,-8123.62,-1387.64,-252.3},{1,-7706.24,-2241.5,-252.99},{1,-7241.2,-539.47,-295.28},{1,-6786.19,-750.18,-271.55},{1,-6695.89,-687.56,-272.15},{1,-7030.64,-2450.49,-214.07},{1,-7937.35,-971.39,-274.55},{1,-8158.29,-1101.4,-218.61},{1,-6631.72,-1783.38,-272.22},{1,-7773.23,-1935.77,-272.36},{1,-6376.93,-1782.19,-267.04},{1,-6449.88,-1177.48,-273.33},{1,-7418.2,-2232.56,-273.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164780,kind="object",names={enUS="Red Power Crystal"},flags=0,spawns={[[{1,-7460.68,-2486.39,-183.55},{1,-7984.95,-880.89,-267.31},{1,-6805.85,-1040.07,-265.83},{1,-7112.14,-493.06,-266.71},{1,-6350.66,-1315.25,-272.22},{1,-6630.66,-936.3,-272.38},{1,-6829.37,-2041.28,-271.7},{1,-6592.67,-1995.41,-270.48},{1,-6300.73,-1373.72,-267.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164781,kind="object",names={enUS="Yellow Power Crystal"},flags=0,spawns={[[{1,-7213.21,-460.01,-289.32},{1,-7862.96,-719.65,-261.88},{1,-6958.06,-322.73,-219.93},{1,-7528.08,-418.85,-265.84},{1,-7863.39,-537.9,-259.22},{1,-7823.14,-964.97,-270.27},{1,-7312.65,-790.01,-270.27},{1,-6489.23,-580.31,-269.36},{1,-8004.83,-1589.54,-270.03},{1,-7782.79,-1550.47,-266.47},{1,-6923.18,-1454.5,-274.36},{1,-7581.27,-2168.95,-273.49},{1,-7047.99,-2301.49,-269.18},{1,-6487.32,-1915.33,-271.38},{1,-6677.38,-2021.05,-270.85},{1,-6893.92,-2245.54,-267.91},{1,-7434.77,-431.25,-275.18},{1,-7426.39,-318.09,-218.94},{1,-6535.8,-2129.67,-269.55},{1,-7120.89,-2164.73,-265.95},{1,-7484.08,-2252.52,-269.56},{1,-7870.65,-2056.78,-272.22},{1,-7183.99,-1677.63,-265.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164798,kind="object",names={enUS="Evoroot"},flags=0,spawns={[[{1,-2835.85,2345.93,41.87},{1,-2840.13,2347.59,41.72},{1,-2838.42,2341.7,41.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164799,kind="object",names={enUS="Videre Elixir Spell Focus (DND)"},flags=0,spawns={[[{1,-7199.91,-3946.1,9.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164818,kind="object",names={enUS="Dark Keeper Portrait"},flags=0,spawns={[[{230,831.47,-339.58,-46.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164819,kind="object",names={enUS="Dark Keeper Portrait"},flags=0,spawns={[[{230,831.47,-339.58,-46.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164820,kind="object",names={enUS="Dark Keeper Nameplate"},flags=0,spawns={[[{230,831.54,-339.53,-46.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164821,kind="object",names={enUS="Dark Keeper Nameplate"},flags=0,spawns={[[{230,831.54,-339.53,-46.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164822,kind="object",names={enUS="Dark Keeper Nameplate"},flags=0,spawns={[[{230,831.54,-339.53,-46.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164823,kind="object",names={enUS="Dark Keeper Nameplate"},flags=0,spawns={[[{230,831.54,-339.53,-46.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164824,kind="object",names={enUS="Dark Keeper Nameplate"},flags=0,spawns={[[{230,831.54,-339.53,-46.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164825,kind="object",names={enUS="Dark Keeper Nameplate"},flags=0,spawns={[[{230,831.54,-339.53,-46.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164826,kind="object",names={enUS="Aura 1 - Linken"},flags=0,spawns={[[{1,-7211.86,-3932.19,8.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164827,kind="object",names={enUS="Aura 2 - Linken"},flags=0,spawns={[[{1,-7211.92,-3932.16,8.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164838,kind="object",names={enUS="JD Red Crystal 1"},flags=0,spawns={[[{1,-6025.74,-1021.09,-216.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164840,kind="object",names={enUS="Mailbox"},flags=0,spawns={[[{0,-927.88,-3525.54,70.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164867,kind="object",names={enUS="WANTED"},flags=0,spawns={[[{0,-6676.15,-2172.31,243.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164868,kind="object",names={enUS="KILL ON SIGHT"},flags=0,spawns={[[{0,-6664.46,-2177.26,246.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164869,kind="object",names={enUS="Spectral Chalice"},flags=0,spawns={[[{230,1224.6,-244.54,-85.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164870,kind="object",names={enUS="Smoke Emitter 02"},flags=0,spawns={[[{1,-339.0,-1896.0,107.02},{1,-331.0,-1889.0,105.35},{1,-255.0,-1878.0,93.26},{1,-250.0,-1868.0,93.29},{1,-241.0,-1880.0,94.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164881,kind="object",names={enUS="Cleansed Night Dragon"},flags=0,spawns={[[{1,4133.31,-700.02,283.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164882,kind="object",names={enUS="Cleansed Songflower"},flags=0,spawns={[[{1,3766.66,-1400.0,203.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164883,kind="object",names={enUS="Cleansed Whipper Root"},flags=0,spawns={[[{1,3866.64,-666.66,329.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164884,kind="object",names={enUS="Cleansed Windblossom"},flags=0,spawns={[[{1,4066.66,-1233.34,282.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164885,kind="object",names={enUS="Corrupted Night Dragon"},flags=0,spawns={[[{1,4133.31,-700.02,283.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164886,kind="object",names={enUS="Corrupted Songflower"},flags=0,spawns={[[{1,3766.65,-1400.0,203.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164887,kind="object",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,4066.66,-1233.34,282.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164888,kind="object",names={enUS="Corrupted Whipper Root"},flags=0,spawns={[[{1,3866.64,-666.66,329.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164890,kind="object",names={enUS="Smoked Meat Rack"},flags=0,spawns={[[{0,-3415.24,-1971.94,114.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164891,kind="object",names={enUS="Smoked Meat Rack"},flags=0,spawns={[[{0,-4231.6,-2345.58,204.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164908,kind="object",names={enUS="Thane's Boots"},flags=0,spawns={[[{0,-8673.33,489.99,102.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164909,kind="object",names={enUS="Wrecked Row Boat"},flags=0,spawns={[[{1,-5376.7,2283.4,-2.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164910,kind="object",names={enUS="Ornate Chest"},flags=0,spawns={[[{1,-7199.38,-1327.03,-180.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164911,kind="object",names={enUS="Thunderbrew Lager Keg"},flags=0,spawns={[[{230,917.03,-151.58,-49.76},{230,915.71,-149.29,-49.76},{230,914.38,-146.99,-49.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164927,kind="object",names={enUS="JD Yellow Crystal 1"},flags=0,spawns={[[{1,-6026.55,-1021.78,-217.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164953,kind="object",names={enUS="Large Leather Backpacks"},flags=0,spawns={[[{1,-4975.6,346.07,23.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164954,kind="object",names={enUS="Zukk'ash Pod"},flags=0,spawns={[[{1,-5318.97,433.02,13.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164955,kind="object",names={enUS="Northern Crystal Pylon"},flags=0,spawns={[[{1,-6276.06,-1557.95,-231.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164956,kind="object",names={enUS="Western Crystal Pylon"},flags=0,spawns={[[{1,-7426.64,-349.64,-233.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164957,kind="object",names={enUS="Eastern Crystal Pylon"},flags=0,spawns={[[{1,-7199.53,-2321.68,-227.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=164958,kind="object",names={enUS="Bloodpetal Sprout"},flags=0,spawns={[[{1,-6744.66,-1354.65,-272.2},{1,-6745.22,-574.24,-272.19},{1,-6777.45,-1924.64,-270.06},{1,-6794.53,-1285.32,-271.31},{1,-6810.1,-2186.37,-270.44},{1,-6811.56,-1829.85,-272.09},{1,-6831.82,-1003.39,-269.12},{1,-6856.5,-1611.13,-270.77},{1,-6887.7,-447.13,-272.12},{1,-6930.19,-713.76,-271.76},{1,-6938.39,-2124.61,-271.87},{1,-6942.75,-1223.21,-272.77},{1,-6951.33,-860.83,-267.94},{1,-6990.33,-1834.41,-272.47},{1,-6991.9,-1650.96,-272.47},{1,-7011.81,-551.59,-275.06},{1,-7013.67,-1117.57,-269.38},{1,-7019.17,-707.25,-266.96},{1,-7059.71,-2202.61,-271.35},{1,-7082.15,-710.34,-269.36},{1,-7101.44,-495.31,-269.12},{1,-7131.48,-2163.23,-266.29},{1,-7187.86,-383.64,-269.32},{1,-7195.9,-2208.03,-272.01},{1,-7208.4,-996.52,-270.85},{1,-7267.73,-619.58,-270.14},{1,-7293.43,-358.48,-267.86},{1,-7313.05,-2076.85,-269.49},{1,-7314.31,-2251.81,-272.5},{1,-7338.21,-425.84,-271.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165549,kind="object",names={enUS="Maiden's Fancy - Round trips to Booty Bay"},flags=0,spawns={[[{1,-953.99,-3760.74,8.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165554,kind="object",names={enUS="Heart of the Mountain"},flags=0,spawns={[[{230,802.91,-356.4,-48.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165557,kind="object",names={enUS="Zeppelin Landing Tower"},flags=0,spawns={[[{1,1303.94,-4397.75,29.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165558,kind="object",names={enUS="Zeppelin Landing "},flags=0,spawns={[[{0,1981.64,249.84,36.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165618,kind="object",names={enUS="monastery chair"},flags=0,spawns={[[{0,2853.59,-752.57,160.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165619,kind="object",names={enUS="monastery chair"},flags=0,spawns={[[{0,2851.88,-753.27,160.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165620,kind="object",names={enUS="monastery chair"},flags=0,spawns={[[{0,2856.83,-751.22,160.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165621,kind="object",names={enUS="monastery chair"},flags=0,spawns={[[{0,2858.54,-750.51,160.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165622,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1161.39,1375.41,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165623,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1163.24,1375.41,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165624,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1165.07,1375.41,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165625,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1163.24,1372.93,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165626,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1165.07,1372.93,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165627,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1161.39,1372.93,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165628,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1163.25,1425.97,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165629,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1161.42,1425.97,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165630,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1165.1,1425.97,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165631,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1163.25,1422.59,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165632,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1165.1,1422.59,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165633,kind="object",names={enUS="Chair"},flags=0,spawns={[[{189,1161.42,1422.59,32.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165637,kind="object",names={enUS="Table Cooker"},flags=0,spawns={[[{0,-908.55,-3537.4,72.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165658,kind="object",names={enUS="Dark Iron Deposit"},flags=0,spawns={[[{0,-6473.71,-1195.53,183.15},{230,964.47,-436.64,-54.69},{230,884.45,-410.51,-48.2},{230,1215.01,-384.24,-98.97},{230,418.63,-158.7,-63.15},{230,980.56,-419.59,-59.34},{230,756.21,158.73,-72.22},{230,640.73,28.87,-74.05},{230,1001.83,-395.97,-62.7},{230,646.09,193.61,-72.12},{230,670.73,-201.31,-74.57},{230,673.1,-21.66,-73.76},{230,313.62,-211.42,-77.35},{230,1014.22,-356.36,-64.38},{230,637.93,-162.78,-69.1},{230,545.17,-128.19,-60.32},{230,977.64,-316.47,-69.47},{230,636.57,-274.76,-80.91},{230,679.72,102.18,-73.26},{230,634.77,-56.41,-72.4},{230,327.18,-58.57,-71.36},{230,1204.1,-350.16,-93.63},{230,918.9,-447.01,-53.89},{230,748.48,-53.79,-71.28},{230,291.89,-122.79,-69.17},{230,503.19,-190.12,-59.32},{230,643.34,144.62,-73.83},{0,-6989.5,-1754.34,234.1},{0,-7275.0,-786.0,296.52},{0,-6551.0,-836.0,301.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165678,kind="object",names={enUS="Golakka Crater"},flags=0,spawns={[[{1,-7190.8,-649.28,-237.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165738,kind="object",names={enUS="Dark Iron Ale Mug"},flags=0,spawns={[[{230,891.54,-182.53,-42.8},{230,891.81,-182.86,-42.79},{230,891.45,-183.29,-42.79},{230,891.39,-182.91,-42.79},{230,890.76,-182.51,-42.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165739,kind="object",names={enUS="Grim Guzzler Boar"},flags=0,spawns={[[{230,892.71,-183.94,-42.86},{230,896.8,-180.45,-42.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165740,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-607.8,-4191.01,40.95},{1,-602.15,-3158.36,92.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165741,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-593.51,-4116.59,44.45},{1,-526.47,-3154.22,96.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165742,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-586.1,-4099.3,42.79},{1,-507.9,-3157.23,94.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165743,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-596.18,-4105.72,43.65},{1,-516.57,-3149.0,95.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165744,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-580.55,-4112.21,43.42},{1,-519.1,-3165.74,95.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165745,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-583.11,-4123.95,44.1},{1,-531.1,-3166.1,96.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165746,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-609.53,-4153.88,43.5},{1,-566.53,-3147.7,95.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165747,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-595.9,-4153.56,42.84},{1,-562.93,-3160.84,94.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165748,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-587.99,-4146.9,40.85},{1,-554.55,-3166.92,92.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165749,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-594.9,-4131.95,42.3},{1,-541.72,-3156.59,94.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165750,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-608.46,-4171.94,41.25},{1,-583.8,-3153.1,93.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165751,kind="object",names={enUS="Crude Brazier"},flags=0,spawns={[[{1,-607.0,-4115.13,42.98},{1,-528.33,-3140.78,95.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=165760,kind="object",names={enUS="Arei Spell Focus"},flags=0,spawns={[[{1,5968.89,-1212.05,379.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=166863,kind="object",names={enUS="Fresh Threshadon Carcass"},flags=0,spawns={[[{1,-7365.4,-2009.94,-270.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=166872,kind="object",names={enUS="Supply Crate"},flags=0,spawns={[[{230,401.91,-52.3,-63.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167284,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-7565.21,-2737.02,135.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167285,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-7757.2,-2865.29,133.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167286,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-8079.32,-2958.25,134.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167287,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-8239.01,-2517.5,141.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167288,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-8234.53,-1938.08,144.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167289,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-8229.83,-1176.2,142.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167290,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-7982.36,-1317.97,133.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=167291,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-7952.89,-893.74,131.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169216,kind="object",names={enUS="Preserved Threshadon Carcass"},flags=0,spawns={[[{1,-7198.09,-2425.0,-216.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169217,kind="object",names={enUS="Un'Goro Flat Rock"},flags=0,spawns={[[{1,-7197.65,-2423.59,-220.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169243,kind="object",names={enUS="Chest of The Seven"},flags=0,spawns={[[{230,1265.85,-285.1,-78.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169264,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3744.39,-4435.12,40.98},{0,-9550.62,-710.09,75.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169265,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3775.66,-4445.73,65.15},{0,-9582.4,-719.05,99.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169266,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3775.58,-4443.88,65.15},{0,-9582.23,-717.21,99.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169267,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3731.66,-4445.46,65.15},{0,-9538.46,-721.07,99.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169268,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3731.59,-4443.6,65.15},{0,-9538.29,-719.23,99.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169269,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3752.84,-4422.71,65.15},{0,-9558.41,-697.25,99.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169270,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3754.69,-4422.64,65.15},{0,-9560.26,-697.08,99.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169271,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3754.41,-4466.63,65.15},{0,-9562.28,-741.03,99.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169272,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3752.56,-4466.7,65.15},{0,-9560.43,-741.2,99.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169273,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3767.92,-4433.23,65.1},{0,-9574.03,-706.96,99.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169274,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3741.29,-4458.39,65.11},{0,-9548.75,-733.49,99.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169275,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3739.91,-4457.16,65.11},{0,-9547.31,-732.33,99.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169276,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3767.9,-4456.58,65.14},{0,-9575.22,-730.29,99.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169277,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3746.88,-4447.23,65.0},{0,-9553.75,-722.05,99.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169278,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3751.61,-4449.81,64.99},{0,-9558.61,-724.38,99.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169279,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3769.57,-4439.52,56.28},{0,-9576.0,-713.16,90.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169280,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3770.08,-4447.37,56.28},{0,-9576.93,-720.98,90.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169281,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3740.07,-4454.4,56.28},{0,-9547.32,-729.56,90.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169282,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3737.16,-4441.97,56.28},{0,-9543.76,-717.3,90.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169283,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3761.26,-4429.75,56.28},{0,-9567.19,-703.84,90.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169284,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3746.37,-4447.24,30.61},{0,-9553.23,-722.09,64.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169285,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3757.18,-4442.73,30.61},{0,-9563.79,-717.01,64.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169287,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3765.22,-4459.15,65.14},{0,-9572.68,-732.99,99.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169288,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3745.55,-4442.19,65.03},{0,-9552.15,-717.08,99.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169289,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3757.49,-4452.96,65.03},{0,-9564.64,-727.22,99.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169290,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3768.54,-4452.31,56.28},{0,-9575.64,-725.98,90.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169291,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3743.89,-4431.12,56.28},{0,-9549.92,-706.12,90.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169292,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3741.8,-4438.33,30.61},{0,-9548.21,-713.43,64.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169293,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3747.05,-4433.02,30.61},{0,-9553.18,-707.85,64.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169294,kind="object",names={enUS="Tablet of the Seven"},flags=0,spawns={[[{0,-7826.9,-1851.92,130.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169966,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-14381.7,374.04,23.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169967,kind="object",names={enUS="Booty Bay Blacksmith"},flags=0,spawns={[[{0,-14373.2,375.78,28.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169968,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,-925.45,-3690.82,8.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169969,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,-923.12,-3686.86,8.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169996,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,18.48,784.41,64.94},{0,-332.31,1565.63,25.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169997,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,18.48,786.79,64.94},{0,-329.93,1565.65,25.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169998,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,19.73,788.15,64.94},{0,-328.56,1564.41,25.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=169999,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,21.9,788.15,64.94},{0,-328.55,1562.24,25.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170000,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,23.97,788.15,64.94},{0,-328.53,1560.18,25.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170001,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10321.8,373.95,65.27},{0,-10528.7,-1221.58,32.88},{0,-418.78,1575.43,24.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170002,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-406.98,1599.41,18.12},{0,-336.15,1528.59,18.0},{0,-329.61,1467.9,31.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170035,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-122.39,779.06,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170036,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-124.55,778.81,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170037,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-126.57,778.58,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170038,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-109.71,780.5,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170039,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-107.69,780.73,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170040,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-105.54,780.98,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170041,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-123.88,791.8,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170042,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-125.9,791.57,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170043,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-128.06,791.33,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170044,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-127.01,796.43,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170045,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-121.6,797.05,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170046,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-99.15,787.87,66.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170055,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10563.5,-1104.14,30.19},{0,2316.24,273.45,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170056,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10561.3,-1103.84,30.19},{0,2315.7,271.35,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170057,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10559.3,-1103.56,30.19},{0,2315.19,269.38,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170058,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10576.1,-1105.92,30.19},{0,2319.44,285.8,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170059,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10578.1,-1106.2,30.19},{0,2319.95,287.77,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170060,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10580.3,-1106.5,30.19},{0,2320.49,289.87,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170061,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10561.7,-1116.84,30.19},{0,2303.81,276.62,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170062,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10559.7,-1116.56,30.19},{0,2303.3,274.65,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170063,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10557.5,-1116.26,30.19},{0,2302.75,272.55,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170064,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10558.4,-1121.39,30.19},{0,2298.37,275.36,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170065,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10563.8,-1122.14,30.19},{0,2299.73,280.63,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170066,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10586.5,-1113.56,30.19},{0,2316.35,298.31,37.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170073,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-3676.61,-732.94,10.96},{0,-9268.23,352.68,76.71},{0,-9176.61,-1.05,80.41},{0,-9879.74,324.18,37.76},{0,-9480.28,-1356.42,46.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170347,kind="object",names={enUS="Chair"},flags=0,spawns={[[{0,-9391.43,-66.64,64.42},{0,-9537.38,-1425.97,57.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170348,kind="object",names={enUS="Chair"},flags=0,spawns={[[{0,-9390.25,-64.57,64.42},{0,-9537.38,-1428.35,57.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170349,kind="object",names={enUS="Chair"},flags=0,spawns={[[{0,-9388.5,-64.01,64.42},{0,-9538.63,-1429.71,57.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170350,kind="object",names={enUS="Chair"},flags=0,spawns={[[{0,-9386.61,-65.07,64.42},{0,-9540.79,-1429.71,57.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170351,kind="object",names={enUS="Chair"},flags=0,spawns={[[{0,-9384.81,-66.09,64.42},{0,-9542.86,-1429.71,57.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170353,kind="object",names={enUS="Doodad_G_HologramDwarf01"},flags=0,spawns={[[{70,150.5,305.93,-52.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170354,kind="object",names={enUS="War Quarter"},flags=0,spawns={[[{0,1598.8,381.96,-58.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170355,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1537.4,241.81,-59.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170439,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,387.75,-158.4,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170440,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,328.05,-145.9,-64.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170441,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,781.01,-35.28,-53.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170442,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,571.72,-87.81,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170443,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,568.48,-103.18,-45.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170444,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,714.77,54.99,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170445,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,711.53,39.62,-45.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170446,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,814.66,-174.76,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170447,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,841.27,-191.12,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170448,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,864.76,-138.7,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170449,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,875.88,-170.52,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170450,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,846.84,-148.81,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170451,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,857.4,-203.16,-43.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170452,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,905.26,-198.32,-43.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170453,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,864.72,-197.9,-43.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170454,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,861.91,-198.12,-43.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170455,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,877.22,-203.72,-43.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170456,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,976.34,-323.2,-70.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170457,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,991.85,-356.76,-65.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170458,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,988.14,-380.08,-66.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170459,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,975.16,-397.2,-61.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170460,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,972.81,-408.59,-60.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170461,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,953.67,-429.44,-54.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170462,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,959.95,-436.88,-55.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170463,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,925.64,-436.31,-56.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170464,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,916.33,-435.01,-55.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170465,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,908.45,-407.6,-49.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170466,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,899.68,-408.18,-49.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170467,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,892.74,-407.47,-49.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170468,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,897.0,-414.01,-49.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170469,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,798.55,-212.56,-43.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170470,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,797.14,-214.99,-43.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170471,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,809.89,-218.72,-43.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170472,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1346.45,-763.97,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170473,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1346.59,-769.58,-85.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170474,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1346.45,-766.74,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170475,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1346.45,-781.05,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170476,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1346.45,-778.28,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170477,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.43,-781.05,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170478,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.43,-778.28,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170479,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.43,-766.74,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170480,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.43,-763.97,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170481,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1350.63,-781.05,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170482,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1350.63,-778.28,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170483,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1350.63,-766.74,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170484,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1350.63,-763.97,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170485,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1346.59,-774.92,-85.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170486,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1346.59,-772.35,-85.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170487,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-778.14,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170488,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1414.79,-769.96,-85.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170489,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1414.79,-775.3,-85.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170490,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1414.93,-778.14,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170491,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1414.79,-772.52,-85.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170492,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1414.93,-766.59,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170493,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-766.59,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170494,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-763.83,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170495,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1414.93,-763.83,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170496,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-780.91,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170497,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1410.75,-763.83,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170498,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1410.75,-766.59,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170499,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1410.75,-778.14,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170500,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1410.75,-780.91,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170501,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1414.93,-780.91,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170502,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-792.11,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170503,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-786.49,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170504,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-789.34,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170505,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-760.86,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170506,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-758.09,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170507,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-755.24,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170508,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1412.95,-752.47,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170509,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.44,-761.11,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170510,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.44,-758.34,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170511,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.44,-755.48,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170512,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.44,-752.72,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170513,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.44,-783.97,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170514,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.44,-789.59,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170515,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1348.44,-792.36,-85.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170516,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1293.62,-399.63,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170517,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1290.85,-399.63,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170518,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1293.64,-404.21,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170519,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1290.87,-404.21,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170520,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1293.64,-451.67,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170521,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1290.87,-451.67,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170522,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1290.85,-447.09,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170523,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1470.93,-451.67,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170524,kind="object",names={enUS="Bench]"},flags=0,spawns={[[{230,1468.17,-451.67,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170525,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1470.91,-447.09,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170526,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1468.14,-447.09,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170527,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1470.93,-404.21,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170528,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1470.91,-399.63,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170529,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1468.14,-399.63,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170530,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1468.17,-404.21,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170531,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1382.29,-385.03,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170532,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1379.53,-385.03,-92.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170533,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1382.29,-398.31,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170534,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1378.98,-398.31,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170535,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1368.48,-406.05,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170536,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1368.48,-402.74,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170537,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1368.48,-414.95,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170538,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1368.48,-411.64,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170539,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1368.48,-445.8,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170540,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1368.48,-442.49,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170541,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1368.48,-435.96,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170542,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1368.48,-432.65,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170543,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1392.44,-435.96,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170544,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1392.44,-432.65,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170545,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1392.44,-442.49,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170546,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1392.44,-445.8,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170547,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1392.44,-414.95,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170548,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1392.44,-411.64,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170549,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1392.44,-406.05,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170550,kind="object",names={enUS="Bench"},flags=0,spawns={[[{230,1392.44,-402.74,-94.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170551,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1376.16,-828.83,-91.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170552,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1384.54,-828.83,-91.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170553,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1381.39,-827.56,-91.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170554,kind="object",names={enUS="Chair"},flags=0,spawns={[[{230,1379.13,-827.56,-91.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170555,kind="object",names={enUS="Doodad_BurningGiantWheel01"},flags=0,spawns={[[{230,436.75,-343.55,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170556,kind="object",names={enUS="Doodad_BlackRockDoors01"},flags=0,spawns={[[{230,496.21,121.04,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170557,kind="object",names={enUS="Doodad_BlackRockDoorSingle01"},flags=0,spawns={[[{230,488.85,87.22,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170558,kind="object",names={enUS="The Lyceum"},flags=0,spawns={[[{230,1311.48,-343.07,-92.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170559,kind="object",names={enUS="Shadowforge Gate"},flags=0,spawns={[[{230,496.4,16.01,-70.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170560,kind="object",names={enUS="Shadowforge Gate"},flags=0,spawns={[[{230,569.59,-9.36,-70.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170561,kind="object",names={enUS="Supply Room Door"},flags=0,spawns={[[{230,404.64,-60.52,-63.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170562,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{230,284.6,-85.76,-76.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170563,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{230,319.47,-216.32,-77.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170564,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{230,375.6,-189.42,-70.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170565,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{230,412.17,-202.4,-65.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170566,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{230,550.31,-277.69,-75.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170567,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{230,556.92,-243.2,-70.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170568,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{230,589.74,-141.63,-68.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170569,kind="object",names={enUS="Cell Door"},flags=0,spawns={[[{230,630.37,-160.27,-71.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170570,kind="object",names={enUS="East Garrison Door"},flags=0,spawns={[[{230,560.53,-51.82,-60.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170571,kind="object",names={enUS="Bar Door"},flags=0,spawns={[[{230,870.69,-228.94,-43.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170572,kind="object",names={enUS="Doodad_BlackRockIronDoor02"},flags=0,spawns={[[{230,1449.13,-342.32,-92.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170573,kind="object",names={enUS="Golem Room North"},flags=0,spawns={[[{230,1389.55,-555.85,-92.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170574,kind="object",names={enUS="Golem Room South"},flags=0,spawns={[[{230,1370.65,-555.85,-92.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170575,kind="object",names={enUS="Thone Room Doors"},flags=0,spawns={[[{230,1380.12,-710.48,-92.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170576,kind="object",names={enUS="Doodad_BlackRockDoors02"},flags=0,spawns={[[{230,1230.33,-205.21,-85.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170577,kind="object",names={enUS="Doodad_BlackRockDoors03"},flags=0,spawns={[[{230,1262.85,-293.8,-78.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170578,kind="object",names={enUS="Doodad_DarkIronDwarfRune_A01"},flags=0,spawns={[[{230,1029.22,-257.99,-61.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170579,kind="object",names={enUS="Doodad_DarkIronDwarfRune_B01"},flags=0,spawns={[[{230,1046.23,-241.01,-61.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=170580,kind="object",names={enUS="Doodad_DarkIronDwarfRune_C01"},flags=0,spawns={[[{230,1012.28,-274.91,-61.95}]]}}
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
