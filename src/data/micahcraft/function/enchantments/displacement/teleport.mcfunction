execute store result score #Temp mk.math run data get entity @s Pos[0]
execute store result storage micahcraft:displacement macro.x int 1 run compute entity @s float micahcraft:enchantments/displacement/calc_new_pos

execute store result score #Temp mk.math run data get entity @s Pos[1]
execute store result storage micahcraft:displacement macro.y int 1 run compute entity @s float micahcraft:enchantments/displacement/calc_new_y_pos

execute store result score #Temp mk.math run data get entity @s Pos[2]
execute store result storage micahcraft:displacement macro.z int 1 run compute entity @s float micahcraft:enchantments/displacement/calc_new_pos

execute store result score #Unsafe mk.math run function micahcraft:settings/data/get/basic {namespace:"enchantments",path:"displacement_safety"}
execute \
    store success score #Success mk.math run \
    function micahcraft:enchantments/displacement/__private/summon with storage micahcraft:displacement macro

execute if score #Success mk.math matches 0 run return fail
ride @s dismount
execute positioned as @n[type=marker,tag=Fresh] run tp @s ~ ~ ~
execute at @s run playsound item.chorus_fruit.teleport player @s ~ ~ ~
execute at @s run function micahcraft:misc/particles/teleport
execute as @n[type=marker,tag=Fresh] run function micahcraft:util/remove
return -1