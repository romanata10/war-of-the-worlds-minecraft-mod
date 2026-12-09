scoreboard players set #stage wotw05 29
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;112,60,65]},tracked:0b}]
spawnpoint @s 113 60 64
title @s actionbar {"translate":"bay.wotw.objective29"}
tellraw @s {"translate":"bay.wotw.tunnels"}
