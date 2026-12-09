scoreboard players set #stage wotw05 39
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
title @s actionbar {"translate":"bay.wotw.objective39"}
tellraw @s {"translate":"bay.wotw.ending"}
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
