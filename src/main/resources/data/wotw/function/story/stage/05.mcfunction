scoreboard players set #stage wotw1953 5
scoreboard players set #clock wotw1953 0
spawnpoint @s 81 64 6
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;81,64,2]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.05"}
tellraw @s {"translate":"dialogue.wotw.crater"}
