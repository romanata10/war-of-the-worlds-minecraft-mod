scoreboard players set #stage wotw05 7
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-31,64,5]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective7"}
kill @e[tag=bay_commute]
kill @e[tag=bay_robin]
tellraw @s {"translate":"bay.wotw.left"}
