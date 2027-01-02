scoreboard players remove @s mk.shatter_bolts.time 1
execute store result score @s mk.math run compute entity @s integer micahcraft:enchantments/shatter_bolts/time_seconds
execute if score @s mk.shatter_bolts.time matches 180.. run function micahcraft:enchantments/shatter_bolts/shatter
execute if score @s mk.math matches 0 run damage @s 2 generic_kill
execute if score @s mk.shatter_bolts.time matches 0 run scoreboard players reset @s mk.shatter_bolts.time