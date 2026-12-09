scoreboard players set #stage wotw1953 25
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
title @s actionbar {"translate":"objective.wotw.25"}
time set 0
summon wotw:war_machine 63 73 -18 {Tags:["wotw_scene","sick_ship"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
tellraw @s {"translate":"dialogue.wotw.dawn"}
