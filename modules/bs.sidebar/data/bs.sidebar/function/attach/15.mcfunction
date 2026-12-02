# ------------------------------------------------------------------------------------------------------------
# Copyright (c) 2026 Gunivers
#
# This file is part of the Bookshelf project (https://github.com/mcbookshelf/bookshelf).
#
# This source code is subject to the terms of the Mozilla Public License, v. 2.0.
# If a copy of the MPL was not distributed with this file, You can obtain one at http://mozilla.org/MPL/2.0/.
#
# Conditions:
# - You may use this file in compliance with the MPL v2.0
# - Any modifications must be documented and disclosed under the same license
#
# For more details, refer to the MPL v2.0.
# ------------------------------------------------------------------------------------------------------------

data modify storage bs.sidebar: lines set value [{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""},{left:"",right:""}]
data modify storage bs.sidebar: lines[0] merge from storage bs.sidebar:attach in.contents[0]
data modify storage bs.sidebar: lines[1] merge from storage bs.sidebar:attach in.contents[1]
data modify storage bs.sidebar: lines[2] merge from storage bs.sidebar:attach in.contents[2]
data modify storage bs.sidebar: lines[3] merge from storage bs.sidebar:attach in.contents[3]
data modify storage bs.sidebar: lines[4] merge from storage bs.sidebar:attach in.contents[4]
data modify storage bs.sidebar: lines[5] merge from storage bs.sidebar:attach in.contents[5]
data modify storage bs.sidebar: lines[6] merge from storage bs.sidebar:attach in.contents[6]
data modify storage bs.sidebar: lines[7] merge from storage bs.sidebar:attach in.contents[7]
data modify storage bs.sidebar: lines[8] merge from storage bs.sidebar:attach in.contents[8]
data modify storage bs.sidebar: lines[9] merge from storage bs.sidebar:attach in.contents[9]
data modify storage bs.sidebar: lines[10] merge from storage bs.sidebar:attach in.contents[10]
data modify storage bs.sidebar: lines[11] merge from storage bs.sidebar:attach in.contents[11]
data modify storage bs.sidebar: lines[12] merge from storage bs.sidebar:attach in.contents[12]
data modify storage bs.sidebar: lines[13] merge from storage bs.sidebar:attach in.contents[13]
data modify storage bs.sidebar: lines[14] merge from storage bs.sidebar:attach in.contents[14]
data remove storage bs.sidebar: sides
data modify storage bs.sidebar: sides append from storage bs.sidebar: lines[].left
data modify storage bs.sidebar: sides append from storage bs.sidebar: lines[].right

loot replace block ~ ~ ~ container.0 loot {pools:[{rolls:1,entries:[{type:"item",name:"egg",modifier:[{type:"set_lore",entity:"this",mode:"replace_all",lore:[{storage:"bs.sidebar:",nbt:"sides[0]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[1]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[2]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[3]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[4]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[5]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[6]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[7]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[8]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[9]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[10]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[11]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[12]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[13]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[14]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[15]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[16]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[17]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[18]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[19]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[20]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[21]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[22]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[23]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[24]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[25]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[26]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[27]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[28]",interpret:true},{storage:"bs.sidebar:",nbt:"sides[29]",interpret:true}]}]}]}]}
data modify storage bs.sidebar: resolved set from block ~ ~ ~ item.components.minecraft:lore
execute store success score #r bs.ctx run data modify block ~ ~ ~ item.components.minecraft:lore set from storage bs.sidebar: sides
execute if score #r bs.ctx matches 1 run data remove storage bs.sidebar: sides
execute if score #r bs.ctx matches 1 run data modify storage bs.sidebar: sides set from block ~ ~ ~ item.components.minecraft:lore
execute unless data storage bs.sidebar: sides[29] run return fail

