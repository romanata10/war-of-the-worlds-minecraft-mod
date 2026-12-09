scoreboard players set #stage wotw05 1
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-55,64,3]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective1"}
summon wotw:sedan -55 64 3.5 {Tags:["bay_commute"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
