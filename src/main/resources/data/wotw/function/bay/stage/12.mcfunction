scoreboard players set #stage wotw05 12
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-24,64,13]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective12"}
summon minecraft:villager -24 64 13 {Tags:["bay_robin"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_robin"}',CustomNameVisible:1b}
tellraw @s {"translate":"bay.wotw.returned"}
