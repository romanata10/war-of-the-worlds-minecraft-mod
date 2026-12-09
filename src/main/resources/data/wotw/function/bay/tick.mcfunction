execute unless score #boot wotw05 matches 1.. run function wotw:bay/prepare
execute if score #boot wotw05 matches 1 run scoreboard players add #warm wotw05 1
execute if score #boot wotw05 matches 1 if score #warm wotw05 matches 25.. if loaded -96 64 -80 if loaded 159 64 143 run function wotw:bay/build
execute if score #boot wotw05 matches 3 run function wotw:bay/build_step
execute if score #boot wotw05 matches 2 unless score #owner wotw05 matches 1 as @a[limit=1] at @s run function wotw:bay/start
execute if score #owner wotw05 matches 1 as @a[tag=bay_protagonist,limit=1] at @s if dimension minecraft:overworld run function wotw:bay/update
