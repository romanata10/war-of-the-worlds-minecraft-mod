scoreboard players set #stage wotw1953 16
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;32,64,-17]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.16"}
kill @e[tag=probe_hit]
kill @e[tag=probe]
give @s minecraft:spyglass[minecraft:custom_name='{"translate":"item.wotw.camera"}',minecraft:custom_data={wotw_camera:1b}]
fill -14 60 -11 -11 63 -11 minecraft:air
fill -14 60 -10 -11 63 -10 minecraft:stone_bricks
fill -12 60 -11 -12 63 -11 minecraft:ladder[facing=north]
playsound minecraft:block.chain.break master @s ~ ~ ~ 1 1
tellraw @s {"translate":"dialogue.wotw.escape"}
