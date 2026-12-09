scoreboard players set #stage wotw05 5
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-22,64,15]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective5"}
fill -22 65 25 -18 66 25 minecraft:air
playsound minecraft:block.glass.break master @s ~ ~ ~ 1 1
