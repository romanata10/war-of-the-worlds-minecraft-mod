scoreboard players set #stage wotw1953 1
scoreboard players set #clock wotw1953 0
title @s actionbar {"translate":"objective.wotw.01"}
give @s minecraft:written_book[minecraft:custom_name='{"translate":"item.wotw.newspaper"}',minecraft:written_book_content={title:"1953",author:"The Suburban Gazette",pages:['{"translate":"item.wotw.newspaper.page"}']}]
tellraw @s {"translate":"dialogue.wotw.headline"}
playsound minecraft:item.book.page_turn master @s ~ ~ ~ 1 1
