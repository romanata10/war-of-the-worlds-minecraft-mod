scoreboard players set #stage wotw05 23
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;93,64,36]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective23"}
tellraw @s {"translate":"bay.wotw.army"}
tp @e[tag=bay_rachel] 93 64 36
summon wotw:sedan 87 64 32 {Tags:["bay_stolen"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
