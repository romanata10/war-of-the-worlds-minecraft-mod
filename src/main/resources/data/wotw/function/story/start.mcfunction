tag @s add wotw_protagonist
scoreboard players set #owner wotw1953 1
gamerule keepInventory true
gamerule doMobSpawning false
gamerule doDaylightCycle false
gamerule doWeatherCycle false
time set 1000
weather clear
gamemode adventure @s
tp @s -10 64 14 180 0
execute at @s run function wotw:story/stage/00
