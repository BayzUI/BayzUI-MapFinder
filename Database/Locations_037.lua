BayzUIMapFinderData = BayzUIMapFinderData or {}
local _, ns = ...
local _raw = [==[
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=517,kind="quest",names={enUS="Elixir of Agony"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=518,kind="quest",names={enUS="The Crown of Will"},flags=0,spawns={[[{0,-40.45,-937.46,54.36},{0,-40.45,-937.46,54.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=519,kind="quest",names={enUS="The Crown of Will"},flags=0,spawns={[[{0,-40.45,-937.46,54.36},{0,-40.45,-937.46,54.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=520,kind="quest",names={enUS="The Crown of Will"},flags=0,spawns={[[{0,-40.45,-937.46,54.36},{0,-40.45,-937.46,54.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=521,kind="quest",names={enUS="The Crown of Will"},flags=0,spawns={[[{0,-40.45,-937.46,54.36},{0,1277.51,320.32,-60.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=522,kind="quest",names={enUS="Assassin's Contract"},flags=1,spawns={[[{0,-860.98,-473.7,13.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=523,kind="quest",names={enUS="Baron's Demise"},flags=0,spawns={[[{0,-860.98,-473.7,13.36},{0,-860.98,-473.7,13.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=524,kind="quest",names={enUS="Elixir of Agony"},flags=0,spawns={[[{0,-6.6,-899.44,57.63},{0,0.49,-943.41,61.94}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=525,kind="quest",names={enUS="Further Mysteries"},flags=0,spawns={[[{0,-4631.19,-1303.73,503.46},{0,-860.98,-473.7,13.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=526,kind="quest",names={enUS="Lightforge Ingots"},flags=0,spawns={[[{0,-3818.05,-827.3,9.68},{0,-3818.05,-827.3,9.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=527,kind="quest",names={enUS="Battle of Hillsbrad"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-36.33,-927.89,54.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=528,kind="quest",names={enUS="Battle of Hillsbrad"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-36.33,-927.89,54.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=529,kind="quest",names={enUS="Battle of Hillsbrad"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-36.33,-927.89,54.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=530,kind="quest",names={enUS="A Husband's Revenge"},flags=0,spawns={[[{0,1604.32,278.27,-55.26},{0,1604.32,278.27,-55.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=531,kind="quest",names={enUS="Vyrin's Revenge"},flags=0,spawns={[[{0,-5691.63,-4296.11,407.83},{0,-5667.48,-4248.17,407.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=532,kind="quest",names={enUS="Battle of Hillsbrad"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-36.33,-927.89,54.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=533,kind="quest",names={enUS="Infiltration"},flags=0,spawns={[[{0,-40.68,-957.0,56.28},{0,-40.68,-957.0,56.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=535,kind="quest",names={enUS="Valik"},flags=0,spawns={[[{0,202.5,-817.33,151.17},{0,202.5,-817.33,151.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=536,kind="quest",names={enUS="Down the Coast"},flags=0,spawns={[[{0,-845.6,-580.17,11.69},{0,-845.6,-580.17,11.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=537,kind="quest",names={enUS="Dark Council"},flags=0,spawns={[[{0,-860.98,-473.7,13.36},{0,-860.98,-473.7,13.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=538,kind="quest",names={enUS="Southshore"},flags=0,spawns={[[{0,-8345.72,383.77,122.36},{0,-817.95,-551.61,15.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=539,kind="quest",names={enUS="Battle of Hillsbrad"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-36.33,-927.89,54.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=540,kind="quest",names={enUS="Preserving Knowledge"},flags=0,spawns={[[{0,-817.95,-551.61,15.4},{0,-817.95,-551.61,15.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=541,kind="quest",names={enUS="Battle of Hillsbrad"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-36.33,-927.89,54.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=542,kind="quest",names={enUS="Return to Milton"},flags=0,spawns={[[{0,-817.95,-551.61,15.4},{0,-8345.72,383.77,122.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=543,kind="quest",names={enUS="The Perenolde Tiara"},flags=0,spawns={[[{0,-8549.9,386.12,108.47},{0,-8549.9,386.12,108.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=544,kind="quest",names={enUS="Prison Break In"},flags=0,spawns={[[{0,-44.74,-904.61,57.35},{0,-44.74,-904.61,57.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=545,kind="quest",names={enUS="Dalaran Patrols"},flags=0,spawns={[[{0,-44.74,-904.61,57.35},{0,-44.74,-904.61,57.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=546,kind="quest",names={enUS="Souvenirs of Death"},flags=0,spawns={[[{0,-20.32,-920.87,55.45},{0,-20.32,-920.87,55.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=547,kind="quest",names={enUS="Humbert's Sword"},flags=0,spawns={[[{0,-31.1,-941.5,54.66},{0,-31.1,-941.5,54.66}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=549,kind="quest",names={enUS="WANTED: Syndicate Personnel"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-42.73,-937.62,54.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=550,kind="quest",names={enUS="Battle of Hillsbrad"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,1287.77,333.51,-60.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=551,kind="quest",names={enUS="The Ensorcelled Parchment"},flags=1,spawns={[[{0,-817.95,-551.61,15.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=552,kind="quest",names={enUS="Helcular's Revenge"},flags=0,spawns={[[{0,-19.48,-977.4,55.9},{0,-19.48,-977.4,55.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=553,kind="quest",names={enUS="Helcular's Revenge"},flags=0,spawns={[[{0,-19.48,-977.4,55.9},{0,-738.66,-621.41,18.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=554,kind="quest",names={enUS="Stormpike's Deciphering"},flags=0,spawns={[[{0,-817.95,-551.61,15.4},{0,-4631.19,-1303.73,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=555,kind="quest",names={enUS="Soothing Turtle Bisque"},flags=0,spawns={[[{0,-851.78,-593.69,11.67},{0,-851.78,-593.69,11.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=556,kind="quest",names={enUS="Stone Tokens"},flags=0,spawns={[[{0,-46.57,-901.26,57.34},{0,-46.57,-901.26,57.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=557,kind="quest",names={enUS="Bracers of Binding"},flags=0,spawns={[[{0,-46.57,-901.26,57.34},{0,-46.57,-901.26,57.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=559,kind="quest",names={enUS="Farren's Proof"},flags=0,spawns={[[{0,-845.6,-580.17,11.69},{0,-845.6,-580.17,11.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=560,kind="quest",names={enUS="Farren's Proof"},flags=0,spawns={[[{0,-845.6,-580.17,11.69},{0,-852.95,-516.4,12.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=561,kind="quest",names={enUS="Farren's Proof"},flags=0,spawns={[[{0,-852.95,-516.4,12.1},{0,-845.6,-580.17,11.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=562,kind="quest",names={enUS="Stormwind Ho!"},flags=0,spawns={[[{0,-845.6,-580.17,11.69},{0,-845.6,-580.17,11.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=563,kind="quest",names={enUS="Reassignment"},flags=0,spawns={[[{0,-845.6,-580.17,11.69},{0,-8421.2,405.49,120.97}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=564,kind="quest",names={enUS="Costly Menace"},flags=0,spawns={[[{0,-793.88,-610.77,15.25},{0,-793.88,-610.77,15.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=565,kind="quest",names={enUS="Bartolo's Yeti Fur Cloak"},flags=0,spawns={[[{0,-784.66,-515.1,17.72},{0,-784.66,-515.1,17.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=566,kind="quest",names={enUS="WANTED: Baron Vardus"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-42.73,-937.62,54.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=567,kind="quest",names={enUS="Dangerous!"},flags=0,spawns={[[{0,-36.33,-927.89,54.52},{0,-19.48,-935.3,58.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=568,kind="quest",names={enUS="The Defense of Grom'gol"},flags=0,spawns={[[{0,-12398.4,167.96,3.12},{0,-12398.4,167.96,3.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=569,kind="quest",names={enUS="The Defense of Grom'gol"},flags=0,spawns={[[{0,-12398.4,167.96,3.12},{0,-12398.4,167.96,3.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=570,kind="quest",names={enUS="Mok'thardin's Enchantment"},flags=0,spawns={[[{0,-12412.8,171.24,3.41},{0,-12412.8,171.24,3.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=571,kind="quest",names={enUS="Mok'thardin's Enchantment"},flags=0,spawns={[[{0,-12412.8,171.24,3.41},{0,-12412.8,171.24,3.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=572,kind="quest",names={enUS="Mok'thardin's Enchantment"},flags=0,spawns={[[{0,-12412.8,171.24,3.41},{0,-12412.8,171.24,3.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=573,kind="quest",names={enUS="Mok'thardin's Enchantment"},flags=0,spawns={[[{0,-12412.8,171.24,3.41},{0,-12412.8,171.24,3.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=574,kind="quest",names={enUS="Special Forces"},flags=0,spawns={[[{0,-11310.4,-205.12,75.36},{0,-11296.9,-206.69,75.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=575,kind="quest",names={enUS="Supply and Demand"},flags=0,spawns={[[{0,-14469.6,415.38,25.45},{0,-14469.6,415.38,25.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=576,kind="quest",names={enUS="Keep An Eye Out"},flags=0,spawns={[[{0,-14397.6,396.29,22.72},{0,-14397.6,396.29,22.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=577,kind="quest",names={enUS="Some Assembly Required"},flags=0,spawns={[[{0,-14469.6,415.38,25.45},{0,-14469.6,415.38,25.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=578,kind="quest",names={enUS="The Stone of the Tides"},flags=0,spawns={[[{0,-14439.0,483.48,28.93},{0,-14439.0,483.48,28.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=579,kind="quest",names={enUS="Stormwind Library"},flags=0,spawns={[[{0,-8344.69,418.88,122.36},{0,-8344.69,418.88,122.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=580,kind="quest",names={enUS="Whiskey Slim's Lost Grog"},flags=0,spawns={[[{0,-14463.6,489.27,15.21},{0,-14463.6,489.27,15.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=581,kind="quest",names={enUS="Hunt for Yenniku"},flags=0,spawns={[[{0,-12348.2,168.52,3.16},{0,-12348.2,168.52,3.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=582,kind="quest",names={enUS="Headhunting"},flags=2,spawns={[[{0,-12348.2,168.52,3.16},{0,-12348.2,168.52,3.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=583,kind="quest",names={enUS="Welcome to the Jungle"},flags=0,spawns={[[{0,-11616.7,-54.83,11.14},{0,-11628.6,-54.56,11.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=584,kind="quest",names={enUS="Bloodscalp Clan Heads"},flags=0,spawns={[[{0,-12348.2,168.52,3.16},{0,-12342.9,165.09,2.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=585,kind="quest",names={enUS="Speaking with Nezzliok"},flags=0,spawns={[[{0,-12342.9,165.09,2.85},{0,-12342.9,165.09,2.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=586,kind="quest",names={enUS="Speaking with Gan'zulah"},flags=0,spawns={[[{0,-12342.9,165.09,2.85},{0,-12342.9,165.09,2.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=587,kind="quest",names={enUS="Up to Snuff"},flags=0,spawns={[[{0,-14459.2,503.0,26.36},{0,-14459.2,503.0,26.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=588,kind="quest",names={enUS="The Fate of Yenniku"},flags=0,spawns={[[{0,-12347.4,161.43,3.24},{0,-12342.9,165.09,2.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=589,kind="quest",names={enUS="The Singing Crystals"},flags=0,spawns={[[{0,-12347.4,161.43,3.24},{0,-12347.4,161.43,3.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=590,kind="quest",names={enUS="A Rogue's Deal"},flags=0,spawns={[[{0,2126.65,1305.98,53.99},{0,2126.65,1305.98,53.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=591,kind="quest",names={enUS="The Mind's Eye"},flags=0,spawns={[[{0,-12347.4,161.43,3.24},{0,-12347.4,161.43,3.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=592,kind="quest",names={enUS="Saving Yenniku"},flags=0,spawns={[[{0,-12347.4,161.43,3.24},{0,-12348.2,168.52,3.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=593,kind="quest",names={enUS="Filling the Soul Gem"},flags=0,spawns={[[{0,-13650.9,-269.0,8.3},{0,-13650.9,-269.0,8.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=594,kind="quest",names={enUS="Message in a Bottle"},flags=1,spawns={[[{0,-14596.7,-237.97,24.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=595,kind="quest",names={enUS="The Bloodsail Buccaneers"},flags=0,spawns={[[{0,-14411.1,427.97,8.96},{0,-14126.2,480.15,2.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=596,kind="quest",names={enUS="Bloody Bone Necklaces"},flags=0,spawns={[[{0,-12347.4,161.43,3.24},{0,-12347.4,161.43,3.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=597,kind="quest",names={enUS="The Bloodsail Buccaneers"},flags=0,spawns={[[{0,-14411.1,427.97,8.96},{0,-14126.2,480.15,2.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=598,kind="quest",names={enUS="Split Bone Necklace"},flags=0,spawns={[[{0,-12347.4,161.43,3.24},{0,-12347.4,161.43,3.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=599,kind="quest",names={enUS="The Bloodsail Buccaneers"},flags=0,spawns={[[{0,-14411.1,427.97,8.96},{0,-14444.8,486.81,28.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=600,kind="quest",names={enUS="Venture Company Mining"},flags=0,spawns={[[{0,-14453.4,490.26,15.21},{0,-14453.4,490.26,15.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=601,kind="quest",names={enUS="Water Elementals"},flags=0,spawns={[[{0,-14439.0,483.48,28.93},{0,-14439.0,483.48,28.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=602,kind="quest",names={enUS="Magical Analysis"},flags=2,spawns={[[{0,-14439.0,483.48,28.93},{0,34.88,255.87,42.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=603,kind="quest",names={enUS="Ansirem's Key"},flags=0,spawns={[[{0,34.88,255.87,42.03},{0,-14467.0,479.83,20.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=604,kind="quest",names={enUS="The Bloodsail Buccaneers"},flags=0,spawns={[[{0,-14444.8,486.81,28.81},{0,-14444.8,486.81,28.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=605,kind="quest",names={enUS="Singing Blue Shards"},flags=0,spawns={[[{0,-14453.4,490.26,15.21},{0,-14453.4,490.26,15.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=606,kind="quest",names={enUS="Scaring Shaky"},flags=0,spawns={[[{0,-14447.4,448.0,15.83},{0,-14299.4,504.58,9.12}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=607,kind="quest",names={enUS="Return to MacKinley"},flags=0,spawns={[[{0,-14299.4,504.58,9.12},{0,-14447.4,448.0,15.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=608,kind="quest",names={enUS="The Bloodsail Buccaneers"},flags=0,spawns={[[{0,-14444.8,486.81,28.81},{0,-14444.8,486.81,28.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=609,kind="quest",names={enUS="Voodoo Dues"},flags=0,spawns={[[{0,-14447.4,448.0,15.83},{0,-14447.4,448.0,15.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=610,kind="quest",names={enUS="\"Pretty Boy\" Duncan"},flags=0,spawns={[[{0,-14467.0,479.83,20.47},{0,-14467.0,479.83,20.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=611,kind="quest",names={enUS="The Curse of the Tides"},flags=0,spawns={[[{0,-14467.0,479.83,20.47},{0,-14439.0,483.48,28.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=613,kind="quest",names={enUS="Cracking Maury's Foot"},flags=0,spawns={[[{0,-14447.4,448.0,15.83},{0,-14447.4,448.0,15.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=616,kind="quest",names={enUS="The Haunted Isle"},flags=0,spawns={[[{0,-14453.3,501.46,26.36},{0,-14439.0,483.48,28.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=617,kind="quest",names={enUS="Akiris by the Bundle"},flags=0,spawns={[[{0,-14418.2,513.46,4.96},{0,-14418.2,513.46,4.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=619,kind="quest",names={enUS="Enticing Negolash"},flags=0,spawns={[[{0,-14656.4,148.0,3.3},{0,-14656.4,148.0,3.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=621,kind="quest",names={enUS="Zanzil's Secret"},flags=2,spawns={[[{0,-14453.4,490.26,15.21},{0,-14453.4,490.26,15.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=622,kind="quest",names={enUS="Return to Corporal Kaleb"},flags=0,spawns={[[{0,-14453.3,501.46,26.36},{0,-11309.1,-187.43,75.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=623,kind="quest",names={enUS="Akiris by the Bundle"},flags=0,spawns={[[{0,-14418.2,513.46,4.96},{1,-3896.16,-4588.84,9.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=624,kind="quest",names={enUS="Cortello's Riddle"},flags=1,spawns={[[{0,-10357.7,-2747.54,17.4}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=625,kind="quest",names={enUS="Cortello's Riddle"},flags=0,spawns={[[{0,-10357.7,-2747.54,17.4},{1,-4348.37,-2607.68,38.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=626,kind="quest",names={enUS="Cortello's Riddle"},flags=0,spawns={[[{1,-4348.37,-2607.68,38.26},{0,264.88,-4685.26,-8.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=627,kind="quest",names={enUS="Favor for Krazek"},flags=0,spawns={[[{0,-14453.3,501.46,26.36},{0,-14453.3,501.46,26.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=628,kind="quest",names={enUS="Excelsior"},flags=0,spawns={[[{0,-14469.6,415.38,25.45},{0,-14469.6,415.38,25.45}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=629,kind="quest",names={enUS="The Vile Reef"},flags=0,spawns={[[{0,-12347.4,161.43,3.24},{0,-12347.4,161.43,3.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=630,kind="quest",names={enUS="Message in a Bottle"},flags=0,spawns={[[{0,-14596.7,-237.97,24.88},{0,-14596.7,-237.97,24.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=631,kind="quest",names={enUS="The Thandol Span"},flags=0,spawns={[[{0,-2650.68,-2453.28,80.18},{0,-2367.14,-2510.34,75.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=632,kind="quest",names={enUS="The Thandol Span"},flags=0,spawns={[[{0,-2650.68,-2453.28,80.18},{0,-2367.14,-2510.34,75.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=633,kind="quest",names={enUS="The Thandol Span"},flags=0,spawns={[[{0,-2650.68,-2453.28,80.18},{0,-2650.68,-2453.28,80.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=634,kind="quest",names={enUS="Plea To The Alliance"},flags=0,spawns={[[{0,-2650.68,-2453.28,80.18},{0,-1274.69,-2516.63,21.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=635,kind="quest",names={enUS="Crystal in the Mountains"},flags=1,spawns={[[{0,-942.84,-3116.75,48.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=637,kind="quest",names={enUS="Sully Balloo's Letter"},flags=1,spawns={[[{0,-4924.32,-1215.65,502.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=638,kind="quest",names={enUS="Trollbane"},flags=0,spawns={[[{0,-12348.2,168.52,3.16},{0,-948.28,-3523.49,71.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=639,kind="quest",names={enUS="Sigil of Strom"},flags=0,spawns={[[{0,-948.28,-3523.49,71.02},{0,-948.28,-3523.49,71.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=640,kind="quest",names={enUS="The Broken Sigil"},flags=2,spawns={[[{0,-948.28,-3523.49,71.02},{0,-1004.31,-3556.5,57.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=641,kind="quest",names={enUS="Sigil of Thoradin"},flags=0,spawns={[[{0,-1004.31,-3556.5,57.27},{0,-948.28,-3523.49,71.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=642,kind="quest",names={enUS="The Princess Trapped"},flags=0,spawns={[[{0,-942.84,-3116.75,48.42},{0,-876.19,-3901.82,143.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=643,kind="quest",names={enUS="Sigil of Arathor"},flags=0,spawns={[[{0,-948.28,-3523.49,71.02},{0,-948.28,-3523.49,71.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=644,kind="quest",names={enUS="Sigil of Trollbane"},flags=0,spawns={[[{0,-948.28,-3523.49,71.02},{0,-948.28,-3523.49,71.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=645,kind="quest",names={enUS="Trol'kalar"},flags=0,spawns={[[{0,-948.28,-3523.49,71.02},{0,-1564.13,-1905.51,48.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=646,kind="quest",names={enUS="Trol'kalar"},flags=0,spawns={[[{0,-948.28,-3523.49,71.02},{0,-1564.13,-1905.51,48.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=647,kind="quest",names={enUS="MacKreel's Moonshine"},flags=0,spawns={[[{0,-2356.74,-2423.36,74.87},{0,-853.02,-601.58,4.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=648,kind="quest",names={enUS="Rescue OOX-17/TN!"},flags=0,spawns={[[{1,-8851.94,-4374.93,44.65},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=649,kind="quest",names={enUS="Ripple Recovery"},flags=0,spawns={[[{1,1932.33,-4516.34,29.36},{1,1928.77,-4518.78,29.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=650,kind="quest",names={enUS="Ripple Recovery"},flags=0,spawns={[[{1,1928.77,-4518.78,29.36},{0,219.42,-2603.37,160.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=651,kind="quest",names={enUS="Stones of Binding"},flags=0,spawns={[[{0,-876.19,-3901.82,143.1},{0,-1510.34,-2170.79,17.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=652,kind="quest",names={enUS="Breaking the Keystone"},flags=0,spawns={[[{0,-1510.34,-2170.79,17.26},{0,-1527.51,-2165.45,17.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=653,kind="quest",names={enUS="Myzrael's Allies"},flags=0,spawns={[[{0,-4598.87,-1115.45,505.02},{0,-1527.51,-2165.45,17.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=654,kind="quest",names={enUS="Tanaris Field Sampling"},flags=1,spawns={[[{1,-7186.64,-3838.6,8.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=655,kind="quest",names={enUS="Hammerfall"},flags=0,spawns={[[{0,-947.56,-3481.63,51.41},{0,-1004.31,-3556.5,57.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=656,kind="quest",names={enUS="Summoning the Princess"},flags=0,spawns={[[{0,-7164.42,-3357.41,244.93},{0,-942.84,-3116.75,48.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=657,kind="quest",names={enUS="Hints of a New Plague?"},flags=0,spawns={[[{0,-1425.68,-3033.32,32.88},{0,-1427.4,-3035.18,32.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=658,kind="quest",names={enUS="Hints of a New Plague?"},flags=0,spawns={[[{0,-1425.68,-3033.32,32.88},{0,-1425.68,-3033.32,32.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=659,kind="quest",names={enUS="Hints of a New Plague?"},flags=0,spawns={[[{0,-859.65,-544.45,10.14},{0,-1425.68,-3033.32,32.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=660,kind="quest",names={enUS="Hints of a New Plague?"},flags=0,spawns={[[{0,-1427.4,-3035.18,32.27},{0,-1425.68,-3033.32,32.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=661,kind="quest",names={enUS="Hints of a New Plague?"},flags=0,spawns={[[{0,-1425.68,-3033.32,32.88},{0,-859.65,-544.45,10.14}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=662,kind="quest",names={enUS="Deep Sea Salvage"},flags=0,spawns={[[{0,-2088.96,-2047.39,3.5},{0,-2088.96,-2047.39,3.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=663,kind="quest",names={enUS="Land Ho!"},flags=0,spawns={[[{0,-2117.71,-2010.82,6.3},{0,-2086.35,-2028.79,3.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=664,kind="quest",names={enUS="Drowned Sorrows"},flags=0,spawns={[[{0,-2072.44,-2090.78,9.27},{0,-2072.44,-2090.78,9.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=665,kind="quest",names={enUS="Sunken Treasure"},flags=0,spawns={[[{0,-2066.46,-2085.97,9.08},{0,-2064.04,-2085.47,9.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=666,kind="quest",names={enUS="Sunken Treasure"},flags=0,spawns={[[{0,-2064.04,-2085.47,9.16},{0,-2064.04,-2085.47,9.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=667,kind="quest",names={enUS="Death From Below"},flags=0,spawns={[[{0,-2086.35,-2028.79,3.19},{0,-2086.35,-2028.79,3.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=668,kind="quest",names={enUS="Sunken Treasure"},flags=0,spawns={[[{0,-2064.04,-2085.47,9.16},{0,-2086.35,-2028.79,3.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=669,kind="quest",names={enUS="Sunken Treasure"},flags=0,spawns={[[{0,-2086.35,-2028.79,3.19},{0,-14444.8,486.81,28.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=670,kind="quest",names={enUS="Sunken Treasure"},flags=0,spawns={[[{0,-14444.8,486.81,28.81},{0,-2086.35,-2028.79,3.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=671,kind="quest",names={enUS="Foul Magics"},flags=0,spawns={[[{0,-1004.31,-3556.5,57.27},{0,-1004.31,-3556.5,57.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=672,kind="quest",names={enUS="Raising Spirits"},flags=0,spawns={[[{0,-1004.31,-3556.5,57.27},{0,-1004.31,-3556.5,57.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=673,kind="quest",names={enUS="Foul Magics"},flags=0,spawns={[[{0,-1004.31,-3556.5,57.27},{0,-1004.31,-3556.5,57.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=674,kind="quest",names={enUS="Raising Spirits"},flags=0,spawns={[[{0,-1004.31,-3556.5,57.27},{0,-947.56,-3481.63,51.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=675,kind="quest",names={enUS="Raising Spirits"},flags=0,spawns={[[{0,-947.56,-3481.63,51.41},{0,-1004.31,-3556.5,57.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=676,kind="quest",names={enUS="The Hammer May Fall"},flags=0,spawns={[[{0,-17.59,-913.06,55.95},{0,-947.49,-3539.4,71.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=677,kind="quest",names={enUS="Call to Arms"},flags=0,spawns={[[{0,-947.49,-3539.4,71.01},{0,-947.49,-3539.4,71.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=678,kind="quest",names={enUS="Call to Arms"},flags=0,spawns={[[{0,-947.49,-3539.4,71.01},{0,-947.49,-3539.4,71.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=679,kind="quest",names={enUS="Call to Arms"},flags=0,spawns={[[{0,-947.49,-3539.4,71.01},{0,-947.49,-3539.4,71.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=680,kind="quest",names={enUS="The Real Threat"},flags=0,spawns={[[{0,-926.98,-3532.09,71.07},{0,-926.98,-3532.09,71.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=681,kind="quest",names={enUS="Northfold Manor"},flags=0,spawns={[[{0,-1274.69,-2516.63,21.48},{0,-1274.69,-2516.63,21.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=682,kind="quest",names={enUS="Stromgarde Badges"},flags=0,spawns={[[{0,-1274.69,-2516.63,21.48},{0,-1274.69,-2516.63,21.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=683,kind="quest",names={enUS="Sara Balloo's Plea"},flags=0,spawns={[[{0,-4924.32,-1215.65,502.59},{0,-4865.73,-1022.67,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=684,kind="quest",names={enUS="Wanted!  Marez Cowl"},flags=0,spawns={[[{0,-1274.69,-2516.63,21.48},{0,-1279.63,-2524.15,22.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=685,kind="quest",names={enUS="Wanted!  Otto and Falconcrest"},flags=0,spawns={[[{0,-1274.69,-2516.63,21.48},{0,-1279.63,-2524.15,22.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=686,kind="quest",names={enUS="A King's Tribute"},flags=0,spawns={[[{0,-4865.73,-1022.67,505.8},{0,-5033.81,-1022.23,508.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=687,kind="quest",names={enUS="Theldurin the Lost"},flags=0,spawns={[[{0,-4598.87,-1115.45,505.02},{0,-988.72,-3550.14,56.78},{0,-7164.42,-3357.41,244.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=688,kind="quest",names={enUS="Myzrael's Allies"},flags=0,spawns={[[{0,-988.72,-3550.14,56.78},{0,-1527.51,-2165.45,17.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=689,kind="quest",names={enUS="A King's Tribute"},flags=2,spawns={[[{0,-5033.81,-1022.23,508.88},{0,-5033.81,-1022.23,508.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=690,kind="quest",names={enUS="Malin's Request"},flags=0,spawns={[[{0,-9008.98,845.35,105.92},{0,-1261.6,-2546.09,21.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=691,kind="quest",names={enUS="Worth Its Weight in Gold"},flags=0,spawns={[[{0,-1279.41,-2529.77,21.51},{0,-1279.41,-2529.77,21.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=692,kind="quest",names={enUS="The Lost Fragments"},flags=0,spawns={[[{0,-7164.42,-3357.41,244.93},{0,-7164.42,-3357.41,244.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=693,kind="quest",names={enUS="Wand over Fist"},flags=0,spawns={[[{0,-1261.6,-2546.09,21.71},{0,-1261.6,-2546.09,21.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=694,kind="quest",names={enUS="Trelane's Defenses"},flags=0,spawns={[[{0,-1261.6,-2546.09,21.71},{0,-1279.41,-2529.77,21.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=695,kind="quest",names={enUS="An Apprentice's Enchantment"},flags=0,spawns={[[{0,-1279.41,-2529.77,21.51},{0,-1261.6,-2546.09,21.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=696,kind="quest",names={enUS="Attack on the Tower"},flags=0,spawns={[[{0,-1261.6,-2546.09,21.71},{0,-1261.6,-2546.09,21.71}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=697,kind="quest",names={enUS="Malin's Request"},flags=0,spawns={[[{0,-1261.6,-2546.09,21.71},{0,-9008.98,845.35,105.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=698,kind="quest",names={enUS="Lack of Surplus"},flags=0,spawns={[[{0,-10495.7,-3248.14,21.11},{0,-10859.0,-4088.09,22.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=699,kind="quest",names={enUS="Lack of Surplus"},flags=0,spawns={[[{0,-10859.0,-4088.09,22.31},{0,-10859.0,-4088.09,22.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=700,kind="quest",names={enUS="A King's Tribute"},flags=0,spawns={[[{0,-5033.81,-1022.23,508.88},{0,-4865.73,-1022.67,505.8}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=701,kind="quest",names={enUS="Guile of the Raptor"},flags=0,spawns={[[{0,-1004.31,-3556.5,57.27},{0,-1004.31,-3556.5,57.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=702,kind="quest",names={enUS="Guile of the Raptor"},flags=2,spawns={[[{0,-1004.31,-3556.5,57.27},{0,-947.56,-3481.63,51.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=703,kind="quest",names={enUS="Barbecued Buzzard Wings"},flags=0,spawns={[[{0,-6767.33,-3133.6,240.68},{0,-6767.33,-3133.6,240.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=704,kind="quest",names={enUS="Agmond's Fate"},flags=0,spawns={[[{0,-5694.65,-3812.45,321.7},{0,-5694.65,-3812.45,321.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=705,kind="quest",names={enUS="Pearl Diving"},flags=0,spawns={[[{0,-6767.33,-3133.6,240.68},{0,-6767.33,-3133.6,240.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=706,kind="quest",names={enUS="Fiery Blaze Enchantments"},flags=0,spawns={[[{0,-6607.66,-3417.49,279.39},{0,-6607.66,-3417.49,279.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=707,kind="quest",names={enUS="Ironband Wants You!"},flags=0,spawns={[[{0,-4631.19,-1303.73,503.46},{0,-5694.65,-3812.45,321.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=708,kind="quest",names={enUS="The Black Box"},flags=1,spawns={[[{0,-5065.23,-1288.6,502.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=709,kind="quest",names={enUS="Solution to Doom"},flags=0,spawns={[[{0,-7164.42,-3357.41,244.93},{0,-7164.42,-3357.41,244.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=710,kind="quest",names={enUS="Study of the Elements: Rock"},flags=0,spawns={[[{0,-6633.66,-2724.62,243.43},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=711,kind="quest",names={enUS="Study of the Elements: Rock"},flags=0,spawns={[[{0,-6633.66,-2724.62,243.43},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=712,kind="quest",names={enUS="Study of the Elements: Rock"},flags=0,spawns={[[{0,-6633.66,-2724.62,243.43},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=713,kind="quest",names={enUS="Coolant Heads Prevail"},flags=0,spawns={[[{0,-6633.66,-2724.62,243.43},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=714,kind="quest",names={enUS="Gyro... What?"},flags=0,spawns={[[{0,-6633.66,-2724.62,243.43},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=715,kind="quest",names={enUS="Liquid Stone"},flags=0,spawns={[[{0,-6623.19,-2721.47,244.68},{0,-6623.19,-2721.47,244.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=716,kind="quest",names={enUS="Stone Is Better than Cloth"},flags=0,spawns={[[{0,-6623.19,-2721.47,244.68},{0,-6623.19,-2721.47,244.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=717,kind="quest",names={enUS="Tremors of the Earth"},flags=0,spawns={[[{0,-6789.41,-3619.82,244.22},{0,-6789.41,-3619.82,244.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=718,kind="quest",names={enUS="Mirages"},flags=0,spawns={[[{0,-6607.66,-3417.49,279.39},{0,-6607.66,-3417.49,279.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=719,kind="quest",names={enUS="A Dwarf and His Tools"},flags=0,spawns={[[{0,-6609.19,-3408.01,279.19},{0,-6609.19,-3408.01,279.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=720,kind="quest",names={enUS="A Sign of Hope"},flags=0,spawns={[[{0,-6609.19,-3408.01,279.19},{0,-6452.43,-3398.21,241.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=721,kind="quest",names={enUS="A Sign of Hope"},flags=0,spawns={[[{0,-6609.19,-3408.01,279.19},{0,-6065.44,-3022.03,230.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=722,kind="quest",names={enUS="Amulet of Secrets"},flags=0,spawns={[[{0,-6065.44,-3022.03,230.35},{0,-6065.44,-3022.03,230.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=723,kind="quest",names={enUS="Prospect of Faith"},flags=0,spawns={[[{0,-6065.44,-3022.03,230.35},{0,-6609.19,-3408.01,279.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=724,kind="quest",names={enUS="Prospect of Faith"},flags=0,spawns={[[{0,-6609.19,-3408.01,279.19},{0,-4631.63,-1326.66,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=725,kind="quest",names={enUS="Passing Word of a Threat"},flags=0,spawns={[[{0,-4631.63,-1326.66,503.46},{0,-4620.49,-1325.07,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=726,kind="quest",names={enUS="Passing Word of a Threat"},flags=0,spawns={[[{0,-4620.49,-1325.07,503.46},{0,-4631.63,-1326.66,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=727,kind="quest",names={enUS="To Ironforge for Yagyin's Digest"},flags=0,spawns={[[{0,-7164.42,-3357.41,244.93},{0,-4598.87,-1115.45,505.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=728,kind="quest",names={enUS="To the Undercity for Yagyin's Digest"},flags=0,spawns={[[{0,-7164.42,-3357.41,244.93},{0,1529.36,357.61,-61.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=729,kind="quest",names={enUS="The Absent Minded Prospector"},flags=0,spawns={[[{1,6506.35,489.3,6.82},{1,4678.63,601.61,18.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=730,kind="quest",names={enUS="Trouble In Darkshore?"},flags=0,spawns={[[{1,9641.92,2607.69,1337.38},{1,6506.35,489.3,6.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=731,kind="quest",names={enUS="The Absent Minded Prospector"},flags=0,spawns={[[{1,4678.63,601.61,18.5},{1,6506.35,489.3,6.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=732,kind="quest",names={enUS="Tremors of the Earth"},flags=0,spawns={[[{0,-6789.41,-3619.82,244.22},{0,-6789.41,-3619.82,244.22}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=733,kind="quest",names={enUS="Scrounging"},flags=0,spawns={[[{0,-6607.66,-3417.49,279.39},{0,-6607.66,-3417.49,279.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=734,kind="quest",names={enUS="This Is Going to Be Hard"},flags=0,spawns={[[{0,-6633.66,-2724.62,243.43},{0,-6623.19,-2721.47,244.68}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=735,kind="quest",names={enUS="The Star, the Hand and the Heart"},flags=0,spawns={[[{0,-4598.87,-1115.45,505.02},{0,-4598.87,-1115.45,505.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=736,kind="quest",names={enUS="The Star, the Hand and the Heart"},flags=0,spawns={[[{0,1529.36,357.61,-61.42},{0,1529.36,357.61,-61.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=737,kind="quest",names={enUS="Forbidden Knowledge"},flags=0,spawns={[[{0,-4598.87,-1115.45,505.02},{0,1529.36,357.61,-61.42},{0,-7164.42,-3357.41,244.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=738,kind="quest",names={enUS="Find Agmond"},flags=0,spawns={[[{0,-5694.65,-3812.45,321.7},{0,-6924.42,-3345.08,243.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=739,kind="quest",names={enUS="Murdaloc"},flags=0,spawns={[[{0,-5694.65,-3812.45,321.7},{0,-6924.42,-3345.08,243.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=741,kind="quest",names={enUS="The Absent Minded Prospector"},flags=0,spawns={[[{1,6506.35,489.3,6.82},{1,9641.92,2607.69,1337.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=742,kind="quest",names={enUS="The Ashenvale Hunt"},flags=0,spawns={[[{1,-1258.88,53.96,126.97},{1,2310.52,-2554.7,101.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=743,kind="quest",names={enUS="Dangers of the Windfury"},flags=0,spawns={[[{1,-2397.07,-384.83,-2.19},{1,-2397.07,-384.83,-2.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=744,kind="quest",names={enUS="Preparation for Ceremony"},flags=0,spawns={[[{1,-1264.5,122.62,131.25},{1,-1264.5,122.62,131.25}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=745,kind="quest",names={enUS="Sharing the Land"},flags=0,spawns={[[{1,-2333.54,-393.07,-7.93},{1,-2333.54,-393.07,-7.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=746,kind="quest",names={enUS="Dwarven Digging"},flags=0,spawns={[[{1,-2333.54,-393.07,-7.93},{1,-2333.54,-393.07,-7.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=747,kind="quest",names={enUS="The Hunt Begins"},flags=0,spawns={[[{1,-2912.7,-257.54,53.02},{1,-2912.7,-257.54,53.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=748,kind="quest",names={enUS="Poison Water"},flags=2,spawns={[[{1,-2341.4,-445.45,-6.42},{1,-2341.4,-445.45,-6.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=749,kind="quest",names={enUS="The Ravaged Caravan"},flags=0,spawns={[[{1,-2369.55,-890.68,-9.3},{1,-1922.88,-712.92,3.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=750,kind="quest",names={enUS="The Hunt Continues"},flags=0,spawns={[[{1,-2912.7,-257.54,53.02},{1,-2912.7,-257.54,53.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=751,kind="quest",names={enUS="The Ravaged Caravan"},flags=0,spawns={[[{1,-2369.55,-890.68,-9.3},{1,-1922.88,-712.92,3.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=752,kind="quest",names={enUS="A Humble Task"},flags=0,spawns={[[{1,-2877.95,-221.83,54.9},{1,-3052.54,-522.5,27.01}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=753,kind="quest",names={enUS="A Humble Task"},flags=0,spawns={[[{1,-3052.54,-522.5,27.01},{1,-2877.95,-221.83,54.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=754,kind="quest",names={enUS="Winterhoof Cleansing"},flags=0,spawns={[[{1,-2341.4,-445.45,-6.42},{1,-2341.4,-445.45,-6.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=755,kind="quest",names={enUS="Rites of the Earthmother"},flags=0,spawns={[[{1,-2877.95,-221.83,54.9},{1,-3430.31,-139.28,103.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=756,kind="quest",names={enUS="Thunderhorn Totem"},flags=2,spawns={[[{1,-2341.4,-445.45,-6.42},{1,-2341.4,-445.45,-6.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=757,kind="quest",names={enUS="Rite of Strength"},flags=0,spawns={[[{1,-3430.31,-139.28,103.16},{1,-2877.95,-221.83,54.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=758,kind="quest",names={enUS="Thunderhorn Cleansing"},flags=0,spawns={[[{1,-2341.4,-445.45,-6.42},{1,-2341.4,-445.45,-6.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=759,kind="quest",names={enUS="Wildmane Totem"},flags=2,spawns={[[{1,-2341.4,-445.45,-6.42},{1,-2341.4,-445.45,-6.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=760,kind="quest",names={enUS="Wildmane Cleansing"},flags=0,spawns={[[{1,-2341.4,-445.45,-6.42},{1,-2341.4,-445.45,-6.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=761,kind="quest",names={enUS="Swoop Hunting"},flags=0,spawns={[[{1,-2304.79,-454.81,-5.36},{1,-2304.79,-454.81,-5.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=762,kind="quest",names={enUS="An Ambassador of Evil"},flags=0,spawns={[[{0,-4631.63,-1326.66,503.46},{0,-4620.49,-1325.07,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=763,kind="quest",names={enUS="Rites of the Earthmother"},flags=0,spawns={[[{1,-2877.95,-221.83,54.9},{1,-2333.54,-393.07,-7.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=764,kind="quest",names={enUS="The Venture Co."},flags=0,spawns={[[{1,-2369.55,-890.68,-9.3},{1,-2369.55,-890.68,-9.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=765,kind="quest",names={enUS="Supervisor Fizsprocket"},flags=0,spawns={[[{1,-2369.55,-890.68,-9.3},{1,-2369.55,-890.68,-9.3}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=766,kind="quest",names={enUS="Mazzranache"},flags=0,spawns={[[{1,-2227.54,-365.72,-9.28},{1,-2227.54,-365.72,-9.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=767,kind="quest",names={enUS="Rite of Vision"},flags=0,spawns={[[{1,-2333.54,-393.07,-7.93},{1,-2243.48,-405.84,-9.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=768,kind="quest",names={enUS="Gathering Leather"},flags=0,spawns={[[{1,-1161.03,53.35,145.88},{1,-1161.03,53.35,145.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=769,kind="quest",names={enUS="Kodo Hide Bag"},flags=0,spawns={[[{1,-1161.03,53.35,145.88},{1,-1161.03,53.35,145.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=770,kind="quest",names={enUS="The Demon Scarred Cloak"},flags=1,spawns={[[{1,-2335.79,-354.02,-8.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=771,kind="quest",names={enUS="Rite of Vision"},flags=0,spawns={[[{1,-2243.48,-405.84,-9.34},{1,-2243.48,-405.84,-9.34}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=772,kind="quest",names={enUS="Rite of Vision"},flags=0,spawns={[[{1,-2243.48,-405.84,-9.34},{1,-1508.91,367.21,62.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=773,kind="quest",names={enUS="Rite of Wisdom"},flags=0,spawns={[[{1,-1508.91,367.21,62.82},{1,-992.73,-1109.12,44.5}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=775,kind="quest",names={enUS="Journey into Thunder Bluff"},flags=0,spawns={[[{1,-992.73,-1109.12,44.5},{1,-1209.64,-112.7,163.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=776,kind="quest",names={enUS="Rites of the Earthmother"},flags=0,spawns={[[{1,-1209.64,-112.7,163.88},{1,-1209.64,-112.7,163.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=777,kind="quest",names={enUS="This Is Going to Be Hard"},flags=0,spawns={[[{0,-6623.19,-2721.47,244.68},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=778,kind="quest",names={enUS="This Is Going to Be Hard"},flags=0,spawns={[[{0,-6633.66,-2724.62,243.43},{0,-6633.66,-2724.62,243.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=779,kind="quest",names={enUS="Seal of the Earth"},flags=0,spawns={[[{0,-6717.8,-4106.92,263.89},{0,-6717.8,-4106.92,263.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=780,kind="quest",names={enUS="The Battleboars"},flags=0,spawns={[[{1,-2912.7,-257.54,53.02},{1,-2912.7,-257.54,53.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=781,kind="quest",names={enUS="Attack on Camp Narache"},flags=1,spawns={[[{1,-2877.95,-221.83,54.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=782,kind="quest",names={enUS="Broken Alliances"},flags=0,spawns={[[{0,-6645.85,-2151.67,245.43},{0,-6645.85,-2151.67,245.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=783,kind="quest",names={enUS="A Threat Within"},flags=0,spawns={[[{0,-8933.54,-136.52,83.45},{0,-8902.59,-162.61,82.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=784,kind="quest",names={enUS="Vanquish the Betrayers"},flags=0,spawns={[[{1,274.99,-4709.3,17.57},{1,274.99,-4709.3,17.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=786,kind="quest",names={enUS="Thwarting Kolkar Aggression"},flags=0,spawns={[[{1,-774.77,-4830.36,19.83},{1,-774.77,-4830.36,19.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=787,kind="quest",names={enUS="The New Horde"},flags=0,spawns={[[{1,1905.75,-4161.37,41.0},{1,-600.13,-4186.19,41.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=788,kind="quest",names={enUS="Cutting Teeth"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-600.13,-4186.19,41.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=789,kind="quest",names={enUS="Sting of the Scorpid"},flags=0,spawns={[[{1,-600.13,-4186.19,41.27},{1,-600.13,-4186.19,41.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=790,kind="quest",names={enUS="Sarkoth"},flags=0,spawns={[[{1,-397.76,-4108.99,50.29},{1,-397.76,-4108.99,50.29}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=791,kind="quest",names={enUS="Carry Your Weight"},flags=0,spawns={[[{1,384.74,-4600.13,76.17},{1,384.74,-4600.13,76.17}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=792,kind="quest",names={enUS="Vile Familiars"},flags=0,spawns={[[{1,-629.05,-4228.06,38.23},{1,-629.05,-4228.06,38.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=793,kind="quest",names={enUS="Broken Alliances"},flags=0,spawns={[[{0,-6645.85,-2151.67,245.43},{0,-6645.85,-2151.67,245.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=794,kind="quest",names={enUS="Burning Blade Medallion"},flags=0,spawns={[[{1,-629.05,-4228.06,38.23},{1,-629.05,-4228.06,38.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=795,kind="quest",names={enUS="Seal of the Earth"},flags=0,spawns={[[{0,-6717.8,-4106.92,263.89},{0,-6717.8,-4106.92,263.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=804,kind="quest",names={enUS="Sarkoth"},flags=0,spawns={[[{1,-397.76,-4108.99,50.29},{1,-600.13,-4186.19,41.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=805,kind="quest",names={enUS="Report to Sen'jin Village"},flags=0,spawns={[[{1,-629.05,-4228.06,38.23},{1,-825.64,-4920.76,19.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=806,kind="quest",names={enUS="Dark Storms"},flags=0,spawns={[[{1,287.26,-4724.88,13.21},{1,287.26,-4724.88,13.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=808,kind="quest",names={enUS="Minshina's Skull"},flags=0,spawns={[[{1,-825.64,-4920.76,19.74},{1,-825.64,-4920.76,19.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=809,kind="quest",names={enUS="Ak'Zeloth"},flags=0,spawns={[[{1,1800.66,-4374.51,-17.35},{1,256.26,-3693.95,26.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=812,kind="quest",names={enUS="Need for a Cure"},flags=0,spawns={[[{1,1152.64,-4159.0,20.24},{1,1152.64,-4159.0,20.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=813,kind="quest",names={enUS="Finding the Antidote"},flags=0,spawns={[[{1,1772.72,-4343.18,-7.82},{1,1772.72,-4343.18,-7.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=815,kind="quest",names={enUS="Break a Few Eggs"},flags=0,spawns={[[{1,312.1,-4664.95,16.43},{1,312.1,-4664.95,16.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=816,kind="quest",names={enUS="Lost But Not Forgotten"},flags=0,spawns={[[{1,742.38,-4241.65,18.76},{1,742.38,-4241.65,18.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=817,kind="quest",names={enUS="Practical Prey"},flags=0,spawns={[[{1,-797.52,-4921.17,22.96},{1,-797.52,-4921.17,22.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=818,kind="quest",names={enUS="A Solvent Spirit"},flags=0,spawns={[[{1,-813.99,-4920.57,19.43},{1,-813.99,-4920.57,19.43}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=819,kind="quest",names={enUS="Chen's Empty Keg"},flags=1,spawns={[[{1,-981.24,-3686.49,9.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=821,kind="quest",names={enUS="Chen's Empty Keg"},flags=0,spawns={[[{1,-981.24,-3686.49,9.51},{1,-981.24,-3686.49,9.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=822,kind="quest",names={enUS="Chen's Empty Keg"},flags=0,spawns={[[{1,-981.24,-3686.49,9.51},{1,-981.24,-3686.49,9.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=823,kind="quest",names={enUS="Report to Orgnil"},flags=0,spawns={[[{1,-825.64,-4920.76,19.74},{1,287.26,-4724.88,13.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=824,kind="quest",names={enUS="Je'neu of the Earthen Ring"},flags=0,spawns={[[{1,2366.48,-2548.22,103.27},{1,3355.07,1033.14,6.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=825,kind="quest",names={enUS="From The Wreckage...."},flags=0,spawns={[[{1,274.99,-4709.3,17.57},{1,274.99,-4709.3,17.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=826,kind="quest",names={enUS="Zalazane"},flags=0,spawns={[[{1,-825.64,-4920.76,19.74},{1,-825.64,-4920.76,19.74}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=827,kind="quest",names={enUS="Skull Rock"},flags=0,spawns={[[{1,1102.09,-4945.36,15.69},{1,1102.09,-4945.36,15.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=828,kind="quest",names={enUS="Margoz"},flags=0,spawns={[[{1,287.26,-4724.88,13.21},{1,1102.09,-4945.36,15.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=829,kind="quest",names={enUS="Neeru Fireblade"},flags=0,spawns={[[{1,1102.09,-4945.36,15.69},{1,1800.66,-4374.51,-17.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=830,kind="quest",names={enUS="The Admiral's Orders"},flags=1,spawns={[[{1,274.99,-4709.3,17.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=831,kind="quest",names={enUS="The Admiral's Orders"},flags=0,spawns={[[{1,274.99,-4709.3,17.57},{1,1939.49,-4133.59,40.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=832,kind="quest",names={enUS="Burning Shadows"},flags=1,spawns={[[{1,1800.66,-4374.51,-17.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=833,kind="quest",names={enUS="A Sacred Burial"},flags=0,spawns={[[{1,-1150.41,-1027.37,3.58},{1,-1150.41,-1027.37,3.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=834,kind="quest",names={enUS="Winds in the Desert"},flags=0,spawns={[[{1,999.76,-4414.4,14.47},{1,999.76,-4414.4,14.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=835,kind="quest",names={enUS="Securing the Lines"},flags=0,spawns={[[{1,999.76,-4414.4,14.47},{1,999.76,-4414.4,14.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=836,kind="quest",names={enUS="Rescue OOX-09/HL!"},flags=0,spawns={[[{0,500.16,-3475.07,116.51},{0,-14417.0,411.29,22.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=837,kind="quest",names={enUS="Encroachment"},flags=0,spawns={[[{1,274.99,-4709.3,17.57},{1,274.99,-4709.3,17.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=838,kind="quest",names={enUS="Scholomance"},flags=0,spawns={[[{0,1760.79,-723.18,59.98},{0,1751.82,-729.99,60.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=840,kind="quest",names={enUS="Conscript of the Horde"},flags=0,spawns={[[{1,271.81,-4650.83,11.79},{1,303.43,-3686.16,27.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=841,kind="quest",names={enUS="Another Power Source?"},flags=0,spawns={[[{1,-7186.64,-3838.6,8.75},{1,-7186.64,-3838.6,8.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=842,kind="quest",names={enUS="Crossroads Conscription"},flags=0,spawns={[[{1,303.43,-3686.16,27.15},{1,-482.48,-2670.19,97.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=843,kind="quest",names={enUS="Gann's Reclamation"},flags=0,spawns={[[{1,-3589.96,-2027.71,91.79},{1,-3589.96,-2027.71,91.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=844,kind="quest",names={enUS="Plainstrider Menace"},flags=0,spawns={[[{1,-482.48,-2670.19,97.52},{1,-482.48,-2670.19,97.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=845,kind="quest",names={enUS="The Zhevra"},flags=0,spawns={[[{1,-482.48,-2670.19,97.52},{1,-482.48,-2670.19,97.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=846,kind="quest",names={enUS="Revenge of Gann"},flags=0,spawns={[[{1,-3589.96,-2027.71,91.79},{1,-3589.96,-2027.71,91.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=847,kind="quest",names={enUS="Guile of the Raptor"},flags=0,spawns={[[{0,-947.56,-3481.63,51.41},{0,-1004.31,-3556.5,57.27}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=848,kind="quest",names={enUS="Fungal Spores"},flags=2,spawns={[[{1,-424.54,-2589.88,95.91},{1,-424.54,-2589.88,95.91}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=849,kind="quest",names={enUS="Revenge of Gann"},flags=0,spawns={[[{1,-3589.96,-2027.71,91.79},{1,-3589.96,-2027.71,91.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=850,kind="quest",names={enUS="Kolkar Leaders"},flags=0,spawns={[[{1,-307.14,-1971.95,96.48},{1,-307.14,-1971.95,96.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=851,kind="quest",names={enUS="Verog the Dervish"},flags=0,spawns={[[{1,-307.14,-1971.95,96.48},{1,-307.14,-1971.95,96.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=852,kind="quest",names={enUS="Hezrul Bloodmark"},flags=0,spawns={[[{1,-307.14,-1971.95,96.48},{1,-307.14,-1971.95,96.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=853,kind="quest",names={enUS="Apothecary Zamah"},flags=0,spawns={[[{1,-424.54,-2589.88,95.91},{1,-995.38,278.55,111.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=854,kind="quest",names={enUS="Journey to the Crossroads"},flags=0,spawns={[[{1,-2347.39,-1925.27,95.87},{1,-473.2,-2595.7,103.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=855,kind="quest",names={enUS="Centaur Bracers"},flags=0,spawns={[[{1,-307.14,-1971.95,96.48},{1,-307.14,-1971.95,96.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=857,kind="quest",names={enUS="The Tear of the Moons"},flags=0,spawns={[[{1,-4218.66,-2339.58,91.73},{1,-4218.66,-2339.58,91.73}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=858,kind="quest",names={enUS="Ignition"},flags=0,spawns={[[{1,1109.15,-3104.11,82.41},{1,1109.15,-3104.11,82.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=860,kind="quest",names={enUS="Sergra Darkthorn"},flags=0,spawns={[[{1,-1413.06,-125.63,159.02},{1,-482.48,-2670.19,97.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=861,kind="quest",names={enUS="The Hunter's Way"},flags=0,spawns={[[{1,-2335.79,-354.02,-8.7},{1,-1413.06,-125.63,159.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=862,kind="quest",names={enUS="Dig Rat Stew"},flags=0,spawns={[[{1,-534.98,-2982.22,93.08},{1,-534.98,-2982.22,93.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=863,kind="quest",names={enUS="The Escape"},flags=0,spawns={[[{1,1109.15,-3104.11,82.41},{1,-902.04,-3759.4,11.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=864,kind="quest",names={enUS="Return to Apothecary Zinge"},flags=0,spawns={[[{1,-7186.64,-3838.6,8.75},{0,1442.86,392.13,-84.9}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=865,kind="quest",names={enUS="Raptor Horns"},flags=0,spawns={[[{1,-928.98,-3697.23,8.07},{1,-928.98,-3697.23,8.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=866,kind="quest",names={enUS="Root Samples"},flags=0,spawns={[[{1,-928.98,-3697.23,8.07},{1,-928.98,-3697.23,8.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=867,kind="quest",names={enUS="Harpy Raiders"},flags=0,spawns={[[{1,-474.89,-2607.74,127.89},{1,-474.89,-2607.74,127.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=868,kind="quest",names={enUS="Egg Hunt"},flags=0,spawns={[[{1,-389.28,-2552.14,98.99},{1,-389.28,-2552.14,98.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=869,kind="quest",names={enUS="Raptor Thieves"},flags=0,spawns={[[{1,-435.95,-2639.21,96.36},{1,-435.95,-2639.21,96.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=870,kind="quest",names={enUS="The Forgotten Pools"},flags=0,spawns={[[{1,-544.99,-2672.77,95.87},{1,-544.99,-2672.77,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=871,kind="quest",names={enUS="Disrupt the Attacks"},flags=0,spawns={[[{1,-473.2,-2595.7,103.81},{1,-473.2,-2595.7,103.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=872,kind="quest",names={enUS="The Disruption Ends"},flags=0,spawns={[[{1,-473.2,-2595.7,103.81},{1,-473.2,-2595.7,103.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=873,kind="quest",names={enUS="Isha Awak"},flags=0,spawns={[[{1,-1350.74,-4048.38,6.24},{1,-1350.74,-4048.38,6.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=874,kind="quest",names={enUS="Mahren Skyseer"},flags=0,spawns={[[{1,-2382.81,-1922.69,95.87},{1,-1350.74,-4048.38,6.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=875,kind="quest",names={enUS="Harpy Lieutenants"},flags=0,spawns={[[{1,-474.89,-2607.74,127.89},{1,-474.89,-2607.74,127.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=876,kind="quest",names={enUS="Serena Bloodfeather"},flags=0,spawns={[[{1,-474.89,-2607.74,127.89},{1,-474.89,-2607.74,127.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=877,kind="quest",names={enUS="The Stagnant Oasis"},flags=0,spawns={[[{1,-544.99,-2672.77,95.87},{1,-544.99,-2672.77,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=878,kind="quest",names={enUS="Tribes at War"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=879,kind="quest",names={enUS="Betrayal from Within"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=880,kind="quest",names={enUS="Altered Beings"},flags=0,spawns={[[{1,-544.99,-2672.77,95.87},{1,-544.99,-2672.77,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=881,kind="quest",names={enUS="Echeyakee"},flags=0,spawns={[[{1,-482.48,-2670.19,97.52},{1,-482.48,-2670.19,97.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=882,kind="quest",names={enUS="Ishamuhale"},flags=0,spawns={[[{1,-2382.81,-1922.69,95.87},{1,-2382.81,-1922.69,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=883,kind="quest",names={enUS="Lakota'mani"},flags=1,spawns={[[{1,-2382.81,-1922.69,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=884,kind="quest",names={enUS="Owatanka"},flags=1,spawns={[[{1,-2382.81,-1922.69,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=885,kind="quest",names={enUS="Washte Pawne"},flags=1,spawns={[[{1,-2382.81,-1922.69,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=886,kind="quest",names={enUS="The Barrens Oases"},flags=0,spawns={[[{1,-1048.74,-303.95,159.11},{1,-544.99,-2672.77,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=887,kind="quest",names={enUS="Southsea Freebooters"},flags=0,spawns={[[{1,-835.56,-3728.66,26.37},{1,-835.56,-3728.66,26.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=888,kind="quest",names={enUS="Stolen Booty"},flags=0,spawns={[[{1,-835.56,-3728.66,26.37},{1,-835.56,-3728.66,26.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=889,kind="quest",names={enUS="Spirit of the Wind"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-2391.57,-1891.09,95.79}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=890,kind="quest",names={enUS="The Missing Shipment"},flags=0,spawns={[[{1,-835.56,-3728.66,26.37},{1,-985.6,-3796.71,5.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=891,kind="quest",names={enUS="The Guns of Northwatch"},flags=0,spawns={[[{1,-1024.59,-3688.91,23.2},{1,-1024.59,-3688.91,23.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=892,kind="quest",names={enUS="The Missing Shipment"},flags=0,spawns={[[{1,-985.6,-3796.71,5.21},{1,-835.56,-3728.66,26.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=893,kind="quest",names={enUS="Weapons of Choice"},flags=0,spawns={[[{1,-2284.69,-1947.39,96.05},{1,-2284.69,-1947.39,96.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=894,kind="quest",names={enUS="Samophlange"},flags=0,spawns={[[{1,-902.04,-3759.4,11.61},{1,825.53,-2686.73,91.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=895,kind="quest",names={enUS="WANTED: Baron Longshore"},flags=0,spawns={[[{1,-835.56,-3728.66,26.37},{1,-918.82,-3719.89,10.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=896,kind="quest",names={enUS="Miner's Fortune"},flags=0,spawns={[[{1,-985.6,-3796.71,5.21},{1,-985.6,-3796.71,5.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=897,kind="quest",names={enUS="The Harvester"},flags=1,spawns={[[{1,-2382.81,-1922.69,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=898,kind="quest",names={enUS="Free From the Hold"},flags=0,spawns={[[{1,-2100.96,-3656.17,61.8},{1,-1024.59,-3688.91,23.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=899,kind="quest",names={enUS="Consumed by Hatred"},flags=0,spawns={[[{1,-520.98,-2641.41,95.87},{1,-520.98,-2641.41,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=900,kind="quest",names={enUS="Samophlange"},flags=0,spawns={[[{1,825.53,-2686.73,91.61},{1,825.53,-2686.73,91.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=901,kind="quest",names={enUS="Samophlange"},flags=0,spawns={[[{1,825.53,-2686.73,91.61},{1,825.53,-2686.73,91.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=902,kind="quest",names={enUS="Samophlange"},flags=0,spawns={[[{1,-902.04,-3759.4,11.61},{1,825.53,-2686.73,91.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=903,kind="quest",names={enUS="Prowlers of the Barrens"},flags=0,spawns={[[{1,-482.48,-2670.19,97.52},{1,-482.48,-2670.19,97.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=905,kind="quest",names={enUS="The Angry Scytheclaws"},flags=0,spawns={[[{1,-482.48,-2670.19,97.52},{1,-482.48,-2670.19,97.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=906,kind="quest",names={enUS="Betrayal from Within"},flags=0,spawns={[[{1,-2391.57,-1891.09,95.79},{1,-473.2,-2595.7,103.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=907,kind="quest",names={enUS="Enraged Thunder Lizards"},flags=0,spawns={[[{1,-2382.81,-1922.69,95.87},{1,-2382.81,-1922.69,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=913,kind="quest",names={enUS="Cry of the Thunderhawk"},flags=0,spawns={[[{1,-2382.81,-1922.69,95.87},{1,-2382.81,-1922.69,95.87}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=914,kind="quest",names={enUS="Leaders of the Fang"},flags=0,spawns={[[{1,-1069.95,-272.89,159.11},{1,-1069.95,-272.89,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=916,kind="quest",names={enUS="Webwood Venom"},flags=0,spawns={[[{1,10417.7,871.19,1319.49},{1,10417.7,871.19,1319.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=917,kind="quest",names={enUS="Webwood Egg"},flags=0,spawns={[[{1,10417.7,871.19,1319.49},{1,10417.7,871.19,1319.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=918,kind="quest",names={enUS="Timberling Seeds"},flags=0,spawns={[[{1,9506.92,713.77,1255.89},{1,9506.92,713.77,1255.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=919,kind="quest",names={enUS="Timberling Sprouts"},flags=0,spawns={[[{1,9506.92,713.77,1255.89},{1,9506.92,713.77,1255.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=920,kind="quest",names={enUS="Tenaron's Summons"},flags=0,spawns={[[{1,10417.7,871.19,1319.49},{1,10492.5,807.28,1397.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=921,kind="quest",names={enUS="Crown of the Earth"},flags=0,spawns={[[{1,10492.5,807.28,1397.35},{1,10492.5,807.28,1397.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=922,kind="quest",names={enUS="Rellian Greenspyre"},flags=0,spawns={[[{1,9506.92,713.77,1255.89},{1,10085.6,2534.25,1317.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=923,kind="quest",names={enUS="Tumors"},flags=0,spawns={[[{1,10085.6,2534.25,1317.64},{1,10085.6,2534.25,1317.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=924,kind="quest",names={enUS="The Demon Seed"},flags=0,spawns={[[{1,256.26,-3693.95,26.48},{1,256.26,-3693.95,26.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=926,kind="quest",names={enUS="Flawed Power Stone"},flags=0,spawns={[[{1,259.18,-3694.17,27.09},{1,258.92,-3694.56,27.05},{1,258.75,-3694.16,27.08},{1,259.18,-3694.17,27.09},{1,258.92,-3694.56,27.05},{1,258.75,-3694.16,27.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=927,kind="quest",names={enUS="The Moss-twined Heart"},flags=1,spawns={[[{1,9506.92,713.77,1255.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=928,kind="quest",names={enUS="Crown of the Earth"},flags=0,spawns={[[{1,10492.5,807.28,1397.35},{1,9736.91,956.06,1294.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=929,kind="quest",names={enUS="Crown of the Earth"},flags=0,spawns={[[{1,9736.91,956.06,1294.19},{1,9736.91,956.06,1294.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=930,kind="quest",names={enUS="The Glowing Fruit"},flags=0,spawns={[[{1,9506.92,713.77,1255.89},{1,9245.65,1644.85,1303.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=931,kind="quest",names={enUS="The Shimmering Frond"},flags=0,spawns={[[{1,9506.92,713.77,1255.89},{1,10855.3,2052.4,1327.59}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=932,kind="quest",names={enUS="Twisted Hatred"},flags=0,spawns={[[{1,9898.59,984.97,1354.89},{1,9898.59,984.97,1354.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=933,kind="quest",names={enUS="Crown of the Earth"},flags=0,spawns={[[{1,9736.91,956.06,1294.19},{1,9736.91,956.06,1294.19}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=935,kind="quest",names={enUS="Crown of the Earth"},flags=0,spawns={[[{1,9736.91,956.06,1294.19},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=936,kind="quest",names={enUS="Assisting Arch Druid Runetotem"},flags=0,spawns={[[{1,1633.99,-4439.37,15.52},{1,-1048.74,-303.95,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=937,kind="quest",names={enUS="The Enchanted Glade"},flags=0,spawns={[[{1,10665.1,1863.57,1324.51},{1,10665.1,1863.57,1324.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=938,kind="quest",names={enUS="Mist"},flags=0,spawns={[[{1,10758.4,2208.9,1331.64},{1,10665.1,1863.57,1324.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=939,kind="quest",names={enUS="Flute of Xavaric"},flags=1,spawns={[[{1,4008.81,-1310.94,254.58}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=940,kind="quest",names={enUS="Teldrassil"},flags=0,spawns={[[{1,10665.1,1863.57,1324.51},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=941,kind="quest",names={enUS="Planting the Heart"},flags=0,spawns={[[{1,9506.92,713.77,1255.89},{1,9502.27,720.54,1255.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=942,kind="quest",names={enUS="The Absent Minded Prospector"},flags=0,spawns={[[{1,9641.92,2607.69,1337.38},{0,-3813.62,-837.89,17.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=943,kind="quest",names={enUS="The Absent Minded Prospector"},flags=0,spawns={[[{0,-3813.62,-837.89,17.16},{0,-3813.62,-837.89,17.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=944,kind="quest",names={enUS="The Master's Glaive"},flags=0,spawns={[[{1,5002.01,88.82,52.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=945,kind="quest",names={enUS="Therylune's Escape"},flags=0,spawns={[[{1,4519.74,410.48,33.86},{1,2677.34,394.21,69.83}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=947,kind="quest",names={enUS="Cave Mushrooms"},flags=0,spawns={[[{1,6427.71,497.15,8.1},{1,6427.71,497.15,8.1}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=948,kind="quest",names={enUS="Onu"},flags=0,spawns={[[{1,6427.71,497.15,8.1},{1,5002.01,88.82,52.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=949,kind="quest",names={enUS="The Twilight Camp"},flags=0,spawns={[[{1,4575.75,417.03,34.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=950,kind="quest",names={enUS="Return to Onu"},flags=2,spawns={[[{1,5002.01,88.82,52.78},{1,4575.75,417.03,34.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=951,kind="quest",names={enUS="Mathystra Relics"},flags=0,spawns={[[{1,5002.01,88.82,52.78},{1,5002.01,88.82,52.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=952,kind="quest",names={enUS="Grove of the Ancients"},flags=0,spawns={[[{1,10173.0,2569.92,1366.96},{1,5002.01,88.82,52.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=953,kind="quest",names={enUS="The Fall of Ameth'Aran"},flags=0,spawns={[[{1,5725.03,301.93,21.04},{1,5725.03,301.93,21.04}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=954,kind="quest",names={enUS="Bashal'Aran"},flags=0,spawns={[[{1,6580.97,492.29,8.32},{1,6748.64,48.62,48.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=955,kind="quest",names={enUS="Bashal'Aran"},flags=0,spawns={[[{1,6748.64,48.62,48.72},{1,6748.64,48.62,48.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=956,kind="quest",names={enUS="Bashal'Aran"},flags=0,spawns={[[{1,6748.64,48.62,48.72},{1,6748.64,48.62,48.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=957,kind="quest",names={enUS="Bashal'Aran"},flags=0,spawns={[[{1,6748.64,48.62,48.72},{1,6748.64,48.62,48.72}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=958,kind="quest",names={enUS="Tools of the Highborne"},flags=0,spawns={[[{1,6580.97,492.29,8.32},{1,6580.97,492.29,8.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=959,kind="quest",names={enUS="Trouble at the Docks"},flags=0,spawns={[[{1,-928.34,-3769.83,6.39},{1,-928.34,-3769.83,6.39}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=960,kind="quest",names={enUS="Onu is meditating"},flags=2,spawns={[[{1,5002.01,88.82,52.78},{1,5002.01,88.82,52.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=961,kind="quest",names={enUS="Onu is meditating"},flags=2,spawns={[[{1,5002.01,88.82,52.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=962,kind="quest",names={enUS="Serpentbloom"},flags=0,spawns={[[{1,-995.38,278.55,111.99},{1,-995.38,278.55,111.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=963,kind="quest",names={enUS="For Love Eternal"},flags=0,spawns={[[{1,6424.76,600.45,9.65},{1,6424.76,600.45,9.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=964,kind="quest",names={enUS="Skeletal Fragments"},flags=0,spawns={[[{0,1751.82,-729.99,60.15},{0,1751.82,-729.99,60.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=965,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,6431.5,384.18,23.41},{1,7246.63,-658.97,34.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=966,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,7246.63,-658.97,34.62},{1,7246.63,-658.97,34.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=967,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,7246.63,-658.97,34.62},{1,3185.46,189.38,4.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=968,kind="quest",names={enUS="The Powers Below"},flags=1,spawns={[[{0,-4598.87,-1115.45,505.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=969,kind="quest",names={enUS="Luck Be With You"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=970,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,3185.46,189.38,4.75},{1,3185.46,189.38,4.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=971,kind="quest",names={enUS="Knowledge in the Deeps"},flags=0,spawns={[[{0,-4598.87,-1115.45,505.02},{0,-4598.87,-1115.45,505.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=972,kind="quest",names={enUS="Water Sapta"},flags=0,spawns={[[{1,-1345.12,-4047.61,5.88},{1,-1345.12,-4047.61,5.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=973,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,3185.46,189.38,4.75},{1,3185.46,189.38,4.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=974,kind="quest",names={enUS="Finding the Source"},flags=0,spawns={[[{1,-7210.81,-610.99,-269.08},{1,-7210.81,-610.99,-269.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=975,kind="quest",names={enUS="Cache of Mau'ari"},flags=0,spawns={[[{1,6720.53,-4712.91,721.98},{1,6720.53,-4712.91,721.98}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=976,kind="quest",names={enUS="Supplies to Auberdine"},flags=0,spawns={[[{1,3178.51,188.55,3.95},{1,3185.46,189.38,4.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=977,kind="quest",names={enUS="Are We There, Yeti?"},flags=0,spawns={[[{1,6752.67,-4639.33,721.84},{1,6752.67,-4639.33,721.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=978,kind="quest",names={enUS="Moontouched Wildkin"},flags=0,spawns={[[{1,8707.46,988.88,14.2},{1,8707.46,988.88,14.2}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=979,kind="quest",names={enUS="Find Ranshalla"},flags=0,spawns={[[{1,8707.46,988.88,14.2},{1,5717.89,-4794.96,778.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=980,kind="quest",names={enUS="The New Springs"},flags=0,spawns={[[{1,-7210.81,-610.99,-269.08},{1,6395.57,-2536.75,541.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=981,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,7246.63,-658.97,34.62},{1,3185.46,189.38,4.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=982,kind="quest",names={enUS="Deep Ocean, Vast Sea"},flags=0,spawns={[[{1,6535.77,445.55,7.13},{1,6535.77,445.55,7.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=983,kind="quest",names={enUS="Buzzbox 827"},flags=0,spawns={[[{1,6406.11,519.82,23.97},{1,6313.35,541.66,13.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=984,kind="quest",names={enUS="How Big a Threat?"},flags=0,spawns={[[{1,6434.59,362.81,14.02},{1,6434.59,362.81,14.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=985,kind="quest",names={enUS="How Big a Threat?"},flags=0,spawns={[[{1,6434.59,362.81,14.02},{1,6434.59,362.81,14.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=986,kind="quest",names={enUS="A Lost Master"},flags=0,spawns={[[{1,6434.59,362.81,14.02},{1,6434.59,362.81,14.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=990,kind="quest",names={enUS="Trek to Ashenvale"},flags=0,spawns={[[{1,2767.16,-411.61,111.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=991,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,2767.16,-411.61,111.47},{1,3045.78,528.71,4.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=992,kind="quest",names={enUS="Gadgetzan Water Survey"},flags=0,spawns={[[{1,-7139.19,-3683.27,21.03},{1,-7139.19,-3683.27,21.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=993,kind="quest",names={enUS="A Lost Master"},flags=0,spawns={[[{1,6434.59,362.81,14.02},{1,4608.44,-6.33,69.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=994,kind="quest",names={enUS="Escape Through Force"},flags=0,spawns={[[{1,4608.44,-6.33,69.75},{1,6434.59,362.81,14.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=995,kind="quest",names={enUS="Escape Through Stealth"},flags=0,spawns={[[{1,4608.44,-6.33,69.75},{1,6434.59,362.81,14.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=996,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,6366.68,-1666.65,480.26},{1,6366.68,-1666.65,480.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=997,kind="quest",names={enUS="Denalan's Earth"},flags=2,spawns={[[{1,9872.26,959.28,1308.15},{1,9506.92,713.77,1255.89}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=998,kind="quest",names={enUS="Corrupted Windblossom"},flags=0,spawns={[[{1,6866.66,-1566.67,496.31},{1,6866.66,-1566.67,496.31}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1000,kind="quest",names={enUS="The New Frontier"},flags=0,spawns={[[{1,-1258.88,53.96,126.97},{1,-1048.74,-303.95,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1001,kind="quest",names={enUS="Buzzbox 411"},flags=0,spawns={[[{1,6313.35,541.66,13.28},{1,7083.71,193.24,0.82}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1002,kind="quest",names={enUS="Buzzbox 323"},flags=0,spawns={[[{1,7083.71,193.24,0.82},{1,7260.43,-417.56,26.76}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1003,kind="quest",names={enUS="Buzzbox 525"},flags=0,spawns={[[{1,7260.43,-417.56,26.76},{1,4815.38,230.72,49.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1004,kind="quest",names={enUS="The New Frontier"},flags=0,spawns={[[{0,1595.76,260.14,-57.08},{1,-1048.74,-303.95,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1007,kind="quest",names={enUS="The Ancient Statuette"},flags=2,spawns={[[{1,3470.04,847.09,5.46},{1,3470.04,847.09,5.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1008,kind="quest",names={enUS="The Zoram Strand"},flags=0,spawns={[[{1,2795.75,-299.37,107.18},{1,2795.75,-299.37,107.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1009,kind="quest",names={enUS="Ruuzel"},flags=0,spawns={[[{1,3470.04,847.09,5.46},{1,3470.04,847.09,5.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1010,kind="quest",names={enUS="Bathran's Hair"},flags=0,spawns={[[{1,3189.6,175.47,4.69},{1,3189.6,175.47,4.69}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1011,kind="quest",names={enUS="Forsaken Diseases"},flags=2,spawns={[[{1,2954.25,-3215.41,169.21},{1,2954.25,-3215.41,169.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1012,kind="quest",names={enUS="Insane Druids"},flags=0,spawns={[[{1,2954.25,-3215.41,169.21},{1,2954.25,-3215.41,169.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1013,kind="quest",names={enUS="The Book of Ur"},flags=0,spawns={[[{0,1529.36,357.61,-61.42},{0,1529.36,357.61,-61.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1014,kind="quest",names={enUS="Arugal Must Die"},flags=0,spawns={[[{0,552.07,1593.59,130.11},{0,552.07,1593.59,130.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1015,kind="quest",names={enUS="The New Frontier"},flags=0,spawns={[[{0,-8854.0,743.15,100.75},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1016,kind="quest",names={enUS="Elemental Bracers"},flags=0,spawns={[[{1,2089.5,-1171.56,101.88},{1,2089.5,-1171.56,101.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1017,kind="quest",names={enUS="Mage Summoner"},flags=0,spawns={[[{1,2089.5,-1171.56,101.88},{1,2089.5,-1171.56,101.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1018,kind="quest",names={enUS="The New Frontier"},flags=0,spawns={[[{1,1655.49,-4356.39,25.52},{1,-1048.74,-303.95,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1019,kind="quest",names={enUS="The New Frontier"},flags=0,spawns={[[{0,-4998.68,-1155.7,501.65},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1020,kind="quest",names={enUS="Orendil's Cure"},flags=2,spawns={[[{1,3189.6,175.47,4.69},{1,2682.14,-454.81,109.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1021,kind="quest",names={enUS="Vile Satyr! Dryads in Danger!"},flags=0,spawns={[[{1,2622.5,446.77,73.75},{1,2950.1,-2816.79,212.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1022,kind="quest",names={enUS="The Howling Vale"},flags=0,spawns={[[{1,2636.49,417.81,74.15},{1,2636.49,417.81,74.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1023,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,3045.78,528.71,4.95},{1,2767.16,-411.61,111.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1024,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,2767.16,-411.61,111.47},{1,2896.49,-1387.24,208.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1025,kind="quest",names={enUS="An Aggressive Defense"},flags=0,spawns={[[{1,2767.16,-411.61,111.47},{1,2767.16,-411.61,111.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1026,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,2896.49,-1387.24,208.15},{1,2896.49,-1387.24,208.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1027,kind="quest",names={enUS="Raene's Cleansing"},flags=2,spawns={[[{1,2896.49,-1387.24,208.15},{1,2896.49,-1387.24,208.15}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1028,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,2896.49,-1387.24,208.15},{1,2781.92,-1549.56,261.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1029,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,2896.49,-1387.24,208.15},{1,2767.16,-411.61,111.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1030,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,2767.16,-411.61,111.47},{1,1787.09,-1231.98,150.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1031,kind="quest",names={enUS="The Branch of Cenarius"},flags=0,spawns={[[{1,2950.1,-2816.79,212.65},{1,2622.5,446.77,73.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1032,kind="quest",names={enUS="Satyr Slaying!"},flags=0,spawns={[[{1,2622.5,446.77,73.75},{1,2622.5,446.77,73.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1033,kind="quest",names={enUS="Elune's Tear"},flags=2,spawns={[[{1,2682.14,-454.81,109.23},{1,2682.14,-454.81,109.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1034,kind="quest",names={enUS="The Ruins of Stardust"},flags=2,spawns={[[{1,2682.14,-454.81,109.23},{1,2682.14,-454.81,109.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1035,kind="quest",names={enUS="Fallen Sky Lake"},flags=2,spawns={[[{1,2682.14,-454.81,109.23},{1,2682.14,-454.81,109.23}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1036,kind="quest",names={enUS="Avast Ye, Scallywag"},flags=2,spawns={[[{0,-14122.2,473.19,1.16},{0,-15024.5,269.35,7.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1037,kind="quest",names={enUS="Velinde Starsong"},flags=0,spawns={[[{1,2636.49,417.81,74.15},{1,9961.78,2284.6,1341.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1038,kind="quest",names={enUS="Velinde's Effects"},flags=0,spawns={[[{1,9961.78,2284.6,1341.48},{1,9961.78,2284.6,1341.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1039,kind="quest",names={enUS="The Barrens Port"},flags=0,spawns={[[{1,9961.78,2284.6,1341.48},{1,-985.6,-3796.71,5.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1040,kind="quest",names={enUS="Passage to Booty Bay"},flags=0,spawns={[[{1,-985.6,-3796.71,5.21},{0,-14320.3,474.44,8.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1041,kind="quest",names={enUS="The Caravan Road"},flags=0,spawns={[[{0,-14320.3,474.44,8.61},{0,-10560.3,-1125.19,30.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1042,kind="quest",names={enUS="The Carevin Family"},flags=0,spawns={[[{0,-10560.3,-1125.19,30.07},{0,-10599.1,-1200.37,28.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1043,kind="quest",names={enUS="The Scythe of Elune"},flags=0,spawns={[[{0,-10599.1,-1200.37,28.49},{0,-10599.1,-1200.37,28.49}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1044,kind="quest",names={enUS="Answered Questions"},flags=0,spawns={[[{0,-10599.1,-1200.37,28.49},{1,9961.78,2284.6,1341.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1045,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,1787.09,-1231.98,150.92},{1,1787.09,-1231.98,150.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1046,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,1787.09,-1231.98,150.92},{1,2767.16,-411.61,111.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1047,kind="quest",names={enUS="The New Frontier"},flags=0,spawns={[[{1,9659.84,2432.42,1335.68},{1,10173.0,2569.92,1366.96}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1048,kind="quest",names={enUS="Into The Scarlet Monastery"},flags=0,spawns={[[{0,1287.77,333.51,-60.0},{0,1287.77,333.51,-60.0}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1049,kind="quest",names={enUS="Compendium of the Fallen"},flags=0,spawns={[[{1,-1176.12,157.62,134.81},{1,-1176.12,157.62,134.81}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1050,kind="quest",names={enUS="Mythology of the Titans"},flags=0,spawns={[[{0,-4635.11,-1306.36,503.46},{0,-4635.11,-1306.36,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1051,kind="quest",names={enUS="Vorrel's Revenge"},flags=0,spawns={[[{189,1786.22,1119.48,8.76},{0,-2.84,-938.72,57.24}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1052,kind="quest",names={enUS="Down the Scarlet Path"},flags=2,spawns={[[{1,215.07,1242.78,197.28},{0,-844.88,-580.28,18.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1053,kind="quest",names={enUS="In the Name of the Light"},flags=0,spawns={[[{0,-844.88,-580.28,18.55},{0,-844.88,-580.28,18.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1054,kind="quest",names={enUS="Culling the Threat"},flags=0,spawns={[[{1,2767.16,-411.61,111.47},{1,2767.16,-411.61,111.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1055,kind="quest",names={enUS="Raene's Cleansing"},flags=0,spawns={[[{1,2896.49,-1387.24,208.15},{1,2781.92,-1549.56,261.64}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1056,kind="quest",names={enUS="Journey to Stonetalon Peak"},flags=0,spawns={[[{1,2785.48,-362.46,107.42},{1,2652.92,1433.99,226.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1057,kind="quest",names={enUS="Reclaiming the Charred Vale"},flags=0,spawns={[[{1,2652.92,1433.99,226.35},{1,2652.92,1433.99,226.35}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1058,kind="quest",names={enUS="Jin'Zil's Forest Magic"},flags=2,spawns={[[{1,-272.48,-394.08,17.21},{1,-272.48,-394.08,17.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1059,kind="quest",names={enUS="Reclaiming the Charred Vale"},flags=2,spawns={[[{1,2652.92,1433.99,226.35},{1,-4524.3,-788.13,-41.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1060,kind="quest",names={enUS="Letter to Jin'Zil"},flags=0,spawns={[[{1,-474.89,-2607.74,127.89},{1,-272.48,-394.08,17.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1061,kind="quest",names={enUS="The Spirits of Stonetalon"},flags=0,spawns={[[{1,1914.65,-4226.58,42.18},{1,-270.93,-950.26,14.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1062,kind="quest",names={enUS="Goblin Invaders"},flags=2,spawns={[[{1,-270.93,-950.26,14.28},{1,-270.93,-950.26,14.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1063,kind="quest",names={enUS="The Elder Crone"},flags=0,spawns={[[{1,-270.93,-950.26,14.28},{1,-1065.08,-212.4,159.11}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1064,kind="quest",names={enUS="Forsaken Aid"},flags=0,spawns={[[{1,-1065.08,-212.4,159.11},{1,-995.38,278.55,111.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1065,kind="quest",names={enUS="Journey to Tarren Mill"},flags=0,spawns={[[{1,-995.38,278.55,111.99},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1066,kind="quest",names={enUS="Blood of Innocents"},flags=2,spawns={[[{0,-6.6,-899.44,57.63},{0,-6.6,-899.44,57.63}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1067,kind="quest",names={enUS="Return to Thunder Bluff"},flags=2,spawns={[[{0,-6.6,-899.44,57.63},{1,-995.38,278.55,111.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1068,kind="quest",names={enUS="Shredding Machines"},flags=0,spawns={[[{1,-270.93,-950.26,14.28},{1,-270.93,-950.26,14.28}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1069,kind="quest",names={enUS="Deepmoss Spider Eggs"},flags=0,spawns={[[{1,-928.98,-3697.23,8.07},{1,-928.98,-3697.23,8.07}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1070,kind="quest",names={enUS="On Guard in Stonetalon"},flags=0,spawns={[[{1,2758.97,-312.1,110.88},{1,739.98,320.77,63.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1071,kind="quest",names={enUS="A Gnome's Respite"},flags=0,spawns={[[{1,730.22,339.51,64.48},{1,730.22,339.51,64.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1072,kind="quest",names={enUS="An Old Colleague"},flags=0,spawns={[[{1,730.22,339.51,64.48},{0,-4842.96,-1283.51,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1073,kind="quest",names={enUS="Ineptitude + Chemicals = Fun"},flags=0,spawns={[[{0,-4842.96,-1283.51,501.95},{0,-4842.96,-1283.51,501.95}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1074,kind="quest",names={enUS="Ineptitude + Chemicals = Fun"},flags=0,spawns={[[{0,-4842.96,-1283.51,501.95},{1,730.22,339.51,64.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1075,kind="quest",names={enUS="A Scroll from Mauren"},flags=0,spawns={[[{1,730.22,339.51,64.48},{0,-8999.45,801.74,105.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1076,kind="quest",names={enUS="Devils in Westfall"},flags=0,spawns={[[{0,-8999.45,801.74,105.47},{0,-8999.45,801.74,105.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1077,kind="quest",names={enUS="Special Delivery for Gaxim"},flags=0,spawns={[[{0,-8999.45,801.74,105.47},{1,730.22,339.51,64.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1078,kind="quest",names={enUS="Retrieval for Mauren"},flags=0,spawns={[[{0,-8999.45,801.74,105.47},{0,-8999.45,801.74,105.47}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1079,kind="quest",names={enUS="Covert Ops - Alpha"},flags=0,spawns={[[{1,730.22,339.51,64.48},{1,730.22,339.51,64.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1080,kind="quest",names={enUS="Covert Ops - Beta"},flags=0,spawns={[[{1,730.22,339.51,64.48},{1,730.22,339.51,64.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1081,kind="quest",names={enUS="Reception from Tyrande"},flags=0,spawns={[[{1,2758.97,-312.1,110.88},{1,9662.52,2524.57,1360.08}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1082,kind="quest",names={enUS="Update for Sentinel Thenysil"},flags=0,spawns={[[{1,739.98,320.77,63.41},{1,2758.97,-312.1,110.88}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1083,kind="quest",names={enUS="Enraged Spirits"},flags=0,spawns={[[{1,739.98,320.77,63.41},{1,739.98,320.77,63.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1084,kind="quest",names={enUS="Wounded Ancients"},flags=0,spawns={[[{1,739.98,320.77,63.41},{1,739.98,320.77,63.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1085,kind="quest",names={enUS="On Guard in Stonetalon"},flags=0,spawns={[[{1,739.98,320.77,63.41},{1,730.22,339.51,64.48}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1086,kind="quest",names={enUS="The Flying Machine Airport"},flags=0,spawns={[[{1,-995.38,278.55,111.99},{1,-995.38,278.55,111.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1087,kind="quest",names={enUS="Cenarius' Legacy"},flags=0,spawns={[[{1,949.23,1002.23,103.84},{1,949.23,1002.23,103.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1088,kind="quest",names={enUS="Ordanus"},flags=0,spawns={[[{1,949.23,1002.23,103.84},{1,949.23,1002.23,103.84}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1089,kind="quest",names={enUS="The Den"},flags=0,spawns={[[{1,949.23,1002.23,103.84},{1,2562.67,1947.02,347.03}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1090,kind="quest",names={enUS="Gerenzo's Orders"},flags=0,spawns={[[{1,962.97,-263.79,-5.32},{1,962.97,-263.79,-5.32}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1091,kind="quest",names={enUS="Kaela's Update"},flags=0,spawns={[[{1,730.22,339.51,64.48},{1,739.98,320.77,63.41}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1092,kind="quest",names={enUS="Gerenzo's Orders"},flags=0,spawns={[[{1,962.97,-263.79,-5.32},{1,878.29,365.19,23.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1093,kind="quest",names={enUS="Super Reaper 6000"},flags=0,spawns={[[{1,878.29,365.19,23.26},{1,878.29,365.19,23.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1094,kind="quest",names={enUS="Further Instructions"},flags=0,spawns={[[{1,878.29,365.19,23.26},{1,-902.04,-3759.4,11.61}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1095,kind="quest",names={enUS="Further Instructions"},flags=0,spawns={[[{1,-902.04,-3759.4,11.61},{1,878.29,365.19,23.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1096,kind="quest",names={enUS="Gerenzo Wrenchwhistle"},flags=0,spawns={[[{1,878.29,365.19,23.26},{1,878.29,365.19,23.26}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1097,kind="quest",names={enUS="Elmore's Task"},flags=0,spawns={[[{0,-9456.65,87.86,58.43},{0,-8387.14,685.2,95.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1098,kind="quest",names={enUS="Deathstalkers in Shadowfang"},flags=0,spawns={[[{0,522.45,1626.15,105.0},{33,-217.99,2150.77,81.13}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1100,kind="quest",names={enUS="Lonebrow's Journal"},flags=1,spawns={[[{1,-4524.3,-788.13,-41.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1101,kind="quest",names={enUS="The Crone of the Kraul"},flags=0,spawns={[[{1,-4524.3,-788.13,-41.62},{1,-4524.3,-788.13,-41.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1102,kind="quest",names={enUS="A Vengeful Fate"},flags=0,spawns={[[{1,-1266.91,141.2,132.65},{1,-1266.91,141.2,132.65}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1103,kind="quest",names={enUS="Call of Water"},flags=0,spawns={[[{0,430.38,1881.86,15.42},{0,430.38,1881.86,15.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1104,kind="quest",names={enUS="Salt Flat Venom"},flags=0,spawns={[[{1,-6229.03,-3868.18,-58.67},{1,-6229.03,-3868.18,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1105,kind="quest",names={enUS="Hardened Shells"},flags=0,spawns={[[{1,-6228.86,-3871.63,-58.67},{1,-6228.86,-3871.63,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1106,kind="quest",names={enUS="Martek the Exiled"},flags=0,spawns={[[{1,-6229.03,-3868.18,-58.67},{0,-6763.39,-3129.3,241.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1107,kind="quest",names={enUS="Encrusted Tail Fins"},flags=0,spawns={[[{1,-6228.86,-3871.63,-58.67},{1,-6228.86,-3871.63,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1108,kind="quest",names={enUS="Indurium"},flags=2,spawns={[[{0,-6763.39,-3129.3,241.38},{0,-6763.39,-3129.3,241.38}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1109,kind="quest",names={enUS="Going, Going, Guano!"},flags=0,spawns={[[{0,1434.48,404.85,-85.18},{0,1434.48,404.85,-85.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1110,kind="quest",names={enUS="Rocket Car Parts"},flags=0,spawns={[[{1,-6233.24,-3855.97,-58.67},{1,-6233.24,-3855.97,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1111,kind="quest",names={enUS="Wharfmaster Dizzywig"},flags=0,spawns={[[{1,-6233.24,-3855.97,-58.67},{1,-985.6,-3796.71,5.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1112,kind="quest",names={enUS="Parts for Kravel"},flags=2,spawns={[[{1,-985.6,-3796.71,5.21},{1,-6233.24,-3855.97,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1113,kind="quest",names={enUS="Hearts of Zeal"},flags=0,spawns={[[{0,1434.48,404.85,-85.18},{0,1434.48,404.85,-85.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1114,kind="quest",names={enUS="Delivery to the Gnomes"},flags=0,spawns={[[{1,-6233.24,-3855.97,-58.67},{1,-6229.03,-3868.18,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1115,kind="quest",names={enUS="The Rumormonger"},flags=0,spawns={[[{1,-6233.24,-3855.97,-58.67},{0,-14453.3,501.46,26.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1116,kind="quest",names={enUS="Dream Dust in the Swamp"},flags=2,spawns={[[{0,-14453.3,501.46,26.36},{0,-14453.3,501.46,26.36}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1117,kind="quest",names={enUS="Rumors for Kravel"},flags=2,spawns={[[{0,-14453.3,501.46,26.36},{1,-6233.24,-3855.97,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1118,kind="quest",names={enUS="Back to Booty Bay"},flags=2,spawns={[[{1,-6233.24,-3855.97,-58.67},{0,-14453.4,490.26,15.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1119,kind="quest",names={enUS="Zanzil's Mixture and a Fool's Stout"},flags=2,spawns={[[{0,-14453.4,490.26,15.21},{1,-6233.24,-3855.97,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1120,kind="quest",names={enUS="Get the Gnomes Drunk"},flags=0,spawns={[[{1,-6233.24,-3855.97,-58.67},{1,-6223.58,-3846.19,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1121,kind="quest",names={enUS="Get the Goblins Drunk"},flags=0,spawns={[[{1,-6233.24,-3855.97,-58.67},{1,-6217.7,-3948.85,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1122,kind="quest",names={enUS="Report Back to Fizzlebub"},flags=0,spawns={[[{1,-6233.24,-3855.97,-58.67},{0,-14453.4,490.26,15.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1123,kind="quest",names={enUS="Rabine Saturna"},flags=0,spawns={[[{1,-1048.74,-303.95,159.11},{1,7797.39,-2574.32,488.56}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1124,kind="quest",names={enUS="Wasteland"},flags=0,spawns={[[{1,7797.39,-2574.32,488.56},{1,-6398.14,-314.36,-1.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1125,kind="quest",names={enUS="The Spirits of Southwind"},flags=0,spawns={[[{1,-6398.14,-314.36,-1.42},{1,-6398.14,-314.36,-1.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1126,kind="quest",names={enUS="Hive in the Tower"},flags=0,spawns={[[{1,-6398.14,-314.36,-1.42},{1,-6398.14,-314.36,-1.42}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1127,kind="quest",names={enUS="Fool's Stout"},flags=0,spawns={[[{0,-14453.4,490.26,15.21},{0,-14453.4,490.26,15.21}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1130,kind="quest",names={enUS="Melor Sends Word"},flags=0,spawns={[[{1,-2382.81,-1922.69,95.87},{1,-1413.06,-125.63,159.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1131,kind="quest",names={enUS="Steelsnap"},flags=0,spawns={[[{1,-1413.06,-125.63,159.02},{1,-1413.06,-125.63,159.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1132,kind="quest",names={enUS="Fiora Longears"},flags=0,spawns={[[{0,-3745.55,-801.54,11.56},{1,-3613.43,-4463.9,13.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1133,kind="quest",names={enUS="Journey to Astranaar"},flags=0,spawns={[[{1,-3613.43,-4463.9,13.62},{1,2795.75,-299.37,107.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1134,kind="quest",names={enUS="Pridewings of Stonetalon"},flags=0,spawns={[[{1,2795.75,-299.37,107.18},{1,2795.75,-299.37,107.18}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1135,kind="quest",names={enUS="Highperch Venom"},flags=0,spawns={[[{1,-3613.43,-4463.9,13.62},{1,-3613.43,-4463.9,13.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1136,kind="quest",names={enUS="Frostmaw"},flags=0,spawns={[[{1,-1413.06,-125.63,159.02},{1,-1413.06,-125.63,159.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1137,kind="quest",names={enUS="News for Fizzle"},flags=0,spawns={[[{0,-6763.39,-3129.3,241.38},{1,-6229.03,-3868.18,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1138,kind="quest",names={enUS="Fruit of the Sea"},flags=0,spawns={[[{1,6371.34,577.4,0.16},{1,6371.34,577.4,0.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1139,kind="quest",names={enUS="The Lost Tablets of Will"},flags=0,spawns={[[{0,-4620.49,-1325.07,503.46},{0,-4620.49,-1325.07,503.46}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1140,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,3185.46,189.38,4.75},{1,3185.46,189.38,4.75}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1141,kind="quest",names={enUS="The Family and the Fishing Pole"},flags=0,spawns={[[{1,6371.34,577.4,0.16},{1,6371.34,577.4,0.16}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1142,kind="quest",names={enUS="Mortality Wanes"},flags=0,spawns={[[{47,2186.77,1789.49,65.15},{1,9760.15,2202.45,1346.7}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1143,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,7246.63,-658.97,34.62},{1,7246.63,-658.97,34.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1144,kind="quest",names={enUS="Willix the Importer"},flags=0,spawns={[[{47,2194.38,1791.69,65.57},{47,2194.38,1791.69,65.57}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1145,kind="quest",names={enUS="The Swarm Grows"},flags=0,spawns={[[{1,-389.28,-2552.14,98.99},{1,1953.59,-4735.77,48.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1146,kind="quest",names={enUS="The Swarm Grows"},flags=0,spawns={[[{1,1953.59,-4735.77,48.51},{1,-5842.36,-3406.93,-50.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1147,kind="quest",names={enUS="The Swarm Grows"},flags=0,spawns={[[{1,-5842.36,-3406.93,-50.85},{1,-5842.36,-3406.93,-50.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1148,kind="quest",names={enUS="Parts of the Swarm"},flags=1,spawns={[[{1,-389.28,-2552.14,98.99}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1149,kind="quest",names={enUS="Test of Faith"},flags=0,spawns={[[{1,-5183.59,-2806.95,-6.92},{1,-5183.59,-2806.95,-6.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1150,kind="quest",names={enUS="Test of Endurance"},flags=0,spawns={[[{1,-5183.59,-2806.95,-6.92},{1,-5183.59,-2806.95,-6.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1151,kind="quest",names={enUS="Test of Strength"},flags=0,spawns={[[{1,-5183.59,-2806.95,-6.92},{1,-5183.59,-2806.95,-6.92}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1152,kind="quest",names={enUS="Test of Lore"},flags=0,spawns={[[{1,-5183.59,-2806.95,-6.92},{1,1429.03,-602.06,62.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1153,kind="quest",names={enUS="A New Ore Sample"},flags=0,spawns={[[{1,-2284.69,-1947.39,96.05},{1,-2284.69,-1947.39,96.05}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1154,kind="quest",names={enUS="Test of Lore"},flags=0,spawns={[[{1,1429.03,-602.06,62.85},{1,1429.03,-602.06,62.85}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1159,kind="quest",names={enUS="Test of Lore"},flags=0,spawns={[[{1,1429.03,-602.06,62.85},{0,1459.2,318.67,-50.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1160,kind="quest",names={enUS="Test of Lore"},flags=0,spawns={[[{0,1459.2,318.67,-50.77},{0,1459.2,318.67,-50.77}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1164,kind="quest",names={enUS="To Steal From Thieves"},flags=0,spawns={[[{0,1561.39,260.8,-43.02},{0,1561.39,260.8,-43.02}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1166,kind="quest",names={enUS="Overlord Mok'Morokk's Concern"},flags=0,spawns={[[{1,-3132.84,-2880.27,34.78},{1,-3132.84,-2880.27,34.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1167,kind="quest",names={enUS="The Tower of Althalaxx"},flags=0,spawns={[[{1,3185.46,189.38,4.75},{1,7246.63,-658.97,34.62}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1168,kind="quest",names={enUS="Army of the Black Dragon"},flags=0,spawns={[[{1,-3131.99,-2936.71,35.55},{1,-3131.99,-2936.71,35.55}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1169,kind="quest",names={enUS="Identifying the Brood"},flags=2,spawns={[[{1,-3191.32,-2925.55,33.44},{1,-3191.32,-2925.55,33.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1170,kind="quest",names={enUS="The Brood of Onyxia"},flags=0,spawns={[[{1,-3191.32,-2925.55,33.44},{1,-3132.84,-2880.27,34.78}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1171,kind="quest",names={enUS="The Brood of Onyxia"},flags=0,spawns={[[{1,-3132.84,-2880.27,34.78},{1,-3191.32,-2925.55,33.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1172,kind="quest",names={enUS="The Brood of Onyxia"},flags=0,spawns={[[{1,-3191.32,-2925.55,33.44},{1,-3191.32,-2925.55,33.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1173,kind="quest",names={enUS="Challenge Overlord Mok'Morokk"},flags=0,spawns={[[{1,-3132.84,-2880.27,34.78},{1,-3191.32,-2925.55,33.44}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1175,kind="quest",names={enUS="A Bump in the Road"},flags=0,spawns={[[{1,-6253.28,-4025.25,-58.67},{1,-6253.28,-4025.25,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1176,kind="quest",names={enUS="Load Lightening"},flags=0,spawns={[[{1,-6192.6,-3961.18,-58.67},{1,-6192.6,-3961.18,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1177,kind="quest",names={enUS="Hungry!"},flags=0,spawns={[[{1,-3372.29,-2820.57,33.52},{1,-3372.29,-2820.57,33.52}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1178,kind="quest",names={enUS="Goblin Sponsorship"},flags=0,spawns={[[{1,-6192.6,-3961.18,-58.67},{1,-835.56,-3728.66,26.37}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1179,kind="quest",names={enUS="The Brassbolts Brothers"},flags=0,spawns={[[{0,-5065.23,-1288.6,502.05},{1,-6228.86,-3871.63,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1180,kind="quest",names={enUS="Goblin Sponsorship"},flags=0,spawns={[[{1,-835.56,-3728.66,26.37},{0,-14298.2,539.64,8.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1181,kind="quest",names={enUS="Goblin Sponsorship"},flags=0,spawns={[[{0,-14298.2,539.64,8.93},{0,-14439.0,483.48,28.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1182,kind="quest",names={enUS="Goblin Sponsorship"},flags=0,spawns={[[{0,-14439.0,483.48,28.93},{0,-14439.0,483.48,28.93}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1183,kind="quest",names={enUS="Goblin Sponsorship"},flags=0,spawns={[[{0,-14439.0,483.48,28.93},{1,-6192.6,-3961.18,-58.67}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1184,kind="quest",names={enUS="Parts of the Swarm"},flags=0,spawns={[[{1,-389.28,-2552.14,98.99},{1,1953.59,-4735.77,48.51}]]}}
BayzUIMapFinderData[#BayzUIMapFinderData+1]={id=1185,kind="quest",names={enUS="Under the Chitin Was..."},flags=0,spawns={[[{1,7943.56,-2417.24,494.06},{1,7943.56,-2417.24,494.06}]]}}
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
