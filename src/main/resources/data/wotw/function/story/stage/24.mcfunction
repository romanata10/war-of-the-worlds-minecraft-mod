scoreboard players set #stage wotw1953 24
scoreboard players set #clock wotw1953 0
spawnpoint @s 51 65 -24
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;50,65,-24]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.24"}
kill @e[tag=tripod]
tp @e[tag=field_doc,limit=1] 53 65 -24
