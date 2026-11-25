execute on vehicle store result storage micahcraft:commands/horse jump float 0.00001 run attribute @s minecraft:jump_strength get 100000
execute store result storage micahcraft:commands/horse jump float 0.001 run compute default float micahcraft:commands/scan_horse/jump 1000

tellraw @s [{text:"Jump Height: ",color:"light_purple",extra:[{source:"storage",nbt:jump,storage:"micahcraft:commands/horse"}]}]