scoreboard players set #stage wotw1953 9
scoreboard players set #clock wotw1953 0
spawnpoint @s 14 64 9
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;14,64,4]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.09"}
setblock -5 67 5 minecraft:air
setblock 5 67 5 minecraft:air
setblock 23 67 5 minecraft:air
setblock 37 67 5 minecraft:air
setblock 5 67 -6 minecraft:air
setblock 22 67 -6 minecraft:air
setblock 38 67 -6 minecraft:air
effect give @s minecraft:darkness 4 0 true
playsound minecraft:block.redstone_torch.burnout master @s ~ ~ ~ 1 1
tellraw @s {"translate":"dialogue.wotw.blackout"}
