execute unless score @s mk.phaethon.heat matches 1.. run return fail
execute unless score @s mk.phaethon.cooldown matches 40.. run return fail
execute store result score #mk.value mk.math run compute entity @s integer micahcraft:enchantments/phaethon/cool_off
execute if score #mk.value mk.math matches 0 run function micahcraft:enchantments/phaethon/remove_heat