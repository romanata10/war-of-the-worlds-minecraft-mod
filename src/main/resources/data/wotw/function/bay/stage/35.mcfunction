scoreboard players set #stage wotw05 35
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;119,82,76]},tracked:0b}]
spawnpoint @s 119 77 76
title @s actionbar {"translate":"bay.wotw.objective35"}
fill 116 76 73 121 79 79 minecraft:iron_bars hollow
setblock 119 82 76 minecraft:shroomlight
tp @e[tag=bay_rachel] 118 77 76
tp @s 119 77 76
give @s minecraft:snowball[minecraft:custom_name='{"translate":"bay.wotw.charge"}',minecraft:custom_data={bay_charge:1b}] 8
