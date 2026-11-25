# Cycles the HUD theme
scoreboard players operation #mk.settings.value mk.math = @s mk.settings.hud
execute store result score #mk.settings.flag mk.math run data get storage micahcraft:settings hud.theme
execute store result score #mk.settings.before_value mk.math run function micahcraft:settings/data/get/hud_theme
execute store result score #mk.settings.after_value mk.math run compute default integer micahcraft:settings/data/set/cycle_theme

execute store result storage micahcraft:api/settings from int 1 run scoreboard players get #mk.settings.before_value mk.math
execute store result storage micahcraft:api/settings to int 1 run scoreboard players get #mk.settings.after_value mk.math

execute store result score @s mk.settings.hud run compute entity @s integer micahcraft:settings/data/set/set_theme

data modify storage micahcraft:api/settings namespace set value "hud"
execute store result storage micahcraft:api/settings flag int 1 run scoreboard players get #mk.settings.flag mk.math

function #micahcraft:api/setting_changed