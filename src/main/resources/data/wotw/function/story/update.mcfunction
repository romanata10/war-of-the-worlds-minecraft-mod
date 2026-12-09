scoreboard players add #clock wotw1953 1
scoreboard players operation #old wotw1953 = #stage wotw1953
execute if score #old wotw1953 matches 0 run title @s actionbar {"translate":"objective.wotw.00"}
execute if score #old wotw1953 matches 0 positioned -10 64 6 if entity @s[distance=3..24] run particle minecraft:end_rod -9.5 65.1 6.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 1 run title @s actionbar {"translate":"objective.wotw.01"}
execute if score #old wotw1953 matches 1 positioned -14 64 14 if entity @s[distance=3..24] run particle minecraft:end_rod -13.5 65.1 14.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 2 run title @s actionbar {"translate":"objective.wotw.02"}
execute if score #old wotw1953 matches 2 positioned -10 64 20 if entity @s[distance=3..24] run particle minecraft:end_rod -9.5 65.1 20.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 2 positioned -10 64 20 if entity @s[distance=..2] run function wotw:story/stage/03
execute if score #old wotw1953 matches 3 run title @s actionbar {"translate":"objective.wotw.03"}
execute if score #old wotw1953 matches 3 if score #clock wotw1953 matches 30.. run function wotw:story/stage/04
execute if score #old wotw1953 matches 3 run execute as @e[tag=meteor] at @s run tp @s ~1.7 ~-0.72 ~-0.2
execute if score #old wotw1953 matches 3 at @e[tag=meteor,limit=1] run particle minecraft:flame ~ ~ ~ .2 .2 .2 .08 12 force @s
execute if score #old wotw1953 matches 4 run title @s actionbar {"translate":"objective.wotw.04"}
execute if score #old wotw1953 matches 4 positioned -23 64 5 if entity @s[distance=3..24] run particle minecraft:end_rod -22.5 65.1 5.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 4 positioned 83 64 5 if entity @s[distance=..5] run function wotw:story/stage/05
execute if score #old wotw1953 matches 5 run title @s actionbar {"translate":"objective.wotw.05"}
execute if score #old wotw1953 matches 5 positioned 81 64 2 if entity @s[distance=3..24] run particle minecraft:end_rod 81.5 65.1 2.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 5 if data entity @s RootVehicle run ride @s dismount
execute if score #old wotw1953 matches 6 run title @s actionbar {"translate":"objective.wotw.06"}
execute if score #old wotw1953 matches 6 if score #clock wotw1953 matches 45.. run function wotw:story/stage/07
execute if score #old wotw1953 matches 6 if score #clock wotw1953 matches 20 run summon minecraft:block_display 87 65 1 {Tags:["wotw_scene","lid"],block_state:{Name:"minecraft:waxed_exposed_cut_copper"},teleport_duration:2,view_range:4f,transformation:{translation:[-1.4f,0.3f,-1.4f],scale:[2.8f,0.42f,2.8f],left_rotation:[0f,0.0f,0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
execute if score #old wotw1953 matches 6 if score #clock wotw1953 matches 21..44 run execute as @e[tag=lid] at @s run tp @s ~0.14 ~0.04 ~0.07
execute if score #old wotw1953 matches 7 run title @s actionbar {"translate":"objective.wotw.07"}
execute if score #old wotw1953 matches 7 positioned 67 64 18 if entity @s[distance=3..24] run particle minecraft:end_rod 67.5 65.1 18.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 7 positioned 67 64 18 if entity @s[distance=..4] run function wotw:story/stage/08
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 20 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 35 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 50 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 65 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 80 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 95 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 110 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 125 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 140 positioned 87 64 1 if entity @s[distance=..6] run damage @s 3 minecraft:on_fire
execute if score #old wotw1953 matches 7 if score #clock wotw1953 matches 1 run kill @e[tag=lid]
execute if score #old wotw1953 matches 8 run title @s actionbar {"translate":"objective.wotw.08"}
execute if score #old wotw1953 matches 8 positioned 14 64 11 if entity @s[distance=3..24] run particle minecraft:end_rod 14.5 65.1 11.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 8 if score #clock wotw1953 matches 1..45 run execute as @e[tag=falling] at @s run tp @s ~0.3 ~-0.55 ~0.1
execute if score #old wotw1953 matches 8 at @e[tag=falling,limit=1,sort=nearest] run particle minecraft:dust{color:[0.1,1.0,0.24],scale:1.4} ~ ~ ~ .1 1 .1 0 12 force @s
execute if score #old wotw1953 matches 8 if score #clock wotw1953 matches 46 run kill @e[tag=falling]
execute if score #old wotw1953 matches 9 run title @s actionbar {"translate":"objective.wotw.09"}
execute if score #old wotw1953 matches 9 positioned 14 64 4 if entity @s[distance=3..24] run particle minecraft:end_rod 14.5 65.1 4.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 9 positioned 14 64 4 if entity @s[distance=..2.7] run function wotw:story/stage/10
execute if score #old wotw1953 matches 10 run title @s actionbar {"translate":"objective.wotw.10"}
execute if score #old wotw1953 matches 10 positioned 52 64 -13 if entity @s[distance=3..24] run particle minecraft:end_rod 52.5 65.1 -12.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 10 if score #clock wotw1953 matches 1..55 run execute as @e[tag=response] at @s run tp @s ~0.5 ~0 ~0
execute if score #old wotw1953 matches 11 run title @s actionbar {"translate":"objective.wotw.11"}
execute if score #old wotw1953 matches 11 if score #clock wotw1953 matches 42.. run function wotw:story/stage/12
execute if score #old wotw1953 matches 11 if score #clock wotw1953 matches 1 run execute as @e[type=wotw:war_machine,tag=patrol] run data merge entity @s {CourseX:54d,CourseY:71d,CourseZ:-22d,Cruise:0.4d}
execute if score #old wotw1953 matches 12 run title @s actionbar {"translate":"objective.wotw.12"}
execute if score #old wotw1953 matches 12 positioned -10 64 10 if entity @s[distance=3..24] run particle minecraft:end_rod -9.5 65.1 10.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 12 positioned -10 64 10 if entity @s[distance=..3] run function wotw:story/stage/13
execute if score #old wotw1953 matches 13 run title @s actionbar {"translate":"objective.wotw.13"}
execute if score #old wotw1953 matches 13 positioned -37 64 -5 if entity @s[distance=3..24] run particle minecraft:end_rod -36.5 65.1 -4.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 13 positioned -37 64 -5 if entity @s[distance=..4] run function wotw:story/stage/14
execute if score #old wotw1953 matches 13 if score #clock wotw1953 matches 1 run execute as @e[type=wotw:war_machine,tag=town_ship] run data merge entity @s {CourseX:-14d,CourseY:69d,CourseZ:3d,Cruise:0.7d}
execute if score #old wotw1953 matches 14 run title @s actionbar {"translate":"objective.wotw.14"}
execute if score #old wotw1953 matches 14 positioned -21 64 -16 if entity @s[distance=3..24] run particle minecraft:end_rod -20.5 65.1 -15.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 14 positioned -20 60 -16 if entity @s[distance=..2.6] run function wotw:story/stage/15
execute if score #old wotw1953 matches 14 if score #clock wotw1953 matches 10 run execute as @e[type=wotw:war_machine,tag=fleet_0] run data merge entity @s {CourseX:-31d,CourseY:65d,CourseZ:-9d,Cruise:0.59d}
execute if score #old wotw1953 matches 14 if score #clock wotw1953 matches 15 run execute as @e[type=wotw:war_machine,tag=fleet_1] run data merge entity @s {CourseX:-23d,CourseY:67d,CourseZ:-12d,Cruise:0.52d}
execute if score #old wotw1953 matches 15 run title @s actionbar {"translate":"objective.wotw.15"}
execute if score #old wotw1953 matches 15 positioned -20 60 -18 if entity @s[distance=3..24] run particle minecraft:end_rod -19.5 61.1 -17.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 15 if items entity @s weapon.mainhand minecraft:iron_axe if data entity @e[type=minecraft:interaction,tag=probe_hit,limit=1] attack run function wotw:story/stage/16
execute if score #old wotw1953 matches 15 if score #clock wotw1953 matches 1..12 run execute as @e[tag=probe_hit] at @s run tp @s ~0 ~-0.02 ~0
execute if score #stage wotw1953 matches 15 unless items entity @s weapon.mainhand minecraft:iron_axe run data remove entity @e[tag=probe_hit,limit=1] attack
execute if score #old wotw1953 matches 16 run title @s actionbar {"translate":"objective.wotw.16"}
execute if score #old wotw1953 matches 16 positioned 32 64 -17 if entity @s[distance=3..24] run particle minecraft:end_rod 32.5 65.1 -16.5 .10 .24 .10 0 1 force @s
execute if score #stage wotw1953 matches 16 unless entity @s[nbt={Inventory:[{id:"minecraft:spyglass",components:{"minecraft:custom_data":{wotw_camera:1b}}}]}] run give @s minecraft:spyglass[minecraft:custom_name='{"translate":"item.wotw.camera"}',minecraft:custom_data={wotw_camera:1b}]
execute if score #old wotw1953 matches 17 run title @s actionbar {"translate":"objective.wotw.17"}
execute if score #old wotw1953 matches 17 positioned 32 64 -5 if entity @s[distance=3..24] run particle minecraft:end_rod 32.5 65.1 -4.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 17 positioned 32 64 -5 if entity @s[distance=..3] run function wotw:story/stage/18
execute if score #old wotw1953 matches 18 run title @s actionbar {"translate":"objective.wotw.18"}
execute if score #old wotw1953 matches 18 positioned 32 64 -5 if entity @s[distance=3..24] run particle minecraft:end_rod 32.5 65.1 -4.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 18 positioned 43 64 -2 if entity @e[type=minecraft:snowball,distance=..6] run function wotw:story/stage/19
execute if score #stage wotw1953 matches 18 unless items entity @s container.* minecraft:snowball[minecraft:custom_data~{wotw_rock:1b}] unless items entity @s weapon.mainhand minecraft:snowball[minecraft:custom_data~{wotw_rock:1b}] run give @s minecraft:snowball[minecraft:custom_name='{"translate":"item.wotw.rock"}',minecraft:custom_data={wotw_rock:1b}] 4
execute if score #old wotw1953 matches 19 run title @s actionbar {"translate":"objective.wotw.19"}
execute if score #old wotw1953 matches 19 positioned 10 64 30 if entity @s[distance=3..24] run particle minecraft:end_rod 10.5 65.1 30.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 20 run title @s actionbar {"translate":"objective.wotw.20"}
execute if score #old wotw1953 matches 20 if score #clock wotw1953 matches 60.. if items entity @s weapon.mainhand minecraft:iron_axe run function wotw:story/stage/21
execute if score #old wotw1953 matches 20 if score #clock wotw1953 matches 1..12 run execute as @e[tag=second_probe] at @s run tp @s ~0 ~-0.02 ~0
execute if score #stage wotw1953 matches 20 unless items entity @s container.* minecraft:iron_axe unless items entity @s weapon.* minecraft:iron_axe run give @s minecraft:iron_axe
execute if score #old wotw1953 matches 20 if score #clock wotw1953 matches 40 run kill @e[tag=second_probe]
execute if score #old wotw1953 matches 20 if score #clock wotw1953 matches 41 run function wotw:story/pilot
execute if score #old wotw1953 matches 21 run title @s actionbar {"translate":"objective.wotw.21"}
execute if score #old wotw1953 matches 21 positioned 19 64 26 if entity @s[distance=3..24] run particle minecraft:end_rod 19.5 65.1 26.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 21 positioned 19 71 29 if entity @e[type=minecraft:snowball,distance=..3] run function wotw:story/stage/22
execute if score #stage wotw1953 matches 21 unless items entity @s container.* minecraft:snowball[minecraft:custom_data~{wotw_grenade:1b}] unless items entity @s weapon.mainhand minecraft:snowball[minecraft:custom_data~{wotw_grenade:1b}] run give @s minecraft:snowball[minecraft:custom_name='{"translate":"item.wotw.grenade"}',minecraft:custom_data={wotw_grenade:1b}]
execute if score #stage wotw1953 matches 21 positioned 19 64 26 unless entity @s[distance=..5] run scoreboard players set @s wotw_throw 0
execute if score #old wotw1953 matches 22 run title @s actionbar {"translate":"objective.wotw.22"}
execute if score #old wotw1953 matches 22 positioned 29 64 40 if entity @s[distance=3..24] run particle minecraft:end_rod 29.5 65.1 40.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 22 if score #clock wotw1953 matches 21 run function wotw:story/roof_crash
execute if score #old wotw1953 matches 23 run title @s actionbar {"translate":"objective.wotw.23"}
execute if score #old wotw1953 matches 23 positioned 50 64 -24 if entity @s[distance=3..24] run particle minecraft:end_rod 50.5 65.1 -23.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 23 positioned 50 64 -24 if entity @s[distance=..4] run function wotw:story/stage/24
execute if score #stage wotw1953 matches 23 unless entity @e[tag=tripod_core,distance=..3] as @e[tag=tripod] at @s facing entity @a[tag=wotw_protagonist,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^.37 ~ 0
execute if score #stage wotw1953 matches 23 if entity @e[tag=tripod_core,distance=..3.5] run damage @s 2 minecraft:mob_attack
execute if score #old wotw1953 matches 23 if score #clock wotw1953 matches 1..120 as @e[tag=field_doc,limit=1] at @s facing entity @a[tag=wotw_protagonist,limit=1] feet rotated ~ 0 unless entity @a[tag=wotw_protagonist,distance=..3] if block ^ ^ ^.35 air run tp @s ^ ^ ^.35
execute if score #old wotw1953 matches 24 run title @s actionbar {"translate":"objective.wotw.24"}
execute if score #old wotw1953 matches 24 positioned 50 65 -24 if entity @s[distance=3..24] run particle minecraft:end_rod 50.5 66.1 -23.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 25 run title @s actionbar {"translate":"objective.wotw.25"}
execute if score #old wotw1953 matches 25 if score #clock wotw1953 matches 48.. run function wotw:story/stage/26
execute if score #old wotw1953 matches 25 if score #clock wotw1953 matches 1..17 run execute as @e[tag=sick_ship] at @s run tp @s ~-0.03 ~-0.37 ~0
execute if score #old wotw1953 matches 25 if score #clock wotw1953 matches 18..47 run execute as @e[tag=sick_ship] at @s run tp @s ~0 ~-0.09 ~0
execute if score #old wotw1953 matches 26 run title @s actionbar {"translate":"objective.wotw.26"}
execute if score #old wotw1953 matches 26 positioned 63 64 -18 if entity @s[distance=3..24] run particle minecraft:end_rod 63.5 65.1 -17.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 26 positioned 63 64 -18 if entity @s[distance=..4] run function wotw:story/stage/27
execute if score #old wotw1953 matches 27 run title @s actionbar {"translate":"objective.wotw.27"}
execute if score #old wotw1953 matches 27 positioned -10 64 10 if entity @s[distance=3..24] run particle minecraft:end_rod -9.5 65.1 10.5 .10 .24 .10 0 1 force @s
execute if score #old wotw1953 matches 27 positioned -10 64 10 if entity @s[distance=..4] run function wotw:story/stage/28
execute if score #old wotw1953 matches 28 run title @s actionbar {"translate":"objective.wotw.28"}
