scoreboard players set #stage wotw1953 17
scoreboard players set #clock wotw1953 0
spawnpoint @s 31 64 -15
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;32,64,-5]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.17"}
clear @s minecraft:spyglass[minecraft:custom_data~{wotw_camera:1b}] 1
fill -24 66 -21 -14 68 -10 minecraft:air
setblock -18 64 -13 minecraft:fire
summon minecraft:block_display 34 64.4 -18 {Tags:["wotw_scene","lab_probe"],block_state:{Name:"minecraft:polished_blackstone"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.42f,0.05f,-0.3f],scale:[0.84f,0.85f,0.63f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 34 64.4 -18 {Tags:["wotw_scene","lab_probe"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.32f,0.46f,-0.36f],scale:[0.3f,0.27f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 34 64.4 -18 {Tags:["wotw_scene","lab_probe"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[0.02f,0.46f,-0.36f],scale:[0.3f,0.27f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 34 64.4 -18 {Tags:["wotw_scene","lab_probe"],block_state:{Name:"minecraft:red_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.16f,0.2f,-0.36f],scale:[0.32f,0.21f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 34 64.4 -18 {Tags:["wotw_scene","lab_probe"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.1f,0.8f,-0.12f],scale:[0.2f,2f,0.2f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
tellraw @s {"translate":"dialogue.wotw.lab"}
