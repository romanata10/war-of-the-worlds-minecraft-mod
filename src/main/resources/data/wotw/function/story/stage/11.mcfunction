scoreboard players set #stage wotw1953 11
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
title @s actionbar {"translate":"objective.wotw.11"}
title @s title {"translate":"chapter.wotw.machines"}
summon wotw:war_machine 70 71 -17 {Tags:["wotw_scene","first_ship"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
summon wotw:war_machine 77 73 -28 {Tags:["wotw_scene","patrol"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
tellraw @s {"translate":"dialogue.wotw.shield"}
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 1
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 73.2 72 -17.0 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 72.96 72 -15.78 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 72.26 72 -14.74 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 71.22 72 -14.04 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 70.0 72 -13.8 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 68.78 72 -14.04 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 67.74 72 -14.74 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 67.04 72 -15.78 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 66.8 72 -17.0 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 67.04 72 -18.22 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 67.74 72 -19.26 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 68.78 72 -19.96 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 70.0 72 -20.2 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 71.22 72 -19.96 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 72.26 72 -19.26 .2 .5 .2 0 8 force @s
particle minecraft:dust{color:[0.12,0.55,1.0],scale:1.3} 72.96 72 -18.22 .2 .5 .2 0 8 force @s
