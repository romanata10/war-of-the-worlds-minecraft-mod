scoreboard players set #stage wotw05 38
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;145,64,107]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective38"}
kill @e[tag=bay_last]
kill @e[tag=bay_bird]
particle minecraft:explosion_emitter 130 66 104 0 0 0 0 1 force @s
fill 125 64 98 132 69 105 minecraft:air
summon wotw:bay_alien 130 64 104 {Tags:["bay_dying"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
tellraw @s {"translate":"bay.wotw.microbes"}
summon minecraft:villager 142 64 107 {Tags:["bay_robin"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_robin"}',CustomNameVisible:1b}
summon minecraft:villager 145 64 107 {Tags:["bay_ex"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_ex"}',CustomNameVisible:1b}
tp @e[tag=bay_rachel] 143 64 107
