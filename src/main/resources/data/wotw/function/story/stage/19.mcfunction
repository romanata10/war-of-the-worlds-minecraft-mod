scoreboard players set #stage wotw1953 19
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;10,64,30]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.19"}
execute as @e[tag=lab_ship] at @s run tp @s ~10 ~0 ~12
tellraw @s {"translate":"dialogue.wotw.divert"}
