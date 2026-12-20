BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32861,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6097.17,406.98,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32862,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6095.36,405.56,395.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32863,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6115.78,389.71,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32878,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-4798.47,-2967.52,321.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32879,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,10405.6,715.28,1321.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32880,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{1,9755.68,905.11,1295.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32881,kind="object",names={enUS="Roaring Bonfire"},flags=0,spawns={[[{0,-5037.6,-2679.46,319.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32882,kind="object",names={enUS="Raging Fire"},flags=0,spawns={[[{0,-4902.57,-3904.98,300.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32883,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-6271.45,-3721.41,244.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32884,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{0,-6028.05,-2991.77,401.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=32885,kind="object",names={enUS="Raging Bonfire"},flags=0,spawns={[[{0,-5971.39,-2972.43,387.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=33998,kind="object",names={enUS="Sewers"},flags=0,spawns={[[{0,1595.85,382.09,-59.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=33999,kind="object",names={enUS="Sewers"},flags=0,spawns={[[{0,1569.15,413.04,-58.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34012,kind="object",names={enUS="Sewers"},flags=0,spawns={[[{0,1520.24,365.82,-50.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34013,kind="object",names={enUS="Sewers"},flags=0,spawns={[[{0,1515.52,391.03,-49.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34025,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5855.89,-2643.32,308.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34026,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5855.47,-2642.44,308.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34027,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5852.75,-2644.09,309.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34028,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5854.64,-2643.84,308.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34029,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5853.54,-2643.08,309.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34030,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5852.02,-2647.87,308.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34031,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5856.64,-2646.11,308.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34032,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5208.5,-2351.77,399.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34033,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5205.87,-2356.05,398.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34034,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5493.69,-2423.16,406.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34035,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5490.91,-2426.32,406.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34036,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5210.78,-2355.46,398.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34037,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5493.21,-2424.1,406.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34038,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-5492.45,-2424.57,406.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34167,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6131.24,372.46,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34168,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6112.69,386.25,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34357,kind="object",names={enUS="BerryFizz Potions and Mixed Drinks"},flags=0,spawns={[[{369,146.44,27.88,0.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34360,kind="object",names={enUS="Dwarven Brazier"},flags=0,spawns={[[{0,-4601.62,-889.11,524.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34571,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-5579.16,-435.34,397.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=34572,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-2603.53,-2284.22,86.3},{0,212.65,-1966.46,140.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35251,kind="object",names={enUS="Karnitol's Chest"},flags=0,spawns={[[{1,-460.79,2609.83,2.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35252,kind="object",names={enUS="Ancient Relic"},flags=0,spawns={[[{0,-3522.12,-1799.96,23.94},{0,-3549.77,-1723.89,81.99},{0,-3525.93,-1884.6,24.24},{0,-3469.87,-1836.43,17.29},{0,-3444.59,-1833.84,24.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35593,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{33,-220.58,2258.18,77.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35594,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{33,-219.69,2259.45,77.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35595,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{33,-218.51,2260.46,77.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35596,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{33,-215.0,2270.45,77.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35597,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{33,-214.75,2272.27,77.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35598,kind="object",names={enUS="Roaring Fire"},flags=0,spawns={[[{33,-213.2,2273.37,77.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=35844,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-8243.15,-2990.82,8.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36070,kind="object",names={enUS="War Quarter"},flags=0,spawns={[[{0,1596.28,300.25,-58.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36071,kind="object",names={enUS="War Quarter"},flags=0,spawns={[[{0,1655.01,239.62,-59.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36072,kind="object",names={enUS="The Apothecarium"},flags=0,spawns={[[{0,1595.68,382.0,-57.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36073,kind="object",names={enUS="Rogues' Quarter"},flags=0,spawns={[[{0,1581.75,219.83,-56.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36077,kind="object",names={enUS="The Apothecarium"},flags=0,spawns={[[{0,1596.33,300.57,-59.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36078,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1457.71,240.69,-58.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36079,kind="object",names={enUS="The Apothecarium"},flags=0,spawns={[[{0,1540.27,292.4,-59.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36080,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1597.27,380.38,-58.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36082,kind="object",names={enUS="Magic Quarter"},flags=0,spawns={[[{0,1650.0,184.33,-58.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36083,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1733.97,238.88,-58.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36085,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1594.94,102.18,-58.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36086,kind="object",names={enUS="Magic Quarter"},flags=0,spawns={[[{0,1651.47,185.83,-59.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36090,kind="object",names={enUS="Magic Quarter"},flags=0,spawns={[[{0,1735.61,237.53,-59.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36091,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1653.59,238.43,-58.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36092,kind="object",names={enUS="Magic Quarter"},flags=0,spawns={[[{0,1596.68,100.58,-57.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36093,kind="object",names={enUS="Magic Quarter"},flags=0,spawns={[[{0,1654.68,239.62,-58.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36094,kind="object",names={enUS="The Apothecarium"},flags=0,spawns={[[{0,1541.74,293.89,-58.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36095,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1653.47,240.71,-58.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36096,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1594.15,182.2,-59.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36098,kind="object",names={enUS="The Apothecarium"},flags=0,spawns={[[{0,1536.05,240.63,-59.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36102,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1650.48,293.54,-58.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36105,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1649.9,186.0,-58.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36113,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1541.11,186.01,-58.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36118,kind="object",names={enUS="Trade Quarter"},flags=0,spawns={[[{0,1596.36,182.13,-59.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36126,kind="object",names={enUS="Royal Quarter"},flags=0,spawns={[[{0,1513.67,389.71,-49.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36127,kind="object",names={enUS="Royal Quarter"},flags=0,spawns={[[{0,1450.02,331.97,-49.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36396,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{0,-11306.5,-3404.67,7.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36397,kind="object",names={enUS="Royal Quarter"},flags=0,spawns={[[{0,1474.84,364.13,-57.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36398,kind="object",names={enUS="Royal Quarter"},flags=0,spawns={[[{0,1520.36,365.52,-49.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36645,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-10842.7,-2717.93,7.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36738,kind="object",names={enUS="The Book of Ur"},flags=0,spawns={[[{33,-155.17,2185.61,130.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36977,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-783.03,-503.24,18.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36979,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3717.64,-4547.57,25.87},{0,-3721.89,-808.96,25.44},{0,-9621.92,674.77,52.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36980,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3736.07,-4549.83,11.92},{0,-3734.55,-795.39,11.49},{0,-9608.22,662.23,38.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36981,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3733.18,-4548.4,11.92},{0,-3731.7,-796.88,11.49},{0,-9611.19,663.5,38.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36982,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3722.04,-4538.69,25.87},{0,-3717.29,-800.19,25.44},{0,-9625.8,665.66,52.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36983,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{1,-3738.71,-4556.2,27.24},{0,-3741.26,-796.99,26.81},{0,-9601.67,664.35,53.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36984,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{1,-3740.22,-4553.11,27.24},{0,-3739.64,-793.95,26.81},{0,-9603.04,661.2,53.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36985,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{1,-3741.99,-4549.49,27.24},{0,-3737.75,-790.4,26.81},{0,-9604.64,657.51,53.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36986,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{1,-3739.36,-4541.71,27.24},{0,-3729.92,-787.95,26.81},{0,-9612.26,654.45,53.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36987,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{1,-3742.9,-4543.63,27.24},{0,-3733.55,-786.21,26.81},{0,-9608.5,653.01,53.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36988,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{1,-3734.16,-4561.56,27.24},{0,-3742.92,-803.82,26.81},{0,-9600.54,671.3,53.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36989,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{1,-3730.54,-4559.8,27.24},{0,-3739.36,-805.72,26.81},{0,-9604.24,672.9,53.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36996,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3733.1,-4579.59,11.92},{0,-3756.88,-815.28,11.49},{0,-9587.52,683.82,38.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36997,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3734.81,-4577.39,11.92},{0,-3756.11,-812.6,11.49},{0,-9588.08,681.09,38.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=36998,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3731.79,-4578.11,11.92},{0,-3754.92,-815.47,11.49},{0,-9589.5,683.85,38.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37025,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10900.1,-3376.07,66.51},{0,-11070.9,-3452.88,66.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37026,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10932.4,-3400.57,80.45},{0,-11066.0,-3412.56,80.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37027,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10898.2,-3378.53,66.51},{0,-11074.0,-3452.53,66.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37028,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10930.3,-3390.91,80.45},{0,-11060.6,-3420.84,80.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37029,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10914.6,-3400.72,66.51},{0,-11078.5,-3425.28,66.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37030,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10917.7,-3400.04,66.51},{0,-11075.9,-3423.56,66.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37031,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-10898.1,-3375.75,66.51},{0,-11072.0,-3454.51,66.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37032,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10908.5,-3397.46,81.82},{0,-11080.5,-3431.97,81.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37033,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10908.6,-3390.43,81.82},{0,-11075.3,-3436.74,81.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37034,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10909.2,-3400.81,81.82},{0,-11082.3,-3429.09,81.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37035,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10912.6,-3389.52,81.82},{0,-11071.9,-3434.55,81.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37036,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10910.1,-3404.73,81.82},{0,-11084.5,-3425.71,81.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37037,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10917.1,-3409.13,81.82},{0,-11082.9,-3417.67,81.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37038,kind="object",names={enUS="High Back Chair"},flags=0,spawns={[[{0,-10913.1,-3409.86,81.82},{0,-11086.1,-3420.01,81.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37051,kind="object",names={enUS="War Room Chair"},flags=0,spawns={[[{0,477.04,-217.32,167.85},{0,1006.34,700.12,76.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37089,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,507.41,-266.76,154.46},{0,948.59,694.5,62.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37090,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,504.03,-208.33,176.59},{0,1002.59,671.92,85.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37091,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,514.6,-228.27,176.59},{0,980.03,671.15,85.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37092,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,484.05,-220.74,167.71},{0,1000.19,695.32,76.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37093,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,518.79,-260.7,154.46},{0,949.04,681.61,62.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37094,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,493.7,-215.75,167.71},{0,1000.44,684.46,76.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37095,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,472.23,-225.53,176.59},{0,1001.07,708.04,85.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37096,kind="object",names={enUS="Fiery Brazier"},flags=0,spawns={[[{0,482.85,-245.07,176.59},{0,978.85,707.07,85.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37097,kind="object",names={enUS="Summoning Circle"},flags=0,spawns={[[{0,1704.79,42.22,-63.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37098,kind="object",names={enUS="Perrine's Chest"},flags=0,spawns={[[{0,1802.02,726.09,48.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37099,kind="object",names={enUS="Atal'ai Tablet"},flags=0,spawns={[[{109,-279.37,85.92,-88.58},{109,-290.9,90.19,-170.11},{109,-307.4,121.21,-170.13},{109,-335.36,15.45,-69.39},{109,-335.89,118.9,-49.02},{109,-340.65,162.69,-107.08},{109,-344.04,119.62,-148.78},{109,-351.32,76.9,-130.94},{109,-354.17,150.35,-67.6},{109,-360.43,59.1,-128.81},{109,-362.3,243.17,-90.83},{109,-375.58,56.77,-87.11},{109,-381.56,168.78,-89.24},{0,-10290.4,-3970.14,-73.65},{0,-10291.2,-3936.29,-70.65},{0,-10301.7,-3841.17,-37.35},{0,-10308.2,-3958.74,-70.65},{0,-10312.3,-3876.39,-37.34},{0,-10335.1,-3937.92,-96.76},{0,-10337.8,-3851.45,-52.64},{0,-10346.3,-3967.85,-83.11},{0,-10349.5,-3893.36,-96.76},{0,-10359.4,-3962.76,-82.25},{0,-10370.9,-3980.15,-77.19},{0,-10376.2,-3961.71,-83.1},{0,-10377.9,-3950.25,-96.81},{0,-10378.4,-4018.2,-76.22},{109,-383.35,1.72,-148.69},{109,-383.57,154.87,-128.89},{109,-396.75,77.05,-90.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37118,kind="object",names={enUS="Galen's Cage"},flags=0,spawns={[[{0,-9898.3,-3724.76,21.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=37478,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-4833.13,-1187.89,502.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38028,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4874.44,148.86,61.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38029,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4879.77,187.63,59.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38030,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4874.95,98.51,87.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38147,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-850.73,-587.19,18.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38491,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,-10594.3,-1159.22,28.25},{0,-344.82,1502.01,17.0},{0,2230.72,313.74,34.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38492,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10588.0,-1157.23,30.06},{0,-346.74,1495.69,18.81},{0,2237.23,314.84,36.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38493,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10593.5,-1165.65,30.06},{0,-350.58,1504.99,18.81},{0,2230.62,307.26,36.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38494,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10600.7,-1154.29,30.06},{0,-337.11,1504.51,18.81},{0,2225.04,319.52,36.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=38495,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10595.1,-1152.65,30.06},{0,-338.95,1498.94,18.81},{0,2230.84,320.36,36.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40197,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4836.04,180.97,55.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40198,kind="object",names={enUS="Fire"},flags=0,spawns={[[{129,2409.97,954.72,54.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40199,kind="object",names={enUS="Fire"},flags=0,spawns={[[{129,2394.63,886.03,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40200,kind="object",names={enUS="Fire"},flags=0,spawns={[[{129,2399.8,893.1,39.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40201,kind="object",names={enUS="Fire"},flags=0,spawns={[[{129,2361.76,965.17,39.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40298,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4063.53,424.81,50.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40299,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4977.81,66.85,106.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40301,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4980.2,191.3,55.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=40303,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,1395.34,140.09,-62.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41185,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4879.21,468.94,19.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41186,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4835.98,540.72,20.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41187,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4727.0,586.58,35.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41188,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4802.78,914.16,133.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41189,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4772.83,905.03,142.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41190,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4803.74,878.26,142.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41191,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4756.43,853.68,142.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41192,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4759.15,824.99,140.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41193,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4882.82,673.61,42.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41194,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-4185.25,387.25,61.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=41195,kind="object",names={enUS="Southshore Town Hall"},flags=0,spawns={[[{0,-876.55,-520.65,12.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=43116,kind="object",names={enUS="Bone Fire"},flags=0,spawns={[[{0,-11311.2,1560.59,37.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=43117,kind="object",names={enUS="Bone Fire"},flags=0,spawns={[[{0,-11338.9,1571.23,33.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=43118,kind="object",names={enUS="Bone Fire"},flags=0,spawns={[[{0,-11339.2,1533.54,28.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=43119,kind="object",names={enUS="Bone Fire"},flags=0,spawns={[[{0,-11336.8,1544.15,29.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=43120,kind="object",names={enUS="Bone Fire"},flags=0,spawns={[[{0,-11327.5,1559.62,26.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=43121,kind="object",names={enUS="Bone Fire"},flags=0,spawns={[[{0,-11282.6,1585.34,36.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=43122,kind="object",names={enUS="Bone Fire"},flags=0,spawns={[[{0,-11311.7,1589.71,36.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=47296,kind="object",names={enUS="Mesa Elevator"},flags=0,spawns={[[{1,-1028.04,-28.36,69.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=47297,kind="object",names={enUS="Mesa Elevator"},flags=0,spawns={[[{1,-1037.27,-49.24,140.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48403,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,29.7,372.83,-40.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48405,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-215.52,7.15,-48.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48406,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-247.48,-7.59,-48.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48407,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-208.76,-2.7,-48.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48408,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-216.16,-6.56,-48.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48409,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-205.88,-33.36,-46.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48410,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-243.49,-16.64,-48.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48411,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-11.23,278.88,-48.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48412,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-36.8,301.93,-44.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48413,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,23.54,220.78,-31.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48414,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,26.64,221.42,-31.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48415,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-255.13,372.41,-37.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48416,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,24.46,223.4,-31.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48417,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,19.61,212.71,-30.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48418,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,16.75,234.99,-31.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48419,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,22.43,214.41,-30.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48420,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-269.12,-37.75,-43.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48421,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-46.49,278.33,-49.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48422,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-46.58,276.38,-49.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48423,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-259.39,370.13,-37.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48424,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,51.49,324.96,-43.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48425,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,42.93,326.45,-43.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48426,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,44.99,326.25,-43.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48427,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-126.33,332.6,-44.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48428,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-127.33,331.13,-44.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48429,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,30.48,317.57,-39.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48430,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-154.32,327.64,-44.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48431,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-139.77,270.43,-52.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48432,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-211.48,-33.48,-47.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48433,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-135.82,293.89,-45.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48434,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-140.42,267.26,-52.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48435,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-215.63,361.52,-39.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48436,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-138.72,267.54,-52.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48437,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-213.75,7.63,-48.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48438,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-197.55,272.14,-48.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48439,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-198.3,270.63,-48.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48440,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-166.53,206.86,-49.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48442,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-164.88,215.45,-48.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48443,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-85.31,336.9,-48.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48444,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-88.72,313.44,-51.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48445,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-214.74,5.66,-48.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48446,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-155.15,223.66,-46.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48447,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-65.37,361.65,-51.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48448,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-74.95,355.6,-51.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48450,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-73.32,355.06,-51.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48451,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-162.02,205.42,-49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48452,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-19.02,341.36,-40.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48453,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-18.09,343.81,-40.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48454,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-9.41,319.77,-39.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48455,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-244.41,-9.22,-48.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48457,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-36.65,337.48,-39.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48458,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-215.22,384.68,-38.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48459,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-223.82,-52.86,-45.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48460,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-68.47,356.61,-51.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48461,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,27.24,290.93,-39.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48462,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-103.49,210.84,-41.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48463,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-15.81,341.42,-41.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48464,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-103.14,212.68,-41.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48465,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,7.36,404.68,-46.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48466,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-94.94,203.88,-39.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48467,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,8.29,406.72,-46.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48468,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,6.15,390.77,-44.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48469,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-152.81,364.38,-33.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48470,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-360.69,122.37,-45.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48471,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-242.87,9.16,-47.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48472,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-242.78,-18.54,-48.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48473,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-144.19,393.7,-40.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48474,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-141.79,394.54,-39.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48475,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-139.3,393.07,-40.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48476,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,5.14,407.55,-47.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48477,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-360.42,119.55,-44.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48478,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-354.06,113.16,-44.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48479,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-162.74,391.29,-36.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48480,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-158.08,363.42,-33.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48481,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-165.19,392.62,-36.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48482,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-165.34,394.3,-36.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48483,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-12.74,276.12,-48.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48484,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-8.04,279.0,-48.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48485,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,52.88,345.38,-40.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48486,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,28.78,375.1,-40.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48487,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-142.09,391.4,-40.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48488,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-110.74,231.83,-52.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48489,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-109.96,234.26,-52.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48490,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-218.36,362.31,-39.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48491,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-120.34,238.51,-48.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48492,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,49.71,348.34,-40.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48493,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,26.71,372.6,-40.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48494,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-112.48,234.12,-52.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48495,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-246.79,242.17,-46.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48496,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-211.64,215.49,-46.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48497,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-246.5,265.0,-50.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48498,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-245.44,286.36,-48.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48500,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-32.09,303.0,-45.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48501,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-35.16,301.21,-44.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48502,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-247.08,286.44,-48.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48503,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-246.14,275.35,-50.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48504,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-247.82,275.45,-50.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48505,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-255.65,267.58,-50.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48506,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-248.06,238.93,-46.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48507,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-148.23,244.51,-40.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48508,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-100.86,330.38,-47.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48509,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-246.49,215.41,-46.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48510,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-241.04,-16.81,-48.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48511,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-240.03,-18.56,-48.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48512,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{70,-215.03,-8.55,-48.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48513,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-214.31,213.87,-46.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48514,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-215.03,215.95,-46.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48515,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{70,-193.62,-20.88,-33.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48516,kind="object",names={enUS="Master Control Program"},flags=0,spawns={[[{1,-2085.13,-3748.74,3.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48517,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6163.07,-3000.53,228.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48518,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6138.69,-3096.62,224.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48519,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6066.43,-3020.48,230.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48520,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6163.81,-2968.93,210.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48521,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6192.9,-3004.55,225.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48522,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6150.58,-3098.18,223.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48523,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6155.69,-2964.04,210.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48524,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6151.96,-3098.85,223.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48525,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6120.55,-2942.51,207.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48526,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6110.98,-2970.5,207.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48527,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6122.18,-2992.53,222.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48528,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6139.4,-3015.15,219.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48529,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6111.72,-2938.05,207.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48530,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6061.77,-3021.59,230.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48531,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6135.69,-2975.35,208.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48532,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6094.76,-2970.93,207.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48533,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6062.69,-3023.0,229.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48534,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6120.6,-2944.96,207.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48535,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6094.76,-2941.78,207.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48536,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6096.77,-2970.05,207.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48537,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6122.41,-2943.32,207.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48538,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6095.34,-2969.19,207.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48539,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6104.82,-2976.46,207.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48540,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6109.06,-2969.27,207.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48541,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6135.29,-2980.94,208.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48542,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6122.29,-2946.06,207.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48543,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6200.37,-3039.95,220.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48544,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,-6181.35,-3069.48,219.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48545,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6114.2,-3019.08,220.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48546,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6141.44,-3015.17,219.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48547,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6113.2,-2941.2,207.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48548,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6114.17,-3015.52,221.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48549,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6076.05,-3087.11,250.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48550,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6077.21,-3088.31,250.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48551,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6102.7,-3034.05,249.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48552,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6121.4,-2906.72,211.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48553,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6100.3,-3043.31,249.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48554,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6141.1,-3017.22,219.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48555,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6115.16,-3017.29,221.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48556,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6157.06,-2966.53,210.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48557,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6074.16,-3088.43,250.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48558,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6097.39,-3043.9,250.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48559,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6115.95,-3068.96,249.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48560,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6163.8,-2970.61,210.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48561,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6101.15,-3102.8,252.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48562,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6102.53,-3101.9,252.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48563,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6115.32,-3071.52,249.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48564,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6083.87,-3052.45,251.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48565,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6096.76,-2942.02,208.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48566,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6142.98,-2918.02,211.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48567,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6093.83,-3162.96,253.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48568,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6284.95,-2919.03,231.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48569,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6195.01,-3051.69,213.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48570,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6080.58,-3046.84,251.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48571,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6193.5,-3052.35,213.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48572,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6203.01,-3034.45,220.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48573,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6162.37,-2995.2,228.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48574,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6195.33,-3001.48,225.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48575,kind="object",names={enUS="Short Wooden Seat"},flags=0,spawns={[[{0,-6194.48,-3005.02,225.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=48576,kind="object",names={enUS="Dwarven Campfire"},flags=0,spawns={[[{0,-6059.24,-3138.35,253.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=49485,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{1,-2367.1,-1982.81,105.02},{1,-2357.73,-352.28,-0.64},{1,905.73,917.91,114.57},{1,-4448.88,248.14,47.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=49486,kind="object",names={enUS="Warm Fire"},flags=0,spawns={[[{1,-2373.94,-1999.79,96.81},{1,-2375.28,-347.1,-8.85},{1,889.2,925.77,106.36},{1,-4463.85,237.63,39.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=49487,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-2372.38,-1985.42,96.8},{1,-2360.83,-347.27,-8.87},{1,903.45,923.33,106.35},{1,-4454.72,248.83,39.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50445,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-1458.03,-95.21,159.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50446,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-1452.56,-85.92,159.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50447,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-1444.73,-100.51,161.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50448,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-1440.98,-94.14,161.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50449,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-1466.44,-79.14,161.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50450,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-1470.19,-85.51,161.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50468,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,-1240.23,112.19,129.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50469,kind="object",names={enUS="Thunder Bluff Forge"},flags=0,spawns={[[{1,-1240.52,104.84,128.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50484,kind="object",names={enUS="Cloudweaver's Baskets"},flags=0,spawns={[[{1,-1091.05,-0.08,140.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50485,kind="object",names={enUS="Dawnstrider Enchanters"},flags=0,spawns={[[{1,-1118.26,38.28,141.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50486,kind="object",names={enUS="Bena's Alchemy"},flags=0,spawns={[[{1,-1103.19,20.78,140.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50487,kind="object",names={enUS="Holistic Herbalism"},flags=0,spawns={[[{1,-1114.59,5.89,141.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50488,kind="object",names={enUS="Thunder Bluff Armorers"},flags=0,spawns={[[{1,-1139.79,49.54,143.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50489,kind="object",names={enUS="Thunderhorn's Archery"},flags=0,spawns={[[{1,-1161.03,29.6,145.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50490,kind="object",names={enUS="Fruits and Vegetables"},flags=0,spawns={[[{1,-1148.18,27.1,145.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50491,kind="object",names={enUS="Breads and Grains"},flags=0,spawns={[[{1,-1225.58,81.03,130.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50492,kind="object",names={enUS="Thunder Bluff Bank"},flags=0,spawns={[[{1,-1254.99,51.57,126.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50493,kind="object",names={enUS="Karn's Smithy"},flags=0,spawns={[[{1,-1235.28,83.79,130.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50494,kind="object",names={enUS="Hunter Rise"},flags=0,spawns={[[{1,-1266.58,52.51,129.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50495,kind="object",names={enUS="Spirit Rise"},flags=0,spawns={[[{1,-1264.08,53.57,129.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50496,kind="object",names={enUS="Elevator to Mulgore"},flags=0,spawns={[[{1,-1265.76,54.38,129.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50497,kind="object",names={enUS="Spirit Rise"},flags=0,spawns={[[{1,-1202.19,123.82,137.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50498,kind="object",names={enUS="Hunter Rise"},flags=0,spawns={[[{1,-1202.21,121.16,137.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50499,kind="object",names={enUS="Elevator to Mulgore"},flags=0,spawns={[[{1,-1203.34,123.01,136.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50500,kind="object",names={enUS="Spirit Rise"},flags=0,spawns={[[{1,-1284.06,121.83,133.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50501,kind="object",names={enUS="Hunter Rise"},flags=0,spawns={[[{1,-1285.62,120.1,133.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50502,kind="object",names={enUS="Elevator to Mulgore"},flags=0,spawns={[[{1,-1285.61,122.7,133.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50503,kind="object",names={enUS="Thunder Bluff Weapons"},flags=0,spawns={[[{1,-1277.98,81.14,128.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50504,kind="object",names={enUS="Stonehoof Geology"},flags=0,spawns={[[{1,-1244.41,137.31,132.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50505,kind="object",names={enUS="Thunder Bluff Civic Information"},flags=0,spawns={[[{1,-1289.74,131.92,131.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50506,kind="object",names={enUS="Elevator to Mulgore"},flags=0,spawns={[[{1,-1102.72,-1.18,143.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50507,kind="object",names={enUS="Elder Rise"},flags=0,spawns={[[{1,-1103.97,-2.26,143.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50508,kind="object",names={enUS="Elder Rise"},flags=0,spawns={[[{1,-1145.24,35.19,146.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50509,kind="object",names={enUS="Elevator to Mulgore"},flags=0,spawns={[[{1,-1145.23,35.18,145.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50510,kind="object",names={enUS="Spirit Rise"},flags=0,spawns={[[{1,-1145.61,37.06,146.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50511,kind="object",names={enUS="Spirit Rise"},flags=0,spawns={[[{1,-1128.39,57.3,145.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50512,kind="object",names={enUS="Elder Rise"},flags=0,spawns={[[{1,-1128.13,54.94,145.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50513,kind="object",names={enUS="Elevator to Mulgore"},flags=0,spawns={[[{1,-1128.16,54.99,144.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50514,kind="object",names={enUS="Spirit Rise"},flags=0,spawns={[[{1,-1104.79,0.16,143.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50515,kind="object",names={enUS="Hunter Rise"},flags=0,spawns={[[{1,-1091.14,80.94,142.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50516,kind="object",names={enUS="Elevator to Mulgore"},flags=0,spawns={[[{1,-1090.91,78.43,142.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50517,kind="object",names={enUS="Elder Rise"},flags=0,spawns={[[{1,-1090.92,78.43,141.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50518,kind="object",names={enUS="Spirit Rise"},flags=0,spawns={[[{1,-1092.57,78.87,142.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50519,kind="object",names={enUS="Elder Rise"},flags=0,spawns={[[{1,-1200.83,122.66,137.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50520,kind="object",names={enUS="Elder Rise Drums"},flags=0,spawns={[[{1,-1041.88,-214.58,159.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50521,kind="object",names={enUS="Kodo Steak and Ribs"},flags=0,spawns={[[{1,-1186.86,-37.39,162.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50522,kind="object",names={enUS="Mountaintop Bait & Tackle"},flags=0,spawns={[[{1,-1174.24,-73.9,162.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50523,kind="object",names={enUS="Winterhoof Totems"},flags=0,spawns={[[{1,-1183.08,-56.29,161.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50524,kind="object",names={enUS="Aska's Kitchen"},flags=0,spawns={[[{1,-1213.34,-11.34,165.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50525,kind="object",names={enUS="Thunderhoof's Firearms"},flags=0,spawns={[[{1,-1236.0,-57.02,162.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50526,kind="object",names={enUS="Spirit Rise"},flags=0,spawns={[[{1,-1238.72,68.15,130.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50527,kind="object",names={enUS="Hunter Rise"},flags=0,spawns={[[{1,-1240.78,66.29,130.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50528,kind="object",names={enUS="Elevator to Mulgore"},flags=0,spawns={[[{1,-1240.99,67.55,130.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50529,kind="object",names={enUS="Elder Rise"},flags=0,spawns={[[{1,-1200.58,-29.92,166.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50530,kind="object",names={enUS="Hunter Rise"},flags=0,spawns={[[{1,-1202.63,-29.75,166.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50531,kind="object",names={enUS="Hunter Rise"},flags=0,spawns={[[{1,-1225.7,-85.65,164.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50532,kind="object",names={enUS="Elder Rise"},flags=0,spawns={[[{1,-1223.62,-86.05,164.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50533,kind="object",names={enUS="Hunter Rise"},flags=0,spawns={[[{1,-1193.06,-88.06,164.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50534,kind="object",names={enUS="Elder Rise"},flags=0,spawns={[[{1,-1191.07,-87.36,164.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50535,kind="object",names={enUS="Rainsticks"},flags=0,spawns={[[{1,-1192.99,-6.21,165.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50536,kind="object",names={enUS="Hunter's Hall"},flags=0,spawns={[[{1,-1407.07,-110.36,158.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50537,kind="object",names={enUS="Hall of Elders"},flags=0,spawns={[[{1,-1064.84,-241.5,158.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50538,kind="object",names={enUS="Hall of Spirits"},flags=0,spawns={[[{1,-1001.31,230.71,134.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50547,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-2301.75,-458.31,-5.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50548,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-2319.68,-438.99,-5.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50549,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-2295.75,-435.01,-5.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50803,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-2319.64,-1929.54,96.17},{1,-5174.67,-2153.41,94.75},{1,-5466.54,-2459.44,89.4},{1,-2922.91,-231.51,54.29},{1,-1232.67,1740.11,90.39},{1,115.27,-345.37,3.71},{1,-4184.85,793.34,144.98},{1,-4169.95,604.08,70.94},{1,-4334.93,158.69,34.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50804,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-2317.43,-1936.06,96.17},{1,-5179.17,-2148.2,94.75},{1,-5469.37,-2453.16,89.4},{1,-2916.71,-228.52,54.29},{1,-1227.94,1745.11,90.39},{1,118.36,-351.52,3.71},{1,-4178.55,796.11,144.98},{1,-4165.15,599.14,70.94},{1,-4331.1,152.97,34.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50805,kind="object",names={enUS="Burning Embers"},flags=0,spawns={[[{1,-2300.26,-1927.39,96.17},{1,-5191.84,-2162.67,94.75},{1,-5485.63,-2463.44,89.4},{1,-2927.41,-212.53,54.29},{1,-1243.62,1756.25,90.39},{1,134.16,-340.54,3.71},{1,-4188.69,812.46,144.98},{1,-4153.38,614.37,70.94},{1,-4316.76,165.79,34.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50830,kind="object",names={enUS="Stone Anvil"},flags=0,spawns={[[{1,109.2,-591.93,-1.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50831,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,112.12,-591.83,-1.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50910,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-1930.94,-1041.4,43.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50935,kind="object",names={enUS="Sack of Corn"},flags=0,spawns={[[{1,-7564.58,-4754.61,8.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50936,kind="object",names={enUS="Sack of Barley"},flags=0,spawns={[[{0,-9974.27,-3657.53,21.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50937,kind="object",names={enUS="Sack of Rye"},flags=0,spawns={[[{0,-233.93,-3114.39,125.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50961,kind="object",names={enUS="Malem Chest"},flags=0,spawns={[[{1,-82.79,1692.18,88.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50982,kind="object",names={enUS="The Charred Oak"},flags=0,spawns={[[{0,-6850.78,-1538.73,240.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50983,kind="object",names={enUS="Heated Forge"},flags=0,spawns={[[{0,-8099.92,-1524.54,131.87},{0,-12351.7,149.04,2.6},{1,374.21,-4708.36,14.16},{1,-341.14,-2567.83,95.79},{1,2541.93,-3389.39,102.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50984,kind="object",names={enUS="Heated Forge"},flags=0,spawns={[[{1,-1890.75,620.36,107.67},{30,-1250.39,-310.19,61.19},{30,-1250.39,-310.19,61.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50985,kind="object",names={enUS="Heated Forge"},flags=0,spawns={[[{0,-10398.6,-3260.64,20.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50986,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-5289.89,1279.83,50.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50987,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-5356.57,1313.4,35.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50988,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-5540.36,1298.21,20.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=50989,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-5505.21,1384.23,20.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51702,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-8106.03,-1523.98,133.78},{0,-12355.2,144.03,4.51},{1,379.89,-4710.68,16.06},{1,-339.17,-2573.65,97.69},{1,2546.37,-3393.64,104.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51703,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-8093.27,-1528.69,134.05},{0,-12344.8,152.72,4.78},{1,369.06,-4702.45,16.33},{1,-340.06,-2560.08,97.96},{1,2539.31,-3382.01,104.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51704,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,-1891.89,626.39,109.58},{30,-1245.2,-307.06,63.32},{30,-1245.2,-307.06,63.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51705,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,-1892.89,612.83,109.84},{30,-1258.23,-310.98,63.2},{30,-1258.23,-310.98,63.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51706,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10404.0,-3257.64,22.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51707,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-10394.2,-3267.13,22.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51708,kind="object",names={enUS="Eliza's Grave Dirt"},flags=0,spawns={[[{0,-10270.2,53.87,41.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51948,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{1,-425.7,-3163.75,212.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51949,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,-426.53,-3162.13,212.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=51950,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-423.38,-3172.6,212.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=52175,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,1392.59,147.99,-62.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=52176,kind="object",names={enUS="Forge"},flags=0,spawns={[[{0,1684.69,276.82,-62.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=55250,kind="object",names={enUS="Tall Brazier"},flags=0,spawns={[[{1,273.66,-4729.36,13.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=55535,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,6251.44,962.67,1.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=55615,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,1001.47,-4416.67,14.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=55616,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,-985.46,-4417.48,29.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=55774,kind="object",names={enUS="Ragetotem Arms"},flags=0,spawns={[[{1,-1231.24,-42.55,164.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56818,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{43,-350.49,23.14,-100.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56819,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{43,36.49,186.33,-87.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56820,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{43,-15.42,-252.95,-69.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56821,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{43,-148.84,-51.45,-78.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56897,kind="object",names={enUS="Forge"},flags=0,spawns={[[{1,-1068.04,-3534.88,64.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56898,kind="object",names={enUS="Plate-n-Chain"},flags=0,spawns={[[{0,-14361.5,378.58,25.05},{1,-975.08,-3673.82,10.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56901,kind="object",names={enUS="Tan-Your-Hide Leatherworks"},flags=0,spawns={[[{0,-14458.7,423.21,26.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56903,kind="object",names={enUS="Good Food"},flags=0,spawns={[[{0,-14333.7,418.92,9.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56905,kind="object",names={enUS="Swift Flights"},flags=0,spawns={[[{0,-14342.3,412.67,11.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56910,kind="object",names={enUS="The Salty Sailor Tavern"},flags=0,spawns={[[{0,-14461.0,479.12,28.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=56911,kind="object",names={enUS="Stranglethorn Trust Bank"},flags=0,spawns={[[{0,-14421.7,523.76,8.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=57708,kind="object",names={enUS="Lamppost"},flags=0,spawns={[[{1,-938.56,33.15,18.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58369,kind="object",names={enUS="Stolen Iron Chest"},flags=0,spawns={[[{1,-188.27,-2955.17,91.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58388,kind="object",names={enUS="Brazier"},flags=0,spawns={[[{1,1696.92,-3891.0,50.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58389,kind="object",names={enUS="Brazier"},flags=0,spawns={[[{1,1674.99,-3905.79,50.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58595,kind="object",names={enUS="Burning Blade Stash"},flags=0,spawns={[[{1,1464.4,-4691.85,6.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58596,kind="object",names={enUS="Weapons"},flags=0,spawns={[[{0,1609.45,275.39,-34.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58597,kind="object",names={enUS="Bat Handler"},flags=0,spawns={[[{0,1569.9,267.81,-30.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58598,kind="object",names={enUS="General Goods"},flags=0,spawns={[[{0,1569.12,213.63,-30.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58599,kind="object",names={enUS="General Goods"},flags=0,spawns={[[{0,1560.44,255.52,-34.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58600,kind="object",names={enUS="Light Armor"},flags=0,spawns={[[{0,1631.32,254.78,-34.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58601,kind="object",names={enUS="Bank"},flags=0,spawns={[[{0,1606.12,240.15,-42.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58602,kind="object",names={enUS="Bank"},flags=0,spawns={[[{0,1585.13,240.34,-42.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58603,kind="object",names={enUS="Bank"},flags=0,spawns={[[{0,1595.72,250.74,-42.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58604,kind="object",names={enUS="Bank"},flags=0,spawns={[[{0,1595.53,229.75,-42.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58605,kind="object",names={enUS="Heavy Armor"},flags=0,spawns={[[{0,1622.15,267.3,-30.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58606,kind="object",names={enUS="Cooking"},flags=0,spawns={[[{0,1596.14,269.92,-53.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58607,kind="object",names={enUS="Tabards"},flags=0,spawns={[[{0,1591.61,210.29,-53.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58608,kind="object",names={enUS="Guild Creation"},flags=0,spawns={[[{0,1600.37,210.11,-53.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58609,kind="object",names={enUS="Engineering"},flags=0,spawns={[[{0,1409.79,144.26,-50.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58610,kind="object",names={enUS="Alchemist"},flags=0,spawns={[[{0,1406.44,414.36,-80.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58611,kind="object",names={enUS="Relic Vendor"},flags=0,spawns={[[{0,1753.62,60.14,-56.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58612,kind="object",names={enUS="Reagent Vendor"},flags=0,spawns={[[{0,1774.65,80.81,-56.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58613,kind="object",names={enUS="Alchemist"},flags=0,spawns={[[{0,1403.93,380.68,-55.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58614,kind="object",names={enUS="Enchantment"},flags=0,spawns={[[{0,1487.24,285.94,-58.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58615,kind="object",names={enUS="Herbalist"},flags=0,spawns={[[{0,1551.94,349.37,-57.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58616,kind="object",names={enUS="Weapons Merchants"},flags=0,spawns={[[{0,1672.61,316.3,-54.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58617,kind="object",names={enUS="Blacksmith"},flags=0,spawns={[[{0,1694.62,286.7,-56.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58618,kind="object",names={enUS="Bow Merchant"},flags=0,spawns={[[{0,1641.27,349.05,-58.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58619,kind="object",names={enUS="Gunsmith"},flags=0,spawns={[[{0,1705.15,284.35,-58.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58620,kind="object",names={enUS="Mining"},flags=0,spawns={[[{0,1643.31,338.25,-55.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58621,kind="object",names={enUS="Daggers"},flags=0,spawns={[[{0,1550.34,131.82,-58.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58622,kind="object",names={enUS="Leather Work"},flags=0,spawns={[[{0,1496.89,194.18,-54.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58623,kind="object",names={enUS="First Aid"},flags=0,spawns={[[{0,1518.91,163.9,-53.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58624,kind="object",names={enUS="Bag Vendor"},flags=0,spawns={[[{0,1486.69,196.51,-58.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58625,kind="object",names={enUS="Poison"},flags=0,spawns={[[{0,1548.17,142.03,-56.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58626,kind="object",names={enUS="Cartography"},flags=0,spawns={[[{0,1641.53,141.79,-55.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58627,kind="object",names={enUS="Book Dealer"},flags=0,spawns={[[{0,1639.7,131.31,-58.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=58629,kind="object",names={enUS="Staff Merchant"},flags=0,spawns={[[{0,1704.1,194.84,-57.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59517,kind="object",names={enUS="All Things Flora"},flags=0,spawns={[[{0,-14476.7,456.36,31.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59518,kind="object",names={enUS="Nautical Needs"},flags=0,spawns={[[{0,-14342.2,425.57,9.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59529,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{43,-286.25,-234.95,-63.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59530,kind="object",names={enUS="Cauldron"},flags=0,spawns={[[{43,-69.81,-34.24,-60.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59845,kind="object",names={enUS="The Old Port Authority"},flags=0,spawns={[[{0,-14356.3,432.06,9.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59846,kind="object",names={enUS="Kalimdor Airlines"},flags=0,spawns={[[{0,-14435.3,502.05,26.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59847,kind="object",names={enUS="Cuts-N-Bruises Incorporated"},flags=0,spawns={[[{0,-14373.4,410.82,11.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59848,kind="object",names={enUS="Southern Skies Platform"},flags=0,spawns={[[{0,-14471.0,456.06,33.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59850,kind="object",names={enUS="Boucher's Cauldron"},flags=0,spawns={[[{0,-14478.3,431.76,36.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59851,kind="object",names={enUS="A Tailor to Cities"},flags=0,spawns={[[{0,-14439.0,396.75,34.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59852,kind="object",names={enUS="The Happy Bobber"},flags=0,spawns={[[{0,-14447.1,462.52,4.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59853,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14419.3,415.4,22.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59854,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14446.8,446.23,8.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59855,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14398.5,404.67,22.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59856,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14430.8,382.78,32.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59857,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14460.9,411.55,25.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59858,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14484.3,424.27,34.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59859,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14450.9,496.6,14.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59860,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14430.3,425.98,3.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59861,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14461.7,504.14,26.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59862,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14448.7,444.7,3.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59863,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14435.2,434.39,15.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59864,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14455.2,442.53,15.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59865,kind="object",names={enUS="Stove"},flags=0,spawns={[[{0,-14456.8,444.28,20.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=59990,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,2573.17,-49.8,33.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=60393,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{43,-228.12,40.65,-82.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=60394,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{43,-142.38,-64.7,-77.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=60395,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-14454.2,454.25,15.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=60438,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-14447.5,451.15,15.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=60439,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-14448.9,446.73,15.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=60440,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-14445.8,449.26,15.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61035,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6370.07,-3130.66,283.88},{1,-4081.48,-2355.21,108.9},{0,-1296.74,-1220.18,22.95},{0,333.85,-2117.36,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61036,kind="object",names={enUS="Anvil"},flags=0,spawns={[[{0,-6372.34,-3128.85,283.88},{1,-4078.86,-2353.97,108.9},{0,-1294.84,-1222.38,22.95},{0,333.18,-2114.54,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61037,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-6372.92,-3132.49,284.22},{1,-4081.87,-2351.85,109.24},{0,-1293.61,-1218.91,23.29},{0,330.48,-2117.05,104.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61038,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-6374.04,-3132.45,284.22},{1,-4081.35,-2350.86,109.24},{0,-1292.52,-1219.14,23.29},{0,329.62,-2116.34,104.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61039,kind="object",names={enUS="Dwarven Fire"},flags=0,spawns={[[{0,-6373.89,-3133.48,284.22},{1,-4082.34,-2350.54,109.24},{0,-1292.47,-1218.11,23.29},{0,329.1,-2117.23,104.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61040,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6329.46,-3075.92,310.84},{1,-4050.08,-2415.71,135.86},{0,-1346.65,-1266.61,49.91},{0,399.56,-2099.23,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61041,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6313.79,-3091.73,310.84},{1,-4071.16,-2422.86,135.86},{0,-1359.18,-1248.21,49.91},{0,402.17,-2121.33,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61042,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6333.76,-3072.38,310.82},{1,-4045.02,-2413.4,135.84},{0,-1343.07,-1270.87,49.89},{0,398.34,-2093.8,131.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61043,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6335.55,-3070.92,310.82},{1,-4042.92,-2412.42,135.84},{0,-1341.57,-1272.63,49.89},{0,397.83,-2091.54,131.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61044,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6332.83,-3074.15,301.12},{1,-4047.02,-2413.46,126.14},{0,-1343.67,-1268.96,40.19},{0,397.99,-2095.77,121.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61045,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6332.73,-3072.48,301.12},{1,-4045.56,-2414.28,126.14},{0,-1344.07,-1270.59,40.19},{0,399.1,-2094.51,121.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61046,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6323.96,-3079.58,301.12},{1,-4055.79,-2419.05,126.14},{0,-1351.4,-1262.01,40.19},{0,401.64,-2105.5,121.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61047,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6322.91,-3080.43,301.12},{1,-4057.0,-2419.62,126.14},{0,-1352.27,-1260.98,40.19},{0,401.94,-2106.81,121.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61048,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6313.63,-3093.4,310.84},{1,-4072.73,-2422.27,135.86},{0,-1359.03,-1246.54,49.91},{0,401.27,-2122.75,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61049,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6318.49,-3093.22,301.12},{1,-4070.44,-2417.98,126.13},{0,-1354.28,-1247.6,40.18},{0,397.55,-2119.61,121.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61050,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6348.36,-3065.27,310.84},{1,-4032.23,-2403.39,135.86},{0,-1330.01,-1280.52,49.91},{0,391.21,-2079.2,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61051,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6339.11,-3122.19,293.06},{1,-4087.45,-2386.75,118.08},{0,-1328.73,-1222.87,32.13},{0,363.46,-2129.76,113.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61052,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6315.09,-3090.63,310.84},{1,-4069.61,-2422.18,135.86},{0,-1358.11,-1249.52,49.91},{0,401.82,-2119.67,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61053,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6388.35,-3131.14,302.5},{1,-4073.9,-2338.57,127.52},{0,-1278.69,-1223.05,41.57},{0,319.15,-2106.49,123.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61054,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6389.54,-3130.18,302.5},{1,-4072.51,-2337.93,127.52},{0,-1277.69,-1224.21,41.57},{0,318.81,-2105.0,123.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61055,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6368.49,-3147.22,302.5},{1,-4097.06,-2349.37,127.52},{0,-1295.28,-1203.61,41.57},{0,324.9,-2131.39,123.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61056,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6404.97,-3124.78,302.5},{1,-4060.9,-2326.42,127.52},{0,-1263.5,-1232.32,41.56},{0,309.97,-2091.25,123.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61057,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6404.01,-3123.6,302.5},{1,-4060.25,-2327.81,127.52},{0,-1264.67,-1233.32,41.56},{0,311.46,-2090.9,123.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61058,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6401.46,-3120.72,302.5},{1,-4058.79,-2331.36,127.52},{0,-1267.7,-1235.68,41.56},{0,315.24,-2090.21,123.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61059,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6389.4,-3105.56,301.11},{1,-4050.44,-2348.85,126.12},{0,-1282.32,-1248.39,40.17},{0,334.08,-2085.68,121.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61060,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6314.75,-3094.71,310.84},{1,-4073.42,-2420.7,135.86},{0,-1357.69,-1245.45,49.91},{0,399.58,-2123.09,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61061,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6385.83,-3101.15,301.11},{1,-4048.05,-2353.98,126.12},{0,-1286.63,-1252.07,40.17},{0,339.6,-2084.41,121.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61062,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6343.9,-3142.4,301.11},{1,-4103.5,-2373.59,126.12},{0,-1320.34,-1203.88,40.17},{0,347.25,-2142.72,121.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61063,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6356.72,-3158.24,302.5},{1,-4112.12,-2355.12,127.52},{0,-1304.85,-1190.64,41.56},{0,327.39,-2147.31,123.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61064,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6362.17,-3161.54,302.5},{1,-4112.7,-2348.78,127.52},{0,-1298.89,-1188.38,41.56},{0,321.07,-2146.56,123.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61065,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6323.7,-3080.52,310.82},{1,-4056.75,-2418.87,135.84},{0,-1351.48,-1261.03,49.89},{0,401.26,-2106.41,131.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61066,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6321.85,-3082.02,310.82},{1,-4058.9,-2419.87,135.84},{0,-1353.02,-1259.22,49.89},{0,401.79,-2108.72,131.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61067,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6362.63,-3086.71,300.28},{1,-4045.24,-2381.17,125.3},{0,-1312.07,-1262.04,39.35},{0,366.77,-2087.31,121.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61068,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6364.08,-3085.54,300.28},{1,-4043.55,-2380.38,125.3},{0,-1310.86,-1263.46,39.35},{0,366.35,-2085.49,121.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61069,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6346.73,-3065.01,310.84},{1,-4032.7,-2404.97,135.86},{0,-1331.66,-1280.49,49.91},{0,392.67,-2080.0,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61070,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6365.31,-3084.68,300.28},{1,-4042.24,-2379.64,125.3},{0,-1309.8,-1264.53,39.35},{0,365.91,-2084.06,121.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61071,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6366.81,-3083.19,300.28},{1,-4040.24,-2378.95,125.3},{0,-1308.6,-1266.27,39.35},{0,365.64,-2081.96,121.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61072,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6331.14,-3112.08,300.28},{1,-4081.85,-2398.35,125.3},{0,-1338.41,-1231.36,39.35},{0,375.97,-2126.69,121.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61073,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6329.64,-3113.57,300.28},{1,-4083.85,-2399.04,125.3},{0,-1339.62,-1229.62,39.35},{0,376.23,-2128.79,121.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61074,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6326.95,-3115.6,300.28},{1,-4086.84,-2400.57,125.3},{0,-1341.89,-1227.14,39.35},{0,377.1,-2132.04,121.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61075,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6335.0,-3121.31,299.73},{1,-4088.45,-2390.83,124.75},{0,-1332.93,-1222.99,38.8},{0,367.24,-2131.58,120.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61076,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6337.32,-3119.72,299.73},{1,-4086.0,-2389.45,124.75},{0,-1330.95,-1224.97,38.8},{0,366.4,-2128.91,120.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61077,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6367.49,-3113.48,283.89},{1,-4067.17,-2365.06,108.91},{0,-1302.41,-1236.61,22.95},{0,346.46,-2105.41,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61078,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6375.82,-3121.46,283.88},{1,-4070.69,-2354.08,108.9},{0,-1292.77,-1230.28,22.95},{0,334.99,-2106.57,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61079,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6366.29,-3124.83,283.88},{1,-4077.9,-2361.17,108.9},{0,-1301.53,-1225.23,22.95},{0,340.42,-2115.1,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61080,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6367.59,-3123.73,283.88},{1,-4076.34,-2360.48,108.9},{0,-1300.45,-1226.55,22.95},{0,340.07,-2113.43,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61081,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6369.57,-3123.84,283.88},{1,-4075.56,-2358.65,108.9},{0,-1298.48,-1226.8,22.95},{0,338.44,-2112.29,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61082,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6370.44,-3125.02,283.88},{1,-4076.25,-2357.36,108.9},{0,-1297.42,-1225.8,22.95},{0,337.04,-2112.69,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61083,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6365.96,-3126.65,283.88},{1,-4079.68,-2360.66,108.9},{0,-1301.52,-1223.37,22.95},{0,339.56,-2116.74,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61084,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6366.95,-3127.99,283.88},{1,-4080.45,-2359.19,108.9},{0,-1300.3,-1222.24,22.95},{0,337.95,-2117.18,104.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61085,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6365.78,-3103.48,293.06},{1,-4058.93,-2370.98,118.08},{0,-1305.92,-1246.13,32.12},{0,353.96,-2098.59,113.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61086,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6367.0,-3105.5,293.06},{1,-4060.21,-2369.0,118.08},{0,-1304.35,-1244.37,32.12},{0,351.76,-2099.43,113.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61087,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6349.36,-3066.68,310.84},{1,-4033.05,-2401.87,135.86},{0,-1328.77,-1279.32,49.91},{0,389.56,-2079.7,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61088,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6363.66,-3092.82,293.15},{1,-4050.28,-2377.56,118.17},{0,-1309.95,-1256.23,32.22},{0,362.2,-2091.49,113.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61089,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6375.7,-3098.44,293.15},{1,-4050.05,-2364.27,118.17},{0,-1297.08,-1252.89,32.22},{0,349.25,-2088.51,113.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61090,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6343.48,-3124.43,293.15},{1,-4087.53,-2381.84,118.17},{0,-1324.03,-1221.47,32.22},{0,358.64,-2128.82,113.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61091,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6345.43,-3066.11,310.84},{1,-4034.26,-2405.65,135.86},{0,-1332.73,-1279.17,49.91},{0,393.01,-2081.66,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61092,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6317.41,-3094.78,301.12},{1,-4072.32,-2418.27,126.13},{0,-1355.06,-1245.86,40.18},{0,397.44,-2121.51,121.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61093,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6337.15,-3114.99,293.15},{1,-4081.83,-2391.67,118.17},{0,-1331.97,-1229.59,32.22},{0,369.44,-2125.29,113.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61094,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6342.14,-3125.62,293.15},{1,-4089.2,-2382.53,118.17},{0,-1325.13,-1220.05,32.22},{0,358.96,-2130.59,113.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61095,kind="object",names={enUS="Mechanic Stool"},flags=0,spawns={[[{0,-6358.43,-3108.45,301.12},{1,-4066.62,-2375.41,126.14},{0,-1312.24,-1239.9,40.19},{0,356.7,-2107.03,121.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61096,kind="object",names={enUS="Mechanic Stool"},flags=0,spawns={[[{0,-6366.56,-3096.68,310.84},{1,-4052.48,-2373.26,135.86},{0,-1306.39,-1252.95,49.91},{0,357.53,-2092.75,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61097,kind="object",names={enUS="Mechanic Stool"},flags=0,spawns={[[{0,-6360.13,-3111.57,301.12},{1,-4068.68,-2372.51,126.14},{0,-1310.0,-1237.14,40.19},{0,353.43,-2108.44,121.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61098,kind="object",names={enUS="Mechanic Stool"},flags=0,spawns={[[{0,-6342.42,-3099.76,301.12},{1,-4065.83,-2393.61,126.14},{0,-1329.56,-1245.52,40.19},{0,374.66,-2110.04,121.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61099,kind="object",names={enUS="Mechanic Stool"},flags=0,spawns={[[{0,-6367.72,-3097.64,310.84},{1,-4052.83,-2371.8,135.86},{0,-1305.07,-1252.23,49.91},{0,356.03,-2092.79,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61100,kind="object",names={enUS="Mechanic Stool"},flags=0,spawns={[[{0,-6335.46,-3110.7,310.84},{1,-4078.71,-2395.07,135.86},{0,-1334.41,-1233.5,49.91},{0,373.41,-2122.94,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61101,kind="object",names={enUS="Mechanic Stool"},flags=0,spawns={[[{0,-6343.59,-3116.38,310.84},{1,-4080.25,-2385.27,135.86},{0,-1325.39,-1229.4,49.91},{0,363.51,-2122.41,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61102,kind="object",names={enUS="Mechanic Stool"},flags=0,spawns={[[{0,-6342.51,-3119.29,310.84},{1,-4083.34,-2384.96,135.86},{0,-1325.91,-1226.34,49.91},{0,362.56,-2125.37,131.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61918,kind="object",names={enUS="Deep South Tannery"},flags=0,spawns={[[{0,-14450.3,416.91,26.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61919,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3990.03,-4594.89,7.09},{1,-4079.14,-4525.9,6.35},{0,-3784.61,-666.65,5.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61920,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3987.78,-4591.04,7.12},{1,-4077.19,-4521.89,6.38},{0,-3787.74,-663.48,5.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61921,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3987.75,-4589.38,7.12},{1,-4077.3,-4520.23,6.38},{0,-3789.34,-663.02,5.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61922,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3983.44,-4591.38,7.12},{1,-4072.85,-4521.89,6.38},{0,-3786.3,-659.38,5.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61923,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3984.29,-4590.65,7.12},{1,-4073.75,-4521.22,6.38},{0,-3787.22,-660.0,5.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61924,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3973.51,-4593.25,7.12},{1,-4062.8,-4522.97,6.38},{0,-3781.92,-650.27,5.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61925,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{1,-3973.46,-4591.73,7.12},{1,-4062.86,-4521.45,6.38},{0,-3783.37,-649.82,5.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61927,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,4988.28,547.69,5.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61928,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,4913.14,329.84,36.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61929,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{1,4558.7,148.95,59.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61934,kind="object",names={enUS="Brazier of the Dormant Flame"},flags=0,spawns={[[{1,-243.77,-4022.4,187.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61935,kind="object",names={enUS="Regulator Valve"},flags=0,spawns={[[{1,841.21,-2676.38,92.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61936,kind="object",names={enUS="Fuel Control Valve"},flags=0,spawns={[[{1,841.28,-2686.75,93.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61952,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{1,-5841.53,-3412.75,-51.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=61953,kind="object",names={enUS="Brazier"},flags=0,spawns={[[{1,-2883.3,-271.61,53.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=63195,kind="object",names={enUS="Stormwind Visitor's Center"},flags=0,spawns={[[{0,-8885.46,594.83,97.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=63196,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{0,-8980.0,1032.2,100.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=63197,kind="object",names={enUS="Cathedral Square"},flags=0,spawns={[[{0,-8705.89,709.36,103.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=63198,kind="object",names={enUS="Cathedral Square"},flags=0,spawns={[[{0,-8700.69,730.15,109.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=63674,kind="object",names={enUS="Shaman Shrine"},flags=0,spawns={[[{1,-253.44,-3977.38,168.51},{1,-883.28,-4295.3,72.49},{1,-5438.27,-3097.2,97.06},{1,-3020.89,-719.33,46.01},{0,425.07,1864.19,10.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64856,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6129.47,372.46,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64857,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6126.09,395.44,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64858,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6116.12,380.38,395.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64859,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6063.47,381.75,392.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64860,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6063.51,387.17,392.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64861,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6049.15,388.94,398.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64862,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6050.96,396.13,398.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=64863,kind="object",names={enUS="Wooden Chair"},flags=0,spawns={[[{0,-6048.11,390.37,398.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=65407,kind="object",names={enUS="Graznab's Machine"},flags=0,spawns={[[{1,-1400.12,2090.36,61.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=66780,kind="object",names={enUS="Lionheart Armory"},flags=0,spawns={[[{0,-8785.44,638.51,100.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=67234,kind="object",names={enUS="Fire Totem"},flags=0,spawns={[[{1,-4623.25,-1850.51,85.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=68865,kind="object",names={enUS="Snufflenose Command Sticks"},flags=0,spawns={[[{1,-928.17,-3694.26,7.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=69282,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{0,240.62,1640.48,141.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=69421,kind="object",names={enUS="Campfire"},flags=0,spawns={[[{47,2202.55,1518.84,84.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=69422,kind="object",names={enUS="Bonfire"},flags=0,spawns={[[{47,2096.74,1597.51,80.42}]]}}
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
