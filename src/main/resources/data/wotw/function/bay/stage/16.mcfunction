scoreboard players set #stage wotw05 16
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-23,64,13]},tracked:0b}]
spawnpoint @s -24 64 12
title @s actionbar {"translate":"bay.wotw.objective16"}
particle minecraft:explosion_emitter 45 65 0 0 0 0 0 1 force @s
fill 45 64 -5 48 68 -2 minecraft:air
