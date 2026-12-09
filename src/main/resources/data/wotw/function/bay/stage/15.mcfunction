scoreboard players set #stage wotw05 15
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;53,64,-5]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective15"}
playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 1 0.55
