scoreboard players set #stage wotw1953 14
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-21,64,-16]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.14"}
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 21.0 72.5 2.0 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 19.76 72.24 2.4 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 18.52 71.98 2.8 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 17.28 71.72 3.2 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 16.04 71.46 3.6 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 14.8 71.2 4.0 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 13.56 70.94 4.4 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 12.32 70.68 4.8 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 11.08 70.42 5.2 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 9.84 70.16 5.6 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 8.6 69.9 6.0 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 7.36 69.64 6.4 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 6.12 69.38 6.8 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 4.88 69.12 7.2 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 3.64 68.86 7.6 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 2.4 68.6 8.0 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 1.16 68.34 8.4 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -0.08 68.08 8.8 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -1.32 67.82 9.2 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -2.56 67.56 9.6 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -3.8 67.3 10.0 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -5.04 67.04 10.4 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -6.28 66.78 10.8 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -7.52 66.52 11.2 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -8.76 66.26 11.6 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} -10.0 66.0 12.0 0 0 0 0 2 force @s
fill -14 66 9 -6 68 17 minecraft:air
setblock -9 64 16 minecraft:fire
summon wotw:war_machine -45 70 -23 {Tags:["wotw_scene","fleet_0"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
summon wotw:war_machine -40 71 -28 {Tags:["wotw_scene","fleet_1"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
summon wotw:war_machine -35 70 -33 {Tags:["wotw_scene","fleet_2"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
summon wotw:war_machine -30 71 -23 {Tags:["wotw_scene","fleet_3"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
summon wotw:war_machine -25 70 -28 {Tags:["wotw_scene","fleet_4"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
tellraw @s {"translate":"dialogue.wotw.fleet"}
