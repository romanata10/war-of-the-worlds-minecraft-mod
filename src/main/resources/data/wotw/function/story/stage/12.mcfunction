scoreboard players set #stage wotw1953 12
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"wotw:suburb",pos:[I;-10,64,10]},tracked:0b}]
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
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-2f,-0.15f,-2f],scale:[4f,0.65f,4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.45f,0.2f,-2.75f],scale:[2.9f,0.62f,4.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.95f,0.35f,-3.15f],scale:[1.9f,0.5f,3f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.5f,-0.42f,-1.5f],scale:[3f,0.35f,3f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-2.1f,0f,-1.7f],scale:[1.4f,0.38f,3.2f],left_rotation:[0f,-0.31931f,0f,0.94765f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[1.25f,0f,-2.55f],scale:[1.4f,0.38f,3.2f],left_rotation:[0f,0.31931f,0f,0.94765f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_stained_glass"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-1.05f,0.6f,-2.7f],scale:[2.1f,0.35f,0.9f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-3f,-0.12f,-0.4f],scale:[0.55f,0.26f,0.65f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[2.45f,-0.12f,-0.4f],scale:[0.55f,0.26f,0.65f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.18f,0.65f,-0.12f],scale:[0.36f,2.1f,0.36f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.18f,2.65f,-0.67f],scale:[0.36f,0.36f,0.8f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.42f,2.58f,-0.97f],scale:[0.84f,0.36f,0.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:shroomlight"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.29f,2.47f,-0.97f],scale:[0.58f,0.14f,0.52f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
tellraw @s {"translate":"dialogue.wotw.checkpoint"}
