# Returns the theme of the hud. Greedy, returns all remaining bits.
scoreboard players operation #mk.settings.value mk.math = @s mk.settings.hud
execute store result score #mk.settings.flag mk.math run data get storage micahcraft:settings hud.theme 1
return run compute default integer micahcraft:settings/data/get/get_setting_val