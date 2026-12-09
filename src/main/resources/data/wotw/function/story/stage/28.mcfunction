scoreboard players set #stage wotw1953 28
scoreboard players set #clock wotw1953 0
spawnpoint @s -10 64 4
clear @s minecraft:compass[minecraft:custom_data~{wotw_route:1b}]
title @s actionbar {"translate":"objective.wotw.28"}
title @s title {"translate":"chapter.wotw.ending"}
tellraw @s {"translate":"dialogue.wotw.ending"}
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.7 0.8
