scoreboard players set #stage wotw05 21
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;77,64,31]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective21"}
time set 1000
fill 84 67 22 88 74 30 minecraft:air
fill 86 64 30 95 64 32 minecraft:iron_block
fill 92 64 26 93 65 37 minecraft:iron_block
setblock 89 65 31 minecraft:fire
summon wotw:sedan 76 64 31 {Tags:["bay_tv"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
summon minecraft:villager 77 64 31 {Tags:["bay_reporter"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_reporter"}',CustomNameVisible:1b}
