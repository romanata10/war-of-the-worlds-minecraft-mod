scoreboard players set #stage wotw1953 20
scoreboard players set #clock wotw1953 0
spawnpoint @s 10 64 28
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
title @s actionbar {"translate":"objective.wotw.20"}
summon minecraft:block_display 15.6 60.1 32.8 {Tags:["wotw_scene","second_probe"],block_state:{Name:"minecraft:polished_blackstone"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.42f,0.05f,-0.3f],scale:[0.84f,0.85f,0.63f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 15.6 60.1 32.8 {Tags:["wotw_scene","second_probe"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.32f,0.46f,-0.36f],scale:[0.3f,0.27f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 15.6 60.1 32.8 {Tags:["wotw_scene","second_probe"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[0.02f,0.46f,-0.36f],scale:[0.3f,0.27f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 15.6 60.1 32.8 {Tags:["wotw_scene","second_probe"],block_state:{Name:"minecraft:red_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.16f,0.2f,-0.36f],scale:[0.32f,0.21f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 15.6 60.1 32.8 {Tags:["wotw_scene","second_probe"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.1f,0.8f,-0.12f],scale:[0.2f,2f,0.2f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
tellraw @s {"translate":"dialogue.wotw.cellar"}
