scoreboard players set #stage wotw1953 22
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"wotw:suburb",pos:[I;29,64,40]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.22"}
kill @e[tag=pilot_ship]
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:oxidized_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-2f,-0.15f,-2f],scale:[4f,0.65f,4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:oxidized_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.45f,0.2f,-2.75f],scale:[2.9f,0.62f,4.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:oxidized_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.95f,0.35f,-3.15f],scale:[1.9f,0.5f,3f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.5f,-0.42f,-1.5f],scale:[3f,0.35f,3f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:oxidized_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-2.1f,0f,-1.7f],scale:[1.4f,0.38f,3.2f],left_rotation:[0f,-0.31931f,0f,0.94765f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:oxidized_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[1.25f,0f,-2.55f],scale:[1.4f,0.38f,3.2f],left_rotation:[0f,0.31931f,0f,0.94765f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:lime_stained_glass"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.05f,0.6f,-2.7f],scale:[2.1f,0.35f,0.9f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-3f,-0.12f,-0.4f],scale:[0.55f,0.26f,0.65f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:lime_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[2.45f,-0.12f,-0.4f],scale:[0.55f,0.26f,0.65f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.18f,0.65f,-0.12f],scale:[0.36f,2.1f,0.36f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.18f,2.65f,-0.67f],scale:[0.36f,0.36f,0.8f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:copper_block"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.42f,2.58f,-0.97f],scale:[0.84f,0.36f,0.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 19 68 29 {Tags:["wotw_scene","wreck_house"],block_state:{Name:"minecraft:shroomlight"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.29f,2.47f,-0.97f],scale:[0.58f,0.14f,0.52f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
fill 10 68 26 18 72 36 minecraft:air
particle minecraft:explosion_emitter 19 70 29 0 0 0 0 1 force @s
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 1
summon minecraft:villager 29 64 40 {Tags:["wotw_scene","field_doc"],CustomName:'{"translate":"actor.wotw.field_doc"}',CustomNameVisible:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Invulnerable:1b}
