BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7621,kind="quest",names={enUS="A Warning"},flags=0,spawns={[[{0,3325.02,-2996.8,164.45},{0,3325.02,-2996.8,164.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7622,kind="quest",names={enUS="The Balance of Light and Shadow"},flags=0,spawns={[[{0,3325.02,-2996.8,164.45},{0,3325.02,-2996.8,164.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7623,kind="quest",names={enUS="Lord Banehollow"},flags=0,spawns={[[{0,-7648.77,-630.92,200.58},{1,5430.72,-424.11,272.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7624,kind="quest",names={enUS="Ulathek the Traitor"},flags=0,spawns={[[{1,5430.72,-424.11,272.62},{1,5430.72,-424.11,272.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7625,kind="quest",names={enUS="Xorothian Stardust"},flags=0,spawns={[[{1,5430.72,-424.11,272.62},{0,-7648.77,-630.92,200.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7626,kind="quest",names={enUS="Bell of Dethmoora"},flags=0,spawns={[[{0,-7648.9,-638.27,200.98},{0,-7648.77,-630.92,200.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7627,kind="quest",names={enUS="Wheel of the Black March"},flags=0,spawns={[[{0,-7648.9,-638.27,200.98},{0,-7648.77,-630.92,200.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7628,kind="quest",names={enUS="Doomsday Candle"},flags=0,spawns={[[{0,-7648.9,-638.27,200.98},{0,-7648.77,-630.92,200.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7629,kind="quest",names={enUS="Imp Delivery"},flags=0,spawns={[[{0,-7648.77,-630.92,200.58},{0,-7648.77,-630.92,200.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7630,kind="quest",names={enUS="Arcanite"},flags=0,spawns={[[{0,-7648.77,-630.92,200.58},{0,-7648.77,-630.92,200.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7631,kind="quest",names={enUS="Dreadsteed of Xoroth"},flags=0,spawns={[[{0,-7648.9,-638.27,200.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7637,kind="quest",names={enUS="Emphasis on Sacrifice"},flags=0,spawns={[[{0,-8577.5,881.47,106.6},{0,-4612.27,-909.1,501.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7638,kind="quest",names={enUS="Lord Grayson Shadowbreaker"},flags=0,spawns={[[{0,-8545.84,845.8,106.6},{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7639,kind="quest",names={enUS="To Show Due Judgment"},flags=0,spawns={[[{0,-4612.27,-909.1,501.15},{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7640,kind="quest",names={enUS="Exorcising Terrordale"},flags=0,spawns={[[{0,-8577.5,881.47,106.6},{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7641,kind="quest",names={enUS="The Work of Grimand Elmore"},flags=0,spawns={[[{0,-8577.5,881.47,106.6},{0,-8387.14,685.2,95.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7642,kind="quest",names={enUS="Collection of Goods"},flags=2,spawns={[[{0,-8387.14,685.2,95.36},{0,-8387.14,685.2,95.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7643,kind="quest",names={enUS="Ancient Equine Spirit"},flags=0,spawns={[[{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7644,kind="quest",names={enUS="Blessed Arcanite Barding"},flags=0,spawns={[[{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7645,kind="quest",names={enUS="Manna-Enriched Horse Feed"},flags=0,spawns={[[{0,-783.57,-603.28,15.23},{0,-783.57,-603.28,15.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7646,kind="quest",names={enUS="The Divination Scryer"},flags=0,spawns={[[{0,-8577.5,881.47,106.6},{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7647,kind="quest",names={enUS="Judgment and Redemption"},flags=0,spawns={[[{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7648,kind="quest",names={enUS="Grimand's Finest Work"},flags=0,spawns={[[{0,-8387.14,685.2,95.36},{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7649,kind="quest",names={enUS="Enchanted Thorium Platemail: Volume I"},flags=1,spawns={[[{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7650,kind="quest",names={enUS="Enchanted Thorium Platemail: Volume II"},flags=1,spawns={[[{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7651,kind="quest",names={enUS="Enchanted Thorium Platemail: Volume III"},flags=1,spawns={[[{429,164.34,522.5,-48.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7652,kind="quest",names={enUS="A Blue Light Bargain"},flags=0,spawns={[[{1,-7193.62,-3763.79,8.9},{1,-7193.62,-3763.79,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7653,kind="quest",names={enUS="Imperial Plate Belt"},flags=0,spawns={[[{1,-7193.62,-3763.79,8.9},{1,-7193.62,-3763.79,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7654,kind="quest",names={enUS="Imperial Plate Boots"},flags=0,spawns={[[{1,-7193.62,-3763.79,8.9},{1,-7193.62,-3763.79,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7655,kind="quest",names={enUS="Imperial Plate Bracer"},flags=0,spawns={[[{1,-7193.62,-3763.79,8.9},{1,-7193.62,-3763.79,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7656,kind="quest",names={enUS="Imperial Plate Chest"},flags=0,spawns={[[{1,-7193.62,-3763.79,8.9},{1,-7193.62,-3763.79,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7657,kind="quest",names={enUS="Imperial Plate Helm"},flags=0,spawns={[[{1,-7193.62,-3763.79,8.9},{1,-7193.62,-3763.79,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7658,kind="quest",names={enUS="Imperial Plate Leggings"},flags=0,spawns={[[{1,-7193.62,-3763.79,8.9},{1,-7193.62,-3763.79,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7659,kind="quest",names={enUS="Imperial Plate Shoulders"},flags=0,spawns={[[{1,-7193.62,-3763.79,8.9},{1,-7193.62,-3763.79,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7660,kind="quest",names={enUS="Wolf Swapping - Arctic Wolf"},flags=0,spawns={[[{1,2159.36,-4653.74,49.74},{1,2159.36,-4653.74,49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7661,kind="quest",names={enUS="Wolf Swapping - Red Wolf"},flags=0,spawns={[[{1,2159.36,-4653.74,49.74},{1,2159.36,-4653.74,49.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7662,kind="quest",names={enUS="New Kodo - Teal"},flags=0,spawns={[[{1,-2279.8,-392.07,-9.31},{1,-2279.8,-392.07,-9.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7663,kind="quest",names={enUS="New Kodo - Green"},flags=0,spawns={[[{1,-2279.8,-392.07,-9.31},{1,-2279.8,-392.07,-9.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7664,kind="quest",names={enUS="Ivory Raptor Replacement"},flags=0,spawns={[[{1,-858.23,-4882.66,22.12},{1,-858.23,-4882.66,22.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7665,kind="quest",names={enUS="Red Raptor Replacement"},flags=0,spawns={[[{1,-858.23,-4882.66,22.12},{1,-858.23,-4882.66,22.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7666,kind="quest",names={enUS="Again Into the Great Ossuary"},flags=0,spawns={[[{0,-8577.5,881.47,106.6},{0,-8577.5,881.47,106.6}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7667,kind="quest",names={enUS="Material Assistance"},flags=0,spawns={[[{1,1937.84,-4222.84,42.18},{1,1937.84,-4222.84,42.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7671,kind="quest",names={enUS="Frostsaber Replacement"},flags=0,spawns={[[{1,10129.9,2533.24,1323.35},{1,10129.9,2533.24,1323.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7672,kind="quest",names={enUS="Nightsaber Replacement"},flags=0,spawns={[[{1,10129.9,2533.24,1323.35},{1,10129.9,2533.24,1323.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7673,kind="quest",names={enUS="Frost Ram Exchange"},flags=0,spawns={[[{0,-5537.03,-1323.67,399.16},{0,-5537.03,-1323.67,399.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7674,kind="quest",names={enUS="Black Ram Exchange"},flags=0,spawns={[[{0,-5537.03,-1323.67,399.16},{0,-5537.03,-1323.67,399.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7675,kind="quest",names={enUS="Icy Blue Mechanostrider Replacement"},flags=0,spawns={[[{0,-5451.6,-617.33,394.55},{0,-5451.6,-617.33,394.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7676,kind="quest",names={enUS="White Mechanostrider Replacement"},flags=0,spawns={[[{0,-5451.6,-617.33,394.55},{0,-5451.6,-617.33,394.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7677,kind="quest",names={enUS="White Stallion Exchange"},flags=0,spawns={[[{0,-9455.37,-1385.33,47.21},{0,-9455.37,-1385.33,47.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7678,kind="quest",names={enUS="Palomino Exchange"},flags=0,spawns={[[{0,-9455.37,-1385.33,47.21},{0,-9455.37,-1385.33,47.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7701,kind="quest",names={enUS="WANTED: Overseer Maltorius"},flags=0,spawns={[[{0,-6495.11,-1164.92,309.28},{0,-6493.8,-1162.98,309.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7703,kind="quest",names={enUS="Unfinished Gordok Business"},flags=2,spawns={[[{429,627.59,481.72,29.46},{429,627.59,481.72,29.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7704,kind="quest",names={enUS="Look at the Size of It!"},flags=1,spawns={[[{0,-6512.7,-1178.62,309.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7721,kind="quest",names={enUS="Fuel for the Zapping"},flags=0,spawns={[[{1,-4378.62,2327.33,1.55},{1,-4378.62,2327.33,1.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7722,kind="quest",names={enUS="What the Flux?"},flags=0,spawns={[[{0,-6524.04,-1188.72,309.34},{0,-6524.04,-1188.72,309.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7723,kind="quest",names={enUS="Curse These Fat Fingers"},flags=0,spawns={[[{0,-6513.62,-1183.78,309.34},{0,-6513.62,-1183.78,309.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7724,kind="quest",names={enUS="Fiery Menace!"},flags=0,spawns={[[{0,-6513.62,-1183.78,309.34},{0,-6513.62,-1183.78,309.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7725,kind="quest",names={enUS="Again With the Zapped Giants"},flags=0,spawns={[[{1,-4378.62,2327.33,1.55},{1,-4378.62,2327.33,1.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7726,kind="quest",names={enUS="Refuel for the Zapping"},flags=0,spawns={[[{1,-4378.62,2327.33,1.55},{1,-4378.62,2327.33,1.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7727,kind="quest",names={enUS="Incendosaurs? Whateverosaur is More Like It"},flags=0,spawns={[[{0,-6513.62,-1183.78,309.34},{0,-6513.62,-1183.78,309.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7728,kind="quest",names={enUS="STOLEN: Smithing Tuyere and Lookout's Spyglass"},flags=0,spawns={[[{0,-6509.16,-1192.52,309.34},{0,-6493.8,-1162.98,309.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7729,kind="quest",names={enUS="JOB OPPORTUNITY: Culling the Competition"},flags=0,spawns={[[{0,-6509.16,-1192.52,309.34},{0,-6493.8,-1162.98,309.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7730,kind="quest",names={enUS="Zukk'ash Infestation"},flags=0,spawns={[[{1,-4334.14,235.57,25.71},{1,-4334.14,235.57,25.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7731,kind="quest",names={enUS="Stinglasher"},flags=0,spawns={[[{1,-4334.14,235.57,25.71},{1,-4334.14,235.57,25.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7732,kind="quest",names={enUS="Zukk'ash Report"},flags=0,spawns={[[{1,-4334.14,235.57,25.71},{1,1837.27,-4469.65,47.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7733,kind="quest",names={enUS="Improved Quality"},flags=0,spawns={[[{1,-4345.38,3312.75,10.1},{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7734,kind="quest",names={enUS="Improved Quality"},flags=0,spawns={[[{1,-4354.65,268.76,26.4},{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7735,kind="quest",names={enUS="Pristine Yeti Hide"},flags=1,spawns={[[{1,-4345.38,3312.75,10.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7736,kind="quest",names={enUS="Restoring Fiery Flux Supplies via Kingsblood"},flags=2,spawns={[[{0,-6524.04,-1188.72,309.34},{0,-6524.04,-1188.72,309.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7737,kind="quest",names={enUS="Gaining Acceptance"},flags=2,spawns={[[{0,-6524.04,-1188.72,309.34},{0,-6524.04,-1188.72,309.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7738,kind="quest",names={enUS="Perfect Yeti Hide"},flags=1,spawns={[[{1,-4354.65,268.76,26.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7761,kind="quest",names={enUS="Blackhand's Command"},flags=1,spawns={[[{229,41.66,-286.2,110.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7781,kind="quest",names={enUS="The Lord of Blackrock"},flags=1,spawns={[[{0,-8439.98,329.39,122.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7782,kind="quest",names={enUS="The Lord of Blackrock"},flags=2,spawns={[[{0,-8439.98,329.39,122.58},{0,-8927.76,481.33,93.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7783,kind="quest",names={enUS="The Lord of Blackrock"},flags=1,spawns={[[{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7784,kind="quest",names={enUS="The Lord of Blackrock"},flags=2,spawns={[[{1,1920.07,-4125.69,43.0},{1,1565.79,-4395.27,6.99},{1,-6983.31,961.76,9.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7785,kind="quest",names={enUS="Examine the Vessel"},flags=1,spawns={[[{1,-6157.52,1781.23,29.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7786,kind="quest",names={enUS="Thunderaan the Windseeker"},flags=0,spawns={[[{1,-6157.52,1781.23,29.1},{1,-6157.52,1781.23,29.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7787,kind="quest",names={enUS="Rise, Thunderfury!"},flags=1,spawns={[[{1,-6157.52,1781.23,29.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7791,kind="quest",names={enUS="A Donation of Wool"},flags=0,spawns={[[{0,-8942.03,785.8,97.4},{0,-8942.03,785.8,97.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7792,kind="quest",names={enUS="A Donation of Wool"},flags=0,spawns={[[{1,10076.0,2260.77,1333.08},{1,10076.0,2260.77,1333.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7793,kind="quest",names={enUS="A Donation of Silk"},flags=0,spawns={[[{0,-8942.03,785.8,97.4},{0,-8942.03,785.8,97.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7794,kind="quest",names={enUS="A Donation of Mageweave"},flags=0,spawns={[[{0,-8942.03,785.8,97.4},{0,-8942.03,785.8,97.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7795,kind="quest",names={enUS="A Donation of Runecloth"},flags=0,spawns={[[{0,-8942.03,785.8,97.4},{0,-8942.03,785.8,97.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7796,kind="quest",names={enUS="Additional Runecloth"},flags=0,spawns={[[{0,-8942.03,785.8,97.4},{0,-8942.03,785.8,97.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7798,kind="quest",names={enUS="A Donation of Silk"},flags=0,spawns={[[{1,10076.0,2260.77,1333.08},{1,10076.0,2260.77,1333.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7799,kind="quest",names={enUS="A Donation of Mageweave"},flags=0,spawns={[[{1,10076.0,2260.77,1333.08},{1,10076.0,2260.77,1333.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7800,kind="quest",names={enUS="A Donation of Runecloth"},flags=0,spawns={[[{1,10076.0,2260.77,1333.08},{1,10076.0,2260.77,1333.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7801,kind="quest",names={enUS="Additional Runecloth"},flags=0,spawns={[[{1,10076.0,2260.77,1333.08},{1,10076.0,2260.77,1333.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7802,kind="quest",names={enUS="A Donation of Wool"},flags=0,spawns={[[{0,-4735.8,-1055.28,502.3},{0,-4735.8,-1055.28,502.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7803,kind="quest",names={enUS="A Donation of Silk"},flags=0,spawns={[[{0,-4735.8,-1055.28,502.3},{0,-4735.8,-1055.28,502.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7804,kind="quest",names={enUS="A Donation of Mageweave"},flags=0,spawns={[[{0,-4735.8,-1055.28,502.3},{0,-4735.8,-1055.28,502.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7805,kind="quest",names={enUS="A Donation of Runecloth"},flags=0,spawns={[[{0,-4735.8,-1055.28,502.3},{0,-4735.8,-1055.28,502.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7806,kind="quest",names={enUS="Additional Runecloth"},flags=0,spawns={[[{0,-4735.8,-1055.28,502.3},{0,-4735.8,-1055.28,502.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7807,kind="quest",names={enUS="A Donation of Wool"},flags=0,spawns={[[{0,-4823.65,-1299.36,501.95},{0,-4823.65,-1299.36,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7808,kind="quest",names={enUS="A Donation of Silk"},flags=0,spawns={[[{0,-4823.65,-1299.36,501.95},{0,-4823.65,-1299.36,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7809,kind="quest",names={enUS="A Donation of Mageweave"},flags=0,spawns={[[{0,-4823.65,-1299.36,501.95},{0,-4823.65,-1299.36,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7810,kind="quest",names={enUS="Arena Master"},flags=1,spawns={[[{0,-13184.5,332.67,40.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7811,kind="quest",names={enUS="A Donation of Runecloth"},flags=0,spawns={[[{0,-4823.65,-1299.36,501.95},{0,-4823.65,-1299.36,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7812,kind="quest",names={enUS="Additional Runecloth"},flags=0,spawns={[[{0,-4823.65,-1299.36,501.95},{0,-4823.65,-1299.36,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7813,kind="quest",names={enUS="A Donation of Wool"},flags=0,spawns={[[{0,1690.83,185.74,-62.09},{0,1690.83,185.74,-62.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7814,kind="quest",names={enUS="A Donation of Silk"},flags=0,spawns={[[{0,1690.83,185.74,-62.09},{0,1690.83,185.74,-62.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7815,kind="quest",names={enUS="Snapjaws, Mon!"},flags=0,spawns={[[{0,-626.07,-4667.71,6.51},{0,-626.07,-4667.71,6.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7816,kind="quest",names={enUS="Gammerita, Mon!"},flags=0,spawns={[[{0,-626.07,-4667.71,6.51},{0,-626.07,-4667.71,6.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7817,kind="quest",names={enUS="A Donation of Mageweave"},flags=0,spawns={[[{0,1690.83,185.74,-62.09},{0,1690.83,185.74,-62.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7818,kind="quest",names={enUS="A Donation of Runecloth"},flags=0,spawns={[[{0,1690.83,185.74,-62.09},{0,1690.83,185.74,-62.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7819,kind="quest",names={enUS="Additional Runecloth"},flags=0,spawns={[[{0,1690.83,185.74,-62.09},{0,1690.83,185.74,-62.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7820,kind="quest",names={enUS="A Donation of Wool"},flags=0,spawns={[[{1,-1147.28,67.34,145.95},{1,-1147.28,67.34,145.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7821,kind="quest",names={enUS="A Donation of Silk"},flags=0,spawns={[[{1,-1147.28,67.34,145.95},{1,-1147.28,67.34,145.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7822,kind="quest",names={enUS="A Donation of Mageweave"},flags=0,spawns={[[{1,-1147.28,67.34,145.95},{1,-1147.28,67.34,145.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7823,kind="quest",names={enUS="A Donation of Runecloth"},flags=0,spawns={[[{1,-1147.28,67.34,145.95},{1,-1147.28,67.34,145.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7824,kind="quest",names={enUS="A Donation of Runecloth"},flags=0,spawns={[[{1,1794.68,-4572.71,22.86},{1,1794.68,-4572.71,22.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7825,kind="quest",names={enUS="Additional Runecloth"},flags=0,spawns={[[{1,-1147.28,67.34,145.95},{1,-1147.28,67.34,145.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7826,kind="quest",names={enUS="A Donation of Wool"},flags=0,spawns={[[{1,1794.68,-4572.71,22.86},{1,1794.68,-4572.71,22.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7827,kind="quest",names={enUS="A Donation of Silk"},flags=0,spawns={[[{1,1794.68,-4572.71,22.86},{1,1794.68,-4572.71,22.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7828,kind="quest",names={enUS="Stalking the Stalkers"},flags=0,spawns={[[{0,-574.57,-4622.76,9.7},{0,-574.57,-4622.76,9.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7829,kind="quest",names={enUS="Hunt the Savages"},flags=0,spawns={[[{0,-574.57,-4622.76,9.7},{0,-574.57,-4622.76,9.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7830,kind="quest",names={enUS="Avenging the Fallen"},flags=0,spawns={[[{0,-574.57,-4622.76,9.7},{0,-574.57,-4622.76,9.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7831,kind="quest",names={enUS="A Donation of Mageweave"},flags=0,spawns={[[{1,1794.68,-4572.71,22.86},{1,1794.68,-4572.71,22.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7832,kind="quest",names={enUS="Additional Runecloth"},flags=0,spawns={[[{1,1794.68,-4572.71,22.86},{1,1794.68,-4572.71,22.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7833,kind="quest",names={enUS="A Donation of Wool"},flags=0,spawns={[[{1,1451.64,-4209.35,43.65},{1,1451.64,-4209.35,43.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7834,kind="quest",names={enUS="A Donation of Silk"},flags=0,spawns={[[{1,1451.64,-4209.35,43.65},{1,1451.64,-4209.35,43.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7835,kind="quest",names={enUS="A Donation of Mageweave"},flags=0,spawns={[[{1,1451.64,-4209.35,43.65},{1,1451.64,-4209.35,43.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7836,kind="quest",names={enUS="A Donation of Runecloth"},flags=0,spawns={[[{1,1451.64,-4209.35,43.65},{1,1451.64,-4209.35,43.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7837,kind="quest",names={enUS="Additional Runecloth"},flags=0,spawns={[[{1,1451.64,-4209.35,43.65},{1,1451.64,-4209.35,43.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7838,kind="quest",names={enUS="Arena Grandmaster"},flags=0,spawns={[[{0,-13184.5,332.67,40.33},{0,-13184.5,332.67,40.33}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7839,kind="quest",names={enUS="Vilebranch Hooligans"},flags=0,spawns={[[{0,-589.95,-4548.46,9.16},{0,-589.95,-4548.46,9.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7840,kind="quest",names={enUS="Lard Lost His Lunch"},flags=0,spawns={[[{0,-622.03,-4583.4,11.77},{0,-622.03,-4583.4,11.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7841,kind="quest",names={enUS="Message to the Wildhammer"},flags=0,spawns={[[{0,-563.16,-4631.15,13.31},{0,-563.16,-4631.15,13.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7842,kind="quest",names={enUS="Another Message to the Wildhammer"},flags=0,spawns={[[{0,-563.16,-4631.15,13.31},{0,-563.16,-4631.15,13.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7843,kind="quest",names={enUS="The Final Message to the Wildhammer"},flags=0,spawns={[[{0,-563.16,-4631.15,13.31},{0,-563.16,-4631.15,13.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7844,kind="quest",names={enUS="Cannibalistic Cousins"},flags=0,spawns={[[{0,-541.71,-4608.89,13.12},{0,-541.71,-4608.89,13.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7845,kind="quest",names={enUS="Kidnapped Elder Torntusk!"},flags=0,spawns={[[{0,-616.89,-4585.67,27.81},{0,-531.29,-3873.08,232.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7846,kind="quest",names={enUS="Recover the Key!"},flags=2,spawns={[[{0,-531.29,-3873.08,232.59},{0,-531.29,-3873.08,232.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7847,kind="quest",names={enUS="Return to Primal Torntusk"},flags=0,spawns={[[{0,-531.29,-3873.08,232.59},{0,-616.89,-4585.67,27.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7848,kind="quest",names={enUS="Attunement to the Core"},flags=0,spawns={[[{0,-7508.63,-1039.84,181.0},{0,-7508.63,-1039.84,181.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7849,kind="quest",names={enUS="Separation Anxiety"},flags=0,spawns={[[{0,-574.57,-4622.76,9.7},{0,-574.57,-4622.76,9.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7850,kind="quest",names={enUS="Dark Vessels"},flags=0,spawns={[[{0,-616.89,-4585.67,27.81},{0,-616.89,-4585.67,27.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7861,kind="quest",names={enUS="Wanted: Vile Priestess Hexx and Her Minions"},flags=0,spawns={[[{0,-616.89,-4585.67,27.81},{0,-560.66,-4619.69,10.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7862,kind="quest",names={enUS="Job Opening: Guard Captain of Revantusk Village"},flags=0,spawns={[[{0,-616.89,-4585.67,27.81},{0,-560.66,-4619.69,10.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7863,kind="quest",names={enUS="Sentinel Basic Care Package"},flags=2,spawns={[[{1,1449.63,-1845.65,126.35},{1,1449.63,-1845.65,126.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7864,kind="quest",names={enUS="Sentinel Standard Care Package"},flags=2,spawns={[[{1,1449.63,-1845.65,126.35},{1,1449.63,-1845.65,126.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7865,kind="quest",names={enUS="Sentinel Advanced Care Package"},flags=2,spawns={[[{1,1449.63,-1845.65,126.35},{1,1449.63,-1845.65,126.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7866,kind="quest",names={enUS="Outrider Basic Care Package"},flags=2,spawns={[[{1,1046.54,-2104.31,123.06},{1,1046.54,-2104.31,123.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7867,kind="quest",names={enUS="Outrider Standard Care Package"},flags=2,spawns={[[{1,1046.54,-2104.31,123.06},{1,1046.54,-2104.31,123.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7868,kind="quest",names={enUS="Outrider Advanced Care Package"},flags=2,spawns={[[{1,1046.54,-2104.31,123.06},{1,1046.54,-2104.31,123.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7877,kind="quest",names={enUS="The Treasure of the Shen'dralar"},flags=0,spawns={[[{429,11.75,396.11,25.14},{429,129.48,544.97,-48.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7881,kind="quest",names={enUS="Carnival Boots"},flags=2,spawns={[[{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71},{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7882,kind="quest",names={enUS="Carnival Jerkins"},flags=2,spawns={[[{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71},{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7883,kind="quest",names={enUS="The World's Largest Gnome!"},flags=2,spawns={[[{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71},{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7884,kind="quest",names={enUS="Crocolisk Boy and the Bearded Murloc"},flags=2,spawns={[[{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71},{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7885,kind="quest",names={enUS="Armor Kits"},flags=2,spawns={[[{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71},{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7889,kind="quest",names={enUS="Coarse Weightstone"},flags=2,spawns={[[{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96},{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7890,kind="quest",names={enUS="Heavy Grinding Stone"},flags=2,spawns={[[{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96},{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7891,kind="quest",names={enUS="Green Iron Bracers"},flags=2,spawns={[[{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96},{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7892,kind="quest",names={enUS="Big Black Mace"},flags=2,spawns={[[{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96},{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7893,kind="quest",names={enUS="Rituals of Strength"},flags=2,spawns={[[{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96},{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7894,kind="quest",names={enUS="Copper Modulator"},flags=2,spawns={[[{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96},{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7895,kind="quest",names={enUS="Whirring Bronze Gizmo"},flags=2,spawns={[[{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96},{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7896,kind="quest",names={enUS="Green Fireworks"},flags=2,spawns={[[{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96},{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7897,kind="quest",names={enUS="Mechanical Repair Kits"},flags=2,spawns={[[{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96},{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7898,kind="quest",names={enUS="Thorium Widget"},flags=2,spawns={[[{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96},{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7899,kind="quest",names={enUS="Small Furry Paws"},flags=2,spawns={[[{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86},{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7900,kind="quest",names={enUS="Torn Bear Pelts"},flags=2,spawns={[[{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86},{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7901,kind="quest",names={enUS="Soft Bushy Tails"},flags=2,spawns={[[{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86},{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7902,kind="quest",names={enUS="Vibrant Plumes"},flags=2,spawns={[[{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86},{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7903,kind="quest",names={enUS="Evil Bat Eyes"},flags=2,spawns={[[{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86},{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7905,kind="quest",names={enUS="The Darkmoon Faire"},flags=0,spawns={[[{0,-4982.69,-963.74,501.66},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7907,kind="quest",names={enUS="Darkmoon Beast Deck"},flags=1,spawns={[[{1,-1579.04,176.15,-7.71},{0,-9560.98,103.64,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7926,kind="quest",names={enUS="The Darkmoon Faire"},flags=0,spawns={[[{1,1713.18,-4373.57,28.25},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7927,kind="quest",names={enUS="Darkmoon Portals Deck"},flags=1,spawns={[[{1,-1579.04,176.15,-7.71},{0,-9560.98,103.64,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7928,kind="quest",names={enUS="Darkmoon Warlords Deck"},flags=1,spawns={[[{1,-1579.04,176.15,-7.71},{0,-9560.98,103.64,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7929,kind="quest",names={enUS="Darkmoon Elementals Deck"},flags=1,spawns={[[{1,-1579.04,176.15,-7.71},{0,-9560.98,103.64,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7930,kind="quest",names={enUS="5 Tickets - Darkmoon Flower"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7931,kind="quest",names={enUS="5 Tickets - Minor Darkmoon Prize"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7932,kind="quest",names={enUS="12 Tickets - Lesser Darkmoon Prize"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7933,kind="quest",names={enUS="40 Tickets - Greater Darkmoon Prize"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7934,kind="quest",names={enUS="50 Tickets - Darkmoon Storage Box"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7935,kind="quest",names={enUS="10 Tickets - Last Month's Mutton"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7936,kind="quest",names={enUS="50 Tickets - Last Year's Mutton"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7937,kind="quest",names={enUS="Your Fortune Awaits You..."},flags=1,spawns={[[{0,-9430.34,-1409.66,46.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7938,kind="quest",names={enUS="Your Fortune Awaits You..."},flags=1,spawns={[[{36,-32.12,-374.64,59.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7939,kind="quest",names={enUS="More Dense Grinding Stones"},flags=2,spawns={[[{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96},{1,-1637.21,102.25,-17.86},{0,-9558.18,130.18,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7940,kind="quest",names={enUS="1200 Tickets - Orb of the Darkmoon"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7941,kind="quest",names={enUS="More Armor Kits"},flags=2,spawns={[[{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71},{0,-9579.25,21.79,60.75},{1,-1477.94,190.36,-7.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7942,kind="quest",names={enUS="More Thorium Widgets"},flags=2,spawns={[[{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96},{1,-1550.86,141.07,-7.69},{0,-9576.4,87.72,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7943,kind="quest",names={enUS="More Bat Eyes"},flags=2,spawns={[[{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86},{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7944,kind="quest",names={enUS="Your Fortune Awaits You..."},flags=1,spawns={[[{43,-97.6,173.8,-79.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7945,kind="quest",names={enUS="Your Fortune Awaits You..."},flags=1,spawns={[[{1,-2381.19,250.0,52.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7946,kind="quest",names={enUS="Spawn of Jubjub"},flags=0,spawns={[[{0,-9566.38,31.17,61.44},{1,-1479.99,205.21,-7.71},{0,-9566.38,31.17,61.44},{1,-1479.99,205.21,-7.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=7981,kind="quest",names={enUS="1200 Tickets - Amulet of the Darkmoon"},flags=0,spawns={[[{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96},{1,-1565.04,131.11,-7.65},{0,-9533.65,95.17,58.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8041,kind="quest",names={enUS="Strength of Mount Mugamba"},flags=2,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8042,kind="quest",names={enUS="Strength of Mount Mugamba"},flags=2,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8043,kind="quest",names={enUS="Strength of Mount Mugamba"},flags=2,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8044,kind="quest",names={enUS="The Rage of Mount Mugamba"},flags=2,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8045,kind="quest",names={enUS="The Heathen's Brand"},flags=2,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8046,kind="quest",names={enUS="The Heathen's Brand"},flags=2,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8047,kind="quest",names={enUS="The Heathen's Brand"},flags=2,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8048,kind="quest",names={enUS="The Hero's Brand"},flags=2,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8049,kind="quest",names={enUS="The Eye of Zuldazar"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8050,kind="quest",names={enUS="The Eye of Zuldazar"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8051,kind="quest",names={enUS="The Eye of Zuldazar"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8052,kind="quest",names={enUS="The All-Seeing Eye of Zuldazar"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8053,kind="quest",names={enUS="Paragons of Power: The Freethinker's Armguards"},flags=0,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8054,kind="quest",names={enUS="Paragons of Power: The Freethinker's Belt"},flags=0,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8055,kind="quest",names={enUS="Paragons of Power: The Freethinker's Breastplate"},flags=0,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8056,kind="quest",names={enUS="Paragons of Power: The Augur's Bracers"},flags=0,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8057,kind="quest",names={enUS="Paragons of Power: The Haruspex's Bracers"},flags=0,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8058,kind="quest",names={enUS="Paragons of Power: The Vindicator's Armguards"},flags=0,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8059,kind="quest",names={enUS="Paragons of Power: The Demoniac's Wraps"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8060,kind="quest",names={enUS="Paragons of Power: The Illusionist's Wraps"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8061,kind="quest",names={enUS="Paragons of Power: The Confessor's Wraps"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8062,kind="quest",names={enUS="Paragons of Power: The Predator's Bracers"},flags=0,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8063,kind="quest",names={enUS="Paragons of Power: The Madcap's Bracers"},flags=0,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8064,kind="quest",names={enUS="Paragons of Power: The Haruspex's Belt"},flags=0,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8065,kind="quest",names={enUS="Paragons of Power: The Haruspex's Tunic"},flags=0,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8066,kind="quest",names={enUS="Paragons of Power: The Predator's Belt"},flags=0,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8067,kind="quest",names={enUS="Paragons of Power: The Predator's Mantle"},flags=0,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8068,kind="quest",names={enUS="Paragons of Power: The Illusionist's Mantle"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8069,kind="quest",names={enUS="Paragons of Power: The Illusionist's Robes"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8070,kind="quest",names={enUS="Paragons of Power: The Confessor's Bindings"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8071,kind="quest",names={enUS="Paragons of Power: The Confessor's Mantle"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8072,kind="quest",names={enUS="Paragons of Power: The Madcap's Mantle"},flags=0,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8073,kind="quest",names={enUS="Paragons of Power: The Madcap's Tunic"},flags=0,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8074,kind="quest",names={enUS="Paragons of Power: The Augur's Belt"},flags=0,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8075,kind="quest",names={enUS="Paragons of Power: The Augur's Hauberk"},flags=0,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8076,kind="quest",names={enUS="Paragons of Power: The Demoniac's Mantle"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8077,kind="quest",names={enUS="Paragons of Power: The Demoniac's Robes"},flags=0,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8078,kind="quest",names={enUS="Paragons of Power: The Vindicator's Belt"},flags=0,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8079,kind="quest",names={enUS="Paragons of Power: The Vindicator's Breastplate"},flags=0,spawns={[[{0,-11782.7,1244.03,3.08},{0,-11782.7,1244.03,3.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8101,kind="quest",names={enUS="The Pebble of Kajaro"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8102,kind="quest",names={enUS="The Pebble of Kajaro"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8103,kind="quest",names={enUS="The Pebble of Kajaro"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8104,kind="quest",names={enUS="The Jewel of Kajaro"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8105,kind="quest",names={enUS="The Battle for Arathi Basin!"},flags=0,spawns={[[{0,-1224.39,-2516.14,21.64},{0,-1224.39,-2516.14,21.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8106,kind="quest",names={enUS="Kezan's Taint"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8107,kind="quest",names={enUS="Kezan's Taint"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8108,kind="quest",names={enUS="Kezan's Taint"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8109,kind="quest",names={enUS="Kezan's Unstoppable Taint"},flags=2,spawns={[[{0,-11854.5,1242.12,21.8},{0,-11854.5,1242.12,21.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8110,kind="quest",names={enUS="Enchanted South Seas Kelp"},flags=2,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8111,kind="quest",names={enUS="Enchanted South Seas Kelp"},flags=2,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8112,kind="quest",names={enUS="Enchanted South Seas Kelp"},flags=2,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8113,kind="quest",names={enUS="Pristine Enchanted South Seas Kelp"},flags=2,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8114,kind="quest",names={enUS="Control Four Bases"},flags=2,spawns={[[{0,-1224.39,-2516.14,21.64},{0,-1224.39,-2516.14,21.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8115,kind="quest",names={enUS="Control Five Bases"},flags=2,spawns={[[{0,-1224.39,-2516.14,21.64},{0,-1224.39,-2516.14,21.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8116,kind="quest",names={enUS="Vision of Voodress"},flags=2,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8117,kind="quest",names={enUS="Vision of Voodress"},flags=2,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8118,kind="quest",names={enUS="Vision of Voodress"},flags=2,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8119,kind="quest",names={enUS="The Unmarred Vision of Voodress"},flags=2,spawns={[[{0,-11850.2,1244.7,4.66},{0,-11850.2,1244.7,4.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8120,kind="quest",names={enUS="The Battle for Arathi Basin!"},flags=0,spawns={[[{0,-846.95,-3503.78,73.9},{0,-846.95,-3503.78,73.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8121,kind="quest",names={enUS="Take Four Bases"},flags=2,spawns={[[{0,-846.95,-3503.78,73.9},{0,-846.95,-3503.78,73.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8122,kind="quest",names={enUS="Take Five Bases"},flags=2,spawns={[[{0,-846.95,-3503.78,73.9},{0,-846.95,-3503.78,73.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8141,kind="quest",names={enUS="Zandalarian Shadow Talisman"},flags=2,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8142,kind="quest",names={enUS="Zandalarian Shadow Talisman"},flags=2,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8143,kind="quest",names={enUS="Zandalarian Shadow Talisman"},flags=2,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8144,kind="quest",names={enUS="Zandalarian Shadow Mastery Talisman"},flags=2,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8145,kind="quest",names={enUS="The Maelstrom's Tendril"},flags=2,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8146,kind="quest",names={enUS="The Maelstrom's Tendril"},flags=2,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8147,kind="quest",names={enUS="The Maelstrom's Tendril"},flags=2,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8148,kind="quest",names={enUS="The Maelstrom's Wrath"},flags=2,spawns={[[{0,-11752.3,1322.07,5.2},{0,-11752.3,1322.07,5.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8149,kind="quest",names={enUS="Honoring a Hero"},flags=0,spawns={[[{0,-5060.04,-788.61,495.15},{0,-5060.04,-788.61,495.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8150,kind="quest",names={enUS="Honoring a Hero"},flags=0,spawns={[[{1,1322.99,-4400.1,27.25},{1,1322.99,-4400.1,27.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8151,kind="quest",names={enUS="The Hunter's Charm"},flags=0,spawns={[[{1,-1464.61,-93.78,159.1},{1,2084.96,-4623.77,58.68},{1,10187.0,2491.67,1358.62},{0,-5010.39,-1274.05,507.83},{0,-8410.29,548.57,95.53},{1,3900.59,-5427.08,154.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8153,kind="quest",names={enUS="Courser Antlers"},flags=0,spawns={[[{1,3900.59,-5427.08,154.49},{1,3900.59,-5427.08,154.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8166,kind="quest",names={enUS="The Battle for Arathi Basin!"},flags=0,spawns={[[{0,-1224.39,-2516.14,21.64},{0,-1224.39,-2516.14,21.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8167,kind="quest",names={enUS="The Battle for Arathi Basin!"},flags=0,spawns={[[{0,-1224.39,-2516.14,21.64},{0,-1224.39,-2516.14,21.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8168,kind="quest",names={enUS="The Battle for Arathi Basin!"},flags=0,spawns={[[{0,-1224.39,-2516.14,21.64},{0,-1224.39,-2516.14,21.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8169,kind="quest",names={enUS="The Battle for Arathi Basin!"},flags=0,spawns={[[{0,-846.95,-3503.78,73.9},{0,-846.95,-3503.78,73.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8170,kind="quest",names={enUS="The Battle for Arathi Basin!"},flags=0,spawns={[[{0,-846.95,-3503.78,73.9},{0,-846.95,-3503.78,73.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8171,kind="quest",names={enUS="The Battle for Arathi Basin!"},flags=0,spawns={[[{0,-846.95,-3503.78,73.9},{0,-846.95,-3503.78,73.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8181,kind="quest",names={enUS="Confront Yeh'kinya"},flags=0,spawns={[[{1,-6980.38,-4834.05,7.85},{1,-6903.4,-4840.94,8.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8182,kind="quest",names={enUS="The Hand of Rastakhan"},flags=0,spawns={[[{1,-6980.38,-4834.05,7.85},{0,-11812.3,1260.91,6.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8183,kind="quest",names={enUS="The Heart of Hakkar"},flags=3,spawns={[[{0,-11812.3,1260.91,6.09}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8184,kind="quest",names={enUS="Presence of Might"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8185,kind="quest",names={enUS="Syncretist's Sigil"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8186,kind="quest",names={enUS="Death's Embrace"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8187,kind="quest",names={enUS="Falcon's Call"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8188,kind="quest",names={enUS="Vodouisant's Vigilant Embrace"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8189,kind="quest",names={enUS="Presence of Sight"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8190,kind="quest",names={enUS="Hoodoo Hex"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8191,kind="quest",names={enUS="Prophetic Aura"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8192,kind="quest",names={enUS="Animist's Caress"},flags=2,spawns={[[{309,-12013.0,-1805.91,81.11},{309,-12013.0,-1805.91,81.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8193,kind="quest",names={enUS="Master Angler"},flags=2,spawns={[[{0,-14437.9,474.43,16.0},{0,-14437.9,474.43,16.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8194,kind="quest",names={enUS="Apprentice Angler"},flags=0,spawns={[[{0,-14436.3,472.75,15.42},{0,-14436.3,472.75,15.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8195,kind="quest",names={enUS="Zulian, Razzashi, and Hakkari Coins"},flags=0,spawns={[[{0,-11842.3,1295.52,0.79},{0,-11842.3,1295.52,0.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8196,kind="quest",names={enUS="Essence Mangoes"},flags=2,spawns={[[{0,-11849.5,1259.08,6.88},{0,-11849.5,1259.08,6.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8201,kind="quest",names={enUS="A Collection of Heads"},flags=0,spawns={[[{0,-11828.3,1246.78,2.39},{0,-11828.3,1246.78,2.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8221,kind="quest",names={enUS="Rare Fish - Keefer's Angelfish"},flags=0,spawns={[[{0,-14438.6,476.31,15.36},{0,-14438.6,476.31,15.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8222,kind="quest",names={enUS="Glowing Scorpid Blood"},flags=2,spawns={[[{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86},{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8223,kind="quest",names={enUS="More Glowing Scorpid Blood"},flags=2,spawns={[[{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86},{0,-9548.9,141.16,58.96},{1,-1630.16,119.18,-17.86}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8224,kind="quest",names={enUS="Rare Fish - Dezian Queenfish"},flags=0,spawns={[[{0,-14438.6,476.31,15.36},{0,-14438.6,476.31,15.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8225,kind="quest",names={enUS="Rare Fish - Brownell's Blue Striped Racer"},flags=0,spawns={[[{0,-14438.6,476.31,15.36},{0,-14438.6,476.31,15.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8227,kind="quest",names={enUS="Nat's Measuring Tape"},flags=0,spawns={[[{1,-4135.29,-4052.02,1.52},{309,-11698.1,-1771.5,12.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8228,kind="quest",names={enUS="Could I get a Fishing Flier?"},flags=0,spawns={[[{0,-4964.69,-936.29,501.74},{0,-4964.69,-936.29,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8229,kind="quest",names={enUS="Could I get a Fishing Flier?"},flags=0,spawns={[[{1,1592.61,-4416.82,9.4},{1,1592.61,-4416.82,9.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8231,kind="quest",names={enUS="Wavethrashing"},flags=0,spawns={[[{1,3900.59,-5427.08,154.49},{1,3900.59,-5427.08,154.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8232,kind="quest",names={enUS="The Green Drake"},flags=0,spawns={[[{1,3900.59,-5427.08,154.49},{1,3900.59,-5427.08,154.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8233,kind="quest",names={enUS="A Simple Request"},flags=0,spawns={[[{1,1762.88,-4296.38,7.53},{1,10090.7,2536.99,1285.77},{0,1419.8,55.7,-62.2},{0,-4648.42,-1131.72,508.63},{0,-8790.2,328.03,103.17},{0,27.61,-1625.33,204.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8234,kind="quest",names={enUS="Sealed Azure Bag"},flags=0,spawns={[[{0,27.61,-1625.33,204.0},{1,3982.08,-4760.25,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8235,kind="quest",names={enUS="Encoded Fragments"},flags=0,spawns={[[{1,3982.08,-4760.25,304.8},{1,3982.08,-4760.25,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8236,kind="quest",names={enUS="The Azure Key"},flags=0,spawns={[[{1,3982.08,-4760.25,304.8},{0,27.61,-1625.33,204.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8238,kind="quest",names={enUS="Gurubashi, Vilebranch, and Witherbark Coins"},flags=0,spawns={[[{0,-11842.3,1295.52,0.79},{0,-11842.3,1295.52,0.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8239,kind="quest",names={enUS="Sandfury, Skullsplitter, and Bloodscalp Coins"},flags=0,spawns={[[{0,-11842.3,1295.52,0.79},{0,-11842.3,1295.52,0.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8240,kind="quest",names={enUS="A Bijou for Zanza"},flags=0,spawns={[[{0,-11842.3,1295.52,0.79},{0,-11842.3,1295.52,0.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8241,kind="quest",names={enUS="Restoring Fiery Flux Supplies via Iron"},flags=2,spawns={[[{0,-6524.04,-1188.72,309.34},{0,-6524.04,-1188.72,309.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8242,kind="quest",names={enUS="Restoring Fiery Flux Supplies via Heavy Leather"},flags=2,spawns={[[{0,-6524.04,-1188.72,309.34},{0,-6524.04,-1188.72,309.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8243,kind="quest",names={enUS="Zanza's Potent Potables"},flags=2,spawns={[[{0,-11849.5,1259.08,6.88},{0,-11849.5,1259.08,6.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8246,kind="quest",names={enUS="Signets of the Zandalar"},flags=2,spawns={[[{0,-11849.5,1259.08,6.88},{0,-11849.5,1259.08,6.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8249,kind="quest",names={enUS="Junkboxes Needed"},flags=0,spawns={[[{0,0.7,-1581.18,203.88},{0,0.7,-1581.18,203.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8250,kind="quest",names={enUS="Magecraft"},flags=0,spawns={[[{1,-995.85,253.85,101.83},{0,1791.48,53.41,-61.41},{0,-4604.94,-921.49,501.16},{0,-9006.11,885.38,29.7},{1,1472.48,-4224.6,43.04},{1,3648.01,-4702.71,121.06}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8251,kind="quest",names={enUS="Magic Dust"},flags=0,spawns={[[{1,3982.08,-4760.25,304.8},{1,3982.08,-4760.25,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8252,kind="quest",names={enUS="The Siren's Coral"},flags=0,spawns={[[{1,3982.08,-4760.25,304.8},{1,3982.08,-4760.25,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8253,kind="quest",names={enUS="Destroy Morphaz"},flags=0,spawns={[[{1,3982.08,-4760.25,304.8},{1,3982.08,-4760.25,304.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8254,kind="quest",names={enUS="Cenarion Aid"},flags=0,spawns={[[{0,-8512.4,862.36,109.93},{1,-1007.06,260.34,112.11},{1,-994.01,249.06,102.29},{1,9667.02,2532.66,1360.08},{1,9654.43,2537.32,1331.6},{0,1768.37,400.57,-57.13},{0,1756.95,416.86,-57.13},{0,-4613.63,-903.98,524.78},{0,-4617.63,-906.67,501.16},{0,-8519.56,862.83,109.91},{1,1453.24,-4185.65,61.42},{1,9665.28,2520.08,1360.08},{0,-4612.27,-909.1,501.15},{1,3900.59,-5427.08,154.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8255,kind="quest",names={enUS="Of Coursers We Know"},flags=0,spawns={[[{1,3900.59,-5427.08,154.49},{1,3900.59,-5427.08,154.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8256,kind="quest",names={enUS="The Ichor of Undeath"},flags=0,spawns={[[{1,3900.59,-5427.08,154.49},{1,3900.59,-5427.08,154.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8257,kind="quest",names={enUS="Blood of Morphaz"},flags=0,spawns={[[{1,3900.59,-5427.08,154.49},{1,3985.84,-1303.03,251.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8258,kind="quest",names={enUS="The Darkreaver Menace"},flags=0,spawns={[[{1,1937.84,-4222.84,42.18},{1,1937.84,-4222.84,42.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8260,kind="quest",names={enUS="Arathor Basic Care Package"},flags=2,spawns={[[{0,-1218.48,-2521.56,21.92},{0,-1218.48,-2521.56,21.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8261,kind="quest",names={enUS="Arathor Standard Care Package"},flags=2,spawns={[[{0,-1218.48,-2521.56,21.92},{0,-1218.48,-2521.56,21.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8262,kind="quest",names={enUS="Arathor Advanced Care Package"},flags=2,spawns={[[{0,-1218.48,-2521.56,21.92},{0,-1218.48,-2521.56,21.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8263,kind="quest",names={enUS="Defiler's Basic Care Package"},flags=2,spawns={[[{0,-845.51,-3507.93,73.65},{0,-845.51,-3507.93,73.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8264,kind="quest",names={enUS="Defiler's Standard Care Package"},flags=2,spawns={[[{0,-845.51,-3507.93,73.65},{0,-845.51,-3507.93,73.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8265,kind="quest",names={enUS="Defiler's Advanced Care Package"},flags=2,spawns={[[{0,-845.51,-3507.93,73.65},{0,-845.51,-3507.93,73.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8271,kind="quest",names={enUS="Hero of the Stormpike"},flags=0,spawns={[[{0,14.91,-354.98,131.13},{30,704.35,-22.91,50.22},{0,14.91,-354.98,131.13},{30,704.35,-22.91,50.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8272,kind="quest",names={enUS="Hero of the Frostwolf"},flags=0,spawns={[[{0,371.2,-1004.14,109.34},{0,371.2,-1004.14,109.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8273,kind="quest",names={enUS="Oran's Gratitude"},flags=0,spawns={[[{0,1667.69,172.24,-62.07},{0,1667.69,172.24,-62.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8275,kind="quest",names={enUS="Taking Back Silithus"},flags=0,spawns={[[{0,-4818.88,-1176.41,502.28},{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8276,kind="quest",names={enUS="Taking Back Silithus"},flags=0,spawns={[[{1,1658.71,-4348.8,29.26},{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8277,kind="quest",names={enUS="Deadly Desert Venom"},flags=0,spawns={[[{1,-6855.66,739.62,55.05},{1,-6855.66,739.62,55.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8278,kind="quest",names={enUS="Noggle's Last Hope"},flags=0,spawns={[[{1,-6855.66,739.62,55.05},{1,-6855.66,739.62,55.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8279,kind="quest",names={enUS="The Twilight Lexicon"},flags=0,spawns={[[{1,-7578.72,196.91,11.55},{1,-7578.72,196.91,11.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8280,kind="quest",names={enUS="Securing the Supply Lines"},flags=0,spawns={[[{1,-6847.81,755.68,42.23},{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8281,kind="quest",names={enUS="Stepping Up Security"},flags=0,spawns={[[{1,-6847.81,755.68,42.23},{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8282,kind="quest",names={enUS="Noggle's Lost Satchel"},flags=0,spawns={[[{1,-6852.64,739.23,56.03},{1,-6852.64,739.23,56.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8283,kind="quest",names={enUS="Wanted - Deathclasp, Terror of the Sands"},flags=0,spawns={[[{1,-6740.08,769.56,128.52},{1,-6847.41,748.79,42.54}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8284,kind="quest",names={enUS="The Twilight Mystery"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8285,kind="quest",names={enUS="The Deserter"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-7578.72,196.91,11.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8286,kind="quest",names={enUS="What Tomorrow Brings"},flags=0,spawns={[[{1,-6805.01,814.86,51.26},{1,-6805.01,814.86,51.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8287,kind="quest",names={enUS="A Terrible Purpose"},flags=0,spawns={[[{1,-7578.72,196.91,11.55},{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8288,kind="quest",names={enUS="Only One May Rise"},flags=0,spawns={[[{1,-6805.01,814.86,51.26},{1,-6805.01,814.86,51.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8301,kind="quest",names={enUS="The Path of the Righteous"},flags=0,spawns={[[{1,-6805.01,814.86,51.26},{1,-6805.01,814.86,51.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8302,kind="quest",names={enUS="The Hand of the Righteous"},flags=2,spawns={[[{1,-6805.01,814.86,51.26},{1,-6805.01,814.86,51.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8303,kind="quest",names={enUS="Anachronos"},flags=2,spawns={[[{1,-6805.01,814.86,51.26},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8304,kind="quest",names={enUS="Dearest Natalia"},flags=0,spawns={[[{1,-6752.38,823.84,57.36},{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8305,kind="quest",names={enUS="Long Forgotten Memories"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8028.91,1538.62,2.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8306,kind="quest",names={enUS="Into The Maw of Madness"},flags=0,spawns={[[{1,-6752.38,823.84,57.36},{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8307,kind="quest",names={enUS="Desert Recipe"},flags=0,spawns={[[{1,-6868.04,729.91,45.75},{1,-7010.91,1215.83,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8308,kind="quest",names={enUS="Brann Bronzebeard's Lost Letter"},flags=1,spawns={[[{1,-8013.06,1099.65,4.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8309,kind="quest",names={enUS="Glyph Chasing"},flags=0,spawns={[[{1,-8013.06,1099.65,4.72},{1,-8013.06,1099.65,4.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8310,kind="quest",names={enUS="Breaking the Code"},flags=0,spawns={[[{1,-8022.5,1115.79,2.83},{1,-8022.5,1115.79,2.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8311,kind="quest",names={enUS="Hallow's End Treats for Jesper!"},flags=0,spawns={[[{0,-8595.41,740.66,101.99},{0,-8595.41,740.66,101.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8312,kind="quest",names={enUS="Hallow's End Treats for Spoops!"},flags=0,spawns={[[{1,2060.53,-4682.64,25.55},{1,2060.53,-4682.64,25.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8313,kind="quest",names={enUS="Sharing the Knowledge"},flags=0,spawns={[[{1,-6868.04,729.91,45.75},{1,-7010.91,1215.83,8.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8314,kind="quest",names={enUS="Unraveling the Mystery"},flags=0,spawns={[[{1,-8013.06,1099.65,4.72},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8315,kind="quest",names={enUS="The Calling"},flags=2,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8316,kind="quest",names={enUS="Armaments of War"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8317,kind="quest",names={enUS="Kitchen Assistance"},flags=0,spawns={[[{1,-6868.04,729.91,45.75},{1,-6868.04,729.91,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8318,kind="quest",names={enUS="Secret Communication"},flags=0,spawns={[[{1,-6836.01,845.53,49.08},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8319,kind="quest",names={enUS="Encrypted Twilight Texts"},flags=0,spawns={[[{1,-6836.01,845.53,49.08},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8320,kind="quest",names={enUS="Twilight Geolords"},flags=0,spawns={[[{1,-6838.07,843.77,49.05},{1,-6838.07,843.77,49.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8321,kind="quest",names={enUS="Vyral the Vile"},flags=0,spawns={[[{1,-6838.07,843.77,49.05},{1,-6838.07,843.77,49.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8322,kind="quest",names={enUS="Rotten Eggs"},flags=0,spawns={[[{0,1731.76,521.97,35.98},{0,-858.21,-577.13,13.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8323,kind="quest",names={enUS="True Believers"},flags=0,spawns={[[{1,-7578.72,196.91,11.55},{1,-7578.72,196.91,11.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8324,kind="quest",names={enUS="Still Believing"},flags=0,spawns={[[{1,-7578.72,196.91,11.55},{1,-7578.72,196.91,11.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8331,kind="quest",names={enUS="Aurel Goldleaf"},flags=2,spawns={[[{1,-6838.07,843.77,49.05},{1,-6844.67,727.63,42.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8332,kind="quest",names={enUS="Dukes of the Council"},flags=2,spawns={[[{1,-6844.67,727.63,42.62},{1,-6844.67,727.63,42.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8333,kind="quest",names={enUS="Medallion of Station"},flags=2,spawns={[[{1,-6844.67,727.63,42.62},{1,-6844.67,727.63,42.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8341,kind="quest",names={enUS="Lords of the Council"},flags=2,spawns={[[{1,-6844.67,727.63,42.62},{1,-6844.67,727.63,42.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8342,kind="quest",names={enUS="Twilight Ring of Lordship"},flags=2,spawns={[[{1,-6844.67,727.63,42.62},{1,-6844.67,727.63,42.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8343,kind="quest",names={enUS="Goldleaf's Discovery"},flags=2,spawns={[[{1,-6838.07,843.77,49.05},{1,-6844.67,727.63,42.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8348,kind="quest",names={enUS="Signet of the Dukes"},flags=2,spawns={[[{1,-6836.01,845.53,49.08},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8349,kind="quest",names={enUS="Bor Wildmane"},flags=2,spawns={[[{1,-6844.67,727.63,42.62},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8351,kind="quest",names={enUS="Bor Wishes to Speak"},flags=2,spawns={[[{1,-6844.67,727.63,42.62},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8352,kind="quest",names={enUS="Scepter of the Council"},flags=2,spawns={[[{1,-6836.01,845.53,49.08},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8353,kind="quest",names={enUS="Chicken Clucking for a Mint"},flags=0,spawns={[[{0,-4840.67,-857.09,502.0},{0,-4840.67,-857.09,502.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8354,kind="quest",names={enUS="Chicken Clucking for a Mint"},flags=0,spawns={[[{0,1635.4,223.33,-43.02},{0,1635.4,223.33,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8355,kind="quest",names={enUS="Incoming Gumdrop"},flags=0,spawns={[[{0,-4588.3,-1001.21,503.66},{0,-4588.3,-1001.21,503.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8356,kind="quest",names={enUS="Flexing for Nougat"},flags=0,spawns={[[{0,-8867.79,673.67,97.99},{0,-8867.79,673.67,97.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8357,kind="quest",names={enUS="Dancing for Marzipan"},flags=0,spawns={[[{1,10127.9,2224.79,1328.81},{1,10127.9,2224.79,1328.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8358,kind="quest",names={enUS="Incoming Gumdrop"},flags=0,spawns={[[{1,-808.57,-4930.14,23.07},{1,-808.57,-4930.14,23.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8359,kind="quest",names={enUS="Flexing for Nougat"},flags=0,spawns={[[{1,1633.99,-4439.37,15.52},{1,1633.99,-4439.37,15.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8360,kind="quest",names={enUS="Dancing for Marzipan"},flags=0,spawns={[[{1,-1300.28,38.49,129.29},{1,-1300.28,38.49,129.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8361,kind="quest",names={enUS="Abyssal Contacts"},flags=0,spawns={[[{1,-6836.01,845.53,49.08},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8362,kind="quest",names={enUS="Abyssal Crests"},flags=0,spawns={[[{1,-6836.01,845.53,49.08},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8363,kind="quest",names={enUS="Abyssal Signets"},flags=2,spawns={[[{1,-6836.01,845.53,49.08},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8364,kind="quest",names={enUS="Abyssal Scepters"},flags=2,spawns={[[{1,-6836.01,845.53,49.08},{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8365,kind="quest",names={enUS="Pirate Hats Ahoy!"},flags=0,spawns={[[{1,-6899.22,-4811.38,8.75},{1,-6899.22,-4811.38,8.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8366,kind="quest",names={enUS="Southsea Shakedown"},flags=0,spawns={[[{1,-6974.01,-4845.69,8.07},{1,-6974.01,-4845.69,8.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8367,kind="quest",names={enUS="For Great Honor"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8368,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8369,kind="quest",names={enUS="Invaders of Alterac Valley"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8370,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8371,kind="quest",names={enUS="Concerted Efforts"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8372,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8373,kind="quest",names={enUS="The Power of Pine"},flags=0,spawns={[[{0,-826.32,-532.83,14.45},{0,-826.32,-532.83,14.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8374,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8375,kind="quest",names={enUS="Remember Alterac Valley!"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8376,kind="quest",names={enUS="Armaments of War"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8377,kind="quest",names={enUS="Armaments of War"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8378,kind="quest",names={enUS="Armaments of War"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8379,kind="quest",names={enUS="Armaments of War"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8380,kind="quest",names={enUS="Armaments of War"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8381,kind="quest",names={enUS="Armaments of War"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8382,kind="quest",names={enUS="Armaments of War"},flags=0,spawns={[[{1,-6828.49,807.22,52.1},{1,-6828.49,807.22,52.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8383,kind="quest",names={enUS="Remember Alterac Valley!"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8384,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8385,kind="quest",names={enUS="Concerted Efforts"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8386,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8387,kind="quest",names={enUS="Invaders of Alterac Valley"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8388,kind="quest",names={enUS="For Great Honor"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8389,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8390,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8391,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8392,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8393,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8394,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8395,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8396,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8397,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8398,kind="quest",names={enUS="Claiming Arathi Basin"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8399,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8400,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8401,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8402,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8403,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8404,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8405,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8406,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8407,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8408,kind="quest",names={enUS="Fight for Warsong Gulch"},flags=0,spawns={[[{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97},{0,-5042.52,-1264.58,510.41},{1,9997.07,2324.49,1330.87},{0,-8441.76,311.67,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8409,kind="quest",names={enUS="Ruined Kegs"},flags=0,spawns={[[{0,1731.76,521.97,35.98},{0,-858.21,-577.13,13.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8410,kind="quest",names={enUS="Elemental Mastery"},flags=0,spawns={[[{0,-10506.9,-3328.17,20.89},{1,-996.92,278.46,138.08},{1,-980.77,269.9,138.08},{1,-980.84,287.17,138.08},{1,1933.69,-4224.86,42.18},{1,1932.88,-4211.3,42.18},{1,1937.84,-4222.84,42.18},{0,250.84,-1470.58,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8411,kind="quest",names={enUS="Mastering the Elements"},flags=0,spawns={[[{0,250.84,-1470.58,55.45},{0,250.84,-1470.58,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8412,kind="quest",names={enUS="Spirit Totem"},flags=2,spawns={[[{0,250.84,-1470.58,55.45},{0,250.84,-1470.58,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8413,kind="quest",names={enUS="Da Voodoo"},flags=0,spawns={[[{0,250.84,-1470.58,55.45},{0,250.84,-1470.58,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8414,kind="quest",names={enUS="Dispelling Evil"},flags=0,spawns={[[{0,957.71,-1419.47,66.35},{0,979.66,-1821.63,80.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8415,kind="quest",names={enUS="Chillwind Point"},flags=0,spawns={[[{0,-8577.5,881.47,106.6},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8416,kind="quest",names={enUS="Inert Scourgestones"},flags=0,spawns={[[{0,979.66,-1821.63,80.49},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8417,kind="quest",names={enUS="A Troubled Spirit"},flags=0,spawns={[[{1,-1457.96,-80.81,159.1},{1,1970.95,-4808.17,56.85},{0,1780.46,422.93,-57.11},{0,-5047.54,-1269.69,510.41},{0,-8689.32,323.24,109.52},{1,9988.85,2314.61,1330.87},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8418,kind="quest",names={enUS="Forging the Mightstone"},flags=0,spawns={[[{0,957.71,-1419.47,66.35},{0,957.71,-1419.47,66.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8419,kind="quest",names={enUS="An Imp's Request"},flags=0,spawns={[[{0,-8980.0,1041.09,101.49},{0,-10471.6,-3338.83,25.55},{1,1844.21,-4353.61,-14.8},{1,1834.66,-4362.52,-14.78},{1,1848.96,-4360.43,-14.8},{0,1775.98,46.13,-61.41},{0,1780.31,44.04,-61.41},{0,1776.4,20.25,-47.3},{0,-4604.14,-1117.51,505.02},{0,-4608.55,-1109.55,511.69},{0,-8971.0,1029.9,101.49},{0,-8989.0,1033.89,101.49},{1,5408.42,-747.09,348.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8420,kind="quest",names={enUS="Hot and Itchy"},flags=0,spawns={[[{1,5408.42,-747.09,348.03},{1,5408.42,-747.09,348.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8421,kind="quest",names={enUS="The Wrong Stuff"},flags=0,spawns={[[{1,5408.42,-747.09,348.03},{1,5408.42,-747.09,348.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8422,kind="quest",names={enUS="Trolls of a Feather"},flags=0,spawns={[[{1,5408.42,-747.09,348.03},{1,5408.42,-747.09,348.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8423,kind="quest",names={enUS="Warrior Kinship"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8424,kind="quest",names={enUS="War on the Shadowsworn"},flags=0,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8425,kind="quest",names={enUS="Voodoo Feathers"},flags=2,spawns={[[{0,-10632.3,-3009.37,29.27},{0,-10632.3,-3009.37,29.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8426,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8427,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8428,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8429,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8430,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8431,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8432,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8433,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8434,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8435,kind="quest",names={enUS="Battle of Warsong Gulch"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8436,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8437,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8438,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8439,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8440,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8441,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8442,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8443,kind="quest",names={enUS="Conquering Arathi Basin"},flags=0,spawns={[[{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61},{1,1026.33,-2110.51,123.1},{0,-832.36,-3512.62,72.33},{0,1251.41,313.89,-63.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8446,kind="quest",names={enUS="Shrouded in Nightmare"},flags=1,spawns={[[{1,7848.3,-2216.35,470.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8447,kind="quest",names={enUS="Waking Legends"},flags=2,spawns={[[{1,7848.3,-2216.35,470.89},{1,7848.3,-2216.35,470.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8460,kind="quest",names={enUS="Timbermaw Ally"},flags=0,spawns={[[{1,3874.76,-1286.59,220.49},{1,3874.76,-1286.59,220.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8461,kind="quest",names={enUS="Deadwood of the North"},flags=0,spawns={[[{1,6821.85,-2082.51,623.27},{1,6821.85,-2082.51,623.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8462,kind="quest",names={enUS="Speak to Nafien"},flags=0,spawns={[[{1,3874.76,-1286.59,220.49},{1,6821.85,-2082.51,623.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8464,kind="quest",names={enUS="Winterfall Activity"},flags=0,spawns={[[{1,6900.44,-2285.77,586.15},{1,6900.44,-2285.77,586.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8465,kind="quest",names={enUS="Speak to Salfa"},flags=0,spawns={[[{1,6821.85,-2082.51,623.27},{1,6900.44,-2285.77,586.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8466,kind="quest",names={enUS="Feathers for Grazle"},flags=0,spawns={[[{1,3874.76,-1286.59,220.49},{1,3874.76,-1286.59,220.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8467,kind="quest",names={enUS="Feathers for Nafien"},flags=0,spawns={[[{1,6821.85,-2082.51,623.27},{1,6821.85,-2082.51,623.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8469,kind="quest",names={enUS="Beads for Salfa"},flags=0,spawns={[[{1,6900.44,-2285.77,586.15},{1,6900.44,-2285.77,586.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8470,kind="quest",names={enUS="Deadwood Ritual Totem"},flags=1,spawns={[[{1,6998.4,-2124.38,589.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8471,kind="quest",names={enUS="Winterfall Ritual Totem"},flags=1,spawns={[[{1,6998.4,-2124.38,589.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8481,kind="quest",names={enUS="The Root of All Evil"},flags=2,spawns={[[{1,7030.72,-2106.32,587.47},{1,7030.72,-2106.32,587.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8484,kind="quest",names={enUS="The Brokering of Peace"},flags=2,spawns={[[{1,7030.72,-2106.32,587.47},{0,-4865.73,-1022.67,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8485,kind="quest",names={enUS="The Brokering of Peace"},flags=2,spawns={[[{1,7030.72,-2106.32,587.47},{1,1920.07,-4125.69,43.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8492,kind="quest",names={enUS="The Alliance Needs Copper Bars!"},flags=2,spawns={[[{0,-4924.37,-1222.73,501.72},{0,-4924.37,-1222.73,501.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8493,kind="quest",names={enUS="The Alliance Needs More Copper Bars!"},flags=2,spawns={[[{0,-4924.37,-1222.73,501.72},{0,-4924.37,-1222.73,501.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8494,kind="quest",names={enUS="The Alliance Needs Iron Bars!"},flags=2,spawns={[[{0,-4914.17,-1227.49,501.73},{0,-4914.17,-1227.49,501.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8495,kind="quest",names={enUS="The Alliance Needs More Iron Bars!"},flags=2,spawns={[[{0,-4914.17,-1227.49,501.73},{0,-4914.17,-1227.49,501.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8496,kind="quest",names={enUS="Bandages for the Field"},flags=1,spawns={[[{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8497,kind="quest",names={enUS="Desert Survival Kits"},flags=1,spawns={[[{1,-6868.04,729.91,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8498,kind="quest",names={enUS="Twilight Battle Orders"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8499,kind="quest",names={enUS="The Alliance Needs Thorium Bars!"},flags=2,spawns={[[{0,-4930.29,-1218.75,501.72},{0,-4930.29,-1218.75,501.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8500,kind="quest",names={enUS="The Alliance Needs More Thorium Bars!"},flags=2,spawns={[[{0,-4930.29,-1218.75,501.72},{0,-4930.29,-1218.75,501.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8501,kind="quest",names={enUS="Target: Hive'Ashi Stingers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8502,kind="quest",names={enUS="Target: Hive'Ashi Workers"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8503,kind="quest",names={enUS="The Alliance Needs Stranglekelp!"},flags=2,spawns={[[{0,-4952.25,-1274.45,501.76},{0,-4952.25,-1274.45,501.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8504,kind="quest",names={enUS="The Alliance Needs More Stranglekelp!"},flags=2,spawns={[[{0,-4952.25,-1274.45,501.76},{0,-4952.25,-1274.45,501.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8505,kind="quest",names={enUS="The Alliance Needs Purple Lotus!"},flags=2,spawns={[[{0,-4945.42,-1282.02,501.76},{0,-4945.42,-1282.02,501.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8506,kind="quest",names={enUS="The Alliance Needs More Purple Lotus!"},flags=2,spawns={[[{0,-4945.42,-1282.02,501.76},{0,-4945.42,-1282.02,501.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8507,kind="quest",names={enUS="Field Duty"},flags=0,spawns={[[{1,-6802.81,796.45,51.36},{1,-6802.81,796.45,51.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8509,kind="quest",names={enUS="The Alliance Needs Arthas' Tears!"},flags=2,spawns={[[{0,-4948.33,-1273.8,501.75},{0,-4948.33,-1273.8,501.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8510,kind="quest",names={enUS="The Alliance Needs More Arthas' Tears!"},flags=2,spawns={[[{0,-4948.33,-1273.8,501.75},{0,-4948.33,-1273.8,501.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8511,kind="quest",names={enUS="The Alliance Needs Light Leather!"},flags=2,spawns={[[{0,-4972.2,-1169.06,501.72},{0,-4972.2,-1169.06,501.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8512,kind="quest",names={enUS="The Alliance Needs Light Leather!"},flags=2,spawns={[[{0,-4972.2,-1169.06,501.72},{0,-4972.2,-1169.06,501.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8513,kind="quest",names={enUS="The Alliance Needs Medium Leather!"},flags=2,spawns={[[{0,-4966.09,-1176.06,501.74},{0,-4966.09,-1176.06,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8514,kind="quest",names={enUS="The Alliance Needs More Medium Leather!"},flags=2,spawns={[[{0,-4966.09,-1176.06,501.74},{0,-4966.09,-1176.06,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8515,kind="quest",names={enUS="The Alliance Needs Thick Leather!"},flags=2,spawns={[[{0,-4969.46,-1180.24,501.74},{0,-4969.46,-1180.24,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8516,kind="quest",names={enUS="The Alliance Needs More Thick Leather!"},flags=2,spawns={[[{0,-4969.46,-1180.24,501.74},{0,-4969.46,-1180.24,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8517,kind="quest",names={enUS="The Alliance Needs Linen Bandages!"},flags=2,spawns={[[{0,-4971.57,-1151.56,501.74},{0,-4971.57,-1151.56,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8518,kind="quest",names={enUS="The Alliance Needs More Linen Bandages!"},flags=2,spawns={[[{0,-4971.57,-1151.56,501.74},{0,-4971.57,-1151.56,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8519,kind="quest",names={enUS="A Pawn on the Eternal Board"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8028.91,1538.62,2.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8520,kind="quest",names={enUS="The Alliance Needs Silk Bandages!"},flags=2,spawns={[[{0,-4979.12,-1149.51,501.73},{0,-4979.12,-1149.51,501.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8521,kind="quest",names={enUS="The Alliance Needs More Silk Bandages!"},flags=2,spawns={[[{0,-4979.12,-1149.51,501.73},{0,-4979.12,-1149.51,501.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8522,kind="quest",names={enUS="The Alliance Needs Runecloth Bandages!"},flags=2,spawns={[[{0,-4979.93,-1142.17,501.74},{0,-4979.93,-1142.17,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8523,kind="quest",names={enUS="The Alliance Needs More Runecloth Bandages!"},flags=2,spawns={[[{0,-4979.93,-1142.17,501.74},{0,-4979.93,-1142.17,501.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8524,kind="quest",names={enUS="The Alliance Needs Rainbow Fin Albacore!"},flags=2,spawns={[[{0,-4938.0,-1275.12,501.75},{0,-4938.0,-1275.12,501.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8525,kind="quest",names={enUS="The Alliance Needs More Rainbow Fin Albacore!"},flags=2,spawns={[[{0,-4938.0,-1275.12,501.75},{0,-4938.0,-1275.12,501.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8526,kind="quest",names={enUS="The Alliance Needs Roast Raptor!"},flags=2,spawns={[[{0,-4940.39,-1277.7,501.75},{0,-4940.39,-1277.7,501.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8527,kind="quest",names={enUS="The Alliance Needs More Roast Raptor!"},flags=2,spawns={[[{0,-4940.39,-1277.7,501.75},{0,-4940.39,-1277.7,501.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8528,kind="quest",names={enUS="The Alliance Needs Spotted Yellowtail!"},flags=2,spawns={[[{0,-4933.8,-1279.16,501.75},{0,-4933.8,-1279.16,501.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8529,kind="quest",names={enUS="The Alliance Needs More Spotted Yellowtail!"},flags=2,spawns={[[{0,-4933.8,-1279.16,501.75},{0,-4933.8,-1279.16,501.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8532,kind="quest",names={enUS="The Horde Needs Copper Bars!"},flags=2,spawns={[[{1,1650.33,-4124.29,31.45},{1,1650.33,-4124.29,31.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8533,kind="quest",names={enUS="The Horde Needs More Copper Bars!"},flags=2,spawns={[[{1,1650.33,-4124.29,31.45},{1,1650.33,-4124.29,31.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8534,kind="quest",names={enUS="Hive'Zora Scout Report"},flags=1,spawns={[[{1,-6847.81,755.68,42.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8535,kind="quest",names={enUS="Hoary Templar"},flags=1,spawns={[[{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8536,kind="quest",names={enUS="Earthen Templar"},flags=1,spawns={[[{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8537,kind="quest",names={enUS="Crimson Templar"},flags=1,spawns={[[{1,-6836.01,845.53,49.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8538,kind="quest",names={enUS="The Four Dukes"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8539,kind="quest",names={enUS="Target: Hive'Zora Hive Sisters"},flags=1,spawns={[[{1,-6752.38,823.84,57.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8540,kind="quest",names={enUS="Boots for the Guard"},flags=1,spawns={[[{1,-6740.08,769.56,128.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8541,kind="quest",names={enUS="Grinding Stones for the Guard"},flags=1,spawns={[[{1,-6740.08,769.56,128.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8542,kind="quest",names={enUS="The Horde Needs Tin Bars!"},flags=2,spawns={[[{1,1665.76,-4117.5,34.37},{1,1665.76,-4117.5,34.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8543,kind="quest",names={enUS="The Horde Needs More Tin Bars!"},flags=2,spawns={[[{1,1665.76,-4117.5,34.37},{1,1665.76,-4117.5,34.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8544,kind="quest",names={enUS="Conqueror's Spaulders"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8545,kind="quest",names={enUS="The Horde Needs Mithril Bars!"},flags=2,spawns={[[{1,1655.77,-4119.16,32.7},{1,1655.77,-4119.16,32.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8546,kind="quest",names={enUS="The Horde Needs More Mithril Bars!"},flags=2,spawns={[[{1,1655.77,-4119.16,32.7},{1,1655.77,-4119.16,32.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8548,kind="quest",names={enUS="Volunteer's Battlegear"},flags=0,spawns={[[{1,-6860.93,753.04,42.56},{1,-6860.93,753.04,42.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8549,kind="quest",names={enUS="The Horde Needs Peacebloom!"},flags=2,spawns={[[{1,1615.01,-4145.53,35.13},{1,1615.01,-4145.53,35.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8550,kind="quest",names={enUS="The Horde Needs Peacebloom!"},flags=2,spawns={[[{1,1615.01,-4145.53,35.13},{1,1615.01,-4145.53,35.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8551,kind="quest",names={enUS="The Captain's Chest"},flags=0,spawns={[[{0,-14300.4,517.43,8.97},{0,-14300.4,517.43,8.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8552,kind="quest",names={enUS="The Monogrammed Sash"},flags=1,spawns={[[{0,-14300.4,517.43,8.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8553,kind="quest",names={enUS="The Captain's Cutlass"},flags=0,spawns={[[{0,-14300.4,517.43,8.97},{0,-14301.7,519.79,8.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8554,kind="quest",names={enUS="Facing Negolash"},flags=0,spawns={[[{0,-14301.7,519.79,8.88},{0,-14300.4,517.43,8.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8555,kind="quest",names={enUS="The Charge of the Dragonflights"},flags=2,spawns={[[{1,-8176.58,-4722.57,28.08},{1,-8176.58,-4722.57,28.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8556,kind="quest",names={enUS="Signet of Unyielding Strength"},flags=0,spawns={[[{1,-6844.78,724.48,42.61},{1,-6844.78,724.48,42.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8557,kind="quest",names={enUS="Drape of Unyielding Strength"},flags=0,spawns={[[{1,-6876.72,734.65,45.75},{1,-6876.72,734.65,45.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8558,kind="quest",names={enUS="Sickle of Unyielding Strength"},flags=0,spawns={[[{1,-6862.97,756.07,42.58},{1,-6862.97,756.07,42.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8559,kind="quest",names={enUS="Conqueror's Greaves"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8560,kind="quest",names={enUS="Conqueror's Legguards"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8561,kind="quest",names={enUS="Conqueror's Crown"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8562,kind="quest",names={enUS="Conqueror's Breastplate"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8572,kind="quest",names={enUS="Veteran's Battlegear"},flags=0,spawns={[[{1,-6860.93,753.04,42.56},{1,-6860.93,753.04,42.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8573,kind="quest",names={enUS="Champion's Battlegear"},flags=0,spawns={[[{1,-6860.93,753.04,42.56},{1,-6860.93,753.04,42.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8574,kind="quest",names={enUS="Stalwart's Battlegear"},flags=0,spawns={[[{1,-6860.93,753.04,42.56},{1,-6860.93,753.04,42.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8575,kind="quest",names={enUS="Azuregos's Magical Ledger"},flags=3,spawns={[[{1,-6729.7,-4720.48,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8576,kind="quest",names={enUS="Translating the Ledger"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{1,-6729.7,-4720.48,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8577,kind="quest",names={enUS="Stewvul, Ex-B.F.F."},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{0,-760.39,1510.07,19.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8578,kind="quest",names={enUS="Scrying Goggles? No Problem!"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{0,-760.39,1510.07,19.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8579,kind="quest",names={enUS="Mortal Champions"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8580,kind="quest",names={enUS="The Horde Needs Firebloom!"},flags=2,spawns={[[{1,1625.95,-4149.42,36.4},{1,1625.95,-4149.42,36.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8581,kind="quest",names={enUS="The Horde Needs More Firebloom!"},flags=2,spawns={[[{1,1625.95,-4149.42,36.4},{1,1625.95,-4149.42,36.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8582,kind="quest",names={enUS="The Horde Needs Purple Lotus!"},flags=2,spawns={[[{1,1633.26,-4142.12,34.71},{1,1633.26,-4142.12,34.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8583,kind="quest",names={enUS="The Horde Needs More Purple Lotus!"},flags=2,spawns={[[{1,1633.26,-4142.12,34.71},{1,1633.26,-4142.12,34.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8584,kind="quest",names={enUS="Never Ask Me About My Business"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{1,-7168.27,-3850.27,8.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8585,kind="quest",names={enUS="The Isle of Dread!"},flags=2,spawns={[[{1,-7168.27,-3850.27,8.85},{1,-7168.27,-3850.27,8.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8586,kind="quest",names={enUS="Dirge's Kickin' Chimaerok Chops"},flags=2,spawns={[[{1,-7168.27,-3850.27,8.85},{1,-7168.27,-3850.27,8.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8587,kind="quest",names={enUS="Return to Narain"},flags=2,spawns={[[{1,-7168.27,-3850.27,8.85},{1,-6729.7,-4720.48,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8588,kind="quest",names={enUS="The Horde Needs Heavy Leather!"},flags=2,spawns={[[{1,1588.17,-4179.9,39.98},{1,1588.17,-4179.9,39.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8589,kind="quest",names={enUS="The Horde Needs More Heavy Leather!"},flags=2,spawns={[[{1,1588.17,-4179.9,39.98},{1,1588.17,-4179.9,39.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8590,kind="quest",names={enUS="The Horde Needs Thick Leather!"},flags=2,spawns={[[{1,1593.27,-4159.44,36.9},{1,1593.27,-4159.44,36.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8591,kind="quest",names={enUS="The Horde Needs More Thick Leather!"},flags=2,spawns={[[{1,1593.27,-4159.44,36.9},{1,1593.27,-4159.44,36.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8592,kind="quest",names={enUS="Tiara of the Oracle"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8593,kind="quest",names={enUS="Trousers of the Oracle"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8594,kind="quest",names={enUS="Mantle of the Oracle"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8595,kind="quest",names={enUS="Mortal Champions"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8596,kind="quest",names={enUS="Footwraps of the Oracle"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8597,kind="quest",names={enUS="Draconic for Dummies"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{1,-11841.0,-4760.32,6.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8598,kind="quest",names={enUS="rAnS0m"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{1,-11841.0,-4760.32,6.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8599,kind="quest",names={enUS="Love Song for Narain"},flags=2,spawns={[[{1,-10293.1,-4319.4,-37.25},{1,-6729.7,-4720.48,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8600,kind="quest",names={enUS="The Horde Needs Rugged Leather!"},flags=2,spawns={[[{1,1595.76,-4174.4,39.77},{1,1595.76,-4174.4,39.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8601,kind="quest",names={enUS="The Horde Needs More Rugged Leather!"},flags=2,spawns={[[{1,1595.76,-4174.4,39.77},{1,1595.76,-4174.4,39.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8602,kind="quest",names={enUS="Stormcaller's Pauldrons"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8603,kind="quest",names={enUS="Vestments of the Oracle"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8604,kind="quest",names={enUS="The Horde Needs Wool Bandages!"},flags=2,spawns={[[{1,1580.17,-4116.11,34.42},{1,1580.17,-4116.11,34.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8605,kind="quest",names={enUS="The Horde Needs More Wool Bandages!"},flags=2,spawns={[[{1,1580.17,-4116.11,34.42},{1,1580.17,-4116.11,34.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8606,kind="quest",names={enUS="Decoy!"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{1,-6729.7,-4720.48,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8607,kind="quest",names={enUS="The Horde Needs Mageweave Bandages!"},flags=2,spawns={[[{1,1571.15,-4118.66,36.58},{1,1571.15,-4118.66,36.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8608,kind="quest",names={enUS="The Horde Needs More Mageweave Bandages!"},flags=2,spawns={[[{1,1571.15,-4118.66,36.58},{1,1571.15,-4118.66,36.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8609,kind="quest",names={enUS="The Horde Needs Runecloth Bandages!"},flags=2,spawns={[[{1,1565.07,-4123.99,37.44},{1,1565.07,-4123.99,37.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8610,kind="quest",names={enUS="The Horde Needs More Runecloth Bandages!"},flags=2,spawns={[[{1,1565.07,-4123.99,37.44},{1,1565.07,-4123.99,37.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8611,kind="quest",names={enUS="The Horde Needs Lean Wolf Steaks!"},flags=2,spawns={[[{1,1643.43,-4085.09,37.34},{1,1643.43,-4085.09,37.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8612,kind="quest",names={enUS="The Horde Needs More Lean Wolf Steaks!"},flags=2,spawns={[[{1,1643.43,-4085.09,37.34},{1,1643.43,-4085.09,37.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8613,kind="quest",names={enUS="The Horde Needs Spotted Yellowtail!"},flags=2,spawns={[[{1,1629.79,-4089.15,35.63},{1,1629.79,-4089.15,35.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8614,kind="quest",names={enUS="The Horde Needs More Spotted Yellowtail!"},flags=2,spawns={[[{1,1629.79,-4089.15,35.63},{1,1629.79,-4089.15,35.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8615,kind="quest",names={enUS="The Horde Needs Baked Salmon!"},flags=2,spawns={[[{1,1634.12,-4084.99,36.53},{1,1634.12,-4084.99,36.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8616,kind="quest",names={enUS="The Horde Needs More Baked Salmon!"},flags=2,spawns={[[{1,1634.12,-4084.99,36.53},{1,1634.12,-4084.99,36.53}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8619,kind="quest",names={enUS="Morndeep the Elder"},flags=0,spawns={[[{230,592.67,-190.15,-54.1},{230,592.67,-190.15,-54.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8620,kind="quest",names={enUS="The Only Prescription"},flags=2,spawns={[[{1,-6729.7,-4720.48,21.7},{1,-6729.7,-4720.48,21.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8621,kind="quest",names={enUS="Stormcaller's Footguards"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8622,kind="quest",names={enUS="Stormcaller's Hauberk"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8623,kind="quest",names={enUS="Stormcaller's Diadem"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8624,kind="quest",names={enUS="Stormcaller's Leggings"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8625,kind="quest",names={enUS="Enigma Shoulderpads"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8626,kind="quest",names={enUS="Striker's Footguards"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8627,kind="quest",names={enUS="Avenger's Breastplate"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8628,kind="quest",names={enUS="Avenger's Crown"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8629,kind="quest",names={enUS="Avenger's Legguards"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8630,kind="quest",names={enUS="Avenger's Pauldrons"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8631,kind="quest",names={enUS="Enigma Leggings"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8632,kind="quest",names={enUS="Enigma Circlet"},flags=0,spawns={[[{531,-8496.15,1932.62,135.74},{531,-8496.15,1932.62,135.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8633,kind="quest",names={enUS="Enigma Robes"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8634,kind="quest",names={enUS="Enigma Boots"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8635,kind="quest",names={enUS="Splitrock the Elder"},flags=0,spawns={[[{349,-7.67,-246.62,-168.1},{349,-7.67,-246.62,-168.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8636,kind="quest",names={enUS="Rumblerock the Elder"},flags=0,spawns={[[{0,-7955.99,-2701.6,190.63},{0,-7955.99,-2701.6,190.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8637,kind="quest",names={enUS="Deathdealer's Boots"},flags=0,spawns={[[{531,-8500.15,1937.38,135.75},{531,-8500.15,1937.38,135.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=8638,kind="quest",names={enUS="Deathdealer's Vest"},flags=0,spawns={[[{531,-8499.58,1933.64,135.71},{531,-8499.58,1933.64,135.71}]]}}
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
