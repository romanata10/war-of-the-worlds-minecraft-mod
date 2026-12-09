scoreboard players set #stage wotw05 36
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;120,64,101]},tracked:0b}]
spawnpoint @s 117 64 84
title @s actionbar {"translate":"bay.wotw.objective36"}
kill @e[tag=bay_capture]
fill 116 76 73 121 82 79 minecraft:air
particle minecraft:explosion_emitter 119 80 76 0 0 0 0 1 force @s
fill 112 64 77 119 67 82 minecraft:oak_leaves[persistent=true]
tp @s 116 68 79
tp @e[tag=bay_rachel] 117 64 84
summon minecraft:villager 120 64 101 {Tags:["bay_officer"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_officer"}',CustomNameVisible:1b}
summon wotw:bay_tripod 130 64 104 {Tags:["bay_last"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
