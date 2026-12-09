scoreboard players set #stage wotw05 8
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-23,64,29]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective8"}
weather thunder
time set 12500
tp @e[tag=bay_rachel] -22 64 28
