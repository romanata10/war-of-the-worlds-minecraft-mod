scoreboard players set #stage wotw05 26
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;87,64,57]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective26"}
fill 80 63 46 87 63 53 minecraft:water
tp @s 85 62 50
tp @e[tag=bay_rachel] 89 64 58
