scoreboard players set #stage wotw05 4
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-22,64,29]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective4"}
tp @e[tag=bay_robin] -22 64 29
give @s minecraft:snowball[minecraft:custom_name='{"translate":"bay.wotw.ball"}',minecraft:custom_data={bay_ball:1b}] 12
