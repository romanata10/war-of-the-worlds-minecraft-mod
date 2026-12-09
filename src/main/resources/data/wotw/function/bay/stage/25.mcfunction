scoreboard players set #stage wotw05 25
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
title @s actionbar {"translate":"bay.wotw.objective25"}
summon wotw:bay_tripod 95 64 56 {Tags:["bay_ferry0"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
summon wotw:bay_tripod 106 64 60 {Tags:["bay_ferry1"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
summon wotw:bay_tripod 117 64 64 {Tags:["bay_ferry2"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
playsound minecraft:entity.warden.roar master @s ~ ~ ~ 1 0.5
