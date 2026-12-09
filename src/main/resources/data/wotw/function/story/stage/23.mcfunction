scoreboard players set #stage wotw1953 23
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;50,64,-24]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.23"}
summon wotw:old_tripod 35 64 47 {Tags:["wotw_scene","tripod","tripod_core"],Invulnerable:1b,PersistenceRequired:1b,NoGravity:1b,Silent:1b}
tellraw @s {"translate":"dialogue.wotw.tripod"}
playsound minecraft:entity.ravager.roar master @s ~ ~ ~ 1 1
