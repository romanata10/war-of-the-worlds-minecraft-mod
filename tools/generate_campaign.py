"""Generate the 1953 mission data and block-display props (no external assets)."""
import json
from pathlib import Path
import math
import re

ROOT = Path(__file__).resolve().parents[1] / 'src/main/resources'
DATA = ROOT / 'data/wotw'
LANG = {locale: {} for locale in ('ru_ru', 'en_us')}

def put(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(data, encoding='utf-8')

def js(path, value):
    put(path, json.dumps(value, ensure_ascii=False, indent=2) + '\n')

def fn(name, *lines):
    put(DATA / f'function/{name}.mcfunction', '\n'.join(lines) + '\n')

def tr(key, ru, en):
    LANG['ru_ru'][key] = ru
    LANG['en_us'][key] = en
    return json.dumps({'translate': key}, separators=(',', ':'))

for key, ru, en in [
    ('options', 'Настройки', 'Options'), ('campaign_label', 'АРХИВ ВТОРЖЕНИЙ  /  01', 'INVASION ARCHIVE  /  01'), ('campaign_info', 'Одиночная кампания • Пригород, 1953', 'Single-player campaign • Suburbia, 1953'), ('choose', 'Выбрать историю', 'Choose a story'), ('selected', 'История: Война миров (1953)', 'Story: The War of the Worlds (1953)'),
    ('sandbox', 'Без истории — обычный мир', 'No story — regular world'), ('1953', 'Война миров (1953)', 'The War of the Worlds (1953)'),
    ('2005', 'Война миров (2005) — в планах', 'War of the Worlds (2005) — planned'),
    ('wayne', 'Джефф Уэйн — в планах', 'Jeff Wayne — planned'), ('wells', 'Роман Герберта Уэллса — в планах', 'H. G. Wells novel — planned')]:
    tr('screen.wotw.' + key, ru, en)
tr('gamerule.wotw:story1953', 'История «Война миров» (1953)', 'The War of the Worlds story (1953)')
tr('wotw.story_menu', 'Меню историй', 'Story menu')
tr('wotw.story_menu.showPlannedStories', 'Показывать будущие истории', 'Show planned stories')
tr('wotw.configuration.sandboxScouts', 'Марсианские разведчики в обычном мире', 'Martian scouts in regular worlds')

js(ROOT / 'data/minecraft/tags/function/load.json', {'values': ['wotw:load']})
fn('load', 'scoreboard objectives add wotw1953 dummy', 'scoreboard objectives add wotw_throw minecraft.used:minecraft.snowball', 'scoreboard objectives add wotw05 dummy')
D = 'minecraft:overworld'
O = 'wotw1953'
P = '@a[tag=wotw_protagonist,limit=1]'
setscore = lambda name, value: f'scoreboard players set #{name} {O} {value}'
match = lambda name, value: f'score #{name} {O} matches {value}'
fn('story/tick',
   f'execute unless {match("boot", "1..")} in {D} run function wotw:story/prepare',
   f'execute if {match("boot", 1)} run scoreboard players add #wait {O} 1',
   f'execute if {match("boot", 1)} if {match("wait", "40..")} in {D} if loaded -64 64 -64 if loaded 143 64 -64 if loaded -64 64 79 if loaded 143 64 79 run function wotw:story/build',
   f'execute if {match("boot", 2)} unless {match("owner", 1)} as @a[limit=1] in {D} run function wotw:story/start',
   f'execute if {match("owner", 1)} as {P} at @s if dimension {D} run function wotw:story/update')
fn('story/prepare', 'forceload add -64 -64 143 79', setscore('boot', 1), setscore('wait', 0))

def fill(a, b, block, mode=''):
    return f'fill {" ".join(map(str, (*a, *b)))} minecraft:{block}' + (f' {mode}' if mode else '')

def block(x, y, z, name):
    return f'setblock {x} {y} {z} minecraft:{name}'

def house(x, z, w, l, walls, roof, floors=1):
    h = floors * 4
    door=x+w//2
    cmds=[fill((x,63,z),(x+w,63,z+l),'oak_planks'),
          fill((x,64,z),(x+w,63+h,z+l),walls,'hollow'),
          fill((x+1,64,z+1),(x+w-1,63+h,z+l-1),'air'),
          fill((x+2,65,z),(x+4,66,z),'glass_pane'),
          fill((x+w-4,65,z),(x+w-2,66,z),'glass_pane'),
          block(door,64,z,'spruce_door[facing=north,half=lower]'),
          block(door,65,z,'spruce_door[facing=north,half=upper]'),
          fill((door-2,63,z-2),(door+2,63,z-1),'smooth_stone'),
          block(door-1,64,z-1,'stone_bricks'),
          block(door-1,65,z-1,'lantern[hanging=false]')]
    for side in (x,x+w):
        cmds.append(fill((side,65,z+l-4),(side,66,z+l-2),'glass_pane'))
    if roof in ('dark_oak_planks','spruce_planks','deepslate_tiles','red_terracotta'):
        stairs={'dark_oak_planks':'dark_oak_stairs','spruce_planks':'spruce_stairs',
                'deepslate_tiles':'deepslate_tile_stairs','red_terracotta':'brick_stairs'}[roof]
        for step in range(min(5,w//2+1)):
            left,right=x-1+step,x+w+1-step
            y=64+h+step
            cmds += [fill((left,y,z-1),(left,y,z+l+1),stairs+'[facing=east]'),
                     fill((right,y,z-1),(right,y,z+l+1),stairs+'[facing=west]'),
                     fill((left+1,y,z),(right-1,y,z+l),roof)]
    else:
        cmds += [fill((x-1,64+h,z-1),(x+w+1,64+h,z+l+1),roof),
                 fill((x,65+h,z),(x+w,65+h,z),walls),
                 fill((x,65+h,z+l),(x+w,65+h,z+l),walls)]
    cmds.append(block(door+2,63+h,z+2,'sea_lantern'))
    return cmds

def named(id, tag, x, y, z, ru, en, extra=''):
    name = tr('actor.wotw.'+tag, ru, en)
    return f"summon minecraft:{id} {x} {y} {z} {{Tags:[\"wotw_scene\",\"{tag}\"],CustomName:'{name}',CustomNameVisible:1b,PersistenceRequired:1b{extra}}}"

def villager(tag,x,z,ru,en):
    return named('villager',tag,x,64,z,ru,en,',NoAI:1b,Silent:1b,Invulnerable:1b')

def display(tag, block_id, pos, offset, scale, angle=0, lit=False):
    q = [0, round(math.sin(angle/2), 5), 0, round(math.cos(angle/2), 5)]
    nbt = '{Tags:["wotw_scene","'+tag+'"],block_state:{Name:"minecraft:'+block_id+'"},teleport_duration:2,view_range:4f,'
    if lit:
        nbt += 'brightness:{block:15,sky:15},'
    arr = lambda v: '['+','.join(f'{x}f' for x in v)+']'
    nbt += 'transformation:{translation:'+arr(offset)+',scale:'+arr(scale)+',left_rotation:'+arr(q)+',right_rotation:[0f,0f,0f,1f]}}'
    return f'summon minecraft:block_display {" ".join(map(str,pos))} {nbt}'

# Build the opted-in story map in the Overworld. Vanilla GameTest and the
# single-player creator no longer depend on a mod-added dimension being baked.
foundation=[]
for x in range(-64,144,16):
    for z in range(-64,80,16):
        for y in (64,128,192,256):
            foundation.append(fill((x,y,z),(x+15,y+63,z+15),'air'))
        foundation.append(fill((x,52,z),(x+15,62,z+15),'dirt'))
        foundation.append(fill((x,63,z),(x+15,63,z+15),'grass_block'))

build = [fill((-61,63,-2),(69,63,3),'gray_concrete'),
         fill((64,63,4),(92,63,6),'gravel'),fill((26,63,-29),(30,63,3),'gray_concrete'),
         fill((26,63,5),(40,63,7),'light_gray_concrete'), fill((5,63,-5),(23,63,-3),'light_gray_concrete'),
         fill((-56,63,21),(-27,63,25),'gray_concrete'),fill((-57,63,-3),(-53,63,25),'gray_concrete'),
         fill((-25,63,-26),(-15,63,-22),'gravel'),
         *[block(x,63,0,'yellow_terracotta') for x in range(-59,64,3)],
         *[block(28,63,z,'yellow_terracotta') for z in range(-27,0,3)],
         *[block(x,63,23,'yellow_terracotta') for x in range(-55,-26,3)],
         *house(-15,7,10,11,'white_terracotta','dark_oak_planks'),
         *house(-26,7,7,9,'light_gray_concrete','smooth_stone'),
         *house(7,7,14,12,'red_terracotta','polished_andesite'),
         *house(25,7,11,10,'bricks','dark_oak_planks'),
         *house(8,-21,12,13,'yellow_terracotta','red_terracotta'),
         *house(25,-23,14,15,'quartz_block','smooth_stone'),
         *house(-24,-21,11,12,'oak_planks','spruce_planks'),
         *house(8,25,11,12,'bricks','deepslate_tiles',2),
         *house(-42,8,12,11,'light_blue_terracotta','spruce_planks'),
         block(-15,64,14,'white_bed[facing=south,part=foot]'), block(-15,64,15,'white_bed[facing=south,part=head]'),
         block(-8,64,15,'crafting_table'), block(-14,64,16,'bookshelf'), block(-10,67,13,'sea_lantern'),
         fill((-15,64,13),(-15,64,15),'oak_planks'),
         block(-14,64,14,'white_bed[facing=south,part=foot]'), block(-14,64,15,'white_bed[facing=south,part=head]'),
         fill((-23,63,4),(-20,63,6),'light_gray_concrete'),
         fill((8,60,28),(18,62,36),'air'), fill((-23,60,-19),(-14,62,-10),'air'),
         fill((9,59,29),(17,59,35),'stone_bricks'), fill((-23,59,-19),(-14,59,-10),'stone_bricks'),
         fill((10,60,27),(10,64,32),'air'), fill((-21,60,-16),(-21,64,-12),'air'),
         block(-20,60,-16,'oak_planks'), block(-20,61,-16,'oak_planks'), block(-20,62,-16,'oak_planks'), block(-20,63,-16,'oak_planks'),
         fill((-21,60,-16),(-21,63,-16),'ladder[facing=west]'),
         fill((11,60,30),(11,63,30),'bricks'), fill((10,60,30),(10,63,30),'ladder[facing=west]'),
         fill((-15,60,-11),(-15,63,-10),'air'),
         block(-20,60,-18,'barrel'), 'item replace block -20 60 -18 container.0 with minecraft:iron_axe',
         block(12,60,33,'barrel'), 'item replace block 12 60 33 container.0 with minecraft:cooked_beef 6',
         block(28,64,-17,'brewing_stand'), block(29,64,-17,'cauldron'), block(35,64,-18,'bookshelf'),
         fill((34,64,-20),(36,64,-20),'smooth_quartz'), block(17,64,-14,'smoker'),
         fill((11,64,-17),(14,64,-17),'red_wool'), block(12,64,-15,'oak_fence'), block(12,65,-15,'oak_pressure_plate'),
         fill((10,64,15),(15,64,15),'dark_oak_stairs[facing=north]'), fill((15,64,17),(18,64,17),'note_block'),
         fill((26,64,14),(34,64,14),'barrel'),
         fill((10,67,27),(17,67,35),'spruce_planks'), fill((16,67,32),(16,68,32),'air'),
         fill((17,64,32),(17,67,32),'bricks'),fill((16,64,32),(16,67,32),'ladder[facing=west]'),
         fill((-15,63,19),(-5,63,20),'gravel'),
         villager('postman',-10,6,'Почтальон','Postman'),
         villager('barista',12,-13,'Работник кафе','Diner attendant'),
         villager('shopkeeper',30,11,'Продавец','Shopkeeper'),
         villager('club_guest',14,11,'Посетитель клуба','Club guest'),
         villager('scientist',32,-17,'Доктор Форрестер','Dr. Forrester'),
         villager('assistant',34,-16,'Лаборант','Lab assistant'),
         fill((47,63,-16),(57,62,-14),'air'), fill((47,62,-16),(57,62,-14),'coarse_dirt'),
         fill((47,63,-18),(57,64,-17),'sandstone'), fill((48,64,-27),(55,64,-21),'green_wool'),
         fill((48,65,-26),(55,66,-22),'air'), fill((48,67,-27),(55,67,-21),'green_wool'),
         fill((48,64,-26),(55,65,-26),'air'), block(49,64,-24,'green_bed[facing=east,part=foot]'), block(50,64,-24,'green_bed[facing=east,part=head]'),
         villager('soldier',54,-13,'Солдат','Soldier')]
for x,z,label,ru,en in [(14,6,'club','Клуб','Club'),(30,6,'shop','Магазин','General store'),(14,-7,'cafe','Кафе','Diner'),(32,-7,'lab','Лаборатория','Laboratory')]:
    title=tr('place.wotw.'+label,ru,en)
    build.append(f"summon minecraft:text_display {x} 67 {z} {{Tags:[\"wotw_scene\",\"sign_{label}\"],text:'{title}',billboard:\"center\"}}")
for x,z in [(x,z) for x in range(38,87,6) for z in (-35,-29,-11,11,17,23,29) if not (46 <= x <= 59 and z < 0)]:
    build += [fill((x,64,z),(x,68,z),'spruce_log'), fill((x-2,67,z-2),(x+2,68,z+2),'spruce_leaves[persistent=true]'),
              fill((x-1,69,z-1),(x+1,70,z+1),'spruce_leaves[persistent=true]')]
for x,z in [(-5,5),(5,5),(23,5),(37,5),(5,-6),(22,-6),(38,-6)]:
    build += [fill((x,64,z),(x,66,z),'dark_oak_fence'), block(x,67,z,'sea_lantern')]
# Residential loop, diner forecourt and a wooded creek south of town.
build += [*house(-52,7,9,10,'light_blue_terracotta','dark_oak_planks'),
          *house(-53,27,10,11,'lime_terracotta','dark_oak_planks'),
          *house(-37,27,10,11,'stripped_oak_wood','spruce_planks'),
          *house(9,-37,10,9,'bricks','dark_oak_planks'),
          *house(33,-38,10,10,'white_terracotta','spruce_planks'),
          fill((-54,64,19),(-32,64,19),'oak_fence'),
          fill((-53,64,40),(-27,64,40),'oak_fence'),
          fill((5,63,-24),(7,63,-8),'light_gray_concrete'),
          fill((19,64,-22),(20,66,-22),'quartz_block'),
          fill((10,67,-7),(18,67,-7),'red_concrete'),
          fill((9,67,-8),(19,67,-8),'white_concrete'),
          fill((29,63,-7),(39,63,-3),'light_gray_concrete'),
          fill((-41,64,-7),(-31,64,-3),'short_grass'),
          villager('neighbor',-34,6,'Сосед','Neighbor'),
          villager('diner_customer',15,-12,'Посетитель кафе','Diner customer'),
          villager('club_guest2',16,12,'Посетитель клуба','Club guest')]
for z in range(-62,77):
    cx=-46 + round(math.sin((z+19)*.062)*4)
    # A town-road bridge and a second crossing in the residential loop.
    build.append(fill((cx-2,62,z),(cx+2,62,z),'water'))
    if z not in range(-3,7) and z not in range(20,26) and z not in range(7,41):
        build += [fill((cx-2,63,z),(cx+2,63,z),'air'),block(cx-3,63,z,'mud'),block(cx+3,63,z,'mud')]
for x in range(-51,-40):
    build += [block(x,64,-3,'oak_fence'),block(x,64,4,'oak_fence')]
for x,z in [(-36,-7),(-17,-26),(-3,13),(1,15),(4,21),(24,23),(26,26),(32,20)]:
    build += [fill((x,64,z),(x,69,z),'oak_log'),fill((x-2,68,z-2),(x+2,70,z+2),'oak_leaves[persistent=true]')]
# Lawns, curbs, and rolling terrain frame the authored route.
for x0,x1,z in [(-42,-27,4),(-18,-7,6),(7,22,6),(24,39,6),(7,40,-5)]:
    build += [fill((x0,63,z),(x1,63,z),'smooth_stone')]
for x,z in [(-17,10),(-7,20),(-12,20),(5,9),(22,10),(39,12),(-32,11),(-36,-13),(-29,-20),(40,22)]:
    build += [fill((x-1,63,z-1),(x+1,63,z+1),'podzol'),
              block(x-1,64,z,'poppy'),block(x,64,z-1,'dandelion'),block(x+1,64,z,'azure_bluet')]
for cx,cz,rx,rz,h in [(78,-42,19,9,9),(102,18,12,14,10),(96,-22,12,11,7),(41,53,23,13,9),(-39,40,19,10,7),(19,64,25,12,14),(114,-40,25,14,24),(113,44,20,12,18)]:
    for dz in range(-rz,rz+1):
        for dx in range(-rx,rx+1):
            r=(dx/rx)**2+(dz/rz)**2
            height=int(h*(1-r)**1.4) if r<1 else 0
            if height:
                x,z=cx+dx,cz+dz
                if height>1: build.append(fill((x,64,z),(x,62+height,z),'dirt')) if height>2 else build.append(block(x,64,z,'dirt'))
                build.append(block(x,63+height,z,'grass_block'))
                if (x*31+z*17)%89==0:
                    y=64+height
                    build += [fill((x,y,z),(x,y+3,z),'spruce_log'), fill((x-1,y+3,z-1),(x+1,y+4,z+1),'spruce_leaves[persistent=true]')]
# A deeper irregular crater. The approach and rail stop remain at street level.
for dx in range(-7,8):
    for dz in range(-5,6):
        r=(dx/7)**2+(dz/5)**2
        if r < 1 and dz < 4 and dx+87>82:
            x,z=87+dx,1+dz
            depth=2 if r<.43 else 1
            build += [fill((x,64-depth,z),(x,64,z),'air'),block(x,63-depth,z,'tuff' if (x+z)%3 else 'coarse_dirt')]
# The viewpoint above the crater is sheltered by a boulder bank rather than an empty field.
for x,z in [(80,8),(76,9),(68,14),(66,16),(65,20),(69,19)]:
    build += [fill((x,64,z),(x+1,64,z+1),'mossy_cobblestone'),block(x,65,z,'moss_block')]
# Paved approach to the garage and the crater road are driveable without rails.
build += [fill((-25,63,3),(-19,63,7),'smooth_stone'),
          fill((62,63,2),(84,63,5),'gravel'),setscore('boot',2)]
fn('story/build', *foundation, *build)

def snd(name, volume=1, pitch=1):
    return f'playsound minecraft:{name} master @s ~ ~ ~ {volume} {pitch}'

def npc(tag, x, z, ru, en):
    return named('villager', tag,x,64,z,ru,en,',NoAI:1b,Silent:1b')

def clear(tag):
    return f'kill @e[tag={tag}]'

def tp(tag, x,y,z):
    return f'execute as @e[tag={tag}] at @s run tp @s ~{x} ~{y} ~{z}'

def course(tag, x, y, z, speed=.35):
    return f'execute as @e[type=wotw:war_machine,tag={tag}] run data merge entity @s {{CourseX:{x}d,CourseY:{y}d,CourseZ:{z}d,Cruise:{speed}d}}'

def particles(p, x,y,z, count=30, spread='1 1 1', speed='.1'):
    return f'particle {p} {x} {y} {z} {spread} {speed} {count} force @s'

def beam(x,y,z, tx,ty,tz, color):
    return [particles('minecraft:dust{color:'+color+',scale:1.4}',*(round(a+(b-a)*i/25,2) for a,b in zip((x,y,z),(tx,ty,tz))),2,'0 0 0','0') for i in range(26)]

RED='[1.0,0.06,0.02]'
GREEN='[0.1,1.0,0.24]'
BLUE='[0.12,0.55,1.0]'

def saucer(tag, x, y, z, wreck=False):
    # Swept manta silhouette: each rib narrows and drops toward the green wing tip.
    if not wreck:
        return [f'summon wotw:war_machine {x} {y} {z} {{Tags:["wotw_scene","{tag}"],PersistenceRequired:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}}']
    pos=(x,y,z)
    metal='waxed_copper_block' if not wreck else 'oxidized_copper'
    dark='waxed_exposed_cut_copper' if not wreck else 'oxidized_cut_copper'
    lamp='lime_concrete' if not wreck else 'green_terracotta'
    parts=[]
    for i in range(-8,9):
        u=abs(i)/8
        front=round(-2.9 + 2.12*u**1.1,3)
        back=round(2.95 - 3.0*u**1.32,3)
        deck=round(.49-.96*u**1.35,3)
        thickness=round(.35+.25*(1-u),3)
        material=lamp if abs(i)==8 else metal
        parts.append((material,(round(i*.39-.195,3),deck,front),(.39,thickness,round(back-front,3)),0,abs(i)==8 and not wreck))
    # Lower keel, two recessed green ports, segmented prow lens and cobra neck.
    parts.extend([(dark,(-1.21,-.23,-1.78),(2.42,.78,3.24),0,False),
        (dark,(-.78,-.43,-1.19),(1.56,.35,2.19),0,False),
        (lamp,(-.89,-.3,-.58),(.33,.17,.38),0,not wreck),
        (lamp,(.56,-.3,-.58),(.33,.17,.38),0,not wreck),
        (lamp,(-.96,.97,-2.75),(1.92,.21,.70),0,not wreck),
        ('lime_stained_glass',(-.74,1.17,-2.68),(1.48,.13,.53),0,not wreck),
        (dark,(-.19,.92,.27),(.38,.48,.37),0,False),
        (metal,(-.115,1.37,.28),(.23,.56,.25),0,False),
        (metal,(-.11,1.83,.04),(.22,.61,.48),0,False),
        (metal,(-.11,2.33,-.25),(.22,.61,.50),0,False),
        (metal,(-.34,2.78,-.72),(.68,.28,.70),0,False),
        ('shroomlight',(-.22,2.70,-.72),(.44,.12,.48),0,not wreck)])
    return [display(tag,b,pos,o,scale,a,l) for b,o,scale,a,l in parts]

def capsule(x,y,z,tag):
    return [display(tag,b,(x,y,z),o,s) for b,o,s in [
        ('deepslate_tiles',(-2,0,-2),(4,1.2,4)),('exposed_copper',(-1.75,1.2,-1.75),(3.5,.75,3.5)),
        ('waxed_exposed_cut_copper',(-1.3,1.95,-1.3),(2.6,.38,2.6)),('polished_blackstone',(-.7,2.33,-.7),(1.4,.22,1.4))]]

def lens(tag,x,y,z):
    return [display(tag,b,(x,y,z),o,s,lit=l) for b,o,s,l in [
        ('polished_blackstone',(-.42,.05,-.3),(.84,.85,.63),False),
        ('lime_concrete',(-.32,.46,-.36),(.30,.27,.12),True),('light_blue_concrete',(.02,.46,-.36),(.30,.27,.12),True),
        ('red_concrete',(-.16,.20,-.36),(.32,.21,.12),True),('black_concrete',(-.10,.8,-.12),(.20,2,.20),False)]]

def car(tag,x,z,color):
    return [display(tag,b,(x,64,z),o,s) for b,o,s in [
        (color,(-1.1,.15,-.75),(2.2,.75,1.5)), ('gray_stained_glass',(-.5,.85,-.68),(1.1,.65,1.36)),
        (color,(-.6,1.48,-.7),(1.3,.13,1.4)), ('black_concrete',(-.8,0,-.85),(.45,.55,1.7)),
        ('black_concrete',(.5,0,-.85),(.45,.55,1.7))]]

def item(id, label, ru, en):
    name = tr('item.wotw.'+label,ru,en)
    return f"minecraft:{id}[minecraft:custom_name='{name}',minecraft:custom_data={{wotw_{label}:1b}}]"

def tell(key, ru,en):
    return 'tellraw @s '+tr('dialogue.wotw.'+key,ru,en)

def plot(name, ru,en):
    return 'title @s title '+tr('chapter.wotw.'+name,ru,en)

paper_title = tr('item.wotw.newspaper','Утренняя газета','Morning newspaper')
paper_page = tr('item.wotw.newspaper.page',
                'ЭКСТРЕННЫЙ ВЫПУСК\n\nЧто-то летит к Земле. Обсерватория сообщает о неизвестном объекте. Учёные пока не могут предсказать, где он окажется к вечеру.',
                'EXTRA EDITION\n\nSomething is headed for Earth. An observatory reports an unidentified object. Scientists cannot yet predict where it will be by nightfall.')
paper_page = paper_page.replace('\\', '\\\\')
paper = f"minecraft:written_book[minecraft:custom_name='{paper_title}',minecraft:written_book_content={{title:\"1953\",author:\"The Suburban Gazette\",pages:['{paper_page}']}}]"
camera=item('spyglass','camera','Марсианская камера','Martian camera')
rocks=item('snowball','rock','Камень','Stone')
grenade=item('snowball','grenade','Сюжетная граната','Story grenade')
fn('story/start', 'tag @s add wotw_protagonist', setscore('owner',1), 'gamerule keepInventory true',
   'gamerule doMobSpawning false','gamerule doDaylightCycle false','gamerule doWeatherCycle false',
   'time set 1000','weather clear', 'gamemode adventure @s','tp @s -10 64 14 180 0',
   'execute at @s run function wotw:story/stage/00')

# Interaction-only stages are completed by NeoForge events. Movement stages keep a visible destination.
INTERACTIONS = {0:'postman',1:'home_bed',5:'crater_doc',8:'club_guest',10:'soldier',16:'scientist',19:'food',22:'field_doc',24:'tent_bed'}
DESTINATIONS = {0:(-10,64,6),1:(-14,64,14),2:(-10,64,20),4:(-23,64,5),5:(81,64,2),7:(67,64,18),
    8:(14,64,11),9:(14,64,4),10:(52,64,-13),12:(-10,64,10),13:(-37,64,-5),14:(-21,64,-16),15:(-20,60,-18),
    16:(32,64,-17),17:(32,64,-5),18:(32,64,-5),19:(10,64,30),21:(19,64,26),22:(29,64,40),23:(50,64,-24),
    24:(50,65,-24),26:(63,64,-18),27:(-10,64,10)}
INTERACTION_OBJECTIVES = {
    0:('Поговорите с почтальоном на крыльце (ПКМ).','Talk to the postman on the porch (right click).'),
    1:('Прочитайте газету. Нажмите на кровать в спальне.','Read the paper, then use the bed in your room.'),
    5:('Расспросите геолога у кратера.','Ask the geologist about the crater.'),
    8:('Найдите клуб и предупредите посетителя.','Find the club and warn a guest.'),
    10:('Доложите солдату у окопа, что произошло.','Report what happened to the soldier at the trench.'),
    16:('Вылезайте через окно. Передайте камеру Форрестеру в лаборатории.','Escape through the cellar window and give the camera to Forrester in the lab.'),
    19:('Откройте бочку с припасами в подвале кирпичного дома.','Open the supply barrel in the brick house cellar.'),
    22:('Поговорите с Форрестером в поле.','Talk to Forrester in the field.'),
    24:('Воспользуйтесь кроватью в палатке.','Use the bed in the tent.')}
COMPASS = 'minecraft:compass[minecraft:custom_data~{wotw_route:1b}]'
compass_name = tr('item.wotw.route','Маршрут • 1953','Route • 1953')
STAGES=[]
def zone(x,y,z,r): return f'positioned {x} {y} {z} if entity @s[distance=..{r}]'
def held(id): return f'if items entity @s weapon.mainhand minecraft:{id}'
def has(id,label): return f'if entity @s[nbt={{Inventory:[{{id:"minecraft:{id}",components:{{"minecraft:custom_data":{{wotw_{label}:1b}}}}}}]}}]'
def timer(n): return 'if '+match('clock',n)
def stage(ru,en,condition='',*actions,cp=None):
    i=len(STAGES)
    if i in INTERACTION_OBJECTIVES:
        ru,en=INTERACTION_OBJECTIVES[i]
    ru=re.sub(r' \(-?\d+, -?\d+[^)]*\)', '', ru)
    en=re.sub(r' \(-?\d+, -?\d+[^)]*\)', '', en)
    hint=tr(f'objective.wotw.{i:02}',ru,en)
    STAGES.append((hint,condition))
    route=[]
    if i in DESTINATIONS:
        x,y,z=DESTINATIONS[i]
        route=[f"give @s minecraft:compass[minecraft:custom_name='{compass_name}',minecraft:custom_data={{wotw_route:1b}},minecraft:lodestone_tracker={{target:{{dimension:\"{D}\",pos:[I;{x},{y},{z}]}},tracked:0b}}]"]
    fn(f'story/stage/{i:02}',setscore('stage',i),setscore('clock',0),
       *([f'spawnpoint @s {cp[0]} {cp[1]} {cp[2]}'] if cp else []),
       f'clear @s {COMPASS}', *route, f'title @s actionbar {hint}', *actions)

stage('Выйдите к почтальону у крыльца (-10, 6).','Meet the postman on the porch (-10, 6).',zone(-10,64,6,2),
      plot('morning','Пригород, 1953','Suburbia, 1953'),cp=(-10,64,14))
stage('Подойдите к кровати дома (-14, 15).','Go to your bed at home (-14, 15).',zone(-14,64,14,2),
      f'give @s {paper}',tell('headline','Газета: «Астрономы заметили объект, движущийся к Земле».','Headline: “Astronomers Track Object on Course for Earth.”'),snd('item.book.page_turn'))
stage('Выйдите на задний двор через кухню.','Go out through the kitchen to the backyard.',zone(-10,64,20,2),
      'time set 13000','effect give @s minecraft:blindness 2 0 true', 'execute positioned -5 64 16 run setblock ~ ~ ~ air', 'setblock -5 65 16 air', 'setblock -10 64 18 air','setblock -10 65 18 air',
      tell('evening','Вы задремали. Вечером во дворе стало светло, как днём.','You dozed off. At dusk the backyard lit up like daylight.'))
stage('Смотрите на восток: огонь в небе.','Look east: fire in the sky.',timer('30..'),
      *capsule(36,86,7,'meteor'),snd('entity.firework_rocket.launch',1,.6))
stage('Сядьте в голубой автомобиль перед гаражом.','Get into the blue car in front of the garage.',zone(83,64,5,5),
      clear('meteor'), *capsule(87,62,1,'landed_capsule'), particles('minecraft:explosion_emitter',87,64,1,1,'0 0 0','0'),
      snd('entity.generic.explode'),*car('garage_car',-22,8,'light_blue_concrete'),
      'summon wotw:sedan -22.5 64 5.5 {Tags:["wotw_scene","wotw_ride"],Invulnerable:1b,PersistenceRequired:1b,Rotation:[-90f,0f]}',
      villager('crater_doc',81,2,'Геолог','Geologist'),npc('crowd',85,3,'Очевидец','Witness'),
      *[block(x,63,z,'coarse_dirt') for x in range(83,92) for z in range(-2,5) if (x-87)**2+(z-1)**2 < 22])
stage('Подойдите к людям у капсулы (85, 2).','Join the crowd by the capsule (85, 2).',zone(85,64,2,2.7),
      tell('crater','Геолог: «На метеорит не похоже. Видите шов на крышке?»','Geologist: “It doesn’t look like a meteorite. See the seam in the lid?”'),cp=(81,64,6))
stage('Оставайтесь у края. Смотрите на крышку капсулы.','Stay at the rim. Watch the lid.',timer('45..'),
      *car('pickup',80,-5,'red_concrete'),npc('flag_team',84,-1,'Человек с белым флагом','Man with a white flag'),
      display('whiteflag','white_wool',(84,65,-1),(.3,.7,0),(.1,.9,1.2)),display('whiteflag','spruce_fence',(84,64,-1),(.25,0,0),(.2,2,.2)),
      clear('landed_capsule'),*capsule(87,62,1,'open_capsule')[:2],
      display('heat_turret','copper_block',(87,64,1),(-.18,0,-.18),(.36,3.6,.36)),
      display('heat_turret','copper_block',(87,64,1),(-.68,3.6,-.61),(1.36,.36,1.22)),
      display('heat_turret','shroomlight',(87,64,1),(-.48,3.49,-.48),(.96,.12,.96),lit=True),snd('block.iron_door.open',1,.55))
stage('Луч! Укройтесь в лесу (67, 18).','Heat ray! Take cover in the woods (67, 18).',zone(67,64,18,4),
      *beam(87,67.5,1,84,64,-1,RED),*beam(87,67.5,1,85,64,3,RED),snd('entity.blaze.shoot',1,.55),
      'data merge entity @e[tag=crater_doc,limit=1] {Invulnerable:0b}',clear('flag_team'),clear('whiteflag'),clear('crowd'),clear('crater_doc'),
      'setblock 85 64 2 fire', 'effect give @s minecraft:speed 12 0 true')
stage('Возвращайтесь в клуб (14, 11).','Return to the club (14, 11).',zone(14,64,11,3),
      *[c for x,y,z in [(47,86,-26),(28,91,23),(8,94,-30)] for c in capsule(x,y,z,'falling')],
      tell('invasion','Над пригородом прочерчивают небо зелёные следы. Капсула была не одна.','Green trails cut across the sky above town. The capsule wasn’t alone.'))
stage('Выйдите из клуба к дороге (14, 4).','Leave the club and head to the road (14, 4).',zone(14,64,4,2.7),
      *[block(x,67,z,'air') for x,z in [(-5,5),(5,5),(23,5),(37,5),(5,-6),(22,-6),(38,-6)]],
      'effect give @s minecraft:darkness 4 0 true',snd('block.redstone_torch.burnout'),
      tell('blackout','В клубе погас свет. На улице слышны сирены.','The club goes dark. Sirens sound outside.'),cp=(14,64,9))
stage('Следуйте к военному блокпосту (52, -13).','Follow the road to the military checkpoint (52, -13).',zone(52,64,-13,4),
      *car('response',30,2,'blue_concrete'),*car('response',37,2,'red_concrete'),*car('response',44,2,'green_terracotta'),
      snd('block.bell.use',1,.8),tell('warning','Вы предупреждаете полицейских, но за шумом сирен вас никто не слышит.','You try to warn the police, but the sirens drown you out.'))
stage('Наблюдайте за машинами из-за окопа.','Watch the machines from behind the trench.',timer('42..'),
      plot('machines','Боевые машины','The war machines'),*saucer('first_ship',70,71,-17),*saucer('patrol',77,73,-28),
      tell('shield','Солдат: «Огонь!» Снаряд отскакивает от голубой вспышки вокруг машины.','Soldier: “Fire!” The shell bounces off a blue flare around the machine.'),
      snd('entity.generic.explode'),*[particles('minecraft:dust{color:'+BLUE+',scale:1.3}',round(70+3.2*math.cos(a),2),72,round(-17+3.2*math.sin(a),2),8,'.2 .5 .2','0') for a in [i*math.pi/8 for i in range(16)]])
stage('Бегите домой и посмотрите из окна (-10, 10).','Run home and watch from the window (-10, 10).',zone(-10,64,10,3),
      *beam(70,73.5,-18,53,64,-17,RED),particles('minecraft:explosion_emitter',53,64,-17,1,'0 0 0','0'),
      fill((50,63,-18),(55,64,-17),'air'),block(52,63,-19,'fire'),clear('soldier'),snd('entity.generic.explode'),
      *saucer('town_ship',21,70,3),tell('checkpoint','Блокпост горит. Одна машина уже над главной улицей.','The checkpoint burns. A machine is already over the main street.'))
stage('Уходите из дома на поле за кварталом (-37, -5).','Escape your house and cross the field (-37, -5).',zone(-37,64,-5,4),
      *beam(21,72.5,2,30,65,9,RED), fill((27,64,7),(33,68,11),'air'),clear('sign_shop'),clear('shopkeeper'),
      snd('entity.generic.explode'), particles('minecraft:explosion_emitter',30,65,9,1,'0 0 0','0'),
      tell('house','Магазин рушится. Машина разворачивается к вашему крыльцу!','The store collapses. The machine turns toward your porch!'),cp=(-23,64,2))
stage('Спрячьтесь в подвале деревянного дома (-21, -16); вниз по лестнице.','Hide down the ladder in the wooden house (-21, -16).',zone(-20,60,-16,2.6),
      *beam(21,72.5,2,-10,66,12,RED),fill((-14,66,9),(-6,68,17),'air'),block(-9,64,16,'fire'),
      *[c for i in range(5) for c in saucer('fleet_'+str(i),-45+5*i,70+(i%2),-23-(i%3)*5)],
      tell('fleet','Пять машин над полем. Две будто переглянулись — и повернули к вам.','Five machines loom over the field. Two seem to look at each other, then turn toward you.'))
stage('Возьмите топор из бочки. Ударьте им по трёхцветной камере.','Take the axe from the barrel and hit the three-color camera.',
      held('iron_axe')+' if data entity @e[type=minecraft:interaction,tag=probe_hit,limit=1] attack',
      *capsule(-17,63,-13,'basement_capsule'),fill((-19,64,-15),(-16,68,-12),'air'),
      *lens('probe',-17.5,60.2,-14.0), 'summon minecraft:interaction -17.5 60.2 -14.0 {Tags:["wotw_scene","probe_hit"],width:1.1f,height:1.1f,response:1b}',
      snd('entity.generic.explode'),tell('probe','Капсула проломила дом. Сквозь щель спускается объектив на кабеле.','A capsule tears through the house. A lens on a cable descends through the crack.'),cp=(-22,64,-12))
stage('Вылезайте через окно на востоке подвала. Отнесите камеру в лабораторию (32, -17).','Escape through the cellar’s east window. Deliver the camera to the lab (32, -17).',zone(32,64,-17,3)+' '+has('spyglass','camera'),
      clear('probe_hit'),clear('probe'),f'give @s {camera}',
      fill((-14,60,-11),(-11,63,-11),'air'), fill((-14,60,-10),(-11,63,-10),'stone_bricks'),
      fill((-12,60,-11),(-12,63,-11),'ladder[facing=north]'),snd('block.chain.break'),tell('escape','Кабель перерублен. Форрестер должен увидеть эту камеру.','The cable is severed. Forrester needs to see this camera.'))
stage('Выйдите из лаборатории к дороге (32, -5).','Leave the lab and head toward the road (32, -5).',zone(32,64,-5,3),
      'clear @s minecraft:spyglass[minecraft:custom_data~{wotw_camera:1b}] 1',fill((-24,66,-21),(-14,68,-10),'air'),block(-18,64,-13,'fire'),*lens('lab_probe',34,64.4,-18),
      tell('lab','Форрестер: «Три спектра в одном объективе. Мы смогли вернуть изображение».','Forrester: “Three bands in one lens. We got the picture back.”'),cp=(31,64,-15))
stage('Бросьте камень к голубой машине на дороге.','Throw a stone toward the blue car on the road.','positioned 43 64 -2 if entity @e[type=minecraft:snowball,distance=..6]',
      *saucer('lab_ship',41,71,-9),*car('bait_car',43,-2,'light_blue_concrete'),'scoreboard players set @s wotw_throw 0',f'give @s {rocks} 8',
      tell('bait','Машина ищет лабораторию. Бросьте камень подальше от здания.','A machine is searching for the lab. Throw a stone away from the building.'))
stage('Найдите еду в подвале кирпичного дома (10, 30; вниз по лестнице).','Find food in the brick house cellar (10, 30; down the ladder).',zone(13,60,33,3),
      course('lab_ship',51,69,3,.6),tell('divert','Машина уходит на звук. Лаборатория спасена.','The machine follows the sound. The lab is safe.'))
stage('Смотрите на камеру. Достаньте топор, когда появится пилот.','Watch the camera. Draw your axe when the pilot appears.',timer('60..')+' '+held('iron_axe'),
      *lens('second_probe',15.6,60.1,32.8),tell('cellar','Снова свет трёхцветного объектива. На этот раз за ним кто-то спускается.','Light from a three-color lens again. This time someone is coming down behind it.'),cp=(10,64,28))
stage('Выйдите из дома и бросьте заряд в светящийся люк машины.','Get outside and throw the charge into the ship’s glowing hatch.','positioned 19 71 29 if entity @e[type=minecraft:snowball,distance=..3]',
      clear('pilot'),*saucer('pilot_ship',19,72,29),display('pilot_ship','shroomlight',(19,71,29),(-.5,0,-.5),(1,1,1),lit=True),'clear @s minecraft:snowball[minecraft:custom_data~{wotw_rock:1b}]',
      'scoreboard players set @s wotw_throw 0',f'give @s {grenade}',tell('pilot','Марсианин отступает к машине. У вас есть один шанс.','The Martian retreats to its machine. You have one chance.'))
stage('Найдите Форрестера на поле (29, 40).','Find Forrester in the field (29, 40).',zone(29,64,40,4),
      course('pilot_ship',19,66,29,.46),fill((10,68,26),(18,72,36),'air'),
      particles('minecraft:explosion_emitter',19,70,29,1,'0 0 0','0'),snd('entity.generic.explode'),
      villager('field_doc',29,40,'Доктор Форрестер','Dr. Forrester'))
stage('Старая машина идёт за вами! Вместе с учёным добегите до палатки (50, -24).','The old machine is following! Reach the tent with Forrester (50, -24).',zone(50,64,-24,4),
      'summon wotw:old_tripod 35 64 47 {Tags:["wotw_scene","tripod","tripod_core"],Invulnerable:1b,PersistenceRequired:1b,NoGravity:1b,Silent:1b}',
      tell('tripod','Форрестер: «У этой три опоры. Похоже, более старая конструкция. Бежим!»','Forrester: “Three supports. Looks like an older design. Run!”'),snd('entity.ravager.roar'))
stage('Подойдите к кровати в палатке (50, -24).','Go to the bed in the tent (50, -24).',zone(50,64,-24,1.9),
      clear('tripod'), 'tp @e[tag=field_doc,limit=1] 53 65 -24',cp=(51,65,-24))
stage('Утро. Наблюдайте за машиной за окопом.','It is morning. Watch the machine beyond the trench.',timer('48..'),
      'time set 0',*saucer('sick_ship',63,73,-18),tell('dawn','Под утро среди развалин стало необычно тихо.','At dawn, an unnatural silence falls over the ruins.'))
stage('Осмотрите упавшую машину (63, -18).','Inspect the crashed machine (63, -18).',zone(63,64,-18,4),
      clear('sick_ship'),*saucer('final_wreck',63,64,-18,True),snd('entity.generic.explode',.7,.65), particles('minecraft:campfire_cosy_smoke',63,65,-18),
      'tp @e[tag=field_doc,limit=1] 61 64 -19')
stage('Вернитесь к своему дому (-10, 10).','Return to your house (-10, 10).',zone(-10,64,10,4),
      tell('conclusion','Форрестер: «Пилот мёртв. Не наши пушки — земные микробы. У них не было защиты».','Forrester: “The pilot is dead. It wasn’t our guns. Earth’s microbes. They had no defenses.”'),
      clear('town_ship'),clear('lab_ship'),clear('first_ship'),clear('patrol'),
      *[clear('fleet_'+str(i)) for i in range(5)],*saucer('town_wreck',23,64,3,True),*saucer('road_wreck',43,64,2,True),cp=(58,64,-18))
stage('История завершена.','Story complete.','',plot('ending','Война миров — 1953','The War of the Worlds — 1953'),
      tell('ending','Пригород выстоял. Конец первой истории.','The suburb survived. End of the first story.'),
      snd('ui.toast.challenge_complete',.7,.8),cp=(-10,64,4))

updates = [f'scoreboard players add #clock {O} 1',f'scoreboard players operation #old {O} = #stage {O}']
for i, (hint, condition) in enumerate(STAGES):
    # Repeat current objective after reconnect or respawn.
    updates.append(f'execute if {match("old",i)} run title @s actionbar {hint}')
    if i in DESTINATIONS:
        x,y,z=DESTINATIONS[i]
        updates.append(f'execute if {match("old",i)} positioned {x} {y} {z} if entity @s[distance=3..24] run '+particles('minecraft:end_rod',x+.5,y+1.1,z+.5,1,'.10 .24 .10','0'))
    if i in INTERACTIONS:
        extra = ' ' + has('spyglass','camera') if i == 16 else ''
        fn('story/interact/'+INTERACTIONS[i], f'execute if {match("stage",i)}{extra} run function wotw:story/stage/{i+1:02}')
    elif condition:
        updates.append(f'execute if {match("old",i)} {condition} run function wotw:story/stage/{i+1:02}')
    if i == 3:
        updates += [f'execute if {match("old",3)} run '+tp('meteor',1.7,-.72,-.2),
                    f'execute if {match("old",3)} at @e[tag=meteor,limit=1] run '+particles('minecraft:flame','~','~','~',12,'.2 .2 .2','.08')]
    if i == 5:
        updates += [f'execute if {match("old",5)} if data entity @s RootVehicle run ride @s dismount']
    if i == 6:
        updates += [f'execute if {match("old",6)} {timer(20)} run '+display('lid','waxed_exposed_cut_copper',(87,65,1),(-1.4,.3,-1.4),(2.8,.42,2.8)),
                    f'execute if {match("old",6)} {timer("21..44")} run '+tp('lid',.14,.04,.07)]
    if i == 7:
        updates += [f'execute if {match("old",7)} {timer(t)} {zone(87,64,1,6)} run damage @s 3 minecraft:on_fire' for t in range(20,151,15)]
        updates.append(f'execute if {match("old",7)} {timer(1)} run {clear("lid")}')
    if i == 8:
        updates += [f'execute if {match("old",8)} {timer("1..45")} run '+tp('falling',.30,-.55,.1),
                    f'execute if {match("old",8)} at @e[tag=falling,limit=1,sort=nearest] run '+particles('minecraft:dust{color:'+GREEN+',scale:1.4}','~','~','~',12,'.1 1 .1','0'),
                    f'execute if {match("old",8)} {timer(46)} run {clear("falling")}']
    if i == 10:
        updates.append(f'execute if {match("old",10)} {timer("1..55")} run '+tp('response',.5,0,0))
    if i == 11:
        updates.append(f'execute if {match("old",11)} {timer(1)} run '+course('patrol',54,71,-22,.40))
    if i == 13:
        updates += [f'execute if {match("old",13)} {timer(1)} run '+course('town_ship',-14,69,3,.7)]
    if i == 14:
        updates += [f'execute if {match("old",14)} {timer(10)} run '+course('fleet_0',-31,65,-9,.59),
                    f'execute if {match("old",14)} {timer(15)} run '+course('fleet_1',-23,67,-12,.52)]
    if i in (15,20):
        tag = 'probe_hit' if i == 15 else 'second_probe'
        updates += [f'execute if {match("old",i)} {timer("1..12")} run '+tp(tag,0,-.02,0)]
        if i == 15:
            # Ignore punches and remove old attack records before the next poll.
            updates += [f'execute if {match("stage",15)} unless items entity @s weapon.mainhand minecraft:iron_axe run data remove entity @e[tag=probe_hit,limit=1] attack']
    if i == 16:
        updates.append(f'execute if {match("stage",16)} '+has('spyglass','camera').replace('if entity', 'unless entity', 1)+f' run give @s {camera}')
    if i == 18:
        updates.append(f'execute if {match("stage",18)} unless items entity @s container.* minecraft:snowball[minecraft:custom_data~{{wotw_rock:1b}}] unless items entity @s weapon.mainhand minecraft:snowball[minecraft:custom_data~{{wotw_rock:1b}}] run give @s {rocks} 4')
    if i == 20:
        updates += [f'execute if {match("stage",20)} unless items entity @s container.* minecraft:iron_axe unless items entity @s weapon.* minecraft:iron_axe run give @s minecraft:iron_axe',f'execute if {match("old",20)} {timer(40)} run {clear("second_probe")}',
                    f'execute if {match("old",20)} {timer(41)} run function wotw:story/pilot']
    if i == 21:
        updates += [f'execute if {match("stage",21)} unless items entity @s container.* minecraft:snowball[minecraft:custom_data~{{wotw_grenade:1b}}] unless items entity @s weapon.mainhand minecraft:snowball[minecraft:custom_data~{{wotw_grenade:1b}}] run give @s {grenade}',
                    f'execute if {match("stage",21)} positioned 19 64 26 unless entity @s[distance=..5] run scoreboard players set @s wotw_throw 0']
    if i == 22:
        updates.append(f'execute if {match("old",22)} {timer(21)} run function wotw:story/roof_crash')
    if i == 23:
        updates += [f'execute if {match("stage",23)} unless entity @e[tag=tripod_core,distance=..3] as @e[tag=tripod] at @s facing entity @a[tag=wotw_protagonist,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^.37 ~ 0',
                    f'execute if {match("stage",23)} if entity @e[tag=tripod_core,distance=..3.5] run damage @s 2 minecraft:mob_attack',
                    f'execute if {match("old",23)} if {match("clock","1..120")} as @e[tag=field_doc,limit=1] at @s facing entity @a[tag=wotw_protagonist,limit=1] feet rotated ~ 0 unless entity @a[tag=wotw_protagonist,distance=..3] if block ^ ^ ^.35 air run tp @s ^ ^ ^.35']
    if i == 25:
        updates += [f'execute if {match("old",25)} {timer("1..17")} run '+tp('sick_ship',-.03,-.37,0),
                    f'execute if {match("old",25)} {timer("18..47")} run '+tp('sick_ship',0,-.09,0)]
fn('story/update', *updates)
fn('story/roof_crash',clear('pilot_ship'),*saucer('wreck_house',19,68,29,True),particles('minecraft:explosion_emitter',19,68,29,1,'0 0 0','0'),snd('entity.generic.explode'))
# Broad shoulders, three-color eye and long arms: the silhouette of the 1953 pilot.
fn('story/pilot',
   'summon wotw:martian_pilot 14.8 60 33.4 {Tags:["wotw_scene","pilot"],PersistenceRequired:1b,Invulnerable:1b,Rotation:[180f,0f]}',
   tell('marsh','Пилот щурится в темноте. Покажите ему топор.','The pilot peers into the dark. Show it your axe.'))

scout=tr('actor.wotw.scout','Марсианский разведчик','Martian scout')
fn('sandbox/tick',
   'execute in minecraft:overworld as @a[gamemode=survival] at @s if dimension minecraft:overworld unless entity @e[type=wotw:war_machine,tag=wotw_scout,distance=..96] if predicate wotw:night if predicate wotw:scout_chance positioned ~12 ~14 ~8 if block ~ ~ ~ minecraft:air run function wotw:sandbox/scout')
fn('sandbox/scout',f"summon wotw:war_machine ~ ~ ~ {{Tags:[\"wotw_scout\"],CustomName:'{scout}',NoGravity:1b}}")
js(DATA/'predicate/night.json', {'condition':'minecraft:time_check','value':{'min':13000,'max':22999},'period':24000})
js(DATA/'predicate/scout_chance.json', {'condition':'minecraft:random_chance','chance':.35})

tr('entity.wotw.sedan','Седан 1953 года','1953 sedan')
tr('entity.wotw.martian_pilot','Марсианин','Martian pilot')
tr('entity.wotw.war_machine','Марсианская боевая машина','Martian war machine')
tr('entity.wotw.old_tripod','Старая тренога','Old Martian tripod')
from generate_bay import generate
generate(fn, tr, fill, block, house, display)

for lang, values in LANG.items():
    js(ROOT/f'assets/wotw/lang/{lang}.json',values)
