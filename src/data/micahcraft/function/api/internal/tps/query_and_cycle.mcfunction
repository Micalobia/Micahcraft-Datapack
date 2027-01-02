execute store result storage micahcraft:api/tps id int 1 run scoreboard players get #ID mk.api.tps
execute store result score #ID mk.api.tps run compute default integer micahcraft:api/internal/tps/cycle
return run function micahcraft:api/internal/tps/query_and_restart with storage micahcraft:api/tps