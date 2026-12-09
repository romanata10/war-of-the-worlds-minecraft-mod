scoreboard players set #stage wotw1953 19
scoreboard players set #clock wotw1953 0
title @s actionbar {"translate":"objective.wotw.19"}
execute as @e[tag=lab_ship] at @s run tp @s ~10 ~0 ~12
tellraw @s {"translate":"dialogue.wotw.divert"}
