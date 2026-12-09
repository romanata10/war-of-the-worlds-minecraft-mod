scoreboard players set #stage wotw05 13
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;37,64,5]},tracked:0b}]
spawnpoint @s 35 64 5
title @s actionbar {"translate":"bay.wotw.objective13"}
weather clear
fill 39 62 -3 40 63 8 minecraft:air
summon wotw:sedan 43 64 6 {Tags:["bay_fallen_car"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
