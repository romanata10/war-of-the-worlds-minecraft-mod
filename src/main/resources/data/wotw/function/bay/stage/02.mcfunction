scoreboard players set #stage wotw05 2
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-25,64,7]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective2"}
ride @s dismount
summon minecraft:villager -25 64 7 {Tags:["bay_ex"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_ex"}',CustomNameVisible:1b}
summon minecraft:villager -27 64 7 {Tags:["bay_robin"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_robin"}',CustomNameVisible:1b}
summon minecraft:villager -22 64 7 {Tags:["bay_rachel"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_rachel"}',CustomNameVisible:1b}
summon minecraft:villager -20 64 7 {Tags:["bay_husband"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_husband"}',CustomNameVisible:1b}
