scoreboard players set #stage wotw05 17
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;19,64,15]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective17"}
give @s minecraft:bread[minecraft:custom_name='{"translate":"bay.wotw.rations"}',minecraft:custom_data={bay_rations:1b}] 8
give @s minecraft:water_bucket
give @s minecraft:golden_apple
summon wotw:sedan 19 64 15.5 {Tags:["bay_van"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
tellraw @s {"translate":"bay.wotw.van"}
