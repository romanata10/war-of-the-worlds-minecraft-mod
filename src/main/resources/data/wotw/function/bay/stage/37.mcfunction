scoreboard players set #stage wotw05 37
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
title @s actionbar {"translate":"bay.wotw.objective37"}
tellraw @s {"translate":"bay.wotw.birds"}
summon minecraft:parrot 127 79 104 {NoAI:1b,Tags:["bay_bird"]}
summon minecraft:parrot 129 79 104 {NoAI:1b,Tags:["bay_bird"]}
summon minecraft:parrot 130 79 104 {NoAI:1b,Tags:["bay_bird"]}
summon minecraft:parrot 132 79 104 {NoAI:1b,Tags:["bay_bird"]}
