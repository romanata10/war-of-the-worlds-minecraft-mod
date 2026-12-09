"""2005: an independent scenario, map, set of actors, and save-game state."""
import json
import math


def generate(fn, tr, fill, block, house, display):
    q='wotw05'
    def set_(key,n): return f'scoreboard players set #{key} {q} {n}'
    def is_(key,n): return f'score #{key} {q} matches {n}'
    def run(name): return f'function wotw:bay/{name}'
    def txt(key,ru,en): return tr('bay.wotw.'+key,ru,en)
    def say(key,ru,en): return 'tellraw @s '+txt(key,ru,en)
    def at(x,y,z,r=3): return f'positioned {x} {y} {z} if entity @s[distance=..{r}]'
    def wait(n): return 'if '+is_('time',f'{n}..')
    def fireball(x,y,z): return f'particle minecraft:explosion_emitter {x} {y} {z} 0 0 0 0 1 force @s'
    def sound(s,p=1): return f'playsound minecraft:{s} master @s ~ ~ ~ 1 {p}'
    def move(tag,x,y,z): return f'tp @e[tag={tag}] {x} {y} {z}'
    def remove(tag): return f'kill @e[tag={tag}]'
    def actor(role,x,y,z,ru,en):
        name=txt(role,ru,en)
        return f"summon minecraft:villager {x} {y} {z} {{Tags:[\"{role}\"],NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{name}',CustomNameVisible:1b}}"
    def machine(kind,role,x,y,z):
        return f'summon wotw:{kind} {x} {y} {z} {{Tags:["{role}"],Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Silent:1b}}'
    def vehicle(role,x,z): return machine('sedan',role,x,64,z)
    def item(kind,name,ru,en): return f"minecraft:{kind}[minecraft:custom_name='{txt(name,ru,en)}',minecraft:custom_data={{bay_{name}:1b}}]"
    def throw_at(kind,x,y,z,r):
        return f'positioned {x} {y} {z} if entity @e[type=minecraft:snowball,distance=..{r},nbt={{Item:{{components:{{"minecraft:custom_data":{{bay_{kind}:1b}}}}}}}}]'
    tr('screen.wotw.2005','Война миров (2005)','War of the Worlds (2005)')
    tr('screen.wotw.selected2005','История: Война миров (2005)','Story: War of the Worlds (2005)')
    tr('screen.wotw.campaign_info','Две одиночные кампании: 1953 и 2005','Two single-player campaigns: 1953 and 2005')
    for id,ru,en in [('bay_tripod','Тринога 2005','2005 tripod'),('ubarpod','Титан UBARPOD','UBARPOD titan'),('bay_probe','Разведчик PROBE','PROBE scout'),('bay_alien','Марсианин 2005','2005 alien')]: tr('entity.wotw.'+id,ru,en)
    fn('bay/tick',f'execute unless {is_("boot","1..")} run {run("prepare")}',
       f'execute if {is_("boot",1)} run scoreboard players add #warm {q} 1',
       f'execute if {is_("boot",1)} if {is_("warm","25..")} if loaded -96 64 -80 if loaded 159 64 143 run {run("build")}',
       f'execute if {is_("boot",3)} run {run("build_step")}',
       f'execute if {is_("boot",2)} unless {is_("owner",1)} as @a[limit=1] at @s run {run("start")}',
       f'execute if {is_("owner",1)} as @a[tag=bay_protagonist,limit=1] at @s if dimension minecraft:overworld run {run("update")}')
    loading=txt('loading','Подготавливается залив и город…','Preparing the bay and the city…')
    fn('bay/prepare','title @a actionbar '+loading,'forceload add -96 -80 159 143',set_('boot',1),set_('warm',0))
    map_=[]
    for x in range(-96,160,16):
        for z in range(-80,144,16):
            for y in (64,128,192,256): map_.append(fill((x,y,z),(x+15,y+63,z+15),'air'))
            map_ += [fill((x,54,z),(x+15,62,z+15),'stone'),fill((x,63,z),(x+15,63,z+15),'grass_block')]
    map_ += [fill((-95,58,-21),(-58,63,38),'water'),fill((-96,58,-22),(-58,63,-22),'stone'),
             fill((-76,63,-3),(-58,63,8),'spruce_planks'),fill((-57,63,-1),(43,63,7),'gray_concrete'),
             fill((20,63,6),(25,63,18),'gray_concrete'),fill((21,63,12),(81,63,18),'gray_concrete'),
             fill((36,63,-24),(43,63,18),'gray_concrete'),fill((79,63,23),(84,63,59),'gravel'),
             fill((78,57,44),(158,63,54),'water'),fill((80,63,39),(87,63,58),'spruce_planks'),
             fill((83,63,55),(90,63,62),'spruce_planks'),fill((90,63,58),(119,63,60),'gravel'),
             fill((118,63,61),(123,63,102),'gray_concrete'),fill((94,63,99),(150,63,105),'gray_concrete'),
             *house(-33,8,18,17,'smooth_quartz','polished_andesite',2),
             *house(29,-14,10,13,'bricks','deepslate_tiles',2), *house(45,-9,11,12,'bricks','polished_andesite',2),
             *house(74,18,14,13,'bricks','spruce_planks',2), *house(89,34,11,8,'white_terracotta','red_terracotta'),
             *house(108,60,10,11,'spruce_planks','dark_oak_planks'),
             *house(123,96,11,11,'bricks','smooth_stone',2), *house(137,103,13,11,'quartz_block','smooth_stone',2),
             fill((-27,67,9),(-16,67,24),'smooth_quartz'),fill((-19,64,14),(-19,67,14),'smooth_quartz'),
             fill((-20,64,14),(-20,68,14),'ladder[facing=west]'),
             fill((-25,64,25),(-23,65,25),'air'),fill((-28,64,26),(-16,64,26),'smooth_stone'),
             fill((-27,65,25),(-16,66,25),'glass_pane'), fill((-25,64,25),(-24,66,25),'air'),
             block(-73,64,4,'iron_block'),block(-73,65,4,'stone_button[face=floor]'),block(-21,64,12,'lectern'),
             fill((77,60,21),(86,62,28),'air'),fill((77,59,21),(86,59,28),'stone_bricks'),
             fill((81,60,23),(81,63,23),'bricks'),fill((80,60,23),(80,63,23),'ladder[facing=west]'),block(80,64,23,'air'),
             block(80,64,20,'barrel'),block(83,60,23,'white_bed[facing=south,part=foot]'),block(83,60,24,'white_bed[facing=south,part=head]'),
             fill((109,60,62),(117,62,69),'air'),fill((109,59,62),(117,59,69),'cobblestone'),
             fill((111,60,64),(111,63,64),'oak_planks'),fill((110,60,64),(110,63,64),'ladder[facing=west]'),block(110,64,64,'air'),
             block(112,60,65,'red_bed[facing=south,part=foot]'),block(112,60,66,'red_bed[facing=south,part=head]'),
             fill((31,72,-12),(34,79,-8),'bricks','hollow'),fill((31,80,-12),(34,80,-8),'deepslate_tiles'),block(32,82,-10,'lightning_rod'),
             fill((28,63,36),(68,63,54),'farmland'),fill((29,64,37),(67,64,53),'wheat[age=7]'),
             fill((99,63,73),(136,63,90),'coarse_dirt')]
    for x,z in [(-79,-8),(-82,17),(-68,18),(-63,-8)]:
        map_ += [fill((x,63,z),(x+5,66,z+5),'blue_concrete','hollow'),fill((x,66,z),(x+5,66,z+5),'gray_concrete')]
    for x in range(-76,-56,10):
        map_ += [fill((x,64,1),(x,77,1),'yellow_concrete'),fill((x,77,-8),(x,77,3),'yellow_concrete'),fill((x,70,-7),(x,77,-7),'chain')]
    for cx,cz,rx,rz,h in [(-40,44,39,17,17),(24,-43,48,24,21),(103,-28,39,22,26),(143,62,15,36,13),(89,80,18,19,12)]:
        from itertools import groupby
        for dx in range(-rx,rx+1):
            def elevation(dz):
                r=(dx/rx)**2+(dz/rz)**2
                return int(h*(1-r)**1.7) if r<1 else 0
            for height, column in groupby(range(-rz,rz+1),key=elevation):
                offsets=list(column)
                if height < 1: continue
                x,z0,z1=cx+dx,cz+offsets[0],cz+offsets[-1]
                if height>1: map_.append(fill((x,64,z0),(x,62+height,z1),'stone'))
                map_.append(fill((x,63+height,z0),(x,63+height,z1),'grass_block'))
                for z in range(z0,z1+1):
                    if height>2 and (x*47+z*73)%199==0:
                        y=64+height
                        map_ += [fill((x,y,z),(x,y+4,z),'spruce_log'),fill((x-1,y+3,z-1),(x+1,y+5,z+1),'spruce_leaves[persistent=true]')]
    for x,z in [(88,62),(93,65),(96,61),(101,63),(95,70),(99,68),(104,70),(91,72),(87,71)]:
        map_ += [fill((x,64,z),(x,70,z),'dark_oak_log'),fill((x-2,69,z-2),(x+2,72,z+2),'dark_oak_leaves[persistent=true]')]
    for x in range(-52,44,6): map_.append(block(x,63,2,'yellow_terracotta'))
    for x,z,c in [(29,14,'red_concrete'),(39,16,'blue_concrete'),(45,13,'white_concrete'),(53,17,'gray_concrete'),(59,13,'black_concrete'),(65,17,'yellow_concrete')]:
        map_ += [display('bay_traffic',c,(x,64,z),(-1.3,.2,-.65),(2.6,.7,1.3)),display('bay_traffic','gray_stained_glass',(x,64,z),(-.5,.92,-.61),(1,.43,1.22))]
    map_.append(block(-96,55,-80,'polished_basalt'))
    fn('bay/build',set_('boot',3),set_('part',0))
    jobs=[]
    for offset in range(0,len(map_),384):
        idx=len(jobs)
        name=f'build/{idx:02}'
        jobs.append(f'execute if {is_("previous",idx)} run {run(name)}')
        fn('bay/'+name,*map_[offset:offset+384],
           set_('boot',2) if offset+384>=len(map_) else set_('part',idx+1))
    fn('bay/build_step', f'scoreboard players operation #previous {q} = #part {q}',*jobs)

    fn('bay/start','tag @s add bay_protagonist',set_('owner',1),'gamemode adventure @s','gamerule keepInventory true',
       'gamerule doMobSpawning false','gamerule doDaylightCycle false','gamerule doWeatherCycle false','gamerule doFireTick false','time set 4500','weather clear',
       'tp @s -72 64 6 180 0','execute at @s run '+run('stage/00'))
    stages=[]
    bit='minecraft:compass[minecraft:custom_data~{bay_route:1b}]'
    compass=txt('compass','Маршрут • 2005','Route • 2005')
    def scene(ru,en,cond='',*actions,mark=None,cp=None,action=None):
        n=len(stages)
        hint=txt('objective'+str(n),ru,en)
        stages.append((hint,cond,action,mark))
        gear=[f'clear @s {bit}']
        if mark:
            x,y,z=mark
            gear+=[f"give @s minecraft:compass[minecraft:custom_name='{compass}',minecraft:custom_data={{bay_route:1b}},minecraft:lodestone_tracker={{target:{{dimension:\"minecraft:overworld\",pos:[I;{x},{y},{z}]}},tracked:0b}}]"]
        fn(f'bay/stage/{n:02}',set_('stage',n),set_('time',0),*gear,*( [f'spawnpoint @s {cp[0]} {cp[1]} {cp[2]}'] if cp else []),
           'title @s actionbar '+hint,*actions)
    robin=lambda x,y,z:actor('bay_robin',x,y,z,'Робин','Robin')
    rachel=lambda x,y,z:actor('bay_rachel',x,y,z,'Рэйчел','Rachel')
    ex=lambda x,y,z:actor('bay_ex',x,y,z,'Мэри Энн','Mary Ann')
    ball=item('snowball','ball','Бейсбольный мяч','Baseball')
    charge=item('snowball','charge','Сюжетный заряд','Story charge')
    scene('Прочитайте сообщение. Отметьтесь у выхода с причала.','Read the message and clock out at the pier.','',say('msg','Мэри Энн: «Я привезу детей. Ты уже едешь?»','Mary Ann: “I’m bringing the kids. Are you on your way?”'),mark=(-73,65,4),cp=(-72,64,6),action='clock_out')
    scene('Садитесь в машину на выезде из порта.','Get in the car at the port exit.',at(-25,64,4,5),vehicle('bay_commute',-55,3.5),mark=(-55,64,3))
    scene('Поговорите с Мэри Энн у дома.','Talk to Mary Ann in front of your house.','', 'ride @s dismount',ex(-25,64,7),robin(-27,64,7),rachel(-22,64,7),actor('bay_husband',-20,64,7,'Муж Мэри Энн','Mary Ann’s husband'),mark=(-25,64,7),action='bay_ex')
    scene('Зайдите домой с детьми.','Go inside with the kids.',at(-24,64,14,3),remove('bay_husband'),remove('bay_ex'),move('bay_robin',-25,64,12),move('bay_rachel',-22,64,15),say('kids','Мэри Энн: «Робину уже 19, Рэйчел всего 12. Проведи с ними время».','Mary Ann: “Robin’s already nineteen and Rachel is only twelve. Spend some time with them.”'),mark=(-24,64,14),cp=(-24,64,11))
    scene('Сыграйте с Робином: бросьте мяч в окно со двора.','Play catch with Robin: throw the ball at the window from the yard.',throw_at('ball',-20,65,25,2.5),move('bay_robin',-22,64,29),f'give @s {ball} 12',mark=(-22,64,29))
    scene('Спросите Рэйчел, что с рукой.','Ask Rachel what happened to her hand.','',fill((-22,65,25),(-18,66,25),'air'),sound('block.glass.break'),action='bay_rachel',mark=(-22,64,15))
    scene('Закажите еду с домашнего терминала.','Order food at the house terminal.','',say('splinter','Рэйчел: «Это просто заноза. Не трогай!»','Rachel: “It’s just a splinter. Don’t touch it!”'),action='order',mark=(-21,64,12))
    scene('Проверьте гараж: машина исчезла.','Check the garage: the car is gone.',at(-31,64,5,3),remove('bay_commute'),remove('bay_robin'),say('left','Сосед: «Робин взял ключи и уехал к друзьям».','Neighbor: “Robin took the keys and went to see his friends.”'),mark=(-31,64,5))
    scene('Выйдите с Рэйчел во двор.','Go into the yard with Rachel.',at(-23,64,29,4),'weather thunder','time set 12500',move('bay_rachel',-22,64,28),mark=(-23,64,29))
    scene('Смотрите на тёмную воронку над городом.','Watch the dark vortex over town.',wait(52),say('storm','Рэйчел: «Почему молнии бьют в одно место?»','Rachel: “Why is the lightning hitting the same place?”'))
    scene('Наверх, к столу у окна!','Upstairs, to the table by the window!',at(-21,68,22,4),mark=(-20,68,14))
    scene('Останьтесь под столом, пока не стихнут удары.','Stay under the table until the strikes stop.',wait(112),move('bay_rachel',-22,68,22),sound('entity.lightning_bolt.thunder',.65))
    scene('Поговорите с вернувшимся Робином.','Talk to Robin when he gets back.','',robin(-24,64,13),say('returned','Робин: «Машина заглохла. Телефон тоже не работает».','Robin: “The car died. My phone’s out too.”'),action='bay_robin',mark=(-24,64,13))
    scene('Идите к перекрёстку у кирпичной церкви.','Investigate the junction by the brick church.',at(39,64,5,5),'weather clear',fill((39,62,-3),(40,63,8),'air'),vehicle('bay_fallen_car',43,6),mark=(37,64,5),cp=(35,64,5))
    scene('Отойдите от расширяющейся трещины.','Back away from the widening crack.',wait(66),sound('entity.warden.roar',.58),fill((37,51,-5),(44,63,8),'air'))
    scene('Укройтесь за углом магазина.','Take cover around the store corner.',at(52,64,-5,5),sound('entity.warden.sonic_boom',.55),mark=(53,64,-5))
    scene('Возвращайтесь домой за детьми и припасами.','Go home for the kids and emergency supplies.',at(-23,64,13,4),fireball(45,65,0),fill((45,64,-5),(48,68,-2),'air'),mark=(-23,64,13),cp=(-24,64,12))
    scene('Садитесь с детьми в работающий фургон.','Take the kids to the running van.',at(74,64,15,5),f'give @s {item("bread","rations","Припасы","Rations")} 8','give @s minecraft:water_bucket','give @s minecraft:golden_apple',vehicle('bay_van',19,15.5),say('van','Еда, вода, аптечка. На боковой дороге ещё работает один двигатель.','Food, water, first aid. One engine is still running on the side road.'),mark=(19,64,15))
    scene('Войдите в дом Мэри Энн и проверьте кухню.','Enter Mary Ann’s house and check the kitchen.','', 'ride @s dismount',remove('bay_van'),remove('bay_tripod1'),move('bay_rachel',81,64,21),move('bay_robin',84,64,21),action='pantry',mark=(80,64,20),cp=(81,64,19))
    scene('Поешьте. Спуститесь в подвал и воспользуйтесь кроватью.','Eat, then use the bed in the basement.','',f'give @s {item("bread","sandwich","Хлеб с арахисовой пастой","Peanut butter sandwich")}',action='sleep_house',mark=(80,64,23))
    scene('Переждите вспышку в подвале.','Wait out the flash in the basement.',wait(34),'time set 16000',sound('entity.generic.explode',.52),fireball(85,70,25),'effect give @s minecraft:blindness 2 0 true')
    scene('Утро. Найдите репортёра у телевизионного фургона.','Morning. Find the reporter by the TV van.','', 'time set 1000',fill((84,67,22),(88,74,30),'air'),fill((86,64,30),(95,64,32),'iron_block'),fill((92,64,26),(93,65,37),'iron_block'),block(89,65,31,'fire'),vehicle('bay_tv',76,31),actor('bay_reporter',77,64,31,'Репортёр','Reporter'),action='bay_reporter',mark=(77,64,31))
    scene('Догоните Рэйчел и Робина у реки.','Catch up with Rachel and Robin at the river.','',say('report','Репортёр: «Они пришли с молниями. Такие машины теперь по всему миру».','Reporter: “They rode the lightning down. Those machines are all over the world now.”'),move('bay_robin',82,64,42),move('bay_rachel',83,64,42),action='bay_robin',mark=(82,64,42))
    scene('Найдите Рэйчел в кафе у причала.','Find Rachel at the diner by the docks.','',say('army','Робин: «Я должен помочь военным». — «Сначала помоги сестре».','Robin: “I have to help the army.” — “Help your sister first.”'),move('bay_rachel',93,64,36),vehicle('bay_stolen',87,32),action='bay_rachel',mark=(93,64,36))
    scene('Идите на паром после горящего поезда.','Head to the ferry after the burning train.',at(84,64,47,4),say('stolen','У причала толпа забрала машину. Дальше только пешком.','A crowd took the car at the docks. We go on foot now.'),mark=(84,64,47),cp=(84,64,39))
    scene('Держитесь за ограждение парома!','Hold on to the ferry railing!',wait(35),* [machine('bay_tripod','bay_ferry'+str(i),x,64,56+i*4) for i,x in enumerate((95,106,117))],sound('entity.warden.roar',.5))
    scene('Паром перевернулся. Плывите к лесному берегу!','The ferry capsized. Swim to the wooded bank!',at(87,64,57,6),fill((80,63,46),(87,63,53),'water'),'tp @s 85 62 50',move('bay_rachel',89,64,58),mark=(87,64,57))
    scene('Через лес к полю. Не подходите к титанам!','Through the woods to the field. Keep away from the titans!',at(109,64,75,9),*[machine('ubarpod','bay_titan'+str(i),x,64,90) for i,x in enumerate((106,121,135))],*[fireball(x,65,88) for x in (107,120,134)],mark=(109,64,75),cp=(92,64,61))
    scene('Робин ушёл к военным. Найдите убежище Огилви.','Robin ran to the army. Find Ogilvy’s shelter.','',remove('bay_robin'),actor('bay_ogilvy',113,60,68,'Огилви','Ogilvy'),move('bay_rachel',114,60,65),action='bay_ogilvy',mark=(110,64,64))
    scene('Переночуйте в подвале Огилви.','Sleep in Ogilvy’s basement.','',say('tunnels','Огилви: «Будем жить под землёй. У меня есть план».','Ogilvy: “We’ll live underground. I have a plan.”'),action='sleep_shelter',mark=(112,60,65),cp=(113,60,64))
    scene('Выше появились красные лианы. Затаитесь, пока осматривает PROBE.','Red weed is spreading upstairs. Hide while PROBE searches.',wait(68),'time set 3000',*[fill((x,64,67),(x,64,72),'crimson_roots') for x in range(104,123,2)],machine('bay_probe','bay_probe1',111,61,66),sound('entity.warden.heartbeat',.65))
    scene('Не выдайте себя: в подвале трое марсиан.','Stay quiet: three aliens entered the basement.',wait(69),remove('bay_probe1'),*[machine('bay_alien','bay_cellar_alien',x,60,z) for x,z in [(112,66),(115,67),(115,64)]])
    scene('PROBE обнаружил Рэйчел. Ударьте по разведчику топором.','PROBE spotted Rachel. Strike the scout with an axe.', 'if data entity @e[tag=bay_probe_hit,limit=1] attack if items entity @s weapon.mainhand minecraft:iron_axe',remove('bay_cellar_alien'),machine('bay_probe','bay_probe2',114,61,64),'summon minecraft:interaction 114 61 64 {Tags:["bay_probe_hit"],width:1.3f,height:1.2f,response:1b}', 'give @s minecraft:iron_axe',move('bay_rachel',117,64,72),mark=(114,61,64))
    scene('Выбегайте за Рэйчел. Бросьте заряд к щиту триноги.','Run after Rachel. Throw a charge at the tripod’s shield.',throw_at('charge',117,66,73,5),remove('bay_probe_hit'),remove('bay_probe2'),machine('bay_tripod','bay_capture',119,64,76),f'give @s {charge} 8',mark=(117,64,73))
    scene('Проберитесь к брошенной машине.','Take cover in the abandoned car.',at(116,64,74,3),sound('block.glass.break'),vehicle('bay_abandoned',116,74),mark=(116,64,74))
    scene('В клетке найдите Рэйчел и бросьте заряд в люк.','Find Rachel in the cage, then throw a charge at the hatch.',throw_at('charge',119,82,76,4),fill((116,76,73),(121,79,79),'iron_bars','hollow'),block(119,82,76,'shroomlight'),move('bay_rachel',118,77,76),'tp @s 119 77 76',f'give @s {charge} 8',mark=(119,82,76),cp=(119,77,76))
    scene('Выберитесь из клетки на дереве и идите к военным.','Escape the cage in the tree and reach the soldiers.','',remove('bay_capture'),fill((116,76,73),(121,82,79),'air'),fireball(119,80,76),fill((112,64,77),(119,67,82),'oak_leaves[persistent=true]'),'tp @s 116 68 79',move('bay_rachel',117,64,84),actor('bay_officer',120,64,101,'Офицер','Officer'),machine('bay_tripod','bay_last',130,64,104),action='bay_officer',mark=(120,64,101),cp=(117,64,84))
    scene('Смотрите: птицы сели на корпус. Щит отключился.','Look: birds landed on the hull. The shield is down.',wait(50),say('birds','Офицер: «Вижу птиц. Щита больше нет. Огонь!»','Officer: “I see the birds. Its shield is gone. Fire!”'),*[f'summon minecraft:parrot {x} 79 104 {{NoAI:1b,Tags:["bay_bird"]}}' for x in (127,129,130,132)])
    scene('Обойдите упавшую машину и найдите семью.','Go around the fallen machine and find your family.','',remove('bay_last'),remove('bay_bird'),fireball(130,66,104),fill((125,64,98),(132,69,105),'air'),machine('bay_alien','bay_dying',130,64,104),say('microbes','Офицер: «Пилот не пережил контакт с земной средой. Не наше оружие — земные микробы».','Officer: “The pilot couldn’t survive Earth. It wasn’t our weapons. It was Earth’s microbes.”'),robin(142,64,107),ex(145,64,107),move('bay_rachel',143,64,107),action='bay_ex',mark=(145,64,107))
    scene('Семья воссоединилась. Конец истории.','The family is reunited. End of story.','',say('ending','Робин: «Я здесь, пап».','Robin: “I’m here, Dad.”'),sound('ui.toast.challenge_complete'))
    from collections import defaultdict
    interactions=defaultdict(list)
    update=[f'scoreboard players add #time {q} 1',f'scoreboard players operation #old {q} = #stage {q}']
    for n,(hint,cond,action,mark) in enumerate(stages):
        update.append(f'execute if {is_("old",n)} run title @s actionbar {hint}')
        if action: interactions[action].append(f'execute if {is_("old",n)} run {run(f"stage/{n+1:02}")}')
        elif cond: update.append(f'execute if {is_("old",n)} {cond} run {run(f"stage/{n+1:02}")}')
        if mark:
            x,y,z=mark
            update.append(f'execute if {is_("old",n)} positioned {x} {y} {z} if entity @s[distance=3..22] run particle minecraft:end_rod {x+.5} {y+1.1} {z+.5} .1 .2 .1 0 1 force @s')
    for action,commands in interactions.items(): fn('bay/interact/'+action,f'scoreboard players operation #old {q} = #stage {q}',*commands)
    def cue(stage,t,command): update.append(f'execute if {is_("old",stage)} if {is_("time",t)} run {command}')
    def refill(stage,kind,name,gear,count):
        update.append(f'execute if {is_("stage",stage)} unless items entity @s container.* minecraft:{kind}[minecraft:custom_data~{{bay_{name}:1b}}] unless items entity @s weapon.* minecraft:{kind}[minecraft:custom_data~{{bay_{name}:1b}}] run give @s {gear} {count}')
    for n in (33,35): refill(n,'snowball','charge',charge,4)
    refill(4,'snowball','ball',ball,6)
    lightning=['particle minecraft:flash 39 65 3 0 0 0 0 1 force @s',sound('entity.lightning_bolt.thunder',.70)]
    for y in range(66,104,2): lightning.append(f'particle minecraft:electric_spark {39+math.sin(y)*.4:.2f} {y} 3 .1 .3 .1 .02 5 force @s')
    fn('bay/lightning',*lightning)
    for t in (4,13,23,35,47): cue(9,t,run('lightning'))
    for t in range(5,105,5): cue(11,t,run('lightning'))
    for n in (9,11):
        for i in range(9):
            phase=i*2*math.pi/9
            x,z=39+math.cos(phase)*16,3+math.sin(phase)*12
            update.append(f'execute if {is_("old",n)} run particle minecraft:large_smoke {x:.2f} {93+i%2} {z:.2f} 4 3 4 .02 8 force @s')
    # One support surfaces at a time before the body clears the street.
    for i,(x,z) in enumerate([(37,0),(43,2),(40,7)]):
        cue(14,6+i*9,display('bay_leg','polished_deepslate',(x,54,z),(-.23,0,-.23),(.46,13,.46)))
    cue(14,19,fill((31,72,-12),(34,82,-8),'air'))
    cue(14,20,fireball(32,72,-10))
    cue(14,29,'tp @e[tag=bay_fallen_car] 49 68 4')
    cue(14,31,machine('bay_tripod','bay_tripod1',40,52,2))
    cue(14,32,'data merge entity @e[tag=bay_tripod1,limit=1] {CourseX:40d,CourseY:64d,CourseZ:2d,Cruise:.58d}')
    cue(14,57,remove('bay_leg'))
    cue(15,2,'data merge entity @e[tag=bay_tripod1,limit=1] {CourseX:42d,CourseY:64d,CourseZ:19d,Cruise:.32d}')
    for n,t,role,x,y,z in [(15,13,'bay_tripod1',46,64,1),(15,36,'bay_tripod1',48,65,4),(17,30,'bay_tripod1',25,65,13)]:
        for j in range(1,16):
            f=j/15
            cue(n,t,f'execute at @e[tag={role},limit=1] positioned ~ ~12 ~ facing {x} {y} {z} run particle minecraft:dust{{color:[0.62,0.88,1.0],scale:1.8}} ^ ^ ^{f*11:.2f} .12 .12 .12 0 3 force @s')
    for n,t in [(27,12),(34,1)]:
        x,y,z=(119,69,76) if n==34 else (121,69,90)
        for i in range(20):
            a=i*math.pi/10
            cue(n,t,f'particle minecraft:dust{{color:[0.13,0.52,1.0],scale:1.6}} {x+4*math.cos(a):.2f} {y} {z+4*math.sin(a):.2f} .15 1 .15 0 8 force @s')
    for n,t,x,y,z in [(15,10,39,65,6),(15,34,45,66,0),(17,30,25,65,13),(27,14,107,65,89),(37,20,130,75,105)]:
        cue(n,t,fireball(x,y,z));cue(n,t,sound('entity.generic.explode',.75))
    for n,tag,x,y,z in [(30,'bay_probe1',115,61,66),(32,'bay_probe2',114,61,64),(25,'bay_ferry0',91,64,51),(25,'bay_ferry1',99,64,49),(25,'bay_ferry2',108,64,46),
                         (27,'bay_titan0',107,64,80),(27,'bay_titan1',121,64,81),(27,'bay_titan2',132,64,81)]:
        cue(n,1,f'data merge entity @e[tag={tag},limit=1] {{CourseX:{x}d,CourseY:{y}d,CourseZ:{z}d,Cruise:.34d}}')
    cue(24,1,fill((91,65,43),(98,67,43),'black_concrete'))
    cue(24,2,fill((91,68,43),(98,68,43),'fire'))
    cue(24,4,sound('entity.minecart.riding',.5))
    fn('bay/update',*update)
