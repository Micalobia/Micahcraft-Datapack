function micahcraft:util/tag_player {uuid_path:"entity @s Owner"}
execute store result score #Level mk.math run \
    data get entity @p[tag=mk.tag_player] SelectedItem.components.'minecraft:enchantments'.'micahcraft:tension'
tag @p[tag=mk.tag_player] remove mk.tag_player

execute store result score #Temp mk.math run data get entity @s Motion[0] 100
execute store result entity @s Motion[0] double 0.0001 run compute default integer micahcraft:enchantments/tension/speed
execute store result score #Temp mk.math run data get entity @s Motion[1] 100
execute store result entity @s Motion[1] double 0.0001 run compute default integer micahcraft:enchantments/tension/speed
execute store result score #Temp mk.math run data get entity @s Motion[2] 100
execute store result entity @s Motion[2] double 0.0001 run compute default integer micahcraft:enchantments/tension/speed