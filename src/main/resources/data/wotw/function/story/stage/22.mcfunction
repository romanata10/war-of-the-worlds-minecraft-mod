scoreboard players set #stage wotw1953 22
scoreboard players set #clock wotw1953 0
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
give @s minecraft:compass[minecraft:custom_name='{"translate":"item.wotw.route"}',minecraft:custom_data={wotw_route:1b},minecraft:lodestone_tracker={target:{dimension:"minecraft:overworld",pos:[I;29,64,40]},tracked:0b}]
title @s actionbar {"translate":"objective.wotw.22"}
execute as @e[type=wotw:war_machine,tag=pilot_ship] run data merge entity @s {CourseX:19d,CourseY:66d,CourseZ:29d,Cruise:0.46d}
fill 10 68 26 18 72 36 minecraft:air
particle minecraft:explosion_emitter 19 70 29 0 0 0 0 1 force @s
playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 1
summon minecraft:villager 29 64 40 {Tags:["wotw_scene","field_doc"],CustomName:'{"translate":"actor.wotw.field_doc"}',CustomNameVisible:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Invulnerable:1b}
