scoreboard players set #stage wotw05 18
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;80,64,20]},tracked:0b}]
spawnpoint @s 81 64 19
title @s actionbar {"translate":"bay.wotw.objective18"}
ride @s dismount
kill @e[tag=bay_van]
kill @e[tag=bay_tripod1]
tp @e[tag=bay_rachel] 81 64 21
tp @e[tag=bay_robin] 84 64 21
