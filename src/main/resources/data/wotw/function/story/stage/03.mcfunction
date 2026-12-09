scoreboard players set #stage wotw1953 3
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
title @s actionbar {"translate":"objective.wotw.03"}
summon minecraft:block_display 36 86 7 {Tags:["wotw_scene","meteor"],block_state:{Name:"minecraft:deepslate_tiles"},teleport_duration:2,view_range:4f,transformation:{translation:[-2f,0f,-2f],scale:[4f,1.2f,4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 36 86 7 {Tags:["wotw_scene","meteor"],block_state:{Name:"minecraft:exposed_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.75f,1.2f,-1.75f],scale:[3.5f,0.75f,3.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 36 86 7 {Tags:["wotw_scene","meteor"],block_state:{Name:"minecraft:waxed_exposed_cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.3f,1.95f,-1.3f],scale:[2.6f,0.38f,2.6f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 36 86 7 {Tags:["wotw_scene","meteor"],block_state:{Name:"minecraft:polished_blackstone"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.7f,2.33f,-0.7f],scale:[1.4f,0.22f,1.4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
playsound minecraft:entity.firework_rocket.launch master @s ~ ~ ~ 1 0.6
