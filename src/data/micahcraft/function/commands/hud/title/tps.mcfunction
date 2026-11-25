scoreboard players operation #TpsInteger mk.math = #TPS mk.api.tps
scoreboard players operation #TpsDecimal mk.math = #TPS mk.api.tps
scoreboard players operation #TpsInteger mk.math /= #10 mk.math
scoreboard players operation #TpsDecimal mk.math %= #10 mk.math
$data modify storage micahcraft:hud display append value \
{\
    text:"TPS: ",\
    color:"$(cyan)",\
    extra:[\
        {score:{name:"#TpsInteger",objective:"mk.math"}},\
        {text:"."},\
        {score:{name:"#TpsDecimal",objective:"mk.math"}},\
    ]\
}
scoreboard players set #Element mk.math 1