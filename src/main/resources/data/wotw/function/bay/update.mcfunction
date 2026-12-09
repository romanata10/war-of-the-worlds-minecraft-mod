scoreboard players add #time wotw05 1
scoreboard players operation #old wotw05 = #stage wotw05
execute if score #old wotw05 matches 0 run title @s actionbar {"translate":"bay.wotw.objective0"}
execute if score #old wotw05 matches 0 positioned -73 65 4 if entity @s[distance=3..22] run particle minecraft:end_rod -72.5 66.1 4.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 1 run title @s actionbar {"translate":"bay.wotw.objective1"}
execute if score #old wotw05 matches 1 positioned -25 64 4 if entity @s[distance=..5] run function wotw:bay/stage/02
execute if score #old wotw05 matches 1 positioned -55 64 3 if entity @s[distance=3..22] run particle minecraft:end_rod -54.5 65.1 3.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 2 run title @s actionbar {"translate":"bay.wotw.objective2"}
execute if score #old wotw05 matches 2 positioned -25 64 7 if entity @s[distance=3..22] run particle minecraft:end_rod -24.5 65.1 7.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 3 run title @s actionbar {"translate":"bay.wotw.objective3"}
execute if score #old wotw05 matches 3 positioned -24 64 14 if entity @s[distance=..3] run function wotw:bay/stage/04
execute if score #old wotw05 matches 3 positioned -24 64 14 if entity @s[distance=3..22] run particle minecraft:end_rod -23.5 65.1 14.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 4 run title @s actionbar {"translate":"bay.wotw.objective4"}
execute if score #old wotw05 matches 4 positioned -20 65 25 if entity @e[type=minecraft:snowball,distance=..2.5,nbt={Item:{components:{"minecraft:custom_data":{bay_ball:1b}}}}] run function wotw:bay/stage/05
execute if score #old wotw05 matches 4 positioned -22 64 29 if entity @s[distance=3..22] run particle minecraft:end_rod -21.5 65.1 29.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 5 run title @s actionbar {"translate":"bay.wotw.objective5"}
execute if score #old wotw05 matches 5 positioned -22 64 15 if entity @s[distance=3..22] run particle minecraft:end_rod -21.5 65.1 15.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 6 run title @s actionbar {"translate":"bay.wotw.objective6"}
execute if score #old wotw05 matches 6 positioned -21 64 12 if entity @s[distance=3..22] run particle minecraft:end_rod -20.5 65.1 12.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 7 run title @s actionbar {"translate":"bay.wotw.objective7"}
execute if score #old wotw05 matches 7 positioned -31 64 5 if entity @s[distance=..3] run function wotw:bay/stage/08
execute if score #old wotw05 matches 7 positioned -31 64 5 if entity @s[distance=3..22] run particle minecraft:end_rod -30.5 65.1 5.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 8 run title @s actionbar {"translate":"bay.wotw.objective8"}
execute if score #old wotw05 matches 8 positioned -23 64 29 if entity @s[distance=..4] run function wotw:bay/stage/09
execute if score #old wotw05 matches 8 positioned -23 64 29 if entity @s[distance=3..22] run particle minecraft:end_rod -22.5 65.1 29.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 9 run title @s actionbar {"translate":"bay.wotw.objective9"}
execute if score #old wotw05 matches 9 if score #time wotw05 matches 52.. run function wotw:bay/stage/10
execute if score #old wotw05 matches 10 run title @s actionbar {"translate":"bay.wotw.objective10"}
execute if score #old wotw05 matches 10 positioned -21 68 22 if entity @s[distance=..4] run function wotw:bay/stage/11
execute if score #old wotw05 matches 10 positioned -20 68 14 if entity @s[distance=3..22] run particle minecraft:end_rod -19.5 69.1 14.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 11 run title @s actionbar {"translate":"bay.wotw.objective11"}
execute if score #old wotw05 matches 11 if score #time wotw05 matches 112.. run function wotw:bay/stage/12
execute if score #old wotw05 matches 12 run title @s actionbar {"translate":"bay.wotw.objective12"}
execute if score #old wotw05 matches 12 positioned -24 64 13 if entity @s[distance=3..22] run particle minecraft:end_rod -23.5 65.1 13.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 13 run title @s actionbar {"translate":"bay.wotw.objective13"}
execute if score #old wotw05 matches 13 positioned 39 64 5 if entity @s[distance=..5] run function wotw:bay/stage/14
execute if score #old wotw05 matches 13 positioned 37 64 5 if entity @s[distance=3..22] run particle minecraft:end_rod 37.5 65.1 5.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 14 run title @s actionbar {"translate":"bay.wotw.objective14"}
execute if score #old wotw05 matches 14 if score #time wotw05 matches 66.. run function wotw:bay/stage/15
execute if score #old wotw05 matches 15 run title @s actionbar {"translate":"bay.wotw.objective15"}
execute if score #old wotw05 matches 15 positioned 52 64 -5 if entity @s[distance=..5] run function wotw:bay/stage/16
execute if score #old wotw05 matches 15 positioned 53 64 -5 if entity @s[distance=3..22] run particle minecraft:end_rod 53.5 65.1 -4.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 16 run title @s actionbar {"translate":"bay.wotw.objective16"}
execute if score #old wotw05 matches 16 positioned -23 64 13 if entity @s[distance=..4] run function wotw:bay/stage/17
execute if score #old wotw05 matches 16 positioned -23 64 13 if entity @s[distance=3..22] run particle minecraft:end_rod -22.5 65.1 13.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 17 run title @s actionbar {"translate":"bay.wotw.objective17"}
execute if score #old wotw05 matches 17 positioned 74 64 15 if entity @s[distance=..5] run function wotw:bay/stage/18
execute if score #old wotw05 matches 17 positioned 19 64 15 if entity @s[distance=3..22] run particle minecraft:end_rod 19.5 65.1 15.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 18 run title @s actionbar {"translate":"bay.wotw.objective18"}
execute if score #old wotw05 matches 18 positioned 80 64 20 if entity @s[distance=3..22] run particle minecraft:end_rod 80.5 65.1 20.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 19 run title @s actionbar {"translate":"bay.wotw.objective19"}
execute if score #old wotw05 matches 19 positioned 80 64 23 if entity @s[distance=3..22] run particle minecraft:end_rod 80.5 65.1 23.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 20 run title @s actionbar {"translate":"bay.wotw.objective20"}
execute if score #old wotw05 matches 20 if score #time wotw05 matches 34.. run function wotw:bay/stage/21
execute if score #old wotw05 matches 21 run title @s actionbar {"translate":"bay.wotw.objective21"}
execute if score #old wotw05 matches 21 positioned 77 64 31 if entity @s[distance=3..22] run particle minecraft:end_rod 77.5 65.1 31.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 22 run title @s actionbar {"translate":"bay.wotw.objective22"}
execute if score #old wotw05 matches 22 positioned 82 64 42 if entity @s[distance=3..22] run particle minecraft:end_rod 82.5 65.1 42.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 23 run title @s actionbar {"translate":"bay.wotw.objective23"}
execute if score #old wotw05 matches 23 positioned 93 64 36 if entity @s[distance=3..22] run particle minecraft:end_rod 93.5 65.1 36.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 24 run title @s actionbar {"translate":"bay.wotw.objective24"}
execute if score #old wotw05 matches 24 positioned 84 64 47 if entity @s[distance=..4] run function wotw:bay/stage/25
execute if score #old wotw05 matches 24 positioned 84 64 47 if entity @s[distance=3..22] run particle minecraft:end_rod 84.5 65.1 47.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 25 run title @s actionbar {"translate":"bay.wotw.objective25"}
execute if score #old wotw05 matches 25 if score #time wotw05 matches 35.. run function wotw:bay/stage/26
execute if score #old wotw05 matches 26 run title @s actionbar {"translate":"bay.wotw.objective26"}
execute if score #old wotw05 matches 26 positioned 87 64 57 if entity @s[distance=..6] run function wotw:bay/stage/27
execute if score #old wotw05 matches 26 positioned 87 64 57 if entity @s[distance=3..22] run particle minecraft:end_rod 87.5 65.1 57.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 27 run title @s actionbar {"translate":"bay.wotw.objective27"}
execute if score #old wotw05 matches 27 positioned 109 64 75 if entity @s[distance=..9] run function wotw:bay/stage/28
execute if score #old wotw05 matches 27 positioned 109 64 75 if entity @s[distance=3..22] run particle minecraft:end_rod 109.5 65.1 75.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 28 run title @s actionbar {"translate":"bay.wotw.objective28"}
execute if score #old wotw05 matches 28 positioned 110 64 64 if entity @s[distance=3..22] run particle minecraft:end_rod 110.5 65.1 64.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 29 run title @s actionbar {"translate":"bay.wotw.objective29"}
execute if score #old wotw05 matches 29 positioned 112 60 65 if entity @s[distance=3..22] run particle minecraft:end_rod 112.5 61.1 65.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 30 run title @s actionbar {"translate":"bay.wotw.objective30"}
execute if score #old wotw05 matches 30 if score #time wotw05 matches 68.. run function wotw:bay/stage/31
execute if score #old wotw05 matches 31 run title @s actionbar {"translate":"bay.wotw.objective31"}
execute if score #old wotw05 matches 31 if score #time wotw05 matches 69.. run function wotw:bay/stage/32
execute if score #old wotw05 matches 32 run title @s actionbar {"translate":"bay.wotw.objective32"}
execute if score #old wotw05 matches 32 if data entity @e[tag=bay_probe_hit,limit=1] attack if items entity @s weapon.mainhand minecraft:iron_axe run function wotw:bay/stage/33
execute if score #old wotw05 matches 32 positioned 114 61 64 if entity @s[distance=3..22] run particle minecraft:end_rod 114.5 62.1 64.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 33 run title @s actionbar {"translate":"bay.wotw.objective33"}
execute if score #old wotw05 matches 33 positioned 117 66 73 if entity @e[type=minecraft:snowball,distance=..5,nbt={Item:{components:{"minecraft:custom_data":{bay_charge:1b}}}}] run function wotw:bay/stage/34
execute if score #old wotw05 matches 33 positioned 117 64 73 if entity @s[distance=3..22] run particle minecraft:end_rod 117.5 65.1 73.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 34 run title @s actionbar {"translate":"bay.wotw.objective34"}
execute if score #old wotw05 matches 34 positioned 116 64 74 if entity @s[distance=..3] run function wotw:bay/stage/35
execute if score #old wotw05 matches 34 positioned 116 64 74 if entity @s[distance=3..22] run particle minecraft:end_rod 116.5 65.1 74.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 35 run title @s actionbar {"translate":"bay.wotw.objective35"}
execute if score #old wotw05 matches 35 positioned 119 82 76 if entity @e[type=minecraft:snowball,distance=..4,nbt={Item:{components:{"minecraft:custom_data":{bay_charge:1b}}}}] run function wotw:bay/stage/36
execute if score #old wotw05 matches 35 positioned 119 82 76 if entity @s[distance=3..22] run particle minecraft:end_rod 119.5 83.1 76.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 36 run title @s actionbar {"translate":"bay.wotw.objective36"}
execute if score #old wotw05 matches 36 positioned 120 64 101 if entity @s[distance=3..22] run particle minecraft:end_rod 120.5 65.1 101.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 37 run title @s actionbar {"translate":"bay.wotw.objective37"}
execute if score #old wotw05 matches 37 if score #time wotw05 matches 50.. run function wotw:bay/stage/38
execute if score #old wotw05 matches 38 run title @s actionbar {"translate":"bay.wotw.objective38"}
execute if score #old wotw05 matches 38 positioned 145 64 107 if entity @s[distance=3..22] run particle minecraft:end_rod 145.5 65.1 107.5 .1 .2 .1 0 1 force @s
execute if score #old wotw05 matches 39 run title @s actionbar {"translate":"bay.wotw.objective39"}
execute if score #stage wotw05 matches 33 unless items entity @s container.* minecraft:snowball[minecraft:custom_data~{bay_charge:1b}] unless items entity @s weapon.* minecraft:snowball[minecraft:custom_data~{bay_charge:1b}] run give @s minecraft:snowball[minecraft:custom_name='{"translate":"bay.wotw.charge"}',minecraft:custom_data={bay_charge:1b}] 4
execute if score #stage wotw05 matches 35 unless items entity @s container.* minecraft:snowball[minecraft:custom_data~{bay_charge:1b}] unless items entity @s weapon.* minecraft:snowball[minecraft:custom_data~{bay_charge:1b}] run give @s minecraft:snowball[minecraft:custom_name='{"translate":"bay.wotw.charge"}',minecraft:custom_data={bay_charge:1b}] 4
execute if score #stage wotw05 matches 4 unless items entity @s container.* minecraft:snowball[minecraft:custom_data~{bay_ball:1b}] unless items entity @s weapon.* minecraft:snowball[minecraft:custom_data~{bay_ball:1b}] run give @s minecraft:snowball[minecraft:custom_name='{"translate":"bay.wotw.ball"}',minecraft:custom_data={bay_ball:1b}] 6
execute if score #old wotw05 matches 9 if score #time wotw05 matches 4 run function wotw:bay/lightning
execute if score #old wotw05 matches 9 if score #time wotw05 matches 13 run function wotw:bay/lightning
execute if score #old wotw05 matches 9 if score #time wotw05 matches 23 run function wotw:bay/lightning
execute if score #old wotw05 matches 9 if score #time wotw05 matches 35 run function wotw:bay/lightning
execute if score #old wotw05 matches 9 if score #time wotw05 matches 47 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 5 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 10 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 15 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 20 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 25 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 30 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 35 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 40 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 45 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 50 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 55 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 60 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 65 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 70 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 75 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 80 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 85 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 90 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 95 run function wotw:bay/lightning
execute if score #old wotw05 matches 11 if score #time wotw05 matches 100 run function wotw:bay/lightning
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 55.00 93 3.00 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 51.26 94 10.71 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 41.78 93 14.82 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 31.00 94 13.39 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 23.96 93 7.10 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 23.96 94 -1.10 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 31.00 93 -7.39 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 41.78 94 -8.82 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 9 run particle minecraft:large_smoke 51.26 93 -4.71 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 55.00 93 3.00 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 51.26 94 10.71 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 41.78 93 14.82 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 31.00 94 13.39 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 23.96 93 7.10 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 23.96 94 -1.10 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 31.00 93 -7.39 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 41.78 94 -8.82 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 11 run particle minecraft:large_smoke 51.26 93 -4.71 4 3 4 .02 8 force @s
execute if score #old wotw05 matches 14 if score #time wotw05 matches 6 run summon minecraft:block_display 37 54 0 {Tags:["wotw_scene","bay_leg"],block_state:{Name:"minecraft:polished_deepslate"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.23f,0f,-0.23f],scale:[0.46f,13f,0.46f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
execute if score #old wotw05 matches 14 if score #time wotw05 matches 15 run summon minecraft:block_display 43 54 2 {Tags:["wotw_scene","bay_leg"],block_state:{Name:"minecraft:polished_deepslate"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.23f,0f,-0.23f],scale:[0.46f,13f,0.46f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
execute if score #old wotw05 matches 14 if score #time wotw05 matches 24 run summon minecraft:block_display 40 54 7 {Tags:["wotw_scene","bay_leg"],block_state:{Name:"minecraft:polished_deepslate"},teleport_duration:2,view_range:4f,transformation:{translation:[-0.23f,0f,-0.23f],scale:[0.46f,13f,0.46f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
execute if score #old wotw05 matches 14 if score #time wotw05 matches 19 run fill 31 72 -12 34 82 -8 minecraft:air
execute if score #old wotw05 matches 14 if score #time wotw05 matches 20 run particle minecraft:explosion_emitter 32 72 -10 0 0 0 0 1 force @s
execute if score #old wotw05 matches 14 if score #time wotw05 matches 29 run tp @e[tag=bay_fallen_car] 49 68 4
execute if score #old wotw05 matches 14 if score #time wotw05 matches 31 run summon wotw:bay_tripod 40 52 2 {Tags:["bay_tripod1"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}
execute if score #old wotw05 matches 14 if score #time wotw05 matches 32 run data merge entity @e[tag=bay_tripod1,limit=1] {CourseX:40d,CourseY:64d,CourseZ:2d,Cruise:.58d}
execute if score #old wotw05 matches 14 if score #time wotw05 matches 57 run kill @e[tag=bay_leg]
execute if score #old wotw05 matches 15 if score #time wotw05 matches 2 run data merge entity @e[tag=bay_tripod1,limit=1] {CourseX:42d,CourseY:64d,CourseZ:19d,Cruise:.32d}
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^0.73 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^1.47 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^2.20 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^2.93 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^3.67 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^4.40 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^5.13 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^5.87 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^6.60 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^7.33 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^8.07 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^8.80 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^9.53 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^10.27 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 13 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 46 64 1 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^11.00 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^0.73 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^1.47 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^2.20 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^2.93 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^3.67 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^4.40 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^5.13 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^5.87 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^6.60 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^7.33 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^8.07 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^8.80 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^9.53 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^10.27 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 36 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 48 65 4 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^11.00 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^0.73 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^1.47 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^2.20 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^2.93 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^3.67 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^4.40 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^5.13 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^5.87 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^6.60 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^7.33 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^8.07 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^8.80 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^9.53 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^10.27 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run execute at @e[tag=bay_tripod1,limit=1] positioned ~ ~12 ~ facing 25 65 13 run particle minecraft:dust{color:[0.62,0.88,1.0],scale:1.8} ^ ^ ^11.00 .12 .12 .12 0 3 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 125.00 69 90.00 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 124.80 69 91.24 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 124.24 69 92.35 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 123.35 69 93.24 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 122.24 69 93.80 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 121.00 69 94.00 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 119.76 69 93.80 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 118.65 69 93.24 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 117.76 69 92.35 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 117.20 69 91.24 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 117.00 69 90.00 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 117.20 69 88.76 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 117.76 69 87.65 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 118.65 69 86.76 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 119.76 69 86.20 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 121.00 69 86.00 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 122.24 69 86.20 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 123.35 69 86.76 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 124.24 69 87.65 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 12 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 124.80 69 88.76 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 123.00 69 76.00 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 122.80 69 77.24 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 122.24 69 78.35 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 121.35 69 79.24 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 120.24 69 79.80 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 119.00 69 80.00 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 117.76 69 79.80 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 116.65 69 79.24 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 115.76 69 78.35 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 115.20 69 77.24 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 115.00 69 76.00 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 115.20 69 74.76 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 115.76 69 73.65 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 116.65 69 72.76 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 117.76 69 72.20 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 119.00 69 72.00 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 120.24 69 72.20 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 121.35 69 72.76 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 122.24 69 73.65 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 34 if score #time wotw05 matches 1 run particle minecraft:dust{color:[0.13,0.52,1.0],scale:1.6} 122.80 69 74.76 .15 1 .15 0 8 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 10 run particle minecraft:explosion_emitter 39 65 6 0 0 0 0 1 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 10 run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 0.75
execute if score #old wotw05 matches 15 if score #time wotw05 matches 34 run particle minecraft:explosion_emitter 45 66 0 0 0 0 0 1 force @s
execute if score #old wotw05 matches 15 if score #time wotw05 matches 34 run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 0.75
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run particle minecraft:explosion_emitter 25 65 13 0 0 0 0 1 force @s
execute if score #old wotw05 matches 17 if score #time wotw05 matches 30 run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 0.75
execute if score #old wotw05 matches 27 if score #time wotw05 matches 14 run particle minecraft:explosion_emitter 107 65 89 0 0 0 0 1 force @s
execute if score #old wotw05 matches 27 if score #time wotw05 matches 14 run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 0.75
execute if score #old wotw05 matches 37 if score #time wotw05 matches 20 run particle minecraft:explosion_emitter 130 75 105 0 0 0 0 1 force @s
execute if score #old wotw05 matches 37 if score #time wotw05 matches 20 run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 0.75
execute if score #old wotw05 matches 30 if score #time wotw05 matches 1 run data merge entity @e[tag=bay_probe1,limit=1] {CourseX:115d,CourseY:61d,CourseZ:66d,Cruise:.34d}
execute if score #old wotw05 matches 32 if score #time wotw05 matches 1 run data merge entity @e[tag=bay_probe2,limit=1] {CourseX:114d,CourseY:61d,CourseZ:64d,Cruise:.34d}
execute if score #old wotw05 matches 25 if score #time wotw05 matches 1 run data merge entity @e[tag=bay_ferry0,limit=1] {CourseX:91d,CourseY:64d,CourseZ:51d,Cruise:.34d}
execute if score #old wotw05 matches 25 if score #time wotw05 matches 1 run data merge entity @e[tag=bay_ferry1,limit=1] {CourseX:99d,CourseY:64d,CourseZ:49d,Cruise:.34d}
execute if score #old wotw05 matches 25 if score #time wotw05 matches 1 run data merge entity @e[tag=bay_ferry2,limit=1] {CourseX:108d,CourseY:64d,CourseZ:46d,Cruise:.34d}
execute if score #old wotw05 matches 27 if score #time wotw05 matches 1 run data merge entity @e[tag=bay_titan0,limit=1] {CourseX:107d,CourseY:64d,CourseZ:80d,Cruise:.34d}
execute if score #old wotw05 matches 27 if score #time wotw05 matches 1 run data merge entity @e[tag=bay_titan1,limit=1] {CourseX:121d,CourseY:64d,CourseZ:81d,Cruise:.34d}
execute if score #old wotw05 matches 27 if score #time wotw05 matches 1 run data merge entity @e[tag=bay_titan2,limit=1] {CourseX:132d,CourseY:64d,CourseZ:81d,Cruise:.34d}
execute if score #old wotw05 matches 24 if score #time wotw05 matches 1 run fill 91 65 43 98 67 43 minecraft:black_concrete
execute if score #old wotw05 matches 24 if score #time wotw05 matches 2 run fill 91 68 43 98 68 43 minecraft:fire
execute if score #old wotw05 matches 24 if score #time wotw05 matches 4 run playsound minecraft:entity.minecart.riding master @s ~ ~ ~ 1 0.5
