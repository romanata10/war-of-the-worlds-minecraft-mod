scoreboard players set #stage wotw1953 2
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;-10,64,20]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.02"}
time set 13000
effect give @s minecraft:blindness 2 0 true
execute positioned -5 64 16 run setblock ~ ~ ~ air
setblock -5 65 16 air
setblock -10 64 18 air
setblock -10 65 18 air
tellraw @s {"translate":"dialogue.wotw.evening"}
