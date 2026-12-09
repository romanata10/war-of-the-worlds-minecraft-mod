scoreboard players set #stage wotw1953 12
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-10,64,10]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.12"}
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 70.0 73.5 -18.0 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 69.32 73.12 -17.96 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 68.64 72.74 -17.92 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 67.96 72.36 -17.88 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 67.28 71.98 -17.84 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 66.6 71.6 -17.8 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 65.92 71.22 -17.76 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 65.24 70.84 -17.72 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 64.56 70.46 -17.68 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 63.88 70.08 -17.64 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 63.2 69.7 -17.6 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 62.52 69.32 -17.56 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 61.84 68.94 -17.52 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 61.16 68.56 -17.48 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 60.48 68.18 -17.44 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 59.8 67.8 -17.4 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 59.12 67.42 -17.36 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 58.44 67.04 -17.32 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 57.76 66.66 -17.28 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 57.08 66.28 -17.24 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 56.4 65.9 -17.2 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 55.72 65.52 -17.16 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 55.04 65.14 -17.12 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 54.36 64.76 -17.08 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 53.68 64.38 -17.04 0 0 0 0 2 force @s
particle minecraft:dust{color:[1.0,0.06,0.02],scale:1.4} 53.0 64.0 -17.0 0 0 0 0 2 force @s
particle minecraft:explosion_emitter 53 64 -17 0 0 0 0 1 force @s
fill 50 63 -18 55 64 -17 minecraft:air
setblock 52 63 -19 minecraft:fire
kill @e[tag=soldier]
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 1
summon wotw:war_machine 21 70 3 {Tags:["wotw_scene","town_ship"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
tellraw @s {"translate":"dialogue.wotw.checkpoint"}
