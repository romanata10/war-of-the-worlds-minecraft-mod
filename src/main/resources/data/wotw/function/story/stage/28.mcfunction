scoreboard players set #stage wotw1953 28
scoreboard players set #clock wotw1953 0
spawnpoint @s -10 64 4
title @s actionbar {"translate":"objective.wotw.28"}
title @s title {"translate":"chapter.wotw.ending"}
tellraw @s {"translate":"dialogue.wotw.ending"}
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.7 0.8
