scoreboard players set #stage wotw05 30
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
title @s actionbar {"translate":"bay.wotw.objective30"}
time set 3000
fill 104 64 67 104 64 72 minecraft:crimson_roots
fill 106 64 67 106 64 72 minecraft:crimson_roots
fill 108 64 67 108 64 72 minecraft:crimson_roots
fill 110 64 67 110 64 72 minecraft:crimson_roots
fill 112 64 67 112 64 72 minecraft:crimson_roots
fill 114 64 67 114 64 72 minecraft:crimson_roots
fill 116 64 67 116 64 72 minecraft:crimson_roots
fill 118 64 67 118 64 72 minecraft:crimson_roots
fill 120 64 67 120 64 72 minecraft:crimson_roots
fill 122 64 67 122 64 72 minecraft:crimson_roots
summon wotw:bay_probe 111 61 66 {Tags:["bay_probe1"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1 0.65
