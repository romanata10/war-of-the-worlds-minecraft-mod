scoreboard players set #stage wotw05 3
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-24,64,14]},tracked:0b}]
spawnpoint @s -24 64 11
title @s actionbar {"translate":"bay.wotw.objective3"}
kill @e[tag=bay_husband]
kill @e[tag=bay_ex]
tp @e[tag=bay_robin] -25 64 12
tp @e[tag=bay_rachel] -22 64 15
tellraw @s {"translate":"bay.wotw.kids"}
