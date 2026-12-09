scoreboard players set #stage wotw05 32
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;114,61,64]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective32"}
kill @e[tag=bay_cellar_alien]
summon wotw:bay_probe 114 61 64 {Tags:["bay_probe2"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
summon minecraft:interaction 114 61 64 {Tags:["bay_probe_hit"],width:1.3f,height:1.2f,response:1b}
give @s minecraft:iron_axe
tp @e[tag=bay_rachel] 117 64 72
