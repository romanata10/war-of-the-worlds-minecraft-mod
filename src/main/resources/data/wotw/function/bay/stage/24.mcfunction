scoreboard players set #stage wotw05 24
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;84,64,47]},tracked:0b}]
spawnpoint @s 84 64 39
title @s actionbar {"translate":"bay.wotw.objective24"}
tellraw @s {"translate":"bay.wotw.stolen"}
