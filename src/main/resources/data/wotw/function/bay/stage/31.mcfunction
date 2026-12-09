scoreboard players set #stage wotw05 31
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
title @s actionbar {"translate":"bay.wotw.objective31"}
kill @e[tag=bay_probe1]
summon wotw:bay_alien 112 60 66 {Tags:["bay_cellar_alien"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
summon wotw:bay_alien 115 60 67 {Tags:["bay_cellar_alien"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
summon wotw:bay_alien 115 60 64 {Tags:["bay_cellar_alien"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