$execute store success score #s bs.ctx run scoreboard players set $0 $(objective) 0
execute if score #s bs.ctx matches 0 run return fail
$scoreboard players display name $0 $(objective) {storage:"bs.sidebar:",nbt:"sides[0]",interpret:true}
$scoreboard players display numberformat $0 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[15]",interpret:true}
$scoreboard players set $1 $(objective) -1
$scoreboard players display name $1 $(objective) {storage:"bs.sidebar:",nbt:"sides[1]",interpret:true}
$scoreboard players display numberformat $1 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[16]",interpret:true}
$scoreboard players set $2 $(objective) -2
$scoreboard players display name $2 $(objective) {storage:"bs.sidebar:",nbt:"sides[2]",interpret:true}
$scoreboard players display numberformat $2 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[17]",interpret:true}
$scoreboard players set $3 $(objective) -3
$scoreboard players display name $3 $(objective) {storage:"bs.sidebar:",nbt:"sides[3]",interpret:true}
$scoreboard players display numberformat $3 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[18]",interpret:true}
$scoreboard players set $4 $(objective) -4
$scoreboard players display name $4 $(objective) {storage:"bs.sidebar:",nbt:"sides[4]",interpret:true}
$scoreboard players display numberformat $4 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[19]",interpret:true}
$scoreboard players set $5 $(objective) -5
$scoreboard players display name $5 $(objective) {storage:"bs.sidebar:",nbt:"sides[5]",interpret:true}
$scoreboard players display numberformat $5 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[20]",interpret:true}
$scoreboard players set $6 $(objective) -6
$scoreboard players display name $6 $(objective) {storage:"bs.sidebar:",nbt:"sides[6]",interpret:true}
$scoreboard players display numberformat $6 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[21]",interpret:true}
$scoreboard players set $7 $(objective) -7
$scoreboard players display name $7 $(objective) {storage:"bs.sidebar:",nbt:"sides[7]",interpret:true}
$scoreboard players display numberformat $7 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[22]",interpret:true}
$scoreboard players set $8 $(objective) -8
$scoreboard players display name $8 $(objective) {storage:"bs.sidebar:",nbt:"sides[8]",interpret:true}
$scoreboard players display numberformat $8 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[23]",interpret:true}
$scoreboard players set $9 $(objective) -9
$scoreboard players display name $9 $(objective) {storage:"bs.sidebar:",nbt:"sides[9]",interpret:true}
$scoreboard players display numberformat $9 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[24]",interpret:true}
$scoreboard players set $10 $(objective) -10
$scoreboard players display name $10 $(objective) {storage:"bs.sidebar:",nbt:"sides[10]",interpret:true}
$scoreboard players display numberformat $10 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[25]",interpret:true}
$scoreboard players set $11 $(objective) -11
$scoreboard players display name $11 $(objective) {storage:"bs.sidebar:",nbt:"sides[11]",interpret:true}
$scoreboard players display numberformat $11 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[26]",interpret:true}
$scoreboard players set $12 $(objective) -12
$scoreboard players display name $12 $(objective) {storage:"bs.sidebar:",nbt:"sides[12]",interpret:true}
$scoreboard players display numberformat $12 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[27]",interpret:true}
$scoreboard players set $13 $(objective) -13
$scoreboard players display name $13 $(objective) {storage:"bs.sidebar:",nbt:"sides[13]",interpret:true}
$scoreboard players display numberformat $13 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[28]",interpret:true}
$scoreboard players set $14 $(objective) -14
$scoreboard players display name $14 $(objective) {storage:"bs.sidebar:",nbt:"sides[14]",interpret:true}
$scoreboard players display numberformat $14 $(objective) fixed {storage:"bs.sidebar:",nbt:"sides[29]",interpret:true}

