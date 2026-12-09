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
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-3.315f,-0.47f,-0.78f],scale:[0.39f,0.35f,0.73f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-2.925f,-0.312f,-1.07f],scale:[0.39f,0.381f,1.505f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-2.535f,-0.161f,-1.355f],scale:[0.39f,0.412f,2.253f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-2.145f,-0.019f,-1.636f],scale:[0.39f,0.444f,2.973f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.755f,0.113f,-1.911f],scale:[0.39f,0.475f,3.659f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.365f,0.235f,-2.179f],scale:[0.39f,0.506f,4.307f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.975f,0.342f,-2.439f],scale:[0.39f,0.537f,4.908f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.585f,0.432f,-2.685f],scale:[0.39f,0.569f,5.442f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.195f,0.49f,-2.9f],scale:[0.39f,0.6f,5.85f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[0.195f,0.432f,-2.685f],scale:[0.39f,0.569f,5.442f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[0.585f,0.342f,-2.439f],scale:[0.39f,0.537f,4.908f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[0.975f,0.235f,-2.179f],scale:[0.39f,0.506f,4.307f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[1.365f,0.113f,-1.911f],scale:[0.39f,0.475f,3.659f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[1.755f,-0.019f,-1.636f],scale:[0.39f,0.444f,2.973f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[2.145f,-0.161f,-1.355f],scale:[0.39f,0.412f,2.253f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[2.535f,-0.312f,-1.07f],scale:[0.39f,0.381f,1.505f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[2.925f,-0.47f,-0.78f],scale:[0.39f,0.35f,0.73f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_exposed_cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.21f,-0.23f,-1.78f],scale:[2.42f,0.78f,3.24f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_exposed_cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.78f,-0.43f,-1.19f],scale:[1.56f,0.35f,2.19f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.89f,-0.3f,-0.58f],scale:[0.33f,0.17f,0.38f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[0.56f,-0.3f,-0.58f],scale:[0.33f,0.17f,0.38f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.96f,0.97f,-2.75f],scale:[1.92f,0.21f,0.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:lime_stained_glass"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.74f,1.17f,-2.68f],scale:[1.48f,0.13f,0.53f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_exposed_cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.19f,0.92f,0.27f],scale:[0.38f,0.48f,0.37f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.115f,1.37f,0.28f],scale:[0.23f,0.56f,0.25f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.11f,1.83f,0.04f],scale:[0.22f,0.61f,0.48f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.11f,2.33f,-0.25f],scale:[0.22f,0.61f,0.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:waxed_copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.34f,2.78f,-0.72f],scale:[0.68f,0.28f,0.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 21 70 3 {Tags:["wotw_scene","town_ship"],block_state:{Name:"minecraft:shroomlight"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.22f,2.7f,-0.72f],scale:[0.44f,0.12f,0.48f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
tellraw @s {"translate":"dialogue.wotw.checkpoint"}
