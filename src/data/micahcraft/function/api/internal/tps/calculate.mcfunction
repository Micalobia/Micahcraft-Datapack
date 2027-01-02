execute store result score #milliseconds mk.math run function micahcraft:api/internal/tps/query_and_cycle
execute store result score #TPS mk.api.tps run compute default integer micahcraft:api/internal/tps/calculate
schedule function micahcraft:api/internal/tps/calculate 5t replace