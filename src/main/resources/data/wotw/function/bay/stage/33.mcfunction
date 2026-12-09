scoreboard players set #stage wotw05 33
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;117,64,73]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective33"}
kill @e[tag=bay_probe_hit]
kill @e[tag=bay_probe2]
summon wotw:bay_tripod 119 64 76 {Tags:["bay_capture"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
give @s minecraft:snowball[minecraft:custom_name='{"translate":"bay.wotw.charge"}',minecraft:custom_data={bay_charge:1b}] 8
