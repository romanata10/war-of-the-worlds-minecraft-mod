scoreboard players set #stage wotw1953 0
scoreboard players set #clock wotw1953 0
spawnpoint @s -10 64 14
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-10,64,6]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.00"}
title @s title {"translate":"chapter.wotw.morning"}
