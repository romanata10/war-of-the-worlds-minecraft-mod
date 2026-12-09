execute unless score #boot wotw1953 matches 1.. in minecraft:overworld run function wotw:story/prepare
execute if score #boot wotw1953 matches 1 run scoreboard players add #wait wotw1953 1
execute if score #boot wotw1953 matches 1 if score #wait wotw1953 matches 40.. in minecraft:overworld if loaded -64 64 -64 if loaded 143 64 -64 if loaded -64 64 79 if loaded 143 64 79 run function wotw:story/build
execute if score #boot wotw1953 matches 2 unless score #owner wotw1953 matches 1 as @a[limit=1] in minecraft:overworld run function wotw:story/start
execute if score #owner wotw1953 matches 1 as @a[tag=wotw_protagonist,limit=1] at @s if dimension minecraft:overworld run function wotw:story/update
