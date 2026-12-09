scoreboard players set #stage wotw05 22
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;82,64,42]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective22"}
tellraw @s {"translate":"bay.wotw.report"}
tp @e[tag=bay_robin] 82 64 42
tp @e[tag=bay_rachel] 83 64 42
