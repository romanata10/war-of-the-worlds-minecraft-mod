scoreboard players set #stage wotw1953 2
scoreboard players set #clock wotw1953 0
title @s actionbar {"translate":"objective.wotw.02"}
time set 12500
effect give @s minecraft:blindness 2 0 true
execute positioned -5 64 16 run setblock ~ ~ ~ air
setblock -5 65 16 air
setblock -10 64 18 air
setblock -10 65 18 air
tellraw @s {"translate":"dialogue.wotw.evening"}
