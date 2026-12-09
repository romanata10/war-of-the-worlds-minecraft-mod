scoreboard players set #stage wotw05 28
scoreboard players set #time wotw05 0
clear @s minecraft:compass[minecraft:custom_data~{bay_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"bay.wotw.compass"}',minecraft:custom_data={bay_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;110,64,64]},tracked:0b}]
title @s actionbar {"translate":"bay.wotw.objective28"}
kill @e[tag=bay_robin]
summon minecraft:villager 113 60 68 {Tags:["bay_ogilvy"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"translate":"bay.wotw.bay_ogilvy"}',CustomNameVisible:1b}
tp @e[tag=bay_rachel] 114 60 65
