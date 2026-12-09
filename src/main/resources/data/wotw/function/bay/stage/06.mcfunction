scoreboard players set #stage wotw05 6
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-21,64,12]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective6"}
tellraw @s {"translate":"bay.wotw.splinter"}
