# Returns 1 bit flag
execute if entity @s[type=!minecraft:player] run return 0
$scoreboard players operation #mk.settings.value mk.math = @s mk.settings.$(namespace)
$execute store result score #mk.settings.flag mk.math run data get storage micahcraft:settings $(namespace).$(path) 1
return run compute default integer micahcraft:settings/data/get/get_setting_val_bool