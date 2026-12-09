scoreboard players set #stage wotw05 27
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;109,64,75]},tracked:0b}]
spawnpoint @s 92 64 61
title @s actionbar {"translate":"bay.wotw.objective27"}
summon wotw:ubarpod 106 64 90 {Tags:["bay_titan0"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
summon wotw:ubarpod 121 64 90 {Tags:["bay_titan1"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
summon wotw:ubarpod 135 64 90 {Tags:["bay_titan2"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
particle minecraft:explosion_emitter 107 65 88 0 0 0 0 1 force @s
particle minecraft:explosion_emitter 120 65 88 0 0 0 0 1 force @s
particle minecraft:explosion_emitter 134 65 88 0 0 0 0 1 force @s
