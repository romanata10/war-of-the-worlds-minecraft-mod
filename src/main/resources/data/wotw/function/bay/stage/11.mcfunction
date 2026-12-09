scoreboard players set #stage wotw05 11
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
title @s actionbar {"translate":"bay.wotw.objective11"}
tp @e[tag=bay_rachel] -22 68 22
playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1 0.65
