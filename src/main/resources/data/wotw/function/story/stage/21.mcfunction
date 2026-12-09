scoreboard players set #stage wotw1953 21
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;19,64,26]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.21"}
kill @e[tag=pilot]
summon wotw:war_machine 19 72 29 {Tags:["wotw_scene","pilot_ship"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
summon minecraft:block_display 19 71 29 {Tags:["wotw_scene","pilot_ship"],block_state:{Name:"minecraft:shroomlight"},teleport_duration:2,view_range:4f,brightness:{block:15,sky:15},transformation:{translation:[-0.5f,0f,-0.5f],scale:[1f,1f,1f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
clear @s minecraft:snowball[minecraft:custom_data~{wotw_rock:1b}]
scoreboard players set @s wotw_throw 0
give @s minecraft:snowball[minecraft:custom_name='{"translate":"item.wotw.grenade"}',minecraft:custom_data={wotw_grenade:1b}]
tellraw @s {"translate":"dialogue.wotw.pilot"}
