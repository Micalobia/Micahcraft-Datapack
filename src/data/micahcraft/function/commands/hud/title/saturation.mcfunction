execute store result score #SatInteger mk.math run data get entity @s foodSaturationLevel
execute store result score #SatDecimal mk.math run data get entity @s foodSaturationLevel 10
scoreboard players operation #SatDecimal mk.math %= #10 mk.math
$data modify storage micahcraft:hud display append value \
{\
    text:"Saturation: ",\
    color:"$(yellow)",\
    extra:[\
        {score:{name:"#SatInteger",objective:"mk.math"}},\
        {text:"."},\
        {score:{name:"#SatDecimal",objective:"mk.math"}},\
    ]\
}
scoreboard players set #Element mk.math 1