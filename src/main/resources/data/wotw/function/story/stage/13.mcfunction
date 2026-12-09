scoreboard players set #stage wotw1953 13
scoreboard players set #clock wotw1953 0
spawnpoint @s -23 64 2
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-37,64,-5]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.13"}
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 21.0 72.5 2.0 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 21.36 72.2 2.28 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 21.72 71.9 2.56 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 22.08 71.6 2.84 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 22.44 71.3 3.12 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 22.8 71.0 3.4 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 23.16 70.7 3.68 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 23.52 70.4 3.96 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 23.88 70.1 4.24 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 24.24 69.8 4.52 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 24.6 69.5 4.8 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 24.96 69.2 5.08 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 25.32 68.9 5.36 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 25.68 68.6 5.64 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 26.04 68.3 5.92 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 26.4 68.0 6.2 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 26.76 67.7 6.48 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 27.12 67.4 6.76 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 27.48 67.1 7.04 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 27.84 66.8 7.32 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 28.2 66.5 7.6 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 28.56 66.2 7.88 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 28.92 65.9 8.16 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 29.28 65.6 8.44 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 29.64 65.3 8.72 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 30.0 65.0 9.0 0 0 0 0 2 force @s
fill 27 64 7 33 68 11 minecraft:air
kill @e[tag=sign_shop]
kill @e[tag=shopkeeper]
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 1
particle minecraft:explosion_emitter 30 65 9 0 0 0 0 1 force @s
tellraw @s {"translate":"dialogue.wotw.house"}
