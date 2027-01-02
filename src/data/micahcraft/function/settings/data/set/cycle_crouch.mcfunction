# Cycles the crouch setting for an enchant
scoreboard players operation #mk.settings.value mk.math = @s mk.settings.enchantments
$execute store result score #mk.settings.flag mk.math run data get storage micahcraft:settings enchantments.$(path)
$execute store result score #mk.settings.before_value mk.math run function micahcraft:settings/data/get/enchant_crouch {path:'$(path)'}
execute store result score #mk.settings.after_value mk.math run compute default integer micahcraft:settings/data/set/cycle_crouch

execute store result storage micahcraft:api/settings from int 1 run scoreboard players get #mk.settings.before_value mk.math
execute store result storage micahcraft:api/settings to int 1 run scoreboard players get #mk.settings.after_value mk.math

execute store result score @s mk.settings.enchantments run compute entity @s integer micahcraft:settings/data/set/set_enchantments

data modify storage micahcraft:api/settings namespace set value "enchantments"
execute store result storage micahcraft:api/settings flag int 1 run scoreboard players get #mk.settings.flag mk.math

function #micahcraft:api/setting_changed