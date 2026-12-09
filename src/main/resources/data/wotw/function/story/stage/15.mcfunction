scoreboard players set #stage wotw1953 15
scoreboard players set #clock wotw1953 0
spawnpoint @s -22 64 -12
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-20,60,-18]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.15"}
summon minecraft:block_display -17 63 -13 {Tags:["wotw_scene","basement_capsule"],block_state:{Name:"minecraft:deepslate_tiles"},teleport_duration:2,view_range:4f,transformation:{translation:[-2f,0f,-2f],scale:[4f,1.2f,4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -17 63 -13 {Tags:["wotw_scene","basement_capsule"],block_state:{Name:"minecraft:exposed_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.75f,1.2f,-1.75f],scale:[3.5f,0.75f,3.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -17 63 -13 {Tags:["wotw_scene","basement_capsule"],block_state:{Name:"minecraft:waxed_exposed_cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.3f,1.95f,-1.3f],scale:[2.6f,0.38f,2.6f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -17 63 -13 {Tags:["wotw_scene","basement_capsule"],block_state:{Name:"minecraft:polished_blackstone"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.7f,2.33f,-0.7f],scale:[1.4f,0.22f,1.4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
fill -19 64 -15 -16 68 -12 minecraft:air
summon minecraft:block_display -17.5 60.2 -14.0 {Tags:["wotw_scene","probe"],block_state:{Name:"minecraft:polished_blackstone"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.42f,0.05f,-0.3f],scale:[0.84f,0.85f,0.63f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -17.5 60.2 -14.0 {Tags:["wotw_scene","probe"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.32f,0.46f,-0.36f],scale:[0.3f,0.27f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -17.5 60.2 -14.0 {Tags:["wotw_scene","probe"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[0.02f,0.46f,-0.36f],scale:[0.3f,0.27f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -17.5 60.2 -14.0 {Tags:["wotw_scene","probe"],block_state:{Name:"minecraft:red_concrete"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.16f,0.2f,-0.36f],scale:[0.32f,0.21f,0.12f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -17.5 60.2 -14.0 {Tags:["wotw_scene","probe"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.1f,0.8f,-0.12f],scale:[0.2f,2f,0.2f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction -17.5 60.2 -14.0 {Tags:["wotw_scene","probe_hit"],width:1.1f,height:1.1f,response:1b}
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 1
tellraw @s {"translate":"dialogue.wotw.probe"}
