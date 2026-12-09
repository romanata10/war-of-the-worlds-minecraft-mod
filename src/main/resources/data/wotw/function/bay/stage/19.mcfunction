scoreboard players set #stage wotw05 19
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;80,64,23]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective19"}
give @s minecraft:bread[minecraft:custom_name='{"translate":"bay.wotw.sandwich"}',minecraft:custom_data={bay_sandwich:1b}]
