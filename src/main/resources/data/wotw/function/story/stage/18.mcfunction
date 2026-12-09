scoreboard players set #stage wotw1953 18
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;32,64,-5]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.18"}
summon wotw:war_machine 41 71 -9 {Tags:["wotw_scene","lab_ship"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
summon minecraft:block_display 43 64 -2 {Tags:["wotw_scene","bait_car"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.1f,0.15f,-0.75f],scale:[2.2f,0.75f,1.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 43 64 -2 {Tags:["wotw_scene","bait_car"],block_state:{Name:"minecraft:gray_stained_glass"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.5f,0.85f,-0.68f],scale:[1.1f,0.65f,1.36f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 43 64 -2 {Tags:["wotw_scene","bait_car"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.6f,1.48f,-0.7f],scale:[1.3f,0.13f,1.4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 43 64 -2 {Tags:["wotw_scene","bait_car"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.8f,0f,-0.85f],scale:[0.45f,0.55f,1.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 43 64 -2 {Tags:["wotw_scene","bait_car"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[0.5f,0f,-0.85f],scale:[0.45f,0.55f,1.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set @s wotw_throw 0
give @s minecraft:snowball[minecraft:custom_name='{"translate":"item.wotw.rock"}',minecraft:custom_data={wotw_rock:1b}] 8
tellraw @s {"translate":"dialogue.wotw.bait"}
