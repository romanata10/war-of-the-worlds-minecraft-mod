tag @s add bay_protagonist
scoreboard players set #owner wotw05 1
gamemode adventure @s
gamerule keepInventory true
gamerule doMobSpawning false
gamerule doDaylightCycle false
gamerule doWeatherCycle false
gamerule doFireTick false
time set 4500
weather clear
tp @s -72 64 6 180 0
execute at @s run function wotw:bay/stage/00
