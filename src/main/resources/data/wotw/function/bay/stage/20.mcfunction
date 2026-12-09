scoreboard players set #stage wotw05 20
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
title @s actionbar {"translate":"bay.wotw.objective20"}
time set 16000
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 0.52
particle minecraft:explosion_emitter 85 70 25 0 0 0 0 1 force @s
effect give @s minecraft:blindness 2 0 true