$data remove storage bs.sidebar: entries.'$(objective)'
execute if score #r bs.ctx matches 0 run return 1
data modify storage bs.sidebar: entry set value {refresh:[{t:"name $0",f:"",i:0},{t:"name $1",f:"",i:1},{t:"name $2",f:"",i:2},{t:"name $3",f:"",i:3},{t:"name $4",f:"",i:4},{t:"name $5",f:"",i:5},{t:"name $6",f:"",i:6},{t:"name $7",f:"",i:7},{t:"name $8",f:"",i:8},{t:"name $9",f:"",i:9},{t:"name $10",f:"",i:10},{t:"name $11",f:"",i:11},{t:"name $12",f:"",i:12},{t:"name $13",f:"",i:13},{t:"name $14",f:"",i:14},{t:"numberformat $0",f:"fixed ",i:15},{t:"numberformat $1",f:"fixed ",i:16},{t:"numberformat $2",f:"fixed ",i:17},{t:"numberformat $3",f:"fixed ",i:18},{t:"numberformat $4",f:"fixed ",i:19},{t:"numberformat $5",f:"fixed ",i:20},{t:"numberformat $6",f:"fixed ",i:21},{t:"numberformat $7",f:"fixed ",i:22},{t:"numberformat $8",f:"fixed ",i:23},{t:"numberformat $9",f:"fixed ",i:24},{t:"numberformat $10",f:"fixed ",i:25},{t:"numberformat $11",f:"fixed ",i:26},{t:"numberformat $12",f:"fixed ",i:27},{t:"numberformat $13",f:"fixed ",i:28},{t:"numberformat $14",f:"fixed ",i:29}]}
execute store success storage bs.sidebar: entry.refresh[0].keep byte 1 run data modify storage bs.sidebar: resolved[0] set from storage bs.sidebar: sides[0]
execute store success storage bs.sidebar: entry.refresh[1].keep byte 1 run data modify storage bs.sidebar: resolved[1] set from storage bs.sidebar: sides[1]
execute store success storage bs.sidebar: entry.refresh[2].keep byte 1 run data modify storage bs.sidebar: resolved[2] set from storage bs.sidebar: sides[2]
execute store success storage bs.sidebar: entry.refresh[3].keep byte 1 run data modify storage bs.sidebar: resolved[3] set from storage bs.sidebar: sides[3]
execute store success storage bs.sidebar: entry.refresh[4].keep byte 1 run data modify storage bs.sidebar: resolved[4] set from storage bs.sidebar: sides[4]
execute store success storage bs.sidebar: entry.refresh[5].keep byte 1 run data modify storage bs.sidebar: resolved[5] set from storage bs.sidebar: sides[5]
execute store success storage bs.sidebar: entry.refresh[6].keep byte 1 run data modify storage bs.sidebar: resolved[6] set from storage bs.sidebar: sides[6]
execute store success storage bs.sidebar: entry.refresh[7].keep byte 1 run data modify storage bs.sidebar: resolved[7] set from storage bs.sidebar: sides[7]
execute store success storage bs.sidebar: entry.refresh[8].keep byte 1 run data modify storage bs.sidebar: resolved[8] set from storage bs.sidebar: sides[8]
execute store success storage bs.sidebar: entry.refresh[9].keep byte 1 run data modify storage bs.sidebar: resolved[9] set from storage bs.sidebar: sides[9]
execute store success storage bs.sidebar: entry.refresh[10].keep byte 1 run data modify storage bs.sidebar: resolved[10] set from storage bs.sidebar: sides[10]
execute store success storage bs.sidebar: entry.refresh[11].keep byte 1 run data modify storage bs.sidebar: resolved[11] set from storage bs.sidebar: sides[11]
execute store success storage bs.sidebar: entry.refresh[12].keep byte 1 run data modify storage bs.sidebar: resolved[12] set from storage bs.sidebar: sides[12]
execute store success storage bs.sidebar: entry.refresh[13].keep byte 1 run data modify storage bs.sidebar: resolved[13] set from storage bs.sidebar: sides[13]
execute store success storage bs.sidebar: entry.refresh[14].keep byte 1 run data modify storage bs.sidebar: resolved[14] set from storage bs.sidebar: sides[14]
execute store success storage bs.sidebar: entry.refresh[15].keep byte 1 run data modify storage bs.sidebar: resolved[15] set from storage bs.sidebar: sides[15]
execute store success storage bs.sidebar: entry.refresh[16].keep byte 1 run data modify storage bs.sidebar: resolved[16] set from storage bs.sidebar: sides[16]
execute store success storage bs.sidebar: entry.refresh[17].keep byte 1 run data modify storage bs.sidebar: resolved[17] set from storage bs.sidebar: sides[17]
execute store success storage bs.sidebar: entry.refresh[18].keep byte 1 run data modify storage bs.sidebar: resolved[18] set from storage bs.sidebar: sides[18]
execute store success storage bs.sidebar: entry.refresh[19].keep byte 1 run data modify storage bs.sidebar: resolved[19] set from storage bs.sidebar: sides[19]
execute store success storage bs.sidebar: entry.refresh[20].keep byte 1 run data modify storage bs.sidebar: resolved[20] set from storage bs.sidebar: sides[20]
execute store success storage bs.sidebar: entry.refresh[21].keep byte 1 run data modify storage bs.sidebar: resolved[21] set from storage bs.sidebar: sides[21]
execute store success storage bs.sidebar: entry.refresh[22].keep byte 1 run data modify storage bs.sidebar: resolved[22] set from storage bs.sidebar: sides[22]
execute store success storage bs.sidebar: entry.refresh[23].keep byte 1 run data modify storage bs.sidebar: resolved[23] set from storage bs.sidebar: sides[23]
execute store success storage bs.sidebar: entry.refresh[24].keep byte 1 run data modify storage bs.sidebar: resolved[24] set from storage bs.sidebar: sides[24]
execute store success storage bs.sidebar: entry.refresh[25].keep byte 1 run data modify storage bs.sidebar: resolved[25] set from storage bs.sidebar: sides[25]
execute store success storage bs.sidebar: entry.refresh[26].keep byte 1 run data modify storage bs.sidebar: resolved[26] set from storage bs.sidebar: sides[26]
execute store success storage bs.sidebar: entry.refresh[27].keep byte 1 run data modify storage bs.sidebar: resolved[27] set from storage bs.sidebar: sides[27]
execute store success storage bs.sidebar: entry.refresh[28].keep byte 1 run data modify storage bs.sidebar: resolved[28] set from storage bs.sidebar: sides[28]
execute store success storage bs.sidebar: entry.refresh[29].keep byte 1 run data modify storage bs.sidebar: resolved[29] set from storage bs.sidebar: sides[29]
data remove storage bs.sidebar: entry.refresh[{keep:0b}]
function bs.sidebar:attach/entry
$data modify storage bs.sidebar: entries.'$(objective)' set from storage bs.sidebar: entry
return 1
