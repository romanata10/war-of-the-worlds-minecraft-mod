scoreboard players set #stage wotw05 34
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;116,64,74]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective34"}
playsound minecraft:block.glass.break master @s ~ ~ ~ 1 1
summon wotw:sedan 116 64 74 {Tags:["bay_abandoned"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
