scoreboard players set #stage wotw1953 4
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-23,64,5]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.04"}
kill @e[tag=meteor]
summon minecraft:block_display 87 62 1 {Tags:["wotw_scene","landed_capsule"],block_state:{Name:"minecraft:deepslate_tiles"},teleport_duration:2,view_range:4f,transformation:{translation:[-2f,0f,-2f],scale:[4f,1.2f,4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 87 62 1 {Tags:["wotw_scene","landed_capsule"],block_state:{Name:"minecraft:exposed_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.75f,1.2f,-1.75f],scale:[3.5f,0.75f,3.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 87 62 1 {Tags:["wotw_scene","landed_capsule"],block_state:{Name:"minecraft:waxed_exposed_cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.3f,1.95f,-1.3f],scale:[2.6f,0.38f,2.6f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display 87 62 1 {Tags:["wotw_scene","landed_capsule"],block_state:{Name:"minecraft:polished_blackstone"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.7f,2.33f,-0.7f],scale:[1.4f,0.22f,1.4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
particle minecraft:explosion_emitter 87 64 1 0 0 0 0 1 force @s
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 1
summon minecraft:block_display -22 64 8 {Tags:["wotw_scene","garage_car"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.1f,0.15f,-0.75f],scale:[2.2f,0.75f,1.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -22 64 8 {Tags:["wotw_scene","garage_car"],block_state:{Name:"minecraft:gray_stained_glass"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.5f,0.85f,-0.68f],scale:[1.1f,0.65f,1.36f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -22 64 8 {Tags:["wotw_scene","garage_car"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.6f,1.48f,-0.7f],scale:[1.3f,0.13f,1.4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -22 64 8 {Tags:["wotw_scene","garage_car"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.8f,0f,-0.85f],scale:[0.45f,0.55f,1.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -22 64 8 {Tags:["wotw_scene","garage_car"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[0.5f,0f,-0.85f],scale:[0.45f,0.55f,1.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:minecart -22.5 64.1 5.5 {Tags:["wotw_scene","wotw_ride"]}
summon minecraft:block_display -22.5 64 5.5 {Tags:["wotw_scene","ride_shell"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.1f,0.15f,-0.75f],scale:[2.2f,0.75f,1.5f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -22.5 64 5.5 {Tags:["wotw_scene","ride_shell"],block_state:{Name:"minecraft:gray_stained_glass"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.5f,0.85f,-0.68f],scale:[1.1f,0.65f,1.36f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -22.5 64 5.5 {Tags:["wotw_scene","ride_shell"],block_state:{Name:"minecraft:light_blue_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.6f,1.48f,-0.7f],scale:[1.3f,0.13f,1.4f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -22.5 64 5.5 {Tags:["wotw_scene","ride_shell"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.8f,0f,-0.85f],scale:[0.45f,0.55f,1.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:block_display -22.5 64 5.5 {Tags:["wotw_scene","ride_shell"],block_state:{Name:"minecraft:black_concrete"},teleport_duration:2,view_range:4f,transformation:{translation:[0.5f,0f,-0.85f],scale:[0.45f,0.55f,1.7f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:villager 81 64 2 {Tags:["wotw_scene","crater_doc"],CustomName:'{"translate":"actor.wotw.crater_doc"}',CustomNameVisible:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Invulnerable:1b}
summon minecraft:villager 85 64 3 {Tags:["wotw_scene","crowd"],CustomName:'{"translate":"actor.wotw.crowd"}',CustomNameVisible:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b}
setblock 83 63 -1 minecraft:coarse_dirt
setblock 83 63 0 minecraft:coarse_dirt
setblock 83 63 1 minecraft:coarse_dirt
setblock 83 63 2 minecraft:coarse_dirt
setblock 83 63 3 minecraft:coarse_dirt
setblock 84 63 -2 minecraft:coarse_dirt
setblock 84 63 -1 minecraft:coarse_dirt
setblock 84 63 0 minecraft:coarse_dirt
setblock 84 63 1 minecraft:coarse_dirt
setblock 84 63 2 minecraft:coarse_dirt
setblock 84 63 3 minecraft:coarse_dirt
setblock 84 63 4 minecraft:coarse_dirt
setblock 85 63 -2 minecraft:coarse_dirt
setblock 85 63 -1 minecraft:coarse_dirt
setblock 85 63 0 minecraft:coarse_dirt
setblock 85 63 1 minecraft:coarse_dirt
setblock 85 63 2 minecraft:coarse_dirt
setblock 85 63 3 minecraft:coarse_dirt
setblock 85 63 4 minecraft:coarse_dirt
setblock 86 63 -2 minecraft:coarse_dirt
setblock 86 63 -1 minecraft:coarse_dirt
setblock 86 63 0 minecraft:coarse_dirt
setblock 86 63 1 minecraft:coarse_dirt
setblock 86 63 2 minecraft:coarse_dirt
setblock 86 63 3 minecraft:coarse_dirt
setblock 86 63 4 minecraft:coarse_dirt
setblock 87 63 -2 minecraft:coarse_dirt
setblock 87 63 -1 minecraft:coarse_dirt
setblock 87 63 0 minecraft:coarse_dirt
setblock 87 63 1 minecraft:coarse_dirt
setblock 87 63 2 minecraft:coarse_dirt
setblock 87 63 3 minecraft:coarse_dirt
setblock 87 63 4 minecraft:coarse_dirt
setblock 88 63 -2 minecraft:coarse_dirt
setblock 88 63 -1 minecraft:coarse_dirt
setblock 88 63 0 minecraft:coarse_dirt
setblock 88 63 1 minecraft:coarse_dirt
setblock 88 63 2 minecraft:coarse_dirt
setblock 88 63 3 minecraft:coarse_dirt
setblock 88 63 4 minecraft:coarse_dirt
setblock 89 63 -2 minecraft:coarse_dirt
setblock 89 63 -1 minecraft:coarse_dirt
setblock 89 63 0 minecraft:coarse_dirt
setblock 89 63 1 minecraft:coarse_dirt
setblock 89 63 2 minecraft:coarse_dirt
setblock 89 63 3 minecraft:coarse_dirt
setblock 89 63 4 minecraft:coarse_dirt
setblock 90 63 -2 minecraft:coarse_dirt
setblock 90 63 -1 minecraft:coarse_dirt
setblock 90 63 0 minecraft:coarse_dirt
setblock 90 63 1 minecraft:coarse_dirt
setblock 90 63 2 minecraft:coarse_dirt
setblock 90 63 3 minecraft:coarse_dirt
setblock 90 63 4 minecraft:coarse_dirt
setblock 91 63 -1 minecraft:coarse_dirt
setblock 91 63 0 minecraft:coarse_dirt
setblock 91 63 1 minecraft:coarse_dirt
setblock 91 63 2 minecraft:coarse_dirt
setblock 91 63 3 minecraft:coarse_dirt
